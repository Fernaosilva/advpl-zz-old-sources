#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118B
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118B( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118B", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk 
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118B" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118B" )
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
			MsgStop( "Atualização não Realizada.", "JUR118B" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118B" )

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

aAdd( aSX2, {'NS0',cPath,'NS0'+cEmpr,'Tipo de Atividade de E-billing','Tipo de Actividad de E-billing','Type of E-billing Activity',0,'C','','','N','NS0_FILIAL+NS0_CDOC+NS0_COD','C','C',77} )
aAdd( aSX2, {'NS1',cPath,'NS1'+cEmpr,'Tipo Ativ E-billing (de-para)','Tipo Activ E-billing (de-a)','E-billing Activ.Type (from-to)',0,'C','','','N','NS1_FILIAL+NS1_CDOC+NS1_CATIV','C','C',77} )
aAdd( aSX2, {'NS2',cPath,'NS2'+cEmpr,'Tipo Categ E-billing (de/Para)','Tipo Categ E-billing (de/a)','E-billing Categ.Type (from-to)',0,'C','','','N','NS2_FILIAL+NS2_CDOC+NS2_CCATE+NS2_CCATEJ','C','C',77} )
aAdd( aSX2, {'NS3',cPath,'NS3'+cEmpr,'Tipo de despesa de E-billing','Tipo de gasto de E-billing','E-billing expense type',0,'C','','','N','NS3_FILIAL+NS3_CDOC+NS3_COD','C','C',77} )
aAdd( aSX2, {'NS4',cPath,'NS4'+cEmpr,'Tipo desp E-billing (de-para)','Tipo gasto E-billing (de-a)','E-billing exp.type (from-to)',0,'C','','','N','NS4_FILIAL+NS4_CDOC+NS4_CDESP+NS4_CDESPJ','C','C',77} )
aAdd( aSX2, {'NS5',cPath,'NS5'+cEmpr,'Valor Para Tabelas de Serviço','Valor Para Tablas de Servicio','Value for Service Tables',0,'C','','','N','NS5_FILIAL+NS5_CTAB+NS5_CSERV','C','C',77} )
aAdd( aSX2, {'NS6',cPath,'NS6'+cEmpr,'Função P/ Escritório Jurídico','Funcion P/Oficina Juridica','Func.f/Legal Office',0,'C','','','N','NS6_FILIAL+NS6_COD','C','C',76} )
aAdd( aSX2, {'NS7',cPath,'NS7'+cEmpr,'Escritório (Extensão Filial)','Oficina (Extension Sucursal)','Office (Branch Extension)',0,'C','','','N','NS7_FILIAL+NS7_COD','C','C',77} )
aAdd( aSX2, {'NS8',cPath,'NS8'+cEmpr,'Palavra-Chave','Palabra Clave','Key Word',0,'C','','','N','NS8_FILIAL+NS8_COD','C','C',76} )
aAdd( aSX2, {'NS9',cPath,'NS9'+cEmpr,'Honorários por Categoria','Honorarios por Categoria','Fee per Category',0,'C','','','N','NS9_FILIAL+NS9_CTAB+NS9_CCAT','C','C',77} )
aAdd( aSX2, {'NSA',cPath,'NSA'+cEmpr,'Motivo cancelamento fatura','Motivo cancelacion factura','Invoice Cancellation Reason',0,'C','','','N','NSA_FILIAL+NSA_COD','C','C',77} )
aAdd( aSX2, {'NSB',cPath,'NSB'+cEmpr,'Retificação de TS','Rectificacion de TS','TS Adjustment',0,'C','','','N','NSB_FILIAL+NSB_COD','C','C',77} )
aAdd( aSX2, {'NSC',cPath,'NSC'+cEmpr,'Situação de Cobrança Da Pré','Situacion de Cobro de la Pre','Collection Status of Pre',0,'C','','','N','NSC_FILIAL+NSC_COD','C','C',77} )
aAdd( aSX2, {'NSD',cPath,'NSD'+cEmpr,'Exceção por Participante','Excepcion por Participante','Eception per Employee',0,'C','','','N','NSD_FILIAL+NSD_CTAB+NSD_CPART','C','C',77} )
aAdd( aSX2, {'NSE',cPath,'NSE'+cEmpr,'Exc. Numeração Fat','Exc. Numeracion Fact','Invoice Numbering Del.',0,'C','','','N','NSE_FILIAL+NSE_COD','C','C',77} )
aAdd( aSX2, {'NSF',cPath,'NSF'+cEmpr,'Usuario Da Rede / Juridico','Usuario de la Red / Juridico','Network/Legal User',0,'C','','','N','NSF_FILIAL+NSF_CUSER','C','C',77} )
aAdd( aSX2, {'NSG',cPath,'NSG'+cEmpr,'Temporalidade Para Arq Morto','Temporalidad Para Arch. Muerto','Temporality for Inactive File',0,'C','','','N','NSG_FILIAL+NSG_COD','C','C',77} )
aAdd( aSX2, {'NSH',cPath,'NSH'+cEmpr,'TIPO DE ACESSO - USUARIOS','TIPO DE ACCESO - USUARIOS','TYPE OF ACCESS - USERS',0,'C','','','S','NSH_FILIAL+NSH_CACESS','C','C',76} )
aAdd( aSX2, {'NSI',cPath,'NSI'+cEmpr,'ACESSOS PARA OS ADVOGADOS','ACCESOS PARA LOS ABOGADOS','ACCESS FOR LAWYERS',0,'C','','','S','NSI_FILIAL+NSI_CACESS+NSI_CPART','C','C',76} )
aAdd( aSX2, {'NSK',cPath,'NSK'+cEmpr,'Armários do Arquivo','Armarios del Archivo','File Cabinets',0,'C','','','N','NSK_FILIAL+NSK_COD','C','C',77} )
aAdd( aSX2, {'NSL',cPath,'NSL'+cEmpr,'Células do Armário do Arquivo','Celdas del Armario del Archivo','File Cabinet Cells',0,'C','','','N','NSL_FILIAL+NSL_COD','C','C',77} )
aAdd( aSX2, {'NSM',cPath,'NSM'+cEmpr,'Depósitos do Arquivo','Depositos del Archivo','File Storage',0,'C','','','N','NSM_FILIAL+NSM_COD','C','C',77} )
aAdd( aSX2, {'NSN',cPath,'NSN'+cEmpr,'Escaninhos Da Cel do Armário','Casillero de la Cel del Armari','Cabinet Cell Bins',0,'C','','','N','NSN_FILIAL+NSN_COD','C','C',77} )
aAdd( aSX2, {'NSO',cPath,'NSO'+cEmpr,'TP PROTOCOLO DE FATURAS','TP PROTOCOLO DE FACTURAS','TP INVOICE PROTOCOL',0,'C','','','N','NSO_FILIAL+NSO_COD','C','C',77} )
aAdd( aSX2, {'NSP',cPath,'NSP'+cEmpr,'Pedido Verba','Pedido Recurso','Budget Order',0,'C','','','N','NSP_FILIAL+NSP_COD','C','C',76} )
aAdd( aSX2, {'NSQ',cPath,'NSQ'+cEmpr,'Tipo de Contrato','Tipo de Contrato','Type of Contract',0,'C','','','N','NSQ_FILIAL+NSQ_COD','C','C',76} )
aAdd( aSX2, {'NSR',cPath,'NSR'+cEmpr,'Despesa Jurídica','Gasto Juridico','Legal Expense',0,'C','','','N','NSR_FILIAL+NSR_COD','C','C',76} )
aAdd( aSX2, {'NSS',cPath,'NSS'+cEmpr,'Rateio entre grupos','Prorrateo entre grupos','Apportionment between Groups',0,'C','','','N','NSS_FILIAL+NSS_CPART+NSS_CC','C','C',77} )
aAdd( aSX2, {'NST',cPath,'NST'+cEmpr,'Grupo de Empresa','Grupo de Empresa','Company Group',0,'C','','','N','NST_FILIAL+NST_COD','C','C',76} )
aAdd( aSX2, {'NSU',cPath,'NSU'+cEmpr,'CONTRATO DO PROCESSO','CONTRATO DEL PROCESO','PROCESS CONTRACT',0,'C','','','N','NSU_FILIAL+NSU_CAJURI+NSU_CFORNE+NSU_LFORNE+NSU_INSTAN+NSU_SEQUEN+NSU_SEQORI+NSU_COD','C','C',76} )
aAdd( aSX2, {'NSV',cPath,'NSV'+cEmpr,'Classe','Clase','Category',0,'C','','','N','NSV_FILIAL+NSV_COD','C','C',76} )
aAdd( aSX2, {'NSW',cPath,'NSW'+cEmpr,'Subclasse','Subclase','Subcategory',0,'C','','','N','NSW_FILIAL+NSW_COD','C','C',76} )
aAdd( aSX2, {'NSX',cPath,'NSX'+cEmpr,'Cabeçalho Configuração e-mail','Encabez Config e-mail','E-mail Cinfig.Header',0,'C','','','N','NSX_FILIAL+NSX_COD','C','C',76} )
aAdd( aSX2, {'NSY',cPath,'NSY'+cEmpr,'VALORES EM DISCUSSAO','VALORES EN DISCUSION','VALUES UNDER DISCUSSION',0,'C','','','N','NSY_FILIAL+NSY_COD+NSY_CAJURI','C','C',76} )
aAdd( aSX2, {'NSZ',cPath,'NSZ'+cEmpr,'Assuntos Juridicos','Asuntos Juridicos','Legal Subjects',0,'C','','','N','NSZ_FILIAL+NSZ_COD','C','C',76} )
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


aAdd( aSX3, {{'NS0',.T.},{'01',.T.},{'NS0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS0',.T.},{'02',.T.},{'NS0_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Stand. code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling stand. doc. code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NS0_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS0',.T.},{'03',.T.},{'NS0_CATIV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Atividad',.T.},{'Cod Activ',.T.},{'Activity Cd',.T.},{'Código da Atividade',.T.},{'Codigo de Actividad',.T.},{'Activity Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS0',.T.},{'04',.T.},{'NS0_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Ativ',.T.},{'Desc Activ',.T.},{'Activity Des',.T.},{'Descrição atividade',.T.},{'Descripcion actividade',.T.},{'Activity Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS0',.T.},{'05',.T.},{'NS0_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS0","NS0_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'01',.T.},{'NS1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch do Sistema',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'02',.T.},{'NS1_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cod padrão',.T.},{'Cod estandar',.T.},{'Stand. cd.',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'ebilling stand. doc. code',.T.},{'',.T.},{'JA057CHAV(' + SIMPLES + 'NS1' + SIMPLES + ').AND.ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NS1_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'03',.T.},{'NS1_CATIV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód ati ebil',.T.},{'Cod acti ebi',.T.},{'Ebil act cd',.T.},{'Cód atividade ebilling',.T.},{'Cod actividad ebilling',.T.},{'Ebilling activity code',.T.},{'',.T.},{'JA057CHAV(' + SIMPLES + 'NS1' + SIMPLES + ').AND.ExistCpo(' + SIMPLES + 'NS0' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRW_COD' + DUPLAS  + '),FwfldGet(' + DUPLAS  + 'NS1_CATIV' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS0',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'04',.T.},{'NS1_CATIVJ',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód ati jur',.T.},{'Cod acti jur',.T.},{'Legal act cd',.T.},{'Cód atividade jurídico',.T.},{'Cod actividad juridico',.T.},{'Legal activity code',.T.},{'',.T.},{'JA057CHAV(' + SIMPLES + 'NS1' + SIMPLES + ',' + SIMPLES + 'NS1_CATIVJ' + SIMPLES + ').AND.ExistCpo(' + SIMPLES + 'NRC' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NS1_CATIVJ' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRC',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'05',.T.},{'NS1_DATIVJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des ati jur',.T.},{'Des acti jur',.T.},{'Desc leg act',.T.},{'Desc atividade jurídico',.T.},{'Desc actividad juridico',.T.},{'Descr. of legal activity',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRC' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRC' + DUPLAS  + ')+NS1->NS1_CATIVJ,' + DUPLAS  + 'NRC_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRC",1,xFilial("NRC")+NS1->NS1_CATIVJ,"NRC_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS1',.T.},{'06',.T.},{'NS1_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS1","NS1_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'01',.T.},{'NS2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'02',.T.},{'NS2_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Default Cd',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling Default Doc Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'03',.T.},{'NS2_CCATE',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód cat ebil',.T.},{'Cod cat ebil',.T.},{'Ebil Cat Cd',.T.},{'Cód categoria ebilling',.T.},{'Cod categoria ebilling',.T.},{'Ebilling Category Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRV',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'04',.T.},{'NS2_CCATEJ',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód cat jur',.T.},{'Cod cat jur',.T.},{'Leg Cat Cd',.T.},{'Cód categoria juridíco',.T.},{'Cod categoria juridico',.T.},{'Legal Category Code',.T.},{'',.T.},{'EXISTCPO("NRN",FWFLDGET("NS2_CCATEJ"),1) .and. JA057CHAV("NS2_CCATEJ")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN1',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'05',.T.},{'NS2_DCATEJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des cat jur',.T.},{'Des cat jur',.T.},{'Leg Cat Des',.T.},{'Desc Categoria Jurídico',.T.},{'Desc Categoria Juridico',.T.},{'Legal Category Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NS2->NS2_CCATEJ,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NS2->NS2_CCATEJ,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS2',.T.},{'06',.T.},{'NS2_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS2","NS2_COD")',.T.},{'',.T.},{1,.T.},{Chr(142) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS3',.T.},{'01',.T.},{'NS3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS3',.T.},{'02',.T.},{'NS3_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Stand. code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling stand. doc. code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NS3' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRW_COD' + DUPLAS  + ')+FwfldGet(' + DUPLAS  + 'NS3_CODIGO' + DUPLAS  + '),1).AND.ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NS3_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS3',.T.},{'03',.T.},{'NS3_CDESP',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Código Desp',.T.},{'Codigo Gasto',.T.},{'Exp. Code',.T.},{'Código Despesa',.T.},{'Codigo Gasto',.T.},{'Expense Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS3',.T.},{'04',.T.},{'NS3_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc despesa',.T.},{'Desc gasto',.T.},{'Exp. Desc.',.T.},{'Descrição despesa',.T.},{'Descripcion gasto',.T.},{'Expense Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS3',.T.},{'05',.T.},{'NS3_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS3","NS3_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'01',.T.},{'NS4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'02',.T.},{'NS4_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Default Code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling Def. Doc. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'03',.T.},{'NS4_CDESP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód des ebil',.T.},{'Cod gas ebil',.T.},{'Eb Exp Code',.T.},{'Cód despesa ebilling',.T.},{'Cod gasto ebilling',.T.},{'Ebilling Expense Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS3JUR',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'04',.T.},{'NS4_CDESPJ',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód desp jur',.T.},{'Cod gas jur',.T.},{'Leg Exp Code',.T.},{'Cod despesa jurídico',.T.},{'Cod gasto juridico',.T.},{'Legal Expense Code',.T.},{'',.T.},{'EXISTCPO("NRH",FWFLDGET("NS4_CDESPJ"),1) .And. JA057CHAV("NS4_CDESPJ")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH3',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'05',.T.},{'NS4_DDESPJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des desp jur',.T.},{'Cod gas jur',.T.},{'Leg Exp Desc',.T.},{'Desc despesa jurídico',.T.},{'Desc gasto juridico',.T.},{'Legal Expense Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRH' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NS4->NS4_CDESPJ,' + DUPLAS  + 'NRH_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRH",1,xFilial("NRH")+NS4->NS4_CDESPJ,"NRH_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS4',.T.},{'06',.T.},{'NS4_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS4","NS4_COD")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'01',.T.},{'NS5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'02',.T.},{'NS5_CTAB',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód tab serv',.T.},{'Cod tab ser',.T.},{'Ser. Tb. Cd.',.T.},{'Código da tabela',.T.},{'Codigo de la tabla',.T.},{'Table Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'03',.T.},{'NS5_CSERV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód serv tab',.T.},{'Cod serv ta',.T.},{'Tb. Ser. Cd.',.T.},{'Código do Serviço',.T.},{'Codigo del Servicio',.T.},{'Service Code',.T.},{'',.T.},{"JA041CHAV('NS5').AND.ExistCpo('NRD',M->NS5_CSERV,1).AND.JA041VALID('NS5_CSERV')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRD2',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'04',.T.},{'NS5_DSERV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des serv tab',.T.},{'Des serv tab',.T.},{'Td. Ser. Des',.T.},{'Descrição do serviço',.T.},{'Descripcion del servicio',.T.},{'Service Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRD' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRD' + DUPLAS  + ')+NS5->NS5_CSERV,' + DUPLAS  + 'NRD_DESCH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRD",1,xFilial("NRD")+NS5->NS5_CSERV,"NRD_DESCH")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'05',.T.},{'NS5_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor honor',.T.},{'Valor honor',.T.},{'Fee Value',.T.},{'Valor de Honorários',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NS5_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'06',.T.},{'NS5_MAXSER',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Qtd máx serv',.T.},{'Ctd max ser',.T.},{'Max Serv Amt',.T.},{'Qtd máxima para serviço',.T.},{'Ctd maxima para servicio',.T.},{'Maximum Service Amount',.T.},{'@E 9,999,999,999,999,999',.T.},{'J42ValNeg("NS5_MAXSER")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'07',.T.},{'NS5_ADISER',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl adic serv',.T.},{'Vl adic serv',.T.},{'Add. Ser Amt',.T.},{'Valor adicional serviço',.T.},{'Valor adicional servicio',.T.},{'Additional Service Amount',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NS5_ADISER")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'08',.T.},{'NS5_MOEDAT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda taxa',.T.},{'Moneda tasa',.T.},{'Fee Currency',.T.},{'Moeda da taxa de serviço',.T.},{'Moneda de la tasa de serv',.T.},{'Service Fee Currency',.T.},{'',.T.},{"(ExistCpo('CTO',M->NS5_MOEDAT,1).AND.(JAVLDCAMPO('NS5DETAIL','NS5_MOEDAT','CTO','CTO_BLOQ','2'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'09',.T.},{'NS5_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símbolo Moed',.T.},{'Simbolo Mone',.T.},{'Curr. Symbol',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',  XFILIAL(' + SIMPLES + 'CTO' + SIMPLES + ')+NS5->NS5_MOEDAT),' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NRF->NRF_MOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'10',.T.},{'NS5_VALORT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor taxa',.T.},{'Valor tasa',.T.},{'Ser. Fee Vl.',.T.},{'Valor da taxa de serviço',.T.},{'Valor de la tasa de serv',.T.},{'Service Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NS5_VALORT")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'11',.T.},{'NS5_MAXTAX',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Qtd máx taxa',.T.},{'Ctd max tas',.T.},{'Max Fee Amt',.T.},{'Qtd máxima para taxa',.T.},{'Ctd maxima para tasa',.T.},{'Maximum Fee Amount',.T.},{'@E 9,999,999,999,999,999',.T.},{'J42ValNeg("NS5_MAXTAX")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS5',.T.},{'12',.T.},{'NS5_ADITAX',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl adic taxa',.T.},{'Vl adic tas',.T.},{'Add. Fee Vl',.T.},{'Valor adicional taxa',.T.},{'Valor adicional tasa',.T.},{'Additional Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NS5_ADITAX")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS6',.T.},{'01',.T.},{'NS6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS6',.T.},{'02',.T.},{'NS6_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da função',.T.},{'Codigo de la funcion',.T.},{'Function Code',.T.},{'',.T.},{"ExistChav('NS6',M->NS6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NS6","NS6_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS6',.T.},{'03',.T.},{'NS6_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da função',.T.},{'Descripcion de la funcion',.T.},{'Finction Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'01',.T.},{'NS7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'02',.T.},{'NS7_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit.',.T.},{'Cod.Ofic.',.T.},{'Firm Code',.T.},{'Código Escritório',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistChav('NS7',M->NS7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'03',.T.},{'NS7_NOME',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'@X',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'04',.T.},{'NS7_CEMP',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Empresa',.T.},{'Cod. Empresa',.T.},{'Company Cd',.T.},{'Código Empresa',.T.},{'Codigo Empresa',.T.},{'Company Code',.T.},{'',.T.},{"ExistCpo('SM0',M->NS7_CEMP,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUREMP',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'05',.T.},{'NS7_CFILIA',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Filial',.T.},{'Cod Sucursal',.T.},{'Branch Cd',.T.},{'Código Da Filial',.T.},{'Codigo de la Sucursal',.T.},{'Branch Code',.T.},{'',.T.},{"ExistCpo('SM0',M->NS7_CEMP+M->NS7_CFILIA,1) .And. ExistChav('NS7',M->NS7_CFILIA+M->NS7_CEMP,4)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'06',.T.},{'NS7_DFILIA',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Desc Filial',.T.},{'Desc Sucursa',.T.},{'Branch Desc',.T.},{'Descrição Da Filial',.T.},{'Descr. de la Sucursal',.T.},{'Branch Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SM0' + DUPLAS  + ',1,NS7->NS7_CEMP+NS7->NS7_CFILIA,' + DUPLAS  + 'M0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SM0",1,NS7->NS7_CEMP+NS7->NS7_CFILIA,"M0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'07',.T.},{'NS7_RAZAO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razão Social do Escrit',.T.},{'Razon Social de la Oficin',.T.},{'Firm Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'08',.T.},{'NS7_CTINT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Contato Int',.T.},{'Conctato Int',.T.},{'Int Contract',.T.},{'Contato Internacional',.T.},{'Contacto Internacional',.T.},{'International Contact',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'09',.T.},{'NS7_CTNAC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Contato Nac',.T.},{'Contacto Nac',.T.},{'Nat Contract',.T.},{'Contato Nacional',.T.},{'Contacto Nacional',.T.},{'National Contact',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'10',.T.},{'NS7_CCM',.T.},{'C',.T.},{20,.T.},{0,.T.},{'CCM',.T.},{'CCM',.T.},{'CCM',.T.},{'Ccm',.T.},{'Ccm',.T.},{'CCM',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'11',.T.},{'NS7_EMITEF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Emite Fatura',.T.},{'Emite Factur',.T.},{'Issues Inv.',.T.},{'Tem Emissao de Faturas',.T.},{'Existe emision de Factura',.T.},{'Contains Invoice Issue',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'12',.T.},{'NS7_SEPARA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Separa Prod?',.T.},{'¿Separ Prod?',.T.},{'SeparatePro?',.T.},{'Separa Produção?',.T.},{'¿Separa Produccion?',.T.},{'Separate Production?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'13',.T.},{'NS7_CNPJ',.T.},{'C',.T.},{14,.T.},{0,.T.},{'CNPJ',.T.},{'RNPJ',.T.},{'CNPJ',.T.},{'CNPJ da Empresa',.T.},{'RNPJ de la Empresa',.T.},{'Company CNPJ',.T.},{'@R 99.999.999/9999-99',.T.},{'CGC(M->NS7_CNPJ)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'14',.T.},{'NS7_TEL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No.',.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'15',.T.},{'NS7_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'16',.T.},{'NS7_END',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Endereço',.T.},{'Direccion',.T.},{'Address',.T.},{'Endereço',.T.},{'Direccion',.T.},{'Address',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'17',.T.},{'NS7_BAIRRO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'18',.T.},{'NS7_CEP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'CEP',.T.},{'Cod.Postal',.T.},{'Postal Code',.T.},{'CEP',.T.},{'Cod.Postal',.T.},{'Postal Code',.T.},{'@R 99999-999',.T.},{'A030Cep()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'19',.T.},{'NS7_CPAIS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código País',.T.},{'Codigo Pais',.T.},{'Country Code',.T.},{'Código do País',.T.},{'Codigo del Pais',.T.},{'Country Code',.T.},{'',.T.},{'ExistCpo("SYA",M->NS7_CPAIS,1) .OR. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SYA',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'20',.T.},{'NS7_DPAIS',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Desc País',.T.},{'Desc Pais',.T.},{'Country Desc',.T.},{'Descrição do País',.T.},{'Descripcion del Pais',.T.},{'Country Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SYA' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SYA' + DUPLAS  + ')+NS7->NS7_CPAIS,' + DUPLAS  + 'YA_DESCR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SYA",1,XFILIAL("SYA")+NS7->NS7_CPAIS,"YA_DESCR")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'21',.T.},{'NS7_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Estado',.T.},{'Estado',.T.},{'State',.T.},{'Estado',.T.},{'Estado',.T.},{'State',.T.},{'@!',.T.},{'ExistCpo("SX5","12"+M->NS7_ESTADO,1) .OR. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'22',.T.},{'NS7_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Municíp',.T.},{'Cod Municip',.T.},{'City Code',.T.},{'Código do Município',.T.},{'Codigo del Municipio',.T.},{'City Code',.T.},{'',.T.},{'ExistCpo("CC2",M->NS7_ESTADO+M->NS7_CMUNIC,1) .OR. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NS7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS7',.T.},{'23',.T.},{'NS7_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Municíp',.T.},{'Desc Municip',.T.},{'City Desc.',.T.},{'Descrição do Município',.T.},{'Descrip del Municipio',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CC2' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ')+NS7->NS7_ESTADO+NS7->NS7_CMUNIC,' + DUPLAS  + 'CC2_MUN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CC2",1,XFILIAL("CC2")+NS7->NS7_ESTADO+NS7->NS7_CMUNIC,"CC2_MUN")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS8',.T.},{'01',.T.},{'NS8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS8',.T.},{'02',.T.},{'NS8_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Palavra Chave',.T.},{'Codigo Palabra Clave',.T.},{'Key Word Code',.T.},{'@!',.T.},{"ExistChav('NS8',M->NS8_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NS8","NS8_COD")',.T.},{'',.T.},{1,.T.},{Chr(221) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS8',.T.},{'03',.T.},{'NS8_DESCHV',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Palavra Chav',.T.},{'Palabra Clav',.T.},{'Key Word',.T.},{'Palavra Chave',.T.},{'Palabra Clave',.T.},{'Key Word',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS9',.T.},{'01',.T.},{'NS9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS9',.T.},{'02',.T.},{'NS9_CTAB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tabela',.T.},{'Cod tabla',.T.},{'Table Code',.T.},{'Código da tabela',.T.},{'Codigo de la tabla',.T.},{'Table Code',.T.},{'',.T.},{"JA042CHAV('NS9').AND.ExistCpo('NRF',M->NS9_CTAB,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS9',.T.},{'03',.T.},{'NS9_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Catg.Code',.T.},{'Código da categoria',.T.},{'Codigo de la categoria',.T.},{'Category Code',.T.},{'',.T.},{"JA042CHAV('NS9').AND.ExistCpo('NRN',M->NS9_CCAT,1).AND.JAVLDCAMPO('NS9DETAIL','NS9_CCAT','NRN','NRN_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS9',.T.},{'04',.T.},{'NS9_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc categ',.T.},{'Desc categ',.T.},{'Catg.Desc.',.T.},{'Descrição da categoria',.T.},{'Descripcion categoria',.T.},{'Category Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRN",1,XFILIAL("NRN")+NS9->NS9_CCAT,"NRN_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRN",1,XFILIAL("NRN")+NS9->NS9_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NS9',.T.},{'05',.T.},{'NS9_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor hora',.T.},{'Valor hora',.T.},{'Hour Value',.T.},{'Valor hora da categoria',.T.},{'Valor hora categoria',.T.},{'Catg.Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NS9_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSA',.T.},{'01',.T.},{'NSA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSA',.T.},{'02',.T.},{'NSA_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do motivo',.T.},{'Codigo del motivo',.T.},{'Reason Code',.T.},{'',.T.},{"ExistChav('NSA',M->NSA_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSA","NSA_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSA',.T.},{'03',.T.},{'NSA_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do motivo',.T.},{'Descripcion del motivo',.T.},{'Reason description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSB',.T.},{'01',.T.},{'NSB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSB',.T.},{'02',.T.},{'NSB_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Da Retificação',.T.},{'Codigo de la Rectificacio',.T.},{'Adjustment Code',.T.},{'',.T.},{"ExistChav('NSB',M->NSB_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSB","NSB_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSB',.T.},{'03',.T.},{'NSB_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Da Retificação',.T.},{'Descr de la Rectificacion',.T.},{'Adjustment Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSB',.T.},{'04',.T.},{'NSB_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSC',.T.},{'01',.T.},{'NSC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSC',.T.},{'02',.T.},{'NSC_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Da Situação',.T.},{'Codigo de la Situacion',.T.},{'Situation Code',.T.},{'',.T.},{"ExistChav('NSC',M->NSC_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSC","NSC_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSC',.T.},{'03',.T.},{'NSC_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Da Situação',.T.},{'Descr. de la Situacion',.T.},{'Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSC',.T.},{'04',.T.},{'NSC_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'01',.T.},{'NSD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'02',.T.},{'NSD_CTAB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tab Honor',.T.},{'Tab Honor',.T.},{'Fee Table',.T.},{'Tabela de honorários',.T.},{'Tabla de honorarios',.T.},{'Fee Table',.T.},{'',.T.},{"JA042CHAV('NSD').AND.ExistCpo('NRF',M->NSD_CTAB,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'03',.T.},{'NSD_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PrtcptrAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NSD_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSD_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSD->NSD_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSD->NSD_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'04',.T.},{'NSD_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Partic',.T.},{'Cod Partic',.T.},{'Partic Code',.T.},{'Código do participante',.T.},{'Codigo del participante',.T.},{'Partc.Code',.T.},{'',.T.},{"JA042CHAV('NSD').AND.JURRD0('NSDDETAIL','NSD_CPART','1').AND.ExistCpo('RD0',M->NSD_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'05',.T.},{'NSD_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Partic',.T.},{'Nombre Part',.T.},{'Partc Name',.T.},{'Nome do participante',.T.},{'Nombre del participante',.T.},{'Partc.Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("RD0",1,XFILIAL("RD0")+NSD->NSD_CPART,"RD0_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NSD->NSD_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'06',.T.},{'NSD_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Catg.Code',.T.},{'Código da categoria',.T.},{'Codigo de la categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NSD_CCAT,1).AND.JAVLDCAMPO('NSDDETAIL','NSD_CCAT','NRN','NRN_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'07',.T.},{'NSD_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc categ',.T.},{'Desc categ',.T.},{'Categ.Descr.',.T.},{'Descrição da categoria',.T.},{'Descripcion categoria',.T.},{'Category description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NSD->NSD_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NSD->NSD_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSD',.T.},{'08',.T.},{'NSD_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor hora',.T.},{'Valor hora',.T.},{'Hour Value',.T.},{'Exceção do valor hora',.T.},{'Excepcion del valor hora',.T.},{'Hour Value Exempt.',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NSD_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'01',.T.},{'NSE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'02',.T.},{'NSE_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NSE',M->NSE_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSE","NSE_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'03',.T.},{'NSE_NUMINI',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Num inicial',.T.},{'Num. inicial',.T.},{'Start No.',.T.},{'Numeração Inicial',.T.},{'Numeracion inicial',.T.},{'Start Numbering',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'04',.T.},{'NSE_NUMFIN',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Num final',.T.},{'Num. final',.T.},{'End No.',.T.},{'Numeração Final',.T.},{'Numeracion final',.T.},{'End Numbering',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'05',.T.},{'NSE_CESC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NSE_CESC,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSE',.T.},{'06',.T.},{'NSE_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nombre Ofici',.T.},{'Firm Name',.T.},{'Nome do Escritório',.T.},{'Nombre de la Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NSE->NSE_CESC,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NSE->NSE_CESC,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSF',.T.},{'01',.T.},{'NSF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSF',.T.},{'02',.T.},{'NSF_CUSER',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Cod user',.T.},{'Cod user',.T.},{'User Cod.',.T.},{'Codigo do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSF',.T.},{'03',.T.},{'NSF_CPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Cod part',.T.},{'Cod.Part',.T.},{'Part.Code',.T.},{'Codigo do Participante',.T.},{'Codigo del participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'USR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSF',.T.},{'04',.T.},{'NSF_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc part',.T.},{'Desc.part',.T.},{'Part.Desc.',.T.},{'Descricao do Participante',.T.},{'Descripcion Participante',.T.},{'Participant Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSG',.T.},{'01',.T.},{'NSG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSG',.T.},{'02',.T.},{'NSG_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Da Temporalidade',.T.},{'Codigo de la Temporalidad',.T.},{'Temporality Code',.T.},{'',.T.},{"ExistChav('NSG',M->NSG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSG","NSG_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSG',.T.},{'03',.T.},{'NSG_ANOS',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Anos',.T.},{'Anos',.T.},{'Years',.T.},{'Anos Apos Encerramento',.T.},{'Anos despues Cierre',.T.},{'Years after Closing',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSG',.T.},{'04',.T.},{'NSG_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Da Temporalidade',.T.},{'Desc de la Temporalidad',.T.},{'Temporality Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'01',.T.},{'NSH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'02',.T.},{'NSH_CACESS',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Acesso',.T.},{'Codigo del acceso',.T.},{'Access Code',.T.},{'',.T.},{"ExistChav('NSH',M->NSH_CACESS,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSH","NSH_CACESS")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'03',.T.},{'NSH_CGRUPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod grupo',.T.},{'Cod grupo',.T.},{'Group Code',.T.},{'Codigo do Grupo de Acesso',.T.},{'Codigo grupo de acceso',.T.},{'Access Group Code',.T.},{'',.T.},{"ExistCpo('NSJ',M->NSH_CGRUPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'04',.T.},{'NSH_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Escrit',.T.},{'Cod.Oficina',.T.},{'Office Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Office Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NSH_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'05',.T.},{'NSH_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome escrit',.T.},{'Nbr oficina',.T.},{'Office Name',.T.},{'Nome do Escritorio',.T.},{'Nombre de la oficina',.T.},{'Office Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NSH->NSH_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NSH->NSh_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'06',.T.},{'NSH_TIPOAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo acesso',.T.},{'Tipo acceso',.T.},{'Access Type',.T.},{'Tipo de Acesso',.T.},{'Tipo de acceso',.T.},{'Access Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Total;2=Somente Leitura',.T.},{'1=Total;2=Solamente lectura',.T.},{'1=Total;2=Reading Only',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSH',.T.},{'07',.T.},{'NSH_DGRUPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc grupo',.T.},{'Desc grupo',.T.},{'Group Desc',.T.},{'Desc do grupo de acesso',.T.},{'Desc del grupo de acceso',.T.},{'Access Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NSJ",1,XFILIAL("NSJ")+NSH->NSH_CGRUPO,"NSJ_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NSJ",1,XFILIAL("NSJ")+NSH->NSH_CGRUPO,"NSJ_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSI',.T.},{'01',.T.},{'NSI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSI',.T.},{'02',.T.},{'NSI_CACESS',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod acesso',.T.},{'Cod acceso',.T.},{'Access Code',.T.},{'Codigo do Acesso',.T.},{'Codigo del acceso',.T.},{'Access Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSI',.T.},{'03',.T.},{'NSI_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod part',.T.},{'Cod part',.T.},{'Part Code',.T.},{'Codigo do Participante',.T.},{'Codigo del participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NSI_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSI',.T.},{'04',.T.},{'NSI_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome part',.T.},{'Nombre parti',.T.},{'Partic Name',.T.},{'Nome do Participante',.T.},{'Nombre del participante',.T.},{'Employee Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("RD0",1,XFILIAL("RD0")+NSI->NSI_CPART ,"RD0_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NSI->NSI_CPART ,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'01',.T.},{'NSK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'02',.T.},{'NSK_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Armario',.T.},{'Codigo del Armario',.T.},{'Cabinet Code',.T.},{'',.T.},{"ExistChav('NSK',M->NSK_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSK","NSK_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'03',.T.},{'NSK_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao do Amario',.T.},{'Descripcion del Armario',.T.},{'Cabinet Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'04',.T.},{'NSK_CELULA',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Celulas',.T.},{'Celdas',.T.},{'Cells',.T.},{'Numero de Celulas',.T.},{'Numero de Celdas',.T.},{'Number of Cells',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'05',.T.},{'NSK_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod do esc',.T.},{'Cod oficina',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"vazio().or.ExistCpo('NS7',M->NSK_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSK',.T.},{'06',.T.},{'NSK_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome do esc',.T.},{'Nombre ofici',.T.},{'Firm Name',.T.},{'Nome do Escritorio',.T.},{'Nombre de la Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NSK->NSK_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NSK->NSK_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'01',.T.},{'NSL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch System',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'02',.T.},{'NSL_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Da Celula',.T.},{'Codigo de la Celda',.T.},{'Cell Code',.T.},{'',.T.},{"ExistChav('NSL',M->NSL_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSL","NSL_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'03',.T.},{'NSL_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Da Celula',.T.},{'Descrip. de la Celda',.T.},{'Cell Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'04',.T.},{'NSL_CARM',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod armario',.T.},{'Cod armario',.T.},{'Cabinet Code',.T.},{'Codigo do armario',.T.},{'Codigo del armario',.T.},{'Cabinet Code',.T.},{'@!',.T.},{"vazio().or.ExistCpo('NSK',M->NSL_CARM,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSK',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'05',.T.},{'NSL_DARM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc armario',.T.},{'Desc armario',.T.},{'Cabinet Desc',.T.},{'Descricao do Armario',.T.},{'Descripcion del Armario',.T.},{'Cabinet Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NSK' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NSK' + DUPLAS  + ')+NSL->NSL_CARM,' + DUPLAS  + 'NSK_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NSK",1,xFilial("NSK")+NSL->NSL_CARM,"NSK_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSL',.T.},{'06',.T.},{'NSL_ESCANI',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Escaninhos',.T.},{'Casilleros',.T.},{'Bins',.T.},{'Numero de Escaninhos',.T.},{'Numero de Casilleros',.T.},{'Number of Bins',.T.},{'@E 999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'01',.T.},{'NSM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'02',.T.},{'NSM_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NSM',M->NSM_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSM","NSM_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'03',.T.},{'NSM_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao do deposito',.T.},{'Descripcion del deposit',.T.},{'Warehouse Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'04',.T.},{'NSM_END',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Endereco',.T.},{'Direccion',.T.},{'Address',.T.},{'Endereco do deposito',.T.},{'Direccion del deposito',.T.},{'Warehouse Address',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'05',.T.},{'NSM_TEL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No.',.T.},{'Telefone do deposito',.T.},{'Telefono del deposito',.T.},{'Warehouse Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'06',.T.},{'NSM_CONTAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Contato',.T.},{'Contacto',.T.},{'Contact',.T.},{'Nome do Contato',.T.},{'Nombre del Contacto',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'07',.T.},{'NSM_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod escrit',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"vazio().or.ExistCpo('NS7',M->NSM_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'08',.T.},{'NSM_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome escri',.T.},{'Nombre ofici',.T.},{'Firm Name',.T.},{'Nome do Escritorio',.T.},{'Nombre de la Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NSM->NSM_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NSM->NSM_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSM',.T.},{'09',.T.},{'NSM_EMAIL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail do Contato',.T.},{'E-mail del Contacto',.T.},{'Contact E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'01',.T.},{'NSN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'02',.T.},{'NSN_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Escaninho',.T.},{'Codigo del Casillero',.T.},{'Bin Code',.T.},{'',.T.},{"ExistChav('NSN',M->NSN_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSN","NSN_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'03',.T.},{'NSN_NUMESC',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Num escan',.T.},{'Num casiller',.T.},{'Bin No.',.T.},{'Numero do Escaninho',.T.},{'Numero del Casillero',.T.},{'Bin Number',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'04',.T.},{'NSN_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao do Escaninho',.T.},{'Descripcion del Casillero',.T.},{'Bin Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'05',.T.},{'NSN_CCEL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod celula',.T.},{'Cod celda',.T.},{'Cell Code',.T.},{'Codigo Da Celula',.T.},{'Codigo De la Celda',.T.},{'Cell Code',.T.},{'',.T.},{"vazio().or.ExistCpo('NSL',M->NSN_CCEL,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSL',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'06',.T.},{'NSN_DCEL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc celula',.T.},{'Desc celda',.T.},{'Cell Desc.',.T.},{'Descricao Da Celula',.T.},{'Descripcion de la Celda',.T.},{'Cell Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NSL' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NSL' + DUPLAS  + ')+NSN->NSN_CCEL,' + DUPLAS  + 'NSL_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NSL",1,XFILIAL("NSL")+NSN->NSN_CCEL,"NSL_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'07',.T.},{'NSN_CARM',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod armario',.T.},{'Cod armario',.T.},{'Cabinet Code',.T.},{'Codigo do Armario',.T.},{'Codigo del Armario',.T.},{'Cabinet Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NSL' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NSL' + DUPLAS  + ')+NSN->NSN_CCEL,' + DUPLAS  + 'NSL_CARM' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NSL",1,XFILIAL("NSL")+NSN->NSN_CCEL,"NSL_CARM")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSN',.T.},{'08',.T.},{'NSN_DARM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc armario',.T.},{'Desc armario',.T.},{'Cabinet Desc',.T.},{'Descricao do Armario',.T.},{'Descripcion del Armario',.T.},{'Cabinet Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NSK",1,XFILIAL("NSK")+NSL->NSL_CARM,"NSK_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NSK",1,XFILIAL("NSK")+NSL->NSL_CARM,"NSK_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSO',.T.},{'01',.T.},{'NSO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSO',.T.},{'02',.T.},{'NSO_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código protocolo',.T.},{'Codigo comprobante',.T.},{'Protocol Code',.T.},{'',.T.},{"ExistChav('NSO',M->NSO_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSO","NSO_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSO',.T.},{'03',.T.},{'NSO_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do protocolo',.T.},{'Descripcion del comproban',.T.},{'Protocol Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSP',.T.},{'01',.T.},{'NSP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSP',.T.},{'02',.T.},{'NSP_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Pedido',.T.},{'Codigo Pedido',.T.},{'Order Code',.T.},{'',.T.},{"ExistChav('NSP',M->NSP_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSP","NSP_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSP',.T.},{'03',.T.},{'NSP_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Pedido',.T.},{'Descripcion Pedido',.T.},{'order Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSP',.T.},{'04',.T.},{'NSP_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Classificação Pedido',.T.},{'Clasificacion Pedido',.T.},{'Order Classification',.T.},{'',.T.},{'Pertence("12").OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Compensatoria;2=Indenizatoria',.T.},{'1=Compensacion;2=Indemnizacion',.T.},{'1=Compens.;2=Indemnif.',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'01',.T.},{'NSQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'02',.T.},{'NSQ_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Con',.T.},{'Cod Tipo Con',.T.},{'Con Type Cd',.T.},{'Código Tipo de Contrato',.T.},{'Codigo Tipo de Contrato',.T.},{'Contract Type Code',.T.},{'',.T.},{"ExistChav('NSQ',M->NSQ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSQ","NSQ_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'03',.T.},{'NSQ_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Con',.T.},{'Des Tipo Con',.T.},{'Con Type Des',.T.},{'Descrição Tipo Contrato',.T.},{'Descrip. Tipo Contrato',.T.},{'Contract Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'04',.T.},{'NSQ_PAGUNI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Pag. Único?',.T.},{'¿Pago unico?',.T.},{'Single Pay?',.T.},{'Pagamento Único',.T.},{'Pago unico',.T.},{'Single Pay',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'05',.T.},{'NSQ_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod.Moneda',.T.},{'Currency Cd',.T.},{'Código Moeda',.T.},{'Codigo moneda',.T.},{'Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO', M-> NSQ_CMOEDA, 1) .AND. (JAVLDCAMPO('NSQMASTER', 'NSQ_CMOEDA', 'CTO', 'CTO_BLOQ', '2' ))) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'06',.T.},{'NSQ_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moeda',.T.},{'Desc.Moneda',.T.},{'Currency Des',.T.},{'Descrição Moeda',.T.},{'Descripcion moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSQ->NSQ_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO', 1, xFilial('CTO') + NSQ->NSQ_CMOEDA, 'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSQ',.T.},{'07',.T.},{'NSQ_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSR',.T.},{'01',.T.},{'NSR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSR',.T.},{'02',.T.},{'NSR_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod. despesa Juridica',.T.},{'Cod. gasto Juridico',.T.},{'Legal Expense Code',.T.},{'',.T.},{"ExistChav('NSR',M->NSR_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSR","NSR_COD")',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSR',.T.},{'03',.T.},{'NSR_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc. despesa Juridica',.T.},{'Desc. gasto Juridico',.T.},{'Legal Expense Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSR',.T.},{'04',.T.},{'NSR_ATPROV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Atualiza Pro',.T.},{'Actualiza Pr',.T.},{'Update Prov.',.T.},{'Atualiza Provisao?',.T.},{'Actualiza Provision',.T.},{'Update Provision?',.T.},{'',.T.},{'Pertence("12").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSR',.T.},{'05',.T.},{'NSR_INTCTB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Int Ctbl/Fin',.T.},{'Int Ctbl/Fin',.T.},{'Int Ctb/Fin',.T.},{'Integração com CTBL/FIN?',.T.},{'¿Integrac. con CTBL/FIN?',.T.},{'Integration with CTB/FIN?',.T.},{'',.T.},{'Pertence("12").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(191) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'INCLUI.OR.Empty(NSR->NSR_INTCTB)',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'01',.T.},{'NSS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'System',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'02',.T.},{'NSS_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Do Rateio Grupos',.T.},{'Codigo Prorrateo Grupos',.T.},{'Group Apportionment Code',.T.},{'',.T.},{"ExistChav('NSS',M->NSS_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSS","NSS_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'03',.T.},{'NSS_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Particip',.T.},{'Cod Particip',.T.},{'Partic. Code',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{"Vazio() .Or. ExistCpo('RD0',M->NSS_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'04',.T.},{'NSS_CC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Centro Custo',.T.},{'Centro Costo',.T.},{'Cost Center',.T.},{'Centro de Custo',.T.},{'Centro de Costo',.T.},{'Cost Center',.T.},{'@!',.T.},{'Vazio().OR.(ExistCpo(' + SIMPLES + 'CTT' + SIMPLES + ',M->NSS_CC,1).AND.JAVLDCAMPO(' + DUPLAS  + 'NSSDETAIL' + DUPLAS  + ',' + SIMPLES + 'NSS_CC' + SIMPLES + ',' + SIMPLES + 'CTT' + SIMPLES + ',' + SIMPLES + 'CTT_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTTNSS',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'05',.T.},{'NSS_DCC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição CC',.T.},{'Descripc CC',.T.},{'CC Desc.',.T.},{'Descrição Centro de Custo',.T.},{'Descripcion Centro Costo',.T.},{'Cost Center Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTT' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTT' + DUPLAS  + ')+NSS->NSS_CC,' + DUPLAS  + 'CTT_DESC01' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSS',.T.},{'06',.T.},{'NSS_PERC',.T.},{'N',.T.},{6,.T.},{2,.T.},{'Perc. Rateio',.T.},{'Perc.Prorrat',.T.},{'Apport. Perc',.T.},{'Perc. Rateio',.T.},{'Porc. Prorrateo',.T.},{'Apportionment Perc.',.T.},{'@E 999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NST',.T.},{'01',.T.},{'NST_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NST',.T.},{'02',.T.},{'NST_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo grupo empresa',.T.},{'Codigo grupo empresa',.T.},{'Company Group Code',.T.},{'',.T.},{"ExistChav('NST',M->NST_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NST","NST_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NST',.T.},{'03',.T.},{'NST_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao grupo empresa',.T.},{'Descripcion grupo empresa',.T.},{'Company Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NST',.T.},{'04',.T.},{'NST_CEMPM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Emp Mae',.T.},{'Cod Emp Prin',.T.},{'Par Comp Cd',.T.},{'Codigo empresa mae',.T.},{'Codigo empresa principal',.T.},{'Parent Company Code',.T.},{'',.T.},{"(ExistCpo('NST',M->NST_CEMPM,1).AND.JA086VNST()).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSTNST',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'01',.T.},{'NSU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'02',.T.},{'NSU_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSU","NSU_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'03',.T.},{'NSU_SEQUEN',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Sequência',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequência',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'@9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"001"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'04',.T.},{'NSU_SEQORI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Seq Originad',.T.},{'Sec.Originad',.T.},{'Origin. Seq.',.T.},{'Seq Originada',.T.},{'Sec. Originada',.T.},{'Originated Seq.',.T.},{'@9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'05',.T.},{'NSU_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod Asun Jur',.T.},{'Legal Sub Cd',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NSU_CAJURI).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA162'), NSZ->NSZ_COD,'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'06',.T.},{'NSU_CFORNE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Fornec',.T.},{'Cod. Prov.',.T.},{'Sup. Code',.T.},{'Código Fornecedor',.T.},{'Codigo Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NSU_CFORNE).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA162'), NUQ->NUQ_CCORRE,'')",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'07',.T.},{'NSU_LFORNE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Fornce',.T.},{'Tda Prov',.T.},{'Sup. Store',.T.},{'Loja do Fornecedor',.T.},{'Tienda del Proveedor',.T.},{'Supplier Store',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NSU_CFORNE+M->NSU_LFORNE).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA162'), NUQ->NUQ_LCORRE,'')",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'08',.T.},{'NSU_NFORNE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Fornec',.T.},{'Nomb Prov.',.T.},{'Sup. Name',.T.},{'Nome do Fornecedor',.T.},{'Nombre del Proveedor',.T.},{'Supplier Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA162'),Posicione('SA2',1,xFilial('SA2')+NUQ->NUQ_CCORRE+NUQ->NUQ_LCORRE,'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NSU->NSU_CFORNE+NSU->NSU_LFORNE,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'09',.T.},{'NSU_INSTAN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instância',.T.},{'Instancia',.T.},{'Instance',.T.},{'Instância',.T.},{'Instancia',.T.},{'Instance',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(ISINCALLSTACK('JURA162'), NUQ->NUQ_INSTAN,'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=1st Instance; 2=2nd Instance; 3=Superior Court',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'10',.T.},{'NSU_CPADRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cont Padrão?',.T.},{'¿Cont. Est?',.T.},{'Def. Contr.?',.T.},{'Utilizar contrato padrão?',.T.},{'¿Utilizar contrato estan?',.T.},{'Uses default contract?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'11',.T.},{'NSU_CTCONT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Con',.T.},{'Cod Tipo Con',.T.},{'Con Tp Cd',.T.},{'Código Tipo Contrato',.T.},{'Codigo Tipo Contrato',.T.},{'Contract Type Code',.T.},{'',.T.},{"(ExistCpo('NSQ',M->NSU_CTCONT).AND.JurVldRest('NSQ',M->NSU_CTCONT)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSQ',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'12',.T.},{'NSU_DTCONT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Con',.T.},{'Des Tipo Con',.T.},{'Con Tp Desc',.T.},{'Descrição Tipo Contrato',.T.},{'Descrip Tipo Contrato',.T.},{'Contract Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JurGetDados('NSQ',1,XFILIAL('NSQ')+NSU->NSU_CTCONT,'NSQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurGetDados('NSQ',1,XFILIAL('NSQ')+NSU->NSU_CTCONT,'NSQ_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'13',.T.},{'NSU_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd.',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'J88ValMoed(M->NSU_CMOEDA)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'14',.T.},{'NSU_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição Moeda',.T.},{'Descrip. Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSU->NSU_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSU->NSU_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'15',.T.},{'NSU_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'16',.T.},{'NSU_DETALH',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Detalhamento',.T.},{'Detalle',.T.},{'Detailing',.T.},{'Detalhamento do Contrato',.T.},{'Detalle del Contrato',.T.},{'Contract Detailing',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'17',.T.},{'NSU_INIVGN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Início Vigên',.T.},{'Inicio Vigen',.T.},{'Ini.Valid.',.T.},{'Início Vigência Contrato',.T.},{'Inicio Vigencia Contrato',.T.},{'Contract ini.Valid.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'18',.T.},{'NSU_FIMVGN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Fim Vigência',.T.},{'Fin Vigencia',.T.},{'End Valid.',.T.},{'Final Vigência Contrato',.T.},{'Final Vigencia Contrato',.T.},{'Contract End Valid.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'19',.T.},{'NSU_NCAREN',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Dias Carenc.',.T.},{'Dias Per Car',.T.},{'Gr.Per. Days',.T.},{'Quantidade Dias Carencia',.T.},{'Cant. Dias Per. Carencia',.T.},{'Grace Period Days Amt',.T.},{'@E 999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NSU_FIMVGN"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'20',.T.},{'NSU_DCAREN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Fim Carenc.',.T.},{'Final Carenc',.T.},{'Gr.Per. End',.T.},{'Final Vigencia Carencia',.T.},{'Final Vigencia Carencia',.T.},{'Grace Period Valid. End',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'21',.T.},{'NSU_DESAUT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Desdo auto?',.T.},{'¿Desdo auto?',.T.},{'Aut. Break.?',.T.},{'Desdobramento Autómatico?',.T.},{'¿Desdoblamiento Automat?',.T.},{'Automatic Breakdown?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'22',.T.},{'NSU_FLGREJ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Reajustado',.T.},{'Reajustado',.T.},{'Adjusted',.T.},{'Reajustado',.T.},{'Reajustado',.T.},{'Adjusted',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSU',.T.},{'23',.T.},{'NSU_DTREAJ',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Reaj',.T.},{'Fch. Reaj.',.T.},{'Adjust. Date',.T.},{'Data Reaj',.T.},{'Fecha Reajuste',.T.},{'Adjustment Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSV',.T.},{'01',.T.},{'NSV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSV',.T.},{'02',.T.},{'NSV_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo da Classe',.T.},{'Codigo de la Clase',.T.},{'Category Code',.T.},{'',.T.},{"ExistChav('NSV',M->NSV_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSV","NSV_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSV',.T.},{'03',.T.},{'NSV_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao da classe',.T.},{'Descripcion de la clase',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSW',.T.},{'01',.T.},{'NSW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSW',.T.},{'02',.T.},{'NSW_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo da subclasse',.T.},{'Codigo de la subclase',.T.},{'Subclass Code',.T.},{'',.T.},{"ExistChav('NSW',M->NSW_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSW","NSW_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSW',.T.},{'03',.T.},{'NSW_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao da Subclasse',.T.},{'Descripcion de subclase',.T.},{'Subclass Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSW',.T.},{'04',.T.},{'NSW_CCLASS',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Classe',.T.},{'Cod.Clase',.T.},{'Cat.Code',.T.},{'Codigo da Classe',.T.},{'Codigo de la clase',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NSV',M->NSW_CCLASS,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'01',.T.},{'NSX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Ssytem Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'02',.T.},{'NSX_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'@!',.T.},{"ExistChav('NSX',M->NSX_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NSX","NSX_COD")',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'03',.T.},{'NSX_ASSUNT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Titulo',.T.},{'Titulo',.T.},{'Title',.T.},{'Titulo do Email',.T.},{'Titulo del Email',.T.},{'E-mail Title',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'04',.T.},{'NSX_QUERY',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Corpo E-mail',.T.},{'Cuerpo Email',.T.},{'E-mail Body',.T.},{'Corpo E-mail',.T.},{'Cuerpo E-mail',.T.},{'E-mail Body',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'05',.T.},{'NSX_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'06',.T.},{'NSX_TABFLG',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'@!',.T.},{"EXISTCPO( 'SX2',M->NSX_TABFLG,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'07',.T.},{'NSX_ORDEM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'Ordem do Indice',.T.},{'Orden del Indice',.T.},{'Index Order',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'08',.T.},{'NSX_CPOFLG',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Chave',.T.},{'Clave',.T.},{'Key',.T.},{'Chave',.T.},{'Clave',.T.},{'Key',.T.},{'@!',.T.},{'JurExistSX3(M->NSX_CPOFLG,.T.).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'09',.T.},{'NSX_INDICE',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Indice',.T.},{'Indice',.T.},{'Index',.T.},{'Indice',.T.},{'Indice',.T.},{'Index',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'10',.T.},{'NSX_HRINI',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora Inicio',.T.},{'Hora Inicio',.T.},{'Ini.Hour',.T.},{'Hora Inicio',.T.},{'Hora Inicio',.T.},{'Initial Hour',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'11',.T.},{'NSX_HRFIM',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora Final',.T.},{'Hora Final',.T.},{'Fin.Hour',.T.},{'Hora Final',.T.},{'Hora Final',.T.},{'Final Hour',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'12',.T.},{'NSX_INTERV',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Intervalo',.T.},{'Intervalo',.T.},{'Interval',.T.},{'Intervalo',.T.},{'Intervalo',.T.},{'Interval',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'13',.T.},{'NSX_ATIVO',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Ativo',.T.},{'Activo',.T.},{'Active',.T.},{'Ativo',.T.},{'Activo',.T.},{'Active',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'14',.T.},{'NSX_EMAIL',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Regra Destin',.T.},{'Regla Destin',.T.},{'Trg.Rule',.T.},{'Regra Destin',.T.},{'Regla Destin',.T.},{'Target Rule',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'15',.T.},{'NSX_LINK01',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ind E-mail',.T.},{'Ind E-mail',.T.},{'E-mail Index',.T.},{'Indice E-mail',.T.},{'Indice E-mail',.T.},{'E-mail Index',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'16',.T.},{'NSX_LINK02',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ind Destinat',.T.},{'Ind Destinat',.T.},{'Trg.Index',.T.},{'Indice Destinatario',.T.},{'Indice Destinatario',.T.},{'Target Index',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'17',.T.},{'NSX_CPOMAI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo Destin',.T.},{'Campo Destin',.T.},{'Trg.Field',.T.},{'Campo Destinatario',.T.},{'Campo Destinatario',.T.},{'Target Field',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSX',.T.},{'18',.T.},{'NSX_AGEND',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Agendame',.T.},{'Cdo Program.',.T.},{'Schedule Cod',.T.},{'Código do Agendamento',.T.},{'Cod Programacion',.T.},{'Schedule Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'01',.T.},{'NSY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'02',.T.},{'NSY_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Assunto',.T.},{'Cod Asunto',.T.},{'Matter Code',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NSY_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If (!Empty(NSZ->NSZ_COD),NSZ->NSZ_COD,M->NSZ_COD)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'035',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'03',.T.},{'NSY_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NSY',M->NSY_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSY","NSY_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'04',.T.},{'NSY_CPEVLR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Pedido',.T.},{'Cod Pedido',.T.},{'Order Code',.T.},{'Código do Pedido',.T.},{'Codigo del Pedido',.T.},{'Order Code',.T.},{'',.T.},{"ExistCpo('NSP',M->NSY_CPEVLR,1).AND.(JUR94NSPV('NSYMASTER','NSY_CAJURI')).AND.JurVldRest('NSP',M->NSY_CPEVLR)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSPNSY',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'05',.T.},{'NSY_DPEVLR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Pedido',.T.},{'Des Pedido',.T.},{'Order Desc.',.T.},{'Descrição Pedido',.T.},{'Descripcion Pedido',.T.},{'Order Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NSP' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NSP' + DUPLAS  + ')+NSY->NSY_CPEVLR,' + DUPLAS  + 'NSP_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NSP",1,xFilial("NSP")+NSY->NSY_CPEVLR,"NSP_DESC")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'06',.T.},{'NSY_CPROG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Prog',.T.},{'Cod Prog',.T.},{'Forec Code',.T.},{'Código do Prognóstico',.T.},{'Codigo de Pronostico',.T.},{'Forecasting Code',.T.},{'',.T.},{"(ExistCpo('NQ7',M->NSY_CPROG,1).AND.JurVldRest('NQ7',M->NSY_CPROG)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'07',.T.},{'NSY_DPROG',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Prog',.T.},{'Des Prog',.T.},{'Forec Desc',.T.},{'Descrição do Prognóstico',.T.},{'Descripcion de Pronostico',.T.},{'Forecasting Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQ7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQ7' + DUPLAS  + ')+NSY->NSY_CPROG,' + DUPLAS  + 'NQ7_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ7",1,xFilial("NQ7")+NSY->NSY_CPROG,"NQ7_DESC")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'08',.T.},{'NSY_CDECPE',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Decisão',.T.},{'Cod Decision',.T.},{'Decision Cd',.T.},{'Código da Decisão',.T.},{'Codigo de Decision',.T.},{'Decision Code',.T.},{'',.T.},{"(ExistCpo('NQQ',M->NSY_CDECPE,1).AND.JurVldRest('NQQ',M->NSY_CDECPE)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQQ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'09',.T.},{'NSY_DDECPE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Decisão',.T.},{'Des Decision',.T.},{'Decision Des',.T.},{'Descrição da Decisão',.T.},{'Descripcion de Decision',.T.},{'Decision Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQQ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQQ' + DUPLAS  + ')+NSY->NSY_CDECPE,' + DUPLAS  + 'NQQ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQQ",1,xFilial("NQQ")+NSY->NSY_CDECPE,"NQQ_DESC")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'10',.T.},{'NSY_CJUIZ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Juiz',.T.},{'Cod. Juez',.T.},{'Judge Code',.T.},{'Código do Juiz',.T.},{'Codigo del Juez',.T.},{'Judge Code',.T.},{'',.T.},{"(ExistCpo('NQH',M->NSY_CJUIZ,1).AND.JurVldRest('NQH',M->NSY_CJUIZ)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQHNSY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'11',.T.},{'NSY_DJUIZ',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc. Juiz',.T.},{'Desc. Juez',.T.},{'Judge Desc.',.T.},{'Descrição Juiz',.T.},{'Descripcion Juez',.T.},{'Judge Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQH',1,XFILIAL('NQH')+NSY->NSY_CJUIZ,'NQH_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQH',1,XFILIAL('NQH')+NSY->NSY_CJUIZ,'NQH_NOME')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'12',.T.},{'NSY_CENVOL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Envolvid',.T.},{'Cod Involuc',.T.},{'Involv Code',.T.},{'Código Envolvido',.T.},{'Codigo Involucrado',.T.},{'Involved Code',.T.},{'',.T.},{"(ExistCpo('NT9',M->NSY_CENVOL,1).AND.JAVLDNT9(FwFldGet('NSY_CENVOL'), FwFldGet('NSY_CAJURI') )).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT9NSY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'13',.T.},{'NSY_DENVOL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nom Envolvid',.T.},{'Nom Involuc',.T.},{'Inv.Par.Name',.T.},{'Nome do Envolvido',.T.},{'Nombre de Involucrado',.T.},{'Involved Party Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NT9' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NT9' + DUPLAS  + ')+NSY->NSY_CENVOL,' + DUPLAS  + 'NT9_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NT9",1,xFilial("NT9")+NSY->NSY_CENVOL,"NT9_NOME")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'14',.T.},{'NSY_CCOMON',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correcc.',.T.},{'Correction F',.T.},{'Cód Forma Correção Pedido',.T.},{'Cod Forma Corr. Pedido',.T.},{'Order Correction Form Cd',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CCOMON,1).And.JurValNW7(FwFldGet('NSY_CCOMON'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'15',.T.},{'NSY_DCOMON',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Descrição forma correção',.T.},{'Descrip. forma correccion',.T.},{'Correction form descripti',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CCOMON,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CCOMON,'NW7_DESC')",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'16',.T.},{'NSY_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Pedido c/ valor',.T.},{'Descrip Pedido c/ valor',.T.},{'Description Order w/value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'17',.T.},{'NSY_PEDATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Pedido',.T.},{'Fecha Pedido',.T.},{'Order Date',.T.},{'Data Valor Pedido',.T.},{'Fecha Valor Pedido',.T.},{'Order Value Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_PEDATA  , M->NSY_CMOPED })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_PEINVL') == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'18',.T.},{'NSY_DTJURO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Inter.',.T.},{'Interest Dt',.T.},{'Data Juros Pedido',.T.},{'Fecha Intereses Pedido',.T.},{'Order Interest Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'19',.T.},{'NSY_CMOPED',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cd',.T.},{'Código Moeda Pedido',.T.},{'Codigo Moneda Pedido',.T.},{'Order Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOPED', 'CTO', 'CTO_BLOQ', '2', {M->NSY_PEDATA, M->NSY_CMOPED} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_PEINVL') == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'20',.T.},{'NSY_DMOPED',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo Moeda Pedido',.T.},{'Simbolo Moneda Pedido',.T.},{'Order Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOPED,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOPED,'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'21',.T.},{'NSY_PEVLR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Pedido',.T.},{'Valor Pedido',.T.},{'Order Value',.T.},{'Valor Pedido',.T.},{'Valor Pedido',.T.},{'Order Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_PEINVL') == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'22',.T.},{'NSY_DTMULT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fch. Multa',.T.},{'Fine Date',.T.},{'Data Multa Pedido',.T.},{'Fecha Multa Pedido',.T.},{'Order Fine Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'23',.T.},{'NSY_PERMUL',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% Multa',.T.},{'% Multa',.T.},{'Fine %',.T.},{'% Multa Pedido',.T.},{'% Multa Pedido',.T.},{'Order Fine %',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'24',.T.},{'NSY_PEINVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Pedido Inest',.T.},{'Pedido Inest',.T.},{'Inest. Order',.T.},{'Pedido Inestimável',.T.},{'Pedido Inestimable',.T.},{'Inestimable Order',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'25',.T.},{'NSY_PESOMA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Soma Ped?',.T.},{'¿Suma Ped?',.T.},{'Sum Order?',.T.},{'Somar Valor Pedido',.T.},{'Sumar Valor Pedido',.T.},{'Sum Order Value',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'26',.T.},{'NSY_CCORPE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção do Pedido',.T.},{'Correccion del Pedido',.T.},{'Order Correction',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'27',.T.},{'NSY_CJURPE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Pedido',.T.},{'Interes Pedido',.T.},{'Order Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'28',.T.},{'NSY_MULATU',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Mult Atu',.T.},{'Vlr Mult Act',.T.},{'Up.Fine Vl.',.T.},{'Valor Multa Pedido Atualz',.T.},{'Valor Multa Pedido Actual',.T.},{'Up. Order Fine Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'29',.T.},{'NSY_PEVLRA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Current Vl',.T.},{'Valor Pedido Atualizado',.T.},{'Valor Pedido Actualizado',.T.},{'Updated Order Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'30',.T.},{'NSY_SPE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Sldo Orig Pd',.T.},{'Sldo Orig Pd',.T.},{'Order Orig B',.T.},{'Valor Saldo do Pedido',.T.},{'Valor Saldo de Pedido',.T.},{'Order Balance Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_PEVLR' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_PESOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_PEVLR,M->NSY_PESOMA,.F., ' + DUPLAS  + 'P' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'31',.T.},{'NSY_SAPE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'S Ped Atual',.T.},{'S Ped Actual',.T.},{'Upd. Or. Bal',.T.},{'Saldo Pedido Atualizado',.T.},{'Saldo Pedido Actualizado',.T.},{'Updated Order Balance',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_PEVLRA' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_PESOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_PEVLRA,M->NSY_PESOMA,.F.,' + DUPLAS  + 'PA' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'32',.T.},{'NSY_CFCOR1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção 1ª instânc',.T.},{'Forma Correccion 1ª Inst.',.T.},{'1st InstanceCorrectnForm',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFCOR1,1).And.JurValNW7(FwFldGet('NSY_CFCOR1'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'33',.T.},{'NSY_DFCOR1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correção',.T.},{'Correccion',.T.},{'Adjustment',.T.},{'Desc Correção 1ª  Instan',.T.},{'Desc Correccion 1ª  Inst',.T.},{'1st Inst Correct Descript',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCOR1,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCOR1,'NW7_DESC')",.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'34',.T.},{'NSY_V1DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data 1ª Inst',.T.},{'Fecha 1ª Ins',.T.},{'1st Inst Dt',.T.},{'Data da 1ª  Instância',.T.},{'Fecha de 1ª Instancia',.T.},{'1st Intance Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_V1DATA  , M->NSY_CMOIN1 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V1INVL') == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'35',.T.},{'NSY_DTJUR1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Inter.',.T.},{'Interest Dt',.T.},{'Data dos Juros 1ª  Inst',.T.},{'Fecha de Inter. 1ª Inst.',.T.},{'1st Inst Interest Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'36',.T.},{'NSY_CMOIN1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cd',.T.},{'Código Moeda 1ª Instância',.T.},{'Codigo Moneda 1ª Instanci',.T.},{'1st Instance Currency Cod',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOIN1', 'CTO', 'CTO_BLOQ', '2', {M->NSY_V1DATA , M-> NSY_CMOIN1} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V1INVL') == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'37',.T.},{'NSY_DMOIN1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo Moeda 1ª Instânc',.T.},{'Simbolo Moneda 1ª Instanc',.T.},{'1st Inst Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOIN1,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOIN1,'CTO_SIMB')",.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'38',.T.},{'NSY_DTMUL1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa 1ª Instância',.T.},{'Fecha Multa 1ª Instancia',.T.},{'1st instance fine date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'39',.T.},{'NSY_PERMU1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% Multa 1ª',.T.},{'% Multa 1ª',.T.},{'1st Fine %',.T.},{'% Multa 1ª  instância',.T.},{'% Multa 1ª  instancia',.T.},{'1st instance fine %',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'40',.T.},{'NSY_V1SOMA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Soma 1ª ?',.T.},{'Suma 1ª',.T.},{'Add 1st?',.T.},{'Somar Valor 1ª  Instância',.T.},{'Sumar Valor 1ª  Instancia',.T.},{'Add value 1st Instance',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'41',.T.},{'NSY_V1INVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'1ª Ins Inest',.T.},{'1ª Ins Inest',.T.},{'Inest 1st In',.T.},{'1ª  Instância Inestimável',.T.},{'1ª  Instancia Inestimable',.T.},{'Inestimable 1st Instance',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'42',.T.},{'NSY_V1VLR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor 1 Inst',.T.},{'Valor 1 Inst',.T.},{'1 Inst Vl',.T.},{'Valor 1ª  Instância',.T.},{'Valor 1ª  Instancia',.T.},{'First Instance Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V1INVL') == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'43',.T.},{'NSY_CCORP1',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção 1ª  Instância',.T.},{'Correccion 1ª  Instancia',.T.},{'1st Instance Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'44',.T.},{'NSY_CJURP1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros 1ª  Instância',.T.},{'Interes 1ª Instancia',.T.},{'First Inst. Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'45',.T.},{'NSY_MULAT1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Mult Atu',.T.},{'Vlr Mult Act',.T.},{'Up.Fine Vl.',.T.},{'Valor At da Multa 1ª',.T.},{'Valor Act de Multa 1ª',.T.},{'1st Fine Upd Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'46',.T.},{'NSY_V1VLRA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor Atual da 1ª  Instân',.T.},{'Valor Actual de 1  Inst.',.T.},{'1st Instance Updt Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'47',.T.},{'NSY_SV1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Saldo 1ª Ins',.T.},{'Saldo 1ª Ins',.T.},{'1st Ins Bal',.T.},{'Valor Saldo 1ª Instancia',.T.},{'Valor Saldo 1ª Instancia',.T.},{'1st Instance Balance Vl',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_V1VLR' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_V1SOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_V1VLR,M->NSY_V1SOMA,.F.,' + DUPLAS  + '1' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'48',.T.},{'NSY_SAV1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Sldo 1 Atual',.T.},{'Sldo 1 Act.',.T.},{'1 Updt Bl',.T.},{'Saldo 1ª Inst Atualizado',.T.},{'Saldo 1ª Inst Actualizado',.T.},{'Updated 1st Inst. Balance',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_V1VLRA' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_V1SOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_V1VLRA,M->NSY_V1SOMA,.F., ' + DUPLAS  + '1A' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'49',.T.},{'NSY_CFCOR2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção 2ª Instânc',.T.},{'Forma Correccion 2ª Inst.',.T.},{'2nd Instance CorrectnForm',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFCOR2,1).And.JurValNW7(FwFldGet('NSY_CFCOR2'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'50',.T.},{'NSY_DFCOR2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Descrição da Correção 2ª',.T.},{'Descrip de Corr 2ª',.T.},{'2nd Correction Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCOR2,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCOR2,'NW7_DESC')",.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'51',.T.},{'NSY_V2DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data 2ª Inst',.T.},{'Fch. 2ª Inst',.T.},{'2 Inst Date',.T.},{'Data da 2ª  Instância',.T.},{'Fecha de la 2ª  Instancia',.T.},{'2nd Inst Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_V2DATA  , M->NSY_CMOIN2 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V2INVL') == '2'",.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'52',.T.},{'NSY_DTJUR2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Inter.',.T.},{'Interest Dt',.T.},{'Data dos Juros 2ª  Inst',.T.},{'Fecha de Int. 2ª Inst',.T.},{'Sec Instance Inter. Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'53',.T.},{'NSY_CMOIN2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Codigo Moned',.T.},{'CurrencyCode',.T.},{'Codigo Moeda 2ª Instância',.T.},{'Codigo Moneda 2ª Instanci',.T.},{'2 Instance Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOIN2', 'CTO', 'CTO_BLOQ', '2', {M->NSY_V2DATA, M->NSY_CMOIN2} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V2INVL') == '2'",.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'54',.T.},{'NSY_DMOIN2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo Moeda 2ª Instânc',.T.},{'Simbolo Moneda 2ª Instanc',.T.},{'2nd Inst Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOIN2,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOIN2,'CTO_SIMB')",.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'55',.T.},{'NSY_DTMUL2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa 2ª  Instância',.T.},{'Fecha Multa 2ª  Instanc',.T.},{'Sec Instance Fine Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'56',.T.},{'NSY_PERMU2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% Multa 2ª',.T.},{'% Multa 2ª',.T.},{'2nd Fine %',.T.},{'% Multa 2ª instância',.T.},{'% Multa 2ª instancia',.T.},{'2nd instance fine %',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'57',.T.},{'NSY_V2SOMA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Soma 2ª ?',.T.},{'Suma 2ª',.T.},{'Sum 2nd?',.T.},{'Soma 2ª  Instância?',.T.},{'Suma 2ª  Instancia',.T.},{'Sum 2nd Instance?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'58',.T.},{'NSY_V2INVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'2ª Ins Inest',.T.},{'2ª Ins Inest',.T.},{'Inest 2nd In',.T.},{'Inestimável 2ª ?',.T.},{'Inestimable 2ª',.T.},{'Inestimable 2nd?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'59',.T.},{'NSY_V2VLR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor 2ª',.T.},{'Valor 2ª',.T.},{'2nd Vl',.T.},{'Valor da 2ª  Instância',.T.},{'Valor de 2ª Instancia',.T.},{'2nd Instance Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_V2INVL') == '2'",.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'60',.T.},{'NSY_CCORP2',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção 2ª  Instância',.T.},{'Correccion 2ª  Instancia',.T.},{'2nd Instance Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'61',.T.},{'NSY_CJURP2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros da 2ª  Instância',.T.},{'Interes de 2ª Instancia',.T.},{'Sec Inst. Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'62',.T.},{'NSY_MULAT2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Mult Atu',.T.},{'Vlr.Mult Act',.T.},{'Up.Fine Vl.',.T.},{'Valor At da Multa 2ª',.T.},{'Valor Act de Multa 2ª',.T.},{'2nd Fine Upd Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'63',.T.},{'NSY_V2VLRA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor actual',.T.},{'Curr.Value',.T.},{'Valor Atual da 2ª Instan',.T.},{'Valor actual de la 2ª Ins',.T.},{'Sec Inst Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'64',.T.},{'NSY_SV2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Saldo 2ª Ins',.T.},{'Saldo 2ª Ins',.T.},{'2nd Ins Bal',.T.},{'Valor Saldo 2ª Instancia',.T.},{'Valor Saldo 2ª Instancia',.T.},{'2nd Instance Balance Vl',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_V2VLR' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_V2SOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_V2VLR,M->NSY_V2SOMA,.F.,' + DUPLAS  + '2' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'65',.T.},{'NSY_SAV2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Sldo 2 Atual',.T.},{'Sldo 2 Act.',.T.},{'2 Updt Bl',.T.},{'Saldo 2ª Inst Atualizado',.T.},{'Saldo 2ª Inst Actualizado',.T.},{'Updated 2nd Inst. Balance',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_V2VLRA' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_V2SOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_V2VLRA,M->NSY_V2SOMA,.F.,' + DUPLAS  + '2A' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'66',.T.},{'NSY_CFCORT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Tribunal',.T.},{'Forma Correccion Tribunal',.T.},{'Court Correction Form',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFCORT,1).And.JurValNW7(FwFldGet('NSY_CFCORT'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'67',.T.},{'NSY_DFCORT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Descr Correção Tríbunal',.T.},{'Descr Correcc Tríbunal',.T.},{'Court Correction Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCORT,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCORC,'NW7_DESC')",.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'68',.T.},{'NSY_TRDATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Trib.',.T.},{'Fch. Trib.',.T.},{'Court Date',.T.},{'Data Tribunal Superior',.T.},{'Fch. Tribunal Superior',.T.},{'Higher Court Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_TRDATA  , M->NSY_CMOTRI })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_TRINVL') == '2'",.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'69',.T.},{'NSY_DTJURT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Inter.',.T.},{'Interest Dt',.T.},{'Data dos Juros Tríbunal',.T.},{'Fecha de Inter. Tribunal',.T.},{'Court Interest Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'70',.T.},{'NSY_CMOTRI',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cod',.T.},{'Código Moeda Tribunal Sup',.T.},{'Codigo Moneda Tribunal Sp',.T.},{'Sup Court Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOTRI', 'CTO', 'CTO_BLOQ', '2', {M->NSY_TRDATA, M->NSY_CMOTRI} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_TRINVL') == '2'",.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'71',.T.},{'NSY_DMOTRI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo Moeda Tribunal',.T.},{'Simbolo Moneda Tribunal',.T.},{'Court Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOTRI,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOTRI,'CTO_SIMB')",.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'72',.T.},{'NSY_DTMUTR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fch. Multa',.T.},{'Fine Date',.T.},{'Data Multa Tribunal Sup',.T.},{'Fecha Multa Tribunal Sup',.T.},{'High Court Fine Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'73',.T.},{'NSY_PERMUT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% Multa Trib',.T.},{'% Multa Trib',.T.},{'HiCrtFine %',.T.},{'% de Multa Tribunal Sup.',.T.},{'% de Multa Tribunal Sup.',.T.},{'Higher Court Fine %',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'74',.T.},{'NSY_TRSOMA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Soma Trib?',.T.},{'¿Suma Trib?',.T.},{'Sum Court?',.T.},{'Somar Valor Tribunal',.T.},{'Sumar Valor Tribunal',.T.},{'Sum Court Value',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'75',.T.},{'NSY_TRINVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Trib Inest',.T.},{'Trib Inest',.T.},{'Inest Court',.T.},{'Vlr Tribunal Inestimavel',.T.},{'Val Tribunal Inestimable',.T.},{'Inestimable Court Vl',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'76',.T.},{'NSY_TRVLR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Trib.',.T.},{'Valor Trib.',.T.},{'Court Value',.T.},{'Valor Tribunal Superior',.T.},{'Valor Tribunal Superior',.T.},{'Superior Court Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_TRINVL') == '2'",.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'77',.T.},{'NSY_CCORPT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Tribunal Sup',.T.},{'Correccion Tribunal Sup',.T.},{'Higher Court Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'78',.T.},{'NSY_CJURPT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Tribunal Superior',.T.},{'Interes Tribunal Superior',.T.},{'Sup Court Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'79',.T.},{'NSY_VLRMUT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Mult At',.T.},{'Vlr Mult Pe',.T.},{'Vl Req Fine',.T.},{'Valor Multa Pedido',.T.},{'Valor Multa Pedido',.T.},{'Order FIne Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'80',.T.},{'NSY_TRVLRA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Current Valu',.T.},{'Valor Atual do Tribunal',.T.},{'Valor Actual del Tribunal',.T.},{'Court Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'81',.T.},{'NSY_STR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Saldo Trib',.T.},{'Saldo Trib',.T.},{'Court Balan.',.T.},{'Saldo Org Tribunal Super',.T.},{'Saldo Org Tribunal Super',.T.},{'HIgher Court Org Balance',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_TRVLR' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_TRSOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_TRVLR,M->NSY_TRSOMA,.F.,' + DUPLAS  + 'T' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'82',.T.},{'NSY_SATR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'S Trib Atual',.T.},{'S Trib Actua',.T.},{'Upd. Court B',.T.},{'Saldo Trib Atualizado',.T.},{'Saldo Trib Actualizado',.T.},{'Updated Court Balance',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_TRVLRA' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_TRSOMA=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_TRVLRA,M->NSY_TRSOMA,.F.,' + DUPLAS  + 'TA' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'83',.T.},{'NSY_DTULAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Últ At',.T.},{'Fch. Ult Act',.T.},{'L Upd Date',.T.},{'Data Última Atualização',.T.},{'Fch. Ultima Actualizacion',.T.},{'Last Update Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'84',.T.},{'NSY_CFCORC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Contingênc',.T.},{'Forma Correccion Conting',.T.},{'Contingency Correctn Form',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFCORC,1).And.JurValNW7(FwFldGet('NSY_CFCORC'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'85',.T.},{'NSY_DFCORC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Descr Correção Contingên',.T.},{'Descr Correcc Contingen',.T.},{'Conting Correction Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCORC,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCORC,'NW7_DESC')",.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'86',.T.},{'NSY_DTCONT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Cont.',.T.},{'Fecha Cont.',.T.},{'Cont. Date',.T.},{'Data Contingência',.T.},{'Fecha Contingencia',.T.},{'Contingency Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTCONT  , M->NSY_CMOCON })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_INECON') == '2'",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'87',.T.},{'NSY_DTJURC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Inter.',.T.},{'Interest Dt',.T.},{'Data Juros Contingência',.T.},{'Fecha Interes Contingenci',.T.},{'Cont.Interest Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'88',.T.},{'NSY_CMOCON',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Codigo Moned',.T.},{'CurrencyCode',.T.},{'Código Moeda Contingência',.T.},{'Codigo Moneda Conting.',.T.},{'Contingency Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOCON', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTCONT, M->NSY_CMOCON} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_INECON') == '2'",.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'89',.T.},{'NSY_DMOCON',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Contingência',.T.},{'Simb Moneda Contingencia',.T.},{'Contingency Currency Symb',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOCON,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOCON,'CTO_SIMB')",.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'90',.T.},{'NSY_DTMULC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa Cont',.T.},{'Fecha Multa de Multa Cont',.T.},{'Fine Date of Cont Fine',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'91',.T.},{'NSY_PERMUC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% Multa Cont',.T.},{'% Multa Cont',.T.},{'Cont.Fine %',.T.},{'% Multa da Contingência',.T.},{'% Multa de Contingencia',.T.},{'Cont.Fine %',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'92',.T.},{'NSY_SOMCON',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Soma Cont?',.T.},{'Suma Cont?',.T.},{'Sum Cont?',.T.},{'Soma Contingência ?',.T.},{'Soma Contingencia',.T.},{'Sum Contingency ?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'93',.T.},{'NSY_INECON',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Contig Inest',.T.},{'Contig Inest',.T.},{'Inest Cont',.T.},{'Contingência Inestimável',.T.},{'Contingencia Inestimable',.T.},{'Inestimable Contingency',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'94',.T.},{'NSY_VLCONT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Contin',.T.},{'Valor Contin',.T.},{'Contin Value',.T.},{'Valor Contingência',.T.},{'Valor Contingencia',.T.},{'Contingency Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NSY_INECON') == '2'",.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'95',.T.},{'NSY_CCORPC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Contingência',.T.},{'Correcion Contingencia',.T.},{'Contingency Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'96',.T.},{'NSY_CJURPC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Contingência',.T.},{'Interes Contingencia',.T.},{'Conting Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'97',.T.},{'NSY_MULATC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Mult Atu',.T.},{'Vlr Mult Act',.T.},{'Up.Fine Vl.',.T.},{'Valor Multa Contingência',.T.},{'Valor Multa Contingencia',.T.},{'Contingency Fine Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'98',.T.},{'NSY_VLCONA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Act.',.T.},{'Current Vl',.T.},{'Valor Atual da Contingênc',.T.},{'Valor Actual de Contigenc',.T.},{'Contingency Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'99',.T.},{'NSY_SLCONT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Saldo Contin',.T.},{'Saldo Contin',.T.},{'Cont Balance',.T.},{'Valor Saldo Orig Conting',.T.},{'Valor Saldo Orig Conting',.T.},{'Conting Orig Balance Vl',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_VLCONT' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_SOMCON=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_VLCONT,M->NSY_SOMCON,.F.,' + DUPLAS  + 'C' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A0',.T.},{'NSY_SLCONA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'S Cont Atual',.T.},{'S Cont Actua',.T.},{'Upd. Cont Ba',.T.},{'Saldo Conting Atualizado',.T.},{'Saldo Conting Actualizado',.T.},{'Updated Contingency Balan',.T.},{'@E 99,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JUR94G(' + SIMPLES + 'NSY_VLCONA' + SIMPLES + ',' + SIMPLES + 'NSY' + SIMPLES + ',M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'NSY_SOMCON=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ',M->NSY_VLCONA,M->NSY_SOMCON,.F.,' + DUPLAS  + 'CA' + DUPLAS  + '),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A1',.T.},{'NSY_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'Codigo do Cliente',.T.},{'Codigo de Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NSY_CAJURI,'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NSY->NSY_CAJURI,'NSZ_CCLIEN')",.T.},{'001',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A2',.T.},{'NSY_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do cliente',.T.},{'Tienda del cliente',.T.},{'Client Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NSY_CAJURI,'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NSY->NSY_CAJURI,'NSZ_LCLIEN')",.T.},{'002',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A3',.T.},{'NSY_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razão Social do Cliente',.T.},{'Razon Social del Cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A4',.T.},{'NSY_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm Caso',.T.},{'Num Caso',.T.},{'Case Nr',.T.},{'Número do Caso',.T.},{'Numero del Caso',.T.},{'Case Nr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NSY_CAJURI,'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NSY->NSY_CAJURI,'NSZ_NUMCAS')",.T.},{'036',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A5',.T.},{'NSY_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S95',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA095CASO()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A6',.T.},{'NSY_PATIVO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Polo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NSY_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NSY->NSY_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A7',.T.},{'NSY_PPASSI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Polo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NSY_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NSY->NSY_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A8',.T.},{'NSY_DSITUA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação do Processo',.T.},{'Situacion del Proceso',.T.},{'Process Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),JURA095SIT(POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NSY_CAJURI,'NSZ_SITUAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+NSY->NSY_CAJURI,'NSZ_SITUAC'))",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'A9',.T.},{'NSY_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Nr',.T.},{'Número do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NSY_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,xFilial('NUQ')+NSY->NSY_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B0',.T.},{'NSY_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Distrib',.T.},{'Fc Distrib',.T.},{'Distrib. Dt.',.T.},{'Data de Distribuição',.T.},{'Fecha de Distribucion',.T.},{'Distribution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NSY_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NSY_CAJURI+'1','NUQ_DTDIST'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NSY->NSY_CAJURI+'1','NUQ_DTDIST')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B1',.T.},{'NSY_CALMUL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Multa?',.T.},{'¿Calc Multa?',.T.},{'Calc Fine?',.T.},{'Calc Multa da Contingên ?',.T.},{'¿Calc Multa de Contingen?',.T.},{'Calc Conting Fine ?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B2',.T.},{'NSY_CFCMUL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Mlt Pedido',.T.},{'Forma Correccion Mlt Ped.',.T.},{'Order Fine Correction For',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFCMUL,1).And.JurValNW7(FwFldGet('NSY_CFCMUL'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B3',.T.},{'NSY_DFCMUL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correção',.T.},{'Des. Correc.',.T.},{'Correction D',.T.},{'Descricao Multa Pedido',.T.},{'Descripcion Multa Pedido',.T.},{'Order Fine Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFCMUL,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B4',.T.},{'NSY_DTAMUL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa Ped',.T.},{'Fch Multa de la multa ped',.T.},{'Order Fine Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTAMUL  , M->NSY_CMOEMU})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B5',.T.},{'NSY_DTINCM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inciden',.T.},{'Fecha Incid',.T.},{'Incid Dt',.T.},{'Data Incid Multa Pedido',.T.},{'Fecha Incid Multa pedido',.T.},{'Order Fine Incid. Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B6',.T.},{'NSY_CMOEMU',.T.},{'C',.T.},{2,.T.},{0,.T.},{'C. Moeda Mul',.T.},{'C. Moneda Mu',.T.},{'Fine Curr. C',.T.},{'Codigo Moeda Multa Pedido',.T.},{'Codigo moneda multa pedid',.T.},{'Order Fine Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEMU', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTAMUL, M->NSY_CMOEMU} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B7',.T.},{'NSY_SIMBMM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moe Mul',.T.},{'Simb Mon Mul',.T.},{'Fine Cur Sym',.T.},{'Símb Moeda Multa Pedido',.T.},{'Simb Mon Multa Pedido',.T.},{'Order Fine Currency Symbo',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEMU,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B8',.T.},{'NSY_VLRMUL',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Multa',.T.},{'Valor Multa',.T.},{'Fine Value',.T.},{'Valor Multa da Multa Ped',.T.},{'Valor Multa de Multa Ped',.T.},{'Ped Fine Fine Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'B9',.T.},{'NSY_CCORMP',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Multa Pedido',.T.},{'Correccion Multa Pedido',.T.},{'Order Fine Correction',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C0',.T.},{'NSY_CJURMP',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Multa Pedido',.T.},{'Interes. Multa Pedido',.T.},{'Order Fine Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C1',.T.},{'NSY_MUATUA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor At da Multa Pedido',.T.},{'Valor Act de Multa Pedido',.T.},{'Order Fee Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C2',.T.},{'NSY_CJUROS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Juros?',.T.},{'Calc.Int.',.T.},{'Inter Calc.?',.T.},{'Calcula Juros do Pedido ?',.T.},{'Calc. Interes Pedido',.T.},{'Calc. Order Interest?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C3',.T.},{'NSY_FCJURO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F.Correccion',.T.},{'Correct F.',.T.},{'Forma Correção Jrs Pedido',.T.},{'Forma Correcc Int Pedido',.T.},{'Order Inter Correc Method',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_FCJURO,1).And.JurValNW7(FwFldGet('NSY_FCJURO'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C4',.T.},{'NSY_DFCJUR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correcao',.T.},{'Desc.correcc',.T.},{'Correc Des',.T.},{'Desc Correcao Jrs Pedido',.T.},{'Desc Correc Interes Pedid',.T.},{'Order Intere Correc Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_FCJURO,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C5',.T.},{'NSY_DTJURJ',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha intere',.T.},{'Interes Dt',.T.},{'Dt Juros dos Juros Pedido',.T.},{'Fch Inter de interes Pedi',.T.},{'Order Interest Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTJURJ  , M->NSY_CMOEJU })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C6',.T.},{'NSY_DTINJU',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Juros Pedido',.T.},{'Fch Incid Interes Pedido',.T.},{'Order Interest Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C7',.T.},{'NSY_CMOEJU',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cod',.T.},{'Cod. Moeda Juros',.T.},{'Cod Moneda Intereses',.T.},{'Inter.Curr.Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEJU', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTJURJ , M->NSY_CMOEJU} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C8',.T.},{'NSY_SIMBMJ',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Juros Pedido',.T.},{'Simb Moneda Inter Pedido',.T.},{'Order Inter. Cur. Sym.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEJU,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'C9',.T.},{'NSY_VLRJUR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor Juros do Pedido',.T.},{'Valor Inter de Pedido',.T.},{'Order Interest Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D0',.T.},{'NSY_CCORJP',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Juros Pedido',.T.},{'Correc Intereses Pedido',.T.},{'Order Interest Correction',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D1',.T.},{'NSY_CJURJP',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros dos Juros do Pedido',.T.},{'Inter. de Interes de Ped.',.T.},{'Order Interest Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D2',.T.},{'NSY_JURATU',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor At do Juros Pedido',.T.},{'Valor Actual de Inter Ped',.T.},{'Order Inter Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CCOMON'))",.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D3',.T.},{'NSY_TOTPED',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Orig.',.T.},{'Total Orig.',.T.},{'Orig Total',.T.},{'Total Original Pedido',.T.},{'Total Original Pedido',.T.},{'Order Original Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_PEVLR,M->NSY_VLRMUL, M->NSY_VLRJUR),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D4',.T.},{'NSY_TOPEAT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Atual',.T.},{'Total Actual',.T.},{'Curren Total',.T.},{'Total Atual Pedido',.T.},{'Total Actual Pedido',.T.},{'Order Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_PEVLRA,M->NSY_MUATUA, M->NSY_JURATU),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D5',.T.},{'NSY_CAMUL1',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Multa?',.T.},{'¿Calc Multa?',.T.},{'Calc Fine?',.T.},{'Calculo Multa 1ª  Instânc',.T.},{'Calculo Multa 1ª  Instanc',.T.},{'1st Inst Fine Calculation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D6',.T.},{'NSY_CFJUR1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Multa 1ª',.T.},{'Forma Correccion Multa 1ª',.T.},{'1st Fine Correction Form',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFJUR1,1).And.JurValNW7(FwFldGet('NSY_CFJUR1'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D7',.T.},{'NSY_DFCMU1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correção',.T.},{'Des. Correc.',.T.},{'Correction D',.T.},{'Descri Correção Mlta 1ª',.T.},{'Descr. Correccion Mlta 1ª',.T.},{'1st Fine Correction Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFJUR1,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D8',.T.},{'NSY_DTMUT1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa 1ª In',.T.},{'Fc Multa de Multa 1ª Inst',.T.},{'First Fine Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTMUT1  , M->NSY_CMOEM1 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'D9',.T.},{'NSY_DTINC1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Multa 1ª  Inst',.T.},{'Fch Incid Multa 1ª  Inst',.T.},{'Sec Inst Fine Incid Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E0',.T.},{'NSY_CMOEM1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cod',.T.},{'Codigo Moeda Multa 1ª Int',.T.},{'Codigo Moneda Multa 1ª In',.T.},{'Curr Code Fine 1st Instan',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEM1', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTMUT1, M->NSY_CMOEM1} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E1',.T.},{'NSY_SIMBM1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Multa 1ª Inst',.T.},{'Simb Mon Multa 1ª Inst',.T.},{'Lower court int. cur. sym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEM1,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E2',.T.},{'NSY_VLRMU1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr Multa',.T.},{'Vlr Multa',.T.},{'Fine Vl.',.T.},{'Valor Multa da Multa 1ª',.T.},{'Valor Multa de Multa 1ª',.T.},{'First FIne Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E3',.T.},{'NSY_CCORM1',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Multa 1ª Instânc',.T.},{'Correc. Multa 1ª Instanc.',.T.},{'1st Instance Fine Correct',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E4',.T.},{'NSY_CJURM1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Multa 1ª  Instância',.T.},{'Interes Multa 1ª Instanc.',.T.},{'First Inst Fine Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E5',.T.},{'NSY_MUATU1',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Multa Atual',.T.},{'Multa Actual',.T.},{'Curr Fine',.T.},{'Multa Atual da Multa 1ª',.T.},{'Multa Actual de Multa 1ª',.T.},{'First Fine Curr Fine',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E6',.T.},{'NSY_CJURO1',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Juros?',.T.},{'Calc.Int.',.T.},{'Inter Calc.?',.T.},{'Calculo Juros 1ª  Inst ?',.T.},{'Calc. Interes 1ª  Inst',.T.},{'Interest Calc. 1st Inst.?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E7',.T.},{'NSY_FCJUR1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correcc.',.T.},{'Correct F.',.T.},{'Forma Correção Juros 1ª',.T.},{'Forma Correccion Int 1ª',.T.},{'First Interest Correc Met',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_FCJUR1,1).And.JurValNW7(FwFldGet('NSY_FCJUR1'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E8',.T.},{'NSY_DFCJU1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correcao',.T.},{'Correccion',.T.},{'Adjustment',.T.},{'Descr Correcao Juros 1ª',.T.},{'Descr Correc Interes 1ª',.T.},{'1st Interest Correct Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_FCJUR1,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'E9',.T.},{'NSY_DTJU1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha intere',.T.},{'Interes Dt',.T.},{'Dta Juros dos Juros 1ª',.T.},{'Fch Interes de interes 1ª',.T.},{'First Interest Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTJU1  , M->NSY_CMOEJ1 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F0',.T.},{'NSY_DTINJ1',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Juros 1ª  Inst',.T.},{'Fch Incid Interes 1ª  Ins',.T.},{'First Inst Inter Incid Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F1',.T.},{'NSY_CMOEJ1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Cod. Moneda',.T.},{'Curr Code',.T.},{'Código Moeda Juros 1ª Ins',.T.},{'Cod. Moneda Inter 1ª Inst',.T.},{'Curr Code Inter 1st Inst',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEJ1', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTJU1, M-> NSY_CMOEJ1} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F2',.T.},{'NSY_SIMBJ1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolos',.T.},{'Symbol',.T.},{'Símb Moeda Juros 1ª  Inst',.T.},{'Simb Moneda Int 1ª  Ins',.T.},{'Lower court int. cur. sym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEJ1,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F3',.T.},{'NSY_VLRJU1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Juros',.T.},{'Valor Inter.',.T.},{'Interes Valu',.T.},{'Valor Juros da 1ª Instânc',.T.},{'Valor Inter de 1ª Instanc',.T.},{'First Inst Inter Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F4',.T.},{'NSY_CCORJ1',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Juros 1ª Instânc',.T.},{'Correc Intereses 1ª Inst.',.T.},{'1st Inst Interest Correct',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F5',.T.},{'NSY_CJURJ1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros dos Juros 1ª Instân',.T.},{'Inter de los Inter 1ª Ins',.T.},{'Inter. of Inter. 1st Inst',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR1'))",.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F6',.T.},{'NSY_JUATU1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor At do Juros 1ª',.T.},{'Valor Act de Inter. 1ª',.T.},{'First Inter Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F7',.T.},{'NSY_TOTOR1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Orig.',.T.},{'Total Orig.',.T.},{'Orig Total',.T.},{'Total Atual 1ª',.T.},{'Total Actual 1ª',.T.},{'First Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_V1VLR,M->NSY_VLRMU1, M->NSY_VLRJU1),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F8',.T.},{'NSY_TOTAT1',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Atual',.T.},{'Total Actual',.T.},{'Curren Total',.T.},{'Total Atual 1ª',.T.},{'Total Actual 1ª',.T.},{'First Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_V1VLRA,M->NSY_MUATU1, M->NSY_JUATU1),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'F9',.T.},{'NSY_CAMUL2',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Multa?',.T.},{'¿Calc Multa?',.T.},{'Calc Fine?',.T.},{'Calculo Multa 2ª  Instânc',.T.},{'Calculo Multa 2ª  Instanc',.T.},{'2nd Inst Fine Calculation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G0',.T.},{'NSY_CFMUL2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Multa 2 ª',.T.},{'Forma Correccion Multa 2',.T.},{'2nd Fine Correction Form',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFMUL2,1).And.JurValNW7(FwFldGet('NSY_CFMUL2'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G1',.T.},{'NSY_DFCMU2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correção',.T.},{'Desc.correcc',.T.},{'Correc Des',.T.},{'Descr Correção Multa 2ª',.T.},{'Descr Correc Multa 2ª',.T.},{'Sec Fine Correction Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFMUL2,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G2',.T.},{'NSY_DTMUT2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa 2ª In',.T.},{'Fc Multa de Multa 2ª Inst',.T.},{'Sec Fine Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTMUT2  , M->NSY_CMOEM2 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G3',.T.},{'NSY_DTINC2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Multa 2ª  Inst',.T.},{'Fch Incid Multa 2ª  Inst',.T.},{'Sec Inst Inter Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G4',.T.},{'NSY_CMOEM2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo moned',.T.},{'Currency Cod',.T.},{'Codigo Moeda Multa 2ª Ins',.T.},{'Codigo moneda multa 2ª I',.T.},{'Curr Code Fine 2nd Instan',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEM2', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTMUT2, M->NSY_CMOEM2} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G5',.T.},{'NSY_SIMBM2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Multa 2ª Inst',.T.},{'Sim Mon. Multa 2ª Inst',.T.},{'Appel court int. cur. sy',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEM2,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G6',.T.},{'NSY_VLRMU2',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor Multa',.T.},{'Valor Multa',.T.},{'Fine Value',.T.},{'Valor Multa da Multa 2ª',.T.},{'Valor Multa de Multa 2ª',.T.},{'Sec Fine Fine Value',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G7',.T.},{'NSY_CCORM2',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Multa 2ª  Instân',.T.},{'Correc. Multa 2ª  Instanc',.T.},{'2nd Instance Fine Correct',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G8',.T.},{'NSY_CJURM2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Multa 2ª  Instância',.T.},{'Interes Multa 2ª Instanc.',.T.},{'Sec Inst Fine Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'G9',.T.},{'NSY_MUATU2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Multa Atual da Multa 2ª',.T.},{'Multa Actual de Multa 2ª',.T.},{'Sec Fine Current Fine',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H0',.T.},{'NSY_CJURO2',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Juros?',.T.},{'Calc.Int.',.T.},{'Inter Calc.?',.T.},{'Calcula Juros 2ª Inst ?',.T.},{'Calc. Interes 2ª  Inst',.T.},{'Interest Calc. 2nd Inst.?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H1',.T.},{'NSY_FCJUR2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correcc.',.T.},{'Correct F.',.T.},{'Forma Correção Juros 2ª',.T.},{'Forma Correccion Int 2ª',.T.},{'Sec Interect Correc Met',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_FCJUR2,1).And.JurValNW7(FwFldGet('NSY_FCJUR2'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H2',.T.},{'NSY_DFCJU2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correcao',.T.},{'Desc.correcc',.T.},{'Correc Des',.T.},{'Descr Correcao Juros 2ª',.T.},{'Descr correc interes 2ª',.T.},{'Sec Interest Correc Descr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_FCJUR2,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H3',.T.},{'NSY_DTJU2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha intere',.T.},{'Interes Dt',.T.},{'Dta Juros dos Juros 2ª',.T.},{'Fch Interes de interes 2ª',.T.},{'Second Interest Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTJU2  , M->NSY_CMOEJ2 })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H4',.T.},{'NSY_DTINJ2',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Juros 2ª  Inst',.T.},{'Fch Incid Interes 2ª  Ins',.T.},{'Sec Inst Inter Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H5',.T.},{'NSY_CMOEJ2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Cod. Moneda',.T.},{'Curr Code',.T.},{'Código Moeda Juros 2ª Ins',.T.},{'Cod. Moneda Inter 2ª Ins',.T.},{'Curr Code Inter 2nd Inst',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEJ2', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTJU2, M->NSY_CMOEJ2} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H6',.T.},{'NSY_SIMBJ2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Juros 2ª  Inst',.T.},{'Simb Moneda Int 2ª  Ins',.T.},{'Appel court int. cur. sy',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEJ2,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H7',.T.},{'NSY_VLRJU2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Juros',.T.},{'Valor Inter.',.T.},{'Interes Valu',.T.},{'Valor Juros da 2ª Instânc',.T.},{'Valor Inter de 2ª Instanc',.T.},{'Sec Inst Inter Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H8',.T.},{'NSY_CCORJ2',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Juros 2ª  Instân',.T.},{'Correc Intereses 2ª Inst.',.T.},{'2nd Insterest Correct',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'H9',.T.},{'NSY_CJURJ2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros dos Juros 2ª  Instâ',.T.},{'Inter. de Inter. 2ª Inst.',.T.},{'Sec Inst. Interes Interes',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCOR2'))",.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I0',.T.},{'NSY_JUATU2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor actual',.T.},{'Curr.Value',.T.},{'Valor At do Juros 2ª',.T.},{'Valor Act de Inter. 2ª',.T.},{'Sec Inter Current Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I1',.T.},{'NSY_TOTOR2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Orig.',.T.},{'Total Orig.',.T.},{'Orig Total',.T.},{'Total Atual 2ª',.T.},{'Total Actual 2ª',.T.},{'Sec Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_V2VLR,M->NSY_VLRMU2, M->NSY_VLRJU2),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I2',.T.},{'NSY_TOTAT2',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Atual',.T.},{'Total Actual',.T.},{'Curren Total',.T.},{'Total Atual 2ª',.T.},{'Total Actual 2ª',.T.},{'Sec Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_V2VLRA,M->NSY_MUATU2, M->NSY_JUATU2),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I3',.T.},{'NSY_CAMULT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Multa?',.T.},{'¿Calc Multa?',.T.},{'Calc Fine?',.T.},{'Calcula Multa Tríbunal ?',.T.},{'¿Calcula Multa Tríbunal?',.T.},{'Calculate Court Fine ?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I4',.T.},{'NSY_CFMULT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correc.',.T.},{'Correction F',.T.},{'Forma Correção Mlta Trib',.T.},{'Forma Correccion Mlta Tr.',.T.},{'Court Fine Correction For',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFMULT,1).And.JurValNW7(FwFldGet('NSY_CFMULT'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I5',.T.},{'NSY_DFCMUT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correção',.T.},{'Desc.correcc',.T.},{'Correc Des',.T.},{'Descri Multa Tribunal',.T.},{'Descr. Multa Tribunal',.T.},{'Court Fine Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFMULT,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I6',.T.},{'NSY_DTMUTT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa Trib',.T.},{'Fc Multa de Multa Trib',.T.},{'Court Fine Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTMUTT  , M->NSY_CMOEMT })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I7',.T.},{'NSY_DTINCT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Multa Tribunal',.T.},{'Fch Incid Multa Tribunal',.T.},{'Court Fine Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I8',.T.},{'NSY_CMOEMT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo moned',.T.},{'Currency Cod',.T.},{'Codigo Moeda Multa Tribun',.T.},{'Codigo Moneda Multa Tribu',.T.},{'Curr Code Court Fine',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEMT', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTMUTT, M->NSY_CMOEMT} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'I9',.T.},{'NSY_SIMBMT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Multa Tribunal',.T.},{'Simb Moneda Multa Tribuna',.T.},{'Court Fine Cur. Sym.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEMT,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J0',.T.},{'NSY_VLRMT',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor Multa',.T.},{'Valor Multa',.T.},{'Fine Value',.T.},{'Valor Multa da Multa Trib',.T.},{'Valor Multa de Multa Trib',.T.},{'Court Fine Fine Value',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J1',.T.},{'NSY_CCORMT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Multa Tribunal',.T.},{'Correccion Multa Tribunal',.T.},{'Court Fine Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J2',.T.},{'NSY_CJURMT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Multa Tribunal Sup',.T.},{'Interes Multa Trib. Sup',.T.},{'Sup Court Fine Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J3',.T.},{'NSY_MUATT',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Multa Atual',.T.},{'Multa Actual',.T.},{'Curr Fine',.T.},{'Multa Atual da Multa Trib',.T.},{'Multa Actual de Multa Tri',.T.},{'Court Fine Curr Fine',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J4',.T.},{'NSY_CJUROT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Juros?',.T.},{'Calc.Int.',.T.},{'Inter Calc.?',.T.},{'Calcula Juros Tríbunal ?',.T.},{'Calcula Interes Tríb.',.T.},{'Calc. Court Interest?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J5',.T.},{'NSY_FCJURT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F.Correccion',.T.},{'Correct F.',.T.},{'Forma Correção Jrs Tribun',.T.},{'Forma Correcc Int Tribun',.T.},{'Court Inter Correc Method',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_FCJURT,1).And.JurValNW7(FwFldGet('NSY_FCJURT'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J6',.T.},{'NSY_DFCJUT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correcao',.T.},{'Desc.correcc',.T.},{'Correc Des',.T.},{'Descr Correcao Jrs Trib',.T.},{'Descr Correc Interes Trib',.T.},{'Court Interest Correc Des',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_FCJURT,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J7',.T.},{'NSY_DTJUT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha intere',.T.},{'Interes Dt',.T.},{'Data Juros dos Juros Trib',.T.},{'Fch inter de interes Tri',.T.},{'Court Interest Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTJUT  , M->NSY_CMOEJT})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J8',.T.},{'NSY_DTINJT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Juros Tribunal',.T.},{'Fch Inciid Interes Tribun',.T.},{'Court Fine Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'J9',.T.},{'NSY_CMOEJT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo Moned',.T.},{'Currency Cod',.T.},{'Codigo Moeda Juros Tribun',.T.},{'Codigo Moneda Inter Trib',.T.},{'Legal Inter.Curr.Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEJT', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTJUT, M->NSY_CMOEJT} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K0',.T.},{'NSY_SIMBJT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolos',.T.},{'Symbol',.T.},{'Símb Moeda Juros Tribunal',.T.},{'Simb Mon Inter Tribunal',.T.},{'Court Int. Cur. Sym.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEJT,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K1',.T.},{'NSY_VLRJUT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor  Juros',.T.},{'Valor  Inter',.T.},{'Interes Valu',.T.},{'Valor Juros da Tribunal',.T.},{'Valor Inter de Tribunal',.T.},{'Court Interests Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K2',.T.},{'NSY_CCORJT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Juros Tribunal',.T.},{'Correc Intereses Tribunal',.T.},{'Court Interest Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K3',.T.},{'NSY_CJURJT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros dos Juros Tribunal',.T.},{'Inter. de Interes Tribun.',.T.},{'Court Inter Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORT'))",.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K4',.T.},{'NSY_JUATUT',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor At do Juros Tribun',.T.},{'Valor Act Inter Tribun',.T.},{'Court Inter Current Value',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K5',.T.},{'NSY_TOTORT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Orig.',.T.},{'Total Orig.',.T.},{'Orig Total',.T.},{'Total Original Tribunal',.T.},{'Total Original Tribunal',.T.},{'Court Original Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_TRVLR,M->NSY_VLRMT, M->NSY_VLRJUT),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K6',.T.},{'NSY_TOTATT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Atual',.T.},{'Total Actual',.T.},{'Curren Total',.T.},{'Total Atual Tribunal',.T.},{'Total Actual Tribunal',.T.},{'Court Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_TRVLRA,M->NSY_MUATT, M->NSY_JUATUT),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K7',.T.},{'NSY_CAMULC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Multa?',.T.},{'¿Calc Multa?',.T.},{'Calc Fine?',.T.},{'Calculo Multa Conting',.T.},{'Calculo Multa Conting',.T.},{'Conting Fine Calculation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K8',.T.},{'NSY_CFMULC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F.Correccion',.T.},{'Correct F.',.T.},{'Forma Correção Contingênc',.T.},{'Forma Correcc Conting',.T.},{'Conting Correction Method',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_CFMULC,1).And.JurValNW7(FwFldGet('NSY_CFMULC'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'K9',.T.},{'NSY_DFCMUC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correção',.T.},{'Des. Correc.',.T.},{'Correction D',.T.},{'Descr Correção Mlta Cont',.T.},{'Desc Correccion Mlta Cont',.T.},{'Cont Fine Correction Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFMULC,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_CFMULC,'NW7_DESC')",.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L0',.T.},{'NSY_DTMUTC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa da Multa Cont',.T.},{'Fc Multa de Multa Cont',.T.},{'Conting Fine Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTMUTC  , M->NSY_CMOEMC })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L1',.T.},{'NSY_DTINCC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Multa Conting',.T.},{'Fch Incid Multa Config',.T.},{'Conting Fine Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L2',.T.},{'NSY_CMOEMC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Codigo Moeda',.T.},{'Codigo moned',.T.},{'Currency Cod',.T.},{'Cod Moeda Multa Conting',.T.},{'Cod Moneda Multa Conting',.T.},{'Curr Code Conting Fine',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEMC', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTMUTC, M->NSY_CMOEMC} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L3',.T.},{'NSY_SIMBMC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Multa Conting',.T.},{'Simb Mon. Multa Conting',.T.},{'Conting Fine Cur. Sym.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEMC,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L4',.T.},{'NSY_VLRMUC',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor Multa',.T.},{'Valor Multa',.T.},{'Fine Value',.T.},{'Valor Multa da Multa Cont',.T.},{'Valor Multa de Multa Cont',.T.},{'Cont Fine Fine Value',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L5',.T.},{'NSY_CCORMC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Multa Pedido',.T.},{'Correccion Multa Pedido',.T.},{'Order Fine Correction',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L6',.T.},{'NSY_CJURMC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros Multa Contingência',.T.},{'Interes Multa Conting',.T.},{'Conting Fine Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L7',.T.},{'NSY_MUATC',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Multa Atual',.T.},{'Multa Actual',.T.},{'Curr Fine',.T.},{'Multa At da Multa Conting',.T.},{'Multa Act de Multa Contin',.T.},{'Cont Fine Curr Fine',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L8',.T.},{'NSY_CJUROC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc. Juros?',.T.},{'Calc.Int.',.T.},{'Inter Calc.?',.T.},{'Calcula Juros Contingênc?',.T.},{'Calc. Interes Conting.',.T.},{'Calc Conting. Interest?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'L9',.T.},{'NSY_FCJURC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correcc.',.T.},{'Correct F.',.T.},{'Forma Correção Jrs Contig',.T.},{'Forma Correcc Int Contig',.T.},{'Contng Inter Corre Method',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSY_FCJURC,1).And.JurValNW7(FwFldGet('NSY_FCJURC'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M0',.T.},{'NSY_DFCJUC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Correcao',.T.},{'Desc.Correcc',.T.},{'Correc Des',.T.},{'Descr Correcao Jrs Contin',.T.},{'Descr Correc. Inter. Cont',.T.},{'Conting Inter Correc Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NSY->NSY_FCJURC,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M1',.T.},{'NSY_DTJUC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha intere',.T.},{'Interes Dt',.T.},{'Dt Juros dos Juros Contin',.T.},{'Fch Int de Intereses Cont',.T.},{'Conting Interest Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSY_DTJUC  , M->NSY_CMOEJC })',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M2',.T.},{'NSY_DTINJC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Incidênc',.T.},{'Fch Incidenc',.T.},{'Incid Dt',.T.},{'Data Incid Juros Conting',.T.},{'Fch Incid Interes Contig',.T.},{'Conting Fine Incid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M3',.T.},{'NSY_CMOEJC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código Moeda',.T.},{'Cod. Moneda',.T.},{'Curr Code',.T.},{'Cod Moeda Juros Contingên',.T.},{'Cod Moneda Int. Conting.',.T.},{'Curr Code Conting Interes',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSYMASTER', 'NSY_CMOEJC', 'CTO', 'CTO_BLOQ', '2', {M->NSY_DTJUC, M-> NSY_CMOEJC } )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M4',.T.},{'NSY_SIMBJC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símb Moeda Juros Conting',.T.},{'Simb Moneda Int. Conting',.T.},{'Conting Inter. Cur. Sym.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSY->NSY_CMOEJC,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M5',.T.},{'NSY_CLRJUC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Juros',.T.},{'Valor Intere',.T.},{'Interes Valu',.T.},{'Juros dos Juros Conting',.T.},{'Interes de Inter. Conting',.T.},{'Cont Inter Interests',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M6',.T.},{'NSY_CCORJC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Correção',.T.},{'Correccion',.T.},{'Correction',.T.},{'Correção Juros Conting',.T.},{'Correc Intereses Conting',.T.},{'Conting Interest Correcti',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M7',.T.},{'NSY_CJURJC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Juros dos Juros Conting',.T.},{'Inter. de Inter. Conting.',.T.},{'Conting Inter Interest',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NSY_CFCORC'))",.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M8',.T.},{'NSY_JUATUC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Curr.Value',.T.},{'Valor At do Juros Conting',.T.},{'Valor Act Inter Conting',.T.},{'Conting Inter Current Val',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'M9',.T.},{'NSY_TOTORC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Orig.',.T.},{'Total Orig.',.T.},{'Orig Total',.T.},{'Total Original Contingênc',.T.},{'Total Original Contingenc',.T.},{'Conting Original Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_VLCONT,M->NSY_VLRMUC, M->NSY_CLRJUC),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSY',.T.},{'N0',.T.},{'NSY_TOTATC',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Total Atual',.T.},{'Total Actual',.T.},{'Curren Total',.T.},{'Total Atual Contingência',.T.},{'Total Actual Contingencia',.T.},{'Conting Current Total',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JurCalcTotal(M->NSY_VLCONA,M->NSY_MUATC, M->NSY_JUATUC),0)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'6',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'01',.T.},{'NSZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'02',.T.},{'NSZ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Cd',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NSZ_CCLIEN,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCodCli,'')",.T.},{'SA1NSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'03',.T.},{'NSZ_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do cliente',.T.},{'Tienda de cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{"Vazio().Or.(ExistCpo('SA1',M->NSZ_CCLIEN+M->NSZ_LCLIEN,1).And.JAATUNT9().And.JVldClRst(M->NSZ_CCLIEN,M->NSZ_LCLIEN))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCodLoja,'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'04',.T.},{'NSZ_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm Caso',.T.},{'Num. Caso',.T.},{'Case Nr',.T.},{'Número do caso',.T.},{'Numero del caso',.T.},{'Case Nr',.T.},{'',.T.},{'JA095Cas(M->NSZ_CCLIEN,M->NSZ_LCLIEN,M->NSZ_NUMCAS).Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .AND. INCLUI) , CNUMCASO, '')",.T.},{'NVENSZ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CAut()',.T.},{'',.T.},{'036',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'05',.T.},{'NSZ_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{"ExistChav('NSZ',M->NSZ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NSZ","NSZ_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'06',.T.},{'NSZ_TIPOAS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Asunto',.T.},{'Subject Code',.T.},{'Codigo do tipo de assunto',.T.},{'Codigo del tipo de asunto',.T.},{'Subject Type Code',.T.},{'',.T.},{'ExistCPO("NYB", M->NSZ_TIPOAS, 1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , cTipoAJ, IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cTipoAJ, '' ))",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'EMPTY(M->NSZ_TIPOAS)',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'07',.T.},{'NSZ_DTIPAS',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Assunto',.T.},{'Asunto',.T.},{'Subject',.T.},{'Descrição tipo de assunto',.T.},{'Descrip tipo de asunto',.T.},{'Subject type description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ') + NSZ->NSZ_TIPOAS, ' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'08',.T.},{'NSZ_DTINCL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusão',.T.},{'Fc Inclusion',.T.},{'Inclusion Dt',.T.},{'Data de Inclusão',.T.},{'Fecha de Inclusion',.T.},{'Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'09',.T.},{'NSZ_USUINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Inclusao',.T.},{'Usu Inclusio',.T.},{'Incl. User',.T.},{'Usuario de Inclusao',.T.},{'Usuario de Inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'10',.T.},{'NSZ_CGRCLI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grupo',.T.},{'Cod Grupo',.T.},{'Group Cd',.T.},{'Código Grupo de Clientes',.T.},{'Codigo Grupo Clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{"VAZIO().OR.ExistCpo('SA1',M->NSZ_CGRCLI,6)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cGrupo,'')",.T.},{'ACYNSZ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'11',.T.},{'NSZ_DGRCLI',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Grupo',.T.},{'Des Grupo',.T.},{'Group Desc',.T.},{'Descrição Grupo Clientes',.T.},{'Descrip. Grupo Clientes',.T.},{'Customer Group Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('ACY',1,xFilial('ACY')+NSZ->NSZ_CGRCLI,'ACY_DESCRI'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('ACY',1,xFilial('ACY')+NSZ->NSZ_CGRCLI,'ACY_DESCRI')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'12',.T.},{'NSZ_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razão Social do cliente',.T.},{'Razon Social del cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME'),JurGetCliente())",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'13',.T.},{'NSZ_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NVE',1,xFilial('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO'),JurGetTitulo())",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'14',.T.},{'NSZ_LITISC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Litisconsórc',.T.},{'Litisconsorc',.T.},{'Joinder',.T.},{'Litisconsórcio',.T.},{'Litisconsorcio',.T.},{'Joinder',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'15',.T.},{'NSZ_CESCRI',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escritór',.T.},{'Cod Oficina',.T.},{'Office Cd',.T.},{'Código do escritório',.T.},{'Codigo de Oficina',.T.},{'Office Cd',.T.},{'',.T.},{"(ExistCpo('NS7',M->NSZ_CESCRI,1).And.JurVldRest('NS7',M->NSZ_CESCRI)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCodEsc,'')",.T.},{'NS7JUR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'16',.T.},{'NSZ_DESCRI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Escritor',.T.},{'Desc Oficina',.T.},{'Firm Desc.',.T.},{'Descrição do Escritório',.T.},{'Descripcion de Oficina',.T.},{'Firm Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, Posicione('NS7',1,xFilial('NS7')+NSZ->NSZ_CESCRI,'NS7_NOME'),JurGatilho('NSZ_CESCRI','NS7','NS7_NOME','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NSZ->NSZ_CESCRI,'NS7_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'17',.T.},{'NSZ_CCUSTO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Cen Cust',.T.},{'Cod Cent Cos',.T.},{'Cost C Code',.T.},{'Código do centro de custo',.T.},{'Codigo de centro de costo',.T.},{'Cost Center Code',.T.},{'@!',.T.},{'Ctb105Cc()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'18',.T.},{'NSZ_DCCUST',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Des Cen Cust',.T.},{'Des Cen Cost',.T.},{'CC Desc.',.T.},{'Descrição centro de custo',.T.},{'Descrip centro de costo',.T.},{'Cost center description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTT' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTT' + DUPLAS  + ')+NSZ->NSZ_CCUSTO,' + DUPLAS  + 'CTT_DESC01' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'19',.T.},{'NSZ_CAREAJ',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Area Jur',.T.},{'Cod Area Jur',.T.},{'Leg.Seg.Cd.',.T.},{'Codigo area juridica',.T.},{'Codigo area juridica',.T.},{'Legal Segment Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSZMASTER','NSZ_CAREAJ','NRB','NRB_ATIVO','1' ) .And. JurVldRest('NRB',M->NSZ_CAREAJ)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCodArea,'')",.T.},{'NRBJUR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'20',.T.},{'NSZ_DAREAJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Area Jur',.T.},{'Des Area Jur',.T.},{'Leg.Seg.Desc',.T.},{'Descrição área jurídica',.T.},{'Descrip. area juridica',.T.},{'Legal Segment Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRB',1,xFilial('NRB')+NSZ->NSZ_CAREAJ,'NRB_DESC'),JurGatilho('NSZ_CAREAJ','NRB','NRB_DESC','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRB',1,xFilial('NRB')+NSZ->NSZ_CAREAJ,'NRB_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'21',.T.},{'NSZ_CSUBAR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Subarea',.T.},{'Cod Subarea',.T.},{'Subarea Cd',.T.},{'Código subarea jurídica',.T.},{'Codigo subarea juridica',.T.},{'Legal Subarea Code',.T.},{'',.T.},{"(ExistCpo('NRL',M->NSZ_CSUBAR,1).AND.(JURNRLV('NSZMASTER','NSZ_CSUBAR','1','1',M->NSZ_CAREAJ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCodSArea,'')",.T.},{'NRL1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'22',.T.},{'NSZ_DSUBAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Subárea',.T.},{'Des Subarea',.T.},{'Sub Seg Des',.T.},{'Descrição Subárea Jurídic',.T.},{'Descripcion Subarea Jur',.T.},{'Legal Sub Segment Descrip',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRL',1,xFilial('NRL')+NSZ->NSZ_CSUBAR,'NRL_DESC'),JurGatilho('NSZ_CSUBAR','NRL','NRL_DESC','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRL',1,xFilial('NRL')+NSZ->NSZ_CSUBAR,'NRL_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'23',.T.},{'NSZ_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Sócio',.T.},{'Sigla Socio',.T.},{'PartnerAcrnm',.T.},{'Sigla coordenador respons',.T.},{'Sigla coordinador respon',.T.},{'Coordntr in Charge Acrnm',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NSZ_SIGLA1' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSZ_SIGLA1,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART1,'RD0_SIGLA')",.T.},{'073',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'24',.T.},{'NSZ_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Sócio',.T.},{'Cod Socio',.T.},{'Partner Code',.T.},{'Cód coordenador responsáv',.T.},{'Cod coordinador resp',.T.},{'Coordinator in charge cod',.T.},{'',.T.},{"(ExistCpo('RD0',M->NSZ_CPART1,1).AND.JURRD0('NSZMASTER','NSZ_CPART1','1').And.JurVldRest('RD0',M->NSZ_CPART1)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cCord,'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'25',.T.},{'NSZ_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Sócio',.T.},{'Socio',.T.},{'Partner',.T.},{'Nom coordenador responsav',.T.},{'Nom coordinador responsab',.T.},{'Resp. Coordinator Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART1,'RD0_NOME'),JurGatilho('NSZ_CPART1','RD0','RD0_NOME','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART1,'RD0_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'26',.T.},{'NSZ_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Advoga',.T.},{'Sigla Abogad',.T.},{'LawyerAcrnm',.T.},{'Sigla do Advogado',.T.},{'Sigla del abogado',.T.},{'Acronym of Lawyer',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NSZ_SIGLA2' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSZ_SIGLA2,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_CPART2,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART2,'RD0_SIGLA')",.T.},{'073',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'27',.T.},{'NSZ_CPART2',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód advogado',.T.},{'Cod abogado',.T.},{'Lawyer Cd',.T.},{'Cód advogado responsável',.T.},{'Cod abogado responsable',.T.},{'Lawyer in charge code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NSZ_CPART2,1).AND.JURRD0('NSZMASTER','NSZ_CPART2','1').And.JurVldRest('RD0',M->NSZ_CPART2)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cAdvg,'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'28',.T.},{'NSZ_DPART2',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Advogado',.T.},{'Abogado',.T.},{'Lawyer',.T.},{'Nom advogado responsavel',.T.},{'Nome Abog responsable',.T.},{'Responsible Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART2,'RD0_NOME'),JurGatilho('NSZ_CPART2','RD0','RD0_NOME','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART2,'RD0_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'29',.T.},{'NSZ_SIGLA3',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Estagi',.T.},{'Sigla Pasant',.T.},{'TraineeAcrnm',.T.},{'Sigla do estagiário',.T.},{'Sigla del pasante',.T.},{'Acronym of Trainee',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NSZ_SIGLA3' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSZ_SIGLA3,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_CPART3,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART3,'RD0_SIGLA')",.T.},{'073',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'30',.T.},{'NSZ_CPART3',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód estagiar',.T.},{'Cod pasante',.T.},{'Trainee Code',.T.},{'Cód estagiario responsáve',.T.},{'Cod pasante responsable',.T.},{'Trainee in charge code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NSZ_CPART3,1).AND.JURRD0('NSZMASTER','NSZ_CPART3','1').And.JurVldRest('RD0',M->NSZ_CPART3)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JA095INC' ) .And. INCLUI) , cEstag,'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'31',.T.},{'NSZ_DPART3',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Estagiário',.T.},{'Pasante',.T.},{'Trainee',.T.},{'Nom estagiário responsáve',.T.},{'Nom pasante responsable',.T.},{'Trainee in charge name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART3,'RD0_NOME'),JurGatilho('NSZ_CPART3','RD0','RD0_NOME','NSZMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NSZ->NSZ_CPART3,'RD0_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'32',.T.},{'NSZ_NUMERO',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Num Processo',.T.},{'Num Proceso',.T.},{'Suit No.',.T.},{'Numero do Processo',.T.},{'Numero de Proceso',.T.},{'Lawsuit No.',.T.},{'@R XXXXXXX-XX.XXXX.XXX.XXXX',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'33',.T.},{'NSZ_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Pólo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Pólo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NT9',3,XFILIAL('NT9')+NSZ->NSZ_COD+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NSZ->NSZ_COD+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'34',.T.},{'NSZ_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NT9',3,XFILIAL('NT9')+NSZ->NSZ_COD+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NSZ->NSZ_COD+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'35',.T.},{'NSZ_CPRORI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód pro orig',.T.},{'Cod pro orig',.T.},{'Orig Proc Cd',.T.},{'Código Processo Origem',.T.},{'Codigo Proceso Origen',.T.},{'Origin Process Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NSZ_CPRORI,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'J95CdPrOr()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'36',.T.},{'NSZ_NPRORI',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm pro orig',.T.},{'Num pro orig',.T.},{'Orig Pro Nr',.T.},{'Número do Processo Origem',.T.},{'Numero de Proceso Origen',.T.},{'Origin Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NUQ',2, xFilial('NUQ')+ NSZ->NSZ_CPRORI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2, xFilial('NUQ')+ NSZ->NSZ_CPRORI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'37',.T.},{'NSZ_TOMBO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Tombo',.T.},{'Tomo',.T.},{'Book Reg.No.',.T.},{'Tombo',.T.},{'Tomo',.T.},{'Book Registration Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'38',.T.},{'NSZ_DTENTR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data entrada',.T.},{'Fecha entrad',.T.},{'Entry Date',.T.},{'Data de Entrada',.T.},{'Fecha de Entrada',.T.},{'Entry Date',.T.},{'',.T.},{'JA095DTENT()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'39',.T.},{'NSZ_DCOMAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des comarca',.T.},{'Des jurisd',.T.},{'Jud.Dist.Des',.T.},{'Descrição Da Comarca',.T.},{'Descripcion de Jurisdicc',.T.},{'Jud.Dist.Description',.T.},{'@S35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95CCOM(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CCOMAR')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA95CCOM(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CCOMAR'))",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'40',.T.},{'NSZ_DLOC2N',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Foro/Tribuna',.T.},{'Fuero/Tribun',.T.},{'Venue/Courts',.T.},{'Foro/Tribunal',.T.},{'Fuero/Tribunal',.T.},{'Venue/Court',.T.},{'@S35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95CL2N(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CLOC2N')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA95CL2N(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CLOC2N'))",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'41',.T.},{'NSZ_DLOC3N',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Vara/Câmara',.T.},{'Jurs/Camara',.T.},{'Court/Chambe',.T.},{'Vara/Câmara',.T.},{'Juris/Camara',.T.},{'Court/Chamber',.T.},{'@S35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95CL3N(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CLOC3N')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA95CL3N(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CLOC3N'))",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'42',.T.},{'NSZ_DNATUR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des natureza',.T.},{'Des naturale',.T.},{'Leg.Form Des',.T.},{'Des Da Natureza Juridica',.T.},{'Des de Natural Juridica',.T.},{'Legal Form Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95CNAT(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CNATUR')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA95CNAT(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CNATUR'))",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'43',.T.},{'NSZ_DTIPAC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des tip ação',.T.},{'Des tip acc',.T.},{'Lawsuit T De',.T.},{'Descrição Tipo Ação',.T.},{'Descripcion Tipo Accion',.T.},{'Lawsuit Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"IF(!INCLUI,JURA95CTPA(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CTIPAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA95CTPA(POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_CTIPAC'))",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'44',.T.},{'NSZ_TIPOPR',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do Processo',.T.},{'Tipo de Proceso',.T.},{'Process Type',.T.},{'@S35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA095TIPOP()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095TIPOP()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'45',.T.},{'NSZ_CRITO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód rito',.T.},{'Cod rito',.T.},{'Proced Cd',.T.},{'Código do Rito',.T.},{'Codigo del Rito',.T.},{'Procedure Code',.T.},{'',.T.},{"(ExistCpo('NQO',M->NSZ_CRITO,1).AND.JurVldRest('NQO',M->NSZ_CRITO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'46',.T.},{'NSZ_DRITO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des rito',.T.},{'Des rito',.T.},{'Proced. Desc',.T.},{'Descrição do Rito',.T.},{'Descripcion del Rito',.T.},{'Procedure Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQO',1,xFilial('NQO')+NSZ->NSZ_CRITO,'NQO_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQO',1,xFilial('NQO')+NSZ->NSZ_CRITO,'NQO_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'47',.T.},{'NSZ_COBJET',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód objeto',.T.},{'Cod objeto',.T.},{'Object Code',.T.},{'Código do Objeto',.T.},{'Codigo del Objeto',.T.},{'Object Code',.T.},{'',.T.},{"(ExistCpo('NQ4',M->NSZ_COBJET,1).And.JurVldRest('NQ4',M->NSZ_COBJET)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'48',.T.},{'NSZ_DOBJET',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des objeto',.T.},{'Des objeto',.T.},{'Object Desc',.T.},{'Descrição do Objeto',.T.},{'Descripcion del Objeto',.T.},{'Object Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ4',1,xFilial('NQ4')+NSZ->NSZ_COBJET,'NQ4_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQ4',1,xFilial('NQ4')+NSZ->NSZ_COBJET,'NQ4_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'49',.T.},{'NSZ_DETALH',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Detal objeto',.T.},{'Detal objeto',.T.},{'Obj. Detail',.T.},{'Detalhamento do Objeto',.T.},{'Detalle de objeto',.T.},{'Object Detail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'50',.T.},{'NSZ_JUSTIF',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Just vlr env',.T.},{'Just vlr com',.T.},{'Invol.Vl.Jus',.T.},{'Justificativa Vlr Envolvi',.T.},{'Justificacion Val Comp',.T.},{'Involved Vl Justification',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'51',.T.},{'NSZ_CPROGN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Prognóst',.T.},{'Cod Pronost',.T.},{'ForecastingC',.T.},{'Código do Prognóstico',.T.},{'Codigo de Pronostico',.T.},{'Forecasting Code',.T.},{'',.T.},{"(ExistCpo('NQ7',M->NSZ_CPROGN,1).And.JurVldRest('NQ7',M->NSZ_CPROGN)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'52',.T.},{'NSZ_DPROGN',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Prognóst',.T.},{'Des Pronost',.T.},{'Forec Des',.T.},{'Descrição do Prognóstico',.T.},{'Descripcion de Pronostico',.T.},{'Forecast Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ7',1,xFilial('NQ7')+NSZ->NSZ_CPROGN,'NQ7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQ7',1,xFilial('NQ7')+NSZ->NSZ_CPROGN,'NQ7_DESC')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'53',.T.},{'NSZ_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Em andamento;2=Encerrado',.T.},{'1=En proceso;2=finalizado',.T.},{'1=Ongoing;2=Finished',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'54',.T.},{'NSZ_CANCEL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelado',.T.},{'Cancelado',.T.},{'Cancelled',.T.},{'Cancelado',.T.},{'Cancelado',.T.},{'Cancelled',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si,2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'55',.T.},{'NSZ_USUENC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu encerram',.T.},{'Usu cierre',.T.},{'Closing User',.T.},{'Usuario de Encerramento',.T.},{'Usuario de Cierre',.T.},{'Closing User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'56',.T.},{'NSZ_PERENC',.T.},{'N',.T.},{4,.T.},{0,.T.},{'% Encerramen',.T.},{'% Cierre',.T.},{'Closing %',.T.},{'% Encerramento',.T.},{'% Cierre',.T.},{'Closing %',.T.},{'@E 9,999',.T.},{'Entre(0,100)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'57',.T.},{'NSZ_DTENCE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data encerra',.T.},{'Fecha cierre',.T.},{'Closing Date',.T.},{'Data de Encerramento',.T.},{'Fecha de Cierre',.T.},{'Closing Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSZ_DTENCE, M->NSZ_CMOFIN})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'58',.T.},{'NSZ_CMOFIN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moed fin',.T.},{'Cod mon fin',.T.},{'Final Curr C',.T.},{'Código Moeda Valor Final',.T.},{'Codigo Moneda Valor Final',.T.},{'Final Value Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSZMASTER', 'NSZ_CMOFIN', 'CTO', 'CTO_BLOQ', '2', {M->NSZ_DTENCE, M->NSZ_CMOFIN} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_SITUAC' ) == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'59',.T.},{'NSZ_DMOFIN',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sím Moed Fin',.T.},{'Sim Mon Fin',.T.},{'Fin Curr Sym',.T.},{'Símbolo Moeda Valor Final',.T.},{'Simbolo Moneda Valor Finl',.T.},{'Final Value Currency Symb',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOFIN,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOFIN,'CTO_SIMB')",.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'60',.T.},{'NSZ_VLFINA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor final',.T.},{'Valor final',.T.},{'Final Value',.T.},{'Valor final',.T.},{'Valor final',.T.},{'Final Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_SITUAC' ) == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'61',.T.},{'NSZ_VAFINA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Fin Atual',.T.},{'V Fin Actual',.T.},{'Updt Fin Vl.',.T.},{'Valor Final Atualizado',.T.},{'Valor Final Actualizado',.T.},{'Updated Final Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'62',.T.},{'NSZ_CONMES',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Contag meses',.T.},{'Conteo meses',.T.},{'Month Count',.T.},{'Contagem de Meses',.T.},{'Conteo de meses',.T.},{'Month Count',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95MES(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JURA95MES()',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'63',.T.},{'NSZ_CMOENC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód mot ence',.T.},{'Cod mot cier',.T.},{'Clos Re Code',.T.},{'Cód Motivo Encerramento',.T.},{'Cod Motivo Cierre',.T.},{'Closing Reason Code',.T.},{'',.T.},{"(ExistCpo('NQI',M->NSZ_CMOENC,1).And.JurVldRest('NQI',M->NSZ_CMOENC)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQI',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_SITUAC' ) == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'64',.T.},{'NSZ_DMOENC',.T.},{'C',.T.},{80,.T.},{0,.T.},{'Des mot ence',.T.},{'Des mot cier',.T.},{'Clos.Reas.De',.T.},{'Des Motivo Encerramento',.T.},{'Des Motivo cierre',.T.},{'Closing Reason Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQI',1,xFilial('NQI')+NSZ->NSZ_CMOENC,'NQI_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQI',1,xFilial('NQI')+NSZ->NSZ_CMOENC,'NQI_DESC')",.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'65',.T.},{'NSZ_DETENC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Det encerram',.T.},{'Detall cierr',.T.},{'Clos. Detail',.T.},{'Detalhamento Encerramento',.T.},{'Detalle cierre',.T.},{'Closing Detail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'66',.T.},{'NSZ_PRETER',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Prev termino',.T.},{'Prev termino',.T.},{'End Estim.',.T.},{'Previsao de Termino',.T.},{'Prevision de Termino',.T.},{'End Date Estimation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA95PRVT(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'67',.T.},{'NSZ_ESTTER',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Esti termino',.T.},{'Esti termino',.T.},{'End Estim.',.T.},{'Estimativa de Termino',.T.},{'Estimacion de Termino',.T.},{'End Date Estimation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'68',.T.},{'NSZ_DTCAUS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data vlr cau',.T.},{'Fec vl caus',.T.},{'Cau.Vl.Dt.',.T.},{'Data do Valor Da Causa',.T.},{'Fecha de valor de causa',.T.},{'Cause Value Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSZ_DTCAUS, M->NSZ_CMOCAU})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'69',.T.},{'NSZ_CMOCAU',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Cau',.T.},{'Cod Mon Cau',.T.},{'C Curr Code',.T.},{'Codigo Moeda Valor Causa',.T.},{'Codigo Moneda Valor causa',.T.},{'Cause Value Currency Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSZMASTER', 'NSZ_CMOCAU', 'CTO', 'CTO_BLOQ', '2', {M->NSZ_DTCAUS, M->NSZ_CMOCAU} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'70',.T.},{'NSZ_DMOCAU',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sím Moed Cau',.T.},{'Sim Mon Cau',.T.},{'Cau Cur Symb',.T.},{'Símbolo Moeda Valor Causa',.T.},{'Simbolo Moneda Va. Causa',.T.},{'Cause Value Currency Symb',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOCAU,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOCAU,'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'71',.T.},{'NSZ_VLCAUS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor causa',.T.},{'Valor causa',.T.},{'Cause Value',.T.},{'Valor Da Causa',.T.},{'Valor de Causa',.T.},{'Cause Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'72',.T.},{'NSZ_VACAUS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Caus Atual',.T.},{'V Caus Actua',.T.},{'Updt Claim V',.T.},{'Valor da causa atualizado',.T.},{'Valor causa actualizado',.T.},{'Updated claim value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'73',.T.},{'NSZ_DTENVO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data vlr env',.T.},{'Fecha vlr en',.T.},{'Involv Vl Dt',.T.},{'Data do Valor Envolvido',.T.},{'Fecha de valor Comp.',.T.},{'Involved Value Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSZ_DTENVO, M->NSZ_CMOENV})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_VLINES' ) == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'74',.T.},{'NSZ_CMOENV',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moed env',.T.},{'Cod mon inv',.T.},{'Inv curr cod',.T.},{'Código Moeda Valor Envolv',.T.},{'Codigo Moneda Valor Inv',.T.},{'Involv Value Curreny Code',.T.},{'',.T.},{"VAZIO() .OR. JAVLDCAMPO('NSZMASTER', 'NSZ_CMOENV', 'CTO', 'CTO_BLOQ', '2', {M->NSZ_DTENVO, M->NSZ_CMOENV})",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_VLINES' ) == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'75',.T.},{'NSZ_DMOENV',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sím Moed Env',.T.},{'Sim Mon Inv',.T.},{'Inv Curr Sym',.T.},{'Símbolo Moeda Valor Envol',.T.},{'Simbolo Moneda Valor Inv',.T.},{'Involv Value Currency Sym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOENV,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_VLINES' ) == '2'",.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOENV,'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'76',.T.},{'NSZ_VLENVO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor envolv',.T.},{'Valor compro',.T.},{'Value Invol.',.T.},{'Valor Envolvido',.T.},{'Valor Comprometido',.T.},{'Value Involved',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet( 'NSZ_VLINES' ) == '2'",.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'77',.T.},{'NSZ_VAENVO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Env Atual',.T.},{'V Inv Actual',.T.},{'Updt Inv Vl.',.T.},{'Valor envolvido atualizad',.T.},{'Valor involucrado actual',.T.},{'Updated involved value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'78',.T.},{'NSZ_VLINES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Inestimavel',.T.},{'Inestimable',.T.},{'Inestimable',.T.},{'Valor Inestimavel',.T.},{'Valor Inestimable',.T.},{'Inestimable Value',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'79',.T.},{'NSZ_DTHIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data vlr his',.T.},{'fecha vlr hi',.T.},{'His Vl Date',.T.},{'Data do Valor Historico',.T.},{'Facha de Valor Historial',.T.},{'History Value Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'80',.T.},{'NSZ_CMOHIS',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moed his',.T.},{'Cod mon hist',.T.},{'Hist Curr Cd',.T.},{'Código Moeda Valor Histor',.T.},{'Codigo Moneda Val Hist',.T.},{'Hist Value Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NSZ_CMOHIS,1).AND.(JAVLDCAMPO('NSZMASTER', 'NSZ_CMOHIS', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'81',.T.},{'NSZ_DMOHIS',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sim moed his',.T.},{'Sim mond his',.T.},{'His Cur Symb',.T.},{'Simbolo Moeda Valor Histo',.T.},{'Simbolo Moneda Valor Hist',.T.},{'Hist Value Currency Symb',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOHIS,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOHIS,'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'82',.T.},{'NSZ_VLHIST',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor histor',.T.},{'Valor histor',.T.},{'History Vl',.T.},{'Valor Historico',.T.},{'Valor Historial',.T.},{'History Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'83',.T.},{'NSZ_VAHIST',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Hist Atual',.T.},{'V Hist Actua',.T.},{'Updt His Vl.',.T.},{'Valor Historico Atualizad',.T.},{'Valor Historico Actualiza',.T.},{'Updated History Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'84',.T.},{'NSZ_CPRHIS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód prog his',.T.},{'Cod prog his',.T.},{'Hist Forec C',.T.},{'Cód Prognóstico Vlr Hist',.T.},{'Cod Pronostico Vl Hist',.T.},{'Hist Vl Forecasting Cd',.T.},{'',.T.},{"(ExistCpo('NQ7',M->NSZ_CPRHIS,1).And.JurVldRest('NQ7',M->NSZ_CPRHIS)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'85',.T.},{'NSZ_DPRHIS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des prog his',.T.},{'Des pron his',.T.},{'His Prog Des',.T.},{'Des Prognóstico Vlr Hist',.T.},{'Des Pronostico Vlr Hist',.T.},{'Hist Vl Forecasting Des',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ7',1,xFilial('NQ7')+NSZ->NSZ_CPRHIS,'NQ7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQ7',1,xFilial('NQ7')+NSZ->NSZ_CPRHIS,'NQ7_DESC')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'86',.T.},{'NSZ_CFCORR',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correção',.T.},{'F. Correcc.',.T.},{'Correction F',.T.},{'Código forma de correção',.T.},{'Codigo forma de correcc',.T.},{'Correction form code',.T.},{'',.T.},{"(ExistCpo('NW7',M->NSZ_CFCORR,1).And.JurValNW7(FwFldGet('NSZ_CFCORR'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'87',.T.},{'NSZ_DFCORR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição forma correção',.T.},{'Descrip. forma correcc',.T.},{'Correction Form Descripti',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NW7',1,xFilial('NW7')+NSZ->NSZ_CFCORR,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NW7',1,xFilial('NW7')+NSZ->NSZ_CFCORR,'NW7_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'88',.T.},{'NSZ_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm processo',.T.},{'Num proceso',.T.},{'Process Numb',.T.},{'Número do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'@S35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NSZ->NSZ_COD+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'89',.T.},{'NSZ_OBSERV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observacion.',.T.},{'Notes',.T.},{'Observações',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'90',.T.},{'NSZ_IDENTI',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Identificad',.T.},{'Identificad',.T.},{'Identifier',.T.},{'Identificador',.T.},{'Identificador',.T.},{'Identifier',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'91',.T.},{'NSZ_NUMREG',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Registro',.T.},{'Num Registro',.T.},{'Register Nr',.T.},{'Número do Registro',.T.},{'Numero del Registro',.T.},{'Register Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'92',.T.},{'NSZ_DTINVI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Ini Vigência',.T.},{'Ini Vigencia',.T.},{'Validity Sta',.T.},{'Data início da vigência',.T.},{'Fecha inicio de la vigenc',.T.},{'Validity Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'93',.T.},{'NSZ_DTTMVI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Fim Vigência',.T.},{'Final Vigenc',.T.},{'Validity End',.T.},{'Data término da vigência',.T.},{'Fecha final de vigencia',.T.},{'Validity End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'94',.T.},{'NSZ_REGULA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Regular?',.T.},{'¿Regular?',.T.},{'Regular?',.T.},{'Regular?',.T.},{'¿Regular?',.T.},{'Regular?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'95',.T.},{'NSZ_RENOVA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Renov Autom?',.T.},{'Renov Autom',.T.},{'Autom Ren?',.T.},{'Renovação Automática?',.T.},{'Renovacion Automatica',.T.},{'Automatic Renewal?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'96',.T.},{'NSZ_ADITIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Aditivo',.T.},{'Adicional',.T.},{'Amendment',.T.},{'Aditivo',.T.},{'Adicional',.T.},{'Amendment',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'97',.T.},{'NSZ_DTADIT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ass Aditi',.T.},{'Fc Firma Ad.',.T.},{'Amen Sig Dt',.T.},{'Data assinatura aditivo',.T.},{'Fecha firma del adicional',.T.},{'Amendment signature date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'98',.T.},{'NSZ_OBJADI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obj Aditivo',.T.},{'Obj Adiciona',.T.},{'Amen obj',.T.},{'Objeto do Aditivo',.T.},{'Objeto de Adicional',.T.},{'Amendment objective',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'99',.T.},{'NSZ_CCLASS',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Classe',.T.},{'Cod Clase',.T.},{'Class Code',.T.},{'Código da Classe',.T.},{'Codigo de Clase',.T.},{'Class Code',.T.},{'',.T.},{"(ExistCpo('NSV',M->NSZ_CCLASS,1).And.JurVldRest('NSV',M->NSZ_CCLASS)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSV',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A0',.T.},{'NSZ_DCLASS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Classe',.T.},{'Des Clase',.T.},{'Class Desc',.T.},{'Descrição da Classe',.T.},{'Descripcion de Clase',.T.},{'Class Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSV',1,xFilial('NSV')+NSZ->NSZ_CCLASS,'NSV_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSV',1,xFilial('NSV')+NSZ->NSZ_CCLASS,'NSV_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A1',.T.},{'NSZ_CSUBCL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Subclass',.T.},{'Cod Subclase',.T.},{'Subclass Cd',.T.},{'Código da Subclasse',.T.},{'Codigo de Subclase',.T.},{'Subclass Code',.T.},{'',.T.},{"(ExistCpo('NSW',M->NSZ_CSUBCL,1).AND.JA095NSWOK()).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSWNSZ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A2',.T.},{'NSZ_DSUBCL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Subclass',.T.},{'Des Subclase',.T.},{'Subcl. Desc.',.T.},{'Descrição Subclasse',.T.},{'Descripcion Subclase',.T.},{'Subcl. Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSW',1,xFilial('NSW')+NSZ->NSZ_CSUBCL,'NSW_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSW',1,xFilial('NSW')+NSZ->NSZ_CSUBCL,'NSW_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A3',.T.},{'NSZ_DTCAPI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Capital',.T.},{'Fecha Capita',.T.},{'Equity Date',.T.},{'Dt Capital Social e Ações',.T.},{'Fc Capital Social y Acc',.T.},{'Equity and Bonds Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A4',.T.},{'NSZ_CMOCAP',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Cap',.T.},{'Cod Mon Cap',.T.},{'Cap Curr Cd',.T.},{'Código Moeda Capital',.T.},{'Codigo Moneda Capital',.T.},{'Capital Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NSZ_CMOCAP,1).AND.(JAVLDCAMPO('NSZMASTER', 'NSZ_CMOCAP', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A5',.T.},{'NSZ_DMOCAP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moed Cap',.T.},{'Des Moed Cap',.T.},{'Eq. Cur Desc',.T.},{'Descrição Moeda Capital',.T.},{'Descrip Mon. Capital',.T.},{'Equity Currency Descrptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOCAP,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOCAP,'CTO_SIMB')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A6',.T.},{'NSZ_VLCAPI',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr Capital',.T.},{'Vlr Capital',.T.},{'Equity Value',.T.},{'Valor Capital',.T.},{'Valor Capital',.T.},{'Equity Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A7',.T.},{'NSZ_VLACAO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Acoes/Quotas',.T.},{'Acc./Cuotas',.T.},{'Shares/Quota',.T.},{'Valor de Acoes/Quotas',.T.},{'Valor de Acciones/Cuotas',.T.},{'Shares/Quotas Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A8',.T.},{'NSZ_DTCONS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Constit',.T.},{'Fecha Consti',.T.},{'Creat Date',.T.},{'Data Constituição',.T.},{'Fecha Constitucion',.T.},{'Creation Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'A9',.T.},{'NSZ_INSMUN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ins Municip',.T.},{'Ins Municip',.T.},{'City Reg.',.T.},{'Inscricao Municipal',.T.},{'Inscripcion Municipal',.T.},{'City Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B0',.T.},{'NSZ_INSEST',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ins Estadual',.T.},{'Ins Estatal',.T.},{'State Reg.',.T.},{'Inscrição Estadual',.T.},{'Inscripcion Estatual',.T.},{'State Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B1',.T.},{'NSZ_NIRE',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nire',.T.},{'Nire',.T.},{'Nire',.T.},{'Nire',.T.},{'Nire',.T.},{'Nire',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B2',.T.},{'NSZ_SOCIED',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Sociedade',.T.},{'Sociedad',.T.},{'Partnership',.T.},{'Sociedade Envolvida Princ',.T.},{'Sociedad Involucrada Prin',.T.},{'Main Partnership Involved',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"IF(!INCLUI,POSICIONE('NT9',3,XFILIAL('NT9')+NSZ->NSZ_COD+'4'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NT9',3,XFILIAL('NT9')+NSZ->NSZ_COD+'4'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B3',.T.},{'NSZ_DSITUA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JURA095SIT(NSZ->NSZ_SITUAC),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JURA095SIT(NSZ->NSZ_SITUAC)',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B4',.T.},{'NSZ_FLAG01',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao;2=Sim',.T.},{'1=No;2=Si',.T.},{'1=No;2=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B5',.T.},{'NSZ_FLAG02',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag Mail 2',.T.},{'Flag Mail 2',.T.},{'Flag Mail 2',.T.},{'Flag Mail 2',.T.},{'Flag Mail 2',.T.},{'Flag Mail 2',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao;2=Sim',.T.},{'1=No;2=Si',.T.},{'1=No;2=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B6',.T.},{'NSZ_DTULAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Últ At',.T.},{'Fc Ult Act',.T.},{'Up Last Date',.T.},{'Data Última Atualização',.T.},{'Fecha Ultima Actualizac.',.T.},{'Update Last Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B7',.T.},{'NSZ_QTINCI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Incidentes',.T.},{'Incidentes',.T.},{'Incidents',.T.},{'Qtde Incidentes',.T.},{'Ctd Incidentes',.T.},{'Number of Incidents',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA095Qtde(NSZ->NSZ_COD,'1'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA095Qtde(NSZ->NSZ_COD,'1')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B8',.T.},{'NSZ_QTVINC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Vinculados',.T.},{'Vinculados',.T.},{'Bound',.T.},{'Qtde Processos Vinculados',.T.},{'Ctd Procesos Vinculados',.T.},{'Number of suits bound',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA095Qtde(NSZ->NSZ_COD,'2'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA095Qtde(NSZ->NSZ_COD,'2')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'B9',.T.},{'NSZ_PERMUL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'% Multa',.T.},{'% Multa',.T.},{'Fine %',.T.},{'Percentual de Multa',.T.},{'Porcentaje de Multa',.T.},{'Fine Percentage',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C0',.T.},{'NSZ_DTPROV',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data vlr pro',.T.},{'Fc vlr pro',.T.},{'ProVl Date',.T.},{'Data do Valor da Provisão',.T.},{'Fecha del Valor de Provis',.T.},{'Provision Value Date',.T.},{'',.T.},{'VAZIO() .OR. VlDtMoeda({M->NSZ_DTPROV, M->NSZ_CMOPRO})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C1',.T.},{'NSZ_CMOPRO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Pro',.T.},{'Cod Mon Pro',.T.},{'Pro Curr Cod',.T.},{'Código Moeda Valor Provis',.T.},{'Codigo Moneda Valor Provi',.T.},{'Provision Value Curr Code',.T.},{'',.T.},{"Vazio() .OR. JAVLDCAMPO('NSZMASTER', 'NSZ_CMOPRO', 'CTO', 'CTO_BLOQ', '2', {M->NSZ_DTPROV, M->NSZ_CMOPRO} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'W',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C2',.T.},{'NSZ_DMOPRO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sím Moed Pro',.T.},{'Sim Mon Pro',.T.},{'Pro Cur Symb',.T.},{'Símbolo Moeda Valor Provi',.T.},{'Simbolo Moneda Valor Prov',.T.},{'Provi Value Cur Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSZ->NSZ_CMOPRO,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NSZ->NSZ_CMOPRO,'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C3',.T.},{'NSZ_VLPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Provis',.T.},{'Valor Provis',.T.},{'Provision Vl',.T.},{'Valor Provisão',.T.},{'Valor Provision',.T.},{'Provision Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C4',.T.},{'NSZ_VAPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Provisão A',.T.},{'V Provis. A',.T.},{'Up Prov V',.T.},{'Valor da Provisão atualiz',.T.},{'Valor de Prov. Actualiz',.T.},{'Updated Provision Vl',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C5',.T.},{'NSZ_VCPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Corre Prov',.T.},{'V Corr Prov',.T.},{'Prov Cor V',.T.},{'Valor da Correção da Prov',.T.},{'Valor de Correcc de Prov',.T.},{'Prov Correction Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C6',.T.},{'NSZ_VJPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Juros Prov',.T.},{'V Inter. Pro',.T.},{'Prov Int V',.T.},{'Valor Juros da Provisão',.T.},{'Valor Intereses de Prov',.T.},{'Provision Interest Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C7',.T.},{'NSZ_SAPE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'S Ped Atual',.T.},{'S Ped Actual',.T.},{'Upd Ord Bal',.T.},{'Saldo Pedido Atualizado',.T.},{'Saldo Pedido Actualizado',.T.},{'Updated Order Balance',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C8',.T.},{'NSZ_SJUIZA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Saldo Juízo',.T.},{'Saldo Juicio',.T.},{'CourtBalance',.T.},{'Saldo Juízo Atualizado',.T.},{'Saldo Juicio Actualizado',.T.},{'Update Court Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'C9',.T.},{'NSZ_DTUASJ',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ult Atu S',.T.},{'Fc Ult Act S',.T.},{'Bal Up L Dt',.T.},{'Data Ultima At Saldo Juiz',.T.},{'Fch Ultima Act Saldo Juez',.T.},{'Legal Balance Last Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D0',.T.},{'NSZ_DTUASP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Sald Pedi',.T.},{'Fch Sald Ped',.T.},{'Ord Out Dt',.T.},{'Data Ult Atual Saldo Ped',.T.},{'Fch Ult Actual Saldo Ped',.T.},{'Ord. Bal. Curren Last Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D1',.T.},{'NSZ_QTRELA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Relacionados',.T.},{'Relacionados',.T.},{'Related',.T.},{'Qt Processos Relacionados',.T.},{'Ct Procesos Relacionados',.T.},{'Related Processes Qty',.T.},{'@s35',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA095QTDE(NSZ->NSZ_COD,'3'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095Qtde(NSZ->NSZ_COD,"3")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D2',.T.},{'NSZ_NOMEFT',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome Fantas.',.T.},{'Nomb Fantas',.T.},{'Trade Name',.T.},{'Nome Fantasia',.T.},{'Nombre Fantasia',.T.},{'Trade Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D3',.T.},{'NSZ_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Estado',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'Estado',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'@!',.T.},{"VAZIO().OR. J95UF('NSZMASTER')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D4',.T.},{'NSZ_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Municip',.T.},{'Cod Municip',.T.},{'City Code',.T.},{'Cod Municipio',.T.},{'Cod Municipio',.T.},{'City Code',.T.},{'',.T.},{"VAZIO().OR. J95UF('NSZMASTER')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NSZ',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D5',.T.},{'NSZ_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Munic.',.T.},{'Desc Munic.',.T.},{'City Desc',.T.},{'Descricao Municipio',.T.},{'Descripcion Municipio',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE( ' + DUPLAS  + 'CC2' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ') + M->NSZ_ESTADO+M->NSZ_CMUNIC, ' + DUPLAS  + 'CC2->CC2_MUN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione( ' + DUPLAS  + 'CC2' + DUPLAS  + ',1, xFilial(' + SIMPLES + 'CC2' + SIMPLES + ')+NSZ->NSZ_ESTADO+NSZ->NSZ_CMUNIC,CC2->CC2_MUN)',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D6',.T.},{'NSZ_CREGIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Regional',.T.},{'Cod Regional',.T.},{'Region Code',.T.},{'Codigo Regional',.T.},{'Codigo Regional',.T.},{'Region Code',.T.},{'',.T.},{'ExistCpo("SX5","JY"+M->NSZ_CREGIO).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JY',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D7',.T.},{'NSZ_DREGIO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Regional',.T.},{'Des Regional',.T.},{'Reg Desc',.T.},{'Descricao Regional',.T.},{'Descripcion Regional',.T.},{'Region Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'JY' + DUPLAS  + '+M->NSZ_CREGIO,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D8',.T.},{'NSZ_CDPSOL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Depto.',.T.},{'Cod Depto.',.T.},{'Dept Code',.T.},{'Codigo Depto Solicitante',.T.},{'Codigo Depto Solicitante',.T.},{'Requester Dept Code',.T.},{'',.T.},{'ExistCpo("SX5","JZ"+M->NSZ_CDPSOL).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JZ',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'D9',.T.},{'NSZ_DDPSOL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Depto',.T.},{'Desc Depto',.T.},{'Dept Desc',.T.},{'Desc Depto Solicitante',.T.},{'Desc Depto Solicitante',.T.},{'Requester Dept Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'JZ' + DUPLAS  + '+M->NSZ_CDPSOL,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E0',.T.},{'NSZ_SOLICI',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Solicitante',.T.},{'Solicitante',.T.},{'Requester',.T.},{'Solicitante',.T.},{'Solicitante',.T.},{'Requester',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E1',.T.},{'NSZ_SRESCO',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Re Con',.T.},{'Sigla Re Con',.T.},{'Con Re Acron',.T.},{'Sigla Resp Contrato',.T.},{'Sigla Resp Contrato',.T.},{'Contract Resp Party Acron',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',M->NSZ_SRESCO,9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSZ_SRESCO,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_CRESCO,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'073',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E2',.T.},{'NSZ_CRESCO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Resp Con',.T.},{'Cod Resp Con',.T.},{'Con Resp Cd',.T.},{'Cod Resp Contrato',.T.},{'Cod Resp Contrato',.T.},{'Contract Resp Party Code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NSZ_CRESCO,1).AND.JurVldRest('RD0',M->NSZ_CRESCO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E3',.T.},{'NSZ_DRESCO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Res Contrato',.T.},{'Res Contrato',.T.},{'Contract Res',.T.},{'Nome Responsavel Contrato',.T.},{'Nombre Respons. Contrato',.T.},{'Contract Resp Party Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_CRESCO,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E4',.T.},{'NSZ_DTLANC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Lanc',.T.},{'Fc Asiento',.T.},{'Entry Date',.T.},{'Data Lancamento',.T.},{'Fecha Asiento',.T.},{'Entry Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E5',.T.},{'NSZ_CODCON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Codigo do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"(ExistCpo('NY0',M->NSZ_CODCON,1).And.JurVldRest('NY0',M->NSZ_CODCON)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY0',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E6',.T.},{'NSZ_DESCON',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Tp Cont',.T.},{'Desc Tp Cont',.T.},{'Cont Tp Desc',.T.},{'Descricao Tipo Contrato',.T.},{'Descripcion Tipo Contrato',.T.},{'Contract Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NY0' + DUPLAS  + ',1,XFILIAL(' + SIMPLES + 'NY0' + SIMPLES + ')+NSZ->NSZ_CODCON,' + SIMPLES + 'NY0_DESC' + SIMPLES + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E7',.T.},{'NSZ_MULTA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Multa',.T.},{'Multa',.T.},{'Fine',.T.},{'Multa',.T.},{'Multa',.T.},{'Fine',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E8',.T.},{'NSZ_OBSMUL',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Multa',.T.},{'Obs.Multa',.T.},{'Fine Note',.T.},{'Observação Multa',.T.},{'Observacion multa',.T.},{'Fine Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'E9',.T.},{'NSZ_RESCIS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Rescisão',.T.},{'Rescision',.T.},{'Termination',.T.},{'Rescisão Contrato',.T.},{'Rescision contrato',.T.},{'Contract Termination',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F0',.T.},{'NSZ_FPGTO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Forma Pgto',.T.},{'Forma pago',.T.},{'Paymt Term',.T.},{'Forma Pagamento Contrato',.T.},{'Forma pago contrato',.T.},{'Contract Payment Term',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F1',.T.},{'NSZ_DTSOLI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Solicita',.T.},{'Fc.Solic.',.T.},{'Request Dt',.T.},{'Data de Solicitação',.T.},{'Fecha de solicitud',.T.},{'Request Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F2',.T.},{'NSZ_NUMPED',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num Pedido',.T.},{'Num.Pedido',.T.},{'Order Nr.',.T.},{'Número Pedido',.T.},{'Numero Pedido',.T.},{'Order Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F3',.T.},{'NSZ_CTIPMA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod.Tipo',.T.},{'Type Cd',.T.},{'Código do Tipo de Marca',.T.},{'Codigo de tipo de marca',.T.},{'Brand Type Code',.T.},{'',.T.},{"ExistCpo('NY6',M->NSZ_CTIPMA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY6',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F4',.T.},{'NSZ_DTIPMA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo',.T.},{'Desc.Tipo',.T.},{'Type Des',.T.},{'Descrição do Tipo Marca',.T.},{'Descripcion de tipo marca',.T.},{'Brand Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NY6',1,XFILIAL('NY6')+NSZ->NSZ_CTIPMA,'NY6_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F5',.T.},{'NSZ_JUSTPR',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Jus Prioriza',.T.},{'Just.Priorid',.T.},{'Prior Just',.T.},{'Justificativa Priorização',.T.},{'Justificativa prioridad',.T.},{'Prioritization Justificat',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F6',.T.},{'NSZ_NOMEMA',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Marca',.T.},{'Nombre marca',.T.},{'Brand Name',.T.},{'Nome da Marca',.T.},{'Nombre de la marca',.T.},{'Brand Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F7',.T.},{'NSZ_SITREL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Situação Rel',.T.},{'Situac.Infor',.T.},{'Report Stat.',.T.},{'Situação Relatório',.T.},{'Situacion informe',.T.},{'Report Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F8',.T.},{'NSZ_DTSITU',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Sit Rel',.T.},{'Fc.Sit.Infor',.T.},{'Rep. St. Dt.',.T.},{'Data Situação Relatório',.T.},{'Fecha situacion informe',.T.},{'Report Status Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'F9',.T.},{'NSZ_CSITMA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Sit Marc',.T.},{'Cod.Sit.Marc',.T.},{'Brand St. Cd',.T.},{'Código Situação Marca',.T.},{'Codigo situacion marca',.T.},{'Brand Status Code',.T.},{'',.T.},{"ExistCpo('NY7',M->NSZ_CSITMA,1) .OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY7',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G0',.T.},{'NSZ_DSITMA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Situação',.T.},{'Desc.Situac.',.T.},{'Status Desc.',.T.},{'Desc. Situação Marca',.T.},{'Desc.situacion marca',.T.},{'Brand Status Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NY7',1,XFILIAL('NY7')+NSZ->NSZ_CSITMA, 'NY7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NY7',1,XFILIAL('NY7')+ NSZ->NSZ_CSITMA, 'NY7_DESC')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G1',.T.},{'NSZ_BITMAP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Logomarca',.T.},{'Logomarca',.T.},{'Logo',.T.},{'Logomarca',.T.},{'Logomarca',.T.},{'Logo',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G2',.T.},{'NSZ_CNATMA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Natureza',.T.},{'Cod.Modalid.',.T.},{'Class Code',.T.},{'Código Natureza',.T.},{'Codigo modalidad',.T.},{'Class Code',.T.},{'',.T.},{"ExistCpo('NY8',M->NSZ_CNATMA,1) .OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY8',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G3',.T.},{'NSZ_DNATMA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Nat Mar',.T.},{'Desc Mod Mar',.T.},{'Br. Cl. Desc',.T.},{'Desc Natureza Marca',.T.},{'Desc.modalidad marca',.T.},{'Brand Class Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NY8',1,XFILIAL('NY8')+ NSZ->NSZ_CNATMA,'NY8_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NY8',1,XFILIAL('NY8')+ NSZ->NSZ_CNATMA,'NY8_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G4',.T.},{'NSZ_ESPECI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Especifica.',.T.},{'Especific.',.T.},{'Specific.',.T.},{'Especificação',.T.},{'Especificacion',.T.},{'Specification',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G5',.T.},{'NSZ_DTPROR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Prorrog',.T.},{'Fc.Prorrogac',.T.},{'Postpon. Dt.',.T.},{'Data Prorrogação',.T.},{'Fecha prorrogacion',.T.},{'Postponement Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G6',.T.},{'NSZ_SIGRES',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Resp',.T.},{'Sigla Resp',.T.},{'Resp Acron',.T.},{'Sigla Responsável',.T.},{'Sigla responsable',.T.},{'Resp Party Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',M->NSZ_SIGRES,9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NSZ_SIGRES,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ->NSZ_SIGRES,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'073',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G7',.T.},{'NSZ_CODRES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Resp',.T.},{'Cód.Resp.',.T.},{'Resp Code',.T.},{'Código Responsável',.T.},{'Codigo responsable',.T.},{'Responsible Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('RD0',M-> NSZ_CODRES,1).AND.JurVldRest('RD0',M->NSZ_CODRES))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G8',.T.},{'NSZ_NOMRES',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Resp. Licita',.T.},{'Resp. Licit.',.T.},{'Bid. Resp.',.T.},{'Responsável Licitação',.T.},{'Responsable licitacion',.T.},{'Bidding Resp Party',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NSZ-> NSZ_CODRES,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NSZ-> NSZ_CODRES,'RD0_NOME')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'G9',.T.},{'NSZ_DTEMIS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Emissão',.T.},{'Fc.Emision',.T.},{'Issue Date',.T.},{'Data Emissão',.T.},{'Fecha emision',.T.},{'Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H0',.T.},{'NSZ_DTCERT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Certame',.T.},{'Fc Certamen',.T.},{'Certame Date',.T.},{'Data de Certame',.T.},{'Fecha de Certamen',.T.},{'Certame Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H1',.T.},{'NSZ_NUMLIC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm. Licitac',.T.},{'No. Licitac.',.T.},{'Bidding Nr',.T.},{'Número Licitação',.T.},{'Numero Licitacion',.T.},{'Bidding Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H2',.T.},{'NSZ_NUMCON',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num Contrato',.T.},{'No.Contrato',.T.},{'Contract No.',.T.},{'Número do Contrato',.T.},{'Numero del contrato',.T.},{'Contract Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H3',.T.},{'NSZ_DTLICI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Licitac',.T.},{'Fc.Licitac.',.T.},{'Bid Date',.T.},{'Data Licitação',.T.},{'Fecha licitacion',.T.},{'Bid Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H4',.T.},{'NSZ_CMOLIC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moe Lici',.T.},{'Cod.Mon.Lic.',.T.},{'Bid Cur Cd',.T.},{'Código Moeda Licitação',.T.},{'Codigo moneda licitacion',.T.},{'Bid Currency Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('CTO',M-> NSZ_CMOLIC,1).AND.(JAVLDCAMPO('NSZMASTER', 'NSZ_CMOLIC', 'CTO', 'CTO_BLOQ', '2' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H5',.T.},{'NSZ_DMOLIC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sim Moe Lici',.T.},{'Sim.Mon.Lic.',.T.},{'Bid Cur Symb',.T.},{'Símbolo Moeda Licitação',.T.},{'Simbolo moneda licitacion',.T.},{'Bid Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NSZ->NSZ_CMOLIC,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NSZ->NSZ_CMOLIC,'CTO_SIMB')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H6',.T.},{'NSZ_VLDOTA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Dotação Orça',.T.},{'Dot. Presup.',.T.},{'Budget Alloc',.T.},{'Dotação Orçamen. Contrato',.T.},{'Dotac. Presup. Contrato',.T.},{'Contract Budget Allocatio',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H7',.T.},{'NSZ_CMODLI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Modalid',.T.},{'Cod.Modalid.',.T.},{'Modality Cod',.T.},{'Código Modalidade',.T.},{'Codigo modalidad',.T.},{'Modality Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('NY4',M-> NSZ_CMODLI,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY4',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H8',.T.},{'NSZ_DMODLI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Modalid',.T.},{'Desc Modalid',.T.},{'Modality Des',.T.},{'Descrição Modalidade',.T.},{'Descripcion modalidad',.T.},{'Modality Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NY4',1,XFILIAL('NY4')+NSZ->NSZ_CMODLI,'NY4_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NY4',1,XFILIAL('NY4')+NSZ->NSZ_CMODLI,'NY4_DESC')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'H9',.T.},{'NSZ_CCRIJU',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Critério',.T.},{'Cod.Criterio',.T.},{'CriterionCod',.T.},{'Código Critério Julgament',.T.},{'Codigo criterio juicio',.T.},{'Judgment Criterion Code',.T.},{'',.T.},{"(ExistCpo('NY5',M->NSZ_CCRIJU,1)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY5',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I0',.T.},{'NSZ_DCRIJU',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Critério',.T.},{'Desc.Criter.',.T.},{'Criter. Desc',.T.},{'Descrição Critério',.T.},{'Descripcion criterio',.T.},{'Criterion Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NY5',1,XFILIAL('NY4')+NSZ->NSZ_CCRIJU,'NY5_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NY5',1,XFILIAL('NY4')+NSZ->NSZ_CCRIJU,'NY5_DESC')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I1',.T.},{'NSZ_DTCONC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Conclus',.T.},{'Fc.Conclus.',.T.},{'Conclus Date',.T.},{'Data Conclusão',.T.},{'Fecha conclusion',.T.},{'Conclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I2',.T.},{'NSZ_CTPSOC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Tipo Socieda',.T.},{'Tp. Sociedad',.T.},{'Society Type',.T.},{'Tipo Sociedade',.T.},{'Tipo Sociedad',.T.},{'Society Type',.T.},{'',.T.},{'Vazio().OR.ExistCPO("SX5","J4"+M->NSZ_CTPSOC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'J4',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I3',.T.},{'NSZ_DTPSOC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Tipo So',.T.},{'Desc Tipo So',.T.},{'Soc.Tp Desc.',.T.},{'Descrição Tipo Sociedade',.T.},{'Descripcion Tipo Sociedad',.T.},{'Society Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'J4' + DUPLAS  + '+NSZ-> NSZ_CTPSOC,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"J4"+NSZ-> NSZ_CTPSOC,"X5_DESCRI")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I4',.T.},{'NSZ_DENOM',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Denom Anteri',.T.},{'Denom.Anter.',.T.},{'Prev Denom',.T.},{'Denominações Anteriores',.T.},{'Denominaciones anteriores',.T.},{'Previous Denominations',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I5',.T.},{'NSZ_ALVARA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Alvará',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'Alvará',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I6',.T.},{'NSZ_CNAE',.T.},{'C',.T.},{9,.T.},{0,.T.},{'CNAE Princip',.T.},{'CNAE Princip',.T.},{'Main CNAE',.T.},{'CNAE Principal',.T.},{'CNAE Principal',.T.},{'Main CNAE',.T.},{'9999-9/99',.T.},{"Vazio().OR.ExistCpo('CC3')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC3',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I7',.T.},{'NSZ_LOGRAD',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Public Area',.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Public Area',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I8',.T.},{'NSZ_LOGNUM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Número',.T.},{'Numero',.T.},{'Number',.T.},{'Número',.T.},{'Numero',.T.},{'Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'I9',.T.},{'NSZ_COMPLE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Complemento',.T.},{'Complemento',.T.},{'Complement',.T.},{'Complemento',.T.},{'Complemento',.T.},{'Complement',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J0',.T.},{'NSZ_BAIRRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J1',.T.},{'NSZ_CEP',.T.},{'C',.T.},{9,.T.},{0,.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J2',.T.},{'NSZ_ULTCON',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Últ Consolid',.T.},{'Ult.Consolid',.T.},{'Last Consoli',.T.},{'Última Consolidação',.T.},{'Ultima consolidacion',.T.},{'Last Consolidation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J3',.T.},{'NSZ_ALTPOS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Alt Posterio',.T.},{'Mod.Post.',.T.},{'Later Ch.',.T.},{'Alterações Posteriores',.T.},{'Modificaciones poster.',.T.},{'Later Changes',.T.},{'',.T.},{"Vazio().OR. Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J4',.T.},{'NSZ_DESALT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Desc Alteraç',.T.},{'Desc Modific',.T.},{'Chg Desc',.T.},{'Descrição Alterações',.T.},{'Descripcion modificacion',.T.},{'Changes Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J5',.T.},{'NSZ_OBJSOC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Obj Social',.T.},{'Obj.Social',.T.},{'Social Obj',.T.},{'Objeto Social',.T.},{'Objeto Social',.T.},{'Social Object',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J6',.T.},{'NSZ_OPOSIC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Oposição?',.T.},{'¿Oposicion?',.T.},{'Opposition?',.T.},{'Oposição?',.T.},{'¿Oposicion?',.T.},{'Opposition?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J7',.T.},{'NSZ_CCORRE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Corresp',.T.},{'Cod Corresp',.T.},{'Corr Code',.T.},{'Código Correspondente',.T.},{'Codigo Correspondiente',.T.},{'Corresponding Code',.T.},{'@!',.T.},{"Vazio() .OR. (ExistCpo('SA2', M->NSZ_CCORRE, 1) .AND. JA95VA2NSZ(M->NSZ_CCORRE))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2NUQ',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J8',.T.},{'NSZ_LCORRE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corresp',.T.},{'Tda Corresp',.T.},{'Corresp Stor',.T.},{'Loja Correspondente',.T.},{'Tienda correspondiente',.T.},{'Corresponding Store',.T.},{'@!',.T.},{"Vazio() .OR. (ExistCpo('SA2', M->NSZ_CCORRE + M->NSZ_LCORRE, 1) .AND. JA095VSA2(M->NSZ_CCORRE, M->NSZ_LCORRE))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'J9',.T.},{'NSZ_DCORRE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Corresp',.T.},{'Nomb Corresp',.T.},{'Corresp Name',.T.},{'Nome Correspondente',.T.},{'Nombre correspondiente',.T.},{'Corresponding Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('SA2', 1, XFILIAL('SA2') + NSZ->NSZ_CCORRE + NSZ->NSZ_LCORRE, 'A2_NOME'), '')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('SA2',1, XFILIAL('SA2') +NSZ->NSZ_CCORRE+NSZ->NSZ_LCORRE, 'A2_NOME')",.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K0',.T.},{'NSZ_CAREAN',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Área Neg',.T.},{'Cod Area Neg',.T.},{'Bus Area Cod',.T.},{'Código Área Negócio',.T.},{'Codigo area negocio',.T.},{'Business Area Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('NY9', M->NSZ_CAREAN, 1) .AND. JurVldRest('NY9', M->NSZ_CAREAN))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY9',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K1',.T.},{'NSZ_DAREAN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Área Ne',.T.},{'Desc.Ar.Neg.',.T.},{'Bus Area Des',.T.},{'Descrição Área Negócio',.T.},{'Descripc.Area Negocio',.T.},{'Business Area Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NY9', 1, XFILIAL('NY9') + NSZ->NSZ_CAREAN, 'NY9_DESC'), '')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K2',.T.},{'NSZ_CTPSOL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Sol',.T.},{'Cod.Tp.Solic',.T.},{'Sol Type Cod',.T.},{'Código Tipo Solicitação',.T.},{'Codigo Tipo Solicitud',.T.},{'Request Type Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('NYA', M->NSZ_CTPSOL, 1) .AND. JurVldRest('NYA', M->NSZ_CTPSOL))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYA',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K3',.T.},{'NSZ_DTPSOL',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Tipo So',.T.},{'Des Tipo Sol',.T.},{'So Type Desc',.T.},{'Descrição Tipo Solicitaçã',.T.},{'Descrip. Tipo Solicitud',.T.},{'Request Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYA' + DUPLAS  + ', 1, XFILIAL(' + SIMPLES + 'NYA' + SIMPLES + ')+NSZ->NSZ_CTPSOL, ' + DUPLAS  + 'NYA_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + DUPLAS  + 'NYA' + DUPLAS  + ',1,XFILIAL(' + SIMPLES + 'NYA' + SIMPLES + ')+NSZ->NSZ_CTPSOL,' + DUPLAS  + 'NYA_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K4',.T.},{'NSZ_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod.Moneda',.T.},{'Currency Cd',.T.},{'Código Moeda',.T.},{'Codigo moneda',.T.},{'Currency Code',.T.},{'',.T.},{"Vazio() .OR. (ExistCpo('CTO', M-> NSZ_CMOEDA, 1) .AND. (JAVLDCAMPO('NSZMASTER', 'NSZ_CMOEDA', 'CTO', 'CTO_BLOQ', '2' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('CTO', 1, XFILIAL('CTO') + NSZ-> NSZ_CMOEDA, 'CTO_SIMB'), '')",.T.},{'JURCTO',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO', 1, xFilial('CTO') + NSZ-> NSZ_CMOEDA, 'CTO_SIMB')",.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K5',.T.},{'NSZ_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símb Moeda',.T.},{'Simb.Moneda',.T.},{'Curr Symbl',.T.},{'Símbolo Moeda',.T.},{'Simbolo moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('CTO', 1, XFILIAL('CTO') + NSZ->NSZ_CMOEDA, 'CTO_SIMB'), '')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K6',.T.},{'NSZ_VALOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K7',.T.},{'NSZ_ELABOR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Elaborado',.T.},{'Elaborado',.T.},{'Executed',.T.},{'Elaborado',.T.},{'Elaborado',.T.},{'Executed',.T.},{'',.T.},{"Vazio() .OR. Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Jurídico Interno;2=Escritório Externo',.T.},{'1=Juridico interno;2=Oficina externa',.T.},{'1=Legal Internal;2=External Office',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K8',.T.},{'NSZ_TPPROC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Procura',.T.},{'Tipo Procur.',.T.},{'PowAtt. Type',.T.},{'Tipo Procuração',.T.},{'Tipo procuracion',.T.},{'Power Attorney Type',.T.},{'',.T.},{"Vazio().Or.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pública;2=Privada',.T.},{'1=Publica;2=Privada',.T.},{'1=Public;2=Private',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'K9',.T.},{'NSZ_CSBPRO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Subtipo Proc',.T.},{'Subtipo proc',.T.},{'POA Subtype',.T.},{'Subtipo Procuração',.T.},{'Subtipo procuracion',.T.},{'Power of Attorney Subtype',.T.},{'',.T.},{'Vazio().OR.ExistCPO("SX5","J5"+M->NSZ_CSBPRO)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'J5',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L0',.T.},{'NSZ_DSBPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Subtipo',.T.},{'Desc.Subtipo',.T.},{'Subtype Desc',.T.},{'Descrição Subtipo Procura',.T.},{'Descripcion subtipo proc.',.T.},{'POA Subtype Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'J5' + DUPLAS  + '+NSZ-> NSZ_CSBPRO,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"J5"+NSZ-> NSZ_CSBPRO,"X5_DESCRI")',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L1',.T.},{'NSZ_PODER',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Poderes',.T.},{'Poderes',.T.},{'Powers',.T.},{'Poderes',.T.},{'Poderes',.T.},{'Powers',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L2',.T.},{'NSZ_DTASSI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Assinat',.T.},{'Fecha firma',.T.},{'Signature Dt',.T.},{'Data Assinatura',.T.},{'Fecha firma',.T.},{'Signature Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L3',.T.},{'NSZ_SUBEST',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Substabeleci',.T.},{'Substablec.',.T.},{'Substitution',.T.},{'Substabelecimento',.T.},{'Substablecimiento',.T.},{'Substitution',.T.},{'',.T.},{"Vazio().Or.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L4',.T.},{'NSZ_OBJCON',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obj Contrato',.T.},{'Obj Contrato',.T.},{'Contract Obj',.T.},{'Objeto do Contrato',.T.},{'Objeto del Contrato',.T.},{'Contract Object',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L5',.T.},{'NSZ_VLCONT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr Contrato',.T.},{'Vlr Contrato',.T.},{'Contract Vl.',.T.},{'Valor do Contrato',.T.},{'Valor del Contrato',.T.},{'Contract Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L6',.T.},{'NSZ_CCPCON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'C. Pgt. Cont',.T.},{'C. Pg. Contr',.T.},{'Cont.Paym.T.',.T.},{'Cond. Pagamento Contrato',.T.},{'Cond. Pago Contrato',.T.},{'Contract Payment Term',.T.},{'',.T.},{"Vazio().OR.ExistCpo('SE4',M->NSZ_CCPCON,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L7',.T.},{'NSZ_DCPCON',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Desc Cond Pg',.T.},{'Desc Cond Pg',.T.},{'Paym.T.Desc.',.T.},{'Desc Cond Pagto Contrato',.T.},{'Desc Cond Pago Contrato',.T.},{'Contract Paym. Term Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SE4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SE4' + DUPLAS  + ')+NSZ->NSZ_CCPCON,' + DUPLAS  + 'E4_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L8',.T.},{'NSZ_MULCON',.T.},{'N',.T.},{6,.T.},{2,.T.},{'% Multa Cont',.T.},{'% Multa Cont',.T.},{'Cont.Fine %',.T.},{'% Multa do Contrato',.T.},{'% Multa del Contrato',.T.},{'Contract Fine %',.T.},{'@E 999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'L9',.T.},{'NSZ_INDCON',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Índice Multa',.T.},{'Indice Multa',.T.},{'Fine Index',.T.},{'Índice multa do contrato',.T.},{'Indice multa del contrato',.T.},{'Contract Fine Index',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M0',.T.},{'NSZ_CSTATL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Status',.T.},{'Estatus',.T.},{'Status',.T.},{'Status Liminar',.T.},{'Estatus Fallo Preliminar',.T.},{'Liminar Status',.T.},{'',.T.},{'Vazio().Or.Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Vigor;2=Revogado;3=Indeferido',.T.},{'1=Vigor;2=Revocado;3=Denegado',.T.},{'1=Force;2=Revoked;3=Dismissed',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M1',.T.},{'NSZ_CSITUL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situación',.T.},{'Status',.T.},{'Situacao Liminar',.T.},{'Situacion Fallo Prelimina',.T.},{'Injunction Status',.T.},{'',.T.},{'Vazio().Or.Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Especifica;2=Generica',.T.},{'1=Especifica;2=Generica',.T.},{'1=Specific;2=Generic',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M2',.T.},{'NSZ_DTINLI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inicio',.T.},{'Fch Inicio',.T.},{'Start Date',.T.},{'Data Inicio Liminar',.T.},{'Fecha Inicio Fallo Prelim',.T.},{'Injunction Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M3',.T.},{'NSZ_DTFILI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Termino',.T.},{'Fch Termino',.T.},{'End Date',.T.},{'Dt Termino Liminar',.T.},{'Fch Termino Fallo Prelim',.T.},{'Injunction End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M4',.T.},{'NSZ_OBSLIV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Vigor',.T.},{'Obs Vigor',.T.},{'Effect. Note',.T.},{'Observacao Liminar Vigor',.T.},{'Observ. Fallo Prel. Vigor',.T.},{'Effective Injunction Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M5',.T.},{'NSZ_OBSLIR',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Revogada',.T.},{'Obs Revocada',.T.},{'Revoked Note',.T.},{'Observac Liminar Revogada',.T.},{'Observ. Fallo Prel. Rev.',.T.},{'Revoked Injunction Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'4',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M6',.T.},{'NSZ_VCENVO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Corre Envo',.T.},{'V Corre Invo',.T.},{'Inv. Crrt. V',.T.},{'Valor Correcao Envolvido',.T.},{'Valor Correccion Involuc',.T.},{'Involved Correction Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NSZ',.T.},{'M7',.T.},{'NSZ_VJENVO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Juros Envo',.T.},{'V Inte Invo',.T.},{'Inv. Int. V',.T.},{'Valor Juros Envolvido',.T.},{'Valor Interes Involucrado',.T.},{'Involved Interests Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'S',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NS0','1','NS0_FILIAL+NS0_CDOC+NS0_COD','Cód padrão + Código','Cod estandar + Codigo','Stand. code + Code','S','','','S'} )
aAdd( aSIX, {'NS0','2','NS0_FILIAL+NS0_CDOC+NS0_CATIV','Cód padrão + Cód Atividad','Cod estandar + Cod Activ','Stand. code + Activity Cd','S','','','N'} )
aAdd( aSIX, {'NS1','1','NS1_FILIAL+NS1_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NS1','2','NS1_FILIAL+NS1_CDOC+NS1_CATIV','Cod padrão + Cód ati ebil','Cod estandar + Cod acti ebi','Stand. cd. + Ebil act cd','S','','','S'} )
aAdd( aSIX, {'NS1','3','NS1_FILIAL+NS1_CDOC+NS1_CATIVJ','Cod padrão + Cód ati jur','Cod estandar + Cod acti jur','Stand. cd. + Legal act cd','S','','','S'} )
aAdd( aSIX, {'NS2','1','NS2_FILIAL+NS2_CDOC+NS2_COD','Cód padrão + Código','Cod estandar + Codigo','Default Cd + Code','S','','','S'} )
aAdd( aSIX, {'NS2','2','NS2_FILIAL+NS2_CDOC+NS2_CCATE+NS2_CCATEJ','Cód padrão + Cód cat ebil + Cód cat jur','Cod estandar + Cod cat ebil + Cod cat jur','Default Cd + Ebil Cat Cd + Leg Cat Cd','S','','','S'} )
aAdd( aSIX, {'NS2','3','NS2_FILIAL+NS2_CDOC+NS2_CCATEJ','Cód padrão + Cód cat jur','Cod estandar + Cod cat jur','Default Cd + Leg Cat Cd','S','','','S'} )
aAdd( aSIX, {'NS3','1','NS3_FILIAL+NS3_CDOC+NS3_COD','Cód padrão + Código','Cod estandar + Codigo','Stand. code + Code','S','','','S'} )
aAdd( aSIX, {'NS3','2','NS3_FILIAL+NS3_CDOC+NS3_CDESP','Cód padrão + Código Desp','Cod estandar + Codigo Gasto','Stand. code + Exp. Code','S','','','N'} )
aAdd( aSIX, {'NS4','1','NS4_FILIAL+NS4_CDOC+NS4_COD','Cód padrão + Código','Cod estandar + Codigo','Default Code + Code','S','','','S'} )
aAdd( aSIX, {'NS4','2','NS4_FILIAL+NS4_CDOC+NS4_CDESP+NS4_CDESPJ','Cód padrão + Cód des ebil + Cód desp jur','Cod estandar + Cod gas ebil + Cod gas jur','Default Code + Eb Exp Code + Leg Exp Code','S','','','S'} )
aAdd( aSIX, {'NS4','3','NS4_FILIAL+NS4_CDOC+NS4_CDESPJ','Cód padrão + Cód desp jur','Cod estandar + Cod gas jur','Default Code + Leg Exp Code','S','','','S'} )
aAdd( aSIX, {'NS5','1','NS5_FILIAL+NS5_CTAB+NS5_CSERV','Cód tab serv + Cód serv tab','Cod tab ser + Cod serv ta','Ser. Tb. Cd. + Tb. Ser. Cd.','S','','','N'} )
aAdd( aSIX, {'NS5','2','NS5_FILIAL+NS5_CTAB','Cód tab serv','Cod tab ser','Ser. Tb. Cd.','S','','','N'} )
aAdd( aSIX, {'NS6','1','NS6_FILIAL+NS6_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NS6','2','NS6_FILIAL+NS6_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NS7','1','NS7_FILIAL+NS7_COD','Cód Escrit.','Cod.Ofic.','Firm Code','S','','','S'} )
aAdd( aSIX, {'NS7','2','NS7_FILIAL+NS7_NOME','Nome','Nombre','Name','S','','','S'} )
aAdd( aSIX, {'NS7','3','NS7_FILIAL+NS7_RAZAO','Razão Social','Razon Social','Company Name','S','','','S'} )
aAdd( aSIX, {'NS7','4','NS7_FILIAL+NS7_CFILIA+NS7_CEMP','Cód Filial + Cód. Empresa','Cod Sucursal + Cod. Empresa','Branch Cd + Company Cd','S','','','S'} )
aAdd( aSIX, {'NS8','1','NS8_FILIAL+NS8_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NS8','2','NS8_FILIAL+NS8_DESCHV','Palavra Chav','Palabra Clav','Key Word','S','','','S'} )
aAdd( aSIX, {'NS9','1','NS9_FILIAL+NS9_CTAB','Cód tabela','Cod tabla','Table Code','S','','','N'} )
aAdd( aSIX, {'NS9','2','NS9_FILIAL+NS9_CCAT','Cód categ','Cod categ','Catg.Code','S','','','N'} )
aAdd( aSIX, {'NS9','3','NS9_FILIAL+NS9_CTAB+NS9_CCAT','Cód tabela + Cód categ','Cod tabla + Cod categ','Table Code + Catg.Code','S','','','N'} )
aAdd( aSIX, {'NSA','1','NSA_FILIAL+NSA_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSA','2','NSA_FILIAL+NSA_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSB','1','NSB_FILIAL+NSB_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSB','2','NSB_FILIAL+NSB_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSC','1','NSC_FILIAL+NSC_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSC','2','NSC_FILIAL+NSC_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSD','1','NSD_FILIAL+NSD_CTAB+NSD_CPART','Tab Honor + Cód Partic','Tab Honor + Cod Partic','Fee Table + Partic Code','S','','','S'} )
aAdd( aSIX, {'NSD','2','NSD_FILIAL+NSD_CTAB+NSD_CCAT','Tab Honor + Cód categ','Tab Honor + Cod categ','Fee Table + Catg.Code','S','','','N'} )
aAdd( aSIX, {'NSE','1','NSE_FILIAL+NSE_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSE','2','NSE_FILIAL+NSE_CESC','Cód Escrit','Cod Oficina','Firm Code','S','','','S'} )
aAdd( aSIX, {'NSF','1','NSF_FILIAL+NSF_CUSER','Cod user','Cod user','User Cod.','S','','','S'} )
aAdd( aSIX, {'NSG','1','NSG_FILIAL+NSG_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSH','1','NSH_FILIAL+NSH_CACESS','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSI','1','NSI_FILIAL+NSI_CACESS+NSI_CPART','Cod acesso + Cod part','Cod acceso + Cod part','Access Code + Part Code','S','','','S'} )
aAdd( aSIX, {'NSK','1','NSK_FILIAL+NSK_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSK','2','NSK_FILIAL+NSK_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSK','3','NSK_FILIAL+NSK_CESCR+NSK_DESC','Cod do esc + Descricao','Cod oficina + Descripcion','Firm Code + Description','S','','','S'} )
aAdd( aSIX, {'NSL','1','NSL_FILIAL+NSL_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSL','2','NSL_FILIAL+NSL_DESC','Descricao','Descripcion','Description','S','','','N'} )
aAdd( aSIX, {'NSM','1','NSM_FILIAL+NSM_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSM','2','NSM_FILIAL+NSM_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSN','1','NSN_FILIAL+NSN_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSN','2','NSN_FILIAL+NSN_DESC','Descricao','Descripcion','Description','S','','','N'} )
aAdd( aSIX, {'NSO','1','NSO_FILIAL+NSO_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSO','2','NSO_FILIAL+NSO_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSP','1','NSP_FILIAL+NSP_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSP','2','NSP_FILIAL+NSP_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSQ','1','NSQ_FILIAL+NSQ_COD','Cód Tipo Con','Cod Tipo Con','Con Type Cd','S','','','S'} )
aAdd( aSIX, {'NSQ','2','NSQ_FILIAL+NSQ_DESC','Des Tipo Con','Des Tipo Con','Con Type Des','S','','','S'} )
aAdd( aSIX, {'NSR','1','NSR_FILIAL+NSR_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSR','2','NSR_FILIAL+NSR_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSS','1','NSS_FILIAL+NSS_CPART+NSS_CC','Cód Particip + Centro Custo','Cod Particip + Centro Costo','Partic. Code + Cost Center','S','','','N'} )
aAdd( aSIX, {'NSS','2','NSS_FILIAL+NSS_CPART+NSS_CC+NSS_COD','Cód Particip + Centro Custo + Codigo','Cod Particip + Centro Costo + Codigo','Partic. Code + Cost Center + Code','S','','','N'} )
aAdd( aSIX, {'NST','1','NST_FILIAL+NST_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NST','2','NST_FILIAL+NST_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NST','3','NST_FILIAL+NST_CEMPM','Cod Emp Mae','Cod Emp Prin','Par Comp Cd','S','','','S'} )
aAdd( aSIX, {'NSU','1','NSU_FILIAL+NSU_CAJURI+NSU_CFORNE+NSU_LFORNE+NSU_INSTAN+NSU_SEQUEN+NSU_SEQORI+NSU_COD','Cód Ass Jur + Cód Fornec + Loja Fornce + Instância + Sequência + Seq O','Cod Asun Jur + Cod. Prov. + Tda Prov + Instancia + Secuencia + Sec.Ori','Legal Sub Cd + Sup. Code + Sup. Store + Instance + Sequence + Origin.','S','','','S'} )
aAdd( aSIX, {'NSU','2','NSU_FILIAL+NSU_CTCONT+NSU_CAJURI+NSU_CFORNE+NSU_LFORNE+NSU_INSTAN+NSU_SEQUEN+NSU_SEQORI+NSU_COD','Cód Tipo Con + Cód Ass Jur + Cód Fornec + Loja Fornce + Instância + Se','Cod Tipo Con + Cod Asun Jur + Cod. Prov. + Tda Prov + Instancia + Secu','Con Tp Cd + Legal Sub Cd + Sup. Code + Sup. Store + Instance + Sequenc','S','','','S'} )
aAdd( aSIX, {'NSV','1','NSV_FILIAL+NSV_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSV','2','NSV_FILIAL+NSV_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSW','1','NSW_FILIAL+NSW_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSW','2','NSW_FILIAL+NSW_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NSX','1','NSX_FILIAL+NSX_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSY','1','NSY_FILIAL+NSY_CAJURI','Cód Assunto','Cod Asunto','Matter Code','S','','','S'} )
aAdd( aSIX, {'NSY','2','NSY_FILIAL+NSY_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSY','3','NSY_FILIAL+NSY_COD+NSY_CAJURI','Código + Cód Assunto','Codigo + Cod Asunto','Code + Matter Code','S','','','N'} )
aAdd( aSIX, {'NSZ','1','NSZ_FILIAL+NSZ_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NSZ','2','NSZ_FILIAL+NSZ_CCLIEN+NSZ_LCLIEN+NSZ_NUMCAS','Cód Cliente + Loja + Núm Caso','Cod Cliente + Tienda + Num. Caso','Customer Cd + Store + Case Nr','S','','','N'} )
aAdd( aSIX, {'NSZ','3','NSZ_FILIAL+NSZ_CGRCLI+NSZ_CCLIEN+NSZ_LCLIEN','Cód Grupo + Cód Cliente + Loja','Cod Grupo + Cod Cliente + Tienda','Group Cd + Customer Cd + Store','S','','','N'} )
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

aAdd( aSX7, {'NS1_CATIVJ','001','NRC->NRC_DESC','NS1_DATIVJ','P','S','NRC',1,'xFilial("NRC")+M->NS1_CATIVJ','S',''} )
aAdd( aSX7, {'NS2_CCATEJ','001','NRN->NRN_DESC','NS2_DCATEJ','P','S','NRN',1,'xFilial("NRN")+M->NS2_CCATEJ','S',''} )
aAdd( aSX7, {'NS4_CDESPJ','001','NRH->NRH_DESC','NS4_DDESPJ','P','S','NRH',1,'xFilial("NRH")+M->NS4_CDESPJ','S',''} )
aAdd( aSX7, {'NS5_CSERV','001','NRD->NRD_DESCH','NS5_DSERV','P','S','NRD',1,'xFilial("NS5")+M->NS5_CSERV','S',''} )
aAdd( aSX7, {'NS5_MOEDAT','001','CTO->CTO_SIMB','NS5_DMOEDA','P','S','CTO',1,'XFILIAL("CTO")+M->NS5_MOEDAT','S',''} )
aAdd( aSX7, {'NS7_CEMP','001',"GetADvFVal( 'SM0','M0_NOME', M->NS7_CEMP, 1, '' )",'NS7_DFILIA','P','N','',0,'M->NS7_CEMP+M->NS7_CFILIA','S',''} )
aAdd( aSX7, {'NS7_CFILIA','001',"GetADvFVal( 'SM0','M0_NOME', M->NS7_CEMP+M->NS7_CFILIA, 1, '' )",'NS7_DFILIA','P','N','',0,'M->NS7_CEMP+M->NS7_CFILIA','S',''} )
aAdd( aSX7, {'NS7_CMUNIC','001','CC2->CC2_MUN','NS7_DMUNIC','P','S','CC2',1,'xFilial("CC2")+M->NS7_ESTADO+M->NS7_CMUNIC','S',''} )
aAdd( aSX7, {'NS7_COD','001','NS7->NS7_NOME','NVE_DESCRI','P','S','NS7',1,'xFilial("NS7")+M->NS7_COD','S',''} )
aAdd( aSX7, {'NS7_CPAIS','001','SYA->YA_DESCR','NS7_DPAIS','P','S','SYA',1,'xFilial("SYA")+M->NS7_CPAIS','S',''} )
aAdd( aSX7, {'NS7_ESTADO','001','""','NS7_CMUNIC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NS9_CCAT','001','NRN->NRN_DESC','NS9_DCAT','P','S','NRN',1,'XFILIAL("NRN")+M->NS9_CCAT','S',''} )
aAdd( aSX7, {'NSD_CCAT','001','NRN->NRN_DESC','NSD_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NSD_CCAT','S',''} )
aAdd( aSX7, {'NSD_CPART','001','RD0->RD0_NOME','NSD_DPART','P','S','RD0',1,'XFILIAL("RD0")+M->NSD_CPART','S',''} )
aAdd( aSX7, {'NSD_CPART','002','NUR->NUR_CCAT','NSD_CCAT','P','S','NUR',1,'XFILIAL("NUR")+M->NSD_CPART','S',''} )
aAdd( aSX7, {'NSD_SIGLA','001','""','NSD_DPART','P','N','',0,'','S','EMPTY(M->NSD_SIGLA)'} )
aAdd( aSX7, {'NSD_SIGLA','002','RD0->RD0_CODIGO','NSD_CPART','P','S','RD0',9,'xFilial("RD0")+M->NSD_SIGLA','S','!EMPTY(M->NSD_SIGLA)'} )
aAdd( aSX7, {'NSD_SIGLA','003','RD0->RD0_NOME','NSD_DPART','P','S','RD0',9,'xFilial("RD0")+M->NSD_SIGLA','S','!EMPTY(M->NSD_SIGLA)'} )
aAdd( aSX7, {'NSD_SIGLA','004','""','NSD_CCAT','P','N','',0,'','S','EMPTY(M->NSD_SIGLA)'} )
aAdd( aSX7, {'NSD_SIGLA','005','""','NSD_DCAT','P','N','',0,'','S','EMPTY(M->NSD_SIGLA)'} )
aAdd( aSX7, {'NSE_CESC','001','NS7->NS7_NOME','NSE_DESC','P','S','NS7',1,'xFilial("NS7")+M->NSE_CESC','S',''} )
aAdd( aSX7, {'NSH_CESCR','001','NS7->NS7_NOME','NSH_DESCR','P','S','NS7',1,'XFILIAL("NS7")+NSH_CESCR','S',''} )
aAdd( aSX7, {'NSI_FILIAL','001','RD0->RD0_NOME','NSI_DPART','P','S','RD0',1,'XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NSI_CPART' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NSK_CESCR','001','NS7->NS7_NOME','NSK_DESCR','P','S','NS7',1,'XFILIAL("NS7")+M->NSK_CESCR','S',''} )
aAdd( aSX7, {'NSL_CARM','001','NSK->NSK_DESC','NSL_DARM','P','S','NSK',1,'xFilial("NSK")+M->NSL_CARM','S',''} )
aAdd( aSX7, {'NSM_CESCR','001','NS7->NS7_NOME','NSM_DESCR','P','S','NS7',1,'XFILIAL("NS7")+M->NSM_CESCR','S',''} )
aAdd( aSX7, {'NSN_CARM','001','NSK->NSK_DESC','NSN_DARM','P','S','NSK',1,'xFilial("NSK")+M->NSN_CARM','S',''} )
aAdd( aSX7, {'NSN_CCEL','001','NSL->NSL_DESC','NSN_DCEL','P','S','NSL',1,'xFilial("NSL")+M->NSN_CCEL','S',''} )
aAdd( aSX7, {'NSN_CCEL','002','NSL->NSL_CARM','NSN_CARM','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSN_CCEL','003','NSK->NSK_DESC','NSN_DARM','P','S','NSK',1,"xfilial( 'NSK' ) + NSL->NSL_CARM",'S',''} )
aAdd( aSX7, {'NSQ_CMOEDA','001','CTO->CTO_SIMB','NSQ_DMOEDA','P','S','CTO',1,"xFilial('CTO') + M->NSQ_CMOEDA",'S',''} )
aAdd( aSX7, {'NSS_CC','001','CTT->CTT_DESC01','NSS_DCC','P','S','CTT',1,'xFilial("CTT")+M->NSS_CC','S',''} )
aAdd( aSX7, {'NSU_CMOEDA','001','CTO->CTO_SIMB','NSU_DMOEDA','P','S','CTO',1,"xFilial('CTO')+M->NSU_CMOEDA",'S',''} )
aAdd( aSX7, {'NSU_CTCONT','001','NSQ->NSQ_DESC','NSU_DTCONT','P','S','NSQ',1,"xFilial('NSQ')+M->NSU_CTCONT",'S',''} )
aAdd( aSX7, {'NSU_FIMVGN','001','Iif(M->NSU_NCAREN>0,JurprxData(M->NSU_FIMVGN,M->NSU_NCAREN,"D"),Ctod(""))','NSU_DCAREN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSU_FIMVGN','002','Iif(Empty(M->NSU_FIMVGN),0,M->NSU_NCAREN)','NSU_NCAREN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSU_FIMVGN','003','Iif(Empty(M->NSU_FIMVGN),Ctod(""),M->NSU_DCAREN)','NSU_DCAREN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSU_NCAREN','001','Iif(M->NSU_NCAREN>0,JurprxData(M->NSU_FIMVGN,M->NSU_NCAREN,"D"),Ctod(""))','NSU_DCAREN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','001','JURSOMA( ' + SIMPLES + 'NSY_PEVLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_PESOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_PEVLR)','NSY_SPE','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','002','JURSOMA( ' + SIMPLES + 'NSY_PEVLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_PESOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_PEVLR)','NSY_SAPE','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','003','JURSOMA( ' + SIMPLES + 'NSY_V1VLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_V1SOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_V1VLR)','NSY_SV1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','004','JURSOMA( ' + SIMPLES + 'NSY_V1VLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_V1SOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_V1VLR)','NSY_SAV1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','005','JURSOMA( ' + SIMPLES + 'NSY_V2VLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_V2SOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_V2VLR)','NSY_SV2','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','006','JURSOMA( ' + SIMPLES + 'NSY_V2VLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_V2SOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_V2VLR)','NSY_SAV2','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','007','JURSOMA( ' + SIMPLES + 'NSY_TRVLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_TRSOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_TRVLR)','NSY_STR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAJURI','008','JURSOMA( ' + SIMPLES + 'NSY_TRVLR' + SIMPLES + ', ' + SIMPLES + 'NSY' + SIMPLES + ', M->NSY_CAJURI,M->NSY_COD,' + DUPLAS  + 'AND NSY_TRSOMA = ' + SIMPLES + '1' + SIMPLES + ' ' + DUPLAS  + ',M->NSY_TRVLR)','NSY_SATR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_CAMULC','001','NW7->NW7_DESC','NSY_DFCMUC','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFMULC",'S',''} )
aAdd( aSX7, {'NSY_CCOMON','001','NW7->NW7_DESC','NSY_DCOMON','P','S','NW7',1,"xFilial('NW7')+M->NSY_CCOMON",'S',''} )
aAdd( aSX7, {'NSY_CCOMON','002',"''",'NSY_PERMUL','P','N','',0,'','S','!JA094VLMULT(M->NSY_CCOMON)'} )
aAdd( aSX7, {'NSY_CCOMON','003',"''",'NSY_MULATU','P','N','',0,'','S','!JA094VLMULT(M->NSY_CCOMON)'} )
aAdd( aSX7, {'NSY_CDECPE','001','NQQ->NQQ_DESC','NSY_DDECPE','P','S','NQQ',1,'XFILIAL("NQQ")+M->NSY_CDECPE','S',''} )
aAdd( aSX7, {'NSY_CENVOL','001','NT9->NT9_NOME','NSY_DENVOL','P','S','NT9',1,'xFilial("NT9")+M->NSY_CENVOL','S',''} )
aAdd( aSX7, {'NSY_CFCMUL','001','NW7->NW7_DESC','NSY_DFCMUL','X','S','NW7',1,"xFilial('NSY')+M->NSY_CFCMUL",'S',''} )
aAdd( aSX7, {'NSY_CFCOR1','001','NW7->NW7_DESC','NSY_DFCOR1','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFCOR1",'S',''} )
aAdd( aSX7, {'NSY_CFCOR2','001','NW7->NW7_DESC','NSY_DFCOR2','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFCOR2",'S',''} )
aAdd( aSX7, {'NSY_CFCORC','001','NW7->NW7_DESC','NSY_DFCORC','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFCORC",'S',''} )
aAdd( aSX7, {'NSY_CFCORT','001','NW7->NW7_DESC','NSY_DFCORT','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFCORT",'S',''} )
aAdd( aSX7, {'NSY_CFJUR1','001','NW7->NW7_DESC','NSY_CAMUL1','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFJUR1",'S',''} )
aAdd( aSX7, {'NSY_CFMUL2','001','NW7->NW7_DESC','NSY_DFCMU2','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFMUL2",'S',''} )
aAdd( aSX7, {'NSY_CFMULC','001','NW7->NW7_DESC','NSY_DFCMUC','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFMULC",'S',''} )
aAdd( aSX7, {'NSY_CFMULT','001','NW7->NW7_DESC','NSY_DFCMUT','P','S','NW7',1,"xFilial('NSY')+M->NSY_CFMULT",'S',''} )
aAdd( aSX7, {'NSY_CJUIZ','001','NQH->NQH_NOME','NSY_DJUIZ','P','S','NQH',1,"xFilial('NQH')+M->NSY_CJUIZ",'S',''} )
aAdd( aSX7, {'NSY_CMOCON','001','CTO->CTO_SIMB','NSY_DMOCON','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOCON",'S',''} )
aAdd( aSX7, {'NSY_CMOEJ1','001','CTO->CTO_SIMB','NSY_SIMBJ1','P','S','NTO',1,"xFilial('CTO')+M->NSY_CMOEJ1",'S',''} )
aAdd( aSX7, {'NSY_CMOEJ2','001','CTO->CTO_SIMB','NSY_SIMBJ2','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEJ2",'S',''} )
aAdd( aSX7, {'NSY_CMOEJC','001','CTO->CTO_SIMB','NSY_SIMBJC','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEJC",'S',''} )
aAdd( aSX7, {'NSY_CMOEJT','001','CTO->CTO_SIMB','NSY_SIMBJT','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEJT",'S',''} )
aAdd( aSX7, {'NSY_CMOEJU','001','CTO->CTO_SIMB','NSY_SIMBMJ','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEJU",'S',''} )
aAdd( aSX7, {'NSY_CMOEM1','001','CTO->CTO_SIMB','NSY_SIMBM1','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEM1",'S',''} )
aAdd( aSX7, {'NSY_CMOEM2','001','CTO->CTO_SIMB','NSY_SIMBM2','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEM2",'S',''} )
aAdd( aSX7, {'NSY_CMOEMC','001','CTO->CTO_SIMB','NSY_SIMBMC','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEMC",'S',''} )
aAdd( aSX7, {'NSY_CMOEMT','001','CTO->CTO_SIMB','NSY_SIMBMT','P','S','NW7',1,"xFilial('CTO')+M->NSY_CMOEMC",'S',''} )
aAdd( aSX7, {'NSY_CMOEMU','001','CTO->CTO_SIMB','NSY_SIMBMM','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOEMU",'S',''} )
aAdd( aSX7, {'NSY_CMOIN1','001','CTO->CTO_SIMB','NSY_DMOIN1','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOIN1",'S',''} )
aAdd( aSX7, {'NSY_CMOIN2','001','CTO->CTO_SIMB','NSY_DMOIN2','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOIN2",'S',''} )
aAdd( aSX7, {'NSY_CMOPED','001','CTO->CTO_SIMB','NSY_DMOPED','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOPED",'S',''} )
aAdd( aSX7, {'NSY_CMOTRI','001','CTO->CTO_SIMB','NSY_DMOTRI','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOTRI",'S',''} )
aAdd( aSX7, {'NSY_CPEVLR','001','NSP->NSP_DESC','NSY_DPEVLR','P','S','NSP',1,"xFilial('NSP')+FwFldGet('NSY_CPEVLR')",'S',''} )
aAdd( aSX7, {'NSY_CPROG','001','NQ7->NQ7_DESC','NSY_DPROG','P','S','NQ7',1,'XFILIAL("NQ7")+M->NSY_CPROG','S',''} )
aAdd( aSX7, {'NSY_DMOIN2','001','CTO->CTO_SIMB','NSY_DMOIN2','P','S','CTO',1,"xFilial('CTO')+M->NSY_CMOIN2",'S',''} )
aAdd( aSX7, {'NSY_FCJUR1','001','NW7->NW7_DESC','NSY_DFCJU1','P','S','NW7',1,"xFilial('NSY')+M->NSY_FCJUR1",'S',''} )
aAdd( aSX7, {'NSY_FCJUR2','001','NW7->NW7_DESC','NSY_DFCJU2','P','S','NW7',1,"xFilial('NSY')+M->NSY_FCJUR2",'S',''} )
aAdd( aSX7, {'NSY_FCJURC','001','NW7->NW7_DESC','NSY_DFCJUC','P','S','NW7',1,"xFilial('NSY')+M->NSY_FCJURC",'S',''} )
aAdd( aSX7, {'NSY_FCJURO','001','NW7->NW7_DESC','NSY_DFCJUR','P','S','NW7',1,"xFilial('NSY')+M->NSY_FCJURO",'S',''} )
aAdd( aSX7, {'NSY_FCJURT','001','NW7->NW7_DESC','NSY_DFCJUT','P','S','NW7',1,"xFilial('NSY')+M->NSY_FCJURT",'S',''} )
aAdd( aSX7, {'NSY_INECON','001','""','NSY_DTCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_INECON','002','""','NSY_CMOCON','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_INECON','003','0','NSY_VLCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_INECON','004','0','NSY_VLCONA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_PEINVL','001','0','NSY_PEVLR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_PEINVL','002','""','NSY_PEDATA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_PEINVL','003','""','NSY_CMOPED','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_PEINVL','004','0','NSY_PEVLRA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_PERMUL','001','0','NSY_MULATU','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_TRINVL','001','0','NSY_TRVLR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_TRINVL','002','""','NSY_CMOTRI','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_TRINVL','003','""','NSY_TRDATA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_TRINVL','004','0','NSY_TRVLRA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V1INVL','001','0','NSY_V1VLR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V1INVL','002','""','NSY_CMOIN1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V1INVL','003','""','NSY_V1DATA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V1INVL','004','0','NSY_V1VLRA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V2INVL','001','0','NSY_V2VLR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V2INVL','002','""','NSY_CMOIN2','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V2INVL','003','""','NSY_V2DATA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSY_V2INVL','004','0','NSY_V2VLRA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CAREAJ','001','NRB->NRB_DESC','NSZ_DAREAJ','P','S','NRB',1,"xFilial('NRB')+M->NSZ_CAREAJ",'S',''} )
aAdd( aSX7, {'NSZ_CAREAJ','002','""','NSZ_CSUBAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CAREAN','001','NY9->NY9_DESC','NSZ_DAREAN','P','S','NY9',1,"xFilial('NY9')+M->NSZ_CAREAN",'S',''} )
aAdd( aSX7, {'NSZ_CCLASS','001','NSV->NSV_DESC','NSZ_DCLASS','P','S','NSV',1,"xFilial('NSV')+M->NSZ_CCLASS",'S',''} )
aAdd( aSX7, {'NSZ_CCLASS','002','""','NSZ_CSUBCL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CCLIEN','001','SA1->A1_NOME','NSZ_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NSZ_CCLIEN+M->NSZ_LCLIEN",'S',''} )
aAdd( aSX7, {'NSZ_CCLIEN','002','""','NSZ_LCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CCORRE','001','SA2->A2_NOME','NSZ_DCORRE','P','S','SA2',1,"xFilial('SA2') + M->NSZ_CCORRE + M->NSZ_LCORRE",'S',''} )
aAdd( aSX7, {'NSZ_CCPCON','001','SE4->E4_DESCRI','NSZ_DCPCON','P','S','SE4',1,'xFilial("SE4")+M->NSZ_CCPCON','S',''} )
aAdd( aSX7, {'NSZ_CCPCON','002','""','NSZ_DCPCON','P','N','',0,'','S','Empty(AllTrim(M->NSZ_CCPCON))'} )
aAdd( aSX7, {'NSZ_CCRIJU','001','NY5->NY5_DESC','NSZ_DCRIJU','P','S','NY5',1,"xFilial('NY5')+M->NSZ_CCRIJU",'S',''} )
aAdd( aSX7, {'NSZ_CCUSTO','001','CTT->CTT_DESC01','NSZ_DCCUST','P','S','CTT',1,"xFilial('CTT')+M->NSZ_CCUSTO",'S',''} )
aAdd( aSX7, {'NSZ_CDPSOL','001',"Tabela('JZ', M->NSZ_CDPSOL)",'NSZ_DDPSOL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CESCRI','001','NS7->NS7_NOME','NSZ_DESCRI','P','S','NS7',1,"xFilial('NS7')+M->NSZ_CESCRI",'S',''} )
aAdd( aSX7, {'NSZ_CFCORR','001','NW7->NW7_DESC','NSZ_DFCORR','P','S','NW7',1,"xFilial('NW7')+M->NSZ_CFCORR",'S',''} )
aAdd( aSX7, {'NSZ_CGRCLI','001','ACY->ACY_DESCRI','NSZ_DGRCLI','X','S','ACY',1,"xFilial('ACY')+M->NSZ_CGRCLI",'S',''} )
aAdd( aSX7, {'NSZ_CMOCAP','001','CTO->CTO_SIMB','NSZ_DMOCAP','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOCAP",'S',''} )
aAdd( aSX7, {'NSZ_CMOCAU','001','CTO->CTO_SIMB','NSZ_DMOCAU','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOCAU",'S',''} )
aAdd( aSX7, {'NSZ_CMODLI','001','NY4->NY4_DESC','NSZ_CMODLI','P','S','NY4',1,"xFilial('NY4')+M->NSZ_CMODLI",'S',''} )
aAdd( aSX7, {'NSZ_CMOEDA','001','CTO->CTO_SIMB','NSZ_DMOEDA','P','S','CTO',1,"xFilial('CTO') + M->NSZ_CMOEDA",'S',''} )
aAdd( aSX7, {'NSZ_CMOENC','001','NQI->NQI_DESC','NSZ_DMOENC','P','S','NQI',1,"xFilial('NQI')+M->NSZ_CMOENC",'S',''} )
aAdd( aSX7, {'NSZ_CMOENC','002','NQI->NQI_SUGEST','NSZ_CANCEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CMOENV','001','CTO->CTO_SIMB','NSZ_DMOENV','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOENV",'S',''} )
aAdd( aSX7, {'NSZ_CMOFIN','001','CTO->CTO_SIMB','NSZ_DMOFIN','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOFIN",'S',''} )
aAdd( aSX7, {'NSZ_CMOHIS','001','CTO->CTO_SIMB','NSZ_DMOHIS','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOHIS",'S',''} )
aAdd( aSX7, {'NSZ_CMOLIC','001','CTO->CTO_SIMB','NSZ_DMOLIC','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOLIC",'S',''} )
aAdd( aSX7, {'NSZ_CMOPRO','001','CTO->CTO_SIMB','NSZ_DMOPRO','P','S','CTO',1,"xFilial('CTO')+M->NSZ_CMOPRO",'S',''} )
aAdd( aSX7, {'NSZ_CMUNIC','001','CC2->CC2_MUN','NSZ_DMUNIC','P','S','CC2',1,"xFilial('CC2')+M->NSZ_ESTADO+ALLTRIM(M->NSZ_CMUNIC)",'S',''} )
aAdd( aSX7, {'NSZ_CMUNIC','002',"''",'NSZ_DMUNIC','P','N','',0,'','S','EMPTY(M->NSZ_CMUNIC)'} )
aAdd( aSX7, {'NSZ_COBJET','001','NQ4->NQ4_DESC','NSZ_DOBJET','P','S','NQ4',1,"xFilial('NQ4')+M->NSZ_COBJET",'S',''} )
aAdd( aSX7, {'NSZ_COBJET','002','JURA95SPRO()','NSZ_CPROGN','P','N','',0,'','S',"SUPERGETMV('MV_JSUGPRO',, '2') == '1'"} )
aAdd( aSX7, {'NSZ_CODCON','001','NY0->NY0_DESC','NSZ_DESCON','P','S','NY0',1,"xFilial('NXZ')+M-> NSZ_CODCON",'S',''} )
aAdd( aSX7, {'NSZ_CPART1','001','RD0->RD0_NOME','NSZ_DPART1','P','S','RD0',1,"xFilial('RD0')+M->NSZ_CPART1",'S',''} )
aAdd( aSX7, {'NSZ_CPART2','001','RD0->RD0_NOME','NSZ_DPART2','P','S','RD0',1,"xFilial('RD0')+M->NSZ_CPART2",'S',''} )
aAdd( aSX7, {'NSZ_CPART3','001','RD0->RD0_NOME','NSZ_DPART3','P','S','RD0',1,"xFilial('RD0')+M->NSZ_CPART3",'S',''} )
aAdd( aSX7, {'NSZ_CPRHIS','001','NQ7->NQ7_DESC','NSZ_DPRHIS','P','S','NQ7',1,"xFilial('NQ7')+M->NSZ_CPRHIS",'S',''} )
aAdd( aSX7, {'NSZ_CPROGN','001','NQ7->NQ7_DESC','NSZ_DPROGN','P','S','NQ7',1,"xFilial('NQ7')+M->NSZ_CPROGN",'S',''} )
aAdd( aSX7, {'NSZ_CPRORI','001','NSZ->NSZ_NUMPRO','NSZ_NPRORI','P','S','NSZ',1,'xFilial("NSZ")+M->NSZ_CPRORI','S',''} )
aAdd( aSX7, {'NSZ_CREGIO','001',"Tabela( 'JY', M->NSZ_CREGIO)",'NSZ_DREGIO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CRITO','001','NQO->NQO_DESC','NSZ_DRITO','P','S','NQO',1,"xFilial('NQO')+M->NSZ_CRITO",'S',''} )
aAdd( aSX7, {'NSZ_CSBPRO','001',"Tabela('J5', M->NSZ_CSBPRO)",'NSZ_CSBPRO','P','','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CSITMA','001','NY7->NY7_DESC','NSZ_DSITMA','P','S','NY7',1,"xFilial('NY6')+M->NSZ_CSITMA",'S',''} )
aAdd( aSX7, {'NSZ_CSUBAR','001','NRL->NRL_DESC','NSZ_DSUBAR','P','S','NRL',1,"xFilial('NRL')+M->NSZ_CSUBAR",'S',''} )
aAdd( aSX7, {'NSZ_CSUBCL','001','NSW->NSW_DESC','NSZ_DSUBCL','P','S','NSW',1,"xFilial('NSW')+M->NSZ_CSUBCL",'S',''} )
aAdd( aSX7, {'NSZ_CTIPMA','001','NY6->NY6_DESC','NSZ_DTIPMA','P','S','NY6',1,"xFilial('NY6')+M->NSZ_CTIPMA",'S',''} )
aAdd( aSX7, {'NSZ_CTPSOC','001',"Tabela('J4', M->NSZ_CTPSOC)",'NSZ_DTPSOC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_CTPSOL','001','NYA->NYA_DESC','NSZ_DTPSOL','P','S','NYA',1,"xFilial('NYA') + M->NSZ_CTPSOL",'S',''} )
aAdd( aSX7, {'NSZ_LCLIEN','001','SA1->A1_NOME','NSZ_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NSZ_CCLIEN+M->NSZ_LCLIEN",'S',''} )
aAdd( aSX7, {'NSZ_LCLIEN','002','SA1->A1_GRPVEN','NSZ_CGRCLI','P','S','SA1',1,"xFilial('SA1')+M->NSZ_CCLIEN+M->NSZ_LCLIEN",'S',''} )
aAdd( aSX7, {'NSZ_LCORRE','001','SA2->A2_NOME','NSZ_DCORRE','P','S','SA2',1,"xFilial('SA2') + M->NSZ_CCORRE + M->NSZ_LCORRE",'S',''} )
aAdd( aSX7, {'NSZ_NUMCAS','001','NVE->NVE_TITULO','NSZ_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NSZ_CCLIEN')+FwFldGet('NSZ_LCLIEN')+FwFldGet('NSZ_NUMCAS')",'S',''} )
aAdd( aSX7, {'NSZ_NUMCAS','002','SA1->A1_NOME','NSZ_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NSZ_CCLIEN+M->NSZ_LCLIEN",'S','SUPERGETMV("MV_JCASO1",, "1") == "2"'} )
aAdd( aSX7, {'NSZ_SIGLA1','001','""','NSZ_DPART1','P','N','',0,'','S','EMPTY(M->NSZ_SIGLA1)'} )
aAdd( aSX7, {'NSZ_SIGLA1','002','RD0->RD0_CODIGO','NSZ_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA1','S','!EMPTY(M->NSZ_SIGLA1)'} )
aAdd( aSX7, {'NSZ_SIGLA1','003','RD0->RD0_NOME','NSZ_DPART1','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA1','S','!EMPTY(M->NSZ_SIGLA1)'} )
aAdd( aSX7, {'NSZ_SIGLA2','001','""','NSZ_DPART2','P','N','',0,'','S','EMPTY(M->NSZ_SIGLA2)'} )
aAdd( aSX7, {'NSZ_SIGLA2','002','RD0->RD0_CODIGO','NSZ_CPART2','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA2','S','!EMPTY(M->NSZ_SIGLA2)'} )
aAdd( aSX7, {'NSZ_SIGLA2','003','RD0->RD0_NOME','NSZ_DPART2','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA2','S','!EMPTY(M->NSZ_SIGLA2)'} )
aAdd( aSX7, {'NSZ_SIGLA3','001','""','NSZ_DPART3','P','N','',0,'','S','EMPTY(M->NSZ_SIGLA3)'} )
aAdd( aSX7, {'NSZ_SIGLA3','002','RD0->RD0_CODIGO','NSZ_CPART3','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA3','S','!EMPTY(M->NSZ_SIGLA3)'} )
aAdd( aSX7, {'NSZ_SIGLA3','003','RD0->RD0_NOME','NSZ_DPART3','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGLA3','S','!EMPTY(M->NSZ_SIGLA3)'} )
aAdd( aSX7, {'NSZ_SIGRES','001','""','NSZ_CODRES','P','N','',0,'','S','EMPTY(M->NSZ_SIGRES)'} )
aAdd( aSX7, {'NSZ_SIGRES','002','RD0->RD0_CODIGO','NSZ_CODRES','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGRES','S','!EMPTY(M->NSZ_SIGRES)'} )
aAdd( aSX7, {'NSZ_SIGRES','003','""','NSZ_NOMRES','P','N','',0,'','S','EMPTY(M->NSZ_SIGRES)'} )
aAdd( aSX7, {'NSZ_SIGRES','004','RD0->RD0_NOME','NSZ_NOMRES','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SIGRES','S','!EMPTY(M->NSZ_SIGRES)'} )
aAdd( aSX7, {'NSZ_SITUAC','001','DATE()','NSZ_DTENCE','P','N','',0,'','S',"M->NSZ_SITUAC == '2'"} )
aAdd( aSX7, {'NSZ_SITUAC','002','JurUsrName(__CUSERID)','NSZ_USUENC','P','N','',0,'','S',"M->NSZ_SITUAC == '2'"} )
aAdd( aSX7, {'NSZ_SITUAC','003','""','NSZ_CMOENC','P','N','',0,'','S',"M->NSZ_SITUAC == '1'"} )
aAdd( aSX7, {'NSZ_SITUAC','004','""','NSZ_USUENC','P','N','',0,'','S',"M->NSZ_SITUAC == '1'"} )
aAdd( aSX7, {'NSZ_SITUAC','005','""','NSZ_CMOFIN','P','N','',0,'','S',"M->NSZ_SITUAC == '1'"} )
aAdd( aSX7, {'NSZ_SITUAC','006','""','NSZ_VLFINA','P','N','',0,'','S',"M->NSZ_SITUAC == '1'"} )
aAdd( aSX7, {'NSZ_SITUAC','007','""','NSZ_DTENCE','P','N','',0,'','S',"M->NSZ_SITUAC == '1'"} )
aAdd( aSX7, {'NSZ_SRESCO','001','""','NSZ_CRESCO','P','N','',0,'','S','EMPTY(M-> NSZ_SRESCO)'} )
aAdd( aSX7, {'NSZ_SRESCO','002','RD0->RD0_CODIGO','NSZ_CRESCO','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SRESCO','S','!EMPTY(M-> NSZ_SRESCO)'} )
aAdd( aSX7, {'NSZ_SRESCO','003','""','NSZ_DRESCO','P','N','',0,'','S','EMPTY(M-> NSZ_SRESCO)'} )
aAdd( aSX7, {'NSZ_SRESCO','004','RD0->RD0_NOME','NSZ_DRESCO','P','S','RD0',9,'xFilial("RD0")+M->NSZ_SRESCO','S','!EMPTY(M-> NSZ_SRESCO)'} )
aAdd( aSX7, {'NSZ_TIPOAS','001','NYB->NYB_DESC','NSZ_DTIPAS','P','S','NYB',1,'XFILIAL("NYB") + M->NSZ_TIPOAS','S',''} )
aAdd( aSX7, {'NSZ_VLINES','001','""','NSZ_DTENVO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_VLINES','002','""','NSZ_CMOENV','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_VLINES','003','""','NSZ_DMOENV','P','N','',0,'','S',''} )
aAdd( aSX7, {'NSZ_VLINES','004','""','NSZ_VLENVO','P','N','',0,'','S',''} )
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
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local lAlterou  := .F.

AutoGrLog( "Ínicio da Atualização" + " SXA" + CRLF )

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" , "XA_AGRUP"  , "XA_TIPO"     }

aAdd( aSXA, {'NSY','1','Detalhe','Detalle','Detail','S','',''} )
aAdd( aSXA, {'NSY','2','Pedido','Pedido','Order','S','',''} )
aAdd( aSXA, {'NSY','3','1ª Instância','1ª Instancia','1st Inst.','S','',''} )
aAdd( aSXA, {'NSY','4','2ª Instância','2ª Instancia','2nd Inst.','S','',''} )
aAdd( aSXA, {'NSY','5','Tribunal Superior','Tribunal Superior','Superior Court','S','',''} )
aAdd( aSXA, {'NSY','6','Contingência','Contingencia','Cont.','S','',''} )
aAdd( aSXA, {'NSZ','1','Detalhe','Detalle','Detail','S','',''} )
aAdd( aSXA, {'NSZ','2','Valores','Valores','Values','S','',''} )
aAdd( aSXA, {'NSZ','3','Encerramento','Cierre','Closing','S','',''} )
aAdd( aSXA, {'NSZ','4','Liminar','Preliminar','Preliminary Order','S','',''} )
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

aAdd( aSXB, {'ACYNSZ','1','01','RE','Grupo de Clientes','Grupo de Clientes','Customer Group','ACY'} )
aAdd( aSXB, {'ACYNSZ','2','01','01','','','','JA095GRCLI()'} )
aAdd( aSXB, {'ACYNSZ','5','01','','','','','ACY->ACY_GRPVEN'} )
aAdd( aSXB, {'CC2NS7','1','01','DB','Municípios','Municipios','Cities','CC2'} )
aAdd( aSXB, {'CC2NS7','2','01','01','Estado + Codigo Ibge','Estado + Cod. IBGE','State + IBGE Code',''} )
aAdd( aSXB, {'CC2NS7','2','02','02','Município','MunicIpio','City',''} )
aAdd( aSXB, {'CC2NS7','4','01','01','Estado','Estado','State','CC2_EST'} )
aAdd( aSXB, {'CC2NS7','4','01','02','Codigo IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NS7','4','01','03','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NS7','4','02','04','Estado','Estado','State','CC2_EST'} )
aAdd( aSXB, {'CC2NS7','4','02','05','Codigo IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NS7','4','02','06','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NS7','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NS7','6','01','','','','','CC2->CC2_EST==M->NS7_ESTADO'} )
aAdd( aSXB, {'CC2NSZ','1','01','DB','Municipios Processos','Municipios procesos','Process Cities','CC2'} )
aAdd( aSXB, {'CC2NSZ','2','01','02','Municipio','Municipio','City',''} )
aAdd( aSXB, {'CC2NSZ','2','02','03','Cod IBGE','Cod.IBGE','IBGE Code',''} )
aAdd( aSXB, {'CC2NSZ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'CC2NSZ','4','01','01','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NSZ','4','01','02','Cod IBGE','Cod.IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NSZ','4','01','03','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NSZ','4','02','04','Cod IBGE','Cod.IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NSZ','4','02','05','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NSZ','4','02','06','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NSZ','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NSZ','6','01','','','','','CC2->CC2_EST==M->NSZ_ESTADO'} )
aAdd( aSXB, {'CC3','1','01','DB','CNAE','CNAE','CNAE','CC3'} )
aAdd( aSXB, {'CC3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'CC3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'CC3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'CC3','4','01','01','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','4','01','02','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','03','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','04','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','5','01','','','','','CC3_COD'} )
aAdd( aSXB, {'CTO','1','01','DB','Moedas','Monedas','Currencies','CTO'} )
aAdd( aSXB, {'CTO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTO','3','01','01','Cadastra Nova','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CTO','4','01','01','Moeda','Monedas','Currencies','CTO_MOEDA'} )
aAdd( aSXB, {'CTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'CTO','5','01','','','','','CTO->CTO_MOEDA'} )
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
aAdd( aSXB, {'CTTNSS','1','01','DB','Centro Cutos Ativos','Centro Costos Activ.','Amendment C. Centers','CTT'} )
aAdd( aSXB, {'CTTNSS','2','01','01','C Custo','C Costo','Cost Center',''} )
aAdd( aSXB, {'CTTNSS','2','02','04','Desc 1','Desc 1','Desc.1',''} )
aAdd( aSXB, {'CTTNSS','4','01','01','C Custo','C Costo','Cost Center','CTT_CUSTO'} )
aAdd( aSXB, {'CTTNSS','4','01','02','Desc Moeda 1','Desc Moneda 1','Currency 1 Desc.','CTT_DESC01'} )
aAdd( aSXB, {'CTTNSS','4','02','03','C Custo','C Costo','Cost Center','CTT_CUSTO'} )
aAdd( aSXB, {'CTTNSS','4','02','04','Desc Moeda 1','Desc Moneda 1','Currency 1 Desc.','CTT_DESC01'} )
aAdd( aSXB, {'CTTNSS','5','01','','','','','CTT->CTT_CUSTO'} )
aAdd( aSXB, {'CTTNSS','6','01','','','','',"CTT->CTT_BLOQ = '2'"} )
aAdd( aSXB, {'JURCTO','1','01','DB','Moedas do Jurídico','Monedas del Juridico','Currencies of Legal','CTO'} )
aAdd( aSXB, {'JURCTO','2','01','01','Moeda','Moneda','Currency',''} )
aAdd( aSXB, {'JURCTO','4','01','01','Moeda','Moneda','Currency','CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'JURCTO','4','01','03','Descricao','Descripcion','Description','CTO_DESC'} )
aAdd( aSXB, {'JURCTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','6','01','','','','',"CTO->CTO_BLOQ == '2'"} )
aAdd( aSXB, {'JUREMP','1','01','DB','Empresa/Filial','Empresa/Sucursal','Company/Branch','SM0'} )
aAdd( aSXB, {'JUREMP','2','01','01','Empresa/Filial','Empresa/Sucursal','Company/Branch',''} )
aAdd( aSXB, {'JUREMP','4','01','01','Empresa','Empresa','Company','M0_CODIGO'} )
aAdd( aSXB, {'JUREMP','4','01','02','Cod.Filial','Cod.Sucursal','Branch Code','M0_CODFIL'} )
aAdd( aSXB, {'JUREMP','4','01','03','Filial','Sucursal','Branch','M0_FILIAL'} )
aAdd( aSXB, {'JUREMP','4','01','04','Municipio','Ciudad','City','M0_CIDENT'} )
aAdd( aSXB, {'JUREMP','5','01','','','','','SM0->M0_CODIGO'} )
aAdd( aSXB, {'JUREMP','5','02','','','','','SM0->M0_CODFIL'} )
aAdd( aSXB, {'JURNSZ','1','01','DB','Assuntos Jurídicos','Asuntos juridicos','Legal Matters','NSZ'} )
aAdd( aSXB, {'JURNSZ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'JURNSZ','4','01','01','Codigo','Codigo','Code','NSZ_COD'} )
aAdd( aSXB, {'JURNSZ','4','01','02','Cod  cliente','Cod cliente','Customer Code','NSZ_CCLIEN'} )
aAdd( aSXB, {'JURNSZ','4','01','03','Loja cliente','Tienda cliente','Customer Unit','NSZ_LCLIEN'} )
aAdd( aSXB, {'JURNSZ','4','01','04','Razao Social','Razon social','Trade Name',"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')"} )
aAdd( aSXB, {'JURNSZ','4','01','05','Numero caso','Numero caso','Case Number','NSZ_NUMCAS'} )
aAdd( aSXB, {'JURNSZ','4','01','06','Titulo caso','Titulo caso','Case Titlte',"Posicione('NVE',1,xFilial('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO')"} )
aAdd( aSXB, {'JURNSZ','4','01','07','Numero Processo','Numero proceso','Process Number','Posicione(' + DUPLAS  + 'NUQ' + DUPLAS  + ',2,xFilial(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+NSZ->NSZ_COD+' + SIMPLES + '1' + SIMPLES + ',' + SIMPLES + 'NUQ_NUMPRO' + SIMPLES + ')'} )
aAdd( aSXB, {'JURNSZ','4','01','08','Polo Ativo Princ','Polo activo princ.','Main Activity',"Posicione('NT9',3,xFilial('NT9')+NSZ->NSZ_COD+'1'+'1','NT9_NOME')"} )
aAdd( aSXB, {'JURNSZ','5','01','','','','','NSZ->NSZ_COD'} )
aAdd( aSXB, {'JURNSZ','6','01','','','','','JA162F3NSZ()'} )
aAdd( aSXB, {'NQ4','1','01','DB','Objeto Juridico','Objeto Juridico','Legal Object','NQ4'} )
aAdd( aSXB, {'NQ4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ4','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ4','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ4','4','01','01','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','4','01','02','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','01','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','4','02','02','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','03','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','04','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','5','01','','','','','NQ4->NQ4_COD'} )
aAdd( aSXB, {'NQ7','1','01','DB','Prognostico','Prognostico','Prognosis','NQ7'} )
aAdd( aSXB, {'NQ7','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQ7','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQ7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ7','4','01','01','Codigo','Codigo','Code','NQ7_COD'} )
aAdd( aSXB, {'NQ7','4','01','02','Descricao','Descripcion','Description','NQ7_DESC'} )
aAdd( aSXB, {'NQ7','4','02','03','Codigo','Codigo','Code','NQ7_COD'} )
aAdd( aSXB, {'NQ7','4','02','04','Descricao','Descripcion','Description','NQ7_DESC'} )
aAdd( aSXB, {'NQ7','5','01','','','','','NQ7->NQ7_COD'} )
aAdd( aSXB, {'NQHNSY','1','01','RE','Juizes Andamento','Jueces Proceso','Judges Ongoing',''} )
aAdd( aSXB, {'NQHNSY','2','01','01','','','','JA094F3NSY()'} )
aAdd( aSXB, {'NQHNSY','5','01','','','','','NQH->NQH_COD'} )
aAdd( aSXB, {'NQI','1','01','DB','Motivo Encerramento','Motivo Finalizacion','Closing Reason','NQI'} )
aAdd( aSXB, {'NQI','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQI','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQI','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQI','4','01','01','Codigo','Codigo','Code','NQI_COD'} )
aAdd( aSXB, {'NQI','4','01','02','Descricao','Descripcion','Description','NQI_DESC'} )
aAdd( aSXB, {'NQI','4','02','03','Codigo','Codigo','Code','NQI_COD'} )
aAdd( aSXB, {'NQI','4','02','04','Descricao','Descripcion','Description','NQI_DESC'} )
aAdd( aSXB, {'NQI','5','01','','','','','NQI->NQI_COD'} )
aAdd( aSXB, {'NQO','1','01','DB','Rito','Secuencia','Sequence','NQO'} )
aAdd( aSXB, {'NQO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQO','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQO','4','01','01','Codigo','Codigo','Code','NQO_COD'} )
aAdd( aSXB, {'NQO','4','01','02','Descricao','Descripcion','Description','NQO_DESC'} )
aAdd( aSXB, {'NQO','4','02','01','Codigo','Codigo','Code','NQO_COD'} )
aAdd( aSXB, {'NQO','4','02','02','Descricao','Descripcion','Description','NQO_DESC'} )
aAdd( aSXB, {'NQO','5','01','','','','','NQO->NQO_COD'} )
aAdd( aSXB, {'NQQ','1','01','DB','Sentenca do Processo','Sentencia de Proceso','Process Sentence','NQQ'} )
aAdd( aSXB, {'NQQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQQ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQQ','4','01','01','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','01','02','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','4','02','03','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','02','04','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','5','01','','','','','NQQ->NQQ_COD'} )
aAdd( aSXB, {'NRBJUR','1','01','DB','Area juridica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRBJUR','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRBJUR','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRBJUR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRBJUR','4','01','01','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRBJUR','4','01','02','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRBJUR','4','02','03','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRBJUR','4','02','04','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRBJUR','5','01','','','','','NRB->NRB_COD'} )
aAdd( aSXB, {'NRBJUR','6','01','','','','','J162XBArea(NRB->NRB_COD, NRB->NRB_ATIVO=="1")'} )
aAdd( aSXB, {'NRC','1','01','DB','Tipo de Atividade TS','Tipo de Actividad TS','Type of Activity TS','NRC'} )
aAdd( aSXB, {'NRC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRC','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRC','4','01','01','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC','4','01','02','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC','4','02','03','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC','4','02','04','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRC','6','01','','','','','NRC->NRC_ATIVO == "1"'} )
aAdd( aSXB, {'NRC','9','01','AC','','','','JURA039'} )
aAdd( aSXB, {'NRD2','1','01','DB','Servicos Tabelados','Servicios controlado','Fixed Services','NRD'} )
aAdd( aSXB, {'NRD2','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRD2','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRD2','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRD2','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD2','4','01','02','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD2','4','02','03','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD2','4','02','04','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD2','5','01','','','','','NRD->NRD_COD'} )
aAdd( aSXB, {'NRD2','6','01','','','','','NRD->NRD_CTIPO==@#JURNRDFIXB()'} )
aAdd( aSXB, {'NRH3','1','01','DB','Tipo de Despesa','Tipo de Gasto','type of expense','NRH'} )
aAdd( aSXB, {'NRH3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRH3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRH3','4','01','01','Código','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH3','4','01','02','Descrição','Descripcion','description','NRH_DESC'} )
aAdd( aSXB, {'NRH3','4','01','03','Ativo','Activo','Asset','NRH_ATIVO'} )
aAdd( aSXB, {'NRH3','4','02','04','Código','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH3','4','02','05','Descrição','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH3','4','02','06','Ativo','Activo','Asset','NRH_ATIVO'} )
aAdd( aSXB, {'NRH3','5','01','','','','','NRH->NRH_COD'} )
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
aAdd( aSXB, {'NRN1','1','01','DB','Categ Participantes','Categ Participantes','Employee Category','NRN'} )
aAdd( aSXB, {'NRN1','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRN1','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRN1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRN1','4','01','01','Código','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN1','4','01','02','Descrição','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN1','4','01','03','Ativo','Activo','Active','NRN_ATIVO'} )
aAdd( aSXB, {'NRN1','4','02','04','Código','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN1','4','02','05','Descrição','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN1','4','02','06','Ativo','Activo','Active','NRN_ATIVO'} )
aAdd( aSXB, {'NRN1','5','01','','','','','NRN->NRN_COD'} )
aAdd( aSXB, {'NRV','1','01','DB','Categoria E-billing','Categoria E-billing','E-billing Category','NRV'} )
aAdd( aSXB, {'NRV','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRV','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRV','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NRV','4','01','01','Codigo','Codigo','Code','NRV_COD'} )
aAdd( aSXB, {'NRV','4','01','02','Descricao','Descripcion','Description','NRV_DESC'} )
aAdd( aSXB, {'NRV','4','02','01','Codigo','Codigo','Code','NRV_COD'} )
aAdd( aSXB, {'NRV','4','02','02','Descricao','Descripcion','Description','NRV_DESC'} )
aAdd( aSXB, {'NRV','5','01','','','','','NRV->NRV_COD'} )
aAdd( aSXB, {'NRW','1','01','DB','Codigos de Sistema E','Codigos de Sistema E','E-billing System Cod','NRW'} )
aAdd( aSXB, {'NRW','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRW','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRW','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NRW','4','01','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','01','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','4','02','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','02','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','5','01','','','','','NRW->NRW_COD'} )
aAdd( aSXB, {'NS0','1','01','DB','Tipo de Atv E-Billin','Tipo de Actv E-Billi','E-Billing Act Type','NS0'} )
aAdd( aSXB, {'NS0','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NS0','2','02','02','Cod Padra+Cod Ativi','Cod Estand+Cod Activ','Stand Cd + Activ Cd',''} )
aAdd( aSXB, {'NS0','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS0','4','01','01','Codigo','Codigo','Code','NS0_CATIV'} )
aAdd( aSXB, {'NS0','4','01','02','Descricao','Descripcion','Description','NS0_DESC'} )
aAdd( aSXB, {'NS0','4','02','03','Cod Atividad','Cod Actividad','Activity Code','NS0_CATIV'} )
aAdd( aSXB, {'NS0','4','02','04','Desc Atividad','Desc Actividad','Activity Description','NS0_DESC'} )
aAdd( aSXB, {'NS0','5','01','','','','','NS0->NS0_CATIV'} )
aAdd( aSXB, {'NS0','6','01','','','','','@#JA144LDS("3")'} )
aAdd( aSXB, {'NS0NUE','1','01','DB','Atividade E-Billing','Actividad E-Billing','E-Billing Activity','NS0'} )
aAdd( aSXB, {'NS0NUE','2','01','02','Cod Padrao+cod Ativi','Cod Estand+cod Activ','Default Cd+Activ. Cd',''} )
aAdd( aSXB, {'NS0NUE','4','01','01','Desc Ativ','Desc Activ','Activ. Desc.','NS0_DESC'} )
aAdd( aSXB, {'NS0NUE','4','01','02','Cód Atividad','Cod Actividad','Activity Code','NS0_CATIV'} )
aAdd( aSXB, {'NS0NUE','5','01','','','','','NS0->NS0_CATIV'} )
aAdd( aSXB, {'NS0NUE','6','01','','','','',"NS0->NS0_CDOC==JAEMPEBILL(FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'))"} )
aAdd( aSXB, {'NS0NUH','1','01','DB','Tipo Ativ E-Billing','Tipo Activ E-Billing','E-Billing Act Type','NS0'} )
aAdd( aSXB, {'NS0NUH','2','01','02','Cod Padrao+Cod Ativi','Cod Estand+Cod Activ','Stand Cd + Activ Cd',''} )
aAdd( aSXB, {'NS0NUH','4','01','01','Cod padrao','Cod estandar','Standard Code','NS0_CDOC'} )
aAdd( aSXB, {'NS0NUH','4','01','02','Cod Atividad','Cod Actividad','Activity Code','NS0_CATIV'} )
aAdd( aSXB, {'NS0NUH','4','01','03','Desc Ativ','Desc Activ','Activity Description','NS0_DESC'} )
aAdd( aSXB, {'NS0NUH','5','01','','','','','NS0->NS0_CATIV'} )
aAdd( aSXB, {'NS0NUH','6','01','','','','','NS0->NS0_CDOC==JAEMPEBILL(SA1->A1_COD,SA1->A1_LOJA)'} )
aAdd( aSXB, {'NS1JUR','1','01','DB','Tipo Ativ E-billing','Tipo Activ E-billing','E-billing Activ.Type','NS1'} )
aAdd( aSXB, {'NS1JUR','2','01','01','Cod padrao','Cod estandar','Default code',''} )
aAdd( aSXB, {'NS1JUR','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NS1JUR','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NS1JUR','4','01','01','Cod padrao','Cod estandar','Default code','NS1_CDOC'} )
aAdd( aSXB, {'NS1JUR','4','01','02','Desc padrao','Desc estandar','Default description','NS1_DDOC'} )
aAdd( aSXB, {'NS1JUR','4','02','01','Cod padrao','Cod estandar','Default code','NS1_CDOC'} )
aAdd( aSXB, {'NS1JUR','4','02','02','Desc padrao','Desc estandar','Default description','NS1_DDOC'} )
aAdd( aSXB, {'NS1JUR','5','01','','','','','NS1->NS1_CDOC'} )
aAdd( aSXB, {'NS1JUR','5','02','','','','','NS1->NS1_CATIV'} )
aAdd( aSXB, {'NS2JUR','1','01','DB','Tipo Categ E-billing','Tipo Categ E-billing','E-billing Categ.Type','NS2'} )
aAdd( aSXB, {'NS2JUR','2','01','01','Cod padrao','Cod estandar','Default code',''} )
aAdd( aSXB, {'NS2JUR','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NS2JUR','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NS2JUR','4','01','01','Cod padrao','Cod estandar','Default code','NS2_CDOC'} )
aAdd( aSXB, {'NS2JUR','4','01','02','Desc padrao','Desc estandar','Default description','NS2_DDOC'} )
aAdd( aSXB, {'NS2JUR','4','02','01','Cod padrao','Cod estandar','Default code','NS2_CDOC'} )
aAdd( aSXB, {'NS2JUR','4','02','02','Desc padrao','Desc estandar','Default description','NS2_DDOC'} )
aAdd( aSXB, {'NS2JUR','5','01','','','','','NS2->NS2_CDOC'} )
aAdd( aSXB, {'NS2JUR','5','02','','','','','NS2->NS2_CCATE'} )
aAdd( aSXB, {'NS3JUR','1','01','DB','Tipo de despesa de E','Tipo de gasto de E','E-bil.exp.type','NS3'} )
aAdd( aSXB, {'NS3JUR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NS3JUR','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NS3JUR','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NS3JUR','4','01','01','Codigo','Codigo','Code','NS3_CODIGO'} )
aAdd( aSXB, {'NS3JUR','4','01','02','Descricao','Descripcion','Description','NS3_DESC'} )
aAdd( aSXB, {'NS3JUR','4','02','01','Codigo','Codigo','Code','NS3_CODIGO'} )
aAdd( aSXB, {'NS3JUR','4','02','02','Descricao','Descripcion','Description','NS3_DESC'} )
aAdd( aSXB, {'NS3JUR','5','01','','','','','NS3->NS3_CODIGO'} )
aAdd( aSXB, {'NS4JUR','1','01','DB','Tipo desp E-billing','Tipo gasto E-billing','E-billing exp.type','NS4'} )
aAdd( aSXB, {'NS4JUR','2','01','01','Cod padrao','Cod estandar','Default code',''} )
aAdd( aSXB, {'NS4JUR','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NS4JUR','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NS4JUR','4','01','01','Cod padrao','Cod estandar','Default code','NS4_CDOC'} )
aAdd( aSXB, {'NS4JUR','4','01','02','Desc padrao','Desc estandar','Default description','NS4_DDOC'} )
aAdd( aSXB, {'NS4JUR','4','02','01','Cod padrao','Cod estandar','Default code','NS4_CDOC'} )
aAdd( aSXB, {'NS4JUR','4','02','02','Desc padrao','Desc estandar','Default description','NS4_DDOC'} )
aAdd( aSXB, {'NS4JUR','5','01','','','','','NS4->NS4_CDOC'} )
aAdd( aSXB, {'NS4JUR','5','02','','','','','NS4->NS4_CDESP'} )
aAdd( aSXB, {'NS6','1','01','DB','Cad Funcao P/ Uso Cl','Reg Funcion P/ UsoCl','Funct.Reg. f/ Cust.U','NS6'} )
aAdd( aSXB, {'NS6','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NS6','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NS6','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NS6','4','01','01','Codigo','Codigo','Code','NS6_COD'} )
aAdd( aSXB, {'NS6','4','01','02','Descricao','Descripcion','Description','NS6_DESC'} )
aAdd( aSXB, {'NS6','4','02','01','Codigo','Codigo','Code','NS6_COD'} )
aAdd( aSXB, {'NS6','4','02','02','Descricao','Descripcion','Description','NS6_DESC'} )
aAdd( aSXB, {'NS6','5','01','','','','','NS6->NS6_COD'} )
aAdd( aSXB, {'NS61','1','01','RE','Funções','Funciones','Functions','NS6'} )
aAdd( aSXB, {'NS61','2','01','01','','','','JA105F3NS6()'} )
aAdd( aSXB, {'NS61','5','01','','','','','NS6->NS6_COD'} )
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
aAdd( aSXB, {'NS7JUR','1','01','DB','Escritorio','Oficina','Office','NS7'} )
aAdd( aSXB, {'NS7JUR','2','01','01','Cod Escrit.','Cod. Oficina','Office Code',''} )
aAdd( aSXB, {'NS7JUR','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NS7JUR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS7JUR','4','01','01','Cod Escrit.','Cod. Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7JUR','4','01','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7JUR','4','02','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7JUR','4','02','03','Cod Escrit.','Cod. Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7JUR','4','02','04','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7JUR','5','01','','','','','NS7->NS7_COD'} )
aAdd( aSXB, {'NS7JUR','6','01','','','','','J162XBEscri(NS7->NS7_COD)'} )
aAdd( aSXB, {'NS7NUH','1','01','DB','Escritório (Todos)','Oficina (Todos)','Office (All)','NS7'} )
aAdd( aSXB, {'NS7NUH','2','01','01','Cód Escrit.','Cod Oficina','Office Code',''} )
aAdd( aSXB, {'NS7NUH','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NS7NUH','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS7NUH','4','01','01','Cód Escrit.','Cod Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7NUH','4','01','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7NUH','4','02','03','Cód Escrit.','Cod Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7NUH','4','02','04','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7NUH','5','01','','','','','NS7->NS7_COD'} )
aAdd( aSXB, {'NS8','1','01','DB','Palavra Chave','Palabra clave','Key Word','NS8'} )
aAdd( aSXB, {'NS8','2','01','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NS8','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS8','4','01','01','Palavra Chav','Palabra clave','Key Word','NS8_DESCHV'} )
aAdd( aSXB, {'NS8','5','01','','','','','NS8->NS8_DESCHV'} )
aAdd( aSXB, {'NSA','1','01','DB','Motivo canc fatura','Motivo anul factura','Reason of inv cancel','NSA'} )
aAdd( aSXB, {'NSA','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSA','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSA','3','01','01','Cadastra Novo','Registra Nuevo','Register New','01'} )
aAdd( aSXB, {'NSA','4','01','01','Codigo','Codigo','Code','NSA_COD'} )
aAdd( aSXB, {'NSA','4','01','02','Descricao','Descripcion','Description','NSA_DESC'} )
aAdd( aSXB, {'NSA','4','02','01','Codigo','Codigo','Code','NSA_COD'} )
aAdd( aSXB, {'NSA','4','02','02','Descricao','Descripcion','Description','NSA_DESC'} )
aAdd( aSXB, {'NSA','5','01','','','','','NSA->NSA_COD'} )
aAdd( aSXB, {'NSB','1','01','DB','Retificacao de Time','Rectificacion Time','Team Adjustment','NSB'} )
aAdd( aSXB, {'NSB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSB','4','01','01','Codigo','Codigo','Code','NSB_COD'} )
aAdd( aSXB, {'NSB','4','01','02','Descricao','Descripcion','Description','NSB_DESC'} )
aAdd( aSXB, {'NSB','4','02','03','Descricao','Descripcion','Description','NSB_DESC'} )
aAdd( aSXB, {'NSB','4','02','04','Codigo','Codigo','Code','NSB_COD'} )
aAdd( aSXB, {'NSB','5','01','','','','','NSB->NSB_COD'} )
aAdd( aSXB, {'NSB','6','01','','','','','NSB->NSB_ATIVO =="1"'} )
aAdd( aSXB, {'NSC','1','01','DB','Situacao de Cobranca','Situacion de cobro','Collection Status','NSC'} )
aAdd( aSXB, {'NSC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSC','2','02','01','Descricao','Descrip.','Description',''} )
aAdd( aSXB, {'NSC','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSC','4','01','01','Codigo','Codigo','Code','NSC_COD'} )
aAdd( aSXB, {'NSC','4','01','02','Descricao','Descripcion','Description','NSC_DESC'} )
aAdd( aSXB, {'NSC','4','02','03','Codigo','Codigo','Code','NSC_COD'} )
aAdd( aSXB, {'NSC','4','02','04','Descricao','Descripcion','Description','NSC_DESC'} )
aAdd( aSXB, {'NSC','5','01','','','','','NSC->NSC_COD'} )
aAdd( aSXB, {'NSG','1','01','DB','Temporalidade Para A','Temporalidad Para A','Temporality for A','NSG'} )
aAdd( aSXB, {'NSG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSG','2','02','01','Descricao','Descrip.','Description',''} )
aAdd( aSXB, {'NSG','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NSG','4','01','01','Codigo','Codigo','Code','NSG_COD'} )
aAdd( aSXB, {'NSG','4','01','02','Anos','Anos','Years','NSG_ANOS'} )
aAdd( aSXB, {'NSG','4','02','01','Codigo','Codigo','Code','NSG_COD'} )
aAdd( aSXB, {'NSG','4','02','02','Anos','Anos','Years','NSG_ANOS'} )
aAdd( aSXB, {'NSG','5','01','','','','','NSG->NSG_COD'} )
aAdd( aSXB, {'NSK','1','01','DB','Armarios do Arquivo','Armarios del Archivo','Files Cabinet','NSK'} )
aAdd( aSXB, {'NSK','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSK','2','02','01','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NSK','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSK','4','01','01','Codigo','Codigo','Code','NSK_COD'} )
aAdd( aSXB, {'NSK','4','01','02','Descrição','Descripcion','Description','NSK_DESC'} )
aAdd( aSXB, {'NSK','4','02','03','Codigo','Codigo','Code','NSK_COD'} )
aAdd( aSXB, {'NSK','4','02','04','Descrição','Descripcion','Description','NSK_DESC'} )
aAdd( aSXB, {'NSK','5','01','','','','','NSK->NSK_COD'} )
aAdd( aSXB, {'NSL','1','01','DB','Celulas do Armario d','Celulas del Armario','Cabinet Cells','NSL'} )
aAdd( aSXB, {'NSL','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSL','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NSL','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSL','4','01','01','Codigo','Codigo','Code','NSL_COD'} )
aAdd( aSXB, {'NSL','4','01','02','Descrição','Descripcion','Description','NSL_DESC'} )
aAdd( aSXB, {'NSL','4','02','03','Codigo','Codigo','Code','NSL_COD'} )
aAdd( aSXB, {'NSL','4','02','04','Descrição','Descripcion','Description','NSL_DESC'} )
aAdd( aSXB, {'NSL','5','01','','','','','NSL->NSL_COD'} )
aAdd( aSXB, {'NSO','1','01','DB','Tp Protocolo Fatura','Tp.Protocolo Factura','Invoice Protocol Tp.','NSO'} )
aAdd( aSXB, {'NSO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSO','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSO','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSO','4','01','01','Codigo','Codigo','Code','NSO_COD'} )
aAdd( aSXB, {'NSO','4','01','02','Descricao','Descripcion','Description','NSO_DESC'} )
aAdd( aSXB, {'NSO','4','02','03','Codigo','Codigo','Code','NSO_COD'} )
aAdd( aSXB, {'NSO','4','02','04','Descricao','Descripcion','Description','NSO_DESC'} )
aAdd( aSXB, {'NSO','5','01','','','','','NSO->NSO_COD'} )
aAdd( aSXB, {'NSPNSY','1','01','RE','Pedido Verba','Pedido Concepto','Funding Request','NSP'} )
aAdd( aSXB, {'NSPNSY','2','01','01','','','',"JUR94F3NSP('NSYMASTER', 'NSY_CAJURI')"} )
aAdd( aSXB, {'NSPNSY','5','01','','','','','NSP->NSP_COD'} )
aAdd( aSXB, {'NSQ','1','01','DB','Tipo de Contrato','Tipo de Contrato','Contract Type','NSQ'} )
aAdd( aSXB, {'NSQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSQ','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NSQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSQ','4','01','01','Codigo','Codigo','Code','NSQ_COD'} )
aAdd( aSXB, {'NSQ','4','01','02','Descrição','Descripcion','Description','NSQ_DESC'} )
aAdd( aSXB, {'NSQ','4','02','03','Codigo','Codigo','Code','NSQ_COD'} )
aAdd( aSXB, {'NSQ','4','02','04','Descrição','Descripcion','Description','NSQ_DESC'} )
aAdd( aSXB, {'NSQ','5','01','','','','','NSQ->NSQ_COD'} )
aAdd( aSXB, {'NSR','1','01','DB','Despesa Juridica','Gasto juridico','Legal Expenses','NSR'} )
aAdd( aSXB, {'NSR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSR','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSR','4','01','01','Codigo','Codigo','Code','NSR_COD'} )
aAdd( aSXB, {'NSR','4','01','02','Descricao','Descripcion','Description','NSR_DESC'} )
aAdd( aSXB, {'NSR','4','02','03','Codigo','Codigo','Code','NSR_COD'} )
aAdd( aSXB, {'NSR','4','02','04','Descricao','Descripcion','Description','NSR_DESC'} )
aAdd( aSXB, {'NSR','5','01','','','','','NSR->NSR_COD'} )
aAdd( aSXB, {'NST','1','01','DB','Grupo de Empresa','Grupo de Empresa','Company Group','NST'} )
aAdd( aSXB, {'NST','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NST','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NST','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NST','4','01','01','Código','Codigo','Code','NST_COD'} )
aAdd( aSXB, {'NST','4','01','02','Descrição','Descripcion','Description','NST_DESC'} )
aAdd( aSXB, {'NST','4','01','03','Cód Emp Mãe','Cod Emp Principal','Parent Comp Cd','NST_CEMPM'} )
aAdd( aSXB, {'NST','4','02','04','Código','Codigo','Code','NST_COD'} )
aAdd( aSXB, {'NST','4','02','05','Descrição','Descripcion','Description','NST_DESC'} )
aAdd( aSXB, {'NST','4','02','06','Cód Emp Mãe','Cod Emp Principal','Parent Comp Cd','NST_CEMPM'} )
aAdd( aSXB, {'NST','5','01','','','','','NST->NST_COD'} )
aAdd( aSXB, {'NSTNST','1','01','RE','Grupo de Empresa','Grupo de Empresa','Company Group',''} )
aAdd( aSXB, {'NSTNST','2','01','01','','','','JA086F3NST()'} )
aAdd( aSXB, {'NSTNST','5','01','','','','','NST_SXB->NST_COD'} )
aAdd( aSXB, {'NSV','1','01','DB','Classe','Clase','Class','NSV'} )
aAdd( aSXB, {'NSV','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NSV','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NSV','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSV','4','01','01','Código','Codigo','Code','NSV_COD'} )
aAdd( aSXB, {'NSV','4','01','02','Descrição','Descripcion','Description','NSV_DESC'} )
aAdd( aSXB, {'NSV','4','02','03','Código','Codigo','Code','NSV_COD'} )
aAdd( aSXB, {'NSV','4','02','04','Descrição','Descripcion','Description','NSV_DESC'} )
aAdd( aSXB, {'NSV','5','01','','','','','NSV->NSV_COD'} )
aAdd( aSXB, {'NSWNSZ','1','01','DB','Subclasse','Subclase','Subclass','NSW'} )
aAdd( aSXB, {'NSWNSZ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSWNSZ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSWNSZ','4','01','01','Código','Codigo','Code','NSW_COD'} )
aAdd( aSXB, {'NSWNSZ','4','01','02','Descrição','Descripcion','Description','NSW_DESC'} )
aAdd( aSXB, {'NSWNSZ','4','02','03','Código','Codigo','Code','NSW_COD'} )
aAdd( aSXB, {'NSWNSZ','4','02','04','Descrição','Descripcion','Description','NSW_DESC'} )
aAdd( aSXB, {'NSWNSZ','5','01','','','','','NSW->NSW_COD'} )
aAdd( aSXB, {'NSWNSZ','6','01','','','','','JA055NSW()'} )
aAdd( aSXB, {'NT9NSY','1','01','DB','Envolv Ped Valor','Comp Ped Valor','Involv Value Req','NT9'} )
aAdd( aSXB, {'NT9NSY','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NT9NSY','2','02','04','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NT9NSY','4','01','01','Codigo','Codigo','Code','NT9_COD'} )
aAdd( aSXB, {'NT9NSY','4','01','02','Nome','Nombre','Name','NT9_NOME'} )
aAdd( aSXB, {'NT9NSY','4','01','03','Desc','Desc','Desc',"Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC')"} )
aAdd( aSXB, {'NT9NSY','4','02','04','Codigo','Codigo','Code','NT9_COD'} )
aAdd( aSXB, {'NT9NSY','4','02','05','Nome','Nombre','Name','NT9_NOME'} )
aAdd( aSXB, {'NT9NSY','4','02','06','Desc','Desc','Desc',"Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC')"} )
aAdd( aSXB, {'NT9NSY','5','01','','','','','NT9->NT9_COD'} )
aAdd( aSXB, {'NT9NSY','6','01','','','','','NT9->NT9_CAJURI==M->NSY_CAJURI'} )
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
aAdd( aSXB, {'NW7','1','01','DB','FORMAS DE CORREÇÃO','FORMAS DE CORRECCION','CORRECTION RULES','NW7'} )
aAdd( aSXB, {'NW7','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NW7','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NW7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NW7','4','01','01','Código','Codigo','Code','NW7_COD'} )
aAdd( aSXB, {'NW7','4','01','02','Descrição','Descripcion','Description','NW7_DESC'} )
aAdd( aSXB, {'NW7','4','02','03','Código','Codigo','Code','NW7_COD'} )
aAdd( aSXB, {'NW7','4','02','04','Descrição','Descripcion','Description','NW7_DESC'} )
aAdd( aSXB, {'NW7','5','01','','','','','NW7->NW7_COD'} )
aAdd( aSXB, {'NW7','6','01','','','','','NW7->NW7_VISIV=="1"'} )
aAdd( aSXB, {'NY0','1','01','DB','Tipo de Contrato','Tipo de Contrato','Contract Type','NY0'} )
aAdd( aSXB, {'NY0','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NY0','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NY0','4','01','01','Codigo','Codigo','Code','NY0_COD'} )
aAdd( aSXB, {'NY0','4','01','02','Descricao','Descripcion','Description','NY0_DESC'} )
aAdd( aSXB, {'NY0','4','02','03','Codigo','Codigo','Code','NY0_COD'} )
aAdd( aSXB, {'NY0','4','02','04','Descricao','Descripcion','Description','NY0_DESC'} )
aAdd( aSXB, {'NY0','5','01','','','','','NY0->NY0_COD'} )
aAdd( aSXB, {'NY4','1','01','DB','Modalidade de Licita','Modalidad de licit.','Bidding Modality','NY4'} )
aAdd( aSXB, {'NY4','2','01','01','NY4_COD','NY4_COD','NY4_COD',''} )
aAdd( aSXB, {'NY4','2','02','02','NY4_DESC','NY4_DESC','NY4_DESC',''} )
aAdd( aSXB, {'NY4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY4','4','01','01','Código','Codigo','Code','NY4_COD'} )
aAdd( aSXB, {'NY4','4','01','02','Descrição','Descripcion','Description','NY4_DESC'} )
aAdd( aSXB, {'NY4','4','02','03','NY4_COD','NY4_COD','NY4_COD','Código'} )
aAdd( aSXB, {'NY4','4','02','04','NY4_DESC','NY4_DESC','NY4_DESC','Descrição'} )
aAdd( aSXB, {'NY4','5','01','','','','','NY4->NY4_COD'} )
aAdd( aSXB, {'NY5','1','01','DB','Critério Julgamento','Criterio sentencia','Judgement Criteria','NY5'} )
aAdd( aSXB, {'NY5','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY5','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY5','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY5','4','01','01','Código','Codigo','Code','NY5_COD'} )
aAdd( aSXB, {'NY5','4','01','02','Descrição','Descripcion','Description','NY5_DESC'} )
aAdd( aSXB, {'NY5','4','02','03','Código','Codigo','Code','NY5_COD'} )
aAdd( aSXB, {'NY5','4','02','04','Descrição','Descripcion','Description','NY5_DESC'} )
aAdd( aSXB, {'NY5','5','01','','','','','NY5->NY5_COD'} )
aAdd( aSXB, {'NY6','1','01','DB','Tipo de Marca','Tipo de Marca','Brand Type','NY6'} )
aAdd( aSXB, {'NY6','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY6','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY6','4','01','01','Código','Codigo','Code','NY6_COD'} )
aAdd( aSXB, {'NY6','4','01','02','Descrição','Descripcion','Description','NY6_DESC'} )
aAdd( aSXB, {'NY6','4','02','03','Código','Codigo','Code','NY6_COD'} )
aAdd( aSXB, {'NY6','4','02','04','Descrição','Descripcion','Description','NY6_DESC'} )
aAdd( aSXB, {'NY6','5','01','','','','','NY6->NY6_COD'} )
aAdd( aSXB, {'NY7','1','01','DB','Situação de Marca','Situacion de marca','Brand Status','NY7'} )
aAdd( aSXB, {'NY7','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY7','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY7','4','01','01','Código','Codigo','Code','NY7_COD'} )
aAdd( aSXB, {'NY7','4','01','02','Descrição','Descripcion','Description','NY7_DESC'} )
aAdd( aSXB, {'NY7','4','02','03','Código','Codigo','Code','NY7_COD'} )
aAdd( aSXB, {'NY7','4','02','04','Descrição','Descripcion','Description','NY7_DESC'} )
aAdd( aSXB, {'NY7','5','01','','','','','NY7_COD'} )
aAdd( aSXB, {'NY8','1','01','DB','Natureza de Marca','Modalidad de marca','Brand Class','NY8'} )
aAdd( aSXB, {'NY8','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY8','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY8','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY8','4','01','01','Código','Codigo','Code','NY8_COD'} )
aAdd( aSXB, {'NY8','4','01','02','Descrição','Descripcion','Description','NY8_DESC'} )
aAdd( aSXB, {'NY8','4','02','03','Código','Codigo','Code','NY8_COD'} )
aAdd( aSXB, {'NY8','4','02','04','Descrição','Descripcion','Description','NY8_DESC'} )
aAdd( aSXB, {'NY8','5','01','','','','','NY8_COD'} )
aAdd( aSXB, {'NY9','1','01','DB','Área de Negócio','Area de Negocio','Business Area','NY9'} )
aAdd( aSXB, {'NY9','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY9','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY9','4','01','01','Código','Codigo','Code','NY9_COD'} )
aAdd( aSXB, {'NY9','4','01','02','Descrição','Descripcion','Description','NY9_DESC'} )
aAdd( aSXB, {'NY9','4','02','03','Código','Codigo','Code','NY9_COD'} )
aAdd( aSXB, {'NY9','4','02','04','Descrição','Descripcion','Description','NY9_DESC'} )
aAdd( aSXB, {'NY9','5','01','','','','','NY9_COD'} )
aAdd( aSXB, {'NY9','9','01','AC','','','','JURA155'} )
aAdd( aSXB, {'NYA','1','01','DB','Tipo de Solicitação','Tipo de Solicitud','Request Type','NYA'} )
aAdd( aSXB, {'NYA','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NYA','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NYA','4','01','01','Código','Codigo','Code','NYA_COD'} )
aAdd( aSXB, {'NYA','4','01','02','Descrição','Descripcion','Description','NYA_DESC'} )
aAdd( aSXB, {'NYA','4','02','03','Código','Codigo','Code','NYA_COD'} )
aAdd( aSXB, {'NYA','4','02','04','Descrição','Descripcion','Description','NYA_DESC'} )
aAdd( aSXB, {'NYA','5','01','','','','','NYA_COD'} )
aAdd( aSXB, {'NYA','9','01','AC','','','','JURA156'} )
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
aAdd( aSXB, {'SA1NSZ','1','01','RE','Clientes do Processo','Clientes del proceso','Process Customer','SA1'} )
aAdd( aSXB, {'SA1NSZ','2','01','01','','','','JA095CLI()'} )
aAdd( aSXB, {'SA1NSZ','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NSZ','5','02','','','','','SA1->A1_LOJA'} )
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
aAdd( aSXB, {'SE4','1','01','DB','Cond. de Pagamento','Cond.de Pago','Payment Term','SE4'} )
aAdd( aSXB, {'SE4','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SE4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#A360MAN("SE4",,3)#A360MAN("SE4",SE4->(RECNO()),2)'} )
aAdd( aSXB, {'SE4','4','01','01','Código','Codigo','Code','E4_CODIGO'} )
aAdd( aSXB, {'SE4','4','01','02','Condição','Condicion','Status','E4_DESCRI'} )
aAdd( aSXB, {'SE4','4','01','03','Tipo','Tipo','Type','E4_TIPO'} )
aAdd( aSXB, {'SE4','5','01','','','','','SE4->E4_CODIGO'} )
aAdd( aSXB, {'SYA','1','01','DB','Paises','Paises','Countries','SYA'} )
aAdd( aSXB, {'SYA','2','01','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'SYA','2','02','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SYA','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'SYA','4','01','01','Descricao','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYA','4','01','02','Codigo','Codigo','Code','YA_CODGI'} )
aAdd( aSXB, {'SYA','4','02','01','Codigo','Codigo','Code','YA_CODGI'} )
aAdd( aSXB, {'SYA','4','02','02','Descricao','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYA','5','01','','','','','SYA->YA_CODGI'} )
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

aAdd( aSX9, {'NS0','001','NUE','NS0_CATIV','NUE_CTAREB','S','1','N','','S','S'} )
aAdd( aSX9, {'NS0','002','NS1','NS0_CDOC+NS0_COD','NS1_CDOC+NS1_CATIV','S','1','N','','S','S'} )
aAdd( aSX9, {'NS3','001','NS4','NS3_CDOC+NS3_COD','NS4_CDOC+NS4_CDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NS6','001','NT9','NS6_COD','NT9_CFUNCL','S','1','N','','S','S'} )
aAdd( aSX9, {'NS6','002','NU8','NS6_COD','NU8_CFUNC','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','001','NT0','NS7_COD','NT0_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','002','FJ4','NS7_COD','FJ4_ESCRIT','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','003','NTQ','NS7_COD','NTQ_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','004','NUS','NS7_COD','NUS_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','005','SEU','NS7_COD','EU_ESCRIT','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','006','NXM','NS7_COD','NXM_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','007','NW9','NS7_COD','NW9_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','008','NWF','NS7_COD','NWF_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','009','NUR','NS7_COD','NUR_CESCR','S','1','1','','','S'} )
aAdd( aSX9, {'NS7','010','NUH','NS7_COD','NUH_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','011','NVE','NS7_COD','NVE_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','012','NUH','NS7_COD','NUH_CESCR2','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','013','NSM','NS7_COD','NSM_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','014','NSH','NS7_COD','NSH_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','015','NSE','NS7_COD','NSE_CESC','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','016','NTN','NS7_COD','NTN_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','017','NT9','NS7_COD','NT9_CLTDP','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','018','NSZ','NS7_COD','NSZ_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','019','NYK','NS7_COD','NYK_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','020','NUU','NS7_COD','NUU_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','021','NU2','NS7_COD','NU2_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','022','NVV','NS7_COD','NVV_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','023','NW2','NS7_COD','NW2_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','024','NXA','NS7_COD','NXA_CESCSU','S','1','N','','S','S'} )
aAdd( aSX9, {'NSB','001','NUE','NSB_COD','NUE_CRETIF','S','1','N','','S','S'} )
aAdd( aSX9, {'NSC','001','NX0','NSC_COD','NX0_SITCB','S','1','N','','S','S'} )
aAdd( aSX9, {'NSK','001','NSL','NSK_COD','NSL_CARM','S','1','N','','S','S'} )
aAdd( aSX9, {'NSL','001','NSN','NSL_COD','NSN_CCEL','S','1','N','','S','S'} )
aAdd( aSX9, {'NSP','001','NQJ','NSP_COD','NQJ_CPEDID','S','1','N','','S','S'} )
aAdd( aSX9, {'NSP','002','NSY','NSP_COD','NSY_CPEVLR','S','1','N','','S','S'} )
aAdd( aSX9, {'NSQ','001','NSU','NSQ_COD','NSU_CTCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NSQ','002','NU5','NSQ_COD','NU5_CTCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NSR','001','NT3','NSR_COD','NT3_CTPDES','S','1','N','','S','S'} )
aAdd( aSX9, {'NST','001','NST','NST_COD','NST_CEMPM','S','1','N','','S','S'} )
aAdd( aSX9, {'NST','002','NUH','NST_COD','NUH_CGRPEM','S','1','N','','S','S'} )
aAdd( aSX9, {'NSV','001','NSW','NSV_COD','NSW_CCLASS','S','1','N','','S','S'} )
aAdd( aSX9, {'NSV','002','NSZ','NSV_COD','NSZ_CCLASS','S','1','N','','S','S'} )
aAdd( aSX9, {'NSW','001','NSZ','NSW_COD','NSZ_CSUBCL','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','001','NWU','NSZ_COD','NWU_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','002','NT4','NSZ_COD','NT4_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','003','NUV','NSZ_COD','NUV_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','004','NT3','NSZ_COD','NT3_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','005','NSU','NSZ_COD','NSU_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','006','NUQ','NSZ_COD','NUQ_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','007','NXY','NSZ_COD','NXY_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','008','NSY','NSZ_COD','NSY_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','009','NT2','NSZ_COD','NT2_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','010','NYP','NSZ_COD','NYP_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','011','NYJ','NSZ_COD','NYJ_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','012','NY0','NSZ_CODCON','NY0_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','013','NTF','NSZ_COD','NTF_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','014','NUN','NSZ_COD','NUN_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','015','NT9','NSZ_COD','NT9_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','016','NTA','NSZ_COD','NTA_CAJURI','S','1','N','','S','S'} )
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
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNS0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNS0_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS0_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Atividade' )

PutHelp( "PNS0_CATIV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS0_CATIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de atividade e-billing' )

PutHelp( "PNS0_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS0_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código' )

PutHelp( "PNS0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNS1_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS1_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de atividade utilizado' )
aAdd( aHlpPor, 'pela empresa' )

PutHelp( "PNS1_CATIV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS1_CATIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de atividade utilizada no' )
aAdd( aHlpPor, 'jurídico' )

PutHelp( "PNS1_CATIVJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS1_CATIVJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de atividade do' )
aAdd( aHlpPor, 'jurídico' )

PutHelp( "PNS1_DATIVJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS1_DATIVJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Sequencial' )

PutHelp( "PNS1_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS1_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNS2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria utilizado pela' )
aAdd( aHlpPor, 'empresa' )

PutHelp( "PNS2_CCATE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS2_CCATE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria utlizada no jurídico' )

PutHelp( "PNS2_CCATEJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS2_CCATEJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria utlizada no' )
aAdd( aHlpPor, 'jurídico' )

PutHelp( "PNS2_DCATEJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS2_DCATEJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Sequencial' )

PutHelp( "PNS2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNS3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNS3_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS3_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Despesa' )

PutHelp( "PNS3_CDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS3_CDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de despesa de ebilling' )

PutHelp( "PNS3_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS3_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código Sequencial' )

PutHelp( "PNS3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNS4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNS4_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de despesa do documento' )
aAdd( aHlpPor, 'padrão' )

PutHelp( "PNS4_CDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_CDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de despesa do jurídico' )

PutHelp( "PNS4_CDESPJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_CDESPJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de despesa do jurídico' )

PutHelp( "PNS4_DDESPJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_DDESPJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNS4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Valores dos' )
aAdd( aHlpPor, 'Serviços' )

PutHelp( "PNS5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tabela de Serviços' )

PutHelp( "PNS5_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Serviço Tabelado' )

PutHelp( "PNS5_CSERV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_CSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Serviço Tabelado' )

PutHelp( "PNS5_DSERV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_DSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de Honorários' )

PutHelp( "PNS5_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade máxima para o valor de' )
aAdd( aHlpPor, 'Honorários do serviço' )

PutHelp( "PNS5_MAXSER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_MAXSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor para cada serviço (Honorários)' )
aAdd( aHlpPor, 'adicional' )

PutHelp( "PNS5_ADISER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_ADISER" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda da Taxa de Serviço' )

PutHelp( "PNS5_MOEDAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_MOEDAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda da taxa do serviço' )

PutHelp( "PNS5_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Taxa de Serviço' )

PutHelp( "PNS5_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade máxima para o valor da taxa' )
aAdd( aHlpPor, 'de serviço' )

PutHelp( "PNS5_MAXTAX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_MAXTAX" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor para cada taxa de serviço' )
aAdd( aHlpPor, 'adicional' )

PutHelp( "PNS5_ADITAX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS5_ADITAX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNS6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Funcao' )

PutHelp( "PNS6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da função' )

PutHelp( "PNS6_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS6_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Escritório' )

PutHelp( "PNS7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNS7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome' )

PutHelp( "PNS7_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Empresa' )

PutHelp( "PNS7_CEMP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CEMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Filial' )

PutHelp( "PNS7_CFILIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CFILIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )

PutHelp( "PNS7_DFILIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_DFILIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Razão Social do Escritório (Aparece na' )
aAdd( aHlpPor, 'Fatura)' )

PutHelp( "PNS7_RAZAO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_RAZAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Contato Internacional' )

PutHelp( "PNS7_CTINT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CTINT" )

aHlpPor := {}
aAdd( aHlpPor, 'Contato Nacional' )

PutHelp( "PNS7_CTNAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CTNAC" )

aHlpPor := {}
aAdd( aHlpPor, 'CCM' )

PutHelp( "PNS7_CCM   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CCM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o escritório terá emissão de' )
aAdd( aHlpPor, 'faturas' )

PutHelp( "PNS7_EMITEF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_EMITEF" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a produção do escritório' )
aAdd( aHlpPor, 'deverá ser separada das demais no' )
aAdd( aHlpPor, 'relatório de fatura e carta de cobrança,' )
aAdd( aHlpPor, 'onde 1=Sim e 2=Não.' )

PutHelp( "PNS7_SEPARA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_SEPARA" )

aHlpPor := {}
aAdd( aHlpPor, 'CNPJ da Empresa' )

PutHelp( "PNS7_CNPJ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CNPJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Telefone' )

PutHelp( "PNS7_TEL   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_TEL" )

aHlpPor := {}
aAdd( aHlpPor, 'E-mail' )

PutHelp( "PNS7_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo end' )

PutHelp( "PNS7_END   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_END" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do bairro' )

PutHelp( "PNS7_BAIRRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_BAIRRO" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do CEP' )

PutHelp( "PNS7_CEP   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CEP" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição dos paises' )

PutHelp( "PNS7_CPAIS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CPAIS" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do campo DPAÍS' )

PutHelp( "PNS7_DPAIS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_DPAIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do estado' )

PutHelp( "PNS7_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CMUNIC' )

PutHelp( "PNS7_CMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_CMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DIMUNIC' )

PutHelp( "PNS7_DMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS7_DMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNS8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Palavra Chave' )

PutHelp( "PNS8_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS8_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Palavra Chave' )

PutHelp( "PNS8_DESCHV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS8_DESCHV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNS9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de honorários' )

PutHelp( "PNS9_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS9_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria dos participantes' )

PutHelp( "PNS9_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS9_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria dos participantes' )

PutHelp( "PNS9_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS9_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor hora da categoria' )

PutHelp( "PNS9_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NS9_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Motivo de' )
aAdd( aHlpPor, 'cancelamento' )

PutHelp( "PNSA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do motivo de cancelamento da' )
aAdd( aHlpPor, 'fatura' )

PutHelp( "PNSA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo de cancelamento da' )
aAdd( aHlpPor, 'fatura' )

PutHelp( "PNSA_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSA_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Retificação de TS' )

PutHelp( "PNSB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da retificação para lançamentos' )

PutHelp( "PNSB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da retificação para' )
aAdd( aHlpPor, 'lançamentos' )

PutHelp( "PNSB_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSB_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a retificação está ativa ou' )
aAdd( aHlpPor, 'não' )

PutHelp( "PNSB_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSB_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do cadastro de Situação de' )
aAdd( aHlpPor, 'Cobrança da Pré' )

PutHelp( "PNSC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Situação de cobraça da' )
aAdd( aHlpPor, 'pré-fatura' )

PutHelp( "PNSC_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSC_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da situação de cobraça da' )
aAdd( aHlpPor, 'pré-fatura' )

PutHelp( "PNSC_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSC_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a situação está ativa ou não' )

PutHelp( "PNSC_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSC_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNSD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de honorários' )

PutHelp( "PNSD_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNSD_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante' )

PutHelp( "PNSD_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNSD_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria que o participante' )
aAdd( aHlpPor, 'será faturado pela tabela' )

PutHelp( "PNSD_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria que o' )
aAdd( aHlpPor, 'participante será faturado pela tabela' )

PutHelp( "PNSD_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Exceção do valor hora para o' )
aAdd( aHlpPor, 'participante à categoria da tabela' )

PutHelp( "PNSD_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSD_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Exc. Numeração' )
aAdd( aHlpPor, 'Fat' )

PutHelp( "PNSE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do codigo de Exc. Numeração' )
aAdd( aHlpPor, 'Fat' )

PutHelp( "PNSE_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Numeração inicial a desconsiderar quando' )
aAdd( aHlpPor, 'for calular o próximo número da fatura' )

PutHelp( "PNSE_NUMINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_NUMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Numeração final inicial a desconsiderar' )
aAdd( aHlpPor, 'quando for calular o próximo número da' )
aAdd( aHlpPor, 'fatura' )

PutHelp( "PNSE_NUMFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_NUMFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do escritório a desconsiderar a' )
aAdd( aHlpPor, 'numeração' )

PutHelp( "PNSE_CESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_CESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do escritório a desconsiderar a' )
aAdd( aHlpPor, 'numeração' )

PutHelp( "PNSE_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSE_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNSF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Usuario' )

PutHelp( "PNSF_CUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSF_CUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Participante' )

PutHelp( "PNSF_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSF_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Participante' )

PutHelp( "PNSF_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSF_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial de Cadastro de' )
aAdd( aHlpPor, 'Temporalidade' )

PutHelp( "PNSG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Temporalidade' )

PutHelp( "PNSG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de anos que a pasta do' )
aAdd( aHlpPor, 'arquivo pode ficar no Arquivo após o' )
aAdd( aHlpPor, 'encerramento do assunto' )

PutHelp( "PNSG_ANOS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSG_ANOS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Temporalidade' )

PutHelp( "PNSG_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSG_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNSH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do acesso' )

PutHelp( "PNSH_CACESS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_CACESS" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Grupo de Acesso' )

PutHelp( "PNSH_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNSH_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Escritorio' )

PutHelp( "PNSH_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Acesso' )

PutHelp( "PNSH_TIPOAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_TIPOAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do grupo de Acesso' )

PutHelp( "PNSH_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSH_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNSI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Acesso' )

PutHelp( "PNSI_CACESS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSI_CACESS" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Participante' )

PutHelp( "PNSI_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSI_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Participante' )

PutHelp( "PNSI_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSI_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial' )

PutHelp( "PNSK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNSK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSK_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CELULA' )

PutHelp( "PNSK_CELULA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_CELULA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo Cescr' )

PutHelp( "PNSK_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DescR' )

PutHelp( "PNSK_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSK_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial' )

PutHelp( "PNSL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNSL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSL_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CARM' )

PutHelp( "PNSL_CARM  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_CARM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DARM' )

PutHelp( "PNSL_DARM  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_DARM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de ESCANI' )

PutHelp( "PNSL_ESCANI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSL_ESCANI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNSM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de codigo' )

PutHelp( "PNSM_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSM_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de end' )

PutHelp( "PNSM_END   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_END" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tel' )

PutHelp( "PNSM_TEL   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_TEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contat' )

PutHelp( "PNSM_CONTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_CONTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CESCR' )

PutHelp( "PNSM_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSM_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do email' )

PutHelp( "PNSM_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSM_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNSN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de codigo' )

PutHelp( "PNSN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo NUMESC' )

PutHelp( "PNSN_NUMESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_NUMESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSN_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CCEL' )

PutHelp( "PNSN_CCEL  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_CCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de DCEL' )

PutHelp( "PNSN_DCEL  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_DCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CARM' )

PutHelp( "PNSN_CARM  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_CARM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNSN_DARM  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSN_DARM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tp Protocolo de' )
aAdd( aHlpPor, 'Faturas' )

PutHelp( "PNSO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo do protocolo' )

PutHelp( "PNSO_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSO_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de protocolo de fatura' )

PutHelp( "PNSO_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSO_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNSP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Pedido' )

PutHelp( "PNSP_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSP_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Pedido' )

PutHelp( "PNSP_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSP_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Classificação Pedido' )

PutHelp( "PNSP_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSP_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNSQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código' )

PutHelp( "PNSQ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo' )

PutHelp( "PNSQ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Pagamento Único' )

PutHelp( "PNSQ_PAGUNI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_PAGUNI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda do contrato, sugerido se' )
aAdd( aHlpPor, 'houver preenchimento no cadastro de tipo' )
aAdd( aHlpPor, 'de contrato do correspondente.' )

PutHelp( "PNSQ_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda do contrato, sugerido' )
aAdd( aHlpPor, 'se houver preenchimento no cadastro de' )
aAdd( aHlpPor, 'tipo de contrato do correspondente.' )

PutHelp( "PNSQ_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do contrato, sugerido se houver' )
aAdd( aHlpPor, 'preenchimento no cadastro de tipo de' )
aAdd( aHlpPor, 'contrato do correspondente.' )

PutHelp( "PNSQ_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSQ_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Despesa Jurídica' )

PutHelp( "PNSR_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSR_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Despesa Jurídica' )

PutHelp( "PNSR_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSR_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se ao utilizar este tipo de' )
aAdd( aHlpPor, 'despesa, o usuário deverá ser informado' )
aAdd( aHlpPor, 'para atualização do valor da provisão.' )

PutHelp( "PNSR_ATPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSR_ATPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de despesa possuí' )
aAdd( aHlpPor, 'integração com Contábil/Financeiro' )

PutHelp( "PNSR_INTCTB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSR_INTCTB" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNSS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Do Rateio Grupos' )

PutHelp( "PNSS_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNSS_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Centro de Custo' )

PutHelp( "PNSS_CC    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_CC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Centro de Custo' )

PutHelp( "PNSS_DCC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_DCC" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual do Rateio para este Centro de' )
aAdd( aHlpPor, 'Custo' )

PutHelp( "PNSS_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSS_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNST_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NST_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo grupo empresa' )

PutHelp( "PNST_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NST_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do grupo empresa' )

PutHelp( "PNST_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NST_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo empresa mae' )

PutHelp( "PNST_CEMPM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NST_CEMPM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial' )

PutHelp( "PNSU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNSU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sequência' )

PutHelp( "PNSU_SEQUEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_SEQUEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo SEQORI' )

PutHelp( "PNSU_SEQORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_SEQORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçãp do campo assima' )

PutHelp( "PNSU_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo' )

PutHelp( "PNSU_CFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_CFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do LFORNE' )

PutHelp( "PNSU_LFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_LFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de NFORNE' )

PutHelp( "PNSU_NFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_NFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Instancia' )

PutHelp( "PNSU_INSTAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_INSTAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CPRADA' )

PutHelp( "PNSU_CPADRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_CPADRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CTCONT' )

PutHelp( "PNSU_CTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_CTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de DTCONT' )

PutHelp( "PNSU_DTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CMOEDA' )

PutHelp( "PNSU_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DMOEDA' )

PutHelp( "PNSU_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor' )

PutHelp( "PNSU_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Detalhes' )

PutHelp( "PNSU_DETALH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DETALH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de INIVGN' )

PutHelp( "PNSU_INIVGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_INIVGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de FIMVGN' )

PutHelp( "PNSU_FIMVGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_FIMVGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de dias de' )
aAdd( aHlpPor, 'carência para final de vigência do' )
aAdd( aHlpPor, 'contrato' )

PutHelp( "PNSU_NCAREN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_NCAREN" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de final de carência da' )
aAdd( aHlpPor, 'vigência do contrato' )

PutHelp( "PNSU_DCAREN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DCAREN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DESAUT' )

PutHelp( "PNSU_DESAUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DESAUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo FLGREJ' )

PutHelp( "PNSU_FLGREJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_FLGREJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição de DTREAJ' )

PutHelp( "PNSU_DTREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSU_DTREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNSV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Classe' )

PutHelp( "PNSV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da classe' )

PutHelp( "PNSV_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSV_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNSW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da subclasse' )

PutHelp( "PNSW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Subclasse' )

PutHelp( "PNSW_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSW_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Classe' )

PutHelp( "PNSW_CCLASS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSW_CCLASS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNSX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNSX_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Email' )

PutHelp( "PNSX_ASSUNT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_ASSUNT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Corpo E-mail' )

PutHelp( "PNSX_QUERY ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_QUERY" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao' )

PutHelp( "PNSX_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tabela' )

PutHelp( "PNSX_TABFLG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_TABFLG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ordem do Indice' )

PutHelp( "PNSX_ORDEM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_ORDEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Chave' )

PutHelp( "PNSX_CPOFLG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_CPOFLG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Indice' )

PutHelp( "PNSX_INDICE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_INDICE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora Inicio' )

PutHelp( "PNSX_HRINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_HRINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora Final' )

PutHelp( "PNSX_HRFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_HRFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descxrição de Intervalo' )

PutHelp( "PNSX_INTERV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_INTERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ativo' )

PutHelp( "PNSX_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Regra Destin' )

PutHelp( "PNSX_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Indice E-mail' )

PutHelp( "PNSX_LINK01", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_LINK01" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Indice Destinatario' )

PutHelp( "PNSX_LINK02", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_LINK02" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Campo Destinatario' )

PutHelp( "PNSX_CPOMAI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_CPOMAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do agendamento' )

PutHelp( "PNSX_AGEND ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSX_AGEND" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNSY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código Assunto JurIdico' )

PutHelp( "PNSY_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNSY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Pedido' )

PutHelp( "PNSY_CPEVLR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CPEVLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do  Pedido' )

PutHelp( "PNSY_DPEVLR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DPEVLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Prognostico' )

PutHelp( "PNSY_CPROG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CPROG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Prognostico' )

PutHelp( "PNSY_DPROG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DPROG" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo da Decisao' )

PutHelp( "PNSY_CDECPE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CDECPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Decisao' )

PutHelp( "PNSY_DDECPE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DDECPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Juiz' )

PutHelp( "PNSY_CJUIZ ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJUIZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual de Multa' )

PutHelp( "PNSY_DJUIZ ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DJUIZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Envolvido' )

PutHelp( "PNSY_CENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Envolvido' )

PutHelp( "PNSY_DENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo forma de correcao' )

PutHelp( "PNSY_CCOMON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCOMON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição forma correção' )

PutHelp( "PNSY_DCOMON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DCOMON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Pedido c/ valor' )

PutHelp( "PNSY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Juros' )

PutHelp( "PNSY_PEDATA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PEDATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Juros' )

PutHelp( "PNSY_DTJURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda do Pedido' )

PutHelp( "PNSY_CMOPED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOPED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda Valor Pedid' )

PutHelp( "PNSY_DMOPED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DMOPED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Pedido' )

PutHelp( "PNSY_PEVLR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PEVLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa do pedido' )

PutHelp( "PNSY_DTMULT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMULT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual de Multa' )

PutHelp( "PNSY_PERMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PERMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Pedido Inestimavel' )

PutHelp( "PNSY_PEINVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PEINVL" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição Somar Valor Pedido' )

PutHelp( "PNSY_PESOMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PESOMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Pedido com correção monetária.' )

PutHelp( "PNSY_CCORPE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de Juros sobre o pedido.' )

PutHelp( "PNSY_CJURPE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Multa Atualizado' )

PutHelp( "PNSY_MULATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MULATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Pedido Atualizado' )

PutHelp( "PNSY_PEVLRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PEVLRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Saldo do Pedido' )

PutHelp( "PNSY_SPE   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Pedido Atualizado' )

PutHelp( "PNSY_SAPE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SAPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da forma de correção para valor' )
aAdd( aHlpPor, 'de 1ª instância' )

PutHelp( "PNSY_CFCOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFCOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da forma de correção para' )
aAdd( aHlpPor, 'valor de 1ª instância' )

PutHelp( "PNSY_DFCOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Valor 1ª  Instancia' )

PutHelp( "PNSY_V1DATA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V1DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de juros para valor de 1ª instância' )

PutHelp( "PNSY_DTJUR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJUR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNSY_CMOIN1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOIN1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNSY_DMOIN1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DMOIN1" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa para valor de 1ª instância' )

PutHelp( "PNSY_DTMUL1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUL1" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de multa do valor de 1ª' )
aAdd( aHlpPor, 'instância' )

PutHelp( "PNSY_PERMU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PERMU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Somar Valor 1ª  Instancia' )

PutHelp( "PNSY_V1SOMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V1SOMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da 1ª  Instancia Inestimavel' )

PutHelp( "PNSY_V1INVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V1INVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor 1ª  Instancia' )

PutHelp( "PNSY_V1VLR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V1VLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção 1ª  Instância' )

PutHelp( "PNSY_CCORP1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORP1" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da 1ª  Instância' )

PutHelp( "PNSY_CJURP1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURP1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da multa atualizado para 1ª' )
aAdd( aHlpPor, 'instância' )

PutHelp( "PNSY_MULAT1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MULAT1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor 1ª Ins Atualizado' )

PutHelp( "PNSY_V1VLRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V1VLRA" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Valor Saldo 1ª Instancia' )

PutHelp( "PNSY_SV1   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SV1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo 1ª Inst Atualizado' )

PutHelp( "PNSY_SAV1  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SAV1" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da forma de correção para valor' )
aAdd( aHlpPor, 'de 2ª instância' )

PutHelp( "PNSY_CFCOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFCOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da forma de correção de valor' )
aAdd( aHlpPor, 'da 2ª instância' )

PutHelp( "PNSY_DFCOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Valor 2ª  Instancia' )

PutHelp( "PNSY_V2DATA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V2DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de juros do valor de 2º instância' )

PutHelp( "PNSY_DTJUR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJUR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNSY_CMOIN2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOIN2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNSY_DMOIN2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DMOIN2" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa do valor de 2ª instância' )

PutHelp( "PNSY_DTMUL2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUL2" )

aHlpPor := {}
aAdd( aHlpPor, '% de Multa 2ª Instancia' )

PutHelp( "PNSY_PERMU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PERMU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Somar Valor 2ª  Instancia' )

PutHelp( "PNSY_V2SOMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V2SOMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do 2ª  Instancia Inestimavel' )

PutHelp( "PNSY_V2INVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V2INVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçã do Valor 2ª  Instancia' )

PutHelp( "PNSY_V2VLR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V2VLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção 2ª  Instância' )

PutHelp( "PNSY_CCORP2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORP2" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da 2ª  Instância' )

PutHelp( "PNSY_CJURP2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURP2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da multa atualizado de 2ª' )
aAdd( aHlpPor, 'instância' )

PutHelp( "PNSY_MULAT2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MULAT2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor 2ª Ins Atualizado' )

PutHelp( "PNSY_V2VLRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_V2VLRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Valor Saldo 2ª Instancia' )

PutHelp( "PNSY_SV2   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SV2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo 2ª Inst Atualizado' )

PutHelp( "PNSY_SAV2  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SAV2" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da forma de correção para valor' )
aAdd( aHlpPor, 'de tribunal superior' )

PutHelp( "PNSY_CFCORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFCORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da forma de correção para' )
aAdd( aHlpPor, 'valor de tribunal superior' )

PutHelp( "PNSY_DFCORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Valor Tribunal' )

PutHelp( "PNSY_TRDATA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TRDATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de juros para valor de tribunal' )
aAdd( aHlpPor, 'superior' )

PutHelp( "PNSY_DTJURT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJURT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNSY_CMOTRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOTRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNSY_DMOTRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DMOTRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa para valor de tribunal' )
aAdd( aHlpPor, 'superior' )

PutHelp( "PNSY_DTMUTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de multa para valor de' )
aAdd( aHlpPor, 'tribunal superior' )

PutHelp( "PNSY_PERMUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PERMUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Somar Valor Tribunal' )

PutHelp( "PNSY_TRSOMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TRSOMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tribunal Inestimavel' )

PutHelp( "PNSY_TRINVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TRINVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tribunal Superior' )

PutHelp( "PNSY_TRVLR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TRVLR" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção Tribunal Sup' )

PutHelp( "PNSY_CCORPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros Tribunal Superior' )

PutHelp( "PNSY_CJURPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da multa atualizado para tribunal' )
aAdd( aHlpPor, 'superior' )

PutHelp( "PNSY_VLRMUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tribunal Atualizado' )

PutHelp( "PNSY_TRVLRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TRVLRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Tribunal Superior' )

PutHelp( "PNSY_STR   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_STR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Trib Atualizado' )

PutHelp( "PNSY_SATR  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SATR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Ultima Atualizacao' )

PutHelp( "PNSY_DTULAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTULAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da forma de correção de' )
aAdd( aHlpPor, 'contingência' )

PutHelp( "PNSY_CFCORC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFCORC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da forma de correção para' )
aAdd( aHlpPor, 'valor de contingência' )

PutHelp( "PNSY_DFCORC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCORC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Contingencia' )

PutHelp( "PNSY_DTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de juros do valor de contingência' )

PutHelp( "PNSY_DTJURC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJURC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNSY_CMOCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNSY_DMOCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DMOCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa do valor de contingência' )

PutHelp( "PNSY_DTMULC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMULC" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de multa para o valor de' )
aAdd( aHlpPor, 'contingência' )

PutHelp( "PNSY_PERMUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PERMUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Somar Contingencia' )

PutHelp( "PNSY_SOMCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SOMCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Contingencia Inestimavel' )

PutHelp( "PNSY_INECON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_INECON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Contingencia' )

PutHelp( "PNSY_VLCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção Contingência' )

PutHelp( "PNSY_CCORPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros Contingência' )

PutHelp( "PNSY_CJURPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da multa atualizado para' )
aAdd( aHlpPor, 'contingência' )

PutHelp( "PNSY_MULATC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MULATC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Conting Atualizado' )

PutHelp( "PNSY_VLCONA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLCONA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Saldo Contingencia' )

PutHelp( "PNSY_SLCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SLCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Conting Atualizado' )

PutHelp( "PNSY_SLCONA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SLCONA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNSY_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja do cliente' )

PutHelp( "PNSY_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Razao Social do Cliente' )

PutHelp( "PNSY_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Caso' )

PutHelp( "PNSY_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNSY_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Ativo Principal' )

PutHelp( "PNSY_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Passivo Principal' )

PutHelp( "PNSY_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao do Processo' )

PutHelp( "PNSY_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNSY_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Distribuicao' )

PutHelp( "PNSY_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Habilita o calculo da multa da' )
aAdd( aHlpPor, 'Contingência' )

PutHelp( "PNSY_CALMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CALMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Forma de correção monetária.' )

PutHelp( "PNSY_CFCMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFCMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da correção monetária.' )

PutHelp( "PNSY_DFCMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de data da multa.' )

PutHelp( "PNSY_DTAMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTAMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Incidência de Juros sobre a' )
aAdd( aHlpPor, 'multa.' )

PutHelp( "PNSY_DTINCM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINCM" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Moeda Multa Pedido' )

PutHelp( "PNSY_CMOEMU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEMU" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo da moeda da multa do Pedido.' )

PutHelp( "PNSY_SIMBMM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBMM" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Multa ....' )

PutHelp( "PNSY_VLRMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor corrigido monetariamente.' )

PutHelp( "PNSY_CCORMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da multa da Contingência' )

PutHelp( "PNSY_CJURMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Multa Atualizada' )

PutHelp( "PNSY_MUATUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MUATUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Calcula os juros da contingência ?' )

PutHelp( "PNSY_CJUROS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJUROS" )

aHlpPor := {}
aAdd( aHlpPor, 'Formula de Correção dos Juros do Pedido' )

PutHelp( "PNSY_FCJURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FCJURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Correção Juros Pedido' )

PutHelp( "PNSY_DFCJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Juros' )

PutHelp( "PNSY_DTJURJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJURJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência Juros' )

PutHelp( "PNSY_DTINJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Cod. Moeda Juros' )

PutHelp( "PNSY_CMOEJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da Moeda dos Juros do Pedido' )

PutHelp( "PNSY_SIMBMJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBMJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Juros.' )

PutHelp( "PNSY_VLRJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Corrigido do Pedido' )

PutHelp( "PNSY_CCORJP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORJP" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros dos juros da Contingência' )

PutHelp( "PNSY_CJURJP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURJP" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros Atualizado.' )

PutHelp( "PNSY_JURATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_JURATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de valor do Pedido Orginal (Valor' )
aAdd( aHlpPor, 'Pedido + Valor Multa + Valor Juros)' )

PutHelp( "PNSY_TOTPED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTPED" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de valor do pedido atualizado' )
aAdd( aHlpPor, '(Valor Pedido + Atualização do Pedido +' )
aAdd( aHlpPor, 'Atualização da Multa + Juros)' )

PutHelp( "PNSY_TOPEAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOPEAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Calcula Multa da 1 Instância.' )

PutHelp( "PNSY_CAMUL1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CAMUL1" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da forma de correçao monetária.' )

PutHelp( "PNSY_CFJUR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFJUR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da forma de correção' )
aAdd( aHlpPor, 'monetária da multa da 1ª Instância' )

PutHelp( "PNSY_DFCMU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCMU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da multa da 1 Instância.' )

PutHelp( "PNSY_DTMUT1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUT1" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência  dos Juros da 1ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_DTINC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Moeda Multa 1ª Intancia' )

PutHelp( "PNSY_CMOEM1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEM1" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção da multa da 2 Instância' )

PutHelp( "PNSY_SIMBM1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBM1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Multa' )

PutHelp( "PNSY_VLRMU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção da multa da 1ª Instância.' )

PutHelp( "PNSY_CCORM1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORM1" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da Multa da 1ª  Instância' )

PutHelp( "PNSY_CJURM1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURM1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Multa Atualizada' )

PutHelp( "PNSY_MUATU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MUATU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Habilita o calculo de juros da 1ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_CJURO1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURO1" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Correção dos juros da 1ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_FCJUR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FCJUR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descr Correcao Juros 1ª' )

PutHelp( "PNSY_DFCJU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCJU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do Juros dos juros da 1ª Instância' )

PutHelp( "PNSY_DTJU1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência de Juros da 1ª Instância' )

PutHelp( "PNSY_DTINJ1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINJ1" )

aHlpPor := {}
aAdd( aHlpPor, 'Código moeda dos juros da 1ª Instância' )

PutHelp( "PNSY_CMOEJ1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEJ1" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo Moeda dos Juros da 1ª Instância' )

PutHelp( "PNSY_SIMBJ1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBJ1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros da 1ª Instância' )

PutHelp( "PNSY_VLRJU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRJU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção dos juros da 1 Instância.' )

PutHelp( "PNSY_CCORJ1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORJ1" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros dos juros da 1ª  Instância' )

PutHelp( "PNSY_CJURJ1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURJ1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor dos Juros Atualizados -' )

PutHelp( "PNSY_JUATU1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_JUATU1" )

aHlpPor := {}
aAdd( aHlpPor, 'Total Atual 2ª' )

PutHelp( "PNSY_TOTOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Total Pedido Atual' )

PutHelp( "PNSY_TOTAT1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTAT1" )

aHlpPor := {}
aAdd( aHlpPor, 'Calculo da multa da 2ª Instância' )

PutHelp( "PNSY_CAMUL2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CAMUL2" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma Correção Multa 2 ª Instância' )

PutHelp( "PNSY_CFMUL2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFMUL2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Correção da Multa da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_DFCMU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCMU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Multa da Multa 2ª In' )

PutHelp( "PNSY_DTMUT2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUT2" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Incidência da multa da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_DTINC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Moeda Multa 2ª Instancia' )

PutHelp( "PNSY_CMOEM2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEM2" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da Moeda da Multa da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_SIMBM2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBM2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Multa da Multa 2ª' )

PutHelp( "PNSY_VLRMU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção da multa da 2 Instância' )

PutHelp( "PNSY_CCORM2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORM2" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da Multa da 2ª Instância' )

PutHelp( "PNSY_CJURM2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURM2" )

aHlpPor := {}
aAdd( aHlpPor, 'Multa Atual da Multa 2ª' )

PutHelp( "PNSY_MUATU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MUATU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Calcula os juros da 2ª Instância' )

PutHelp( "PNSY_CJURO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma Correção dos Juros da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_FCJUR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FCJUR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descr Correcao Juros 2ª' )

PutHelp( "PNSY_DFCJU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCJU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Data dos juros dos juros da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_DTJU2 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de incidência dos juros da 2ª' )
aAdd( aHlpPor, 'Instância' )

PutHelp( "PNSY_DTINJ2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINJ2" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda dos juros 2ª Instância' )

PutHelp( "PNSY_CMOEJ2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEJ2" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo Moeda dos Juros da 2ª Instância' )

PutHelp( "PNSY_SIMBJ2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBJ2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de Juros 2ª Instância' )

PutHelp( "PNSY_VLRJU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRJU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção dos juros da 2ª  Instância' )

PutHelp( "PNSY_CCORJ2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORJ2" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros dos Juros da 2ª  Instância' )

PutHelp( "PNSY_CJURJ2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURJ2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valro Juros Atualizados' )

PutHelp( "PNSY_JUATU2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_JUATU2" )

aHlpPor := {}
aAdd( aHlpPor, 'Total Atual 2ª' )

PutHelp( "PNSY_TOTOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Total Atualizado 2 Instância' )

PutHelp( "PNSY_TOTAT2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTAT2" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma Correção Multa Tribunal Superior' )

PutHelp( "PNSY_CFMULT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFMULT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Correção Tribunal' )

PutHelp( "PNSY_DFCMUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCMUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Multa' )

PutHelp( "PNSY_DTMUTT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUTT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Inidência de Juros' )

PutHelp( "PNSY_DTINCT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Moeda Multa Tribunal Superior' )

PutHelp( "PNSY_CMOEMT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda do Tribunal Superior' )

PutHelp( "PNSY_SIMBMT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Multa da Multa do Tríbunal' )
aAdd( aHlpPor, 'Superior' )

PutHelp( "PNSY_VLRMT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção do Tribunal Superior' )

PutHelp( "PNSY_CCORMT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros Multa Tribunal Sup' )

PutHelp( "PNSY_CJURMT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURMT" )

aHlpPor := {}
aAdd( aHlpPor, 'Multa Atulizada' )

PutHelp( "PNSY_MUATT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MUATT" )

aHlpPor := {}
aAdd( aHlpPor, 'Calcula os juros do Tríbunal ?' )

PutHelp( "PNSY_CJUROT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJUROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de correção dos juros do Tríbunal' )
aAdd( aHlpPor, 'Superior' )

PutHelp( "PNSY_FCJURT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FCJURT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Correcao Juros Tribunal' )
aAdd( aHlpPor, 'Superior' )

PutHelp( "PNSY_DFCJUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCJUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data dos juros' )

PutHelp( "PNSY_DTJUT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência de juros.:' )

PutHelp( "PNSY_DTINJT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINJT" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Moeda Juros Tribun' )

PutHelp( "PNSY_CMOEJT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEJT" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da Moeda dos Juros do Tribunal' )

PutHelp( "PNSY_SIMBJT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBJT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros Pedidos Tribunal Superior' )

PutHelp( "PNSY_VLRJUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRJUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Correção dos Juros do Tribunal' )

PutHelp( "PNSY_CCORJT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORJT" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros - Tribunal Superior' )

PutHelp( "PNSY_CJURJT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURJT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor At do Juros Tribun' )

PutHelp( "PNSY_JUATUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_JUATUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Total Original Tribunal' )

PutHelp( "PNSY_TOTORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Total Atual Tribunal' )

PutHelp( "PNSY_TOTATT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTATT" )

aHlpPor := {}
aAdd( aHlpPor, 'Calculo Multa Contigência' )

PutHelp( "PNSY_CAMULC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CAMULC" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Correção da Contigência' )

PutHelp( "PNSY_CFMULC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CFMULC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Correção da Multa da' )
aAdd( aHlpPor, 'Contigência.' )

PutHelp( "PNSY_DFCMUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCMUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Multa da Multa Cont' )

PutHelp( "PNSY_DTMUTC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTMUTC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência de Juros da Contingência' )

PutHelp( "PNSY_DTINCC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINCC" )

aHlpPor := {}
aAdd( aHlpPor, 'Cod Moeda Multa Contingencia' )

PutHelp( "PNSY_CMOEMC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEMC" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda da multa da Contigência' )

PutHelp( "PNSY_SIMBMC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBMC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Multa' )

PutHelp( "PNSY_VLRMUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_VLRMUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor corrigido monetariamente.' )

PutHelp( "PNSY_CCORMC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORMC" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros da multa da Contingência' )

PutHelp( "PNSY_CJURMC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURMC" )

aHlpPor := {}
aAdd( aHlpPor, 'Multa Atualizada Contingência' )

PutHelp( "PNSY_MUATC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_MUATC" )

aHlpPor := {}
aAdd( aHlpPor, 'Calcula os juros da contingência ?' )

PutHelp( "PNSY_CJUROC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJUROC" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Correção dos juros da' )
aAdd( aHlpPor, 'Contigência' )

PutHelp( "PNSY_FCJURC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_FCJURC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Correcao Juros Contingencia' )

PutHelp( "PNSY_DFCJUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DFCJUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Juros dos Juros Contingência' )

PutHelp( "PNSY_DTJUC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTJUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Incidência de Juros da Contigência' )

PutHelp( "PNSY_DTINJC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_DTINJC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Moeda dos Juros da Contigência' )

PutHelp( "PNSY_CMOEJC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CMOEJC" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da Moeda dos Juros da' )
aAdd( aHlpPor, 'Contigência' )

PutHelp( "PNSY_SIMBJC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_SIMBJC" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros dos Juros Contigência' )

PutHelp( "PNSY_CLRJUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CLRJUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Correçao dos juros da Contingência.' )

PutHelp( "PNSY_CCORJC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CCORJC" )

aHlpPor := {}
aAdd( aHlpPor, 'Juros dos juros da Contingência' )

PutHelp( "PNSY_CJURJC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_CJURJC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros Atualizados da Contingência' )

PutHelp( "PNSY_JUATUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_JUATUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Total Original da Contingência' )

PutHelp( "PNSY_TOTORC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTORC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Total Atualizado da Contingência' )

PutHelp( "PNSY_TOTATC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSY_TOTATC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNSZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do cliente' )

PutHelp( "PNSZ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja do cliente' )

PutHelp( "PNSZ_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do caso' )

PutHelp( "PNSZ_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNSZ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do tipo de assunto' )

PutHelp( "PNSZ_TIPOAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_TIPOAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao tipo de assunto' )

PutHelp( "PNSZ_DTIPAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTIPAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Inclusao' )

PutHelp( "PNSZ_DTINCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTINCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario de Inclusao' )

PutHelp( "PNSZ_USUINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_USUINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Grupo de Clientes' )

PutHelp( "PNSZ_CGRCLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CGRCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Grupo Clientes' )

PutHelp( "PNSZ_DGRCLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DGRCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Razao Social do cliente' )

PutHelp( "PNSZ_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNSZ_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Litisconsorc' )

PutHelp( "PNSZ_LITISC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_LITISC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do escritorio' )

PutHelp( "PNSZ_CESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Escritorio' )

PutHelp( "PNSZ_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do centro de custo' )

PutHelp( "PNSZ_CCUSTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CCUSTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao centro de custo' )

PutHelp( "PNSZ_DCCUST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCCUST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo area juridica' )

PutHelp( "PNSZ_CAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao area juridica' )

PutHelp( "PNSZ_DAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo subarea juridica' )

PutHelp( "PNSZ_CSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Subarea Juridic' )

PutHelp( "PNSZ_DSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do Sócio através' )
aAdd( aHlpPor, 'da sigla.' )

PutHelp( "PNSZ_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod coordenador responsav' )

PutHelp( "PNSZ_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome coordenador responsav' )

PutHelp( "PNSZ_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do advogado' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNSZ_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod advogado responsavel' )

PutHelp( "PNSZ_CPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome advogado responsavel' )

PutHelp( "PNSZ_DPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do estagiário' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNSZ_SIGLA3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SIGLA3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod estagiario responsave' )

PutHelp( "PNSZ_CPART3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPART3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome estagiario responsave' )

PutHelp( "PNSZ_DPART3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DPART3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNSZ_NUMERO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMERO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Ativo Principal' )

PutHelp( "PNSZ_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Polo Passivo Principal' )

PutHelp( "PNSZ_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Processo Origem' )

PutHelp( "PNSZ_CPRORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPRORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo Origem' )

PutHelp( "PNSZ_NPRORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NPRORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tombo' )

PutHelp( "PNSZ_TOMBO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_TOMBO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Entrada' )

PutHelp( "PNSZ_DTENTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTENTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Da Comarca' )

PutHelp( "PNSZ_DCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Foro/Tribuna' )

PutHelp( "PNSZ_DLOC2N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DLOC2N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Vara/Camara' )

PutHelp( "PNSZ_DLOC3N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DLOC3N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Natureza Juridica' )

PutHelp( "PNSZ_DNATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DNATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Tipo Acao' )

PutHelp( "PNSZ_DTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo do Processo' )

PutHelp( "PNSZ_TIPOPR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_TIPOPR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Rito' )

PutHelp( "PNSZ_CRITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CRITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Rito' )

PutHelp( "PNSZ_DRITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DRITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Objeto' )

PutHelp( "PNSZ_COBJET", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_COBJET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Objeto' )

PutHelp( "PNSZ_DOBJET", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DOBJET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Detalhamento do Objeto' )

PutHelp( "PNSZ_DETALH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DETALH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Justificativa Vlr Envolvi' )

PutHelp( "PNSZ_JUSTIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_JUSTIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Prognostico' )

PutHelp( "PNSZ_CPROGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPROGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Prognostico' )

PutHelp( "PNSZ_DPROGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DPROGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNSZ_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cancelado' )

PutHelp( "PNSZ_CANCEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CANCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario de Encerramento' )

PutHelp( "PNSZ_USUENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_USUENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da % Encerramen' )

PutHelp( "PNSZ_PERENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_PERENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Encerramento' )

PutHelp( "PNSZ_DTENCE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTENCE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Valor Final' )

PutHelp( "PNSZ_CMOFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda Valor Final' )

PutHelp( "PNSZ_DMOFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Final' )

PutHelp( "PNSZ_VLFINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLFINA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Final Atualizado' )

PutHelp( "PNSZ_VAFINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VAFINA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Contagem de Meses' )

PutHelp( "PNSZ_CONMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CONMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Motivo Encerramento' )

PutHelp( "PNSZ_CMOENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Motivo Encerramento' )

PutHelp( "PNSZ_DMOENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Detalhamento Encerramento' )

PutHelp( "PNSZ_DETENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DETENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Previsao de Termino' )

PutHelp( "PNSZ_PRETER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_PRETER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Estimativa de Termino' )

PutHelp( "PNSZ_ESTTER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ESTTER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Valor Da Causa' )

PutHelp( "PNSZ_DTCAUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTCAUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Valor Causa' )

PutHelp( "PNSZ_CMOCAU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOCAU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda Valor Causa' )

PutHelp( "PNSZ_DMOCAU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOCAU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Da Causa' )

PutHelp( "PNSZ_VLCAUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLCAUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da causa atualizado' )

PutHelp( "PNSZ_VACAUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VACAUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Valor Envolvido' )

PutHelp( "PNSZ_DTENVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTENVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Valor Envolv' )

PutHelp( "PNSZ_CMOENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda Valor Envol' )

PutHelp( "PNSZ_DMOENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Envolvido' )

PutHelp( "PNSZ_VLENVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLENVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor envolvido atualizad' )

PutHelp( "PNSZ_VAENVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VAENVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Inestimavel' )

PutHelp( "PNSZ_VLINES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLINES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Valor Historico' )

PutHelp( "PNSZ_DTHIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Valor Histor' )

PutHelp( "PNSZ_CMOHIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOHIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda Valor Histo' )

PutHelp( "PNSZ_DMOHIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOHIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Historico' )

PutHelp( "PNSZ_VLHIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Historico Atualizad' )

PutHelp( "PNSZ_VAHIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VAHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Prognostico Vlr Hist' )

PutHelp( "PNSZ_CPRHIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CPRHIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Prognostico Vlr Hist' )

PutHelp( "PNSZ_DPRHIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DPRHIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo forma de correcao' )

PutHelp( "PNSZ_CFCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CFCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição forma correcao' )

PutHelp( "PNSZ_DFCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DFCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNSZ_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição das Observacoes' )

PutHelp( "PNSZ_OBSERV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_OBSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Identificador' )

PutHelp( "PNSZ_IDENTI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_IDENTI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Registro' )

PutHelp( "PNSZ_NUMREG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMREG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data inicio da vigencia' )

PutHelp( "PNSZ_DTINVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTINVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data termino da vigencia' )

PutHelp( "PNSZ_DTTMVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTTMVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Regular' )

PutHelp( "PNSZ_REGULA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_REGULA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Renovacao Automatica' )

PutHelp( "PNSZ_RENOVA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_RENOVA" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Aditivo' )

PutHelp( "PNSZ_ADITIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ADITIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data assinatura aditivo' )

PutHelp( "PNSZ_DTADIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTADIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Objeto do Aditivo' )

PutHelp( "PNSZ_OBJADI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_OBJADI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Classe' )

PutHelp( "PNSZ_CCLASS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CCLASS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Classe' )

PutHelp( "PNSZ_DCLASS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCLASS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Subclasse' )

PutHelp( "PNSZ_CSUBCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CSUBCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Subclasse' )

PutHelp( "PNSZ_DSUBCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DSUBCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Capital Social e Acoes' )

PutHelp( "PNSZ_DTCAPI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTCAPI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Capital' )

PutHelp( "PNSZ_CMOCAP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOCAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da  Moeda Capital' )

PutHelp( "PNSZ_DMOCAP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOCAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Capital' )

PutHelp( "PNSZ_VLCAPI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLCAPI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Acoes/Quotas' )

PutHelp( "PNSZ_VLACAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLACAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Data Constituicao' )

PutHelp( "PNSZ_DTCONS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTCONS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Inscricao Municipal' )

PutHelp( "PNSZ_INSMUN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_INSMUN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Inscricao Estadual' )

PutHelp( "PNSZ_INSEST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_INSEST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Nire' )

PutHelp( "PNSZ_NIRE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NIRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Sociedade Envolvida Princ' )

PutHelp( "PNSZ_SOCIED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SOCIED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNSZ_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Flag mail 1' )

PutHelp( "PNSZ_FLAG01", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_FLAG01" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Flag Mail 2' )

PutHelp( "PNSZ_FLAG02", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_FLAG02" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Ultima Atualizacao' )

PutHelp( "PNSZ_DTULAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTULAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Qtde Incidentes' )

PutHelp( "PNSZ_QTINCI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_QTINCI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Qtde Processos Vinculados' )

PutHelp( "PNSZ_QTVINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_QTVINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual de Multa' )

PutHelp( "PNSZ_PERMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_PERMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do valor de previsão do processo.' )

PutHelp( "PNSZ_DTPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda do valor de previsão do' )
aAdd( aHlpPor, 'processo.' )

PutHelp( "PNSZ_CMOPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda do valor de previsão do' )
aAdd( aHlpPor, 'processo.' )

PutHelp( "PNSZ_DMOPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de previsão do processo' )

PutHelp( "PNSZ_VLPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de previsão do processo' )
aAdd( aHlpPor, 'atualizado.' )

PutHelp( "PNSZ_VCPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VCPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros da Provisão.' )

PutHelp( "PNSZ_VJPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VJPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Saldo Pedido Atualizado' )

PutHelp( "PNSZ_SAPE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SAPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Saldo em juízo de garantias atualizado' )

PutHelp( "PNSZ_SJUIZA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SJUIZA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da última atualização do saldo em' )
aAdd( aHlpPor, 'juízo' )

PutHelp( "PNSZ_DTUASJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTUASJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da ultima atualizaçao do saldo de' )
aAdd( aHlpPor, 'pedido' )

PutHelp( "PNSZ_DTUASP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTUASP" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de Processos Relacionados' )

PutHelp( "PNSZ_QTRELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_QTRELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Fantasia' )

PutHelp( "PNSZ_NOMEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NOMEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Estado' )

PutHelp( "PNSZ_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Municipio' )

PutHelp( "PNSZ_CMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do municipio.' )

PutHelp( "PNSZ_DMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do departamento jurídico' )

PutHelp( "PNSZ_CREGIO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CREGIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do departamento jurídico' )

PutHelp( "PNSZ_DREGIO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DREGIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do departamento solicitante do' )
aAdd( aHlpPor, 'contrato' )

PutHelp( "PNSZ_CDPSOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CDPSOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do departamento solicitante do' )
aAdd( aHlpPor, 'contrato' )

PutHelp( "PNSZ_DDPSOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DDPSOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do departamento solicitante do' )
aAdd( aHlpPor, 'contrato' )

PutHelp( "PNSZ_SOLICI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SOLICI" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do Responsável do contrato' )

PutHelp( "PNSZ_SRESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SRESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Responsável do contrato' )

PutHelp( "PNSZ_CRESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CRESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Responsável do contrato' )

PutHelp( "PNSZ_DRESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DRESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Lançamento' )

PutHelp( "PNSZ_DTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Contrato' )

PutHelp( "PNSZ_CODCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CODCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Contrato' )

PutHelp( "PNSZ_DESCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DESCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o contrato possui multa' )
aAdd( aHlpPor, '(1=Sim;2=Não)' )

PutHelp( "PNSZ_MULTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_MULTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa observação da multa do contrato' )

PutHelp( "PNSZ_OBSMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_OBSMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar dados da rescisão do contrato' )

PutHelp( "PNSZ_RESCIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_RESCIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar dados da forma de pagamento do' )
aAdd( aHlpPor, 'contrato' )

PutHelp( "PNSZ_FPGTO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_FPGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de solicitação' )

PutHelp( "PNSZ_DTSOLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTSOLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o número do pedido' )

PutHelp( "PNSZ_NUMPED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMPED" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código do tipo de marca' )

PutHelp( "PNSZ_CTIPMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CTIPMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição do tipo de marca' )

PutHelp( "PNSZ_DTIPMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTIPMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da justificativa' )
aAdd( aHlpPor, 'para priorização' )

PutHelp( "PNSZ_JUSTPR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_JUSTPR" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o nome da marca.' )

PutHelp( "PNSZ_NOMEMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NOMEMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a descrição da situação da marca' )
aAdd( aHlpPor, 'para emissão no relatório' )

PutHelp( "PNSZ_SITREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SITREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data da situação da marca para' )
aAdd( aHlpPor, 'emissão no relatório' )

PutHelp( "PNSZ_DTSITU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTSITU" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código da situação da marca.' )

PutHelp( "PNSZ_CSITMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CSITMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da situação de' )
aAdd( aHlpPor, 'marca.' )

PutHelp( "PNSZ_DSITMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DSITMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a imagem da logomarca' )

PutHelp( "PNSZ_BITMAP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_BITMAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código da natureza da marca' )

PutHelp( "PNSZ_CNATMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CNATMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da natureza de' )
aAdd( aHlpPor, 'marca.' )

PutHelp( "PNSZ_DNATMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DNATMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da especificação.' )

PutHelp( "PNSZ_ESPECI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ESPECI" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de prorrogação' )

PutHelp( "PNSZ_DTPROR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTPROR" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a sigla do responsável.' )

PutHelp( "PNSZ_SIGRES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_SIGRES" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código do responsável.' )

PutHelp( "PNSZ_CODRES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CODRES" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o nome do responsável da' )
aAdd( aHlpPor, 'licitação.' )

PutHelp( "PNSZ_NOMRES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NOMRES" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de emissão da licitação' )

PutHelp( "PNSZ_DTEMIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTEMIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de certame (disputa).' )

PutHelp( "PNSZ_DTCERT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTCERT" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o número da licitação.' )

PutHelp( "PNSZ_NUMLIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMLIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o número do contrato da' )
aAdd( aHlpPor, 'licitação.' )

PutHelp( "PNSZ_NUMCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_NUMCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data da licitação.' )

PutHelp( "PNSZ_DTLICI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTLICI" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código da moeda de licitação.' )

PutHelp( "PNSZ_CMOLIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMOLIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o símbolo da moeda de licitação.' )

PutHelp( "PNSZ_DMOLIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMOLIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o valor de importâncias' )
aAdd( aHlpPor, 'consignadas no orçamento para atender ao' )
aAdd( aHlpPor, 'pagamento da ordem do contrato.' )

PutHelp( "PNSZ_VLDOTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_VLDOTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código da modalidade da' )
aAdd( aHlpPor, 'licitação.' )

PutHelp( "PNSZ_CMODLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CMODLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da modalidade da' )
aAdd( aHlpPor, 'licitação.' )

PutHelp( "PNSZ_DMODLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DMODLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código do critério de' )
aAdd( aHlpPor, 'julgamento.' )

PutHelp( "PNSZ_CCRIJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CCRIJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição do critério de' )
aAdd( aHlpPor, 'julgamento.' )

PutHelp( "PNSZ_DCRIJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCRIJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a data de previsão de conclusão' )
aAdd( aHlpPor, 'da licitação.' )

PutHelp( "PNSZ_DTCONC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTCONC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de sociedade (simples,' )
aAdd( aHlpPor, 'limitada, anônima, etc.)' )

PutHelp( "PNSZ_CTPSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CTPSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a descrição do tipo de sociedade' )

PutHelp( "PNSZ_DTPSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DTPSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica as denominações anteriores da' )
aAdd( aHlpPor, 'empresa' )

PutHelp( "PNSZ_DENOM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DENOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número do alvará' )

PutHelp( "PNSZ_ALVARA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ALVARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a classificação nacional de' )
aAdd( aHlpPor, 'atividade econômica da empresa' )

PutHelp( "PNSZ_CNAE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CNAE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o endereço de logradouro' )

PutHelp( "PNSZ_LOGRAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_LOGRAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número do endereço de' )
aAdd( aHlpPor, 'logradouro' )

PutHelp( "PNSZ_LOGNUM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_LOGNUM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o complemento do endereço de' )
aAdd( aHlpPor, 'logradouro' )

PutHelp( "PNSZ_COMPLE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_COMPLE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o nome do bairro do logradouro' )

PutHelp( "PNSZ_BAIRRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_BAIRRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do endereço postal' )

PutHelp( "PNSZ_CEP   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CEP" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a observação resumida' )

PutHelp( "PNSZ_ULTCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ULTCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se há alterações posteriores' )
aAdd( aHlpPor, '(1=Sim;2=Não)' )

PutHelp( "PNSZ_ALTPOS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_ALTPOS" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o detalhamento das alterações' )

PutHelp( "PNSZ_DESALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DESALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a finalidade, foco, objetivo da' )
aAdd( aHlpPor, 'empresa.' )

PutHelp( "PNSZ_OBJSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_OBJSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Houve oposição?' )

PutHelp( "PNSZ_OPOSIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_OPOSIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do correspondente' )
aAdd( aHlpPor, 'relacionado ao processo de tipo de' )
aAdd( aHlpPor, 'assunto Consultivo, Contratos e' )
aAdd( aHlpPor, 'Procurações' )

PutHelp( "PNSZ_CCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_CCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar a loja do correspondente' )
aAdd( aHlpPor, 'relacionado ao processo de tipo de' )
aAdd( aHlpPor, 'assunto Consultivo, Contratos e' )
aAdd( aHlpPor, 'Procurações' )

PutHelp( "PNSZ_LCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_LCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o nome do correspondente' )
aAdd( aHlpPor, 'relacionado ao processo de tipo de' )
aAdd( aHlpPor, 'assunto Consultivo, Contratos e' )
aAdd( aHlpPor, 'Procurações' )

PutHelp( "PNSZ_DCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NSZ_DCORRE" )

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
