#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118F
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118F( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118F", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118F" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118F" )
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
			MsgStop( "Atualização não Realizada.", "JUR118F" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118F" )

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

aAdd( aSX2, {'NW0',cPath,'NW0'+cEmpr,'TIME SHEET FATURAMENTO','TIME SHEET FACTURACION','INVOICING TIME SHEET',0,'C','','','N','NW0_FILIAL+NW0_CTS+NW0_CWO+NW0_CFATUR+NW0_CESCR+NW0_PRECNF+NW0_SITUAC+NW0_CODUSR','C','C',77} )
aAdd( aSX2, {'NW1',cPath,'NW1'+cEmpr,'TIME SHEET ENVOLVIDOS','TIME SHEET INVOLUCRADOS','INVOLVED TIME SHEET',0,'C','','','N','NW1_FILIAL+NW1_CTS+NW1_CCONTR','C','C',77} )
aAdd( aSX2, {'NW2',cPath,'NW2'+cEmpr,'Junção Contratos','Junta Contratos','Merge of Contracts',0,'C','','','N','NW2_FILIAL+NW2_COD','C','C',77} )
aAdd( aSX2, {'NW3',cPath,'NW3'+cEmpr,'Contratos Vinculados','Contratos Vinculados','Associated Contracts',0,'C','','','N','NW3_FILIAL+NW3_CJCONT+NW3_CCONTR','C','C',77} )
aAdd( aSX2, {'NW4',cPath,'NW4'+cEmpr,'Lancamento Tabelado Fatu','Registro Controldo Fact','Invoice Fixed Entry',0,'C','','','N','NW4_FILIAL+NW4_CLTAB+NW4_CWO+NW4_CFATUR+NW4_CESCR+NW4_PRECNF+NW4_SITUAC+NW4_CODUSR','C','C',77} )
aAdd( aSX2, {'NW5',cPath,'NW5'+cEmpr,'Índice','Indice','Index',0,'C','','','S','NW5_FILIAL+NW5_COD','C','C',76} )
aAdd( aSX2, {'NW6',cPath,'NW6'+cEmpr,'Valores do Índice','Valores de Indice','Index Values',0,'C','','','S','NW6_FILIAL+NW6_COD','C','C',76} )
aAdd( aSX2, {'NW7',cPath,'NW7'+cEmpr,'Forma de Correção','Forma de correccion','Indexation Mode',0,'C','','','S','NW7_FILIAL+NW7_COD','C','C',76} )
aAdd( aSX2, {'NW8',cPath,'NW8'+cEmpr,'Valores Atualizáveis','Valores actualizables','Values to Update',0,'C','','','S','NW8_FILIAL+NW8_CTABEL+NW8_CCAMPO','C','C',76} )
aAdd( aSX2, {'NW9',cPath,'NW9'+cEmpr,'Feriados Regionais','Feriados Regionales','Regional Holidays',0,'C','','','N','NW9_FILIAL+NW9_COD','C','C',77} )
aAdd( aSX2, {'NWA',cPath,'NWA'+cEmpr,'Contato x Especialidade','Contacto x Especialidad','Contact x Speciality',0,'C','','','N','NWA_FILIAL+NWA_CCONT+NWA_CESPEC','C','C',76} )
aAdd( aSX2, {'NWB',cPath,'NWB'+cEmpr,'Extrato Garantia','Extrato Garantia','Warranty Balance',0,'C','','','S','NWB_FILIAL+NWB_CAJURI+NWB_ORDEM','C','C',76} )
aAdd( aSX2, {'NWC',cPath,'NWC'+cEmpr,'Exito Faturamento','Exito Facturacion','Invoicing Success',0,'C','','','N','NWC_FILIAL+NWC_CEXITO+NWC_CWO+NWC_CFATUR+NWC_CESCR+NWC_PRECNF+NWC_SITUAC+NWC_CANC+NWC_CODUSR','C','C',77} )
aAdd( aSX2, {'NWD',cPath,'NWD'+cEmpr,'Fatura Adicional Faturamento','Factura Adicional Facturacion','Addit.Invoice rel.to Invoicing',0,'C','','','N','NWD_FILIAL+NWD_CFTADC+NWD_CWO+NWD_CFATUR+NWD_CESCR+NWD_PRECNF+NWD_SITUAC+NWD_CANC+NWD_CODUSR','C','C',77} )
aAdd( aSX2, {'NWE',cPath,'NWE'+cEmpr,'Fixo Faturamento','Fijo Facturacion','Invoicing Fixed',0,'C','','','N','NWE_FILIAL+NWE_CFIXO+NWE_CWO+NWE_CFATUR+NWE_CESCR+NWE_PRECNF+NWE_SITUAC+NWE_CANC+NWE_CODUSR','C','C',76} )
aAdd( aSX2, {'NWF',cPath,'NWF'+cEmpr,'Controle de Adiantamentos','Control de Adelanto','Advance Control',0,'C','','','N','NWF_FILIAL+NWF_COD','C','C',77} )
aAdd( aSX2, {'NWG',cPath,'NWG'+cEmpr,'LISTA DE IMPRESSAO FOLLOW-UP','LISTA DE IMPRESION FOLLOW-UP','FOLLOW-UP PRINT LIST',0,'C','','','N','NWG_FILIAL+NWG_CAJURI+NWG_CODFOL','C','C',76} )
aAdd( aSX2, {'NWL',cPath,'NWL'+cEmpr,'CONDIÇÃO ÊXITO','CONDICION EXITO','SUCCESS CONDITION',0,'C','','','N','NWL_FILIAL+NWL_COD','C','C',77} )
aAdd( aSX2, {'NWM',cPath,'NWM'+cEmpr,'LANÇAMENTO TABELADO EM LOTE','ASIENTO CONTROLADO EN LOTE','ENTRY LISTED IN LOT',0,'C','','','N','NWM_FILIAL+NWM_COD','C','C',77} )
aAdd( aSX2, {'NWN',cPath,'NWN'+cEmpr,'CASOS VINCULADOS AO LANC TAB','CASOS VINCUL. AL ASIENTO CONTR','CASES LINKED TO LISTED ENTRY',0,'C','','','N','NWN_FILIAL+NWN_CLOTE+NWN_CCASO','C','C',77} )
aAdd( aSX2, {'NWO',cPath,'NWO'+cEmpr,'RESTRIÇÃO USUÁRIO CLIENTE','RESTRICCION USUARIO CLIENTE','CUSTOMER USER RESTRICTION',0,'C','','','N','NWO_FILIAL+NWO_CCONF+NWO_CCLIEN+NWO_CLOJA','C','C',76} )
aAdd( aSX2, {'NWP',cPath,'NWP'+cEmpr,'Restrição X Acesso Rotinas','Restriccion vs. acceso rutinas','Restriction X Routine Acess',0,'C','','','N','','C','C',76} )
aAdd( aSX2, {'NWQ',cPath,'NWQ'+cEmpr,'PUBLICACOES KURIER','PUBLICACIONES KURIER','KURIER PUBLICATIONS',0,'C','','','S','NWQ_FILIAL+NWQ_CAJURI','C','C',76} )
aAdd( aSX2, {'NWR',cPath,'NWR'+cEmpr,'PROCESSOS KURIER','PROCESOS KURIER','KURIER PROCESSES',0,'C','','','S','NWR_FILIAL+NWR_CAJURI','C','C',76} )
aAdd( aSX2, {'NWS',cPath,'NWS'+cEmpr,'Periodicidade de Juros','Periodicidad de Intereses','Interest Periodicity',0,'C','','','S','NWS_FILIAL+NWS_CFCORR+STR(NWS_PERCEN)+DTOS(NWS_DTINI)','C','C',76} )
aAdd( aSX2, {'NWT',cPath,'NWT'+cEmpr,'LOG INTEGRACAO JURIDICA','LOG INTEGRACION JURIDICA','LEGAL INTEGRATION LOG',0,'C','','','S','NWT_FILIAL+NWT_COD+DTOS(NWT_DATA)+NWT_HORA','C','C',76} )
aAdd( aSX2, {'NWU',cPath,'NWU'+cEmpr,'CONCESSOES','CONCESIONES','CONCESSIONS',0,'C','','','S','NWU_FILIAL+NWU_COD','C','C',76} )
aAdd( aSX2, {'NWV',cPath,'NWV'+cEmpr,'Gênero','Genero','Type',0,'C','','','S','NWV_FILIAL+NWV_COD','C','C',76} )
aAdd( aSX2, {'NWW',cPath,'NWW'+cEmpr,'Gênero x Usuário','Genero vs usuario','Type x User',0,'C','','','S','NWW_FILIAL+NWW_COD','C','C',76} )
aAdd( aSX2, {'NWX',cPath,'NWX'+cEmpr,'Espécie','Especie','Class',0,'C','','','S','NWX_FILIAL+NWX_COD','C','C',76} )
aAdd( aSX2, {'NWY',cPath,'NWY'+cEmpr,'Area de Abrangencia','Area de Cobertura','Area of Range',0,'C','','','S','NWY_FILIAL+NWY_COD','C','C',76} )
aAdd( aSX2, {'NWZ',cPath,'NWZ'+cEmpr,'RESUMO WO DE DESPESAS','RESUMEN WO DE GASTOS','EXPENSES WO SUMMARY',0,'C','','','S','','C','C',77} )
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


aAdd( aSX3, {{'NW0',.T.},{'01',.T.},{'NW0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del  Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'02',.T.},{'NW0_CTS',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Cod t-sheet',.T.},{'Cod t-sheet',.T.},{'TS Code',.T.},{'Codigo time-sheet',.T.},{'Codigo time-sheet',.T.},{'Time Sheet Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'03',.T.},{'NW0_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Stiuacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Conferencia;2=Faturado;3=WO;4=Temporario',.T.},{'1=Verificacion;2=Facturado;3=WO;4=Temporario',.T.},{'1=Checking;2=Invoiced;3=WO;4=Temporary',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'04',.T.},{'NW0_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Pre-Fact',.T.},{'PF Inv Code',.T.},{'Codigo da Pre-Fatura Conf',.T.},{'Codigo de Pre-Factu Conf',.T.},{'Conf Pro Forma Invoice Cd',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'05',.T.},{'NW0_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod Fatura',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Codigo da Fatura',.T.},{'Codigo de Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'06',.T.},{'NW0_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Escrit',.T.},{'Cod Ofic',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'07',.T.},{'NW0_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Codigo do WO',.T.},{'Codigo de WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'08',.T.},{'NW0_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'09',.T.},{'NW0_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Codigo do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'10',.T.},{'NW0_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Valor da Cotacao 1',.T.},{'Valor de Cotizacion 1',.T.},{'Value of Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'11',.T.},{'NW0_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Valor da Cotacao 2',.T.},{'Valor de Cotizacion 2',.T.},{'Value of Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'12',.T.},{'NW0_DATATS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data TS',.T.},{'Fecha TS',.T.},{'TS Date',.T.},{'Data do Time-Sheet',.T.},{'Fecha del Time-Sheet',.T.},{'Time Sheet Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'13',.T.},{'NW0_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Rev',.T.},{'Sig Part Rev',.T.},{'Rev Part Acc',.T.},{'Sigla do Part Revisor',.T.},{'Sigla del Part Revisor',.T.},{'Reviewer Part Accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_SIGLA2' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_SIGLA2")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'14',.T.},{'NW0_CPART2',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Part Rev',.T.},{'Cod Part Rev',.T.},{'Rev Part Cd',.T.},{'Codigo participante revis',.T.},{'Codigo participante revis',.T.},{'Reviewed Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_CPART2' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_CPART2")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'15',.T.},{'NW0_DPART2',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part Re',.T.},{'Nomb Part R',.T.},{'Re Part Name',.T.},{'Nome participante revisad',.T.},{'Nombre participante revis',.T.},{'Reviewed Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_DPART2' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_DPART2")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'16',.T.},{'NW0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'17',.T.},{'NW0_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'18',.T.},{'NW0_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'19',.T.},{'NW0_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'20',.T.},{'NW0_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'21',.T.},{'NW0_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Lan',.T.},{'Sig Part Reg',.T.},{'Ent Part Acc',.T.},{'Sigla do Part Lanc',.T.},{'Sigla del Part Registrado',.T.},{'Entry Part Accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_SIGLA1' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_SIGLA1")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'22',.T.},{'NW0_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part Lan',.T.},{'Cód Part Reg',.T.},{'Ent Part Cod',.T.},{'Código participante lanç',.T.},{'Codigo participante reg.',.T.},{'Entry participant code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'23',.T.},{'NW0_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part La',.T.},{'Nomb Part Rg',.T.},{'Entry part n',.T.},{'Nome participante lanc',.T.},{'Nombre participante reg.',.T.},{'Entry participant name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_DPART1' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_DPART1")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'24',.T.},{'NW0_TEMPOL',.T.},{'N',.T.},{12,.T.},{8,.T.},{'Hora F Lanç',.T.},{'Hora Fr Reg.',.T.},{'Ent Split Ho',.T.},{'Hora fracionada lançada',.T.},{'Hora fraccionada Registr.',.T.},{'Entered split hour',.T.},{'@E 999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'25',.T.},{'NW0_TEMPOR',.T.},{'N',.T.},{12,.T.},{8,.T.},{'Hora F Rev',.T.},{'Hora Fr Rev.',.T.},{'Rev Split Ho',.T.},{'Hora fracionada revisada',.T.},{'Hora fraccionada Registr.',.T.},{'Reviewed split hour',.T.},{'@E 999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'26',.T.},{'NW0_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda TH',.T.},{'Cod Moneda T',.T.},{'FT Curr Cd',.T.},{'Código da moeda tab hon',.T.},{'Cod. de la moneda tab hon',.T.},{'Fee table currency code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'27',.T.},{'NW0_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símb Moeda H',.T.},{'Simb Mon. H',.T.},{'F. Curr.Sym.',.T.},{'Símbolo moeda honorários',.T.},{'Simbolo moneda honorarios',.T.},{'Fee currency symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW0DESC(' + DUPLAS  + 'NW0_DMOEDA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW0DESC("NW0_DMOEDA")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW0',.T.},{'28',.T.},{'NW0_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'Valor Hora fracionada rev',.T.},{'Valor Hora fraccionada re',.T.},{'Rev split hour value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'01',.T.},{'NW1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'02',.T.},{'NW1_CTS',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Cod TSheet',.T.},{'Cod TSheet',.T.},{'TSheet Code',.T.},{'Codigo do Time-Sheet',.T.},{'Codigo de Time-Sheet',.T.},{'Time Sheet Code',.T.},{'',.T.},{"ExistChav('NW1',FwFldGet('NW1_CTS')+FwFldGet('NW1_CCONTR'),1).AND.ExistCpo('NUE',FwFldGet('NW1_CTS'),1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NW1_CTS')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'03',.T.},{'NW1_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod contrato',.T.},{'Cod contrato',.T.},{'Contract Cd',.T.},{'Codigo do contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistChav('NW1',FwFldGet('NW1_CTS')+FwFldGet('NW1_CCONTR'),1).And.JU056VLCON('NW1DETAIL', 'NW1_CCONTR')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0NW1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NW1_CCONTR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'04',.T.},{'NW1_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc contrat',.T.},{'Desc contrat',.T.},{'Contract Des',.T.},{'Descricao do contrato',.T.},{'Descripcion de Contrato',.T.},{'Contract Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!Inclui,JA144DESCS(' + DUPLAS  + 'NW1_DCONTR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NW1_DCONTR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'05',.T.},{'NW1_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!Inclui,JA144DESCS(' + DUPLAS  + 'NW1_CCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NW1_CCLIEN")',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'06',.T.},{'NW1_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo da loja',.T.},{'Codigo de Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!Inclui,JA144DESCS(' + DUPLAS  + 'NW1_CLOJA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NW1_CLOJA")',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'07',.T.},{'NW1_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!Inclui,JA144DESCS(' + DUPLAS  + 'NW1_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NW1_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW1',.T.},{'08',.T.},{'NW1_PERC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'% Rateio',.T.},{'%Prorrateo',.T.},{'Apportion. %',.T.},{'% Rateio',.T.},{'% Prorrateo',.T.},{'Apportionment %',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NW1_PERC')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'01',.T.},{'NW2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Brach',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'02',.T.},{'NW2_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW2","NW2_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'03',.T.},{'NW2_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'04',.T.},{'NW2_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Junção',.T.},{'Tipo Juncion',.T.},{'Junction Tp',.T.},{'Tipo Da Junção',.T.},{'Tipo de Juncion',.T.},{'Junction Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Normal;2=Litisconsorcio;3=Multipayer',.T.},{'1=Normal;2=Litisconsorcio;3=Multipayer',.T.},{'1=Regular;2=Joinder;3=Multipayer',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'05',.T.},{'NW2_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grupo',.T.},{'Cod Grupo',.T.},{'Group Code',.T.},{'Código do Grupo',.T.},{'Codigo del Grupo',.T.},{'Group Code',.T.},{'',.T.},{'J56SA1NW2V().OR.VAZIO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'06',.T.},{'NW2_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Grp.Desc.',.T.},{'Descricao do Grupo',.T.},{'Descripcion del Grupo',.T.},{'Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'ACY' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'ACY' + DUPLAS  + ')+NW2->NW2_CGRUPO,' + DUPLAS  + 'ACY_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY",1,XFILIAL("ACY")+NW2->NW2_CGRUPO,"ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'07',.T.},{'NW2_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cl Principal',.T.},{'Cl Principal',.T.},{'MainCustomer',.T.},{'Cliente Principal',.T.},{'Cliente Principal',.T.},{'Main Customer',.T.},{'@!',.T.},{'J56SA1NW2V().OR.VAZIO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'08',.T.},{'NW2_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'J56SA1NW2V().OR.VAZIO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'09',.T.},{'NW2_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome cliente',.T.},{'Nombr client',.T.},{'Custom.Name',.T.},{'Nome do cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NW2->NW2_CCLIEN+NW2_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NW2->NW2_CCLIEN+NW2_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'10',.T.},{'NW2_CCONSU',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Contr.Suger.',.T.},{'Contr.Suger.',.T.},{'SuggstContrc',.T.},{'Contrato Sugerido',.T.},{'Contrato Sugerido',.T.},{'Suggested Contract',.T.},{'',.T.},{"((ExistCpo('NT0',M->NW2_CCONSU,1).AND.JA56VCONSU().AND.JA56SGCONT(M->NW2_CCONSU))).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0NW2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA056VLDVC("NW2_CCONSU")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'11',.T.},{'NW2_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Prefat',.T.},{'Moneda FacPr',.T.},{'PreInvCurrnc',.T.},{'Moeda da Pré-fatura',.T.},{'Moneda de la factura Prev',.T.},{'Prr Invoice Currency',.T.},{'',.T.},{"(ExistCpo('CTO',M->NW2_CMOE,1).AND.(JAVLDCAMPO('NW2MASTER', 'NW2_CMOE', 'CTO', 'CTO_BLOQ', '2' ))).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'12',.T.},{'NW2_DMOE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curr.Desc.',.T.},{'Descricao Moeda',.T.},{'Descripcion Moneda',.T.},{'Currency Descript.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NW2->NW2_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NW2->NW2_CMOE,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'13',.T.},{'NW2_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Código Escritorio',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('NS7',M->NW2_CESCR,1).AND.JAVLDCAMPO('NW2MASTER','NW2_CESCR','NS7','NS7_EMITEF','1'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'14',.T.},{'NW2_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nombre Ofic',.T.},{'Office Name',.T.},{'Nome Escritorio',.T.},{'Nombre Oficina',.T.},{'Office Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NW2->NW2_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NS7",1,XFILIAL("NS7")+NW2->NW2_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'15',.T.},{'NW2_CRELAT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Relat',.T.},{'Cod Informe',.T.},{'Report Code',.T.},{'Código Relatorio',.T.},{'Codigo Informe',.T.},{'Report Code',.T.},{'',.T.},{"(ExistCpo('NRJ',M->NW2_CRELAT,1).AND.(JAVLDCAMPO('NW2MASTER','NW2_CRELAT','NRJ','NRJ_ATIVO', '1'))).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NRJ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'16',.T.},{'NW2_DRELAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Relat',.T.},{'Desc Informe',.T.},{'Rep.Desc.',.T.},{'Descricao Relatorio',.T.},{'Descripcion Informe',.T.},{'Report Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NW2->NW2_CRELAT,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRJ",1,XFILIAL("NRJ")+NW2->NW2_CRELAT,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'17',.T.},{'NW2_FPAGTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma Pagto',.T.},{'Forma Pago',.T.},{'Paym.Mode',.T.},{'Forma Pagamento',.T.},{'Forma Pago',.T.},{'Payment Mode',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito;2=Boleto',.T.},{'1=Deposito;2=Boleto',.T.},{'1=Deposit;2=Paym.Slip',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'18',.T.},{'NW2_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código Banco',.T.},{'Codigo Banco',.T.},{'Bank Code',.T.},{'Código Do Banco',.T.},{'Codigo del Banco',.T.},{'Bank Code',.T.},{'@!',.T.},{"ExistCpo('SA6',M->NW2_CBANCO,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SA6JUR',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'19',.T.},{'NW2_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código Ag',.T.},{'Codigo Ag',.T.},{'Branch Code',.T.},{'Código Agência',.T.},{'Codigo Agencia',.T.},{'Branch Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'20',.T.},{'NW2_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código Conta',.T.},{'Cod. Cuenta',.T.},{'Account Code',.T.},{'Código Conta Corrente',.T.},{'Codigo Cuenta Corriente',.T.},{'Checking Account Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'21',.T.},{'NW2_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome do Banco',.T.},{'Nombre del Banco',.T.},{'Bank Name',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NW2->NW2_CBANCO+NW2->NW2_CAGENC,' + DUPLAS  + 'A6_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA6",1,XFILIAL("SA6")+NW2->NW2_CBANCO+NW2->NW2_CAGENC,"A6_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'22',.T.},{'NW2_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agência',.T.},{'Nomb Agencia',.T.},{'Branch Name',.T.},{'Nome Da Agência',.T.},{'Nombre de la Agencia',.T.},{'Branch Name',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NW2->NW2_CBANCO+NW2->NW2_CAGENC,' + DUPLAS  + 'A6_NOMEAGE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'23',.T.},{'NW2_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi PreF',.T.},{'Cód Idi PreF',.T.},{'PreInvLangCd',.T.},{'Código Idioma Pre-Fatura',.T.},{'Código Idioma Pre-Fatura',.T.},{'Pre-Invoice Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NW2_CIDIO,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'24',.T.},{'NW2_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idi PreF',.T.},{'Des Idi PreF',.T.},{'Des Lg PreI',.T.},{'Desc Idioma Pre-Fatura',.T.},{'Desc Idioma Pre-Fatura',.T.},{'Desc Lang  Pre Invoice',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NW2->NW2_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'25',.T.},{'NW2_CIDIO2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi Cart',.T.},{'Cod Idi Cart',.T.},{'Let.Lan.Cd.',.T.},{'Código Idioma Carta',.T.},{'Codigo Idioma Carta',.T.},{'Letter Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NW2_CIDIO2,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'26',.T.},{'NW2_DIDIO2',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idi Cart',.T.},{'Des Idi Cart',.T.},{'Let.Lang.Des',.T.},{'Desc Idioma Carta',.T.},{'Desc Idioma Carta',.T.},{"Letter's Language Desc.",.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NW2->NW2_CIDIO2,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'27',.T.},{'NW2_CCDPGT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Cnd Pgto',.T.},{'Cod Cnd Pago',.T.},{'Paym Ter Cd',.T.},{'Cód Condição Pagto',.T.},{'Cod Condicion Pago',.T.},{'Payment Term Code',.T.},{'',.T.},{"ExistCpo('SE4',M->NW2_CCDPGT,1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'28',.T.},{'NW2_DCDPGT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Des Cnd Pgto',.T.},{'Des Cnd Pago',.T.},{'Pay.M.Desc',.T.},{'Descricao Condicao Pagto',.T.},{'Desc. Condicion Pago',.T.},{'Payment Mode Descrip.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SE4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SE4' + DUPLAS  + ')+NW2->NW2_CCDPGT,' + DUPLAS  + 'E4_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SE4",1,XFILIAL("SE4")+NW2->NW2_CCDPGT,"E4_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'29',.T.},{'NW2_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contato',.T.},{'Cod Contacto',.T.},{'Contact Code',.T.},{'Código do Contato',.T.},{'Codigo del Contacto',.T.},{'Contact Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SU5NW2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'30',.T.},{'NW2_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nomb Contac',.T.},{'Cont.Name',.T.},{'Nome do Contato',.T.},{'Nombre del Contacto',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NW2->NW2_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SU5",1,XFILIAL("SU5")+NW2->NW2_CCONT,"U5_CONTAT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'31',.T.},{'NW2_CTIPOF',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tp Fat',.T.},{'Cód Tp Fact',.T.},{'Inv.Tp.Code',.T.},{'Codigo Tipo de Fatura',.T.},{'Código Tipo de Factura',.T.},{'Type of Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR9',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"Vazio().OR.ExistCpo('NR9',M->NW2_CTIPOF,1)",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'32',.T.},{'NW2_DTIPOF',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tp Fat',.T.},{'Desc Tp Fact',.T.},{'Inv.Tp.Desc.',.T.},{'Descricao Tipo de Fatura',.T.},{'Descripción tipo Factura',.T.},{'Type of Invoice Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL(' + DUPLAS  + 'NR9' + DUPLAS  + ',' + DUPLAS  + 'NR9_DESC' + DUPLAS  + ',XFILIAL(' + DUPLAS  + 'NR9' + DUPLAS  + ')+NW2->NW2_CTIPOF,1),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NR9","NR9_DESC",XFILIAL("NR9")+NW2->NW2_CTIPOF,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'33',.T.},{'NW2_DIAEMI',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Máx Emi',.T.},{'Dia Mx.Em.F.',.T.},{'Iss.Max. Day',.T.},{'Dia Máximo Emissão Fatura',.T.},{'Dia maximo emision factur',.T.},{'Invoice Issue Max. Day',.T.},{'@E 99',.T.},{'M->NW2_DIAEMI >= 0 .AND. M->NW2_DIAEMI <= 31',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'34',.T.},{'NW2_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Revis',.T.},{'Sigla Revis',.T.},{'Reviewer Acr',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Reviewer Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NW2_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NW2_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NT0->NT0_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NW2->NW2_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'35',.T.},{'NW2_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Revisor',.T.},{'Cod Revisor',.T.},{'Reviewer Cod',.T.},{'Código do Revisor',.T.},{'Codigo del Revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'36',.T.},{'NW2_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome revisor',.T.},{'Nombre Rev',.T.},{'Reviewer Nam',.T.},{'Nome do revisor',.T.},{'Nombre del Revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NW2->NW2_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NW2->NW2_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'37',.T.},{'NW2_DISCAS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Discr caso',.T.},{'Det. caso',.T.},{'Discr case',.T.},{'Discrimina casos na fatur',.T.},{'Detalla casos en factur.',.T.},{'Discriminate cases in inv',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW2',.T.},{'38',.T.},{'NW2_TITFAT',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Fatu',.T.},{'Titulo Fact.',.T.},{'Invoic. Bill',.T.},{'Título de faturamento',.T.},{'Titulo de facturacion',.T.},{'Invoicing Bill',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->NW2_DISCAS=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW3',.T.},{'01',.T.},{'NW3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW3',.T.},{'02',.T.},{'NW3_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Junção',.T.},{'Cod Compil',.T.},{'Grouping Cd.',.T.},{'Codigo Juncao Contratos',.T.},{'Codigo Compil.Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IIF(IsInCallStack('JURA096'), .F., .T.)",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW3',.T.},{'03',.T.},{'NW3_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cód Contrato',.T.},{'Contract Cd.',.T.},{'Codigo Contrato',.T.},{'Codigo Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'ExistChav(' + DUPLAS  + 'NW3' + DUPLAS  + ',M->NW3_CCONTR,2).AND.ExistCpo(' + SIMPLES + 'NT0' + SIMPLES + ',M->NW3_CCONTR,1).AND.JU056VG(' + SIMPLES + 'NW3DETAIL' + SIMPLES + ',' + SIMPLES + 'NW3_CCONTR' + SIMPLES + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0NW3',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IIF(IsInCallStack('JURA096'), .F., .T.)",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW3',.T.},{'04',.T.},{'NW3_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contrat',.T.},{'Nombre Contr',.T.},{'Contr. Name',.T.},{'Nome do Contrato',.T.},{'Nombre del Contrato',.T.},{'Contract Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NW3->NW3_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IIF(IsInCallStack('JURA096'), .F., .T.)",.T.},{'Posicione("NT0",1,xFilial("NT0")+NW3->NW3_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'01',.T.},{'NW4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'02',.T.},{'NW4_CLTAB',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Lanc Tab',.T.},{'Cod Reg Cont',.T.},{'Fix.Ent.Cd.',.T.},{'Cod Lancamento Tabelado',.T.},{'Cod Registro Control.',.T.},{'Fixed Entry Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'03',.T.},{'NW4_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Conferencia;2=Faturado;3=WO;4=Temporario',.T.},{'1=Verificacion;2=Facturado;3=WO;4=Temporario',.T.},{'1=Checking;2=Invoiced;3=WO;4=Temporary',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'04',.T.},{'NW4_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Pre-fat Conf',.T.},{'Pre-fact Ver',.T.},{'Chec. PF Inv',.T.},{'Pre-fatura de Conferencia',.T.},{'Pre-factura de Verificaci',.T.},{'Checking Pro Forma Inv.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'05',.T.},{'NW4_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Fatura',.T.},{'Factura',.T.},{'Invoice',.T.},{'Numero Da Fatura',.T.},{'Numero de Factura',.T.},{'Invoice Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'06',.T.},{'NW4_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Escrit',.T.},{'Oficina',.T.},{'Firm',.T.},{'Codigo do Escritorio',.T.},{'Codigo de Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'07',.T.},{'NW4_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Codigo do Wo',.T.},{'Codigo de WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'08',.T.},{'NW4_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'09',.T.},{'NW4_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Codigo do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'10',.T.},{'NW4_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'11',.T.},{'NW4_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'12',.T.},{'NW4_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Lancto',.T.},{'Fecha Reg.',.T.},{'Entry Date',.T.},{'Data do Lancamento',.T.},{'Fecha del Registro',.T.},{'Entry Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DATA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DATA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'13',.T.},{'NW4_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'14',.T.},{'NW4_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'15',.T.},{'NW4_DCLIEN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clie',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'16',.T.},{'NW4_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'17',.T.},{'NW4_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do caso',.T.},{'Titulo del caso',.T.},{'Case Title',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'18',.T.},{'NW4_CTPSRV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cod Tp Serv',.T.},{'Cod Tp Serv',.T.},{'Serv Tp Code',.T.},{'Codigo tipo de servico',.T.},{'Codigo tipo de servicio',.T.},{'Service Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_CTPSRV' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_CTPSRV")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'19',.T.},{'NW4_DTPSRV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Tp Serv',.T.},{'Desc Tp Serv',.T.},{'Serv Tp Desc',.T.},{'Descricao tipo servico',.T.},{'Descripcion tipo servicio',.T.},{'Service Type Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DTPSRV' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DTPSRV")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'20',.T.},{'NW4_CMOEDH',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed H',.T.},{'Cod Moneda H',.T.},{'F Cur Code',.T.},{'Código moeda honorários',.T.},{'Codigo moneda honorarios',.T.},{'Fee Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'21',.T.},{'NW4_DMOEDH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moeda H',.T.},{'Simb Mon. H',.T.},{'Fee Cur Symb',.T.},{'Simblol moeda honorarios',.T.},{'Simb moneda honor.',.T.},{'Fee Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DMOEDH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DMOEDH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'22',.T.},{'NW4_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Honor',.T.},{'Valor Honor',.T.},{'Fee Value',.T.},{'Valor de honorários',.T.},{'Valor de honorarios',.T.},{'Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'23',.T.},{'NW4_CMOEDT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda T',.T.},{'Cod Mon T',.T.},{'Fee Cur Code',.T.},{'Codigo moeda da Taxa',.T.},{'Codigo moneda de tasa',.T.},{'Fee Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_CMOEDT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_CMOEDT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'24',.T.},{'NW4_DMOEDT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moeda T',.T.},{'Simb Mon T',.T.},{'Fee Cur Symb',.T.},{'Simbolo moeda da Taxa',.T.},{'Simbolo moneda de Tasa',.T.},{'Fee Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DMOEDT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DMOEDT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'25',.T.},{'NW4_VALORT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Taxa',.T.},{'Valor Tasa',.T.},{'Fee Value',.T.},{'Valor da Taxa do servico',.T.},{'Valor de tasa de servicio',.T.},{'Service Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC("NW4_VALORT"),0)',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_VALORT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'26',.T.},{'NW4_DTCONC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Conclusão',.T.},{'Fch.Conclus.',.T.},{'ConclusionDt',.T.},{'Data Conclusão',.T.},{'Fecha Conclusion',.T.},{'Conclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'27',.T.},{'NW4_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Lan',.T.},{'Sig Part Reg',.T.},{'Ent Part Acc',.T.},{'Sigla do Participante Lan',.T.},{'Sigla del Participante Re',.T.},{'Entry Part Accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_SIGLA1")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'28',.T.},{'NW4_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part La',.T.},{'Nomb Part Rg',.T.},{'Entry part n',.T.},{'Nome Participante Lanc',.T.},{'Nombre Participante Reg.',.T.},{'Entry participant name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANW4DESC(' + DUPLAS  + 'NW4_DPART1' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANW4DESC("NW4_DPART1")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW4',.T.},{'29',.T.},{'NW4_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod. Part.',.T.},{'Part Code',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW5',.T.},{'01',.T.},{'NW5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW5',.T.},{'02',.T.},{'NW5_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do índice',.T.},{'Codigo del indice',.T.},{'Index Code',.T.},{'',.T.},{"ExistChav('NW5',M->NW5_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW5","NW5_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW5',.T.},{'03',.T.},{'NW5_DESC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do índice',.T.},{'Descripcion del indice',.T.},{'Index description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW5',.T.},{'04',.T.},{'NW5_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do índice',.T.},{'Tipo del indice',.T.},{'Type of index',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Diário;2=Mensal',.T.},{'1=Diario;2=Mensual',.T.},{'1=Daily, 2=Monthly',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW5',.T.},{'05',.T.},{'NW5_ATUTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Atualiza Tab',.T.},{'Act Tabla',.T.},{'Update Tab',.T.},{'Atualiza tabela inteira',.T.},{'Actualiza tabla entera',.T.},{'Whole Talbe Updating',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'01',.T.},{'NW6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del  Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'02',.T.},{'NW6_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do valor do índice',.T.},{'Codigo valor del indice',.T.},{'Index Value Code',.T.},{'',.T.},{"ExistChav('NW6',M->NW6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW6","NW6_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'03',.T.},{'NW6_CINDIC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód índice',.T.},{'Cod indice',.T.},{'Index cd',.T.},{'Código do índice',.T.},{'Codigo del indice',.T.},{'Index Code',.T.},{'',.T.},{"ExistCpo('NW5',M->NW6_CINDIC,1).AND.If(!Empty(M->NW6_DTINDI),ExistChav('NW6',M->NW6_CINDIC+DTOS(M->NW6_DTINDI),3),.T.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW5',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'04',.T.},{'NW6_DINDIC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc índice',.T.},{'Desc indice',.T.},{'Index Desc.',.T.},{'Descrição do índice',.T.},{'Descripcion del indice',.T.},{'Index Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NW5',1,xFilial('NW5')+NW6->NW6_CINDIC,'NW5_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NW5',1,xFilial('NW5')+NW6->NW6_CINDIC,'NW5_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'05',.T.},{'NW6_VALOR',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor do índice',.T.},{'Valor del indice',.T.},{'Index Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'06',.T.},{'NW6_DTINDI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Índice',.T.},{'Fch. Indice',.T.},{'Indext Date',.T.},{'Data do índice',.T.},{'Fecha del indice',.T.},{'Index Date',.T.},{'',.T.},{"ExistChav('NW6',M->NW6_CINDIC+DTOS(M->NW6_DTINDI),3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'07',.T.},{'NW6_DTLANC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Lançament',.T.},{'Fch Asiento',.T.},{'Entry Date',.T.},{'Data do lançamento',.T.},{'Fecha del asiento',.T.},{'Entry Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW6',.T.},{'08',.T.},{'NW6_PVALOR',.T.},{'C',.T.},{21,.T.},{0,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor do índice',.T.},{'Valor del indice',.T.},{'Index Value',.T.},{'',.T.},{'JA060VLR()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW7',.T.},{'01',.T.},{'NW7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW7',.T.},{'02',.T.},{'NW7_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código forma de correção',.T.},{'Codigo forma de correcc',.T.},{'Adjust.Code',.T.},{'',.T.},{"ExistChav('NW7',M->NW7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW7","NW7_COD")',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW7',.T.},{'03',.T.},{'NW7_DESC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição forma correção',.T.},{'Descripcion forma correcc',.T.},{'Adjust.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW7',.T.},{'04',.T.},{'NW7_FORMUL',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Formula',.T.},{'Formula',.T.},{'Formula',.T.},{'Formula forma de correcao',.T.},{'Formula forma de correcci',.T.},{'Adjust.Formula',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW7',.T.},{'05',.T.},{'NW7_VISIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Visível?',.T.},{'Visible',.T.},{'Visible?',.T.},{'Visível?',.T.},{'Visible',.T.},{'Visible?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=SÍ;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'01',.T.},{'NW8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'02',.T.},{'NW8_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código valor atualizável',.T.},{'Codigo valor actualizable',.T.},{'Update Value Code',.T.},{'',.T.},{"ExistChav('NW8',M->NW8_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW8","NW8_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'03',.T.},{'NW8_CTABEL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tabela',.T.},{'Cod Tabla',.T.},{'Table Code',.T.},{'Código da tabela',.T.},{'Codigo de la tabla',.T.},{'Table Code',.T.},{'@!',.T.},{"EXISTCPO( 'SX2',M->NW8_CTABEL,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SX2PAD',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'04',.T.},{'NW8_DTABEL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tabela',.T.},{'Des Tabla',.T.},{'Table Desc.',.T.},{'Descrição da tabela',.T.},{'Descripcion de la tabla',.T.},{'Table Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NW8->NW8_CTABEL,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SX2",1,NW8->NW8_CTABEL,"X2_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'05',.T.},{'NW8_CFORMA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód. Forma',.T.},{'Cod. Forma',.T.},{'Method Cd',.T.},{'Código Forma Correção',.T.},{'Codigo Forma Correccion',.T.},{'Correction Method Code',.T.},{'@!',.T.},{"JurExistSX3(M->NW8_CFORMA,.T.).AND.JURVALCT(M->NW8_CFORMA,'NW8_CTABEL')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3I',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'06',.T.},{'NW8_DFORMA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc. Forma',.T.},{'Desc. Forma',.T.},{'Method Desc',.T.},{'Descrição Forma Correção',.T.},{'Descripcion Forma Correc.',.T.},{'Correction Method Descrip',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf( !Inclui, Posicione( 'SX3', 2, NW8->NW8_CFORMA, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NW8->NW8_CFORMA, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'07',.T.},{'NW8_CCAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Campo',.T.},{'Cod Campo',.T.},{'Field Code',.T.},{'Código do campo',.T.},{'Codigo del campo',.T.},{'Field Code',.T.},{'@!',.T.},{"JurExistSX3(M->NW8_CCAMPO ,.T.).AND.JURVALCT(M->NW8_CCAMPO,'NW8_CTABEL').AND.EXISTCHAV('NW8',M->NW8_CTABEL+M->NW8_CCAMPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3G',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'08',.T.},{'NW8_DCAMPO',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des Campo',.T.},{'Des Campo',.T.},{'Field Desc.',.T.},{'Descrição do campo',.T.},{'Descripcion del campo',.T.},{'Field Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CCAMPO, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NW8->NW8_CCAMPO, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'09',.T.},{'NW8_CDATA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód C. Data',.T.},{'Cód C. Fecha',.T.},{'Field Dt Cd',.T.},{'Código do campo de data',.T.},{'Codigo del campo de fecha',.T.},{'Date Field Code',.T.},{'@!',.T.},{"JurExistSX3(M->NW8_CDATA ,.T.).AND.JURVALCT(M->NW8_CDATA,'NW8_CTABEL')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3H',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'10',.T.},{'NW8_DDATA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des C. Data',.T.},{'Des C. Fecha',.T.},{'Field Dt Des',.T.},{'Descrição campo de data',.T.},{'Descripc. campo de fecha',.T.},{'Date Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CDATA, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_CDATA, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'11',.T.},{'NW8_CCMPAT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód C. Atual',.T.},{'Cid C Actual',.T.},{'Curr.Fld.Cd.',.T.},{'Código campo atualizado',.T.},{'Codigo campo actualizado',.T.},{'Updated Field Code',.T.},{'@!',.T.},{"JurExistSX3(M->NW8_CCMPAT ,.T.).AND.JURVALCT(M->NW8_CCMPAT,'NW8_CTABEL')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3G',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'12',.T.},{'NW8_DCMPAT',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des C. Atual',.T.},{'Des C Actual',.T.},{'Up.Fld.Desc.',.T.},{'Descrição camp atualizado',.T.},{'Descripcion camp actualiz',.T.},{'Updated Field Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf( !Inclui, Posicione( 'SX3', 2, NW8->NW8_CCMPAT, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NW8->NW8_CCMPAT, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'13',.T.},{'NW8_DJUROS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Data Juros',.T.},{'Fecha Juros',.T.},{'Inter Data',.T.},{'Tipo de data do juros',.T.},{'Tipo fecha de intereses',.T.},{'Interest Date Type',.T.},{'',.T.},{"Pertence('1234')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Distribuicao;2=Entrada;3=Valor;4=Juros',.T.},{'1=Distribucion;2=Entrada;3=Valor;4=Intereses',.T.},{'1=Distribution;2=Inflow;3=Value;4=Interests',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'14',.T.},{'NW8_CDATAJ',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Dt Juros',.T.},{'Cod Fch Inte',.T.},{'Int.Dt.Code',.T.},{'Código campo data juros',.T.},{'Cod campo fecha intereses',.T.},{'Interest Date Field Code',.T.},{'@!',.T.},{"(JurExistSX3(M->NW8_CDATAJ ,.T.).AND.JURVALCT(M->NW8_CDATAJ,'NW8_CTABEL').AND.JA002VTipo('NW8_CDATAJ','D')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3H',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NW8_DJUROS == '4'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'15',.T.},{'NW8_DDATAJ',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des Dt Juros',.T.},{'Des Fch Inte',.T.},{'Int.Dt.Desc.',.T.},{'Descr campo data juros',.T.},{'Descr cpo fecha intereses',.T.},{'Interest Date Field Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CDATAJ, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_CDATAJ, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'16',.T.},{'NW8_CDATAU',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Data Últ Atu',.T.},{'Fecha Últ At',.T.},{'Lst.Up.Date',.T.},{'Campo data últ atualizaçã',.T.},{'Campo fecha ult actualiz.',.T.},{'Last Update Date Field',.T.},{'@!',.T.},{"(JurExistSX3(M->NW8_CDATAU ,.T.).AND.JURVALCT(M->NW8_CDATAU,'NW8_CTABEL')).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3H',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'17',.T.},{'NW8_DDATAU',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des Últ Atu',.T.},{'Des Ult Act.',.T.},{'Lst.Up.Desc.',.T.},{'Desc data últ atualização',.T.},{'Desc fecha ult actualizac',.T.},{'Last Update Date Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CDATAU, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_CDATAU, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'18',.T.},{'NW8_CMULTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód. Multa',.T.},{'Cod. Multa',.T.},{'Tic Cd',.T.},{'Código do campo de multa',.T.},{'Codigo del campo de multa',.T.},{'Ticket field code',.T.},{'@!',.T.},{"(JurExistSX3(M->NW8_CMULTA ,.T.).AND.JURVALCT(M->NW8_CMULTA,'NW8_CTABEL')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3I',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'19',.T.},{'NW8_DMULTA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Des. Multa',.T.},{'Des. Multa',.T.},{'Tic. Desc',.T.},{'Desc campo multa',.T.},{'Desc campo multa',.T.},{'Ticket field description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CMULTA, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_CMULTA, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'20',.T.},{'NW8_CDTMUL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Dt Multa',.T.},{'Cod Fc Multa',.T.},{'Fine Dt Cd',.T.},{'Código Campo Data Multa',.T.},{'Codigo Campo Fecha Multa',.T.},{'Fine Date Field Code',.T.},{'@!',.T.},{"(JurExistSX3(M->NW8_CDTMUL,.T.).AND.JURVALCT(M->NW8_CDATAU,'NW8_CTABEL')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3H',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'21',.T.},{'NW8_DDTMUL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Dt Multa',.T.},{'Des Fc Multa',.T.},{'Fine Dt Des',.T.},{'Descrição campo dt multa',.T.},{'Descripcion campo Fch mul',.T.},{'Fine dt field description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CDTMUL, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_CDTMUL, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'22',.T.},{'NW8_MULATU',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód M. Atual',.T.},{'Cod M. Act.',.T.},{'Upd F. Cd.',.T.},{'Código Multa Atualizada',.T.},{'Codigo Multa Actualizada',.T.},{'Updated Fine Code',.T.},{'@!',.T.},{"(JurExistSX3(M->NW8_MULATU,.T.).AND.JURVALCT(M->NW8_MULATU,'NW8_CTABEL')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3G',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'23',.T.},{'NW8_DMULAT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Des. M Atual',.T.},{'Des. M Actua',.T.},{'Cur M Des',.T.},{'Campo Descrição M Atual',.T.},{'Campo Descripc. M Actual',.T.},{'Current M Descr Field',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_MULATU, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NW8->NW8_MULATU, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'24',.T.},{'NW8_CCORRM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Valor Correc',.T.},{'Valor Correc',.T.},{'Correc Value',.T.},{'Campo valor correção',.T.},{'Campo valor correccion',.T.},{'Correction value field',.T.},{'',.T.},{"(JurExistSX3(M->NW8_CCORRM,.T.).AND.JURVALCT(M->NW8_CCORRM,'NW8_CTABEL')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3G',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'25',.T.},{'NW8_DCORRM',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Desc Vlr Cor',.T.},{'Desc Val Cor',.T.},{'Cor Vl Desc',.T.},{'Descrição campo correção',.T.},{'Descripcion campo correc.',.T.},{'Correction field descript',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CCORRM, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NW8->NW8_CCORRM, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'26',.T.},{'NW8_CJUROS',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Valor Juros',.T.},{'Valor Inter.',.T.},{'Interest Val',.T.},{'Campo valor juros',.T.},{'Campo valor intereses',.T.},{'Interest value field',.T.},{'',.T.},{"(JurExistSX3(M->NW8_CJUROS,.T.).AND.JURVALCT(M->NW8_CJUROS,'NW8_CTABEL')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3G',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'27',.T.},{'NW8_DVJURO',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Desc Vlr Jur',.T.},{'Desc Val Jur',.T.},{'Int Vl Desc',.T.},{'Descrição campo valor jur',.T.},{'Descripc. campo valor jur',.T.},{'Inter value field descrip',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NW8->NW8_CJUROS, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NW8->NW8_CJUROS, 'X3_TITULO' )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'28',.T.},{'NW8_CTOTOR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Total Or',.T.},{'Cod Total Or',.T.},{'Or Total Cd',.T.},{'Código Total Origem',.T.},{'Codigo Total Origen',.T.},{'Origin Total Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'29',.T.},{'NW8_DTOTOR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Total Or',.T.},{'Des Total Or',.T.},{'Or Total Des',.T.},{'Descrição Total Origem',.T.},{'Descripcion Total Origen',.T.},{'Origin Total Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'30',.T.},{'NW8_CTOTAT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Total At',.T.},{'Cod Total Ac',.T.},{'Cur Total Cd',.T.},{'Código Total Atual',.T.},{'Codigo Total Actual',.T.},{'Current Total Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW8',.T.},{'31',.T.},{'NW8_DTOTAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Total At',.T.},{'Des Total Ac',.T.},{'Curr Total D',.T.},{'Descrição Total Atual',.T.},{'Descripcion Total Actual',.T.},{'Current Total Descritpion',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'01',.T.},{'NW9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'02',.T.},{'NW9_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Feriado',.T.},{'Codigo del Feriado',.T.},{'Holiday Code',.T.},{'',.T.},{"ExistChav('NW9',M->NW9_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NW9","NW9_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'03',.T.},{'NW9_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Feriado',.T.},{'Descripcion del Feriado',.T.},{'Holiday Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'04',.T.},{'NW9_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data do Feriado',.T.},{'Fecha del Feriado',.T.},{'Holiday Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'05',.T.},{'NW9_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit.',.T.},{'Cod Ofic.',.T.},{'Firm Code',.T.},{'Código Escritório',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"vazio().or.(EXISTCPO( 'NS7',M->NW9_CESCR,1).and.ExistChav('NW9',DTOS(M->NW9_DATA)+M->NW9_CESCR,2))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NW9',.T.},{'06',.T.},{'NW9_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit.',.T.},{'Nomb Ofic.',.T.},{'Firm Name',.T.},{'Nome do escritório',.T.},{'Nombre de la oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,POSICIONE('NS7',1,XFILIAL('NS7')+NW9->NW9_CESCR,'NS7_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NW9->NW9_CESCR,'NS7_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWA',.T.},{'01',.T.},{'NWA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWA',.T.},{'02',.T.},{'NWA_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contato',.T.},{'Cod Contacto',.T.},{'Cont.Code',.T.},{'Código do Contato',.T.},{'Codigo del Contacto',.T.},{'Contact Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWA',.T.},{'03',.T.},{'NWA_CESPEC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Esp',.T.},{'Cod Esp',.T.},{'Spec.Code',.T.},{'Código da Especialidade',.T.},{'Codigo de Especialidad',.T.},{'Spec.Code',.T.},{'',.T.},{"ExistCpo( 'NQB',M->NWA_CESPEC,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQB',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWA',.T.},{'04',.T.},{'NWA_DESPEC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Esp',.T.},{'Desc Esp',.T.},{'Sepc.Desc.',.T.},{'Descrição  Especialidade',.T.},{'Descripcion  Especialidad',.T.},{'Specialty Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQB' + DUPLAS  + ')+NWA->NWA_CESPEC,' + DUPLAS  + 'NQB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQB",1,xFilial("NQB")+NWA->NWA_CESPEC,"NQB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'01',.T.},{'NWB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Filial',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Filial del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'02',.T.},{'NWB_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Ass Jur',.T.},{'Cod.Tema Jur',.T.},{'Lg.Sub.Code',.T.},{'Codigo Assunto Juridico',.T.},{'Código Tema Jurídico',.T.},{'Legal Sub.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'03',.T.},{'NWB_ORDEM',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'Ordem do Extrato',.T.},{'Órden del Comprobante',.T.},{'Balance Order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'04',.T.},{'NWB_DTINIC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inicial',.T.},{'Fecha Inicio',.T.},{'Initial Date',.T.},{'Data Inicial Lancamento',.T.},{'Fecha Inicial Asiento',.T.},{'Entry Initial Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'05',.T.},{'NWB_DTFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Final',.T.},{'Fecha Fin',.T.},{'Final Date',.T.},{'Data Final Lancamento',.T.},{'Fecha Final Asiento',.T.},{'Entry Final Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'06',.T.},{'NWB_TIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo Lanc.',.T.},{'Tipo Asiento',.T.},{'Tp.Entry',.T.},{'Tipo de Lancamento',.T.},{'Tipo de Asiento',.T.},{'Type of Entry',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'07',.T.},{'NWB_VALOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Lanc.',.T.},{'Valor Asient',.T.},{'Entry Value',.T.},{'Valor Lancamento',.T.},{'Valor del Asiento',.T.},{'Entry Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'08',.T.},{'NWB_VALORA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Atu',.T.},{'Valor Actual',.T.},{'Upd.Value',.T.},{'Valor Atualizado',.T.},{'Valor Actualizado',.T.},{'Updated Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWB',.T.},{'09',.T.},{'NWB_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Garantia/Alvará',.T.},{'Cod. de la Garantia/Autor',.T.},{'Guarantee/Permit Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'01',.T.},{'NWC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'02',.T.},{'NWC_CEXITO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Êxito',.T.},{'Cod Exito',.T.},{'Succ Code',.T.},{'Código Parcela de Êxito',.T.},{'Codigo Cuota de exito',.T.},{'Succ Instalment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'03',.T.},{'NWC_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'04',.T.},{'NWC_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-fat',.T.},{'Cod Fact Pre',.T.},{'PF Inv. Code',.T.},{'Código Da Pré-fatura',.T.},{'Codigo factura previa',.T.},{'Pro Forma Inv. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'05',.T.},{'NWC_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fatura',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Código da Fatura',.T.},{'Codigo de la factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'06',.T.},{'NWC_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Oficina',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'07',.T.},{'NWC_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód WO',.T.},{'Cod WO',.T.},{'Wo Code',.T.},{'Código do WO',.T.},{'Codigo del WO',.T.},{'Wo Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'08',.T.},{'NWC_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'09',.T.},{'NWC_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuário',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Código do Usuário',.T.},{'Codigo del usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'10',.T.},{'NWC_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'11',.T.},{'NWC_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'12',.T.},{'NWC_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'13',.T.},{'NWC_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'14',.T.},{'NWC_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'15',.T.},{'NWC_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo del caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'16',.T.},{'NWC_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'17',.T.},{'NWC_PARC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Número da Parcela',.T.},{'Numero de  la cuota',.T.},{'Installment Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'18',.T.},{'NWC_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Venc',.T.},{'Fecha Venc',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'19',.T.},{'NWC_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd.',.T.},{'Código da Moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'20',.T.},{'NWC_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símb Moeda',.T.},{'Simb Moneda',.T.},{'Currency Sym',.T.},{'Simbolo da Moeda',.T.},{'Simbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWC',.T.},{'21',.T.},{'NWC_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Parc',.T.},{'Valor Cuota',.T.},{'Inst. Value',.T.},{'Valor da Parcela',.T.},{'Valor de la Cuota',.T.},{'Installment Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWCDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWCDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'01',.T.},{'NWD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'02',.T.},{'NWD_CFTADC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Fat Adic',.T.},{'Cod Fact Adi',.T.},{'Add.Inv.Code',.T.},{'Codigo Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Addit.Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'03',.T.},{'NWD_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Conferencia;2=Faturado;3=WO;4=Temporario',.T.},{'1=Verificacion;2=Facturado;3=WO;4=Temporario',.T.},{'1=Checking;2=Invoiced;3=WO;4=Temporary',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'04',.T.},{'NWD_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-fat',.T.},{'Cod Fact Pre',.T.},{'Pre Inv.Code',.T.},{'Codigo Da Pre-fatura',.T.},{'Codigo de la Fact.Previa',.T.},{'Pre Invocie Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'05',.T.},{'NWD_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod Fatura',.T.},{'Cod Factura',.T.},{'Inv.Code',.T.},{'Codigo da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'06',.T.},{'NWD_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Escrit.',.T.},{'Cod. Oficina',.T.},{'Office Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la oficina',.T.},{'Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'07',.T.},{'NWD_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Codigo do WO',.T.},{'Codigo del WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'08',.T.},{'NWD_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Anulada?',.T.},{'Cancelled',.T.},{'Cancelada?',.T.},{'¿Anulada?',.T.},{'Cancelled',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'09',.T.},{'NWD_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Codigo do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'10',.T.},{'NWD_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação Hon',.T.},{'Cotiz Honor.',.T.},{'FeeQuotation',.T.},{'Cotação Honorários',.T.},{'Cotizacion Honorarios',.T.},{'Fee Quotation',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'11',.T.},{'NWD_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação Fat',.T.},{'Cotiz Factur',.T.},{'InvQuotation',.T.},{'Cotação Faturamento',.T.},{'Cotizacion Facturacion',.T.},{'Invoicing Quotation',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'12',.T.},{'NWD_COTAC3',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação Desp',.T.},{'Cotiz Gastos',.T.},{'Exp Quotatio',.T.},{'Cotação Despesas',.T.},{'Cotizacion Gastos',.T.},{'Expense Quotation',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'13',.T.},{'NWD_COTAC4',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação Tabe',.T.},{'Cotiz Estip',.T.},{'Fix Quot',.T.},{'Cotação Tabelado',.T.},{'Cotizacion Estipulada',.T.},{'Fixed Table Quotation',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'14',.T.},{'NWD_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Cust.Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'15',.T.},{'NWD_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Codigo da Loja',.T.},{'Codigo de la Tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'16',.T.},{'NWD_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'17',.T.},{'NWD_PARC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Numero da Parcela',.T.},{'Numero de la cuota',.T.},{'Installm.Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'18',.T.},{'NWD_DTINIH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ini H',.T.},{'Fecha Ini H',.T.},{'Fee Ini.Date',.T.},{'Data Ref Ini Honorarios',.T.},{'Fecha Ref Ini Honorarios',.T.},{'Fee Ini.Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'19',.T.},{'NWD_DTFIMH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim H',.T.},{'Fecha FinH',.T.},{'Fee Fin.Date',.T.},{'Data ref Fim Honorarios',.T.},{'Fecha ref Fin Honorarios',.T.},{'Fee Fin.Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'20',.T.},{'NWD_CMOE1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moed H',.T.},{'Cod Moneda H',.T.},{'Fee Cur.Code',.T.},{'Cod Moeda Honorarios',.T.},{'Cod Moneda Honorarios',.T.},{'Fee Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. },{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T. },{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'21',.T.},{'NWD_DMOE1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moed H',.T.},{'Simb Moned H',.T.},{'Fee Cur.Sym.',.T.},{'Simbolo Moeda Honorarios',.T.},{'Simbolo Moneda Honorarios',.T.},{'Fee Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'22',.T.},{'NWD_VALORH',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor Honor',.T.},{'Valor Honor',.T.},{'Fee Value',.T.},{'Valor de Honorarios',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'23',.T.},{'NWD_DTINID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ini D',.T.},{'Fch Ini Gast',.T.},{'Exp Ini Dt',.T.},{'Data Ref Ini Despesas',.T.},{'Fecha Ref Ini Gastos',.T.},{'Exp Initial Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'24',.T.},{'NWD_DTFIMD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim D',.T.},{'Fch Fin G',.T.},{'Ex. End Dt',.T.},{'Data ref Fim Despesas',.T.},{'Fecha Ref Final Gastos',.T.},{'Expense End Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T. },{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'25',.T.},{'NWD_CMOE2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed D',.T.},{'Cod Mon G',.T.},{'C.Curr.Code',.T.},{'Código Moeda Despesas',.T.},{'Codigo Moneda Gastos',.T.},{'Cost Currency Code',.T.},{'',.T.},{'',.T.},	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'26',.T.},{'NWD_DMOE2',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símb Moed D',.T.},{'Simb Mon G',.T.},{'Exp Cur Symb',.T.},{'Símbolo Moeda Despesas',.T.},{'Simbolo Moneda Gastos',.T.},{'Expense Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"IF(!INCLUI,JANWDDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWDDESCS()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'27',.T.},{'NWD_VALORT',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor Tabe',.T.},{'Valor Estip',.T.},{'Fix Value',.T.},{'Valor Tabelado',.T.},{'Valor Estipulado',.T.},{'Fixed Table Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(65),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWD',.T.},{'28',.T.},{'NWD_VALORD',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Exp. Value',.T.},{'Valor de Despesas',.T.},{'Valor de Gastos',.T.},{'Expenses Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'01',.T.},{'NWE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'02',.T.},{'NWE_CFIXO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod. Fixo',.T.},{'Cod. Fijo',.T.},{'Fixed Code',.T.},{'Codigo Fixo',.T.},{'Codigo Fijo',.T.},{'Fixed Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'03',.T.},{'NWE_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Conferencia;2=Faturado;3=WO',.T.},{'1=Verificacion;2=Facturado;3=WO',.T.},{'1=Checking;2=Invoiced;3=WO',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'04',.T.},{'NWE_PRECNF',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-fat',.T.},{'Cod Pre-fact',.T.},{'PF Inv Code',.T.},{'Codigo Da Pre-fatura',.T.},{'Codigo de Pre-factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'05',.T.},{'NWE_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod Fatura',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Codigo da Fatura',.T.},{'Codigo de Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'06',.T.},{'NWE_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Escrit.',.T.},{'Cod. Ofic.',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'07',.T.},{'NWE_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Codigo do WO',.T.},{'Codigo do WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'08',.T.},{'NWE_CANC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'Cancelada?',.T.},{'¿Cancelada?',.T.},{'Cancelled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'09',.T.},{'NWE_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Codigo do Usuario',.T.},{'Codigo de Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'10',.T.},{'NWE_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'11',.T.},{'NWE_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao do Contrato',.T.},{'Descripcion de Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'12',.T.},{'NWE_PARC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Numero da Parcela',.T.},{'Numero de Cuota',.T.},{'Installment Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'13',.T.},{'NWE_DATAVE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Venc',.T.},{'Fech Venc',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'14',.T.},{'NWE_DATAIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inicial',.T.},{'Fecha Inicia',.T.},{'Start Date',.T.},{'Data ref Inicial',.T.},{'Fecha ref Inicial',.T.},{'Start Reference Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'15',.T.},{'NWE_DATAFI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim',.T.},{'Fecha Fin',.T.},{'End Date',.T.},{'Data Ref Final',.T.},{'Fecha Ref Final',.T.},{'End Reference Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'16',.T.},{'NWE_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Codigo da Moeda',.T.},{'Codigo de Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'CTO' + DUPLAS  + ',FwFldGet(' + DUPLAS  + 'NWE_CMOEDA' + DUPLAS  + '),1).AND.JAVLDCAMPO(' + SIMPLES + 'NWEDETAIL' + SIMPLES + ',' + SIMPLES + 'NWE_CMOEDA' + SIMPLES + ',' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'17',.T.},{'NWE_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moeda',.T.},{'Simb Moneda',.T.},{'Currency Sym',.T.},{'Simbolo da Moeda',.T.},{'Simbolo de Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Posicione("CTO",1,xFilial("CTO")+NWE->NWE_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NWE->NWE_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'18',.T.},{'NWE_VALORB',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'19',.T.},{'NWE_VALORA',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Updated Vl',.T.},{'Valor Atualizado',.T.},{'Valor Actualizado',.T.},{'Updated Value',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'20',.T.},{'NWE_DATAAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Atualiz',.T.},{'Fecha Actual',.T.},{'Update Date',.T.},{'Data da Atualizacao',.T.},{'Fecha de Actualizacion',.T.},{'Update Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JANWEDESCS(),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANWEDESCS()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'21',.T.},{'NWE_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWE',.T.},{'22',.T.},{'NWE_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'01',.T.},{'NWF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'02',.T.},{'NWF_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Controle Adiant',.T.},{'Codigo Control Anticipo',.T.},{'Advance Control Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWF","NWF_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'03',.T.},{'NWF_DATAIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inc',.T.},{'Fecha Inc',.T.},{'Ins.Date',.T.},{'Data Inclusao',.T.},{'Fecha Inclusao',.T.},{'Insertion Date',.T.},{'',.T.},{"JA069VldDt(Fwfldget('NWF_DATAIN'),2) .Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DDATABASE',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'04',.T.},{'NWF_USRINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuario Inc',.T.},{'Usuario Inc',.T.},{'Add. User',.T.},{'Usuario Inclusao',.T.},{'Usuario Inclusion',.T.},{'Add User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'CUSERNAME',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'05',.T.},{'NWF_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod grp cli',.T.},{'Cod grp cli',.T.},{'Cust.G.Code',.T.},{'Codigo grupo de clientes',.T.},{'Codigo grupo de clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{'J069VLDCP("NWF_CGRPCL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'JurIsOpera(3)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'06',.T.},{'NWF_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc grp cli',.T.},{'Desc grp cli',.T.},{'Cust.G.Desc',.T.},{'Descricao grupo clientes',.T.},{'Descripcion grupo cliente',.T.},{'Csutomer group Descript.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NWF->NWF_CGRPCL,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NWF->NWF_CGRPCL,1,"")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'07',.T.},{'NWF_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Cust.Code',.T.},{'Codigo Cliente',.T.},{'Codigo Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'J069VLDCP("NWF_CCLIEN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'08',.T.},{'NWF_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Codigo Loja',.T.},{'Codigo Tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'J069VLDCP("NWF_CLOJA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'09',.T.},{'NWF_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NWF->NWF_CCLIEN+NWF->NWF_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NWF->NWF_CCLIEN+NWF->NWF_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'10',.T.},{'NWF_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Caso',.T.},{'Cód. Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Código del Caso',.T.},{'Case Code',.T.},{'',.T.},{'J069VLDCP("NWF_CCASO")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVENWF',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'11',.T.},{'NWF_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Título del Caso',.T.},{'Case Title',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA069DESC(),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA069DESC()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'12',.T.},{'NWF_CCLIAD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cli Adi',.T.},{'Cód Cli Adi',.T.},{'Adv Cust Cod',.T.},{'Cód Cliente Adiantamento',.T.},{'Cod Cliente Anticipo',.T.},{'Advance Client Code',.T.},{'@!',.T.},{'J069VLDCP("NWF_CCLIAD")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'13',.T.},{'NWF_CLOJAD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja Adi',.T.},{'Cod Tien Ant',.T.},{'Adv Stor Cod',.T.},{'Cód Loja Adiantamento',.T.},{'Cod Tienda Anticipo',.T.},{'Advance Client Code',.T.},{'@!',.T.},{'J069VLDCP("NWF_CLOJAD")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'14',.T.},{'NWF_DCLIAD',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cli Adi',.T.},{'Nomb Cli Ant',.T.},{'Adv C Name',.T.},{'Nome Cliente Adiantamento',.T.},{'Nombre Cliente Anticipo',.T.},{'Advance Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NWF->NWF_CCLIAD+NWF->NWF_CLOJAD,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NWF->NWF_CCLIAD+NWF->NWF_CLOJAD,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'15',.T.},{'NWF_TPADI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Adiant',.T.},{'Tp.Anticipo',.T.},{'Tp.Advan.',.T.},{'Tipo de Adiantamento',.T.},{'Tipo de Anticipo',.T.},{'Type of Advance',.T.},{'',.T.},{"Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Despesas;2=Honorários;3=Ambos',.T.},{'1=Despesas;2=Honorários;3=Ambos',.T.},{'1=Expenses;2=Fees;3=Both',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'16',.T.},{'NWF_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Moeda',.T.},{'Cod. Moneda',.T.},{'Curr.Code',.T.},{'Codigo da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'99',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'CTO' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NWF_CMOE' + DUPLAS  + '),1).AND.JAVLDCAMPO(' + SIMPLES + 'NWFMASTER' + SIMPLES + ',' + SIMPLES + 'NWF_CMOE' + SIMPLES + ',' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'17',.T.},{'NWF_DMOE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Sigla Moeda',.T.},{'Sigla Moneda',.T.},{'Curr.Abbr.',.T.},{'Sigla da Moeda',.T.},{'Sigla de la Moneda',.T.},{'Currency Abbrev.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NWF->NWF_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NWF->NWF_CMOE,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'18',.T.},{'NWF_VALOR',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor Adiantamento',.T.},{'Valor Anticipo',.T.},{'Advance Paym. Value',.T.},{'@E 9,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'19',.T.},{'NWF_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Em Andamento;2=Cancelado',.T.},{'1=En proceso;2=Anuado',.T.},{'1=In Progress;2=Cancelled',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'20',.T.},{'NWF_TITGER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tit.Gerado?',.T.},{'¿Tit.Gener.?',.T.},{'Bill Gener.',.T.},{'Titulo Gerado?',.T.},{'¿Titulo Generado?',.T.},{'Bill Generated',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'21',.T.},{'NWF_TITULO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Num Titulo',.T.},{'Num Titulo',.T.},{'Bill No.',.T.},{'Numero Titulo',.T.},{'Numero Titulo',.T.},{'Bill Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'22',.T.},{'NWF_TITPRV',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Núm Prov.',.T.},{'Num.Provis.',.T.},{'Provisionl#',.T.},{'Número Título Provisório',.T.},{'Número título provisional',.T.},{'Provisional Bond Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'23',.T.},{'NWF_HIST',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'24',.T.},{'NWF_VENCTO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Vencimento',.T.},{'Vencimiento',.T.},{'Expiration',.T.},{'Venc. título provisório',.T.},{'Venc. titulo provisorio',.T.},{'Temp. bill expiration',.T.},{'',.T.},{"JA069VldDt(Fwfldget('NWF_VENCTO'),1) .Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'25',.T.},{'NWF_BANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Banco',.T.},{'Banco',.T.},{'Bank',.T.},{'Banco para adto.',.T.},{'Banco para anticipo',.T.},{'Bank to advance',.T.},{'',.T.},{"ExistCpo('SA6',M->NWF_BANCO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6JUR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'ExistCpo("SA6",,,,,.F.)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'26',.T.},{'NWF_AGENCI',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Agencia',.T.},{'Agencia',.T.},{'Bk.Branch',.T.},{'Agencia do banco',.T.},{'Agencia del banco',.T.},{'Bank Branch',.T.},{'',.T.},{"ExistCpo('SA6',M->NWF_BANCO+M->NWF_AGENCI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'27',.T.},{'NWF_CONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Conta Banco',.T.},{'Conta Banco',.T.},{'Bank Acct.',.T.},{'Conta corrente no banco',.T.},{'Cuenta corriente banco',.T.},{'Bank Check.Account',.T.},{'',.T.},{"ExistCpo('SA6',M->NWF_BANCO+M->NWF_AGENCI+M->NWF_CONTA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Inclui .or. (Empty(M->NWF_TITULO) .AND. M->NWF_TITGER=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWF',.T.},{'28',.T.},{'NWF_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Escrit',.T.},{'Cod Oficina',.T.},{'Office Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Office Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NWF_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J069WESC()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'01',.T.},{'NWG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'02',.T.},{'NWG_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cajuri',.T.},{'Cod As Jurid',.T.},{'Leg.Subj.Cd.',.T.},{'Cajuri',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'03',.T.},{'NWG_CODFOL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod FollowUp',.T.},{'Cod FollowUp',.T.},{'Follow-up Cd',.T.},{'Codigo Follow-Up',.T.},{'Codigo Follow-Up',.T.},{'Follow-up Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'04',.T.},{'NWG_DTFLWP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Follow-Up',.T.},{'Fc Follow-Up',.T.},{'Follow-up Dt',.T.},{'Data Follow-Up',.T.},{'Fecha Follow-Up',.T.},{'Follow-up Date',.T.},{'@D',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'05',.T.},{'NWG_HORA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora',.T.},{'Hora',.T.},{'Hour',.T.},{'Hora do Follow-up',.T.},{'Hora del Follow-up',.T.},{'Follow-up Hour',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'06',.T.},{'NWG_TPCOMP',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Tp Follow-Up',.T.},{'Tp Follow-Up',.T.},{'Tp.Follow-up',.T.},{'Tipo Follow-Up',.T.},{'Tipo Follow-Up',.T.},{'Type of Follow-up',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'07',.T.},{'NWG_STATUS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Resultado',.T.},{'Resultado',.T.},{'Result',.T.},{'Resultado',.T.},{'Resultado',.T.},{'Result',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'08',.T.},{'NWG_NOMRES',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Responsavel',.T.},{'Responsable',.T.},{'Resp.',.T.},{'Responsavel',.T.},{'Responsable',.T.},{'Person Resp.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'09',.T.},{'NWG_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao local trabalho',.T.},{'Descripcion local trabajo',.T.},{'Work place description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'10',.T.},{'NWG_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt.Inclusao',.T.},{'Dt.Inclusao',.T.},{'Add. Dt.',.T.},{'Data da Inclusao',.T.},{'Fecha de la Inclusion',.T.},{'Date of Addition',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'11',.T.},{'NWG_USRINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usr.Inclusao',.T.},{'Usr.Inclus.',.T.},{'Addition Use',.T.},{'Usuario Inclusao',.T.},{'Usuario Inclusion',.T.},{'Addition User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'12',.T.},{'NWG_DTALT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt.Alteracao',.T.},{'Fch Modific.',.T.},{'Change Dt.',.T.},{'Data da Alteracao',.T.},{'Fecha de la Modificacion',.T.},{'Date of Change',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'13',.T.},{'NWG_USRALT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usr.Alter.',.T.},{'Usr.Alter.',.T.},{'Change User',.T.},{'Usuario Alteracao',.T.},{'Usuario Alteracion',.T.},{'Change User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'14',.T.},{'NWG_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod.Cliente',.T.},{'Cod.Cliente',.T.},{'Customer Cd',.T.},{'Codigo Cliente',.T.},{'Codigo Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'15',.T.},{'NWG_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Lj.Cliente',.T.},{'Td.Cliente',.T.},{'Customer St',.T.},{'Loja Cliente',.T.},{'Tienda Cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'16',.T.},{'NWG_NREDUZ',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razao Social',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'17',.T.},{'NWG_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Num.Caso',.T.},{'Num.Caso',.T.},{'Case N.',.T.},{'Numero do Caso',.T.},{'Numero de Caso',.T.},{'Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'18',.T.},{'NWG_TITULO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo',.T.},{'Titulo',.T.},{'Titlle',.T.},{'Titulo do Caso',.T.},{'Titulo de Caso',.T.},{'Case Title',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'19',.T.},{'NWG_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'Processo',.T.},{'Proceso',.T.},{'Process',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWG',.T.},{'20',.T.},{'NWG_DRITO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Rito',.T.},{'Rito',.T.},{'Procedure',.T.},{'Descricao do Rito',.T.},{'Descripcion del Rito',.T.},{'Procedure Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'01',.T.},{'NWL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch of System',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'02',.T.},{'NWL_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWL","NWL_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'03',.T.},{'NWL_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cód cliente',.T.},{'Cust.Code',.T.},{'Código do cliente',.T.},{'Código del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'04',.T.},{'NWL_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Item Code',.T.},{'Código da loja',.T.},{'Codigo de la Tienda',.T.},{'Code of Item',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'05',.T.},{'NWL_DCLIEN',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'06',.T.},{'NWL_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'07',.T.},{'NWL_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Titulo del Caso',.T.},{'Title of Case',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'08',.T.},{'NWL_CONDEX',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cond. Êxito',.T.},{'Cond. Exito',.T.},{'SuccssCondtn',.T.},{'Condição de Êxito',.T.},{'Condicion del Exito',.T.},{'Success Conditions',.T.},{'',.T.},{'Pertence("12345") .And. J070VCondEx()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Faixa de Valor;3=Faixa de Anos (Data de Distribuição);4=Percentual (com Limite de Valor);5=Valor Fechado',.T.},{'1=Porcentaje;2=Rango de Valor;3=Rango de Años (Fecha Distribución);4=Porcentaje (con Limite de Valor);5=Valor Cerrado',.T.},{'1=Percentage;2=Value Range;3=Range of Years (Distribution Date);4=Percentage (with Amount Limit);5=Closed Amount',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'09',.T.},{'NWL_PERCEN',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual de êxito',.T.},{'Porcentaje de exito',.T.},{'Success Percentages',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")<>"5"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'10',.T.},{'NWL_VALINI',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Val Inicial',.T.},{'Val Inicial',.T.},{'Initial Vl',.T.},{'Valor inicial',.T.},{'Valor inicial',.T.},{'Initial Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'11',.T.},{'NWL_VALFIN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Val Final',.T.},{'Val Final',.T.},{'Final Value',.T.},{'Valor Final',.T.},{'Valor Final',.T.},{'Final Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'12',.T.},{'NWL_ANOINI',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Ano Inicial',.T.},{'Ano Inicial',.T.},{'Initial Year',.T.},{'Ano de Inicial',.T.},{'Ano Inicial',.T.},{'Initial Year',.T.},{'@R 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'13',.T.},{'NWL_ANOFIN',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Ano Final',.T.},{'Ano Final',.T.},{'Final Year',.T.},{'Ano Final',.T.},{'Ano Final',.T.},{'Final Year',.T.},{'@R 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="3"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'14',.T.},{'NWL_VALLIM',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Val Limite',.T.},{'Val Limite',.T.},{'Limit Value',.T.},{'Limite de valor',.T.},{'Limite de valor',.T.},{'Limit Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="4"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'15',.T.},{'NWL_DTBASE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data base',.T.},{'Fecha base',.T.},{'Base Date',.T.},{'Data valor fechado',.T.},{'Fecha valor cerrado',.T.},{'Closed value date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="5"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'16',.T.},{'NWL_VALFEC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Val Fechado',.T.},{'Val Cerrado',.T.},{'ClosedAmount',.T.},{'Valor fechado.',.T.},{'Valor cerrado',.T.},{'Closed Amount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="5"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'17',.T.},{'NWL_TPCORR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Correção',.T.},{'Tp Correccio',.T.},{'CorrectnType',.T.},{'Tipo de Correção',.T.},{'Tipo de correccion',.T.},{'Type of Correction',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Não Corrigir;2=Índice',.T.},{'1=No Corregir;2=Índice',.T.},{'1=Do Not Correct;2=Index',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="5"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'18',.T.},{'NWL_CINDIC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Índice',.T.},{'Cod Indice',.T.},{'Index Code',.T.},{'Código do índice',.T.},{'Codigo del indice',.T.},{'Index Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW5',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="5".AND.FwFldGet("NWL_TPCORR") =="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'19',.T.},{'NWL_DINDIC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Indice',.T.},{'Descr.Índice',.T.},{'Ind.Desc.',.T.},{'Descricao do indice',.T.},{'Descripción del Índice',.T.},{'Index Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NW5' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NW5' + DUPLAS  + ')+NWL->NWL_CINDIC,' + DUPLAS  + 'NW5_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NW5",1,xFilial("NW5")+NWL->NWL_CINDIC,"NW5_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWL',.T.},{'20',.T.},{'NWL_VALCOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Val Corrig',.T.},{'Val Corrig',.T.},{'CorrectdValu',.T.},{'Indica o valor corrigido.',.T.},{'Indica el valor corrigid',.T.},{'Displays Corrected Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NWL_CONDEX")=="5".AND.FwFldGet("NWL_TPCORR") =="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'01',.T.},{'NWM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'02',.T.},{'NWM_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Código',.T.},{'Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NWM' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NWM_COD' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NWM","NWM_COD")',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'03',.T.},{'NWM_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grupo',.T.},{'Cód Grupo',.T.},{'Grp.Code',.T.},{'Código do Grupo de Client',.T.},{'Código do Grupo de Client',.T.},{'Cust.Group Code',.T.},{'@!',.T.},{'(Vazio() .Or. ExistCpo( "ACY", FWFLDGET("NWM_CGRUPO"), 1 )) .And. J109ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'04',.T.},{'NWM_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Grp.Desc.',.T.},{'Desc do Grupo de Cliente',.T.},{'Desc del Grupo de Cliente',.T.},{'Cust.Group Desc.',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("ACY", 1, XFILIAL("ACY") + NWM->NWM_CGRUPO, "ACY_DESCRI"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY", 1, XFILIAL("ACY") + NWM->NWM_CGRUPO, "ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'05',.T.},{'NWM_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cód Cliente',.T.},{'Cust.Code',.T.},{'Código Cliente',.T.},{'Código del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'(Vazio() .Or. ExistCpo( "SA1", FWFLDGET("NWM_CCLIEN"), 1 )) .And. J109ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'06',.T.},{'NWM_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Loja',.T.},{'Código Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'(Vazio() .Or. ExistCpo( "SA1", FWFLDGET("NWM_CCLIEN")+FWFLDGET("NWM_CLOJA"), 1 )) .And. J109ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'07',.T.},{'NWM_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Cliente',.T.},{'Desc Cliente',.T.},{'Cust.Desc.',.T.},{'Descrição do Cliente',.T.},{'Descripción del Cliente',.T.},{'Customer Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NWM->NWM_CCLIEN+NWM->NWM_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NWM->NWM_CCLIEN+NWM->NWM_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'08',.T.},{'NWM_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Contr Refere',.T.},{'Contr Refere',.T.},{'Ref.Contr.',.T.},{'Contrato de Referência',.T.},{'Contrato de Referencia',.T.},{'Reference Contract',.T.},{'',.T.},{'(Vazio() .Or. ExistCpo(' + SIMPLES + 'NT0' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NWM_CCONTR' + DUPLAS  + '),1)) .And. J109ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURNT0',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'09',.T.},{'NWM_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Contrat',.T.},{'Desc.Contrat',.T.},{'Contr.Desc.',.T.},{'Descricao do contrato',.T.},{'Descripción del contrato',.T.},{'Contract Descrip.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NWM->NWM_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NWM->NWM_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'10',.T.},{'NWM_QUANT',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Qtd Servicos',.T.},{'Ctd.Servicio',.T.},{'Serv.No.',.T.},{'Quantidade de Servicos',.T.},{'Cantidad de Servicios',.T.},{'Service Number',.T.},{'@E 9999',.T.},{'POSITIVO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'11',.T.},{'NWM_CTPSRV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Tp Serv',.T.},{'Cod Tp Serv',.T.},{'Serv Type Cd',.T.},{'Cód Tp Serviço Tabelado',.T.},{'Cod Tp Servicio Establec.',.T.},{'Fixed Service Type Code',.T.},{'',.T.},{'(ExistCpo("NRD", FWFLDGET("NWM_CTPSRV"), 1) ) .And. J109ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRD',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'12',.T.},{'NWM_DTPSRV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Tp Serv',.T.},{'Desc Tp Serv',.T.},{'Serv Tp Desc',.T.},{'Desc Tp Serviço Tabelado',.T.},{'Desc Tp Servicio Establec',.T.},{'Fixed Service Type Desc',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(! INCLUI, JA027DESCS('NWM_DTPSRV'), '')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA027DESCS('NWM_DTPSRV')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'13',.T.},{'NWM_DESCRI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripción',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'14',.T.},{'NWM_FORMUL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Form Preench',.T.},{'Form Complet',.T.},{'Filling Form',.T.},{'Formula p/ Preenchimento',.T.},{'Formula p/ Completar',.T.},{'Formula f/ Filling',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SM4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("SM4",M->NWM_FORMUL)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'15',.T.},{'NWM_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'Vazio().OR.ExistCpo(' + SIMPLES + 'CTO' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NWM_CMOEDA' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'16',.T.},{'NWM_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, GETADVFVAL(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NWM->NWM_CMOEDA), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL(' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_SIMB' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NWM->NWM_CMOEDA)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'17',.T.},{'NWM_VLBASE',.T.},{'N',.T.},{9,.T.},{2,.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Vl.',.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'18',.T.},{'NWM_DTBASE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Base',.T.},{'Fecha Base',.T.},{'Base Date',.T.},{'Data Base',.T.},{'Fecha Base',.T.},{'Base Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Date()',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'19',.T.},{'NWM_TPCORR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Correção',.T.},{'Tp.Correccio',.T.},{'Adjus.Tp.',.T.},{'Tipo de Correção',.T.},{'Tipo de Corrección',.T.},{'Type of Adjustment',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao Corrigir;2=Indice',.T.},{'1=No Corregir;2=Indice',.T.},{'1=Do Not Correct;2=Index',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'20',.T.},{'NWM_CINDIC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Índice',.T.},{'Cod Indice',.T.},{'Index Code',.T.},{'Código Índice',.T.},{'Codigo Indice',.T.},{'Index Code',.T.},{'',.T.},{'Vazio() .Or. ExistCpo(' + SIMPLES + 'NW5' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NWM_CINDIC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW5',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NWM_TPCORR == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'21',.T.},{'NWM_DINDIC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Índice',.T.},{'Desc Índice',.T.},{'Index Desc.',.T.},{'Descrição do Índice',.T.},{'Descripción del Indice',.T.},{'Index Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW5',1,XFILIAL('NW5')+NWM->NWM_CINDIC,'NW5_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NWM_TPCORR == '2'",.T.},{"Posicione('NW5',1,xFilial('NW5')+NWM->NWM_CINDIC,'NW5_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'22',.T.},{'NWM_VLATUA',.T.},{'N',.T.},{9,.T.},{2,.T.},{'Vl Atua',.T.},{'Vlr.Actualiz',.T.},{'Value updat.',.T.},{'Valor Atualizado',.T.},{'Valor Actualizado',.T.},{'Value updated',.T.},{'@E 999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'23',.T.},{'NWM_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NWM_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NWM_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NWM->NWM_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWM->NWM_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'24',.T.},{'NWM_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cód Part',.T.},{'ParticipCode',.T.},{'Código do Participante',.T.},{'Código del Participante',.T.},{'Code of Participator',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("RD0",FWFLDGET("NWM_CPART"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'25',.T.},{'NWM_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Part',.T.},{'Desc Part',.T.},{'Part.Descrip',.T.},{'Descrição do Participante',.T.},{'Descripción Participante',.T.},{'Participator Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NWM->NWM_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWM->NWM_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'26',.T.},{'NWM_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano Mês Inic',.T.},{'Año Mes Inic',.T.},{'Ini.Mth.Ye',.T.},{'Ano Mês Inicial',.T.},{'Año Mes Inicial',.T.},{'Initial Month Year',.T.},{'@R 9999-99',.T.},{'JVldAnoMes(FwFldGet("NWM_AMINI"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'AnoMes(Date())',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'27',.T.},{'NWM_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano Mês Fim',.T.},{'Año Mes Fina',.T.},{'Fin.Mth.Ye',.T.},{'Ano Mês Final',.T.},{'Ano Mes FInal',.T.},{'Final Month Year',.T.},{'@R 9999-99',.T.},{'JVldAnoMes(FwFldGet("NWM_AMFIM"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'28',.T.},{'NWM_DIAGER',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Dia Geração',.T.},{'Dia Generac',.T.},{'Gen.Day',.T.},{'Dia da Geração',.T.},{'Fecha de Generación',.T.},{'Generation Day',.T.},{'',.T.},{'Vazio() .Or. Val(FwFldGet("NWM_DIAGER")) > 0 .And. Val(FwFldGet("NWM_DIAGER")) <= 31',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'29',.T.},{'NWM_PERCOB',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Period Cobra',.T.},{'Periodo Cobr',.T.},{'Collec.Per.',.T.},{'Periodicidade de Cobrança',.T.},{'Periodicidad de Cobranza',.T.},{'Collect.Period.',.T.},{'',.T.},{'Vazio() .Or.VAl(FwFldGet("NWM_PERCOB")) > 0 .And. VAl(FwFldGet("NWM_PERCOB")) <= 12',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'30',.T.},{'NWM_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla alt',.T.},{'Sigla mod',.T.},{'Acronym Alt',.T.},{'Sigla Part. Alteração',.T.},{'Sigla Part. Modificación',.T.},{'Part. Alteration Acronym',.T.},{'',.T.},{'Vazio().OR.ExistCpo("RD0",FWFLDGET("NWM_SIGLA2"),9)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"Posicione('RD0',1,XFILIAL('RD0')+JurUsuario(__CUSERID),'RD0_SIGLA')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWM->NWM_ALTPAR,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'31',.T.},{'NWM_ALTPAR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Part Altera',.T.},{'Part Altera',.T.},{'Part. Change',.T.},{'Participante alteração',.T.},{'Participante modificación',.T.},{'Participator change',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("RD0",FWFLDGET("NWM_ALTPAR"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JurUsuario(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'32',.T.},{'NWM_ALTPAD',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Part Alt',.T.},{'Des Part Alt',.T.},{'Part.Descrip',.T.},{'Descrição do Participante',.T.},{'Descripción Participante',.T.},{'Participator Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"Posicione('RD0',1,xFilial('RD0')+M->NWM_ALTPAR,'RD0_NOME')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWM->NWM_ALTPAR,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'33',.T.},{'NWM_ALTDT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alteração',.T.},{'Fch.Modifica',.T.},{'Chg.Date',.T.},{'Data Alteração',.T.},{'Fecha Modificación',.T.},{'Changing Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Date()',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'34',.T.},{'NWM_PERCOR',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Period Corre',.T.},{'Period Corre',.T.},{'Adjst.Period',.T.},{'Periodicidade de Correção',.T.},{'Periodicidad Corrección',.T.},{'Adjust.Period.',.T.},{'',.T.},{'Vazio() .Or. VAl(FwFldGet("NWM_PERCOR")) > 0 .And. VAl(FwFldGet("NWM_PERCOR")) <= 12',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NWM_TPCORR == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWM',.T.},{'35',.T.},{'NWM_ALTHR',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hr Alteração',.T.},{'Hr.Modificac',.T.},{'Chg.Hour',.T.},{'Hora Alteração',.T.},{'Hora Modificación',.T.},{'Changing Hour',.T.},{'@R 99:99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Time()',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'01',.T.},{'NWN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'02',.T.},{'NWN_CLOTE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código Lote',.T.},{'Codigo Lote',.T.},{'Lot Code',.T.},{'Código do Lote',.T.},{'Código del Lote',.T.},{'Lot Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'03',.T.},{'NWN_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cód Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Código del Caso',.T.},{'Case Code',.T.},{'',.T.},{"Vazio() .Or.(ExistCpo('NVE',FwFldGet('NWM_CCLIEN')+FwFldGet('NWM_CLOJA')+FwFldGet('NWN_CCASO'),1).AND.J109VCaso(M->NWN_CCASO))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURNVE',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet(' + SIMPLES + 'NWM_CCLIEN' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'NWM_CLOJA' + DUPLAS  + '))',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'04',.T.},{'NWN_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Título del Caso',.T.},{'Case Title',.T.},{'@S60',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,JA96TIT(NWM->NWM_CCLIEN, NWM->NWM_CLOJA, NWN->NWN_CCASO),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA96TIT(NWM->NWM_CCLIEN, NWM->NWM_CLOJA, NWN->NWN_CCASO)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'05',.T.},{'NWN_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod. Part.',.T.},{'Part Code',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("RD0",FWFLDGET("NWN_CPART"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'06',.T.},{'NWN_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'Part Accr.',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participant Accronym',.T.},{'',.T.},{'J109VSIGLA()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NWN->NWN_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWN->NWN_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'07',.T.},{'NWN_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Part',.T.},{'Desc Part',.T.},{'Part Desc',.T.},{'Descrição do Participante',.T.},{'Descrip. del Participante',.T.},{'Participant Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NWN->NWN_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NWN->NWN_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWN',.T.},{'08',.T.},{'NWN_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod.Contrato',.T.},{'Cont.Code',.T.},{'Código do Contrato',.T.},{'Código del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWO',.T.},{'01',.T.},{'NWO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Filial',.T.},{'Branch',.T.},{'Filial',.T.},{'Filial',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWO',.T.},{'02',.T.},{'NWO_CCONF',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Config',.T.},{'Cód Config',.T.},{'Config.Code',.T.},{'Cód Config',.T.},{'Cód Config',.T.},{'Config.Code',.T.},{'',.T.},{"ExistCpo('NVK',M->NWO_CCONF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWO',.T.},{'03',.T.},{'NWO_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Custm.Code',.T.},{'Código do cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1', FWFLDGET('NWO_CCLIEN'),1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWO',.T.},{'04',.T.},{'NWO_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.},{'Loja do Cliente',.T.},{'Tienda del Cliente',.T.},{'Customer Unit',.T.},{'@!',.T.},{"ExistCpo('SA1',FWFLDGET('NWO_CCLIEN')+Alltrim(FWFLDGET('NWO_CLOJA'))).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWO',.T.},{'05',.T.},{'NWO_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Comp.Name',.T.},{'Razão Social do Cliente',.T.},{'Razon Social del Cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA1',1,xFilial('SA1')+NWO->NWO_CCLIEN+NWO->NWO_CLOJA,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NWO->NWO_CCLIEN+NWO->NWO_CLOJA,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'01',.T.},{'NWP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'02',.T.},{'NWP_CCONF',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod Config',.T.},{'Cod Config',.T.},{'Conf.Code',.T.},{'Codigo da configuracao',.T.},{'Código de Configuración',.T.},{'Config.Code',.T.},{'',.T.},{"ExistCpo('NVK',M->NWP_CCONF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'03',.T.},{'NWP_CROT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Rotina',.T.},{'Cód Rutina',.T.},{'Rout.Code',.T.},{'Código da Rotina',.T.},{'Código de la Rutina',.T.},{'Routine Code',.T.},{'',.T.},{'ExistCpo("SX5","JX"+M->NWP_CROT)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JX',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'04',.T.},{'NWP_DROT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Rotina',.T.},{'Nombre rutin',.T.},{'Rotutine Nam',.T.},{'Nome da Rotina',.T.},{'Nombre de la rutina',.T.},{'Routine Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'JX' + DUPLAS  + '+NWP->NWP_CROT,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"JX"+NWP->NWP_CROT,"X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'05',.T.},{'NWP_CVISU',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Visualizar?',.T.},{'¿Visualiza?',.T.},{'View',.T.},{'Visualizar?',.T.},{'¿Visualiza?',.T.},{'View',.T.},{'',.T.},{'Pertence("12").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'06',.T.},{'NWP_CINCLU',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Incluir?',.T.},{'¿Incluye?',.T.},{'Add',.T.},{'Incluir?',.T.},{'¿Incluye?',.T.},{'Add',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'07',.T.},{'NWP_CALTER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Alterar?',.T.},{'¿Altera?',.T.},{'Edit',.T.},{'Alterar?',.T.},{'¿Altera?',.T.},{'Edit',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWP',.T.},{'08',.T.},{'NWP_CEXCLU',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Excluir?',.T.},{'¿Excluye?',.T.},{'Delete',.T.},{'Excluir?',.T.},{'¿Excluye?',.T.},{'Delete',.T.},{'',.T.},{'Pertence("12").Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'01',.T.},{'NWQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'02',.T.},{'NWQ_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Proc',.T.},{'Cod Proc',.T.},{'Proc.Code',.T.},{'Codigo Processo',.T.},{'Codigo proceso',.T.},{'Process Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'03',.T.},{'NWQ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'04',.T.},{'NWQ_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Cliente',.T.},{'Desc Cliente',.T.},{'Customer Des',.T.},{'Descricao Cliente',.T.},{'Descripcion cliente',.T.},{'Customer Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'05',.T.},{'NWQ_PROCO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Num. Proc',.T.},{'Num. Proc',.T.},{'Proc Number',.T.},{'Numero do Processo',.T.},{'Numero del proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'06',.T.},{'NWQ_NUMPRO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Num. Proc',.T.},{'Num. Proc',.T.},{'Proc Number',.T.},{'Numero do Processo',.T.},{'Numero del proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'07',.T.},{'NWQ_DADVOG',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome Advog',.T.},{'Nombre Aboga',.T.},{'Lawyer Name',.T.},{'Nome do Advogado',.T.},{'Nombre del abogado',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'08',.T.},{'NWQ_NOMEPC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Parte C',.T.},{'Nbr Parte C',.T.},{'Opp Name',.T.},{'Nome Parte Contraria',.T.},{'Nombre parte contraria',.T.},{'Opp Party Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'09',.T.},{'NWQ_DADVPC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome AdvogPC',.T.},{'Nombre AbgPC',.T.},{'OppLawyName',.T.},{'Nome Advogado Parte Cont',.T.},{'Nombre Abogado Parte cont',.T.},{'Opp Party Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'10',.T.},{'NWQ_NOMEPI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Parte Contra',.T.},{'Parte Contra',.T.},{'Opp Party',.T.},{'Nome Parte Contraria',.T.},{'Nombre parte contraria',.T.},{'Opposing Party',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'11',.T.},{'NWQ_DTPUBL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Publica',.T.},{'Fecha public',.T.},{'Public. Date',.T.},{'Data Publicacao',.T.},{'Fecha publicacion',.T.},{'Publication Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'12',.T.},{'NWQ_OBSER',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'13',.T.},{'NWQ_TEXTO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Texto Public',.T.},{'Texto Public',.T.},{'Public Text',.T.},{'Texto Publicacao',.T.},{'Texto publicacion',.T.},{'Publication Text',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'14',.T.},{'NWQ_STATUS',.T.},{'N',.T.},{4,.T.},{2,.T.},{'Status',.T.},{'Estatus',.T.},{'Status',.T.},{'Status',.T.},{'Estatus',.T.},{'Status',.T.},{'@E 9.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'15',.T.},{'NWQ_FONTE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Fonte',.T.},{'Fuente',.T.},{'Source',.T.},{'Fonte dos dados',.T.},{'Fuente de datos',.T.},{'Data Source',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'16',.T.},{'NWQ_CODIGO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'17',.T.},{'NWQ_DTALT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Relac',.T.},{'Fecha relaci',.T.},{'Relat. Date',.T.},{'Data Relacionamento',.T.},{'Fecha relacion',.T.},{'Relationship Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWQ',.T.},{'18',.T.},{'NWQ_DTCHEG',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Chegada',.T.},{'Fecha llegad',.T.},{'Arrival Dt',.T.},{'Data Chegada',.T.},{'Fecha llegada',.T.},{'Arrival Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'01',.T.},{'NWR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'02',.T.},{'NWR_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Legal Sub.Cd',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo asunto juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'03',.T.},{'NWR_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Codigo Cliente',.T.},{'Codigo cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'04',.T.},{'NWR_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Cliente',.T.},{'Tienda clien',.T.},{'Client Store',.T.},{'Loja Cliente',.T.},{'Tienda cliente',.T.},{'Client Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'05',.T.},{'NWR_PROCOR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Proc Origem',.T.},{'Proc Origen',.T.},{'Source Proc.',.T.},{'Proc.Origem',.T.},{'Proc.Origen',.T.},{'Source Proc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'06',.T.},{'NWR_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num. Proc',.T.},{'Num. Proc',.T.},{'Proc Number',.T.},{'Numero do Processo',.T.},{'Numero del proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'07',.T.},{'NWR_INSTAN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instancia',.T.},{'Instancia',.T.},{'Instance',.T.},{'Instancia',.T.},{'Instancia',.T.},{'Instance',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'08',.T.},{'NWR_DFORO',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Desc Foro',.T.},{'Desc Jurisdi',.T.},{'Jurisd. Des',.T.},{'Descricao Foro',.T.},{'Descripcion jurisdiccion',.T.},{'Jurisdiction Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'09',.T.},{'NWR_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Cliente',.T.},{'Desc Cliente',.T.},{'Client Desc.',.T.},{'Descricao Cliente',.T.},{'Descripcion Cliente',.T.},{'Client Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'10',.T.},{'NWR_ADVOG',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Advogado',.T.},{'Abogado',.T.},{'Lawyer',.T.},{'Advogado',.T.},{'Abogado',.T.},{'Lawyer',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'11',.T.},{'NWR_ADVPC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Advg Parte',.T.},{'Abog parte',.T.},{'Lawyer Part',.T.},{'Advogado Parte Contraria',.T.},{'Abogado parte contraria',.T.},{'Opposing Party Lawyer',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'12',.T.},{'NWR_PARTIN',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Parte Inter',.T.},{'Parte Inter',.T.},{'Inter Party',.T.},{'Parte Interessada',.T.},{'Parte interesada',.T.},{'Interested Party',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'13',.T.},{'NWR_DTIPAC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Tipo de Acao',.T.},{'Tipo accion',.T.},{'Action Type',.T.},{'Tipo de Acao',.T.},{'Tipo de accion',.T.},{'Action Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'14',.T.},{'NWR_AREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Area',.T.},{'Area',.T.},{'Area',.T.},{'Area',.T.},{'Area',.T.},{'Area',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'15',.T.},{'NWR_CIDADE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWR',.T.},{'16',.T.},{'NWR_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cidade UF',.T.},{'Ciudad E/P/R',.T.},{'City',.T.},{'Cidade UF',.T.},{'Ciudad E/P/R',.T.},{'City',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWS',.T.},{'01',.T.},{'NWS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWS',.T.},{'02',.T.},{'NWS_CFCORR',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Forma C',.T.},{'Cod. Forma C',.T.},{'C Method Cd',.T.},{'Cod. Forma Correcao',.T.},{'Cod. Forma Correccion',.T.},{'Correction Method Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NW7_COD')=='30'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWS',.T.},{'03',.T.},{'NWS_PERCEN',.T.},{'N',.T.},{3,.T.},{0,.T.},{'% de juros',.T.},{'% de inter.',.T.},{'Interest %',.T.},{'% de juros',.T.},{'% de intereses',.T.},{'Interest %',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NW7_COD')=='30'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWS',.T.},{'04',.T.},{'NWS_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inicio',.T.},{'Fecha Inicio',.T.},{'Start Date',.T.},{'Data Inicio',.T.},{'Fecha Inicio',.T.},{'Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NW7_COD')=='30'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWS',.T.},{'05',.T.},{'NWS_DTFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'Data Final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NW7_COD')=='30'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'01',.T.},{'NWT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'02',.T.},{'NWT_COD',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Sequencial',.T.},{'Codigo secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NWT',M->NWT_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'03',.T.},{'NWT_FLAG',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Importado?',.T.},{'¿Importado?',.T.},{'Imported?',.T.},{'XML Importado?',.T.},{'¿XML Importado?',.T.},{'XML Imported?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'04',.T.},{'NWT_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Envio',.T.},{'Fecha envio',.T.},{'Send Dt',.T.},{'Data Envio',.T.},{'Fecha envio',.T.},{'Sending Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'05',.T.},{'NWT_HORA',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hora Envio',.T.},{'Hora Envio',.T.},{'Send Time',.T.},{'Hora Envio',.T.},{'Hora Envio',.T.},{'Sending Time',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'06',.T.},{'NWT_METO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Metodo',.T.},{'Metodo',.T.},{'Method',.T.},{'Metodo',.T.},{'Metodo',.T.},{'Method',.T.},{'',.T.},{"Pertence('1234567')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Processo;2=Despesa;3=Garantia;4=Andamento;5=Follow-Up;6=Valores;7=ContratoCoresponente;',.T.},{'1=Proceso;2=Gasto;3=Garantia;4=Marcha del proceso;5=Follow-Up;6=Valores;7=Contratocorrespondiente;',.T.},{'1=Process;2=Expense;3=Guarantee;4=Progress;5=Follow-Up;6=Values;7=CorrespondentContract;',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'07',.T.},{'NWT_OPER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Operacao',.T.},{'Operacion',.T.},{'Operation',.T.},{'Operacao Executada',.T.},{'Operacion ejecutada',.T.},{'Executed Operation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Inclusao;2=Alteracao;3=Exclusao',.T.},{'1=Inclusion;2=Modificacion;3=Borrado',.T.},{'1=Addition;2=Edition;3=Deletion',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'08',.T.},{'NWT_IDENV',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Id Envio',.T.},{'Id Envio',.T.},{'Id Send',.T.},{'Id Envio',.T.},{'Id Envio',.T.},{'Sending Id',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'09',.T.},{'NWT_IDGER',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Id Gerado',.T.},{'Id Generado',.T.},{'Id Gener',.T.},{'Id Gerado',.T.},{'Id Generado',.T.},{'Generated Id',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'10',.T.},{'NWT_OBS',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Obs.',.T.},{'Obs.',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWT',.T.},{'11',.T.},{'NWT_XML',.T.},{'M',.T.},{10,.T.},{0,.T.},{'XML Envio',.T.},{'XML Envio',.T.},{'Send XML',.T.},{'XML Envio',.T.},{'XML Envio',.T.},{'Sending XML',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'01',.T.},{'NWU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'02',.T.},{'NWU_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Legal Sub.Cd',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo asunto juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NWU_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA100CAJUR()',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'03',.T.},{'NWU_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NWU',M->NWU_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NWU","NWU_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'04',.T.},{'NWU_CGENER',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Genero',.T.},{'Cod. Genero',.T.},{'Gender Code',.T.},{'Codigo genero',.T.},{'Codigo genero',.T.},{'Gender Code',.T.},{'',.T.},{"Vazio() .Or. (ExistCpo('NWV',M->NWU_CGENER,1) .And. JA124GenVal(M->NWU_CGENER))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NWV',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'05',.T.},{'NWU_DGENER',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Genero',.T.},{'Desc Genero',.T.},{'Gender Des',.T.},{'Descricao do genero',.T.},{'Descripcion del genero',.T.},{'Gender Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWV' + SIMPLES + ')+NWU->NWU_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWV' + SIMPLES + ')+NWU->NWU_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'06',.T.},{'NWU_CESPEC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Especie',.T.},{'Cod. Especie',.T.},{'Type Code',.T.},{'Codigo da especie',.T.},{'Codigo de la especie',.T.},{'Type Code',.T.},{'',.T.},{"(ExistCpo('NWX',M-> NWU_CESPEC,1) .And.JA124EspVal(M->NWU_CGENER,M->NWU_CESPEC)) .Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NWX',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'07',.T.},{'NWU_DESPEC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Especie',.T.},{'Desc Especie',.T.},{'Type Desc.',.T.},{'Descricao Especie',.T.},{'Descripcion Especie',.T.},{'Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NWX' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWU->NWU_CESPEC,' + DUPLAS  + 'NWX_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + DUPLAS  + 'NWX' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWU->NWU_CESPEC,' + DUPLAS  + 'NWX_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'08',.T.},{'NWU_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Nome Estado',.T.},{'Nombre Estad',.T.},{'State Name',.T.},{'Nome de Estado',.T.},{'Nombre de Estado',.T.},{'State Name',.T.},{'@!',.T.},{'ExistCpo("SX5","12"+M->NWU_ESTADO) .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'09',.T.},{'NWU_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Municip',.T.},{'Cod. Municip',.T.},{'City Code',.T.},{'Codigo de Municipio',.T.},{'Codigo de Municipio',.T.},{'City Code',.T.},{'',.T.},{'ExistCpo("CC2",M->NWU_ESTADO+M->NWU_CMUNIC).Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NWU',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'10',.T.},{'NWU_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Municip',.T.},{'Desc Municip',.T.},{'City Desc',.T.},{'Descricao Municipio',.T.},{'Descripcion municipio',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE( ' + DUPLAS  + 'CC2' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ') +M->NWU_ESTADO+M->NWU_CMUNIC,' + DUPLAS  + 'CC2_MUN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE( "CC2", 1, XFILIAL("CC2") +NWU->NWU_ESTADO+NWU->NWU_CMUNIC,"CC2_MUN")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'11',.T.},{'NWU_CAREA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Area',.T.},{'Cod. Area',.T.},{'Area Code',.T.},{'Codigo Area',.T.},{'Codigo Area',.T.},{'Area Code',.T.},{'',.T.},{"(ExistCpo('NWY',M->NWU_CAREA ,1) .And.JurVldRest('NWY',M->NWU_CAREA)).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NWY',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'12',.T.},{'NWU_DAREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc. Area',.T.},{'Desc. Area',.T.},{'Area Desc',.T.},{'Descricao Area',.T.},{'Descripcion area',.T.},{'Area Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NWY' + DUPLAS  + ',1, xFilial(' + SIMPLES + 'NWY' + SIMPLES + ')+NWU->NWU_CAREA,' + DUPLAS  + 'NWY_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + DUPLAS  + 'NWY' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWY' + SIMPLES + ')+NWU->NWU_CAREA,' + DUPLAS  + 'NWY_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'13',.T.},{'NWU_NUM',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Numero',.T.},{'Numero',.T.},{'Number',.T.},{'Numero do Contrato',.T.},{'Numero de Contrato',.T.},{'Contract Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'14',.T.},{'NWU_PRAZOT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prazo Outorg',.T.},{'Plazo Otorg',.T.},{'Conc Dead',.T.},{'Prazo Outorga',.T.},{'Plazo Otorga',.T.},{'Concession Deadline',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'15',.T.},{'NWU_TPPRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Prazo',.T.},{'Tipo Plazo',.T.},{'Term Type',.T.},{'Tipo Prazo',.T.},{'Tipo Plazo',.T.},{'Term Type',.T.},{'',.T.},{'PERTENCE("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Anos;2=Meses',.T.},{'1=Anos;2=Meses',.T.},{'1=Years;2=Months',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'16',.T.},{'NWU_PRAZOR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prazo Renov',.T.},{'Plazo Renov',.T.},{'Renew Dead',.T.},{'Prazo Renovacao',.T.},{'Plazo Renovacion',.T.},{'Renewal Deadline',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'17',.T.},{'NWU_PRAZOM',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prazo Minimo',.T.},{'Plazo Minimo',.T.},{'Min Deadline',.T.},{'Prazo Minimo',.T.},{'Plazo Minimo',.T.},{'Minimum Deadline',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'18',.T.},{'NWU_DTINIO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini Out',.T.},{'Fc Ini Out',.T.},{'Conc St Dt',.T.},{'Data de Inicio da Outorga',.T.},{'Fecha Inicio Otorgam.',.T.},{'Concession Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'19',.T.},{'NWU_DTVENO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Venc Out',.T.},{'Fc Venc Out',.T.},{'Conc Exp Dt',.T.},{'Data Vencimento Outorga',.T.},{'Fecha Vto Otorgam.',.T.},{'Consession Expiration Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'20',.T.},{'NWU_DTINIP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini Pro',.T.},{'Fc Ini Pro',.T.},{'Pro St Dt',.T.},{'Data Inicio Protocolo',.T.},{'Fecha Inicio Protocolo',.T.},{'Protocol Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'21',.T.},{'NWU_DTFIMP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Fim Pro',.T.},{'Fc Fin Pro',.T.},{'Pro Final Dt',.T.},{'Data Final Protocolo',.T.},{'Fecha Final Protocolo',.T.},{'Protocol End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'22',.T.},{'NWU_DTRENI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ren Int',.T.},{'Fc Ren Int',.T.},{'Int Ren Dt',.T.},{'Data Renovacao Interna',.T.},{'Fecha Renovacion Interna',.T.},{'Internal Renewal Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'23',.T.},{'NWU_DTPROT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Protocolo',.T.},{'Fc Protocolo',.T.},{'Pro Dt',.T.},{'Data Protocolo',.T.},{'Fecha Protocolo',.T.},{'Protocol Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'24',.T.},{'NWU_DTSTAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Status',.T.},{'Fc Estatus',.T.},{'St Dt',.T.},{'Data Status Ministerio',.T.},{'Fecha Estatus Ministerio',.T.},{'Ministry Status Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'25',.T.},{'NWU_STATUS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Status Minis',.T.},{'Esatus Min',.T.},{'Minist Statu',.T.},{'Status Ministerio',.T.},{'Estatus Ministerio',.T.},{'Ministry Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'26',.T.},{'NWU_DTSTSA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Status Ag',.T.},{'Fc Estatus A',.T.},{'Ag St Dt',.T.},{'Data Status Agencia',.T.},{'Fecha Estatus Agencia',.T.},{'Agency Status Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'27',.T.},{'NWU_STATSA',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Status Agenc',.T.},{'Estatus Ag.',.T.},{'Agency Statu',.T.},{'Status Agencia',.T.},{'Estatus Agencia',.T.},{'Agency Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'28',.T.},{'NWU_DTSTSC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Status CC',.T.},{'Fc Estatus C',.T.},{'CC St Dt',.T.},{'Data Status Casa Civil',.T.},{'Fecha Estatus Casa Civil',.T.},{'General Office Status Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'29',.T.},{'NWU_STATSC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Status Casa',.T.},{'Estatus Casa',.T.},{'GenOff Statu',.T.},{'Status Casa Civil',.T.},{'Estatus Casa Civil',.T.},{'General Office Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'30',.T.},{'NWU_DTSTSG',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Status Co',.T.},{'Fc Estat. Co',.T.},{'Co St Dt',.T.},{'Data Status Congresso',.T.},{'Fecha Estatus Cong',.T.},{'Congress Status Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'31',.T.},{'NWU_STTUSC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Status Congr',.T.},{'Estatus Cong',.T.},{'Cong Status',.T.},{'Status Congresso',.T.},{'Estatus Congreso',.T.},{'Congress Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'32',.T.},{'NWU_CTPOUT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Out',.T.},{'Cod Tipo Oto',.T.},{'Grant Tp.Cd.',.T.},{'Código Tipo Outorga',.T.},{'Codigo Tipo Otorgamiento',.T.},{'Grant Type Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NYI',M->NWU_CTPOUT,1).And.JurVldRest('NYI',M->NWU_CTPOUT))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYI',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWU',.T.},{'33',.T.},{'NWU_DTPOUT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Out',.T.},{'Des Tipo Oto',.T.},{'Grant Tp.Des',.T.},{'Descrição Tipo Outorga',.T.},{'Descr. Tipo Otorgamiento',.T.},{'Grant Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NYI',1,XFILIAL('NYI')+NWU->NWU_CTPOUT,'NYI_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'01',.T.},{'NWV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'02',.T.},{'NWV_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NWV',M->NWV_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWV","NWV_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'03',.T.},{'NWV_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'04',.T.},{'NWV_PRAZO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prazo',.T.},{'Plazo',.T.},{'Term',.T.},{'Prazo do Gênero',.T.},{'Plazo de Genero',.T.},{'Type Term',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'05',.T.},{'NWV_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Prazo',.T.},{'Tipo Plazo',.T.},{'Term Type',.T.},{'Tipo Prazo',.T.},{'Tipo Plazo',.T.},{'Term Type',.T.},{'',.T.},{'PERTENCE("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Anos;2=Meses',.T.},{'1=Anos;2=Meses',.T.},{'1=Years;2=Months',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWV',.T.},{'06',.T.},{'NWV_TIPOG',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Gênero',.T.},{'Tipo Genero',.T.},{'Genre Type',.T.},{'Tipo Gênero',.T.},{'Tipo genero',.T.},{'Genre Type',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Rádio;2=TV',.T.},{'1=Radio;2=TV',.T.},{'1=Radio;2=TV',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWW',.T.},{'01',.T.},{'NWW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWW',.T.},{'02',.T.},{'NWW_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NWW',M->NWW_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWW","NWW_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWW',.T.},{'03',.T.},{'NWW_CGENER',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Gênero',.T.},{'Cod. Genero',.T.},{'Type Code',.T.},{'Cód. Gênero',.T.},{'Cod. Genero',.T.},{'Type Code',.T.},{'',.T.},{"ExistCpo('NWV',M->NWW_CGENER,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWW',.T.},{'04',.T.},{'NWW_CUSUAR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Usuário',.T.},{'Cod. Usuario',.T.},{'User Code',.T.},{'Código do Usuário',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'UsrExist(M->NWW_CUSUAR)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'USR',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWW',.T.},{'05',.T.},{'NWW_DUSUAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Usuário',.T.},{'Desc Usuario',.T.},{'User Desc',.T.},{'Descrição Usuário',.T.},{'Descripcion Usuario',.T.},{'User Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,USRRETNAME(NWW->NWW_CUSUAR),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'UsrRetName(NWW->NWW_CUSUAR)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'01',.T.},{'NWX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'02',.T.},{'NWX_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NWX',M->NWX_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWX","NWX_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'03',.T.},{'NWX_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'04',.T.},{'NWX_CGENER',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Genêro',.T.},{'Cod. Genero',.T.},{'Type Code',.T.},{'Código do Genêro',.T.},{'Codigo del Genero',.T.},{'Type Code',.T.},{'',.T.},{"ExistCpo('NWV',M->NWX_CGENER,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NWVNWX',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'05',.T.},{'NWX_DGENER',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Genêro',.T.},{'Descripcion Genero',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWX->NWX_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWX->NWX_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWX',.T.},{'06',.T.},{'NWX_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{"Pertence('123456').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=UHF;2=VHF;3=OM;4=FM;5=OT;6=OC',.T.},{'1=UHF;2=VHF;3=OM;4=FM;5=OT;6=OC',.T.},{'1=UHF;2=VHF;3=OM;4=FM;5=OT;6=OC',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWY',.T.},{'01',.T.},{'NWY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWY',.T.},{'02',.T.},{'NWY_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NWY',M->NWY_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NWY","NWY_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWY',.T.},{'03',.T.},{'NWY_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWY',.T.},{'04',.T.},{'NWY_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{"Pertence('123').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Local;2=Regional;3=Nacional',.T.},{'1=Local;2=Regional;3=Nacional',.T.},{'1=Local;2=Regional;3=National',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'01',.T.},{'NWZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'02',.T.},{'NWZ_CODWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código WO',.T.},{'Codigo WO',.T.},{'WO Code',.T.},{'Código do WO de Despesas',.T.},{'Codigo del WO de Gastos',.T.},{'Expense WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'03',.T.},{'NWZ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'04',.T.},{'NWZ_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Cliente',.T.},{'Tienda Clien',.T.},{'Customer Sto',.T.},{'Loja do Cliente',.T.},{'Tienda del Cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'05',.T.},{'NWZ_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NVE',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'06',.T.},{'NWZ_CTPDSP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tp Desp',.T.},{'Cod Tp Gasto',.T.},{'Exp Tp Cd',.T.},{'Código do Tipo de Despesa',.T.},{'Codigo del Tipo de Gasto',.T.},{'Expense Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'07',.T.},{'NWZ_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda',.T.},{'Moneda',.T.},{'Currency',.T.},{'Moeda da Despesa',.T.},{'Moneda del Gasto',.T.},{'Expense Currency',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NWZ',.T.},{'08',.T.},{'NWZ_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor WO',.T.},{'Valor WO',.T.},{'WO Value',.T.},{'Valor do WO',.T.},{'Valor de WO',.T.},{'WO Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NW0','1','NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO','Cod t-sheet + Situacao + Cod Pre-Fat + Cod Fatura + Cod Escrit + Cod W','Cod t-sheet + Stiuacion + Cod Pre-Fact + Cod Factura + Cod Ofic + Cod','TS Code + Status + PF Inv Code + Invoice Code + Firm Code + WO Code','S','','','N'} )
aAdd( aSIX, {'NW0','2','NW0_FILIAL+NW0_CTS','Cod t-sheet','Cod t-sheet','TS Code','S','','','N'} )
aAdd( aSIX, {'NW0','3','NW0_FILIAL+NW0_CTS+NW0_SITUAC','Cod t-sheet + Situacao','Cod t-sheet + Stiuacion','TS Code + Status','S','','','N'} )
aAdd( aSIX, {'NW0','4','NW0_FILIAL+NW0_SITUAC+NW0_PRECNF','Situacao + Cod Pre-Fat','Stiuacion + Cod Pre-Fact','Status + PF Inv Code','S','','','N'} )
aAdd( aSIX, {'NW0','5','NW0_FILIAL+NW0_SITUAC+NW0_CFATUR+NW0_CESCR','Situacao + Cod Fatura + Cod Escrit','Stiuacion + Cod Factura + Cod Ofic','Status + Invoice Code + Firm Code','S','','','N'} )
aAdd( aSIX, {'NW0','6','NW0_FILIAL+NW0_SITUAC+NW0_CWO','Situacao + Cod WO','Stiuacion + Cod WO','Status + WO Code','S','','','N'} )
aAdd( aSIX, {'NW0','7','NW0_FILIAL+NW0_SITUAC+NW0_CODUSR+NW0_CANC+NW0_CTS','Situacao + Cod Usuario + Cancelada? + Cod t-sheet','Stiuacion + Cod Usuario + ¿Cancelada? + Cod t-sheet','Status + User Code + Cancelled? + TS Code','S','','','N'} )
aAdd( aSIX, {'NW0','8','NW0_FILIAL+NW0_CWO','Cod WO','Cod WO','WO Code','S','','','N'} )
aAdd( aSIX, {'NW0','9','NW0_FILIAL+NW0_CTS+NW0_CFATUR+NW0_CESCR','Cod t-sheet + Cod Fatura + Cod Escrit','Cod t-sheet + Cod Factura + Cod Ofic','TS Code + Invoice Code + Firm Code','S','','','N'} )
aAdd( aSIX, {'NW0','A','NW0_FILIAL+NW0_CTS+NW0_CODUSR+NW0_SITUAC+NW0_CANC','Cod t-sheet + Cod Usuario + Situacao + Cancelada?','Cod t-sheet + Cod Usuario + Stiuacion + ¿Cancelada?','TS Code + User Code + Status + Cancelled?','S','','','N'} )
aAdd( aSIX, {'NW1','1','NW1_FILIAL+NW1_CTS+NW1_CCONTR','Cod TSheet + Cod contrato','Cod TSheet + Cod contrato','TSheet Code + Contract Cd','S','','','N'} )
aAdd( aSIX, {'NW1','2','NW1_FILIAL+NW1_CTS','Cod TSheet','Cod TSheet','TSheet Code','S','','','N'} )
aAdd( aSIX, {'NW2','1','NW2_FILIAL+NW2_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NW3','1','NW3_FILIAL+NW3_CJCONT+NW3_CCONTR','Cód Junção + Cód Contrato','Cod Compil + Cód Contrato','Grouping Cd. + Contract Cd.','S','','','S'} )
aAdd( aSIX, {'NW3','2','NW3_FILIAL+NW3_CCONTR','Cód Contrato','Cód Contrato','Contract Cd.','S','','','S'} )
aAdd( aSIX, {'NW4','1','NW4_FILIAL+NW4_CLTAB+NW4_CWO+NW4_CFATUR+NW4_CESCR+NW4_PRECNF+NW4_SITUAC','Cod Lanc Tab + Cod WO + Fatura + Escrit + Pre-fat Conf + Situacao','Cod Reg Cont + Cod WO + Factura + Oficina + Pre-fact Ver + Situacion','Fix.Ent.Cd. + WO Code + Invoice + Firm + Chec. PF Inv + Status','S','','','S'} )
aAdd( aSIX, {'NW4','2','NW4_FILIAL+NW4_CLTAB+NW4_CFATUR','Cod Lanc Tab + Fatura','Cod Reg Cont + Factura','Fix.Ent.Cd. + Invoice','S','','','S'} )
aAdd( aSIX, {'NW4','3','NW4_FILIAL+NW4_CWO','Cod WO','Cod WO','WO Code','S','','','S'} )
aAdd( aSIX, {'NW4','4','NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF','Cod Lanc Tab + Situacao + Pre-fat Conf','Cod Reg Cont + Situacion + Pre-fact Ver','Fix.Ent.Cd. + Status + Chec. PF Inv','S','','','S'} )
aAdd( aSIX, {'NW4','5','NW4_FILIAL+NW4_SITUAC+NW4_PRECNF','Situacao + Pre-fat Conf','Situacion + Pre-fact Ver','Status + Chec. PF Inv','S','','','S'} )
aAdd( aSIX, {'NW4','6','NW4_FILIAL+NW4_SITUAC+NW4_CESCR+NW4_CFATUR','Situacao + Escrit + Fatura','Situacion + Oficina + Factura','Status + Firm + Invoice','S','','','S'} )
aAdd( aSIX, {'NW4','7','NW4_FILIAL+NW4_SITUAC+NW4_CODUSR+NW4_CANC+NW4_CLTAB','Situacao + Cod Usuario + Cancelada? + Cod Lanc Tab','Situacion + Cod Usuario + ¿Cancelada? + Cod Reg Cont','Status + User Code + Cancelled? + Fix.Ent.Cd.','S','','','S'} )
aAdd( aSIX, {'NW4','8','NW4_FILIAL+NW4_CFATUR','Fatura','Factura','Invoice','S','','','S'} )
aAdd( aSIX, {'NW5','1','NW5_FILIAL+NW5_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NW5','2','NW5_FILIAL+NW5_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NW6','1','NW6_FILIAL+NW6_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NW6','2','NW6_FILIAL+NW6_CINDIC','Cód índice','Cod indice','Index cd','S','','','S'} )
aAdd( aSIX, {'NW6','3','NW6_FILIAL+NW6_CINDIC+DTOS(NW6_DTINDI)','Cód índice + Data Índice','Cod indice + Fch. Indice','Index cd + Indext Date','S','','','N'} )
aAdd( aSIX, {'NW7','1','NW7_FILIAL+NW7_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NW7','2','NW7_FILIAL+NW7_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NW8','1','NW8_FILIAL+NW8_CTABEL+NW8_CCAMPO','Cód Tabela + Cód Campo','Cod Tabla + Cod Campo','Table Code + Field Code','S','','','N'} )
aAdd( aSIX, {'NW8','2','NW8_FILIAL+NW8_CTABEL','Cód Tabela','Cod Tabla','Table Code','S','','','S'} )
aAdd( aSIX, {'NW8','3','NW8_FILIAL+NW8_CCAMPO','Cód Campo','Cod Campo','Field Code','S','','','S'} )
aAdd( aSIX, {'NW8','4','NW8_FILIAL+NW8_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NW9','1','NW9_FILIAL+NW9_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NW9','2','NW9_FILIAL+DTOS(NW9_DATA)+NW9_CESCR','Data + Cód Escrit.','Fecha + Cod Ofic.','Date + Firm Code','S','','','S'} )
aAdd( aSIX, {'NWA','1','NWA_FILIAL+NWA_CCONT','Cód Contato','Cod Contacto','Cont.Code','S','','','S'} )
aAdd( aSIX, {'NWA','2','NWA_FILIAL+NWA_CESPEC','Cód Esp','Cod Esp','Spec.Code','S','','','S'} )
aAdd( aSIX, {'NWB','1','NWB_FILIAL+NWB_CAJURI+NWB_ORDEM','Cod. Ass Jur + Ordem','Cod.Tema Jur + Orden','Lg.Sub.Code + Order','S','','','N'} )
aAdd( aSIX, {'NWC','1','NWC_FILIAL+NWC_CEXITO','Cód Êxito','Cod Exito','Succ Code','S','','','S'} )
aAdd( aSIX, {'NWC','2','NWC_FILIAL+NWC_SITUAC+NWC_CANC+NWC_CWO','Situação + Cancelada? + Cód WO','Situacion + ¿Cancelada? + Cod WO','Status + Cancelled? + Wo Code','S','','','S'} )
aAdd( aSIX, {'NWC','3','NWC_FILIAL+NWC_SITUAC+NWC_CANC+NWC_CFATUR+NWC_CESCR','Situação + Cancelada? + Cód Fatura + Cód. Escrit.','Situacion + ¿Cancelada? + Cod Factura + Cod. Oficina','Status + Cancelled? + Invoice Code + Firm Code','S','','','S'} )
aAdd( aSIX, {'NWC','4','NWC_FILIAL+NWC_SITUAC+NWC_CANC+NWC_PRECNF','Situação + Cancelada? + Cód Pré-fat','Situacion + ¿Cancelada? + Cod Fact Pre','Status + Cancelled? + PF Inv. Code','S','','','S'} )
aAdd( aSIX, {'NWC','5','NWC_FILIAL+NWC_SITUAC+NWC_CANC+NWC_CODUSR','Situação + Cancelada? + Cód Usuário','Situacion + ¿Cancelada? + Cod Usuario','Status + Cancelled? + User Code','S','','','S'} )
aAdd( aSIX, {'NWC','6','NWC_FILIAL+NWC_CWO','Cód WO','Cod WO','Wo Code','S','','','N'} )
aAdd( aSIX, {'NWC','7','NWC_FILIAL+NWC_SITUAC+NWC_PRECNF','Situação + Cód Pré-fat','Situacion + Cod Fact Pre','Status + PF Inv. Code','S','','','N'} )
aAdd( aSIX, {'NWC','8','NWC_FILIAL+NWC_SITUAC+NWC_CODUSR+NWC_CANC+NWC_CEXITO','Situação + Cód Usuário + Cancelada? + Cód Êxito','Situacion + Cod Usuario + ¿Cancelada? + Cod Exito','Status + User Code + Cancelled? + Succ Code','S','','','N'} )
aAdd( aSIX, {'NWD','1','NWD_FILIAL+NWD_CFTADC+NWD_SITUAC+NWD_PRECNF+NWD_CFATUR+NWD_CESCR+NWD_CWO','Cod Fat Adic + Situacao + Cod Pre-fat + Cod Fatura + Cod. Escrit. + Co','Cod Fact Adi + Situacion + Cod Fact Pre + Cod Factura + Cod. Oficina +','Add.Inv.Code + Status + Pre Inv.Code + Inv.Code + Office Code + WO Cod','S','','','S'} )
aAdd( aSIX, {'NWD','2','NWD_FILIAL+NWD_SITUAC+NWD_CANC+NWD_CWO','Situacao + Cancelada? + Cod WO','Situacion + ¿Anulada? + Cod WO','Status + Cancelled + WO Code','S','','','S'} )
aAdd( aSIX, {'NWD','3','NWD_FILIAL+NWD_SITUAC+NWD_CANC+NWD_CFATUR+NWD_CESCR','Situacao + Cancelada? + Cod Fatura + Cod. Escrit.','Situacion + ¿Anulada? + Cod Factura + Cod. Oficina','Status + Cancelled + Inv.Code + Office Code','S','','','S'} )
aAdd( aSIX, {'NWD','4','NWD_FILIAL+NWD_SITUAC+NWD_CANC+NWD_PRECNF','Situacao + Cancelada? + Cod Pre-fat','Situacion + ¿Anulada? + Cod Fact Pre','Status + Cancelled + Pre Inv.Code','S','','','S'} )
aAdd( aSIX, {'NWD','5','NWD_FILIAL+NWD_SITUAC+NWD_CANC+NWD_CODUSR','Situacao + Cancelada? + Cod Usuario','Situacion + ¿Anulada? + Cod Usuario','Status + Cancelled + User Code','S','','','S'} )
aAdd( aSIX, {'NWD','6','NWD_FILIAL+NWD_CWO','Cod WO','Cod WO','WO Code','S','','','N'} )
aAdd( aSIX, {'NWD','7','NWD_FILIAL+NWD_SITUAC+NWD_PRECNF','Situacao + Cod Pre-fat','Situacion + Cod Fact Pre','Status + Pre Inv.Code','S','','','N'} )
aAdd( aSIX, {'NWD','8','NWD_FILIAL+NWD_SITUAC+NWD_CODUSR','Situacao + Cod Usuario','Situacion + Cod Usuario','Status + User Code','S','','','N'} )
aAdd( aSIX, {'NWE','1','NWE_FILIAL+NWE_CFIXO+NWE_SITUAC+NWE_PRECNF+NWE_CFATUR+NWE_CESCR+NWE_CWO','Cod. Fixo + Situacao + Cod Pre-fat + Cod Fatura + Cod. Escrit. + Cod W','Cod. Fijo + Situacion + Cod Pre-fact + Cod Factura + Cod. Ofic. + Cod','Fixed Code + Status + PF Inv Code + Invoice Code + Firm Code + WO Code','S','','','S'} )
aAdd( aSIX, {'NWE','2','NWE_FILIAL+NWE_SITUAC+NWE_CANC+NWE_CWO','Situacao + Cancelada? + Cod WO','Situacion + ¿Cancelada? + Cod WO','Status + Cancelled? + WO Code','S','','','S'} )
aAdd( aSIX, {'NWE','3','NWE_FILIAL+NWE_SITUAC+NWE_CANC+NWE_CFATUR+NWE_CESCR','Situacao + Cancelada? + Cod Fatura + Cod. Escrit.','Situacion + ¿Cancelada? + Cod Factura + Cod. Ofic.','Status + Cancelled? + Invoice Code + Firm Code','S','','','S'} )
aAdd( aSIX, {'NWE','4','NWE_FILIAL+NWE_SITUAC+NWE_CANC+NWE_PRECNF','Situacao + Cancelada? + Cod Pre-fat','Situacion + ¿Cancelada? + Cod Pre-fact','Status + Cancelled? + PF Inv Code','S','','','S'} )
aAdd( aSIX, {'NWE','5','NWE_FILIAL+NWE_SITUAC+NWE_CANC+NWE_CODUSR','Situacao + Cancelada? + Cod Usuario','Situacion + ¿Cancelada? + Cod Usuario','Status + Cancelled? + User Code','S','','','S'} )
aAdd( aSIX, {'NWE','6','NWE_FILIAL+NWE_CWO','Cod WO','Cod WO','WO Code','S','','','N'} )
aAdd( aSIX, {'NWE','7','NWE_FILIAL+NWE_SITUAC+NWE_PRECNF','Situacao + Cod Pre-fat','Situacion + Cod Pre-fact','Status + PF Inv Code','S','','','N'} )
aAdd( aSIX, {'NWE','8','NWE_FILIAL+NWE_SITUAC+NWE_CODUSR+NWE_CANC+NWE_CFIXO','Situacao + Cod Usuario + Cancelada? + Cod. Fixo','Situacion + Cod Usuario + ¿Cancelada? + Cod. Fijo','Status + User Code + Cancelled? + Fixed Code','S','','','N'} )
aAdd( aSIX, {'NWF','1','NWF_FILIAL+NWF_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWF','2','NWF_FILIAL+NWF_CGRPCL+NWF_CCLIEN+NWF_CLOJA','Cod grp cli + Cod Cliente + Cod Loja','Cod grp cli + Cod Cliente + Cod Tienda','Cust.G.Code + Cust.Code + Unit Code','S','','','S'} )
aAdd( aSIX, {'NWG','1','NWG_FILIAL+NWG_CAJURI+DTOS(NWG_DTFLWP)+NWG_HORA','Cajuri + Dt Follow-Up + Hora','Cod As Jurid + Fc Follow-Up + Hora','Leg.Subj.Cd. + Follow-up Dt + Hour','S','','','N'} )
aAdd( aSIX, {'NWG','2','NWG_FILIAL+DTOS(NWG_DTFLWP)+NWG_CAJURI','Dt Follow-Up + Cajuri','Fc Follow-Up + Cod As Jurid','Follow-up Dt + Leg.Subj.Cd.','S','','','N'} )
aAdd( aSIX, {'NWL','1','NWL_FILIAL+NWL_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NWL','2','NWL_FILIAL+NWL_CCLIEN+NWL_CLOJA+NWL_NUMCAS','Cód cliente + Cód loja + Cód caso','Cód cliente + Cod tienda + Cod caso','Cust.Code + Item Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NWM','1','NWM_FILIAL+NWM_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWM','2','NWM_FILIAL+NWM_CTPSRV','Cód Tp Serv','Cod Tp Serv','Serv Type Cd','S','','','S'} )
aAdd( aSIX, {'NWN','1','NWN_FILIAL+NWN_CLOTE+NWN_CCASO','Código Lote + Cód Caso','Codigo Lote + Cód Caso','Lot Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NWO','1','NWO_FILIAL+NWO_CCONF','Cód Config','Cód Config','Config.Code','S','','','N'} )
aAdd( aSIX, {'NWO','2','NWO_FILIAL+NWO_CCLIEN+NWO_CLOJA','Cód Cliente + Loja','Cod Cliente + Tienda','Custm.Code + Unit','S','','','S'} )
aAdd( aSIX, {'NWP','1','NWP_FILIAL+NWP_CCONF+NWP_CROT','Cod Config + Cód Rotina','Cod Config + Cód Rutina','Conf.Code + Rout.Code','S','','','N'} )
aAdd( aSIX, {'NWQ','1','NWQ_FILIAL+NWQ_CAJURI','Cod Proc','Cod Proc','Proc.Code','S','','','S'} )
aAdd( aSIX, {'NWR','1','NWR_FILIAL+NWR_CAJURI','Cod Ass Jur','Cod As Jur','Legal Sub.Cd','S','','','S'} )
aAdd( aSIX, {'NWS','1','NWS_FILIAL+NWS_CFCORR+DTOS(NWS_DTINI)','Cod. Forma C + Data Inicio','Cod. Forma C + Fecha Inicio','C Method Cd + Start Date','S','','','S'} )
aAdd( aSIX, {'NWS','2','NWS_FILIAL+NWS_CFCORR+STR(NWS_PERCEN)','Cod. Forma C + % de juros','Cod. Forma C + % de inter.','C Method Cd + Interest %','S','','','S'} )
aAdd( aSIX, {'NWT','1','NWT_FILIAL+NWT_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWT','2','NWT_FILIAL+NWT_COD+DTOS(NWT_DATA)+NWT_HORA','Codigo + Data Envio + Hora Envio','Codigo + Fecha envio + Hora Envio','Code + Send Dt + Send Time','S','','','S'} )
aAdd( aSIX, {'NWU','1','NWU_FILIAL+NWU_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWU','2','NWU_FILIAL+NWU_CAJURI+NWU_COD','Cod Ass Jur + Codigo','Cod As Jur + Codigo','Legal Sub.Cd + Code','S','','','S'} )
aAdd( aSIX, {'NWV','1','NWV_FILIAL+NWV_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWV','2','NWV_FILIAL+NWV_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NWW','1','NWW_FILIAL+NWW_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWX','1','NWX_FILIAL+NWX_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWX','2','NWX_FILIAL+NWX_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NWX','3','NWX_FILIAL+NWX_CGENER','Cód. Genêro','Cod. Genero','Type Code','S','','','S'} )
aAdd( aSIX, {'NWY','1','NWY_FILIAL+NWY_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NWY','2','NWY_FILIAL+NWY_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NWZ','1','NWZ_FILIAL+NWZ_CODWO+NWZ_CCLIEN+NWZ_CLOJA+NWZ_CCASO+NWZ_CTPDSP+NWZ_CMOEDA','Código WO + Cód Cliente + Loja Cliente + Cód Caso + Cód Tp Desp + Moed','Codigo WO + Cod Cliente + Tienda Clien + Cod. Causa + Cod Tp Gasto + M','WO Code + Customer Cd + Customer Sto + Case Code + Exp Tp Cd + Currenc','S','','','S'} )
aAdd( aSIX, {'NWZ','2','NWZ_FILIAL+NWZ_CTPDSP+NWZ_CCLIEN+NWZ_CLOJA','Cód Tp Desp + Cód Cliente + Loja Cliente','Cod Tp Gasto + Cod Cliente + Tienda Clien','Exp Tp Cd + Customer Cd + Customer Sto','S','','NWZ_CTPDSP','S'} )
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

aAdd( aSX7, {'NW1_CCONTR','001','NT0->NT0_NOME','NW1_DCONTR','P','S','NT0',1,'xFilial("NT0")+M->NW1_CCONTR','S',''} )
aAdd( aSX7, {'NW1_CCONTR','002','NT0->NT0_CCLIEN','NW1_CCLIEN','P','S','NT0',1,'xFIlial("NT0")+M->NW1_CCONTR','S',''} )
aAdd( aSX7, {'NW1_CCONTR','003','NT0->NT0_CLOJA','NW1_CLOJA','P','S','NT0',1,'xFilial("NT0")+M->NW1_CCONTR','S',''} )
aAdd( aSX7, {'NW1_CCONTR','004','JA144CLI()','NW1_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW2_CAGENC','001','SA6->A6_NOMEAGE','NW2_DAGENC','P','S','SA6',1,"XFILIAL('SA6')+M->NW2_CBANCO+M->NW2_CAGENC",'S',''} )
aAdd( aSX7, {'NW2_CBANCO','001','SA6->A6_NOME','NW2_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NW2_CBANCO",'S',''} )
aAdd( aSX7, {'NW2_CCDPGT','001','SE4->E4_DESCRI','NW2_DCDPGT','P','S','SE4',1,'xFilial("SE4")+M->NW2_CCDPGT','S',''} )
aAdd( aSX7, {'NW2_CCLIEN','001','""','NW2_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW2_CCLIEN','002','""','NW2_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW2_CCLIEN','003','""','NW2_CGRUPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW2_CCLIEN','004','""','NW2_DGRUPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW2_CCONSU','001','""','NW2_CMOE','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','002','""','NW2_DMOE','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','003','""','NW2_CESCR','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','004','""','NW2_DESCR','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','005','""','NW2_CRELAT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','006','""','NW2_DRELAT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','007','""','NW2_FPAGTO','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','008','""','NW2_CBANCO','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','009','""','NW2_CAGENC','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','010','""','NW2_CCONTA','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','011','""','NW2_DBANCO','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','012','""','NW2_DAGENC','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','013','""','NW2_CIDIO','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','014','""','NW2_DIDIO','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','015','""','NW2_CIDIO2','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','016','""','NW2_DIDIO2','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','017','""','NW2_CCDPGT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','018','""','NW2_DCDPGT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','019','""','NW2_CCONT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONSU','020','""','NW2_DCONT','P','N','',0,'','S','EMPTY(M->NW2_CCONSU)'} )
aAdd( aSX7, {'NW2_CCONT','001','SU5->U5_CONTAT','NW2_DCONT','P','S','SU5',1,'xFilial("SU5")+M->NW2_CCONT','S',''} )
aAdd( aSX7, {'NW2_CESCR','001','NS7->NS7_NOME','NW2_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NW2_CESCR','S',''} )
aAdd( aSX7, {'NW2_CGRUPO','001','ACY->ACY_DESCRI','NW2_DGRUPO','P','S','ACY',1,'xFilial("ACY")+M->NW2_CGRUPO','S',''} )
aAdd( aSX7, {'NW2_CIDIO','001','NR1->NR1_DESC','NW2_DIDIO','P','S','NR1',1,'xFilial("NR1")+M->NW2_CIDIO','S',''} )
aAdd( aSX7, {'NW2_CIDIO2','001','NR1->NR1_DESC','NW2_DIDIO2','P','S','NR1',1,'xFilial("NR1")+M->NW2_CIDIO2','S',''} )
aAdd( aSX7, {'NW2_CLOJA','001','SA1->A1_GRPVEN','NW2_CGRUPO','P','S','SA1',1,'xFilial("SA1")+M->NW2_CCLIEN+M->NW2_CLOJA','S',''} )
aAdd( aSX7, {'NW2_CLOJA','002','If(!Empty(M->NW2_CCLIEN),SA1->A1_NOME,"")','NW2_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NW2_CCLIEN+M->NW2_CLOJA','S',''} )
aAdd( aSX7, {'NW2_CMOE','001','CTO->CTO_SIMB','NW2_DMOE','P','S','CTO',1,'XFILIAL("CTO")+M->NW2_CMOE','S',''} )
aAdd( aSX7, {'NW2_CRELAT','001','NRJ->NRJ_DESC','NW2_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+M->NW2_CRELAT','S',''} )
aAdd( aSX7, {'NW2_CTIPOF','001','NR9->NR9_DESC','NW2_DTIPOF','P','S','NR9',1,'xFilial("NR9")+M->NW2_CTIPOF','S',''} )
aAdd( aSX7, {'NW2_DISCAS','001','""','NW2_TITFAT','P','N','',0,'','S','M->NW2_DISCAS=="1"'} )
aAdd( aSX7, {'NW2_SIGLA','001','""','NW2_DPART','P','N','',0,'','S','EMPTY(M->NW2_SIGLA)'} )
aAdd( aSX7, {'NW2_SIGLA','002','RD0->RD0_CODIGO','NW2_CPART','P','S','RD0',9,'xFilial("RD0")+M->NW2_SIGLA','S','!EMPTY(M->NW2_SIGLA)'} )
aAdd( aSX7, {'NW2_SIGLA','003','RD0->RD0_NOME','NW2_DPART','P','S','RD0',9,'xFilial("RD0")+M->NW2_SIGLA','S','!EMPTY(M->NW2_SIGLA)'} )
aAdd( aSX7, {'NW3_CCONTR','001','NT0->NT0_NOME','NW3_DCONTR','P','S','NT0',1,'xFilial("NT0")+M->NW3_CCONTR','S',''} )
aAdd( aSX7, {'NW3_CCONTR','002','J056LOACAS( )','NW3_CCONTR','P','N','',0,'','S',"ISINCALLSTACK( 'JURA056' )"} )
aAdd( aSX7, {'NW6_CINDIC','001','NW5->NW5_DESC','NW6_DINDIC','P','S','NW5',1,'xFilial("NW5")+M->NW6_CINDIC','S',''} )
aAdd( aSX7, {'NW8_CCAMPO','001','RetTitle(M->NW8_CCAMPO)','NW8_DCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CCMPAT','001','RetTitle(M->NW8_CCMPAT)','NW8_DCMPAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CCORRM','001','RetTitle(M->NW8_CCORRM)','NW8_DCORRM','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CDATA','001','RetTitle(M->NW8_CDATA )','NW8_DDATA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CDATAJ','001','RetTitle(M->NW8_CDATAJ)','NW8_DDATAJ','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CDATAU','001','RetTitle(M->NW8_CDATAU)','NW8_DDATAU','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CDTMUL','001','RetTitle(M->NW8_CDTMUL)','NW8_DDTMUL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CFORMA','001','RetTitle(M->NW8_CFORMA)','NW8_DFORMA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CJUROS','001','RetTitle(M->NW8_CJUROS)','NW8_DVJURO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CMULTA','001','RetTitle(M->NW8_CMULTA)','NW8_DMULTA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CTABEL','001',"InfoSX2( M->NW8_CTABEL, 'X2_NOME' )",'NW8_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CTABEL','002','""','NW8_CCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_CTABEL','003','""','NW8_CCMPAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_DJUROS','001','""','NW8_CDATAJ','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW8_MULATU','001','RetTitle(M->NW8_MULATU)','NW8_DMULAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NW9_CESCR','001','NS7->NS7_NOME','NW9_DESCR','P','S','NS7',1,'XFILIAL("NS7")+M->NW9_CESCR','S',''} )
aAdd( aSX7, {'NWA_CESPEC','001','NQB->NQB_DESC','NWA_DESPEC','P','S','NQB',1,"xFilial('NQB')+M-> NWA_CESPEC",'S',''} )
aAdd( aSX7, {'NWF_CCASO','001','NVE->NVE_TITULO','NWF_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NWF_CCLIEN')+FwFldGet('NWF_CLOJA')+FwFldGet('NWF_CCASO')",'S',''} )
aAdd( aSX7, {'NWF_CCLIAD','001','SA1->A1_NOME','NWF_DCLIAD','P','S','SA1',1,'xFilial("SA1")+M->NWF_CCLIAD+M->NWF_CLOJAD','S',''} )
aAdd( aSX7, {'NWF_CCLIEN','001','SA1->A1_NOME','NWF_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NWF_CCLIEN+M->NWF_CLOJA','S',''} )
aAdd( aSX7, {'NWF_CLOJA','001','SA1->A1_NOME','NWF_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NWF_CCLIEN+M->NWF_CLOJA','S',''} )
aAdd( aSX7, {'NWF_CLOJA','002','NUH->NUH_CESCR2','NWF_CESCR','P','S','NUH',1,'xFilial("NUH")+M->NWF_CCLIEN+M->NWF_CLOJA','S',''} )
aAdd( aSX7, {'NWF_CLOJAD','001','SA1->A1_NOME','NWF_DCLIAD','P','S','SA1',1,'xFilial("SA1")+M->NWF_CCLIAD+M->NWF_CLOJAD','S',''} )
aAdd( aSX7, {'NWF_CMOE','001','CTO->CTO_SIMB','NWF_DMOE','P','S','CTO',1,'xFilial("CTO")+M->NWF_CMOE','S',''} )
aAdd( aSX7, {'NWL_CINDIC','001','NW5->NW5_DESC','NWL_DINDIC','P','N','',0,"XFilial('NW5')+M->NWL_CINDIC",'S',''} )
aAdd( aSX7, {'NWM_CINDIC','001','""','NWM_DINDIC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWM_CINDIC','002','NW5->NW5_DESC','NWM_DINDIC','P','S','NW5',1,'xFilial("NW5")+M->NWM_CINDIC','S',''} )
aAdd( aSX7, {'NWM_CMOEDA','001','CTO->CTO_SIMB','NWM_DMOEDA','P','S','CTO',1,"xFilial('CTO') + FwFldGet('NWM_CMOEDA')",'S',''} )
aAdd( aSX7, {'NWM_FORMUL','001','SM4->M4_FORMULA','NWM_DESCRI','P','S','SM4',1,'xFilial("SM4")+M->NWM_FORMUL','S','!EMPTY(M->NWM_FORMUL)'} )
aAdd( aSX7, {'NWM_FORMUL','002','""','NWM_DESCRI','P','N','',0,'','S','EMPTY(M->NWM_FORMUL)'} )
aAdd( aSX7, {'NWM_SIGLA','001','""','NWM_DPART','P','N','',0,'','S','EMPTY(M->NWM_SIGLA)'} )
aAdd( aSX7, {'NWM_SIGLA','002','RD0->RD0_CODIGO','NWM_CPART','P','S','RD0',9,'xFilial("RD0")+M->NWM_SIGLA','S','!EMPTY(M->NWM_SIGLA)'} )
aAdd( aSX7, {'NWM_SIGLA','003','RD0->RD0_NOME','NWM_DPART','P','S','RD0',9,'xFilial("RD0")+M->NWM_SIGLA','S','!EMPTY(M->NWM_SIGLA)'} )
aAdd( aSX7, {'NWN_CCASO','001','""','NWN_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWN_CCASO','002','NVE->NVE_TITULO','NWN_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NWM_CCLIEN')+FwFldGet('NWM_CLOJA')+FwFldGet('NWN_CCASO')",'S',''} )
aAdd( aSX7, {'NWN_CPART','001','RD0->RD0_NOME','NWN_DPART','P','S','RD0',1,'xFilial("RD0")+M->NWN_CPART','S',''} )
aAdd( aSX7, {'NWN_SIGLA','001',"''",'NWN_DPART','P','N','',0,'','S','EMPTY(M->NWN_SIGLA)'} )
aAdd( aSX7, {'NWN_SIGLA','002','RD0->RD0_CODIGO','NWN_CPART','P','S','RD0',9,'xFilial("RD0")+M->NWN_SIGLA','S','!EMPTY(M->NWN_SIGLA)'} )
aAdd( aSX7, {'NWN_SIGLA','003','RD0->RD0_NOME','NWN_SIGLA','P','S','RD0',9,'xFilial("RD0")+M->NWN_SIGLA','S','!EMPTY(M->NWN_SIGLA)'} )
aAdd( aSX7, {'NWO_CCLIEN','001','SA1->A1_NOME','NWO_DCLIEN','P','S','SA1',1,"xFilial('SA1')+FWFLDGET(' NWO_CCLIEN')+Alltrim(FWFLDGET(' NWO_CLOJA'))",'S',''} )
aAdd( aSX7, {'NWO_CLOJA','001','SA1->A1_NOME','NWO_DCLIEN','P','S','SA1',1,"xFilial('SA1')+FWFLDGET(' NWO_CCLIEN')+Alltrim(FWFLDGET(' NWO_CLOJA'))",'S',''} )
aAdd( aSX7, {'NWP_CROT','001',"Tabela( 'JX', M-> NWP_CROT)",'NWP_DROT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWU_CAREA','001','NWY->NWY_DESC','NWU_DAREA','P','S','NWY',1,"xFilial('NWY')+M->NWU_CAREA",'S',''} )
aAdd( aSX7, {'NWU_CESPEC','001','NWX->NWX_DESC','NWU_DESPEC','P','S','NWX',1,"xFilial('NWX')+M->NWU_CESPEC",'S',''} )
aAdd( aSX7, {'NWU_CGENER','001','NWV->NWV_DESC','NWU_DGENER','P','S','NWV',1,"xFilial('NWV')+M->NWU_CGENER",'S',''} )
aAdd( aSX7, {'NWU_CGENER','002','NWV->NWV_PRAZO','NWU_PRAZOT','P','S','NWV',1,"xFilial('NWV')+M->NWU_CGENER",'S',''} )
aAdd( aSX7, {'NWU_CGENER','003','NWV->NWV_TIPO','NWU_TPPRA','P','S','NWV',1,"xFilial('NWV')+M->NWU_CGENER",'S',''} )
aAdd( aSX7, {'NWU_CMUNIC','001','CC2->CC2_MUN','NWU_DMUNIC','P','S','CC2',1,"xFilial('CC2')+M->NWU_ESTADO+M->NWU_CMUNIC",'S',''} )
aAdd( aSX7, {'NWU_CTPOUT','001','NYI->NYI_DESC','NWU_DTPOUT','P','S','NYI',1,"xFilial('NYI')+M->NWU_CTPOUT",'S',''} )
aAdd( aSX7, {'NWU_DTINIO','001','JA124VencOut()','NWU_DTVENO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWU_DTVENO','001','JA124IniPro()','NWU_DTINIP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWU_DTVENO','002','JA124FimPro()','NWU_DTFIMP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWU_DTVENO','003','JA124RenInt()','NWU_DTRENI','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWW_CUSUAR','001','USRRETNAME(M->NWW_CUSUAR)','NWW_DUSUAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NWX_CGENER','001','NWV->NWV_DESC','NWX_DGENER','P','S','NWV',1,"xFilial('NWV')+M->NWX_CGENER",'S',''} )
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
aAdd( aSXB, {'CC2NWU','1','01','DB','Municipios','Municipios','Cities','CC2'} )
aAdd( aSXB, {'CC2NWU','2','01','01','Estado + Codigo Ibge','Estado + Codigo Ibge','State + IBGE Code',''} )
aAdd( aSXB, {'CC2NWU','2','02','02','Municipío','Municipio','Cities',''} )
aAdd( aSXB, {'CC2NWU','4','01','01','Estado','Estado','State','CC2_EST'} )
aAdd( aSXB, {'CC2NWU','4','01','02','Codigo IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NWU','4','01','03','Municipio','Municipio','Cities','CC2_MUN'} )
aAdd( aSXB, {'CC2NWU','4','02','04','Estado','Estado','State','CC2_EST'} )
aAdd( aSXB, {'CC2NWU','4','02','05','Codigo IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NWU','4','02','06','Municipio','Municipio','Cities','CC2_MUN'} )
aAdd( aSXB, {'CC2NWU','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NWU','6','01','','','','','CC2->CC2_EST==M->NWU_ESTADO'} )
aAdd( aSXB, {'CTO','1','01','DB','Moedas','Monedas','Currencies','CTO'} )
aAdd( aSXB, {'CTO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTO','3','01','01','Cadastra Nova','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CTO','4','01','01','Moeda','Monedas','Currencies','CTO_MOEDA'} )
aAdd( aSXB, {'CTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'CTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','1','01','DB','Moedas do Jurídico','Monedas del Juridico','Currencies of Legal','CTO'} )
aAdd( aSXB, {'JURCTO','2','01','01','Moeda','Moneda','Currency',''} )
aAdd( aSXB, {'JURCTO','4','01','01','Moeda','Moneda','Currency','CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'JURCTO','4','01','03','Descricao','Descripcion','Description','CTO_DESC'} )
aAdd( aSXB, {'JURCTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','6','01','','','','',"CTO->CTO_BLOQ == '2'"} )
aAdd( aSXB, {'JURNT0','1','01','DB','Contratos do SIGAPFS','Contratos de SIGAPFS','SIGAPFS Contracts','NT0'} )
aAdd( aSXB, {'JURNT0','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'JURNT0','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'JURNT0','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'JURNT0','4','01','01','Cod','Cod','Code','NT0_COD'} )
aAdd( aSXB, {'JURNT0','4','01','02','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'JURNT0','4','02','03','Cod','Cod','Code','NT0_COD'} )
aAdd( aSXB, {'JURNT0','4','02','04','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'JURNT0','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'JURNT0','6','01','','','','','@#JURNT0()'} )
aAdd( aSXB, {'JURNT0','9','01','AC','','','','JURA096'} )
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
aAdd( aSXB, {'JUSX3G','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3G','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+M->NW8_CTABEL+' + DUPLAS  + '' + SIMPLES + ' .AND. X3_TIPO==' + SIMPLES + 'N' + SIMPLES + ' .AND. X3_CONTEXT<>' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3G','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX3H','1','01','RE','Campos do Sistema','Campos del Sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3H','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+M->NW8_CTABEL+' + DUPLAS  + '' + SIMPLES + ' .AND. X3_TIPO==' + SIMPLES + 'D' + SIMPLES + ' .AND. X3_CONTEXT<>' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3H','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX3I','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3I','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+M->NW8_CTABEL+' + DUPLAS  + '' + SIMPLES + ' .AND. X3_TIPO==' + SIMPLES + 'C' + SIMPLES + ' .AND. X3_CONTEXT<>' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3I','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NQB','1','01','DB','Especialidade','Especialidad','Specialty','NQB'} )
aAdd( aSXB, {'NQB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQB','4','01','01','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','4','01','02','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','03','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','04','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','5','01','','','','','NQB->NQB_COD'} )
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
aAdd( aSXB, {'NRJ','1','01','DB','Tipos Relat. Fatura','Tipos Inf. Factura','Invoice Relat. Types','NRJ'} )
aAdd( aSXB, {'NRJ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRJ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRJ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRJ','4','01','01','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJ','4','01','02','Desc relat','Desc informe','Relat. Desc.','NRJ_DESC'} )
aAdd( aSXB, {'NRJ','4','02','03','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJ','4','02','04','Desc Relat','Desc Informe','Relat. Desc.','NRJ_DESC'} )
aAdd( aSXB, {'NRJ','5','01','','','','','NRJ->NRJ_COD'} )
aAdd( aSXB, {'NRJ','6','01','','','','','NRJ->NRJ_ATIVO=="1"'} )
aAdd( aSXB, {'NRJ','9','01','AC','','','','JURA046'} )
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
aAdd( aSXB, {'NT0NW1','1','01','RE','Contratos envolvidos','Contratos involucrad','Contracts Involved','NT0'} )
aAdd( aSXB, {'NT0NW1','2','01','01','','','','JA144NT0NW1()'} )
aAdd( aSXB, {'NT0NW1','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NT0NW1','5','02','','','','','NT0->NT0_NOME'} )
aAdd( aSXB, {'NT0NW1','5','03','','','','','NT0->NT0_CCLIEN'} )
aAdd( aSXB, {'NT0NW1','5','04','','','','','NT0->NT0_CLOJA'} )
aAdd( aSXB, {'NT0NW2','1','01','RE','Contrato sem Junção','Contrato sin union','Contrct w/out Junctn','NT0'} )
aAdd( aSXB, {'NT0NW2','2','01','01','','','',"JA056F3NT0('NT0')"} )
aAdd( aSXB, {'NT0NW2','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NT0NW3','1','01','RE','Contratos sem Junçao','Contratos sin union','Cntrcts w/out Junctn','NT0'} )
aAdd( aSXB, {'NT0NW3','2','01','01','','','',"JA056F3NT0('NW3')"} )
aAdd( aSXB, {'NT0NW3','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NVE','1','01','DB','Caso','Caso','Case','NVE'} )
aAdd( aSXB, {'NVE','2','01','01','Cód Cliente+Cód Loja','Cód Cliente+Cód Tien','Customer Cd+Store Cd',''} )
aAdd( aSXB, {'NVE','4','01','01','Cód cliente','Cod cliente','Customer cd','NVE_CCLIEN'} )
aAdd( aSXB, {'NVE','4','01','02','Cód loja','Cod Tienda','Store cd','NVE_LCLIEN'} )
aAdd( aSXB, {'NVE','4','01','03','Núm caso','Num caso','Case nr','NVE_NUMCAS'} )
aAdd( aSXB, {'NVE','4','01','04','Título','Titulo','Bill','NVE_TITULO'} )
aAdd( aSXB, {'NVE','5','01','','','','','NVE->NVE_NUMCAS'} )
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
aAdd( aSXB, {'NW5','1','01','DB','Índices','Indices','Indexes','NW5'} )
aAdd( aSXB, {'NW5','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NW5','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NW5','3','01','01','Cadastra Novo','Registra Nuevo','New Register','01'} )
aAdd( aSXB, {'NW5','4','01','01','Código','Codigo','Code','NW5_COD'} )
aAdd( aSXB, {'NW5','4','01','02','Descrição','Descripcion','Description','NW5_DESC'} )
aAdd( aSXB, {'NW5','4','02','01','Código','Codigo','Code','NW5_COD'} )
aAdd( aSXB, {'NW5','4','02','02','Descrição','Descripcion','Description','NW5_DESC'} )
aAdd( aSXB, {'NW5','5','01','','','','','NW5->NW5_COD'} )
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
aAdd( aSXB, {'NWUNT4','1','01','DB','Concessoes','Concesiones','Concessions','NWU'} )
aAdd( aSXB, {'NWUNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NWUNT4','4','01','01','Codigo','Codigo','Code','NWU_COD'} )
aAdd( aSXB, {'NWUNT4','4','01','02','Genero','Genero','Code','POSICIONE(' + DUPLAS  + 'NWV' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWV' + SIMPLES + ')+NWU->NWU_CGENER,' + DUPLAS  + 'NWV_DESC' + DUPLAS  + ')'} )
aAdd( aSXB, {'NWUNT4','4','01','03','Especie','Especie','Type','POSICIONE(' + DUPLAS  + 'NWX' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NWX' + SIMPLES + ')+NWU->NWU_CESPEC,' + DUPLAS  + 'NWX_DESC' + DUPLAS  + ')'} )
aAdd( aSXB, {'NWUNT4','4','01','04','Area','Area','Area','POSICIONE(' + DUPLAS  + 'NWY' + DUPLAS  + ',1, xFilial(' + SIMPLES + 'NWY' + SIMPLES + ')+NWU->NWU_CAREA,' + DUPLAS  + 'NWY_DESC' + DUPLAS  + ')'} )
aAdd( aSXB, {'NWUNT4','4','01','05','Numero do Contrato','Numero del Contrato','Contract Number','NWU_NUM'} )
aAdd( aSXB, {'NWUNT4','5','01','','','','','NWU_COD'} )
aAdd( aSXB, {'NWUNT4','6','01','','','','',"(NWU->NWU_FILIAL==xFilial('NWU')).And.(NWU->NWU_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NWV','1','01','RE','Genero','Genero','Genre','NWV'} )
aAdd( aSXB, {'NWV','2','01','01','','','','JA124F3NWW()'} )
aAdd( aSXB, {'NWV','5','01','','','','','NWV->NWV_COD'} )
aAdd( aSXB, {'NWVNWX','1','01','DB','Genero/Especie','Genero/Especie','Gender/Species','NWV'} )
aAdd( aSXB, {'NWVNWX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NWVNWX','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NWVNWX','4','01','01','Codigo','Codigo','Code','NWV_COD'} )
aAdd( aSXB, {'NWVNWX','4','01','02','Descricao','Descripcion','Description','NWV_DESC'} )
aAdd( aSXB, {'NWVNWX','4','02','03','Codigo','Codigo','Code','NWV_COD'} )
aAdd( aSXB, {'NWVNWX','4','02','04','Descricao','Descripcion','Description','NWV_DESC'} )
aAdd( aSXB, {'NWVNWX','5','01','','','','','NWV->NWV_COD'} )
aAdd( aSXB, {'NWX','1','01','RE','Especie','Especie','Type','NWX'} )
aAdd( aSXB, {'NWX','2','01','01','','','','JA124F3NWX()'} )
aAdd( aSXB, {'NWX','5','01','','','','','NWX->NWX_COD'} )
aAdd( aSXB, {'NWY','1','01','DB','Area de Abrangencia','Area de alcanze','Scope Area','NWY'} )
aAdd( aSXB, {'NWY','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NWY','4','01','01','Codigo','Codigo','Code','NWY_COD'} )
aAdd( aSXB, {'NWY','4','01','02','Descricao','Descripcion','Description','NWY_DESC'} )
aAdd( aSXB, {'NWY','5','01','','','','','NWY->NWY_COD'} )
aAdd( aSXB, {'NYI','1','01','DB','Tipo Outorga','Tipo Otorgamiento','Grant Type','NYI'} )
aAdd( aSXB, {'NYI','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NYI','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYI','4','01','01','Código','Codigo','Code','NYI_COD'} )
aAdd( aSXB, {'NYI','4','01','02','Descrição','Descripcion','Description','NYI_DESC'} )
aAdd( aSXB, {'NYI','4','02','03','Código','Codigo','Code','NYI_COD'} )
aAdd( aSXB, {'NYI','4','02','04','Descrição','Descripcion','Description','NYI_DESC'} )
aAdd( aSXB, {'NYI','5','01','','','','','NYI_COD'} )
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
aAdd( aSXB, {'SA6JUR','1','01','DB','Banco não Bloqueados','Banco no Bloqueados','Bank not Blocked','SA6'} )
aAdd( aSXB, {'SA6JUR','2','01','01','Codigo + Nro Agencia','Codigo + Nr Agencia','Code + Branch No.',''} )
aAdd( aSXB, {'SA6JUR','4','01','01','Codigo','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6JUR','4','01','02','Nro Agencia','Nr Agencia','Branch No.','A6_AGENCIA'} )
aAdd( aSXB, {'SA6JUR','4','01','03','Nro Conta','Nr Cuenta','Account No.','A6_NUMCON'} )
aAdd( aSXB, {'SA6JUR','4','01','04','Nome Red.Bco','Nombre Red.Bco','Bank Name','A6_NREDUZ'} )
aAdd( aSXB, {'SA6JUR','4','01','05','Nome Agencia','Nombre Agencia','Branch Name','A6_NOMEAGE'} )
aAdd( aSXB, {'SA6JUR','5','01','','','','','SA6->A6_COD'} )
aAdd( aSXB, {'SA6JUR','5','02','','','','','SA6->A6_AGENCIA'} )
aAdd( aSXB, {'SA6JUR','5','03','','','','','SA6->A6_NUMCON'} )
aAdd( aSXB, {'SA6JUR','6','01','','','','','M->A6_BLOCKED=="2"'} )
aAdd( aSXB, {'SE4','1','01','DB','Cond. de Pagamento','Cond.de Pago','Payment Term','SE4'} )
aAdd( aSXB, {'SE4','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SE4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#A360MAN("SE4",,3)#A360MAN("SE4",SE4->(RECNO()),2)'} )
aAdd( aSXB, {'SE4','4','01','01','Código','Codigo','Code','E4_CODIGO'} )
aAdd( aSXB, {'SE4','4','01','02','Condição','Condicion','Status','E4_DESCRI'} )
aAdd( aSXB, {'SE4','4','01','03','Tipo','Tipo','Type','E4_TIPO'} )
aAdd( aSXB, {'SE4','5','01','','','','','SE4->E4_CODIGO'} )
aAdd( aSXB, {'SM4','1','01','DB','Fórmulas','Formulas','Formulas','SM4'} )
aAdd( aSXB, {'SM4','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SM4','4','01','01','Código','Codigo','Code','M4_CODIGO'} )
aAdd( aSXB, {'SM4','4','01','02','Descrição','Descripcion','Description','M4_DESCR'} )
aAdd( aSXB, {'SM4','5','01','','','','','SM4->M4_CODIGO'} )
aAdd( aSXB, {'SU5NW2','1','01','RE','Contatos','Contactos','Contacts','SU5'} )
aAdd( aSXB, {'SU5NW2','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', FwFldGet( ' + SIMPLES + 'NW2_CLIPG' + SIMPLES + ' ) + FwFldGet( ' + SIMPLES + 'NW2_LOJAPG' + SIMPLES + ' ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NW2','5','01','','','','','SU5->U5_CODCONT'} )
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

aAdd( aSX9, {'NW2','001','NW3','NW2_COD','NW3_CJCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW2','002','NXA','NW2_COD','NXA_CJCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','001','NW6','NW5_COD','NW6_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','002','NWM','NW5_COD','NWM_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','003','NT0','NW5_COD','NT0_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','004','NWL','NW5_COD','NWL_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','001','NWS','NW7_COD','NWS_CFCORR','S','1','N','','','S'} )
aAdd( aSX9, {'NW7','002','NSZ','NW7_COD','NSZ_CFCORR','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','003','NSY','NW7_COD','NSY_CCOMON','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','004','NSY','NW7_COD','NSY_CFCMUL','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','005','NSY','NW7_COD','NSY_CFCOR1','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','006','NSY','NW7_COD','NSY_CFCOR2','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','007','NSY','NW7_COD','NSY_CFCORC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','008','NSY','NW7_COD','NSY_CFCORT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','009','NSY','NW7_COD','NSY_CFJUR1','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','010','NSY','NW7_COD','NSY_CFMUL2','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','011','NSY','NW7_COD','NSY_CFMULC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','012','NSY','NW7_COD','NSY_CFMULT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','013','NSY','NW7_COD','NSY_FCJUR1','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','014','NSY','NW7_COD','NSY_FCJUR2','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','015','NSY','NW7_COD','NSY_FCJURC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','016','NSY','NW7_COD','NSY_FCJURO','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','017','NSY','NW7_COD','NSY_FCJURT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','018','NT2','NW7_COD','NT2_CCOMON','S','1','N','','S','S'} )
aAdd( aSX9, {'NWU','001','NT4','NWU_COD','NT4_CCONCE','S','1','N','','S','S'} )
aAdd( aSX9, {'NWV','001','NWX','NWV_COD','NWX_CGENER','S','1','N','','S','S'} )
aAdd( aSX9, {'NWY','001','NWU','NWY_COD','NWU_CAREA','S','1','N','','S','S'} )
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
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNW0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo time-sheet' )

PutHelp( "PNW0_CTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNW0_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Pre-Fatura Conf' )

PutHelp( "PNW0_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Fatura' )

PutHelp( "PNW0_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNW0_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do WO' )

PutHelp( "PNW0_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cancelada' )

PutHelp( "PNW0_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNW0_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Cotacao' )

PutHelp( "PNW0_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Cotacao 2' )

PutHelp( "PNW0_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Time-Sheet' )

PutHelp( "PNW0_DATATS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DATATS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNW0_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo participante revis' )

PutHelp( "PNW0_CPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome participante revisad' )

PutHelp( "PNW0_DPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNW0_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Loja' )

PutHelp( "PNW0_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNW0_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNW0_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNW0_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código participante lançado.' )

PutHelp( "PNW0_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Código participante lançado' )

PutHelp( "PNW0_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante lançado.' )

PutHelp( "PNW0_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora fracionada lançada' )

PutHelp( "PNW0_TEMPOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_TEMPOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora fracionada revisada' )

PutHelp( "PNW0_TEMPOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_TEMPOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda da tabela de honorários' )

PutHelp( "PNW0_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Símblo da moeda de honorários.' )

PutHelp( "PNW0_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da hora fracionada revisada.' )

PutHelp( "PNW0_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW0_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNW1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Time-Sheet' )

PutHelp( "PNW1_CTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_CTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do contrato' )

PutHelp( "PNW1_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do contrato' )

PutHelp( "PNW1_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNW1_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao de Codigo da loja' )

PutHelp( "PNW1_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNW1_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de % Rateio' )

PutHelp( "PNW1_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW1_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNW2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNW2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao' )

PutHelp( "PNW2_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DESC" )

aHlpPor := {}
aAdd( aHlpPor, "Descrição de JA056VLDVC('NW2_TIPO')" )

PutHelp( "PNW2_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Grupo' )

PutHelp( "PNW2_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Grupo' )

PutHelp( "PNW2_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do cliente' )

PutHelp( "PNW2_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da loja' )

PutHelp( "PNW2_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do cliente' )

PutHelp( "PNW2_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contrato Sugerido' )

PutHelp( "PNW2_CCONSU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CCONSU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Moeda' )

PutHelp( "PNW2_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Moeda' )

PutHelp( "PNW2_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Escritorio' )

PutHelp( "PNW2_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Escritorio' )

PutHelp( "PNW2_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Relatorio' )

PutHelp( "PNW2_CRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de  Descricao Relatorio' )

PutHelp( "PNW2_DRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Forma Pagamento' )

PutHelp( "PNW2_FPAGTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_FPAGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Do Banco' )

PutHelp( "PNW2_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Agencia' )

PutHelp( "PNW2_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Conta Corrente' )

PutHelp( "PNW2_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Banco' )

PutHelp( "PNW2_DBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Da Agencia' )

PutHelp( "PNW2_DAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código de Idioma da Pré-Fatura' )

PutHelp( "PNW2_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Idioma da Pré-Fatura' )

PutHelp( "PNW2_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Idioma Carta' )

PutHelp( "PNW2_CIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Idioma Carta' )

PutHelp( "PNW2_DIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Condicao Pagto' )

PutHelp( "PNW2_CCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Condicao Pagto' )

PutHelp( "PNW2_DCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contato' )

PutHelp( "PNW2_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Contato' )

PutHelp( "PNW2_DCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de fatura.' )

PutHelp( "PNW2_CTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de fatura' )

PutHelp( "PNW2_DTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Dia máximo para emissão da fatura.' )

PutHelp( "PNW2_DIAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DIAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do revisor' )

PutHelp( "PNW2_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do revisor' )

PutHelp( "PNW2_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do revisor' )

PutHelp( "PNW2_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Discrimina casos na fatura' )

PutHelp( "PNW2_DISCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_DISCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Título de faturamento' )

PutHelp( "PNW2_TITFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW2_TITFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNW3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Juncao Contratos' )

PutHelp( "PNW3_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW3_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Contrato' )

PutHelp( "PNW3_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW3_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Contrato' )

PutHelp( "PNW3_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW3_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNW4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Lancamento Tabelado' )

PutHelp( "PNW4_CLTAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CLTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição da Situacao' )

PutHelp( "PNW4_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Pre-fatura de Conferencia' )

PutHelp( "PNW4_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero Da Fatura' )

PutHelp( "PNW4_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNW4_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Wo' )

PutHelp( "PNW4_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Cancelada' )

PutHelp( "PNW4_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNW4_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao' )

PutHelp( "PNW4_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao' )

PutHelp( "PNW4_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Lancamento' )

PutHelp( "PNW4_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNW4_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Loja' )

PutHelp( "PNW4_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNW4_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do caso' )

PutHelp( "PNW4_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do caso' )

PutHelp( "PNW4_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo tipo de servico' )

PutHelp( "PNW4_CTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo servico' )

PutHelp( "PNW4_DTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo moeda honorarios' )

PutHelp( "PNW4_CMOEDH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CMOEDH" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Simblol moeda honorarios' )

PutHelp( "PNW4_DMOEDH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DMOEDH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de honorarios' )

PutHelp( "PNW4_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo moeda da Taxa' )

PutHelp( "PNW4_CMOEDT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CMOEDT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo moeda da Taxa' )

PutHelp( "PNW4_DMOEDT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DMOEDT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Taxa do servico' )

PutHelp( "PNW4_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data conclusão do lançamento.' )

PutHelp( "PNW4_DTCONC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DTCONC" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do participante lançado.' )

PutHelp( "PNW4_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante lançado' )

PutHelp( "PNW4_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante do lançamento' )
aAdd( aHlpPor, 'tabelado.' )

PutHelp( "PNW4_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW4_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial' )

PutHelp( "PNW5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Índice' )

PutHelp( "PNW5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Índice' )

PutHelp( "PNW5_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW5_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Índice (Diário ou Mensal)' )

PutHelp( "PNW5_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW5_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a tabela do indice é mutante,' )
aAdd( aHlpPor, 'ou seja, atualiza-se todos os indices' )
aAdd( aHlpPor, 'mês a mês' )

PutHelp( "PNW5_ATUTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW5_ATUTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNW6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do valor do índice' )

PutHelp( "PNW6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do índice do valor' )

PutHelp( "PNW6_CINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_CINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do índice do valor' )

PutHelp( "PNW6_DINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_DINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor' )

PutHelp( "PNW6_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do índice' )

PutHelp( "PNW6_DTINDI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_DTINDI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do lançamento' )

PutHelp( "PNW6_DTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_DTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do índice' )

PutHelp( "PNW6_PVALOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW6_PVALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNW7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo forma de correcao' )

PutHelp( "PNW7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao forma correcao' )

PutHelp( "PNW7_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW7_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Formula forma de correcao' )

PutHelp( "PNW7_FORMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW7_FORMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a forma de correção será' )
aAdd( aHlpPor, 'visível para o usuário ou não nos' )
aAdd( aHlpPor, 'cadastros' )

PutHelp( "PNW7_VISIV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW7_VISIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNW8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código valor atualizável' )

PutHelp( "PNW8_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cód Tabela' )

PutHelp( "PNW8_CTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição da tabela' )

PutHelp( "PNW8_DTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código de forma de correção.' )

PutHelp( "PNW8_CFORMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CFORMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descrição forma de correção.' )

PutHelp( "PNW8_DFORMA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DFORMA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do campo' )

PutHelp( "PNW8_CCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição do campo' )

PutHelp( "PNW8_DCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do campo de data' )

PutHelp( "PNW8_CDATA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CDATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição campo de data' )

PutHelp( "PNW8_DDATA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DDATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código campo atualizado' )

PutHelp( "PNW8_CCMPAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CCMPAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição camp atualizado' )

PutHelp( "PNW8_DCMPAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DCMPAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de data do juros' )

PutHelp( "PNW8_DJUROS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DJUROS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código campo data juros' )

PutHelp( "PNW8_CDATAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CDATAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr campo data juros' )

PutHelp( "PNW8_DDATAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DDATAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Campo data últ atualizaçã' )

PutHelp( "PNW8_CDATAU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CDATAU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc data últ atualização' )

PutHelp( "PNW8_DDATAU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DDATAU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do campo de multa' )

PutHelp( "PNW8_CMULTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CMULTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc campo multa' )

PutHelp( "PNW8_DMULTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DMULTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código da data da multa.' )

PutHelp( "PNW8_CDTMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CDTMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descrição da data da multa.' )

PutHelp( "PNW8_DDTMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DDTMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do valor da multa' )
aAdd( aHlpPor, 'atualizado.' )

PutHelp( "PNW8_MULATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_MULATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descrição da multa atualizada.' )

PutHelp( "PNW8_DMULAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DMULAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo onde será salvo o valor da' )
aAdd( aHlpPor, 'correção monetária (utilizado para' )
aAdd( aHlpPor, 'rotina de provisão)' )

PutHelp( "PNW8_CCORRM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CCORRM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo onde será salvo o' )
aAdd( aHlpPor, 'valor da correção monetária (utilizado' )
aAdd( aHlpPor, 'para rotina de provisão)' )

PutHelp( "PNW8_DCORRM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DCORRM" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo onde será salvo o valor de juros' )
aAdd( aHlpPor, '(utilizado para rotina de provisão)' )

PutHelp( "PNW8_CJUROS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CJUROS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo onde será salvo o' )
aAdd( aHlpPor, 'valor de juros (utilizado para rotina de' )
aAdd( aHlpPor, 'provisão)' )

PutHelp( "PNW8_DVJURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DVJURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de Somatória do Valor Atualizado' )
aAdd( aHlpPor, '+' )
aAdd( aHlpPor, 'Valor Multa + Valor Juros sem' )
aAdd( aHlpPor, 'atualização.' )

PutHelp( "PNW8_CTOTOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CTOTOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descriçao do Total Origem.' )

PutHelp( "PNW8_DTOTOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DTOTOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de somatória dos campos valor' )
aAdd( aHlpPor, 'pedido atualizado + juros + multa' )

PutHelp( "PNW8_CTOTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_CTOTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Total Atual' )

PutHelp( "PNW8_DTOTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW8_DTOTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da  filial' )

PutHelp( "PNW9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNW9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNW9_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da data' )

PutHelp( "PNW9_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CESCR' )

PutHelp( "PNW9_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo DESCR' )

PutHelp( "PNW9_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NW9_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Contato' )

PutHelp( "PNWA_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWA_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Especialidade' )

PutHelp( "PNWA_CESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWA_CESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Especialidade' )

PutHelp( "PNWA_DESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWA_DESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de filial do sistema.' )

PutHelp( "PNWB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do assunto jurídico.' )

PutHelp( "PNWB_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ordem do lançamento do extrato.' )

PutHelp( "PNWB_ORDEM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_ORDEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de data inicual do lançamento.' )

PutHelp( "PNWB_DTINIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_DTINIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de data final do lançamento.' )

PutHelp( "PNWB_DTFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_DTFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de tipo do lançamento.' )

PutHelp( "PNWB_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de valor.' )

PutHelp( "PNWB_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de valor atualizado.' )

PutHelp( "PNWB_VALORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_VALORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Garantia/Alvará' )

PutHelp( "PNWB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNWC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela de Exito' )

PutHelp( "PNWC_CEXITO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CEXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNWC_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Pre-fatura' )

PutHelp( "PNWC_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Fatura' )

PutHelp( "PNWC_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNWC_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do WO' )

PutHelp( "PNWC_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Cancelada' )

PutHelp( "PNWC_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNWC_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao 1' )

PutHelp( "PNWC_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao 2' )

PutHelp( "PNWC_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNWC_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Loja' )

PutHelp( "PNWC_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNWC_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNWC_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNWC_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero da Parcela' )

PutHelp( "PNWC_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Vencimento' )

PutHelp( "PNWC_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNWC_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNWC_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Parcela' )

PutHelp( "PNWC_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWC_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNWD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fatura Adicional' )

PutHelp( "PNWD_CFTADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CFTADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao' )

PutHelp( "PNWD_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Pre-fatura' )

PutHelp( "PNWD_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Fatura' )

PutHelp( "PNWD_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Escritorio' )

PutHelp( "PNWD_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do WO' )

PutHelp( "PNWD_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cancelada?' )

PutHelp( "PNWD_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Usuario' )

PutHelp( "PNWD_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação da moeda dos honorários.' )

PutHelp( "PNWD_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação da moeda de faturamento' )

PutHelp( "PNWD_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação da moeda das Despesas.' )

PutHelp( "PNWD_COTAC3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_COTAC3" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação para a moeda dos Tabelados' )

PutHelp( "PNWD_COTAC4", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_COTAC4" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNWD_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Loja' )

PutHelp( "PNWD_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNWD_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero da Parcela' )

PutHelp( "PNWD_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Ref Ini Honorarios' )

PutHelp( "PNWD_DTINIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DTINIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data ref Fim Honorarios' )

PutHelp( "PNWD_DTFIMH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DTFIMH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Moeda Honorarios' )

PutHelp( "PNWD_CMOE1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CMOE1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo Moeda Honorarios' )

PutHelp( "PNWD_DMOE1 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DMOE1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor de Honorarios' )

PutHelp( "PNWD_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Ref Ini Despesas' )

PutHelp( "PNWD_DTINID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DTINID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data ref Fim Despesas' )

PutHelp( "PNWD_DTFIMD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DTFIMD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Moeda Despesas' )

PutHelp( "PNWD_CMOE2 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_CMOE2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo Moeda Despesas' )

PutHelp( "PNWD_DMOE2 ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_DMOE2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de Despesas da Fatura Adicional.' )

PutHelp( "PNWD_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor de Despesas' )

PutHelp( "PNWD_VALORD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWD_VALORD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNWE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fixo' )

PutHelp( "PNWE_CFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao' )

PutHelp( "PNWE_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Da Pre-fatura' )

PutHelp( "PNWE_PRECNF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_PRECNF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Fatura' )

PutHelp( "PNWE_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Escritorio' )

PutHelp( "PNWE_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do WO' )

PutHelp( "PNWE_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cancelada?' )

PutHelp( "PNWE_CANC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Usuario' )

PutHelp( "PNWE_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNWE_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Contrato' )

PutHelp( "PNWE_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero da Parcela' )

PutHelp( "PNWE_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de Vencimento' )

PutHelp( "PNWE_DATAVE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DATAVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data ref Inicial' )

PutHelp( "PNWE_DATAIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DATAIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Ref Final' )

PutHelp( "PNWE_DATAFI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DATAFI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Moeda' )

PutHelp( "PNWE_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo da Moeda' )

PutHelp( "PNWE_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Base' )

PutHelp( "PNWE_VALORB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_VALORB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de  Valor Atualizado' )

PutHelp( "PNWE_VALORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_VALORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data da Atualizacao' )

PutHelp( "PNWE_DATAAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_DATAAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 1' )

PutHelp( "PNWE_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 2' )

PutHelp( "PNWE_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWE_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNWF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Controle Adto' )

PutHelp( "PNWF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Inclusao' )

PutHelp( "PNWF_DATAIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DATAIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Inclusao' )

PutHelp( "PNWF_USRINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_USRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo grupo de clientes' )

PutHelp( "PNWF_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao grupo clientes' )

PutHelp( "PNWF_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Cliente' )

PutHelp( "PNWF_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Loja' )

PutHelp( "PNWF_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNWF_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Caso para o qual foi' )
aAdd( aHlpPor, 'solicitado o adiantamento (apenas' )
aAdd( aHlpPor, 'informativo).' )

PutHelp( "PNWF_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Título do Caso para o qual foi' )
aAdd( aHlpPor, 'solicitado o adiantamento.' )

PutHelp( "PNWF_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente de Adiantemento.' )

PutHelp( "PNWF_CCLIAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CCLIAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja do Cliente de' )
aAdd( aHlpPor, 'Adiantamento.' )

PutHelp( "PNWF_CLOJAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CLOJAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente de Adiantamento.' )

PutHelp( "PNWF_DCLIAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DCLIAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Adiantamento: 1-Despesas,' )
aAdd( aHlpPor, '2-Honorários ou 3-Ambos.' )

PutHelp( "PNWF_TPADI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_TPADI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Moeda' )

PutHelp( "PNWF_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sigla da Moeda' )

PutHelp( "PNWF_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Adto' )

PutHelp( "PNWF_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao' )

PutHelp( "PNWF_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo Gerado?' )

PutHelp( "PNWF_TITGER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_TITGER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero Titulo' )

PutHelp( "PNWF_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Vencimento do título provisório.' )

PutHelp( "PNWF_TITPRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_TITPRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Historico' )

PutHelp( "PNWF_HIST  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_HIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Vencimento do título provisório.' )

PutHelp( "PNWF_VENCTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_VENCTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Banco para adto.' )

PutHelp( "PNWF_BANCO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_BANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Agencia do banco' )

PutHelp( "PNWF_AGENCI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_AGENCI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Conta corrente no banco' )

PutHelp( "PNWF_CONTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Escrit' )

PutHelp( "PNWF_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWF_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNWG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cajuri' )

PutHelp( "PNWG_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Follow-Up' )

PutHelp( "PNWG_CODFOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_CODFOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Follow-Up' )

PutHelp( "PNWG_DTFLWP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_DTFLWP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora do Follow-up' )

PutHelp( "PNWG_HORA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_HORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Follow-Up' )

PutHelp( "PNWG_TPCOMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_TPCOMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Resultado' )

PutHelp( "PNWG_STATUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_STATUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Responsavel' )

PutHelp( "PNWG_NOMRES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_NOMRES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao local trabalho' )

PutHelp( "PNWG_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Inclusão' )

PutHelp( "PNWG_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuario de Inclusão' )

PutHelp( "PNWG_USRINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_USRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da alteração' )

PutHelp( "PNWG_DTALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_DTALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuario Alteracao' )

PutHelp( "PNWG_USRALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_USRALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Cliente' )

PutHelp( "PNWG_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja Cliente' )

PutHelp( "PNWG_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Razao Social' )

PutHelp( "PNWG_NREDUZ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_NREDUZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Caso' )

PutHelp( "PNWG_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Titulo do Caso' )

PutHelp( "PNWG_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Processo' )

PutHelp( "PNWG_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Rito' )

PutHelp( "PNWG_DRITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWG_DRITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNWL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código Seqüencial' )

PutHelp( "PNWL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código do cliente' )

PutHelp( "PNWL_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código da loja' )

PutHelp( "PNWL_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNWL_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código do caso' )

PutHelp( "PNWL_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Título do Caso' )

PutHelp( "PNWL_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a condição de êxito, onde' )
aAdd( aHlpPor, '1=Percentual, 2=Faixa de Valor, 3=Faixa' )
aAdd( aHlpPor, 'de Anos (Data de Distribuição),' )
aAdd( aHlpPor, '4=Percentual (com Limite de Valor) e' )
aAdd( aHlpPor, '5=Valor Fechado.' )

PutHelp( "PNWL_CONDEX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_CONDEX" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o percentual de cobrança do' )
aAdd( aHlpPor, 'êxito.' )

PutHelp( "PNWL_PERCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_PERCEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o valor inicial quando utilizada' )
aAdd( aHlpPor, 'a condição de êxito por faixa de valor.' )

PutHelp( "PNWL_VALINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_VALINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o valor final quando utilizada a' )
aAdd( aHlpPor, 'condição de êxito por faixa de valor.' )

PutHelp( "PNWL_VALFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_VALFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o ano inicial quando utilizada a' )
aAdd( aHlpPor, 'condição de êxito por faixa de anos.' )

PutHelp( "PNWL_ANOINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_ANOINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o ano final quando utilizada a' )
aAdd( aHlpPor, 'condição de êxito por faixa de anos.' )

PutHelp( "PNWL_ANOFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_ANOFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o valor limite quando utilizada a' )
aAdd( aHlpPor, 'condição de êxito por percentual com' )
aAdd( aHlpPor, 'limite de valor.' )

PutHelp( "PNWL_VALLIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_VALLIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data base quando utilizada a' )
aAdd( aHlpPor, 'condição de êxito por valor fechado.' )

PutHelp( "PNWL_DTBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_DTBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o valor fechado quando utilizada' )
aAdd( aHlpPor, 'a condição de êxito por valor fechado.' )

PutHelp( "PNWL_VALFEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_VALFEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Correção' )

PutHelp( "PNWL_TPCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_TPCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código do índice' )

PutHelp( "PNWL_CINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_CINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do índice' )

PutHelp( "PNWL_DINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_DINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Exibe o valor corrigido quando for' )
aAdd( aHlpPor, 'utilizado índice de correção.' )

PutHelp( "PNWL_VALCOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWL_VALCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial' )

PutHelp( "PNWM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Lançamento Tabelado em Lote' )

PutHelp( "PNWM_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Grupo de Cliente' )

PutHelp( "PNWM_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Grupo de Cliente' )

PutHelp( "PNWM_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Cliente' )

PutHelp( "PNWM_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Loja' )

PutHelp( "PNWM_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente' )

PutHelp( "PNWM_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Contrato de Referência' )

PutHelp( "PNWM_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do contrato' )

PutHelp( "PNWM_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de Servicos' )

PutHelp( "PNWM_QUANT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_QUANT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Tipo de Serviço Tabelado' )

PutHelp( "PNWM_CTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Serviço Tabelado' )

PutHelp( "PNWM_DTPSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DTPSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNWM_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Formula p/ Preenchimento' )

PutHelp( "PNWM_FORMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_FORMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Moeda' )

PutHelp( "PNWM_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda' )

PutHelp( "PNWM_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Base' )

PutHelp( "PNWM_VLBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_VLBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Base' )

PutHelp( "PNWM_DTBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DTBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Correção' )

PutHelp( "PNWM_TPCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_TPCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód Índice' )

PutHelp( "PNWM_CINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Índice' )

PutHelp( "PNWM_DINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Atualizado' )

PutHelp( "PNWM_VLATUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_VLATUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNWM_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNWM_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Participante' )

PutHelp( "PNWM_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano Mês Inicial' )

PutHelp( "PNWM_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano Mês Final' )

PutHelp( "PNWM_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Dia da Geração' )

PutHelp( "PNWM_DIAGER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_DIAGER" )

aHlpPor := {}
aAdd( aHlpPor, 'Periodicidade de Cobrança' )

PutHelp( "PNWM_PERCOB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_PERCOB" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'de alteração' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNWM_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Participante alteração' )

PutHelp( "PNWM_ALTPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_ALTPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Participante' )

PutHelp( "PNWM_ALTPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_ALTPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Alteração' )

PutHelp( "PNWM_ALTDT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_ALTDT" )

aHlpPor := {}
aAdd( aHlpPor, 'Periodicidade de Correção' )

PutHelp( "PNWM_PERCOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_PERCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora Alteração' )

PutHelp( "PNWM_ALTHR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWM_ALTHR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Lote' )

PutHelp( "PNWN_CLOTE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_CLOTE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Caso' )

PutHelp( "PNWN_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Título do Caso' )

PutHelp( "PNWN_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNWN_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do Participante' )

PutHelp( "PNWN_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Atualização do atusx conforme dif com' )
aAdd( aHlpPor, 'base padrão.' )

PutHelp( "PNWN_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Contrato' )

PutHelp( "PNWN_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWN_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do correspondente da restrição,' )
aAdd( aHlpPor, 'com acesso aos andamentos' )

PutHelp( "PNWO_CCONF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWO_CCONF" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente da restrição' )

PutHelp( "PNWO_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWO_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do cliente da restrição' )

PutHelp( "PNWO_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWO_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Razão social do cliente da restrição' )

PutHelp( "PNWO_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWO_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNWP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da configuração da restrição' )

PutHelp( "PNWP_CCONF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CCONF" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da rotina que será configurado o' )
aAdd( aHlpPor, 'acesso' )

PutHelp( "PNWP_CROT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome da rotina que será configurado o' )
aAdd( aHlpPor, 'acesso' )

PutHelp( "PNWP_DROT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_DROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a rotina terá a opção de' )
aAdd( aHlpPor, 'Visualizar' )

PutHelp( "PNWP_CVISU ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CVISU" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a rotina terá a opção de' )
aAdd( aHlpPor, 'Incluir' )

PutHelp( "PNWP_CINCLU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CINCLU" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a rotina terá a opção de' )
aAdd( aHlpPor, 'Alterar' )

PutHelp( "PNWP_CALTER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CALTER" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a rotina terá a opção de' )
aAdd( aHlpPor, 'Excluir' )

PutHelp( "PNWP_CEXCLU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWP_CEXCLU" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de codigo do processo.' )

PutHelp( "PNWQ_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Cliente' )

PutHelp( "PNWQ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente' )

PutHelp( "PNWQ_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do  Desdobramento' )

PutHelp( "PNWQ_PROCO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_PROCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do Processo' )

PutHelp( "PNWQ_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Advogado' )

PutHelp( "PNWQ_DADVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DADVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Parte Contraria' )

PutHelp( "PNWQ_NOMEPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_NOMEPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Parte Contraria' )

PutHelp( "PNWQ_DADVPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Parte Contraria' )

PutHelp( "PNWQ_NOMEPI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_NOMEPI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Publicação' )

PutHelp( "PNWQ_DTPUBL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DTPUBL" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação' )

PutHelp( "PNWQ_OBSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_OBSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Texto Publicação' )

PutHelp( "PNWQ_TEXTO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_TEXTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Status do relacionamento da publicação' )
aAdd( aHlpPor, 'com o processo.' )

PutHelp( "PNWQ_STATUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_STATUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Diário Oficial (ex: São Paulo' )
aAdd( aHlpPor, 'Estadual - Caderno 4)' )

PutHelp( "PNWQ_FONTE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_FONTE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNWQ_CODIGO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_CODIGO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Relacionamento' )

PutHelp( "PNWQ_DTALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DTALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Chegada' )

PutHelp( "PNWQ_DTCHEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWQ_DTCHEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Assunto Juridico' )

PutHelp( "PNWR_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Cliente' )

PutHelp( "PNWR_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Cliente' )

PutHelp( "PNWR_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Processo Origem' )

PutHelp( "PNWR_PROCOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_PROCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Processo.' )

PutHelp( "PNWR_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Instancia' )

PutHelp( "PNWR_INSTAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_INSTAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Foro' )

PutHelp( "PNWR_DFORO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_DFORO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente' )

PutHelp( "PNWR_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Advogado' )

PutHelp( "PNWR_ADVOG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_ADVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Advogado Parte Contraria' )

PutHelp( "PNWR_ADVPC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_ADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Parte Interessada' )

PutHelp( "PNWR_PARTIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_PARTIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Acao' )

PutHelp( "PNWR_DTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_DTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Area' )

PutHelp( "PNWR_AREA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_AREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cidade' )

PutHelp( "PNWR_CIDADE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_CIDADE" )

aHlpPor := {}
aAdd( aHlpPor, 'Cidade UF' )

PutHelp( "PNWR_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWR_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'FIlial do Sistema' )

PutHelp( "PNWS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da forma de correcao.' )

PutHelp( "PNWS_CFCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWS_CFCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de percentual de juros a ser' )
aAdd( aHlpPor, 'aplicado.' )

PutHelp( "PNWS_PERCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWS_PERCEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Inicial' )

PutHelp( "PNWS_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWS_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Final' )

PutHelp( "PNWS_DTFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWS_DTFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de codigo sequencial' )

PutHelp( "PNWT_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de codigo sequencial' )

PutHelp( "PNWT_FLAG  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_FLAG" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do Envio' )

PutHelp( "PNWT_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora do Envio' )

PutHelp( "PNWT_HORA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_HORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Metodo' )

PutHelp( "PNWT_METO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_METO" )

aHlpPor := {}
aAdd( aHlpPor, 'Operacao Executada' )

PutHelp( "PNWT_OPER  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_OPER" )

aHlpPor := {}
aAdd( aHlpPor, 'Id Envio' )

PutHelp( "PNWT_IDENV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_IDENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Id Gerado' )

PutHelp( "PNWT_IDGER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_IDGER" )

aHlpPor := {}
aAdd( aHlpPor, 'Observacao' )

PutHelp( "PNWT_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'XML Envio' )

PutHelp( "PNWT_XML   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWT_XML" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, "ExistCpo('NSZ',M->NWU_CAJURI,1)" )

PutHelp( "PNWU_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequencial' )

PutHelp( "PNWU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código gênero' )

PutHelp( "PNWU_CGENER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_CGENER" )

aHlpPor := {}
aAdd( aHlpPor, 'Código gênero' )

PutHelp( "PNWU_DGENER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DGENER" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da espécie' )

PutHelp( "PNWU_CESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_CESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Especie' )

PutHelp( "PNWU_DESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome de Estado' )

PutHelp( "PNWU_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo de Municipio' )

PutHelp( "PNWU_CMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_CMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Municipio' )

PutHelp( "PNWU_DMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Area' )

PutHelp( "PNWU_CAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_CAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Area' )

PutHelp( "PNWU_DAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Contrato' )

PutHelp( "PNWU_NUM   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_NUM" )

aHlpPor := {}
aAdd( aHlpPor, 'Prazo Outorga' )

PutHelp( "PNWU_PRAZOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_PRAZOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo Prazo' )

PutHelp( "PNWU_TPPRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_TPPRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Prazo Renovacao' )

PutHelp( "PNWU_PRAZOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_PRAZOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Prazo Minimo' )

PutHelp( "PNWU_PRAZOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_PRAZOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Inicio da Outorga' )

PutHelp( "PNWU_DTINIO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTINIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Vencimento Outorga' )

PutHelp( "PNWU_DTVENO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTVENO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Inicio Protocolo' )

PutHelp( "PNWU_DTINIP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTINIP" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Final Protocolo' )

PutHelp( "PNWU_DTFIMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTFIMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Renovacao Interna' )

PutHelp( "PNWU_DTRENI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTRENI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Protocolo' )

PutHelp( "PNWU_DTPROT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTPROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Status Ministerio' )

PutHelp( "PNWU_DTSTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTSTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Status Ministerio' )

PutHelp( "PNWU_STATUS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_STATUS" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Status Agencia' )

PutHelp( "PNWU_DTSTSA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTSTSA" )

aHlpPor := {}
aAdd( aHlpPor, 'Status Agencia' )

PutHelp( "PNWU_STATSA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_STATSA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Status Casa Civil' )

PutHelp( "PNWU_DTSTSC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTSTSC" )

aHlpPor := {}
aAdd( aHlpPor, 'Status Casa Civil' )

PutHelp( "PNWU_STATSC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_STATSC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Status Congresso' )

PutHelp( "PNWU_DTSTSG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_DTSTSG" )

aHlpPor := {}
aAdd( aHlpPor, 'Status Congresso' )

PutHelp( "PNWU_STTUSC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWU_STTUSC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema.' )

PutHelp( "PNWV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Sequencial do Sistema.' )

PutHelp( "PNWV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Gênero.' )

PutHelp( "PNWV_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Prazo para o vencimento do gênero.' )

PutHelp( "PNWV_PRAZO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_PRAZO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indicação do Prazo do Gênero, A = Anos,' )
aAdd( aHlpPor, 'M = Meses.' )

PutHelp( "PNWV_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de gênero (1=Rádio;2=TV)' )

PutHelp( "PNWV_TIPOG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWV_TIPOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )

PutHelp( "PNWW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequencial da tabela.' )

PutHelp( "PNWW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Gênero.' )

PutHelp( "PNWW_CGENER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWW_CGENER" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Usuário do sistema.' )

PutHelp( "PNWW_CUSUAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWW_CUSUAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do usuário selecionado.' )

PutHelp( "PNWW_DUSUAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWW_DUSUAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema.' )

PutHelp( "PNWX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequencial.' )

PutHelp( "PNWX_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Espécie.' )

PutHelp( "PNWX_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Gênero.' )

PutHelp( "PNWX_CGENER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_CGENER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Genero.' )

PutHelp( "PNWX_DGENER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_DGENER" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de espécie' )
aAdd( aHlpPor, '(1=UHF;2=VHF;3=OM;4=FM;5=OT;6=OC), sendo' )
aAdd( aHlpPor, 'UHF, VHF, Onda Média, Frequência' )
aAdd( aHlpPor, 'Modular, Onda Tropical e Onda Curta' )

PutHelp( "PNWX_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWX_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Sequencial' )

PutHelp( "PNWY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da area de abrangencia.' )

PutHelp( "PNWY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de abrangência' )
aAdd( aHlpPor, '(1=Local;2=Regional;3=Nacional)' )

PutHelp( "PNWY_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWY_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNWZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do WO de Despesas' )

PutHelp( "PNWZ_CODWO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CODWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente' )

PutHelp( "PNWZ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Cliente' )

PutHelp( "PNWZ_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Caso' )

PutHelp( "PNWZ_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Despesa' )

PutHelp( "PNWZ_CTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda da Despesa' )

PutHelp( "PNWZ_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do WO' )

PutHelp( "PNWZ_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NWZ_VALOR" )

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
