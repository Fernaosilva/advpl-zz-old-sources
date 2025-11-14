#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118C
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118C( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118C", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118C" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118C" )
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
			MsgStop( "Atualização não Realizada.", "JUR118C" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118C" )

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

aAdd( aSX2, {'NT0',cPath,'NT0'+cEmpr,'Contratos do Faturamento','Contratos de la Facturacion','Invoicing Contracts',0,'C','','','N','NT0_FILIAL+NT0_COD','C','C',77} )
aAdd( aSX2, {'NT1',cPath,'NT1'+cEmpr,'Vencimentos do Contrato (fixo)','Vtos. del Contrato (fijo)','Contract Due Dates (fixed)',0,'C','','','N','NT1_FILIAL+NT1_SEQUEN','C','C',77} )
aAdd( aSX2, {'NT2',cPath,'NT2'+cEmpr,'Garantia / Alvara','Garantia / Autorizacion','Guarantee/Permit',0,'C','','','N','NT2_FILIAL+NT2_CAJURI+NT2_COD','C','C',76} )
aAdd( aSX2, {'NT3',cPath,'NT3'+cEmpr,'DESPESA JURIDICA','GASTO JURIDICO','LEGAL EXPENSE',0,'C','','','N','NT3_FILIAL+NT3_CAJURI+NT3_COD','C','C',76} )
aAdd( aSX2, {'NT4',cPath,'NT4'+cEmpr,'Andamento','En proceso','Proceedings',0,'C','','','N','NT4_FILIAL+NT4_COD','C','C',76} )
aAdd( aSX2, {'NT5',cPath,'NT5'+cEmpr,'TITULO DO CONTRATO POR IDIOMA','TITULO DELCONTRATO POR IDIOMA','CONTRACT TITLE BY LANGUAGE',0,'C','','','N','NT5_FILIAL+NT5_COD','C','C',77} )
aAdd( aSX2, {'NT7',cPath,'NT7'+cEmpr,'Título do Caso por Idioma	','Título de Caso por Idioma	','Case Title per Language',0,'C','','','N','NT7_FILIAL+NT7_COD','C','C',77} )
aAdd( aSX2, {'NT8',cPath,'NT8'+cEmpr,'Item do Cabeç.Config. de email','Item del Encab Config de email','E-mail Conf.Header Item',0,'C','','','N','NT8_FILIAL+NT8_CODCAB+NT8_CODITE','C','C',76} )
aAdd( aSX2, {'NT9',cPath,'NT9'+cEmpr,'Envolvidos','Involucrados','Involved Parties',0,'C','','','N','NT9_FILIAL+NT9_COD','C','C',76} )
aAdd( aSX2, {'NTA',cPath,'NTA'+cEmpr,'Follow-ups','Follow-ups','Follow-ups',0,'C','','','N','NTA_FILIAL+NTA_COD','C','C',76} )
aAdd( aSX2, {'NTB',cPath,'NTB'+cEmpr,'Local de Trabalho','Lugar de Trabajo','Work Place',0,'C','','','N','NTB_FILIAL+NTB_COD','C','C',76} )
aAdd( aSX2, {'NTC',cPath,'NTC'+cEmpr,'Histórico Correspondente','Historial Correspondiente','Related History',0,'C','','','N','NTC_FILIAL+NTC_COD','C','C',76} )
aAdd( aSX2, {'NTD',cPath,'NTD'+cEmpr,'Amarração Juiz X Comarca','Vinculacion Juez vs Jurisdicci','Judge X City Biding',0,'C','','','N','NTD_FILIAL+NTD_CODJUI+NTD_CCOMAR+NTD_CFORO+NTD_CVARA','C','C',76} )
aAdd( aSX2, {'NTE',cPath,'NTE'+cEmpr,'Resp Follow-up','Resp.Follow-up','Follow-up Answer',0,'C','','','N','NTE_FILIAL+NTE_CFLWP+NTE_CPART','C','C',76} )
aAdd( aSX2, {'NTF',cPath,'NTF'+cEmpr,'Avaliação Particip','Evaluacion Particip','Partic.Evaluation',0,'C','','','N','NTF_FILIAL+NTF_COD','C','C',76} )
aAdd( aSX2, {'NTG',cPath,'NTG'+cEmpr,'Especialidade x Correspondente','Especialidad vs Correspondient','Specialty x Correspondent',0,'C','','','N','NTG_FILIAL+NTG_CCORRE+NTG_LCORRE+NTG_CESPEC','C','C',76} )
aAdd( aSX2, {'NTH',cPath,'NTH'+cEmpr,'Campos Contrato do Tp de Hon','Campos Contrato del Tp de Hon','Fields Contracts of Fee Type',0,'C','','','N','NTH_FILIAL+NTH_CTPHON+NTH_CAMPO','C','C',77} )
aAdd( aSX2, {'NTI',cPath,'NTI'+cEmpr,'PARCELAMENTO REALIZADO NA EMIS','CUOTAS REALIZADO EN EMISION','INSTALLMENTS UPON ISSUE',0,'C','','','N','NTI_FILIAL+NTI_CCONTR+STR(NTI_PARCEL)','C','C',76} )
aAdd( aSX2, {'NTJ',cPath,'NTJ'+cEmpr,'Tipos de Atividade Não Cobráve','Tipos de Actividad No Cobrabl','Types of Non-collectible Activ',0,'C','','','N','NTJ_FILIAL+NTJ_CCONTR+NTJ_CTPATV','C','C',77} )
aAdd( aSX2, {'NTK',cPath,'NTK'+cEmpr,'Tipos de despesas Não Cobrávei','Tipos de gastos no cobrables','Types of Non-chargeable Expens',0,'C','','','N','NTK_FILIAL+NTK_CCONTR+NTK_CTPDSP','C','C',77} )
aAdd( aSX2, {'NTL',cPath,'NTL'+cEmpr,'Grupos Ts / Participante.','Grupos Ts / Participante.','Ts/Participant Groups',0,'C','','','N','NTL_FILIAL+NTL_CPART','C','C',77} )
aAdd( aSX2, {'NTM',cPath,'NTM'+cEmpr,'Grupos de Revisores de Ts','Grupos de Revisores de Ts','Groups of Reviewers of Ts',0,'C','','','N','NTM_FILIAL+NTM_COD','C','C',77} )
aAdd( aSX2, {'NTN',cPath,'NTN'+cEmpr,'MOEDAS BLOQUEADAS P FATURA','MONEDAS BLOQUEADAS P FACTURA','CURRENCIES BLOCKED FOR INVOICE',0,'C','','','N','NTN_FILIAL+NTN_COD','C','C',77} )
aAdd( aSX2, {'NTO',cPath,'NTO'+cEmpr,'Excecoes Groupos Ts','Excep Grupos Ts','Ts Group Exceptions',0,'C','','','N','NTO_FILIAL+NTO_CPART+NTO_CPART2','C','C',77} )
aAdd( aSX2, {'NTP',cPath,'NTP'+cEmpr,'Localidade Esc. p/ Cliente','Localidad Esc. p/ Cliente','Firm Location per Customer',0,'C','','','N','NTP_FILIAL+NTP_COD','C','C',77} )
aAdd( aSX2, {'NTQ',cPath,'NTQ'+cEmpr,'Escritório E-Billing','Oficina E-Billing','E-Billing Office',0,'C','','','N','NTQ_FILIAL+NTQ_CESCR+NTQ_CEMP','C','C',77} )
aAdd( aSX2, {'NTR',cPath,'NTR'+cEmpr,'Faixa de Faturamento','Rango de Facturacion','Revenue Range',0,'C','','','N','NTR_FILIAL+NTR_COD','C','C',77} )
aAdd( aSX2, {'NTS',cPath,'NTS'+cEmpr,'Hist . Valores dos serviços','Hist . Valores de los servicio','Service Value Hist.',0,'C','','','N','NTS_FILIAL+NTS_CTAB+NTS_CHIST+NTS_COD','C','C',77} )
aAdd( aSX2, {'NTT',cPath,'NTT'+cEmpr,'Hist. Exceção por participante','Hist. Excepcion por particip.','Exception per Participant Hist',0,'C','','','N','NTT_FILIAL+NTT_CTAB+NTT_CHIST+NTT_COD','C','C',77} )
aAdd( aSX2, {'NTU',cPath,'NTU'+cEmpr,'HIST. HONORÁRIOS POR CATEGORIA','HIST. HONORARIOS POR CATEGORIA','FEE HISTORY PER CATEGORY',0,'C','','','N','NTU_FILIAL+NTU_CTAB+NTU_CHIST+NTU_COD','C','C',77} )
aAdd( aSX2, {'NTV',cPath,'NTV'+cEmpr,'HIST.TABELA DE HONORÁRIOS','HIST.TABLA DE HONORARIOS','FEE TABLE HISTORY',0,'C','','','N','NTV_FILIAL+NTV_CTAB+NTV_COD','C','C',77} )
aAdd( aSX2, {'NTW',cPath,'NTW'+cEmpr,'Tipo de Ação Não Cobráveis','Tipo de Accion No Cobrable','Type of Non-collectible Action',0,'C','','','N','NTW_FILIAL+NTW_CCONTR+NTW_CTIPAC','C','C',77} )
aAdd( aSX2, {'NTX',cPath,'NTX'+cEmpr,'Ausências dos Profissionais','Ausencias de los Profesionales','Absences of Professionals',0,'C','','','N','NTX_FILIAL+DTOS(NTX_DATAI)+DTOS(NTX_DATAF)+NTX_CPART','C','C',77} )
aAdd( aSX2, {'NTY',cPath,'NTY'+cEmpr,'Legendas de Rotinas','Leyendas de Rutinas','Routine Captions',0,'C','','','N','NTY_FILIAL+NTY_TABELA+NTY_FUNCAO+NTY_SEQ','C','C',77} )
aAdd( aSX2, {'NTZ',cPath,'NTZ'+cEmpr,'Regras de Preenchimento','Reglas de Rellenado','Filling Rules',0,'C','','','N','NTZ_FILIAL+NTZ_ORIGEM+NTZ_DESTIN+NTZ_FUNCAO','C','C',77} )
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


aAdd( aSX3, {{'NT0',.T.},{'01',.T.},{'NT0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'02',.T.},{'NT0_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do contrato',.T.},{'Codigo del contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistChav('NT0',M->NT0_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NT0","NT0_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'03',.T.},{'NT0_NOME',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do contrato',.T.},{'Descripcion del contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'04',.T.},{'NT0_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grp Cli',.T.},{'Cod Grp Cli',.T.},{'CustGrpCode',.T.},{'Código Grupo de Clientes',.T.},{'Codigo Grupo de Clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(ISINCALLSTACK('JURA162'), NSZ->NSZ_CGRCLI,'')",.T.},{'ACY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'05',.T.},{'NT0_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grp Cli',.T.},{'Desc Grp Cli',.T.},{'Cust Grp Des',.T.},{'Descricao Grupo Clientes',.T.},{'Descripcion Grupo Cliente',.T.},{'Customer Group Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA096VACY()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY",1,XFILIAL("ACY")+NT0->NT0_CGRPCL,"ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'06',.T.},{'NT0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cl Principal',.T.},{'Cl Principal',.T.},{'MainCustomer',.T.},{'Cliente Principal',.T.},{'Cliente Principal',.T.},{'Main Customer',.T.},{'@!',.T.},{'Vazio().Or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(ISINCALLSTACK('JURA162'), NSZ->NSZ_CCLIEN,'')",.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'07',.T.},{'NT0_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Codigo da loja',.T.},{'Codigo de Tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'Vazio().Or.(J96SA1NT0V().And.J096SUGCLI().And.J096SUGVIC())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(ISINCALLSTACK('JURA162'), NSZ->NSZ_LCLIEN,'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'08',.T.},{'NT0_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome cliente',.T.},{'Nombre clien',.T.},{'Cust. Name',.T.},{'Nome do cliente',.T.},{'Nombre del cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA096VSA1()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NT0->NT0_CCLIEN+NT0_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'09',.T.},{'NT0_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Revis.',.T.},{'Sigla Revis.',.T.},{'ReviserAcrnm',.T.},{'Sigla do revisor',.T.},{'Sigla del revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NT0->NT0_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NT0->NT0_CPART1,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'10',.T.},{'NT0_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod revisor',.T.},{'Cod revisor',.T.},{'Reviewer Cd',.T.},{'Codigo do revisor',.T.},{'Codigo de revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{"Vazio().or.(ExistCpo('RD0',M->NT0_CPART1,1).and.J096ValRev())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0REV',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'11',.T.},{'NT0_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome revisor',.T.},{'Nombre revis',.T.},{'Reviewer Nam',.T.},{'Nome do revisor',.T.},{'Nombre de revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NT0->NT0_CPART1,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,XFILIAL("RD0")+NT0->NT0_CPART1,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'12',.T.},{'NT0_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Prefat',.T.},{'Moneda FacPr',.T.},{'PreInvCurrnc',.T.},{'Moeda da Pre-fatura',.T.},{'Moneda Factura Previa',.T.},{'Currency of Pre-Invoice',.T.},{'',.T.},{"Vazio().or.ExistCpo('CTO',M->NT0_CMOE,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'13',.T.},{'NT0_DMOE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb moeda',.T.},{'Simb moneda',.T.},{'Currency Sym',.T.},{'Simblolo da moeda',.T.},{'Simbolo de moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NT0->NT0_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,xFilial("CTO")+NT0->NT0_CMOE,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'14',.T.},{'NT0_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod esc fat',.T.},{'Cod ofc fac',.T.},{'Firm Inv Cd',.T.},{'Cod escritorio a faturar',.T.},{'Cod oficina a facturar',.T.},{'Firm to Invoice Code',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('NS7',M->NT0_CESCR,1).AND.JAVLDCAMPO('NT0MASTER','NT0_CESCR','NS7','NS7_EMITEF','1'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'15',.T.},{'NT0_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des esc fat',.T.},{'Desc ofc fac',.T.},{'Firm Inv Des',.T.},{'Desc escritorio a faturar',.T.},{'Desc oficina a facturar',.T.},{'Firm to Invoice Desc.',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NT0->NT0_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NS7",1,XFILIAL("NS7")+NT0->NT0_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'16',.T.},{'NT0_CRELAT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod relat',.T.},{'Cod Informe',.T.},{'Report Code',.T.},{'Cod tipo de relatorio',.T.},{'Cod tipo de informe',.T.},{'Report Type Code',.T.},{'',.T.},{"Vazio() .or. (ExistCpo('NRJ',M->NT0_CRELAT,1).and.J096VldRel())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NRJCTR',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'17',.T.},{'NT0_DRELAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc relat',.T.},{'Desc informe',.T.},{'Report Desc',.T.},{'Desc tipo de relatorio',.T.},{'Desc. tipo de informe',.T.},{'Report Type Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NT0->NT0_CRELAT,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRJ",1,XFILIAL("NRJ")+NT0->NT0_CRELAT,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'18',.T.},{'NT0_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi PreF',.T.},{'Cód Idi PreF',.T.},{'PreInvLangCd',.T.},{'Código Idioma Pre-Fatura',.T.},{'Código Idioma Pre-Fatura',.T.},{'Pre-Invoice Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NT0_CIDIO,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'19',.T.},{'NT0_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idi PreF',.T.},{'Des Idi PreF',.T.},{'PreInvLangDs',.T.},{'Desc Idioma Pre-Fatura',.T.},{'Desc Idioma Pre-Fatura',.T.},{'Pre-InvoiceLanguageDescrp',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NT0->NT0_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + SIMPLES + 'NR1' + SIMPLES + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NT0->NT0_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'20',.T.},{'NT0_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt criacao',.T.},{'Fc creacion',.T.},{'Creation Dt',.T.},{'Data criacao do contrato',.T.},{'Fecha creacion de contrat',.T.},{'Contract Creation Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'21',.T.},{'NT0_USRINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuario inc',.T.},{'Usuario inc',.T.},{'Inclus. User',.T.},{'Usuario de inclusao',.T.},{'Usuario de inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'SUBSTR(CUSUARIO,7,15)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'22',.T.},{'NT0_CTPHON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód honor',.T.},{'Cod honor',.T.},{'Fee Code',.T.},{'Cód tipo de honorários',.T.},{'Cod tipo de honorarios',.T.},{'Fee Type Code',.T.},{'',.T.},{"Vazio().OR.( ExistCpo('NRA',M->NT0_CTPHON,1) .and. J096VTpHon() )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRA',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'23',.T.},{'NT0_DTPHON',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc honor',.T.},{'Desc honor',.T.},{'Fee desc',.T.},{'Desc tipo de honorários',.T.},{'Desc tipo de honorarios',.T.},{'Fee type description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRA' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRA' + DUPLAS  + ')+NT0->NT0_CTPHON,' + DUPLAS  + 'NRA_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRA",1,XFILIAL("NRA")+NT0->NT0_CTPHON,"NRA_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'24',.T.},{'NT0_DESPES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob despesas',.T.},{'Cob gastos',.T.},{'Collect Exp.',.T.},{'Cobrar despesas',.T.},{'cobrar gastos',.T.},{'Collect Expenses',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'25',.T.},{'NT0_SERTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar serv',.T.},{'Cobrar serv',.T.},{'Collect Serv',.T.},{'Cobrar servicos tabelados',.T.},{'Cobrar servicios controla',.T.},{'Collect Fixed Services',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'26',.T.},{'NT0_ENCH',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc cob hon',.T.},{'Dir cob hon',.T.},{'Fee Col.Clos',.T.},{'Enc cobranca honorarios',.T.},{'Dir cobro honorarios',.T.},{'Fee Collection Clos.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'27',.T.},{'NT0_ENCD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc cob desp',.T.},{'Dir. cob gas',.T.},{'Exp.Col.Clos',.T.},{'Enc cobranca despesas',.T.},{'Dir cobro gastos',.T.},{'Expense Collection Clos.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'28',.T.},{'NT0_ENCT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Enc cob serv',.T.},{'Dir cob serv',.T.},{'Fix.Col.Clos',.T.},{'Enc cobranca tabelados',.T.},{'Dir cobro controlados',.T.},{'Fixed Collection Clos.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'29',.T.},{'NT0_CONTR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Contrato',.T.},{'Contrato',.T.},{'Contract',.T.},{'Contrato',.T.},{'Contrato',.T.},{'Contract',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'30',.T.},{'NT0_SIT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao do contrato',.T.},{'Situacion del Contrato',.T.},{'Contract Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Provisorio;2=Definitivo',.T.},{'1=Provisorio;2=Definitivo',.T.},{'1=Temporary;2=Definite',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'31',.T.},{'NT0_REV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado?',.T.},{'¿Revisado?',.T.},{'Reviewed?',.T.},{'Contrato revisado?',.T.},{'¿Contrato revisado?',.T.},{'Reviewed Contract?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'32',.T.},{'NT0_CMOELI',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Moeda do valor limite',.T.},{'Moneda valor limite',.T.},{'Limit Value Currency',.T.},{'',.T.},{"ExistCpo('CTO',M->NT0_CMOELI,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'33',.T.},{'NT0_DMOELI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Desc moeda valor limite',.T.},{'Desc moneda valor limite',.T.},{'Limit Value Currency Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+M->NT0_CMOELI,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'34',.T.},{'NT0_VLRLI',.T.},{'N',.T.},{13,.T.},{2,.T.},{'Valor Limite',.T.},{'Valor Limite',.T.},{'Limit Value',.T.},{'Valor limite',.T.},{'Valor limite',.T.},{'Limit Value',.T.},{'@E 9,999,999,999.99',.T.},{'JA096VLIM()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'35',.T.},{'NT0_SALDOI',.T.},{'N',.T.},{13,.T.},{2,.T.},{'Vlr Util Lim',.T.},{'Vlr Util Lim',.T.},{'Limit Used V',.T.},{'Valor Utilizado Limite',.T.},{'Valor Utilizado Limite',.T.},{'Limit Used Value',.T.},{'@E 9,999,999,999.99',.T.},{'JA096VLIM()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'36',.T.},{'NT0_DISPON',.T.},{'N',.T.},{13,.T.},{2,.T.},{'Disponivel',.T.},{'Disponible',.T.},{'Available',.T.},{'Valor Disponivel',.T.},{'Valor Disponible',.T.},{'Available Value',.T.},{'@E 9,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA096SDLIM()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'37',.T.},{'NT0_VLRLIF',.T.},{'N',.T.},{13,.T.},{2,.T.},{'Limite Fat',.T.},{'Limite Fact',.T.},{'Inv. Limit',.T.},{'Valor limite por fatura',.T.},{'Valor limite por factura',.T.},{'Limit Value per Invoice',.T.},{'@E 9,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'38',.T.},{'NT0_DTBASE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Base',.T.},{'Fecha Base',.T.},{'Base Date',.T.},{'Data base do contrato',.T.},{'Fecha base de contrato',.T.},{'Contract Base Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'39',.T.},{'NT0_CMOEF',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Asset Code',.T.},{'Moeda do fixo',.T.},{'Moneda de fijo',.T.},{'Asset Currency',.T.},{'',.T.},{"Vazio().OR. ExistCpo('CTO',M->NT0_CMOEF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'40',.T.},{'NT0_DMOEF',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Asset Desc.',.T.},{'Desc moeda do fixo',.T.},{'Desc moneda de fijo',.T.},{'Asset Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+M->NT0_CMOEF,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'41',.T.},{'NT0_VLRBAS',.T.},{'N',.T.},{13,.T.},{2,.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'Valor base da Parcela',.T.},{'Valor base de Cuota',.T.},{'Installment Base Value',.T.},{'@E 9,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'42',.T.},{'NT0_PERFIX',.T.},{'N',.T.},{14,.T.},{0,.T.},{'Per Cobranca',.T.},{'Per Cobro',.T.},{'Collec. Per.',.T.},{'Periodicidade do cob fixo',.T.},{'Periodicidad do cob fijo',.T.},{'Asset Col. Periodicity',.T.},{'@E 99,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'43',.T.},{'NT0_PEREX',.T.},{'N',.T.},{14,.T.},{0,.T.},{'Per Excedent',.T.},{'Per Excedent',.T.},{'Excess Per.',.T.},{'Periodicidade cob exced',.T.},{'Periodicidad cob exced',.T.},{'Exc. Col. Periodicity',.T.},{'@E 99,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'44',.T.},{'NT0_TPCEXC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Cob Exc',.T.},{'Tp Cob Exc',.T.},{'Exc.Col.Tp.',.T.},{'Tipo de cob excedente',.T.},{'Tipo de cob excedente',.T.},{'Excess Col. Type',.T.},{'',.T.},{'J096VLDCP("NT0_TPCEXC")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Hora;2=Valor',.T.},{'1=Hora;2=Valor',.T.},{'1=Time;2=Value',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'45',.T.},{'NT0_LIMEXH',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Lim Horas',.T.},{'Lim Horas',.T.},{'Time Limit',.T.},{'Limite tipo exc por H',.T.},{'Limite tipo exc por H',.T.},{'Excess hours type limit',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->NT0_TPCEXC=="1"',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'46',.T.},{'NT0_PERCD',.T.},{'N',.T.},{13,.T.},{2,.T.},{'% Desc Exc',.T.},{'% Desc Exc',.T.},{'% Exc. Desc',.T.},{'% desc tipo exced valor',.T.},{'% desc tipo exced valor',.T.},{'Excess amt. type discnt %',.T.},{'@E 9,999,999,999.99',.T.},{'Vazio() .Or. Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->NT0_TPCEXC=="2"',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'47',.T.},{'NT0_PARFIX',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Parc fixas?',.T.},{'¿Cuot.fijas?',.T.},{'Fixed Inst.?',.T.},{'Parcelas fixas?',.T.},{'¿Cuotas fijas?',.T.},{'Fixed Installments?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'48',.T.},{'NT0_FINAJU',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob no final',.T.},{'Cob en el fi',.T.},{'End Collect.',.T.},{'Cobrar no fim do Caso',.T.},{'Cobrar en el fin de caso',.T.},{'Collects at the Case End',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'49',.T.},{'NT0_FIXEXC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fixo e exc',.T.},{'Fijo y exc',.T.},{'Fixed & Surp',.T.},{'Fixo e excedente juntos?',.T.},{'¿Fijo y exced juntos?',.T.},{'Fixed & Surplus Together?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'50',.T.},{'NT0_TPFX',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Faixa',.T.},{'Tipo Rango',.T.},{'Range Type',.T.},{'Tipo de faturamento faixa',.T.},{'Tipo de factura rango',.T.},{'Range Invoicing Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Tabela Estatica;2=Tabela Progressiva',.T.},{'1=Tabla Estatica;2=Tabla Progresiva',.T.},{'1=Static Table;2=Progressive Table',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'51',.T.},{'NT0_CALFX',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Calculo',.T.},{'Tipo Calculo',.T.},{'Calc. Type',.T.},{'Calc faturamento faixa',.T.},{'Calc factura rango',.T.},{'Range Invoicing Calc.',.T.},{'',.T.},{'Vazio().Or.(Pertence("12").And.JVldCalFx())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor;2=Hora',.T.},{'1=Valor;2=Hora',.T.},{'1=Value;2=Time',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'52',.T.},{'NT0_FXENCM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Casos enc',.T.},{'Casos final',.T.},{'Closed Cases',.T.},{'Casos encerrados no mês',.T.},{'Casos finalizados del mes',.T.},{'Closed Cases in Month',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'53',.T.},{'NT0_FXABM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Casos abert',.T.},{'Casos abiert',.T.},{'Open Cases',.T.},{'Casos abertos no mês',.T.},{'Casos abiertos del mes',.T.},{'Open Cases in Month',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'54',.T.},{'NT0_COPFAT',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Copia Fatura',.T.},{'Copia factur',.T.},{'Invoice Copy',.T.},{'Copia Fatura',.T.},{'Copia Factura',.T.},{'Invoice Copy',.T.},{'@S25',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'55',.T.},{'NT0_DESPAD',.T.},{'N',.T.},{12,.T.},{8,.T.},{'% Desc Lin.',.T.},{'% Desc Lin.',.T.},{'Lin.Disc.%',.T.},{'Perc. de desconto Linear',.T.},{'Porc. de descuento lineal',.T.},{'Linear Discount Percentag',.T.},{'@E 999.99999999',.T.},{'M->NT0_DESPAD <= 100.00',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J096When("NT0_DESPAD")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'56',.T.},{'NT0_TPERCD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Perc Desc',.T.},{'Tp Porc Desc',.T.},{'Disc Perc Tp',.T.},{'Tipo do perc de desconto',.T.},{'Tipo de porc de descuento',.T.},{'Discount perc type',.T.},{'',.T.},{'Vazio().Or.Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Hora;2=Tabelado;3=Ambos',.T.},{'1=Hora;2=Controlado;3=Ambos',.T.},{'1=Hour;2=Fixed;3=Both',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'57',.T.},{'NT0_DTREFI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Ref Inicial',.T.},{'Ref Inicial',.T.},{'Start Ref.',.T.},{'1ª dt referencia inicial',.T.},{'1ª fc referencia inicial',.T.},{'1st Start Reference Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'58',.T.},{'NT0_DTREFF',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt ref fim',.T.},{'Fc ref fim',.T.},{'End Ref Dt',.T.},{'1ª dt referencia Final',.T.},{'1ª fc referencia Final',.T.},{'1st End Reference Date',.T.},{'',.T.},{'M->NT0_DTREFF > M->NT0_DTREFI',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'59',.T.},{'NT0_QTPARC',.T.},{'N',.T.},{11,.T.},{0,.T.},{'Qtd Parcelas',.T.},{'Ctd Cuotas',.T.},{'Installm.Qty',.T.},{'Quantidade de parcelas',.T.},{'Cantidad de cuotas',.T.},{'Installment Quantity',.T.},{'@E 99,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(148) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'60',.T.},{'NT0_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Prim Vencto',.T.},{'Prim Vencto',.T.},{'First Due Dt',.T.},{'Primeira data de Vencimen',.T.},{'Primera fecha de vencim',.T.},{'First Due Date',.T.},{'',.T.},{'M->NT0_DTVENC >= M->NT0_DTREFI',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'61',.T.},{'NT0_DIAEMI',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Max Emi',.T.},{'Dia Max Emi',.T.},{'Max Issue Dt',.T.},{'Dia Maximo Emissao Fatura',.T.},{'Dia Maximo Emision Factur',.T.},{'Maximum Invoice Issue Dt',.T.},{'@E 99',.T.},{'M->NT0_DIAEMI >= 0 .AND. M->NT0_DIAEMI <= 31',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'62',.T.},{'NT0_DISCAS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Discr caso',.T.},{'Discr caso',.T.},{'Details Case',.T.},{'Discrimina casos na fatur',.T.},{'Discrimina casos en la fa',.T.},{'Details Cases in Invoice',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'63',.T.},{'NT0_TITFAT',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Fatu',.T.},{'Titulo Fact',.T.},{'Inv. Bill',.T.},{'Titulo de Faturamento',.T.},{'Titulo de Facturacion',.T.},{'Invoicing Bill',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->NT0_DISCAS=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'64',.T.},{'NT0_DTENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data encerra',.T.},{'Fecha cierre',.T.},{'Closing Date',.T.},{'Data encerramento',.T.},{'Fecha cierre',.T.},{'Closing Date',.T.},{'',.T.},{'JA096VLENC().or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'65',.T.},{'NT0_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J096When( "NT0_ATIVO")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'66',.T.},{'NT0_TPVDIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Divisao',.T.},{'Tipo Divisio',.T.},{'Division Tp',.T.},{'Tipo de Diviscao Vinculo',.T.},{'Tipo de Division Vinculo',.T.},{'Bond Division Type',.T.},{'',.T.},{'Vazio().Or.(Pertence("12 ").And.JA096VTPDV())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Valor Fixo',.T.},{'1=Porcentaje;2=Valor Fijo',.T.},{'1=Percentage;2=Fixed Value',.T.},{'',.T.},{'!Empty(M->NT0_CTPHON)',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'67',.T.},{'NT0_VALDIV',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr. Divisao',.T.},{'Vlr. Divisio',.T.},{'Division Vl',.T.},{'Valor da Divisao',.T.},{'Valor de Division',.T.},{'Division Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'(Positivo().Or.Vazio() ) .and. J096ValDiv()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(M->NT0_CTPHON)',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'68',.T.},{'NT0_TPCORR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Correcao',.T.},{'Tp Correccio',.T.},{'Adjust. Type',.T.},{'Tipo de Correcao',.T.},{'Tipo de Correccion',.T.},{'Adjustment Type',.T.},{'',.T.},{'Vazio().Or.Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao Corrigir;2=Indice',.T.},{'1=No Corregir;2=Indice',.T.},{'1=Does not Adjust;2=Index',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'69',.T.},{'NT0_PERCOR',.T.},{'N',.T.},{14,.T.},{0,.T.},{'Per Correcao',.T.},{'Per. Corre.',.T.},{'Adjust. Per.',.T.},{'Periodicidade correcao',.T.},{'Periodicidad correccion',.T.},{'Adjustment Periodicity',.T.},{'@E 99,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT0_TPCORR == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'70',.T.},{'NT0_CINDIC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Indice',.T.},{'Cod Indice',.T.},{'Index Code',.T.},{'Codigo do indice',.T.},{'Codigo de Indice',.T.},{'Index Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NW5',M->NT0_CINDIC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW5',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT0_TPCORR == '2'",.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'71',.T.},{'NT0_DINDIC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Indice',.T.},{'Desc Indice',.T.},{'Index Desc',.T.},{'Descricao do indice',.T.},{'Descripcion de indice',.T.},{'Index Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW5',1,XFILIAL('NW5')+NT0->NT0_CINDIC,'NW5_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NW5',1,xFilial('NW5')+NT0->NT0_CINDIC,'NW5_DESC')",.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'72',.T.},{'NT0_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'73',.T.},{'NT0_PARCE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Parcelar?',.T.},{'¿En cuota?',.T.},{'In Instal.?',.T.},{'Parcelar?',.T.},{'¿en cuotas?',.T.},{'In Installments?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'74',.T.},{'NT0_DESPAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Des Parc',.T.},{'Cod Des Cuot',.T.},{'InstlmtDisCd',.T.},{'Cod Desc Parcela',.T.},{'Cod Desc Cuota',.T.},{'Installment Discount Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NXK' + SIMPLES + ',M->NT0_DESPAR,1) .AND. JA029VLATI(' + DUPLAS  + 'NXK' + DUPLAS  + ',' + DUPLAS  + 'NXK_ATIVO' + DUPLAS  + ',M->NT0_DESPAR) .OR. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXK',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'75',.T.},{'NT0_CFXCVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fixo Lim?',.T.},{'¿Fixo Lim?',.T.},{'Lim Fixed?',.T.},{'Fixo Limite?',.T.},{'¿Fijo Limite?',.T.},{'Limit Fixed?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'76',.T.},{'NT0_DECPAR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Parcela',.T.},{'Desc Cuota',.T.},{'Instllmt Dsc',.T.},{'Descrição das Parcelas',.T.},{'Descripcion de las Cuotas',.T.},{'Installments Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NXK',1,XFilial('NXK')+M->NT0_DESPAR,'NXK_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(148) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'3',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'77',.T.},{'NT0_CTBCVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Serv Tb Lim?',.T.},{'¿Serv Tb L?',.T.},{'Lim Fix.Ser?',.T.},{'Serv. Tabelado Limite?',.T.},{'¿Serv Control limite?',.T.},{'Limit Fixed Service?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'78',.T.},{'NT0_CFACVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fat Adi Lim?',.T.},{'¿Fact Ad Li?',.T.},{'Lim.Add.Inv?',.T.},{'Fat Adicional Limite?',.T.},{'¿Fact Adic. Limite?',.T.},{'Limit Additional Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'79',.T.},{'NT0_CEXCVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Exito Lim?',.T.},{'¿Fijo Lim?',.T.},{'Lim Success?',.T.},{'Exito Limite?',.T.},{'¿Fijo Limite?',.T.},{'Limit Success?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'80',.T.},{'NT0_CTIPOF',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tp Fat',.T.},{'Cód Tp Fact',.T.},{'Inv.Tp.Code',.T.},{'Codigo Tipo de Fatura',.T.},{'Código Tipo de Factura',.T.},{'Type of Invoice Code',.T.},{'',.T.},{"Vazio().OR.ExistCpo('NR9',M->NT0_CTIPOF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR9',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NXK',1,XFilial('NXK')+NT0->NT0_DESPAR,'NXK_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT0',.T.},{'81',.T.},{'NT0_DTIPOF',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tp Fat',.T.},{'Desc Tp Fact',.T.},{'Inv.Tp.Desc.',.T.},{'Descricao Tipo de Fatura',.T.},{'Descripción tipo Factura',.T.},{'Type of Invoice Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL(' + DUPLAS  + 'NR9' + DUPLAS  + ',' + DUPLAS  + 'NR9_DESC' + DUPLAS  + ',XFILIAL(' + DUPLAS  + 'NR9' + DUPLAS  + ')+NT0->NT0_CTIPOF,1),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NR9","NR9_DESC",XFILIAL("NR9")+NT0->NT0_CTIPOF,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'01',.T.},{'NT1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'02',.T.},{'NT1_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'Marcar ?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'',.T.},{'J202RTKT("NT1")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NT1_CPREFT"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'03',.T.},{'NT1_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'J096CHAV()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'04',.T.},{'NT1_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Contrat',.T.},{'Desc Contrat',.T.},{'Contract Des',.T.},{'Descricao do contrato',.T.},{'Descripcion de Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,GETADVFVAL('NT0','NT0_NOME', xFilial('NT0')+NT1_CCONTR,1),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NT0','NT0_NOME', xFilial('NT0')+NT1_CCONTR,1)",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'05',.T.},{'NT1_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,GETADVFVAL('NT0','NT0_CCLIEN',XFILIAL('NT0')+NT1_CCONTR,1),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NT0','NT0_CCLIEN',XFILIAL('NT0')+NT1_CCONTR,1)",.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'06',.T.},{'NT1_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,GETADVFVAL('NT0','NT0_CLOJA',XFILIAL('NT0')+NT1_CCONTR,1),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NT0','NT0_CLOJA',XFILIAL('NT0')+NT1_CCONTR,1)",.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'07',.T.},{'NT1_DCLIEN',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clte',.T.},{'Cust. Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC( 'NT1_DCLIEN' ),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC( 'NT1_DCLIEN' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'08',.T.},{'NT1_SEQUEN',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Seq Parc',.T.},{'Sec. Cuota',.T.},{'Inst. Seq.',.T.},{'Sequencia das Parcelas',.T.},{'Secuencia de las Cuotas',.T.},{'Installment Sequence',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSxEnum("NT1","NT1_SEQUEN")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'09',.T.},{'NT1_PARC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Num Parcela',.T.},{'Num. Cuota',.T.},{'Inst. Number',.T.},{'Numero da Parcela',.T.},{'Numero de Cuota',.T.},{'Installment Number',.T.},{'9999',.T.},{'J096CHAV()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'10',.T.},{'NT1_CTPHON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Tp Honor',.T.},{'Cod Tp Honor',.T.},{'Fee Tp Code',.T.},{'Codigo Tipo de Honorarios',.T.},{'Codigo Tipo de Hornorario',.T.},{'Fee Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,GETADVFVAL('NT0','NT0_CTPHON',XFILIAL('NT0')+NT1_CCONTR,1),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NT0','NT0_CTPHON',XFILIAL('NT0')+NT1_CCONTR,1)",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'11',.T.},{'NT1_DTPHON',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Tp Honor',.T.},{'Des Tp Honor',.T.},{'Fee Tp Desc',.T.},{'Descricao Tipo Honorarios',.T.},{'Descripcion Tipo Honor.',.T.},{'Fee Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC( 'NT1_DTPHON' ),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC( 'NT1_DTPHON' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'12',.T.},{'NT1_DATAIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ref Ini',.T.},{'Fc Ref Ini',.T.},{'St Refer Dt',.T.},{'Data Referencia Inicial',.T.},{'Fecha Referencia Inicial',.T.},{'Start Reference Date',.T.},{'',.T.},{'IIF(Empty(FwFldGet("NT1_DATAFI")), .T., J96VldDTE(FwFldGet("NT1_DATAIN") , FwFldGet("NT1_DATAFI")) )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'13',.T.},{'NT1_DATAFI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ref Fim',.T.},{'Fc Ref Fin',.T.},{'End Refer Dt',.T.},{'Data Referencia Final',.T.},{'Fecha Referencia Final',.T.},{'End Reference Date',.T.},{'',.T.},{'IIF(Empty(FwFldGet("NT1_DATAIN")), .T., J96VldDTE(FwFldGet("NT1_DATAIN") , FwFldGet("NT1_DATAFI")) )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'14',.T.},{'NT1_VALORB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'Valor Base',.T.},{'Valor Base',.T.},{'Base Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'15',.T.},{'NT1_VALORA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Updated Vl',.T.},{'Valor Atualizado',.T.},{'Valor Actualizado',.T.},{'Updated Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'16',.T.},{'NT1_DATAAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Atual',.T.},{'Fecha Actual',.T.},{'Update Date',.T.},{'Data de Atualizacao',.T.},{'Fecha de Actualizacion',.T.},{'Update Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'17',.T.},{'NT1_DATAVE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Venc',.T.},{'Fecha Vto.',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'18',.T.},{'NT1_DESCRI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NT1_SITUAC")=="1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'19',.T.},{'NT1_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao de Faturamento',.T.},{'Situacion de Facturacion',.T.},{'Invoicing Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Completed',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'20',.T.},{'NT1_CTPFTU',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Tp Fat',.T.},{'Cod Tp Fact',.T.},{'Inv Tp Cd',.T.},{'Codigo Tipo de Fatura',.T.},{'Codigo Tipo de Factura',.T.},{'Invoice Type Code',.T.},{'',.T.},{"Vazio().OR.ExistCpo('NR9',M->NT1_CTPFTU,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR9',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'21',.T.},{'NT1_DTPFTU',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tp Fat',.T.},{'Desc Tp Fac',.T.},{'Inv Tp Desc',.T.},{'Descricao Tipo de Fatura',.T.},{'Descripcion Tipo de Fact.',.T.},{'Invoice Type Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL(' + DUPLAS  + 'NR9' + DUPLAS  + ',' + DUPLAS  + 'NR9_DESC' + DUPLAS  + ',XFILIAL(' + DUPLAS  + 'NR9' + DUPLAS  + ')+NT1->NT1_CTPFTU,1),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NR9","NR9_DESC",XFILIAL("NR9")+NT1->NT1_CTPFTU,1)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'22',.T.},{'NT1_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Pre-Fact',.T.},{'PFInvoice Cd',.T.},{'Codigo da Pre-Fatura',.T.},{'Codigo de la Pre-Factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'23',.T.},{'NT1_DTAEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Max Dt Emi',.T.},{'Max Fc Emi',.T.},{'Max Issue Dt',.T.},{'Maxima Data Emissao',.T.},{'Maxima Fecha Emision',.T.},{'Maximum Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J203MDIAEM('','',NT1->NT1_CCONTR),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203MDIAEM('','',NT1->NT1_CCONTR)",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'24',.T.},{'NT1_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Select OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Select OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'25',.T.},{'NT1_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod moeda',.T.},{'Cod moneda',.T.},{'Currency Cd',.T.},{'Cod moeda fatura',.T.},{'Cod moneda Factura',.T.},{'Invoice Currency Code',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'CTO' + DUPLAS  + ',FwFldGet(' + DUPLAS  + 'NT1_CMOEDA' + DUPLAS  + '),1).AND.JAVLDCAMPO(' + SIMPLES + 'NT1DETAIL' + SIMPLES + ',' + SIMPLES + 'NT1_CMOEDA' + SIMPLES + ',' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'26',.T.},{'NT1_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb moeda',.T.},{'Sim moneda',.T.},{'Cur. Symbol',.T.},{'Simbolo moeda fatura',.T.},{'Simbolo moneda factura',.T.},{'Invoice Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Posicione("CTO",1,xFilial("CTO")+NT1->NT1_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NT1->NT1_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'27',.T.},{'NT1_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT1',.T.},{'28',.T.},{'NT1_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotacao 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'01',.T.},{'NT2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'02',.T.},{'NT2_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Assunto',.T.},{'Cod Asunto',.T.},{'Subj.Code',.T.},{'Cód Assunto Jurídico',.T.},{'Cod Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"(ExistCpo('NSZ',M->NT2_CAJURI,1).And.JurValTpAs(M->NT2_CAJURI) .and. J162VTPAS('3'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA098CAJUR()',.T.},{'JURNSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA098HABCJ()',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'03',.T.},{'NT2_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NT2',M->NT2_COD,2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT2","NT2_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'04',.T.},{'NT2_CTPGAR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Cd',.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'',.T.},{"ExistCpo('NQW',M->NT2_CTPGAR,1).And.JurVldRest('NQW',M->NT2_CTPGAR)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQW',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'05',.T.},{'NT2_DTPGAR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQW' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQW' + DUPLAS  + ')+NT2->NT2_CTPGAR,' + DUPLAS  + 'NQW_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQW",1,xFilial("NQW")+NT2->NT2_CTPGAR,"NQW_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'06',.T.},{'NT2_CCOMON',.T.},{'C',.T.},{2,.T.},{0,.T.},{'F. Correcao',.T.},{'F. Correcc.',.T.},{'Adjust. Meth',.T.},{'Código forma de correção',.T.},{'Codigo forma de correccio',.T.},{'Adjustment method code',.T.},{'',.T.},{"(ExistCpo('NW7',M->NT2_CCOMON,1).And.JurValNW7(FwFldGet('NT2_CCOMON'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NW7',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'07',.T.},{'NT2_DCOMON',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Correcao',.T.},{'Correccion',.T.},{'Adjustment',.T.},{'Descricao forma correcao',.T.},{'Descripcion forma correcc',.T.},{'Adjustment Method Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NW7',1,XFILIAL('NW7')+NT2->NT2_CCOMON,'NW7_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NW7',1,XFILIAL('NW7')+NT2->NT2_CCOMON,'NW7_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'08',.T.},{'NT2_MOVFIN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Movimentacao',.T.},{'Movimiento',.T.},{'Transaction',.T.},{'Movimentacao',.T.},{'Movimiento',.T.},{'Transaction',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Garantia;2=Alvara',.T.},{'1=Garantia;2=Autorizacion',.T.},{'1=Guarantee;2=Permit',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'09',.T.},{'NT2_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data',.T.},{'Data',.T.},{'Date',.T.},{'',.T.},{'VAZIO().OR. VlDtMoeda({M->NT2_DATA, M->NT2_CMOEDA})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'10',.T.},{'NT2_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Codigo da Moeda',.T.},{'Codigo de Moneda',.T.},{'Currency Code',.T.},{'',.T.},{"VAZIO() .OR. JAVLDCAMPO('NT2MASTER', 'NT2_CMOEDA', 'CTO', 'CTO_BLOQ', '2', {M->NT2_DATA, M->NT2_CMOEDA} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'11',.T.},{'NT2_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Simbolo da Moeda',.T.},{'Simbolo de Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NT2->NT2_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NT2->NT2_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'12',.T.},{'NT2_DTULAT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ult At',.T.},{'Fc.Ult.Actua',.T.},{'LastUpdate',.T.},{'Data Ultima Atualizacao',.T.},{'Fecha ultima actualizac.',.T.},{'Date of Last Update',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'13',.T.},{'NT2_DTMULT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Multa',.T.},{'Fecha Multa',.T.},{'Fine Date',.T.},{'Data Multa',.T.},{'Fecha multa',.T.},{'Date of Fine',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NT2_CCOMON'))",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'14',.T.},{'NT2_PERMUL',.T.},{'C',.T.},{5,.T.},{0,.T.},{'% de Multa',.T.},{'% de Multa',.T.},{'Fine %',.T.},{'Percentual de Multa',.T.},{'Porcentaje de Multa',.T.},{'Fine Percentage',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA094VlMult(FwFldGet('NT2_CCOMON'))",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'15',.T.},{'NT2_MULATU',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr. Mul Atu',.T.},{'Vl.Mul.Actua',.T.},{'UpdtFineValu',.T.},{'Valor Multa Atualizado',.T.},{'Valor actualizado multa',.T.},{'Updated Fine Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'16',.T.},{'NT2_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'17',.T.},{'NT2_VLRATU',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Atual',.T.},{'Valor Actual',.T.},{'Updated Vl',.T.},{'Valor Atualizado',.T.},{'Valor Actualizado',.T.},{'Updated Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'18',.T.},{'NT2_DTFIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Financ',.T.},{'Fecha Finan',.T.},{'Financial Da',.T.},{'Data Financeiro',.T.},{'Fecha Financiero',.T.},{'Financial Data',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'19',.T.},{'NT2_PRAZO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Prazo',.T.},{'Plazo',.T.},{'Term',.T.},{'Prazo',.T.},{'Plazo',.T.},{'Term',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Determinado;2=Indeterminado',.T.},{'1=Determinado;2=Indeterminado',.T.},{'1=Definite;2=Indefinite',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'20',.T.},{'NT2_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Vencimento',.T.},{'Vencimiento',.T.},{'Due Date',.T.},{'Data Vencimento',.T.},{'Fecha Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_PRAZO =='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'21',.T.},{'NT2_CENVOL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Envolv',.T.},{'Cod Invol',.T.},{'Inv. Par. Cd',.T.},{'Cod Envolvido',.T.},{'Cod Involucrado',.T.},{'Involved Party Code',.T.},{'',.T.},{"(ExistCpo('NT9',M->NT2_CENVOL,1).AND.JAVLDNT9(FwFldGet('NT2_CENVOL'), FwFldGet('NT2_CAJURI') )).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT9NT2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'22',.T.},{'NT2_DENVOL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Envolvido',.T.},{'Involucrado',.T.},{'Involved Par',.T.},{'Envolvido',.T.},{'Involucrado',.T.},{'Involved Party',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NT9' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NT9' + DUPLAS  + ')+NT2->NT2_CENVOL,' + DUPLAS  + 'NT9_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NT9",1,xFilial("NT9")+NT2->NT2_CENVOL,"NT9_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'23',.T.},{'NT2_CGARAN',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Garantia',.T.},{'Cod Garantia',.T.},{'Guarantee Cd',.T.},{'Código da Garantia',.T.},{'Codigo de Garantia',.T.},{'Guarantee Code',.T.},{'',.T.},{'JA098VNT2().Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT2NT2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'24',.T.},{'NT2_CPMF',.T.},{'N',.T.},{14,.T.},{2,.T.},{'CPMF',.T.},{'CPMF',.T.},{'CPMF',.T.},{'Valor Cpmf',.T.},{'Valor Cpmf',.T.},{'CPMF Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'25',.T.},{'NT2_JUROS',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Juros',.T.},{'Intereses',.T.},{'Interest',.T.},{'Valor Juros',.T.},{'Valor Intereses',.T.},{'Interest Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'26',.T.},{'NT2_IR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Impost',.T.},{'Valor Impues',.T.},{'Tax Value',.T.},{'Valor do Imposto',.T.},{'Valor del Impuesto',.T.},{'Tax Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'27',.T.},{'NT2_TEFBAN',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Tarifa Banc',.T.},{'Tarifa Banc',.T.},{'Bank Duty',.T.},{'Valor Tarifa Bancaria',.T.},{'Valor Tarifa Bancaria',.T.},{'Bank Duty Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'28',.T.},{'NT2_CREDIT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Credito',.T.},{'Credito',.T.},{'Credit',.T.},{'Credito',.T.},{'Credito',.T.},{'Credit',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'29',.T.},{'NT2_DEBITO',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Debito',.T.},{'Debito',.T.},{'Debit',.T.},{'Debito',.T.},{'Debito',.T.},{'Debit',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NT2_MOVFIN=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'30',.T.},{'NT2_SGARA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Saldo Garant',.T.},{'Saldo Garant',.T.},{'Guar. Balan.',.T.},{'Saldo Garantia Atual',.T.},{'Saldo Garantia Actual',.T.},{'Actual Guarantee Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR98G('1'),0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'31',.T.},{'NT2_SAL',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Saldo Alvara',.T.},{'Saldo Autori',.T.},{'Permit Balan',.T.},{'Saldo Alvara',.T.},{'Saldo Autorizacion',.T.},{'Permit Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR98G('2'),0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'32',.T.},{'NT2_SALLIQ',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Sald Alv Liq',.T.},{'Sald Aut Net',.T.},{'Net Per Bal',.T.},{'Saldo Alvara Liquido',.T.},{'Saldo Autorizacion Neto',.T.},{'Net Permit Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR98G('3'),0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'33',.T.},{'NT2_SJUIZ',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Saldo Juizo',.T.},{'Saldo Juicio',.T.},{'Court Balan.',.T.},{'Saldo Juizo',.T.},{'Saldo Juicio',.T.},{'Court Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR98G('4'),0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'34',.T.},{'NT2_SJUIZA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Saldo Atual',.T.},{'Saldo Actual',.T.},{'Actual Balan',.T.},{'Saldo Juizo Atual',.T.},{'Saldo Juicio Actual',.T.},{'Actual Court Balance',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR98G('5'),0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'35',.T.},{'NT2_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'36',.T.},{'NT2_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT2_CAJURI,'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT2->NT2_CAJURI,'NSZ_CCLIEN')",.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'37',.T.},{'NT2_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT2_CAJURI,'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT2->NT2_CAJURI,'NSZ_LCLIEN')",.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'38',.T.},{'NT2_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('SA1',1,XFILIAL('SA1')+M->NT2_CCLIEN+M->NT2_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'39',.T.},{'NT2_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Num do Caso',.T.},{'Num del Caso',.T.},{'Case Number',.T.},{'Numero do Caso',.T.},{'Numero de Caso',.T.},{'Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT2_CAJURI,'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT2->NT2_CAJURI,'NSZ_NUMCAS')",.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'40',.T.},{'NT2_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo de Caso',.T.},{'Case Title',.T.},{'@S95',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA095TICAS('NT2_CAJURI','NT2_CCLIEN','NT2_LCLIEN','NT2_NUMCAS')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'41',.T.},{'NT2_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NT2_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT2->NT2_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'42',.T.},{'NT2_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NT2_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT2->NT2_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'43',.T.},{'NT2_DSITUA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),JURA095SIT(POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT2_CAJURI,'NSZ_SITUAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+NT2->NT2_CAJURI,'NSZ_SITUAC'))",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'44',.T.},{'NT2_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nº Processo',.T.},{'Nº Proceso',.T.},{'Process No',.T.},{'Numero do Processo',.T.},{'Numero de Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT2_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,xFilial('NUQ')+NT2->NT2_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'45',.T.},{'NT2_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Distribuicao',.T.},{'Distribucion',.T.},{'Distribution',.T.},{'Data de Distribuicao',.T.},{'Fecha de Distribucion',.T.},{'Distribution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT2_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT2_CAJURI+'1','NUQ_DTDIST'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NT2->NT2_CAJURI+'1','NUQ_DTDIST')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'46',.T.},{'NT2_VCPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Correção',.T.},{'V Correcc.',.T.},{'Correction V',.T.},{'Vlr Correção da garantia',.T.},{'Val. Correcc garantia',.T.},{'Guarantee Correction Vl',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'47',.T.},{'NT2_VJPROV',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Juros',.T.},{'V Intereses',.T.},{'Interest V',.T.},{'Valor Juros da garantia',.T.},{'Valor Intereses garantia',.T.},{'Guarantee Interest Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'48',.T.},{'NT2_DTJURO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Juros',.T.},{'Fch. Inter.',.T.},{'InterestDate',.T.},{'Data do Juros',.T.},{'Fecha de Intereses',.T.},{'Insterest Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'49',.T.},{'NT2_PREFIX',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prefixo Tit',.T.},{'Prefijo Tit',.T.},{'Bill Prefix',.T.},{'Prefixo Titulo a Pagar',.T.},{'Prefijo Titulo a Pagar',.T.},{'Bill Payable Prefix',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'50',.T.},{'NT2_CNATUT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Natureza',.T.},{'Modalidad',.T.},{'Class',.T.},{'Código da Natureza',.T.},{'Codigo de la modalidad',.T.},{'Class Code',.T.},{'',.T.},{'FinVldNat( .T. ) .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETMV("MV_JNATGAR")',.T.},{'SED',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'51',.T.},{'NT2_CTIPOT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo Título',.T.},{'Tipo Titulo',.T.},{'Bill Type',.T.},{'Código do tipo do título',.T.},{'Codigo de tipo de titulo',.T.},{'Bill type code',.T.},{'',.T.},{'ExistCpo("SX5","05"+M->NT2_CTIPOT) .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'05',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'52',.T.},{'NT2_CFORNT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'Código do fornecedor',.T.},{'Codigo del proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{'ExistCpo("SA2",M->NT2_CFORNT,1).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'FOR',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'53',.T.},{'NT2_LFORNT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do fornecedor',.T.},{'Tienda del proveedor',.T.},{'Supplier Store',.T.},{'@!',.T.},{'ExistCpo("SA2",M->NT2_CFORNT+M->NT2_LFORNT).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'54',.T.},{'NT2_NOMEFT',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome fornec',.T.},{'Nombre Prov',.T.},{'Supplier Nm',.T.},{'Nome do fornecedor',.T.},{'Nombre del proveedor',.T.},{'Supplier Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+NT2->NT2_CFORNT+NT2->NT2_LFORNT, 'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{"POSICIONE('SA2',1,XFILIAL('SA2')+NT2->NT2_CFORNT+NT2->NT2_LFORNT,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'55',.T.},{'NT2_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Banco',.T.},{'Cod Banco',.T.},{'Bank Code',.T.},{'Código do Banco',.T.},{'Codigo del Banco',.T.},{'Code of Bank',.T.},{'@!',.T.},{'Vazio() .or. ExistCpo("SA6",M->NT2_CBANCO,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'56',.T.},{'NT2_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Agencia',.T.},{'Cod Agencia',.T.},{'Branch Code',.T.},{'Código da Agência',.T.},{'Codigo de la agencia',.T.},{'Code of Branch',.T.},{'@!',.T.},{'Vazio() .or. ExistCpo("SA6",M->NT2_CBANCO+M->NT2_CAGENC,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'57',.T.},{'NT2_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Conta',.T.},{'Cod Cuenta',.T.},{'Account Code',.T.},{'Codigo da Conta',.T.},{'Codigo de la Cuenta',.T.},{'Account Code',.T.},{'@!',.T.},{'Vazio() .or. ExistCpo("SA6",M->NT2_CBANCO+M->NT2_CAGENC+M->NT2_CCONTA,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT2')",.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'58',.T.},{'NT2_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome do Banco',.T.},{'Nombre de Banco',.T.},{'Bank Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+M->NT2_CBANCO+M->NT2_CAGENC+M->NT2_CCONTA,' + DUPLAS  + 'A6_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NT2->NT2_CBANCO,NT2->NT2_CAGENC,NT2->NT2_CCONTA,"A6_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'59',.T.},{'NT2_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agencia',.T.},{'Nombre Agenc',.T.},{'Branch Name',.T.},{'Nome da Agência',.T.},{'Nombre de la agencia',.T.},{'Name of Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+M->NT2_CBANCO+M->NT2_CAGENC+M->NT2_CCONTA,' + DUPLAS  + 'A6_NOMEAGE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NT2->NT2_CBANCO,NT2->NT2_CAGENC,NT2->NT2_CCONTA,"A6_NOMEAGE")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT2',.T.},{'60',.T.},{'NT2_OK',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'01',.T.},{'NT3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'02',.T.},{'NT3_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Asunto',.T.},{'Leg. Subject',.T.},{'Cod Assunto Juridico',.T.},{'Cod Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NT3_CAJURI,1).And.JurValTpAs(M->NT3_CAJURI)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA099CAJUR()',.T.},{'JURNSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA099HABCJ()',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'03',.T.},{'NT3_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NT3',M->NT3_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT3","NT3_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'04',.T.},{'NT3_CTPDES',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Cd',.T.},{'Código Tipo',.T.},{'Codigo Tipo',.T.},{'Type Code',.T.},{'',.T.},{"ExistCpo('NSR',M->NT3_CTPDES,1).And.JurVldRest('NSR',M->NT3_CTPDES)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'05',.T.},{'NT3_DTPDES',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Descricao Tipo',.T.},{'Descripcion Tipo',.T.},{'Type Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NSR' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NSR' + DUPLAS  + ')+NT3->NT3_CTPDES,' + DUPLAS  + 'NSR_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NSR",1,xFilial("NSR")+NT3->NT3_CTPDES,"NSR_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'06',.T.},{'NT3_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'',.T.},{'VAZIO().OR. VlDtMoeda({M->NT3_DATA, M->NT3_CMOEDA})',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'07',.T.},{'NT3_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Codigo da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{"VAZIO() .OR. JAVLDCAMPO('NT3MASTER', 'NT3_CMOEDA', 'CTO', 'CTO_BLOQ', '2', {M->NT3_DATA, M->NT3_CMOEDA} )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'08',.T.},{'NT3_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Simbolo da Moeda',.T.},{'Simbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NT3->NT3_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NT3->NT3_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'09',.T.},{'NT3_VALOR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'10',.T.},{'NT3_DTFIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Financ',.T.},{'Fecha Finan.',.T.},{'Financ. Data',.T.},{'Data Financeiro',.T.},{'Fecha Financiero',.T.},{'Financial Data',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'11',.T.},{'NT3_SALDO',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Saldo',.T.},{'Saldo',.T.},{'Balance',.T.},{'Saldo',.T.},{'Saldo',.T.},{'Balance',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JURSOMA( ' + SIMPLES + 'NT3_VALOR' + SIMPLES + ', ' + SIMPLES + 'NT3' + SIMPLES + ', NT3->NT3_CAJURI,NT3->NT3_COD,' + DUPLAS  + ' ' + DUPLAS  + ',NT3->NT3_VALOR),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'12',.T.},{'NT3_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'13',.T.},{'NT3_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT3_CAJURI,'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT3->NT3_CAJURI,'NSZ_CCLIEN')",.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'14',.T.},{'NT3_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT3_CAJURI,'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT3->NT3_CAJURI,'NSZ_LCLIEN')",.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'15',.T.},{'NT3_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('SA1',1,XFILIAL('SA1')+M->NT3_CCLIEN+M->NT3_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'16',.T.},{'NT3_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Num Caso',.T.},{'Num Caso',.T.},{'Case Number',.T.},{'Numero do Caso',.T.},{'Numero del Caso',.T.},{'Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT3_CAJURI,'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT3->NT3_CAJURI,'NSZ_NUMCAS')",.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'17',.T.},{'NT3_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S95',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA095TICAS('NT3_CAJURI','NT3_CCLIEN','NT3_LCLIEN','NT3_NUMCAS')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'18',.T.},{'NT3_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NT3_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT3->NT3_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'19',.T.},{'NT3_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NT3_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT3->NT3_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'20',.T.},{'NT3_DSITUA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao do Processo',.T.},{'Situacion del Proceso',.T.},{'Process Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),JURA095SIT(POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT3_CAJURI,'NSZ_SITUAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+NT3->NT3_CAJURI,'NSZ_SITUAC'))",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'21',.T.},{'NT3_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num Processo',.T.},{'Num Proceso',.T.},{'Process No',.T.},{'Numero do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT3_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,xFilial('NUQ')+NT3->NT3_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'22',.T.},{'NT3_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Distrib',.T.},{'Fecha Distri',.T.},{'Distrib Date',.T.},{'Data de Distribuicao',.T.},{'Fecha de Distribucion',.T.},{'Distribution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT3_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT3_CAJURI+'1','NUQ_DTDIST'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NT3->NT3_CAJURI+'1','NUQ_DTDIST')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'23',.T.},{'NT3_PREFIX',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Prefixo Tit',.T.},{'Prefijo Tit',.T.},{'Bill Prefix',.T.},{'Prefixo Titulo a Pagar',.T.},{'Prefijo Titulo a Pagar',.T.},{'Bill Payable Prefix',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'24',.T.},{'NT3_CNATUT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Natureza',.T.},{'Modalidad',.T.},{'Class',.T.},{'Código da Natureza',.T.},{'Codigo de la modalidad',.T.},{'Class Code',.T.},{'',.T.},{'FinVldNat( .T. ) .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETMV("MV_JNATDES")',.T.},{'SED',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'25',.T.},{'NT3_CTIPOT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo Titulo',.T.},{'Tipo Titulo',.T.},{'Bill Type',.T.},{'Codigo do tipo de titulo',.T.},{'Codigo del tipo de titulo',.T.},{'Bill type code',.T.},{'',.T.},{'ExistCpo("SX5","05"+M->NT3_CTIPOT) .Or. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'05',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'26',.T.},{'NT3_CFORNT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Fornecedor',.T.},{'Proveedor',.T.},{'Supplier',.T.},{'Código do fornecedor',.T.},{'Codigo del proveedor',.T.},{'SupplierCode',.T.},{'@!',.T.},{'ExistCpo("SA2",M->NT3_CFORNT,1).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'FOR',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'27',.T.},{'NT3_LFORNT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do fornecedor',.T.},{'Tienda del proveedor',.T.},{'Supplier Store',.T.},{'@!',.T.},{'ExistCpo("SA2",M->NT3_CFORNT+M->NT3_LFORNT).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'28',.T.},{'NT3_NOMEFT',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome fornec',.T.},{'Nombre Prov',.T.},{'Supplier Nm',.T.},{'Nome do fornecedor',.T.},{'Nombre del proveedor',.T.},{'Supplier Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+NT3->NT3_CFORNT+NT3->NT3_LFORNT, 'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{"POSICIONE('SA2',1,XFILIAL('SA2')+NT3->NT3_CFORNT+NT3->NT3_LFORNT,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'29',.T.},{'NT3_CONDPG',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cond Pgto',.T.},{'Cond Pago',.T.},{'Paymt Term',.T.},{'Código condição de pgto',.T.},{'Codigo condicion de pago',.T.},{'Paymt term code',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("SE4")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT3',.T.},{'30',.T.},{'NT3_PRODUT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Produto',.T.},{'Producto',.T.},{'Product',.T.},{'Código do Produto',.T.},{'Codigo del Producto',.T.},{'Product Coe',.T.},{'@!',.T.},{'Vazio() .Or. ExistCpo("SB1")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SB1',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JurLAltera('NT3')",.T.},{'',.T.},{'030',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'01',.T.},{'NT4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'02',.T.},{'NT4_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Andamento',.T.},{'Descripcion del Progreso',.T.},{'Progress Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA100SGDES()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'03',.T.},{'NT4_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod As Jur',.T.},{'Legal M Code',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter  Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NT4_CAJURI,1).And.JurValTpAs(M->NT4_CAJURI).And.J162VTPAS('4')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA100CAJUR()',.T.},{'JURNSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J100HABCAJ()',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'04',.T.},{'NT4_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Andamento',.T.},{'Codigo del seguimiento',.T.},{'Progress Code',.T.},{'',.T.},{"ExistChav('NT4',M->NT4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT4","NT4_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'05',.T.},{'NT4_FASEPR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Fase Process',.T.},{'Fase Proces.',.T.},{'Proc.Phase',.T.},{'Fase Processual',.T.},{'Fase Procesall',.T.},{'Process Phase',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURA100FASE()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'06',.T.},{'NT4_RESUMO',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Resumo',.T.},{'Resumen',.T.},{'Summary',.T.},{'Resumo do Andamento',.T.},{'Resumen Tramitación',.T.},{'Progress Summary',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'07',.T.},{'NT4_DTANDA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Andamento',.T.},{'Fch.Tramitac',.T.},{'Prog.Date',.T.},{'Data do Andamento',.T.},{'Fecha de Tramitación',.T.},{'Progress Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'08',.T.},{'NT4_PCLIEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'P/ Cliente?',.T.},{'¿Al cliente?',.T.},{'To Customer',.T.},{'Aparece Para Cliente?',.T.},{'¿Visible para el cliente?',.T.},{'Display to customer',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=SÍ;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"!('CORRESPONDENTES' $ JurGrpRest())",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'09',.T.},{'NT4_CFASE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Fase',.T.},{'Cod Etapa',.T.},{'Stage Code',.T.},{'Código Fase Processual',.T.},{'Codigo Etapa Procesal',.T.},{'Procedural Stage Code',.T.},{'',.T.},{"(ExistCpo('NQG',M->NT4_CFASE,1).And.JurVldRest('NQG',M->NT4_CFASE)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQG',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'10',.T.},{'NT4_DFASE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Fase',.T.},{'Desc Etapa',.T.},{'Phase Desc.',.T.},{'Descrição Fase Processual',.T.},{'Descrip. Fase Procesal',.T.},{'Procedural Stage Descript',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQG',1,xFilial('NQG')+NT4->NT4_CFASE,'NQG_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQG',1,xFilial('NQG')+NT4->NT4_CFASE,'NQG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'11',.T.},{'NT4_CATO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Ato',.T.},{'Cod Acto',.T.},{'Act Code',.T.},{'Código Ato Processual',.T.},{'Codigo Acto Procesal',.T.},{'Procedural Act Code',.T.},{'',.T.},{"(ExistCpo('NRO',M->NT4_CATO,1).And.JurVldRest('NRO',M->NT4_CATO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!('CORRESPONDENTES' $ JURGRPREST()),JA100SGATO(),'001')",.T.},{'NRO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!('CORRESPONDENTES' $ JurGrpRest())",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'12',.T.},{'NT4_DATO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Ato',.T.},{'Desc Acto',.T.},{'Act Descript',.T.},{'Descrição Ato Processual',.T.},{'Descrip. Acto Procesal',.T.},{'Procedural Act Descriptio',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRO',1,xFilial('NRO')+NT4->NT4_CATO,'NRO_DESC'), JurGatilho('NT4_CATO','NRO','NRO_DESC','NT4MASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRO',1,xFilial('NRO')+NT4->NT4_CATO,'NRO_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'13',.T.},{'NT4_CPERIT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Perito',.T.},{'Cod Perito',.T.},{'Expert Code',.T.},{'Código do Perito',.T.},{'Codigo del Perito',.T.},{'Expert Code',.T.},{'',.T.},{"(ExistCpo('NQL',M->NT4_CPERIT,1).And.JurVldRest('NQL',M->NT4_CPERIT)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQLNT4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'14',.T.},{'NT4_DPERIT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Perito',.T.},{'Nombre Exper',.T.},{'Expert Name',.T.},{'Nome do Perito',.T.},{'Nombre del Experto',.T.},{'Expert Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQL',1,xFilial('NQL')+NT4->NT4_CPERIT,'NQL_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQL',1,xFilial('NQL')+NT4->NT4_CPERIT,'NQL_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'15',.T.},{'NT4_DPERES',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Espec Perito',.T.},{'Espec.Expert',.T.},{'ExprtSpecial',.T.},{'Especialidade do Perito',.T.},{'Especialidad del Experto',.T.},{'Expert Specialization',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQB',1,XFILIAL('NQB')+NQL->NQL_CESPEC,'NQB_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQB',1,xFilial('NQB')+NQL->NQL_CESPEC,'NQB_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'16',.T.},{'NT4_CASSIS',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Assisten',.T.},{'Cod Asisten',.T.},{'Assist Code',.T.},{'Código do Assistente',.T.},{'Codigo del Asistente',.T.},{'Assistant Code',.T.},{'',.T.},{"(ExistCpo('NQL',M->NT4_CASSIS,1).And.JurVldRest('NQL',M->NT4_CASSIS)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQLNT4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'17',.T.},{'NT4_DASSIS',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Assist',.T.},{'Nombre Asist',.T.},{'Assist.Name',.T.},{'Nome do Assistente',.T.},{'Nombre del Asistente',.T.},{'Assistant Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQL',1,XFILIAL('NQL')+NT4->NT4_CASSIS,'NQL_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQL',1,xFilial('NQL')+NT4->NT4_CASSIS,'NQL_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'18',.T.},{'NT4_DASTES',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Espec Assist',.T.},{'Espec.Asiste',.T.},{'Assist.Esp.',.T.},{'Especialidade Assistente',.T.},{'Especialidad del Asistent',.T.},{'Assistant Espec.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQB',1,XFILIAL('NQB')+NQL->NQL_CESPEC,'NQB_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQB',1,xFilial('NQB')+NQL->NQL_CESPEC,'NQB_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'19',.T.},{'NT4_CJZREL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Juíz Rel',.T.},{'Cod Juez Rel',.T.},{'Rep Jud Code',.T.},{'Código Juíz Relator',.T.},{'Codigo Juez Relator',.T.},{'Reporting Judge Code',.T.},{'',.T.},{"(ExistCpo('NQH',M->NT4_CJZREL,1).AND.JA100VLNQH('NT4_CJZREL').AND.JurVldRest('NQH',M->NT4_CJZREL)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQHNT4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA100JZ().AND.JA100WHJZ('NT4_CJZREL')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'20',.T.},{'NT4_DJZREL',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nom Juíz Rel',.T.},{'Nom Juez Rel',.T.},{'Rep Judge Nm',.T.},{'Nome Juíz Relator',.T.},{'Nombre Juez Relator',.T.},{'Reporting Judge Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQH',1,XFILIAL('NQH')+NT4->NT4_CJZREL,'NQH_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQH',1,xFilial('NQH')+NT4->NT4_CJZREL,'NQH_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'21',.T.},{'NT4_CJZREV',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Juíz Rev',.T.},{'Cod Juez Rev',.T.},{'Rev Judge Cd',.T.},{'Código Juíz Revisor',.T.},{'Codigo Juez Revisor',.T.},{'Reviewer Judge Code',.T.},{'',.T.},{"(ExistCpo('NQH',M->NT4_CJZREV,1).AND.JA100VLNQH('NT4_CJZREV').AND.JurVldRest('NQH',M->NT4_CJZREV)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQHNT4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA100JZ().AND.JA100WHJZ('NT4_CJZREV')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'22',.T.},{'NT4_DJZREV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nom Juíz Rev',.T.},{'Nom Juez Rev',.T.},{'Rev Judge Nm',.T.},{'Nome Juíz Revisor',.T.},{'Nombre Juez Revisor',.T.},{'Reviewer Judge Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQH',1,XFILIAL('NQH')+NT4->NT4_CJZREV,'NQH_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQH',1,XFILIAL('NQH')+NT4->NT4_CJZREV,'NQH_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'23',.T.},{'NT4_CJZVOG',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Juíz Vog',.T.},{'Cod Juez Voc',.T.},{'Vog Judge Cd',.T.},{'Codigo Juiz Vogal',.T.},{'Codigo Juez Vocal',.T.},{'Vogal Judge Code',.T.},{'',.T.},{"(ExistCpo('NQH',M->NT4_CJZVOG,1).AND.JA100VLNQH('NT4_CJZVOG').AND.JurVldRest('NQH',M->NT4_CJZVOG)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQHNT4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA100JZ().AND.JA100WHJZ('NT4_CJZVOG')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'24',.T.},{'NT4_DJZVOG',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nom Juíz Vog',.T.},{'Nom Juez Voc',.T.},{'Vog Judge Cd',.T.},{'Nome Juíz Vogal',.T.},{'Nombre Juez Vocal',.T.},{'Vogal Judge Code',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQH',1,XFILIAL('NQH')+NT4->NT4_CJZVOG,'NQH_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQH',1,XFILIAL('NQH')+NT4->NT4_CJZVOG,'NQH_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'25',.T.},{'NT4_IMPXML',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Import XML?',.T.},{'¿Import.XML?',.T.},{'XML Import?',.T.},{'Importado Xml?',.T.},{'¿Importado XML?',.T.},{'XML Imported?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=SÍ;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'26',.T.},{'NT4_EMAIL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'E-mail Env?',.T.},{'¿E-mail Env?',.T.},{'Email Sent?',.T.},{'E-mail Enviado?',.T.},{'¿E-mail Enviado?',.T.},{'Email Sent?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=SÍ;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'27',.T.},{'NT4_DTINCL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusão',.T.},{'Fch. Inclus.',.T.},{'Inclusion Dt',.T.},{'Data de Inclusão',.T.},{'Fcecha de Inclusion',.T.},{'Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'28',.T.},{'NT4_USUINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Inclusão',.T.},{'Usu Inclus.',.T.},{'Inclusion Us',.T.},{'Usuário de Inclusão',.T.},{'Usuario de Inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'29',.T.},{'NT4_DTALTE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Últ Alt',.T.},{'Fch Ult Mod.',.T.},{'Last Ch Dt',.T.},{'Data Última Alteração',.T.},{'Fecha Ultima Modificacion',.T.},{'Last Change Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'30',.T.},{'NT4_USUALT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Ult Alt',.T.},{'Usu Ult Alt',.T.},{'Lst.Chg.User',.T.},{'Usuar Ult Alteracao',.T.},{'Usuário última Alteración',.T.},{'Last Change User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'31',.T.},{'NT4_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),Posicione('NSZ',1,xFilial('NSZ')+M->NT4_CAJURI,'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT4->NT4_CAJURI,'NSZ_CCLIEN')",.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'32',.T.},{'NT4_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),Posicione('NSZ',1,xFilial('NSZ')+M->NT4_CAJURI,'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT4->NT4_CAJURI,'NSZ_LCLIEN')",.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'33',.T.},{'NT4_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Nm',.T.},{'Razão Social do Cliente',.T.},{'Razon Social del Cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),POSICIONE('SA1',1,XFILIAL('SA1')+M->NT4_CCLIEN+M->NT4_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'34',.T.},{'NT4_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm Caso',.T.},{'Num Caso',.T.},{'Case Nr',.T.},{'Número do Caso',.T.},{'Numero del Caso',.T.},{'Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NT4_CAJURI,'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NT4->NT4_CAJURI,'NSZ_NUMCAS')",.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'35',.T.},{'NT4_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Título del Caso',.T.},{'Case Title',.T.},{'@S95',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA095TICAS('NT4_CAJURI','NT4_CCLIEN','NT4_LCLIEN','NT4_NUMCAS')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'36',.T.},{'NT4_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Ativo',.T.},{'Polo Activo',.T.},{'Active Pole',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Active Pole',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),Posicione('NT9',3,XFILIAL('NT9')+M->NT4_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT4->NT4_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'37',.T.},{'NT4_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo passivo',.T.},{'Polo Pasivo',.T.},{'Passive Pole',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Passive Pole',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),Posicione('NT9',3,XFILIAL('NT9')+M->NT4_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NT4->NT4_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'38',.T.},{'NT4_SITUAC',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situacao',.T.},{'Situación',.T.},{'Status',.T.},{'Situacao do Processo',.T.},{'SItuación del Proceso',.T.},{'Process Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+M->NT4_CAJURI,'NSZ_SITUAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+NT4->NT4_CAJURI,'NSZ_SITUAC'))",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'39',.T.},{'NT4_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Nr',.T.},{'Número do  Processo',.T.},{'Numero de Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT4_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,xFilial('NUQ')+NT4->NT4_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'40',.T.},{'NT4_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Distrib',.T.},{'Fch.Distrib',.T.},{'Dist.Date',.T.},{'Data de Distribuição',.T.},{'Fecha de Distribucion',.T.},{'Distribution Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NT4_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NT4_CAJURI+'1','NUQ_DTDIST'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NT4->NT4_CAJURI+'1','NUQ_DTDIST')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'41',.T.},{'NT4_CFWLP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Fwp',.T.},{'Cód Fwp',.T.},{'Foll.Code',.T.},{'Código do Follow-up',.T.},{'Código del Follow-up',.T.},{'Followup Code',.T.},{'',.T.},{"ExistCpo('NTA',M->NT4_CFWLP,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA106GETCF()',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'42',.T.},{'NT4_DTDESC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Ordem Desc',.T.},{'Orden Desc',.T.},{'Disc. Order',.T.},{'Data para ordenação decre',.T.},{'Fecha para orden decre',.T.},{'Date for decre order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'43',.T.},{'NT4_REGIST',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Registro',.T.},{'Registro',.T.},{'Record',.T.},{'Registro',.T.},{'Registro',.T.},{'Record',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'44',.T.},{'NT4_FLAG01',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Não;2=Sim',.T.},{'1=No;2=Si',.T.},{'1=No;2=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'45',.T.},{'NT4_CINSTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Instanci',.T.},{'Cod Instanci',.T.},{'Instance Cod',.T.},{'Codigo da Instancia',.T.},{'Codigo de Instancia',.T.},{'Instance Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NUQ',M->NT4_CAJURI+M->NT4_CINSTA,5)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUQNT4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'46',.T.},{'NT4_CADITI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Aditivo',.T.},{'Cod Aditivo',.T.},{'Aditive Code',.T.},{'Codigo do aditivo',.T.},{'Codigo de aditivo',.T.},{'Aditive Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NXY',M->NT4_CADITI+M->NT4_CAJURI,2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXYNT4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'47',.T.},{'NT4_CUNIDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Unidade',.T.},{'Cod Unidad',.T.},{'Unit Code',.T.},{'Codigo da unidade',.T.},{'Codigo de unidad',.T.},{'Unit Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NYJ',M->NT4_CAJURI+M->NT4_CUNIDA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYJNT4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT4',.T.},{'48',.T.},{'NT4_CCONCE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Concessa',.T.},{'Cod Conces',.T.},{'Conces Code',.T.},{'Codigo da concessao',.T.},{'Codigo de concesion',.T.},{'Concession Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NWU',M->NT4_CAJURI+M->NT4_CCONCE,2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NWUNT4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'01',.T.},{'NT5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'02',.T.},{'NT5_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NT5',M->NT5_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT5","NT5_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'03',.T.},{'NT5_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Código do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NT5_CCONTR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'04',.T.},{'NT5_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Idioma',.T.},{'Cod. Idioma',.T.},{'Language Cd',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{'ExistCpo("NR1",M->NT5_CIDIOM, 1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'05',.T.},{'NT5_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Language Des',.T.},{'Descrição Idioma',.T.},{'Descripcion idioma',.T.},{'Language Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NT5->NT5_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NT5->NT5_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'06',.T.},{'NT5_TITULO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título',.T.},{'Titulo',.T.},{'Title',.T.},{'Título',.T.},{'Titulo',.T.},{'Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT5',.T.},{'07',.T.},{'NT5_REV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado',.T.},{'Revisado',.T.},{'Reviewed',.T.},{'Revisado',.T.},{'Revisado',.T.},{'Reviewed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'01',.T.},{'NT7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'02',.T.},{'NT7_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NT7',M->NT7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT7","NT7_COD",1)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'03',.T.},{'NT7_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cod',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NT7_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'04',.T.},{'NT7_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'05',.T.},{'NT7_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Codigo do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'06',.T.},{'NT7_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Idioma',.T.},{'Cod. Idioma',.T.},{'Language Cd',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{'ExistCpo("NR1",M->NT7_CIDIOM, 1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'07',.T.},{'NT7_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang. Desc.',.T.},{'Descricao do Idioma',.T.},{'Descripcion del Idioma',.T.},{'Language Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NT7->NT7_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NT7->NT7_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'08',.T.},{'NT7_TITULO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título',.T.},{'Titulo',.T.},{'Title',.T.},{'Título',.T.},{'Titulo',.T.},{'Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT7',.T.},{'09',.T.},{'NT7_REV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado',.T.},{'Revisado',.T.},{'Reviewed',.T.},{'Revisado',.T.},{'Revisado',.T.},{'Reviewed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT8',.T.},{'01',.T.},{'NT8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT8',.T.},{'02',.T.},{'NT8_CODCAB',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod.Cabec.',.T.},{'Cod.Encabez.',.T.},{'Header Code',.T.},{'Codigo do Cabecalho',.T.},{'Codigo del Encabezamiento',.T.},{'Header Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT8',.T.},{'03',.T.},{'NT8_CODITE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Item',.T.},{'Cod Item',.T.},{'Item Code',.T.},{'Codigo do item',.T.},{'Codigo del item',.T.},{'Item Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT8',.T.},{'04',.T.},{'NT8_TITULO',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Titulo',.T.},{'Titulo',.T.},{'Title',.T.},{'Titulo do Campo',.T.},{'Titulo del Campo',.T.},{'Field Title',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT8',.T.},{'05',.T.},{'NT8_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'01',.T.},{'NT9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'02',.T.},{'NT9_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Leg.Subj.Cd.',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NT9_CAJURI,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'03',.T.},{'NT9_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NT9',M->NZS_COD+M->NT9_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NT9","NT9_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'04',.T.},{'NT9_TIPOCL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cliente?',.T.},{'¿Cliente?',.T.},{'Client?',.T.},{'Cliente?',.T.},{'¿Cliente?',.T.},{'Client?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'05',.T.},{'NT9_TFORNE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fornecedor?',.T.},{'¿Proveedor?',.T.},{'Supplier?',.T.},{'Fornecedor?',.T.},{'¿Proveedor?',.T.},{'Supplier?',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'06',.T.},{'NT9_PRINCI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Principal?',.T.},{'¿Principal?',.T.},{'Main?',.T.},{'Principal?',.T.},{'¿Principal?',.T.},{'Main?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'07',.T.},{'NT9_TIPOEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Polo',.T.},{'Polo',.T.},{'Party',.T.},{'Polo do Envolvido',.T.},{'Polo del Comprometido',.T.},{'Involved Party',.T.},{'',.T.},{'Pertence("123456")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Polo Ativo;2=Polo Passivo;3=Terceiro Interessado;4=Sociedade Envolvida;5=Participacao Societaria;6=Administracao',.T.},{'1=Polo Adtivo;2=Polo Pasivo;3=Tercer Interesado;4=Sociedad Involucrada;5=Participacion Societaria;6=Administracion',.T.},{'1=Plaintiff;2=Defendant;3=Third party;4=Partnership Involved;5=Partnership Share;6=Administration',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'08',.T.},{'NT9_ISENTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Isento Anuid',.T.},{'Exento Anuid',.T.},{'Annuity Exem',.T.},{'Isento de Anuidade',.T.},{'Exento de Anuidad',.T.},{'Annuity Exempt Party',.T.},{'',.T.},{'PERTENCE("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'09',.T.},{'NT9_CTPENV',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Tipo Env',.T.},{'Cod Tipo Com',.T.},{'Rel Type Cd',.T.},{'Codigo Tipo Envolvimento',.T.},{'Codigo Tipo compromiso',.T.},{'Relationship Type Code',.T.},{'',.T.},{"ExistCpo('NQA',M->NT9_CTPENV,1).And.JURA105TE2().And.JurVldRest('NQA',M->NT9_CTPENV)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQANT9',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'10',.T.},{'NT9_DTPENV',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Env',.T.},{'Des Tipo Com',.T.},{'Relat Tp Des',.T.},{'Desc Tipo Envolvimento',.T.},{'Desc Tipo Compromiso',.T.},{'Relationship Type Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'11',.T.},{'NT9_CEMPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"Vazio().Or.( JVldClRst(M->NT9_CEMPCL,M->NT9_LOJACL) .And.ExistCpo('SA1',M->NT9_CEMPCL).And.JA105VLCLI())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NT9',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J095NT9Cli()',.T.},{'',.T.},{'001',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'12',.T.},{'NT9_LOJACL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{"ExistCpo('SA1',FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL')).Or.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J095NT9Cli()',.T.},{'',.T.},{'002',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'13',.T.},{'NT9_NOME',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome do Envolvido',.T.},{'Nombre del Comprometido',.T.},{'Involved Party Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'14',.T.},{'NT9_CFORNE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Forneced',.T.},{'Cod.Proveed.',.T.},{'Supplier Cd',.T.},{'Código Fornecedor',.T.},{'Codigo Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{"Vazio() .OR. ExistCpo('SA2', M->NT9_CFORNE,,,, .F.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2A',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J095NT9For()',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'15',.T.},{'NT9_LFORNE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Fornece',.T.},{'Tienda Prov.',.T.},{'Supplier Un',.T.},{'Loja Fornecedor',.T.},{'Tienda proveedor',.T.},{'Supplier Unit',.T.},{'@!',.T.},{"Vazio() .OR. ExistCpo('SA2', M-> NT9_CFORNE + M-> NT9_LFORNE, 1,,, .F.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J095NT9For()',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'16',.T.},{'NT9_TIPOP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pessoa',.T.},{'Tipo Persona',.T.},{'Person Type',.T.},{'Tipo Pessoa',.T.},{'Tipo Persona',.T.},{'Person Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fisica;2=Juridica',.T.},{'1=Fisica;2=Juridica',.T.},{'1=Individual;2=Legal Entity',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'17',.T.},{'NT9_CGC',.T.},{'C',.T.},{14,.T.},{0,.T.},{'CNPJ/CPF',.T.},{'RNPJ/RPF',.T.},{'CNPJ/CPF',.T.},{'Cnpj/Cpf do Envolvido',.T.},{'RNPJ/RPF del Comprometido',.T.},{'Involved Party CNPJ/CPF',.T.},{'',.T.},{'Vazio().OR.(CGC(M->NT9_CGC).AND.JURA095FUN())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'JUR105CGC2()',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'18',.T.},{'NT9_RESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Resp Vlr En?',.T.},{'¿Resp Vlr C?',.T.},{'Ans Inv Vl?',.T.},{'Responde Valor Envolvido?',.T.},{'¿Responde Valor Comp?',.T.},{'Answer Involved Value?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'19',.T.},{'NT9_DTNASC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Nasc',.T.},{'Fc Nacimient',.T.},{'DOB',.T.},{'Data de Nascimento',.T.},{'Fecha de Nacimiento',.T.},{'Date of Birth',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'CTOD("//")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'20',.T.},{'NT9_DTADM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Admissão',.T.},{'Fch. Ingreso',.T.},{'Admission Dt',.T.},{'Data de Admissão',.T.},{'Fecha de Ingreso',.T.},{'Admission Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'CTOD("//")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'21',.T.},{'NT9_DTDEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Demissão',.T.},{'Fch.Despido',.T.},{'Dismissal Dt',.T.},{'Data de Demissão',.T.},{'Fecha de Despido',.T.},{'Dismissal Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'CTOD("//")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'22',.T.},{'NT9_CADVPC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Adv Pt C',.T.},{'Cod Adv Pt C',.T.},{'C Pt Adv Cd',.T.},{'Código Adv Part Contraria',.T.},{'Codigo Adv Part Contraria',.T.},{'Contrary Part Adv Code',.T.},{'',.T.},{"(ExistCpo('NRS',M->NT9_CADVPC,1).And.JurVldRest('NRS',M->NT9_CADVPC)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRS',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'23',.T.},{'NT9_DADVPC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des Adv Pt C',.T.},{'Des Abog Pt',.T.},{'Adv.P Law.De',.T.},{'Desc Adv Part Contraria',.T.},{'Desc Abog Part Contraria',.T.},{'Adv Party Lawyer Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NRS',1,XFILIAL('NRS')+NT9->NT9_CADVPC,'NRS_DADVPC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRS',1,xFilial('NRS')+NT9->NT9_CADVPC,'NRS_DADVPC')",.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'24',.T.},{'NT9_NUMAP',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Apolice',.T.},{'Nº Poliza',.T.},{'Policy Nr',.T.},{'Número Da Apolice',.T.},{'Numero de la poliza',.T.},{'Policy Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'25',.T.},{'NT9_DDD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'DDD',.T.},{'DDD',.T.},{'DDD',.T.},{'Código do DDD',.T.},{'Codigo de DDD',.T.},{'DDD Code',.T.},{'999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'26',.T.},{'NT9_TELEFO',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No',.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'27',.T.},{'NT9_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'E-mail Envia',.T.},{'E-mail Envia',.T.},{'Sends E-mail',.T.},{'E-mail Envia',.T.},{'E-mail Envia',.T.},{'Sends E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'28',.T.},{'NT9_CTPS',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cart.Profis.',.T.},{'Reg Profes.',.T.},{'Empl. Book',.T.},{'Cart. Profis. Envolvido',.T.},{'Reg Profes. Compromiso',.T.},{'Involved P. Employm. Book',.T.},{'@R 999.999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'29',.T.},{'NT9_SERIE',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Serie Cart.',.T.},{'Serie Cart.',.T.},{'Book Series',.T.},{'Serie Cart. Profissional',.T.},{'Serie Reg Prof.',.T.},{'Employment Book Series',.T.},{'99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'30',.T.},{'NT9_PIS',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Numero PIS',.T.},{'Numero PIS',.T.},{'PIS Number',.T.},{'Numero PIS',.T.},{'Numero PIS',.T.},{'PIS Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'31',.T.},{'NT9_VLRUSA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Ult Sal',.T.},{'Vlr Ult Sal',.T.},{'Last Sal Vl',.T.},{'Valor Ultimo Salario',.T.},{'Valor Ultimo Salario',.T.},{'Last Salary Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'32',.T.},{'NT9_CCRGDP',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Cargo F',.T.},{'Cod Cargo Em',.T.},{'Empl Pos Cod',.T.},{'Código do Cargo Func',.T.},{'Codigo del Cargo Empleado',.T.},{'Employee Position Code',.T.},{'',.T.},{"ExistCpo('SQ3',M->NT9_CCRGDP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURSQ3',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'33',.T.},{'NT9_DCRGDP',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Cargo F',.T.},{'Des Cargo F',.T.},{'Empl.Pos.Des',.T.},{'Descricao do Cargo Func',.T.},{'Descripcion de Cargo Func',.T.},{'Employee Position Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SQ3',1,xFilial('SQ3')+NT9->NT9_CCRGDP,'Q3_DESCSUM'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SQ3',1,xFilial('SQ3')+NT9->NT9_CCRGDP,'Q3_DESCSUM')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'34',.T.},{'NT9_CFUNDP',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Função F',.T.},{'Cod Func. Em',.T.},{'E. Fun. Cd.',.T.},{'Código Da Função Func',.T.},{'Codigo de la Func. Empl.',.T.},{'Employee Function Code',.T.},{'',.T.},{"ExistCpo('SRJ',M->NT9_CFUNDP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SRJ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'35',.T.},{'NT9_DFUNDP',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Desc Função',.T.},{'Desc Funcion',.T.},{'Function Des',.T.},{'Descrição Da Função Clien',.T.},{'Descripcion Funcion Clien',.T.},{'Customer Function Descrip',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SRJ',1,xFilial('SRJ')+NT9->NT9_CFUNDP,'RJ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SRJ',1,xFilial('SRJ')+NT9->NT9_CFUNDP,'RJ_DESC')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'36',.T.},{'NT9_CLTDP',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Loc Tr F',.T.},{'Cod.Lug.Tr.F',.T.},{'Work Loc. Cd',.T.},{'Cód Local de Trabalho Cli',.T.},{'Cod.Lugar de trabajo clie',.T.},{'Cust Work Loc Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NT9_CLTDP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'37',.T.},{'NT9_DLTDP',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Loc Tr F',.T.},{'Des Loc Tr F',.T.},{'Empl.Workp.D',.T.},{'Desc Local Trabalho Func',.T.},{'Desc Local Trabajo Func',.T.},{'Employee Workplace Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NS7',1,xFilial('NTB')+NT9->NT9_CLTDP,'NS7_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NT9->NT9_CLTDP,'NS7_NOME')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'38',.T.},{'NT9_OBSERV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'39',.T.},{'NT9_CCGECL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Cargo',.T.},{'Cod Cargo',.T.},{'Position Cd',.T.},{'Código do Cargo Cliente',.T.},{'Codigo del Cargo Cliente',.T.},{'Customer Position Code',.T.},{'',.T.},{"(ExistCpo('NRP',M->NT9_CCGECL,1).AND.JA105VNRP()).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRP1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'40',.T.},{'NT9_DCGECL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Cargo',.T.},{'Desc Cargo',.T.},{'Position Des',.T.},{'Descrição do Cargo Client',.T.},{'Descr. del Cargo Cliente',.T.},{'Cust Position Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NRP',1,XFILIAL('NRP')+NT9->NT9_CCGECL,'NRP_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRP',1,xFilial('NRP')+NT9->NT9_CCGECL,'NRP_DESC')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'41',.T.},{'NT9_CFUNCL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Função',.T.},{'Cod Funcion',.T.},{'Function Cd',.T.},{'Código Da Função Cliente',.T.},{'Codigo de la Func Cliente',.T.},{'Customer Function Code',.T.},{'',.T.},{"(ExistCpo('NS6',M->NT9_CFUNCL,1).AND.JA105VNS6()).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS61',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'42',.T.},{'NT9_DFUNCL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Loc Trab',.T.},{'Des.Loc.Trab',.T.},{'Work Loc Des',.T.},{'Desc Local de Trabalho Cl',.T.},{'Desc.Local de Trabajo Cl',.T.},{'Customer Work Location Dc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NS6',1,XFILIAL('NS6')+NT9->NT9_CFUNCL,'NS6_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS6',1,xFilial('NS6')+NT9->NT9_CFUNCL,'NS6_DESC')",.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'43',.T.},{'NT9_CLOCTR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Loc T Cl',.T.},{'Cod.Lug.T.Cl',.T.},{'T CI Loc Cd',.T.},{'Cód Local de Trabalho Cli',.T.},{'Cod Local de Trabajo Cli.',.T.},{'Customer Work Place Code',.T.},{'',.T.},{"(ExistCpo('NTB',M->NT9_CLOCTR,1).AND.JURA105NTB()).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NTB',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'44',.T.},{'NT9_DLOCTR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Loc T Cl',.T.},{'Des.Loc.T.Cl',.T.},{'Work Loc Des',.T.},{'Desc Local de Trab Client',.T.},{'Desc.Local de Trab.Client',.T.},{'Customer Work Location Dc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NTB' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NTB' + DUPLAS  + ')+NT9->NT9_CLOCTR,' + DUPLAS  + 'NTB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NTB",1,xFilial("NTB")+NT9->NT9_CLOCTR,"NTB_DESC")',.T.},{'',.T.},{'2',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'45',.T.},{'NT9_DDDCLI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'DDD Cliente',.T.},{'DDD Cliente',.T.},{'Customer DDD',.T.},{'Código do DDD',.T.},{'Codigo del DDD',.T.},{'DDD Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'46',.T.},{'NT9_TELECL',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Tel Cliente',.T.},{'Tel Cliente',.T.},{'Client Phone',.T.},{'Telefone do Cliente',.T.},{'Telefono de Cliente',.T.},{'Client Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_TEL'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_TEL')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'47',.T.},{'NT9_ENDECL',.T.},{'C',.T.},{80,.T.},{0,.T.},{'End Cliente',.T.},{'Dir Cliente',.T.},{'Cust. Addr.',.T.},{'Endereço do Cliente',.T.},{'Direccion del Cliente',.T.},{'Customer Address',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_END'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_END')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'48',.T.},{'NT9_BAIRRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'49',.T.},{'NT9_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'UF',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'UF',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'',.T.},{'Vazio() .OR. ExistCpo("SX5","12"+M->NT9_ESTADO)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'50',.T.},{'NT9_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Munic.',.T.},{'Cod. Munic.',.T.},{'City Code',.T.},{'Código do Município',.T.},{'Codigo del Municipio',.T.},{'City Code',.T.},{'',.T.},{'Vazio() .OR. ExistCpo("CC2",M->NT9_ESTADO+M->NT9_CMUNIC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NT9',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'51',.T.},{'NT9_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc. Munic.',.T.},{'Desc. Munic.',.T.},{'City Desc',.T.},{'Descrição do Município',.T.},{'Descripcion del Município',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE( ' + DUPLAS  + 'CC2' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ') + NT9->NT9_ESTADO + NT9->NT9_CMUNIC, ' + DUPLAS  + 'CC2_MUN' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'52',.T.},{'NT9_CEP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'53',.T.},{'NT9_EMAICL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'E-mail Clien',.T.},{'E-mail Clien',.T.},{'Cust. Email',.T.},{'E-mail Cliente',.T.},{'E-mail Cliente',.T.},{'Customer E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_EMAIL'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NT9->NT9_CEMPCL+NT9->NT9_LOJACL,'A1_EMAIL')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'54',.T.},{'NT9_CNOMEA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Nome Con PA',.T.},{'Nbr Con PA',.T.},{'AP Con Name',.T.},{'Nome Concatenado P. Ativo',.T.},{'Nombre Concatenado P. Act',.T.},{'Active P Concat Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'55',.T.},{'NT9_CNOMEP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Nome Con PP',.T.},{'Nbr Con PP',.T.},{'PP Con Name',.T.},{'Nome Concat. P. Passivo',.T.},{'Nombre Concat. P. Pasivo',.T.},{'Passive P Concat Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'56',.T.},{'NT9_DTSAID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Saída',.T.},{'Fecha salida',.T.},{'Outflow Dt',.T.},{'Data de Saída',.T.},{'Fecha de salida',.T.},{'Outflow Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'57',.T.},{'NT9_CNOMET',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Nome Con TI',.T.},{'Nomb Con TI',.T.},{'IT Con Name',.T.},{'Nome Conc. Terceiro Int.',.T.},{'Nombre Conc. Tercero Int',.T.},{'Nombre Conc. Tercero Int',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'58',.T.},{'NT9_RG',.T.},{'C',.T.},{15,.T.},{0,.T.},{'RG',.T.},{'DNI',.T.},{'ID',.T.},{'RG',.T.},{'RG',.T.},{'ID',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'59',.T.},{'NT9_INSCR',.T.},{'C',.T.},{18,.T.},{0,.T.},{'Ins Estadual',.T.},{'Ins Estadual',.T.},{'State Regist',.T.},{'Inscrição Estadual',.T.},{'Inscripcion Estadual',.T.},{'State Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'60',.T.},{'NT9_INSCRM',.T.},{'C',.T.},{18,.T.},{0,.T.},{'Ins Municip.',.T.},{'Ins Municip.',.T.},{'City Regist',.T.},{'Inscrição Municipal',.T.},{'Inscripcion Municipal',.T.},{'City Registraton',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'61',.T.},{'NT9_NIRE',.T.},{'C',.T.},{11,.T.},{0,.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'62',.T.},{'NT9_CNACIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Nacionalidad',.T.},{'Nacionalidad',.T.},{'Nationality',.T.},{'Nacionalidade',.T.},{'Nacionalidad',.T.},{'Nationality',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'34',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'63',.T.},{'NT9_DNACIO',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Naciona',.T.},{'Desc Naciona',.T.},{'National Des',.T.},{'Descrição Nacionalidade',.T.},{'Descripcion Nacionalidad',.T.},{'Nationality Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"34"+NT9->NT9_CNACIO,"X5_DESCRI"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"34"+NT9->NT9_CNACIO,"X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'64',.T.},{'NT9_CESTCV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Estado Civil',.T.},{'Estado Civil',.T.},{'Marital Stat',.T.},{'Estado Civil',.T.},{'Estado Civil',.T.},{'Marital Status',.T.},{'',.T.},{'VAZIO() .OR. EXISTCPO("SX5","33"+M->NT9_CESTCV)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'33',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'65',.T.},{'NT9_DESTCV',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Est Civ',.T.},{'Desc Est Civ',.T.},{'Mar Stat Des',.T.},{'Descrição Estado Civil',.T.},{'Descrip. Estado Civil',.T.},{'Marital Status Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"33"+NT9->NT9_CESTCV,"X5_DESCRI"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"33"+NT9->NT9_CESTCV,"X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'66',.T.},{'NT9_CNEGOC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Negociaç',.T.},{'Cod Negoc',.T.},{'Negot Code',.T.},{'Código Negociação',.T.},{'Codigo Negociacion',.T.},{'Negotiation Code',.T.},{'',.T.},{"(ExistCpo('NXT',M->NT9_CNEGOC,1).And.JurVldRest('NXT',M->NT9_CNEGOC)) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXT',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'67',.T.},{'NT9_DNEGOC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Negocia',.T.},{'Desc Negocia',.T.},{'Negot Desc',.T.},{'Desc Negociação',.T.},{'Desc. Negociacion',.T.},{'Negotiation Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,POSICIONE("NXT",1,XFILIAL("NXT")+NT9->NT9_CNEGOC,"NXT_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NXT",1,xFilial("NXT")+NT9->NT9_CNEGOC,"NXT_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'68',.T.},{'NT9_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'69',.T.},{'NT9_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Curr Code',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NT9_CMOEDA,1).AND.(JAVLDCAMPO('NT9DETAIL', 'NT9_CMOEDA', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'70',.T.},{'NT9_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curr Desc',.T.},{'Descrição da Moeda',.T.},{'Descripcion de Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NT9->NT9_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NT9->NT9_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'71',.T.},{'NT9_PRECO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Preço',.T.},{'Precio',.T.},{'Price',.T.},{'Preço',.T.},{'Precio',.T.},{'Price',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'72',.T.},{'NT9_QTPARC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Qtde Parcela',.T.},{'Cant. Cuota',.T.},{'Install Qty',.T.},{'Quantidade de parcelas',.T.},{'Cantida de cuotas',.T.},{'Installments Quantity',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'73',.T.},{'NT9_DTENTR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Entrada',.T.},{'Fecha Entrad',.T.},{'Inflow Date',.T.},{'Data de entrada',.T.},{'Fecha de entrada',.T.},{'Inflow Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'74',.T.},{'NT9_CSITUA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Situação',.T.},{'Cod Situac',.T.},{'Status Code',.T.},{'Código da Situação',.T.},{'Codigo de la Situacion',.T.},{'Status Code',.T.},{'',.T.},{'(ExistCpo(' + DUPLAS  + 'NXU' + DUPLAS  + ',M->NT9_CSITUA,1).And.JurVldRest(' + SIMPLES + 'NXU' + SIMPLES + ',M->NT9_CSITUA)).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXU',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'75',.T.},{'NT9_DSITUA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Situaçã',.T.},{'Desc Situac.',.T.},{'Status Descr',.T.},{'Descrição da Situação',.T.},{'Descripcion de Situacion',.T.},{'Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,POSICIONE("NXU",1,XFILIAL("NXU")+NT9->NT9_CSITUA,"NXU_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NXU",1,xFilial("NXU")+NT9->NT9_CSITUA,"NXU_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'76',.T.},{'NT9_PERCAC',.T.},{'N',.T.},{3,.T.},{0,.T.},{'% Ações/Quot',.T.},{'% Acc/Cuotas',.T.},{'Shar/Quot %',.T.},{'% Ações/Quotas',.T.},{'% Acciones/Cuotas',.T.},{'Shares/Quotas %',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'77',.T.},{'NT9_OAB',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Núm. da OAB',.T.},{'Num. de OAB',.T.},{'OAB Numb.',.T.},{'Núm. do registro na OAB',.T.},{'Num. del registro en OAB',.T.},{'OAB Register Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'78',.T.},{'NT9_ATOENT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ato Entrada',.T.},{'Acto Entrada',.T.},{'Inflow Act',.T.},{'Ato Entrada',.T.},{'Acto Entrada',.T.},{'Inflow Act',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'79',.T.},{'NT9_ATOSAI',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ato Saída',.T.},{'Acto Salida',.T.},{'Outflow Act',.T.},{'Ato Saída',.T.},{'Acto Salida',.T.},{'Outflow Act',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NT9',.T.},{'80',.T.},{'NT9_TIPOQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Quot/Ac',.T.},{'Tp Cuot/Acc',.T.},{'Shr/Stck Tp',.T.},{'Tipo Quot/Ações',.T.},{'Tipo Cuot/Acciones',.T.},{'Shares/Stocks Type',.T.},{'',.T.},{"Vazio().Or.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Ordinárias;2=Preferenciais',.T.},{'1=Ordinarias;2=Preferidas',.T.},{'1=Common;2=Preferencial',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'01',.T.},{'NTA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'02',.T.},{'NTA_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod As Jur',.T.},{'Legal Mat Cd',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NTA_CAJURI,1).And.JurValTpAs(M->NTA_CAJURI).And.J162VTPAS('2')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA106CAJUR()',.T.},{'JURNSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J106HABCAJ()',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'03',.T.},{'NTA_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Follow-up',.T.},{'Codigo del Follow-up',.T.},{'Follow-up Code',.T.},{'',.T.},{"ExistChav('NTA',M->NTA_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NTA","NTA_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'04',.T.},{'NTA_CTIPO',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo de Follow-up',.T.},{'Tipo de Follow-up',.T.},{'Follow-up Type',.T.},{'',.T.},{"ExistCpo('NQS',M->NTA_CTIPO,1).And.JurVldRest('NQS',M->NTA_CTIPO)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGTF()',.T.},{'NQS',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'05',.T.},{'NTA_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tipo',.T.},{'Desc Tipo',.T.},{'Type Desc.',.T.},{'Descr Tipo de Follow-up',.T.},{'Descr Tipo de Follow-up',.T.},{'Follow-up Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQS',1,xFilial('NQS')+NTA->NTA_CTIPO,'NQS_DESC'), JurGatilho( 'NTA_CTIPO','NQS','NQS_DESC','NTAMASTER' ))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQS',1,xFilial('NQS')+NTA->NTA_CTIPO,'NQS_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'06',.T.},{'NTA_REAGEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Reagendado?',.T.},{'¿Reagendado?',.T.},{'Rescheduled?',.T.},{'Reagendado?',.T.},{'¿Reagendado?',.T.},{'Rescheduled?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'07',.T.},{'NTA_DTORIG',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Original',.T.},{'Fc Original',.T.},{'Original Dt',.T.},{'Data Original',.T.},{'Fecha Original',.T.},{'Original Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'08',.T.},{'NTA_DTFLWP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Follow-up',.T.},{'Fc Follow-u',.T.},{'Follow-up Dt',.T.},{'Data do Follow-up',.T.},{'Fecha de  Follow-up',.T.},{'Follow-up Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGDT()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'09',.T.},{'NTA_HORA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora',.T.},{'Hora',.T.},{'Time',.T.},{'Hora do Follow-up',.T.},{'Hora de Follow-up',.T.},{'Follow-up Time',.T.},{'99:99',.T.},{'If( Val(StrTran(M->NTA_HORA,":","")) == 0, .T., AtVldHora(M->NTA_HORA) )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGHO()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'10',.T.},{'NTA_DURACA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Duração',.T.},{'Duracion',.T.},{'Duration',.T.},{'Duração do Follow-up',.T.},{'Duracion del Follow-up',.T.},{'Follow-up Duration',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGDU()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'11',.T.},{'NTA_CPREPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód.Preposto',.T.},{'Cod.Prepuest',.T.},{'Agent Code',.T.},{'Código Preposto Follow-up',.T.},{'Codigo Prepuesto Follow-u',.T.},{'Follow-up Agent Code',.T.},{'',.T.},{"(ExistCpo('NQM',M->NTA_CPREPO,1).And.JurVldRest('NQM',M->NTA_CPREPO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGPR()',.T.},{'NQM',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'12',.T.},{'NTA_DPREPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Preposto',.T.},{'Des Prepueto',.T.},{'Agent Desc.',.T.},{'Descr Preposto Follow-up',.T.},{'Descr Prepuesto Follow-up',.T.},{'Follow-up Agent Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC','NTAMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'13',.T.},{'NTA_CADVCR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Advogado',.T.},{'Cod Abogado',.T.},{'Lawyer Code',.T.},{'Código Advogado',.T.},{'Codigo Abogado',.T.},{'Lawyer Code',.T.},{'',.T.},{"(ExistCpo('SU5',M->NTA_CADVCR,1).AND.JA106VSU5('NTAMASTER','NTA_CAJURI')).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NTA',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'14',.T.},{'NTA_DADVCR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nom Advogado',.T.},{'Nom Abogado',.T.},{'Lawyer Name',.T.},{'Nome Advogado',.T.},{'Nombre Abogado',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SU5',1,XFILIAL('SU5')+NTA->NTA_CADVCR,'U5_CONTAT'),JURGATILHO('NTA_CADVCR','SU5','U5_CONTAT','NTAMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('SU5',1,XFILIAL('SU5')+NTA->NTA_CADVCR,'U5_CONTAT')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'15',.T.},{'NTA_CRESUL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Result',.T.},{'Cod Result',.T.},{'Result Code',.T.},{'Cód Resultado Follow-up',.T.},{'Cód Resultado Follow-up',.T.},{'Follow-up Result Code',.T.},{'',.T.},{"(ExistCpo('NQN',M->NTA_CRESUL,1).And.JurVldRest('NQN',M->NTA_CRESUL)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JURA106R( 'NTA_CRESUL' )",.T.},{'NQN',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'16',.T.},{'NTA_DRESUL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Result',.T.},{'Des Result',.T.},{'Result Desc.',.T.},{'Desc Resultado Follow-up',.T.},{'Desc Resultado Follow-up',.T.},{'Follow-up Result Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(!INCLUI,Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_DESC'),JurGatilho('NTA_CRESUL','NQN','NQN_DESC','NTAMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'17',.T.},{'NTA_CATO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Ato',.T.},{'Cod Acto',.T.},{'Act Code',.T.},{'Cód do Ato Processual',.T.},{'Cod de Acto Procesal',.T.},{'Procedural Act Code',.T.},{'',.T.},{"(ExistCpo('NRO',M->NTA_CATO,1).And.JurVldRest('NRO',M->NTA_CATO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGAT()',.T.},{'NRO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'18',.T.},{'NTA_DATO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Ato',.T.},{'Desc Acto',.T.},{'Proc Desc',.T.},{'Descr do Ato Processual',.T.},{'Descr de Acto Procesual',.T.},{'Proceedings Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRO',1,xFilial('NRO')+NTA->NTA_CATO,'NRO_DESC'),JurGatilho('NTA_CATO','NRO','NRO_DESC','NTAMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRO',1,xFilial('NRO')+NTA->NTA_CATO,'NRO_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'19',.T.},{'NTA_CFASE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Fase',.T.},{'Cod Etapa',.T.},{'Phase Code',.T.},{'Cód Da Fase Processual',.T.},{'Cod de Etapa Procesal',.T.},{'Procedure Phase Code',.T.},{'',.T.},{"(ExistCpo('NQG',M->NTA_CFASE,1).And.JurVldRest('NQG',M->NTA_CFASE)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGFS()',.T.},{'NQG',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'20',.T.},{'NTA_DFASE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Fase',.T.},{'Des Fase',.T.},{'Phase Desc',.T.},{'Descr Da Fase Processual',.T.},{'Descr De Fase Procesual',.T.},{'Procedure Phase Desc.',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQG',1,xFilial('NQG')+NTA->NTA_CFASE,'NQG_DESC'), JurGatilho('NTA_CFASE','NQG','NQG_DESC','NTAMASTER'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQG',1,xFilial('NQG')+NTA->NTA_CFASE,'NQG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'21',.T.},{'NTA_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Follow-up',.T.},{'Descripcion del Follow-up',.T.},{'Follow-up Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JUR106SGDE()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'22',.T.},{'NTA_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusão',.T.},{'Fch. Inclus.',.T.},{'Inclusion Dt',.T.},{'Data Inclusão Follow-up',.T.},{'Fch. Inclusion Follow-up',.T.},{'Follow-up Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'23',.T.},{'NTA_USUINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Inclusão',.T.},{'Usu Inclus.',.T.},{'Inclusion Us',.T.},{'Usuário Inclus Follow-up',.T.},{'Usuario Inclus Follow-up',.T.},{'Follow-up Incl User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'24',.T.},{'NTA_DTALT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Últ Alter',.T.},{'Fch Ult Mod.',.T.},{'L. Ch. Dt.',.T.},{'Dt Últ Alter Follow-up',.T.},{'Fecha Ult Modif Follow-up',.T.},{'Follow-up Last Change Dt.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'25',.T.},{'NTA_USUALT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Alter',.T.},{'Usu Alter',.T.},{'Change User',.T.},{'Usuario Alt Follow-up',.T.},{'Usuario Alt Follow-up',.T.},{'Follow-up Change User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'26',.T.},{'NTA_USUCON',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Conclus',.T.},{'Usu Conclus',.T.},{'Compl. User',.T.},{'Usuario Conclus Follow-up',.T.},{'Usuario Conclus Follow-up',.T.},{'Follow-up Completion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'27',.T.},{'NTA_DTCON',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Conclusão',.T.},{'Fch.Conclus.',.T.},{'ConclusionDt',.T.},{'Data Conclusão Follow-up',.T.},{'Fecha Conclus. Follow-up',.T.},{'Follow-up Conclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'28',.T.},{'NTA_CFLWPP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Fol Pai',.T.},{'Cod Fol Prin',.T.},{'Par. Fol. Cd',.T.},{'Código Follow-up Pai',.T.},{'Codigo Follow-up Princip.',.T.},{'Parent Follow-up Code',.T.},{'',.T.},{"ExistCpo('NTA',M->NTA_CFLWPP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA106CFPAI()',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'29',.T.},{'NTA_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NTA_CAJURI,'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NTA->NTA_CAJURI,'NSZ_CCLIEN')",.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'30',.T.},{'NTA_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NTA_CAJURI,'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NTA->NTA_CAJURI,'NSZ_LCLIEN')",.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'31',.T.},{'NTA_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razão Social do cliente',.T.},{'Razon Social del cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('SA1',1,XFILIAL('SA1')+M->NTA_CCLIEN+M->NTA_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'32',.T.},{'NTA_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Núm Caso',.T.},{'Num Caso',.T.},{'Case Nr',.T.},{'Núm Caso do Processo',.T.},{'Num Caso del Proceso',.T.},{'Process Case Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NTA_CAJURI,'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1,xFilial('NSZ')+NTA->NTA_CAJURI,'NSZ_NUMCAS')",.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'33',.T.},{'NTA_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Título del Caso',.T.},{'Case Title',.T.},{'@S95',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA095TICAS('NTA_CAJURI','NTA_CCLIEN','NTA_LCLIEN','NTA_NUMCAS')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA095CASO()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'34',.T.},{'NTA_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NTA_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NTA->NTA_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'35',.T.},{'NTA_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NT9',3,XFILIAL('NT9')+M->NTA_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NT9',3,xFilial('NT9')+NTA->NTA_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'36',.T.},{'NTA_DSITUA',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação do Processo',.T.},{'Situacion del Proceso',.T.},{'Process Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),JURA095SIT(POSICIONE('NSZ',1,XFILIAL('NSZ')+M->NTA_CAJURI,'NSZ_SITUAC')),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA095SIT(Posicione('NSZ',1,xFilial('NSZ')+NTA->NTA_CAJURI,'NSZ_SITUAC'))",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'37',.T.},{'NTA_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Numb',.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NTA_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,xFilial('NUQ')+NTA->NTA_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'38',.T.},{'NTA_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Distrib',.T.},{'Fecha Distri',.T.},{'Distrib Date',.T.},{'Data Distrib',.T.},{'Fecha Distrib',.T.},{'Distrib Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!EMPTY(M->NTA_CAJURI),POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NTA_CAJURI+'1','NUQ_DTDIST'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,XFILIAL('NUQ')+NTA->NTA_CAJURI+'1','NUQ_DTDIST')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'39',.T.},{'NTA_FLAG01',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag Mail 1',.T.},{'Flag mail 1',.T.},{'Flag mail 1',.T.},{'Flag Mail 1',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao;2=Sim',.T.},{'1=No;2=Si',.T.},{'1=No;2=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTA',.T.},{'40',.T.},{'NTA_CANDAM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Andament',.T.},{'Cód Andament',.T.},{'Prog.Code',.T.},{'Código do Andamento',.T.},{'Código del Andamiento',.T.},{'Progress Code',.T.},{'',.T.},{"ExistCpo('NT4',M->NTA_CANDAM,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'01',.T.},{'NTB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'02',.T.},{'NTB_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código local de trabalho',.T.},{'Codigo local de trabajo',.T.},{'Workplace Code',.T.},{'',.T.},{"ExistChav('NTB',M->NTB_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NTB","NTB_COD")',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'03',.T.},{'NTB_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição local trabalho',.T.},{'Descripcion local trabajo',.T.},{'Workplace Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'04',.T.},{'NTB_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NTB_CCLIEN,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'05',.T.},{'NTB_LOJACL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do cliente',.T.},{'Tienda del cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NTB_CCLIEN+M->NTB_LOJACL).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTB',.T.},{'06',.T.},{'NTB_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Comp. Name',.T.},{'Razão Social do cliente',.T.},{'Razon Social del cliente',.T.},{'Customer company name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA1',1,xFilial('SA1')+NTB->NTB_CCLIEN+NTB->NTB_LOJACL,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NTB->NTB_CCLIEN+NTB->NTB_LOJACL,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'01',.T.},{'NTC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'02',.T.},{'NTC_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NTC',M->NTC_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NTC","NTC_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'03',.T.},{'NTC_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Ass Jur',.T.},{'Cod Ast Jur',.T.},{'Leg.Subj.Cod',.T.},{'Cod. Assunto Juridico',.T.},{'Cod. Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , c095Cajuri, '' )",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'04',.T.},{'NTC_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num Processo',.T.},{'Num Proceso',.T.},{'Proc.Number',.T.},{'Numero do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK('JURA162').And. INCLUI),c095NumPro,Posicione('NUQ',2,XFILIAL('NUQ')+NTC->NTC_CAJURI+'1','NUQ_NUMPRO'))",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NUQ',2,XFILIAL('NUQ')+NTC->NTC_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'05',.T.},{'NTC_INSTAN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instancia',.T.},{'Instancia',.T.},{'Instance',.T.},{'Instancia',.T.},{'Instancia',.T.},{'Instance',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , c095Instan, '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=1st Instance;2=2nd Instance;3=Higher Court',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'06',.T.},{'NTC_CCORES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Corresp',.T.},{'Cod Corresp',.T.},{'Related Code',.T.},{'Codigo do Correspondente',.T.},{'Codigo del Correspond.',.T.},{'Related Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , c095cCor, '' )",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'07',.T.},{'NTC_LCORRE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corresp',.T.},{'Tienda Corr.',.T.},{'Corresp Stor',.T.},{'Loja Correspondente',.T.},{'Tienda Correspondiente',.T.},{'Correspondent Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK( 'JURA162' ) .And. INCLUI) , c095lCor, '' )",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'08',.T.},{'NTC_DCORRE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Corresp',.T.},{'Desc Corresp',.T.},{'Related Desc',.T.},{'Descricao Correspondente',.T.},{'Descripcion Corresp.',.T.},{'Related Descrip.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF((ISINCALLSTACK('JURA162').And.INCLUI),c095dCor,Posicione('SA2',1,xFilial('SA2')+NTC->NTC_CCORES+NTC->NTC_LCORRE,'A2_NOME'))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NTC->NTC_CCORES+NTC->NTC_LCORRE,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTC',.T.},{'09',.T.},{'NTC_MOTIVO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Motivo',.T.},{'Motivo',.T.},{'Reason',.T.},{'Motivo',.T.},{'Motivo',.T.},{'Reason',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'01',.T.},{'NTD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'02',.T.},{'NTD_CODJUI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Juiz',.T.},{'Cod Juez',.T.},{'Judge Code',.T.},{'Código do Juiz',.T.},{'Codigo del Juez',.T.},{'Judge Code',.T.},{'',.T.},{"ExistCpo('NQH',M->NTD_CODJUI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'03',.T.},{'NTD_CCOMAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Comarca',.T.},{'Cod Jurisdic',.T.},{'City Code',.T.},{'Código da Comarca',.T.},{'Codigo de la Jurisdiccion',.T.},{'City Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ6',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!Empty(FwFldGet('NQH_TIPO'))",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'04',.T.},{'NTD_DCOMAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Comarca',.T.},{'Des Jurisdic',.T.},{'City Desc.',.T.},{'Descrição da Comarca',.T.},{'Descripcion Jurisdiccion',.T.},{'City Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQ6' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQ6' + DUPLAS  + ')+NTD->NTD_CCOMAR,' + DUPLAS  + 'NQ6_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ6",1,xFilial("NQ6")+NTD->NTD_CCOMAR,"NQ6_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'05',.T.},{'NTD_CFORO',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód 2o.Nível',.T.},{'Cod 2o.Nivel',.T.},{'Level 2 Code',.T.},{'Código Loc. 2o. Nível',.T.},{'Codigo Loc. 2o. Nivel',.T.},{'Level 2 Loc.Code',.T.},{'',.T.},{'JURA12L2OK()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQCNQH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'06',.T.},{'NTD_DFORO',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Des 2o.Nível',.T.},{'Des 2o.Nivel',.T.},{'Level 2 Desc',.T.},{'Descrição Loc. 2o. Nível',.T.},{'Descripc. Loc. 2o. Nivel',.T.},{'Level 2 Loc.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQC' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQC' + DUPLAS  + ')+NTD->NTD_CFORO,' + DUPLAS  + 'NQC_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQC",1,XFILIAL("NQC")+NTD->NTD_CFORO,"NQC_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'07',.T.},{'NTD_CVARA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód 3o.Nível',.T.},{'Cod 3o.Nivel',.T.},{'Level 3 Cod.',.T.},{'Código Loc. 3o. Nível',.T.},{'Codigo Loc. 3o. Nivel',.T.},{'Level 3 Loc.Desc.',.T.},{'',.T.},{'JURA12L3OK()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQENQH',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTD',.T.},{'08',.T.},{'NTD_DVARA',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Des 3o.Nível',.T.},{'Des 3o.Nivel',.T.},{'Level 3 Desc',.T.},{'Descrição Loc. 3o. Nível',.T.},{'Descripc. Loc. 3o. Nivel',.T.},{'Level 3 Loc.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQE' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQE' + DUPLAS  + ')+NTD->NTD_CVARA,' + DUPLAS  + 'NQE_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQE",1,xFilial("NQE")+NTD->NTD_CVARA,"NQE_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTE',.T.},{'01',.T.},{'NTE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTE',.T.},{'02',.T.},{'NTE_CFLWP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Followup',.T.},{'Cod Followup',.T.},{'Flw.Code',.T.},{'Codigo do Follow-up',.T.},{'Codigo del Follow-up',.T.},{'Follow-up Code',.T.},{'',.T.},{"ExistCpo('NTA',M->NTE_CFLWP,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTE',.T.},{'03',.T.},{'NTE_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NTE_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NTE_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NTE->NTE_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTE->NTE_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTE',.T.},{'04',.T.},{'NTE_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Particip',.T.},{'Cod.Partic.',.T.},{'Partc.Cod.',.T.},{'Codigo do Participante',.T.},{'Codigo del participante',.T.},{'Participant Code',.T.},{'',.T.},{"(ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART','1').And.JurVldRest('RD0',M->NTE_CPART)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTE',.T.},{'05',.T.},{'NTE_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Partic',.T.},{'Nomb.Partic.',.T.},{'Partc.Name',.T.},{'Nome do Participante',.T.},{'Nombre del participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NTE->NTE_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTE->NTE_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'01',.T.},{'NTF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'02',.T.},{'NTF_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NTF',M->NTF_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NTF","NTF_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'03',.T.},{'NTF_CFLWP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Followup',.T.},{'Cod Followup',.T.},{'Follow-up C',.T.},{'Codigo do Follow-up',.T.},{'Codigo del Follow-up',.T.},{'Follow-up Code',.T.},{'',.T.},{"ExistCpo('NTA',M->NTF_CFLWP,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'04',.T.},{'NTF_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As. Jur',.T.},{'Leg.Sub.Code',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NTF_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'05',.T.},{'NTF_CADVCR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Adv Cred',.T.},{'Cod Abg Aut',.T.},{'Accr.Lwr.Cd.',.T.},{'Codigo Adv Credenciado',.T.},{'Codigo Abg Autorizado',.T.},{'Accredited Lawyer Code',.T.},{'',.T.},{"ExistCpo('NRQ',M->NTF_CADVCR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQR',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'06',.T.},{'NTF_DADVCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Adv Cred',.T.},{'Des Abg. Aut',.T.},{'Accr.Lwr.Des',.T.},{'Desc Adv Credenciado',.T.},{'Desc Abg Autorizado',.T.},{'Accredited Lawyer Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRQ',1,xFilial('NRQ')+NTF->NTF_CADVCR,'NRQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRQ',1,XFILIAL('NRQ')+NTF->NTF_CADVCR,'NRQ_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'07',.T.},{'NTF_CENVOL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Envolv',.T.},{'Cod Involucr',.T.},{'Inv.Prt Code',.T.},{'Codigo do Envolvido',.T.},{'Codigo del Involucrado',.T.},{'Involved Party Code',.T.},{'',.T.},{"ExistCpo('NT9',M->NTF_CENVOL,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT9NTF',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'08',.T.},{'NTF_DENVOL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Envolv',.T.},{'Nombre Invol',.T.},{'Inv.Prt Name',.T.},{'Nome do Envolvido',.T.},{'Nombre del Involucrado',.T.},{'Involved Party Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NT9' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NT9' + DUPLAS  + ')+NTF->NTF_CENVOL,' + DUPLAS  + 'NT9_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NT9",1,xFilial("NT9")+NTF->NTF_CENVOL,"NT9_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'09',.T.},{'NTF_TIPOEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Envolv',.T.},{'Tipo Involuc',.T.},{'Inv.Prt Type',.T.},{'Tipo do Envolvido',.T.},{'Tipo del Involucrado',.T.},{'Involved Party Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Polo Ativo;2=Polo Passivo;3=Terceiro Interessado',.T.},{'1=Polo Activo;2=Polo Pasivo;3=Tercero Interesado',.T.},{'1=Plaintiff;2=Defendant;3=Interested Party',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'10',.T.},{'NTF_CPREPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Preposto',.T.},{'Cod Represen',.T.},{'Agent Code',.T.},{'Codigo Preposto Follow-up',.T.},{'Codigo Repres. Follow-up',.T.},{'Follow-up Agent Code',.T.},{'',.T.},{"ExistCpo('NQM',M->NTF_CPREPO,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQM',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'11',.T.},{'NTF_DPREPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Preposto',.T.},{'Des Represen',.T.},{'Agent Desc',.T.},{'Descr Preposto Follow-up',.T.},{'Descr Repres. Follow-up',.T.},{'Follow-up Agent Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTF->NTF_CPREPO,'NQM_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQM',1,XFILIAL('NQM')+NTF->NTF_CPREPO,'NQM_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'12',.T.},{'NTF_CRESPA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Res Part',.T.},{'Cod Res Part',.T.},{'Part Res Cd',.T.},{'Codigo Resultado Particip',.T.},{'Codigo Resultado Particip',.T.},{'Particip. Result Code',.T.},{'',.T.},{"ExistCpo('NTG',M->NTF_CRESPA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQN',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'13',.T.},{'NTF_DRESPA',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des Res Part',.T.},{'Des Res Part',.T.},{'Part Res Des',.T.},{'Descr Resultado Particip',.T.},{'Descr Resultado Particip',.T.},{'Particip. Result Desc.',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NTG',1,xFilial('NTG')+NTF->NTF_CRESPA,'NTG_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NTG',1,XFILIAL('NTG')+NTF->NTF_CRESPA,'NTG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'14',.T.},{'NTF_COMPAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Compareceu?',.T.},{'Comparecio',.T.},{'Attended?',.T.},{'Compareceu?',.T.},{'Comparecio',.T.},{'Attended?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'15',.T.},{'NTF_OBSERV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Observacoes',.T.},{'Observac.',.T.},{'Notes',.T.},{'Observacoes',.T.},{'Observaciones',.T.},{'Notes',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'16',.T.},{'NTF_PONTUA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cheg horari?',.T.},{'Lleg horario',.T.},{'Arrived on T',.T.},{'Chegou Horario?',.T.},{'Llego en el Horario',.T.},{'Arrived on time',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'17',.T.},{'NTF_VESTIM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vest Adeq?',.T.},{'Vest Adec.',.T.},{'Prop. Garm.',.T.},{'Vestimenta Adequada?',.T.},{'Vestimenta Adecuada',.T.},{'Proper Garment?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'18',.T.},{'NTF_TELEFO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone',.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTF',.T.},{'19',.T.},{'NTF_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTG',.T.},{'01',.T.},{'NTG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTG',.T.},{'02',.T.},{'NTG_CCORRE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Corresp',.T.},{'Cod Corresp',.T.},{'Corresp. Cd',.T.},{'Codigo Correspondente',.T.},{'Codigo Correspondiente',.T.},{'Correspondent Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTG',.T.},{'03',.T.},{'NTG_LCORRE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corresp',.T.},{'Tda Corresp',.T.},{'Corresp. St.',.T.},{'Loja do Correspondente',.T.},{'Tda de correspondiente',.T.},{'Correspondent Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTG',.T.},{'04',.T.},{'NTG_CESPEC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Especial',.T.},{'Cod Especial',.T.},{'Special. Cd.',.T.},{'Codigo Especialidade',.T.},{'Codigo Especialidad',.T.},{'Specialty Code',.T.},{'',.T.},{"ExistCpo('NQB',M->NTG_CESPEC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQB',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTG',.T.},{'05',.T.},{'NTG_DESPEC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Especialid.',.T.},{'Especialid.',.T.},{'Specialty',.T.},{'Descricao Especialidade',.T.},{'Descripcion Especialidad',.T.},{'Specialty Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,Posicione(' + DUPLAS  + 'NQB' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQB' + DUPLAS  + ')+NTG->NTG_CESPEC,' + DUPLAS  + 'NQB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQB",1,xFilial("NQB")+NTG->NTG_CESPEC,"NQB_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'01',.T.},{'NTH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'02',.T.},{'NTH_CTPHON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tp Hon',.T.},{'Cod Tp Hon',.T.},{'Tp.Fee Code',.T.},{'Código do Tipo de Hon',.T.},{'Codigo Tipo de Honorarios',.T.},{'Type of Fee Code',.T.},{'',.T.},{"ExistCpo('NRA',M->NTH_CTPHON,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRA',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'03',.T.},{'NTH_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo Contr',.T.},{'Campo Contr',.T.},{'Contr.Field',.T.},{'Campo Contrato',.T.},{'Campo Contrato',.T.},{'Contract Field',.T.},{'@!',.T.},{"JurExistSX3(M->NTH_CAMPO,.T.).AND.JUR037VC( 'NTH_CAMPO' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3C',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'04',.T.},{'NTH_DESCPO',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,RETTITLE( NTH->NTH_CAMPO ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle( NTH->NTH_CAMPO )',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'05',.T.},{'NTH_DESTIP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"POSICIONE( 'SX3', 2, NTH->NTH_CAMPO, 'X3_TIPO' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle( NTH->NTH_CAMPO )',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'06',.T.},{'NTH_VISIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Visível?',.T.},{'¿Visible?',.T.},{'Visible',.T.},{'Visível?',.T.},{'¿Visible?',.T.},{'Visible',.T.},{'@!',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'07',.T.},{'NTH_OBRIGA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Obrigatório?',.T.},{'Obligatorio',.T.},{'Mandatory',.T.},{'Obrigatório?',.T.},{'¿Obligatorio?',.T.},{'Mandatory',.T.},{'@!',.T.},{"Pertence('12').AND.JUR037VC('NTH_OBRIGA')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'08',.T.},{'NTH_VLPAD',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Vlr Padrão',.T.},{'Val Estandar',.T.},{'Standard Vl',.T.},{'Valor Padrão',.T.},{'Valor Estandar',.T.},{'Standard Value',.T.},{'',.T.},{'A370VerFor()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'09',.T.},{'NTH_BOTAO',.T.},{'N',.T.},{1,.T.},{0,.T.},{'Botão',.T.},{'Boton',.T.},{'Button',.T.},{'Botão',.T.},{'Boton',.T.},{'Button',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTH',.T.},{'10',.T.},{'NTH_DESCBX',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Opções Disp.',.T.},{'Opc. disp.',.T.},{'Avail.Option',.T.},{'Opções Disponíveis',.T.},{'Opciones Disponibles',.T.},{'Available Options',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"POSICIONE( 'SX3', 2, NTH->NTH_CAMPO, 'X3_CBOX' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle( NTH->NTH_CAMPO )',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'01',.T.},{'NTI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'02',.T.},{'NTI_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Codigo do Contrato',.T.},{'Codigo del contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NTI_CCONTR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'03',.T.},{'NTI_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao do Contrato',.T.},{'Descripcion del contrato',.T.},{'Contract Description',.T.},{'',.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NTI->NTI_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NTI->NTI_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'04',.T.},{'NTI_PARCEL',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'Parcela',.T.},{'Cuota',.T.},{'Installment',.T.},{'@E 9,999,999,999,999,999',.T.},{'ExistChav("NTI",M->NTI_CCONTR+str(M->NTI_PARCEL))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'05',.T.},{'NTI_DIAS',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Dias',.T.},{'Dias',.T.},{'Days',.T.},{'Quantidade de Dias',.T.},{'Cantidad de dias',.T.},{'Number of Days',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTI',.T.},{'06',.T.},{'NTI_PERCEN',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTJ',.T.},{'01',.T.},{'NTJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTJ',.T.},{'02',.T.},{'NTJ_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Código do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NTJ_CCONTR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTJ',.T.},{'03',.T.},{'NTJ_CTPATV',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tp Atv',.T.},{'Cod Tp Act',.T.},{'Act Tp Code',.T.},{'Código do Tipo de Ativ',.T.},{'Codigo de Tipo de Act',.T.},{'Activity Type Code',.T.},{'',.T.},{"Vazio() .or. (ExistCpo('NRC',M->NTJ_CTPATV,1).and. J096VldAtv())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRCCTR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTJ',.T.},{'04',.T.},{'NTJ_DTPATV',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Ativ',.T.},{'Desc Tp Acti',.T.},{'Act Tp Desc',.T.},{'Descrição do Tipo de Ativ',.T.},{'Descripcion Tipo de Act.',.T.},{'Act Tp Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRC' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRC' + DUPLAS  + ')+NTJ->NTJ_CTPATV,' + DUPLAS  + 'NRC_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRC",1,xFilial("NRC")+NTJ->NTJ_CTPATV,"NRC_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTK',.T.},{'01',.T.},{'NTK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTK',.T.},{'02',.T.},{'NTK_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd.',.T.},{'Codigo do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NTK_CCONTR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTK',.T.},{'03',.T.},{'NTK_CTPDSP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Tp Desp',.T.},{'Cod Tp Gast',.T.},{'Exp. Tp. Cd.',.T.},{'Codigo do Tipo de despesa',.T.},{'Codigo de Tipo de gasto',.T.},{'Expense Type Code',.T.},{'',.T.},{"Vazio().or. (ExistCpo('NRH',M->NTK_CTPDSP,1).and.J096VldDes())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTK',.T.},{'04',.T.},{'NTK_DTPDSP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Desp',.T.},{'Desc Tp Desp',.T.},{'Exp. Tp. Des',.T.},{'Descricao do Tipo de desp',.T.},{'Descripcion de Tipo gasto',.T.},{'Expense Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRH' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NTK->NTK_CTPDSP,' + DUPLAS  + 'NRH_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRH",1,xFilial("NRH")+NTK->NTK_CTPDSP,"NRH_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'01',.T.},{'NTL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'02',.T.},{'NTL_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PrtcptrAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NTL_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NTL_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NTL->NTL_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTL->NTL_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'03',.T.},{'NTL_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Part',.T.},{'Cod Part',.T.},{'Part. Code',.T.},{'Codigo do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'04',.T.},{'NTL_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Part',.T.},{'Nombre Part',.T.},{'Part. Name',.T.},{'Nome do Participante',.T.},{'Nombre del Participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',1,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+NTL->NTL_CPART,' + SIMPLES + 'RD0_NOME' + SIMPLES + '),' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTL->NTL_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'05',.T.},{'NTL_CGRUPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Grupo',.T.},{'Cod Grupo',.T.},{'Group Code',.T.},{'Codigo do Grupo',.T.},{'Codigo del Grupo',.T.},{'Group Code',.T.},{'',.T.},{"ExistCpo('NTM',M->NTL_CGRUPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NTM',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTL',.T.},{'06',.T.},{'NTL_DGRUPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Group Desc.',.T.},{'Descricao do Grupo',.T.},{'Descripcion del Grupo',.T.},{'Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NTM' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NTM' + DUPLAS  + ')+NTL->NTL_CGRUPO,' + DUPLAS  + 'NTM_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NTM",1,xFilial("NTM")+NTL->NTL_CGRUPO,"NTM_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'01',.T.},{'NTM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'02',.T.},{'NTM_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NTM',M->NTM_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NTM","NTM_COD")',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'03',.T.},{'NTM_CGPAI',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Grup Pai',.T.},{'Cod Grup Pri',.T.},{'Par. Grp. Cd',.T.},{'Código do Grupo Pai',.T.},{'Codigo del Grupo Principa',.T.},{'Parent Group Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'04',.T.},{'NTM_DESC',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'05',.T.},{'NTM_OBS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'06',.T.},{'NTM_VISAOH',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Visão Horiz',.T.},{'Vision Horiz',.T.},{'Horiz View',.T.},{'Tipo de Visão Horizontal',.T.},{'Tipo de Vision Horizontal',.T.},{'Horizontal View Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nenhuma;2=Simples;3=Total',.T.},{'1=Ninguna;2=Simple;3=Total',.T.},{'1=None;2=Simple;3=Total',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'07',.T.},{'NTM_PERMIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Permissao',.T.},{'Permiso',.T.},{'Pemission',.T.},{'Permissao Para Subniveis',.T.},{'Permiso Para Subniveles',.T.},{'Permission for Sublevels',.T.},{'',.T.},{'ExistCpo(' + DUPLAS  + 'SX5' + DUPLAS  + ', ' + SIMPLES + 'JU' + SIMPLES + '+M->NTM_PERMIS)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SX5JU',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTM',.T.},{'08',.T.},{'NTM_DPERM',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Permiss',.T.},{'Desc Permiso',.T.},{'Perm. Desc.',.T.},{'Desc Permissao',.T.},{'Desc Permiso',.T.},{'Permission Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,TABELA( ' + SIMPLES + 'JU' + SIMPLES + ', NTM->NTM_PERMIS, .F. ),' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"tabela( 'JU', NTM->NTM_PERMIS, .F. )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'01',.T.},{'NTN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'02',.T.},{'NTN_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do bloqueio',.T.},{'Codigo del bloqueo',.T.},{'Blockage Code',.T.},{'',.T.},{"ExistChav('NTN',M->NTN_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NTN","NTN_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'03',.T.},{'NTN_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Escr',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NTN_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'04',.T.},{'NTN_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nombre Ofici',.T.},{'Firm Name',.T.},{'Nome do Escritório',.T.},{'Nombre de la Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NTN->NTN_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NTN->NTN_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'05',.T.},{'NTN_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moeda',.T.},{'Cod moneda',.T.},{'Cur. Code',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',FWFLDGET('NTN_CMOEDA'),1).AND.(JAVLDCAMPO('NTNMASTER', 'NTN_CMOEDA','CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTN',.T.},{'06',.T.},{'NTN_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NTN->NTN_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NTN->NTN_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'01',.T.},{'NTO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'02',.T.},{'NTO_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig revisor',.T.},{'Sig revisor',.T.},{'RevwrAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Reviser Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NTO_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NTO_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NTO->NTO_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NR6->NR6_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'03',.T.},{'NTO_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Revisor',.T.},{'Cod Revisor',.T.},{'Reviewer Cd.',.T.},{'Codigo do Revisor',.T.},{'Codigo del Revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{'ExistCpo("RD0",FWFLDGET("NTO_CPART"),1).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'04',.T.},{'NTO_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Revisor',.T.},{'Nombre Revis',.T.},{'Reviewer Nam',.T.},{'Nome do Revisor',.T.},{'Nombre del Revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NTO->NTO_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTO->NTO_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'05',.T.},{'NTO_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig revisado',.T.},{'Sig revisado',.T.},{'RevsdAcrnm',.T.},{'Sigla do Revisado',.T.},{'Sigla del Revisado',.T.},{'Revised Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NTO_SIGLA2' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NTO_SIGLA2,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NTO->NTO_CPART2,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTO->NTO_CPART2,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'06',.T.},{'NTO_CPART2',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Revisado',.T.},{'Cod Revisado',.T.},{'Reviewed Cd.',.T.},{'Codigo do Revisado',.T.},{'Codigo del Revisado',.T.},{'Code of Reviewed One',.T.},{'',.T.},{'ExistCpo("RD0",FWFLDGET("NTO_CPART2"),1).Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'07',.T.},{'NTO_DPART2',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nom Revisado',.T.},{'Nom Revisado',.T.},{'Reviewed Nam',.T.},{'Nome do Revisado',.T.},{'Nombre del Revisado',.T.},{'Name of Reviewed One',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NTO->NTO_CPART2,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTO->NTO_CPART2,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'08',.T.},{'NTO_PERMIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Permissão',.T.},{'Permiso',.T.},{'Permission',.T.},{'Permissão do revisor',.T.},{'Permiso del revisor',.T.},{'Reviewer Permission',.T.},{'',.T.},{'ExistCpo(' + DUPLAS  + 'SX5' + DUPLAS  + ', ' + SIMPLES + 'JU' + SIMPLES + '+M->NTO_PERMIS)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SX5JU',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTO',.T.},{'09',.T.},{'NTO_DPERM',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Permiss',.T.},{'Desc Permiso',.T.},{'Permis. Desc',.T.},{'Desc Permissao',.T.},{'Desc Permiso',.T.},{'Permission Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,tabela( ' + SIMPLES + 'JU' + SIMPLES + ', NTO->NTO_PERMIS, .F. ),' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"tabela( 'JU', NTO->NTO_PERMIS, .F. )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'01',.T.},{'NTP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'02',.T.},{'NTP_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da localidade',.T.},{'Codigo de la localidad',.T.},{'Location Code',.T.},{'',.T.},{"ExistChav('NTP',M->NTP_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NTP","NTP_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'03',.T.},{'NTP_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da localidade',.T.},{'Descripcion de la localid',.T.},{'Location Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'04',.T.},{'NTP_KM',.T.},{'N',.T.},{14,.T.},{0,.T.},{'Km destino',.T.},{'Km destino',.T.},{'Target Mil.',.T.},{'Quilometragem destino',.T.},{'Kilometraje destino',.T.},{'Target Mileage',.T.},{'@E 99,999,999,999,999',.T.},{'POSITIVO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'05',.T.},{'NTP_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Cust. Code',.T.},{'Cód cliente da localidade',.T.},{'Cod cliente de la localid',.T.},{'Location Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NTP_CCLIEN).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'06',.T.},{'NTP_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód da loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Cod da loja do cliente',.T.},{'Cod tienda del cliente',.T.},{'Customer Store Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NTP_CCLIEN + M->NTP_CLOJA ).Or. VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTP',.T.},{'07',.T.},{'NTP_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome cliente',.T.},{'Nombre clien',.T.},{'Cust. Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+NTP->NTP_CCLIEN+NTP->NTP_CLOJA,"A1_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NTP->NTP_CCLIEN+NTP->NTP_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTQ',.T.},{'01',.T.},{'NTQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch do Sistema',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTQ',.T.},{'02',.T.},{'NTQ_CEMP',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód empresa',.T.},{'Cod empresa',.T.},{'Comp. code',.T.},{'Cód emp ebilling',.T.},{'Cod emp ebilling',.T.},{'Ebilling emp. code',.T.},{'',.T.},{"ExistCpo('NRX',FwFldGet('NRX_COD'),1).AND.ExistChav('NTQ',FwFldGet('NRX_COD')+FwFldGet('NTQ_CESCR'),1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRX',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTQ',.T.},{'03',.T.},{'NTQ_CODIGO',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Cód Esc Ebil',.T.},{'Cod Ofi Ebil',.T.},{'Ebil.Esc.Cd',.T.},{'Código do esc Ebilling',.T.},{'Codigo oficina Ebilling',.T.},{'Ebilling esc. code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTQ',.T.},{'04',.T.},{'NTQ_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód esc prot',.T.},{'Cod ofi prot',.T.},{'Prot. esc cd',.T.},{'Código do escr protheus',.T.},{'Codigo de ofic protheus',.T.},{'Protheus escr. code',.T.},{'',.T.},{"ExistCpo('NS7',FwFldGet('NTQ_CESCR'),1).AND.ExistChav('NTQ',FwFldGet('NRX_COD')+FwFldGet('NTQ_CESCR'),1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTQ',.T.},{'05',.T.},{'NTQ_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome escr',.T.},{'Nombre escr',.T.},{'Escr. name',.T.},{'Nome esc protheus',.T.},{'Nombre esc protheus',.T.},{'Protheus esc. name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NTQ->NTQ_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NTQ->NTQ_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'01',.T.},{'NTR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'02',.T.},{'NTR_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Seq',.T.},{'Cod Sec.',.T.},{'Seq. Code',.T.},{'Codigo Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NTR',M->NTR_COD,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NTR","NTR_COD",1)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'03',.T.},{'NTR_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NTR_CCONTR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'04',.T.},{'NTR_VLINI',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Inicial',.T.},{'Val Inicial',.T.},{'Initial Vl.',.T.},{'Valor Inicial',.T.},{'Valor Inicial',.T.},{'Initial Value',.T.},{'@E 999,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'J96PICTPFX()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'05',.T.},{'NTR_VLFIM',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Final',.T.},{'Val Final',.T.},{'Final Vl.',.T.},{'Valor Final',.T.},{'Valor Final',.T.},{'Final Value',.T.},{'@E 999,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'J96PICTPFX()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'06',.T.},{'NTR_TPVL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Valor',.T.},{'Tipo Valor',.T.},{'Value Type',.T.},{'Tipo do Valor',.T.},{'Tipo del Valor',.T.},{'Value Type',.T.},{'',.T.},{"Vazio().Or.(Pertence('1234') .And.J96VldTpVl())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor Fixo;2=Valor Unitario;3=% a Cobrar;4=Tab Honorarios',.T.},{'1=Valor Fijo;2=Valor Unitario;3=% por Cobrar;4=Tab Honorarios',.T.},{'1=Fixed Value;2=Unit Value;3=% to Charge;4=Tab Fees',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'07',.T.},{'NTR_VALOR',.T.},{'N',.T.},{10,.T.},{2,.T.},{'Valor Util',.T.},{'Valor Util',.T.},{'Value Used',.T.},{'Valor Utilizado',.T.},{'Valor Utilizado',.T.},{'Value Used',.T.},{'@E 9,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet(' + DUPLAS  + 'NTR_TPVL' + DUPLAS  + ')).And.FwFldGet(' + DUPLAS  + 'NTR_TPVL' + DUPLAS  + ') <> ' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'08',.T.},{'NTR_CTABH',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Tab Hon',.T.},{'Cod Tab Hon',.T.},{'Fee Tb Cd',.T.},{'Cod Tabela de Honoraros',.T.},{'Cod Tabla Honorarios',.T.},{'Fee Table Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NRF',M->NTR_CTABH,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRF',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet(' + DUPLAS  + 'NTR_TPVL' + DUPLAS  + ') == ' + SIMPLES + '4' + SIMPLES + '',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTR',.T.},{'09',.T.},{'NTR_DTABH',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tab Hon',.T.},{'Desc Tab Hon',.T.},{'Fee Tb Desc',.T.},{'Desc Tabela de Honorarios',.T.},{'Desc Tabla Honorarios',.T.},{'Fee Table Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRF' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRF' + DUPLAS  + ')+NTR->NTR_CTABH,' + DUPLAS  + 'NRF_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRF",1,xFilial("NRF")+NTR->NTR_CTABH,"NRF_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'01',.T.},{'NTS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'02',.T.},{'NTS_CTAB',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód tab serv',.T.},{'Cod tab ser',.T.},{'Ser. Tb. Cd.',.T.},{'Código Da Tabela',.T.},{'Codigo De la Tabla',.T.},{'Table Code',.T.},{'',.T.},{"JA041CHAV('NTS').AND.ExistCpo('NRF','NTS_CTAB',1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'03',.T.},{'NTS_CHIST',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Históric',.T.},{'Cod Histori',.T.},{'Hist. Code',.T.},{'Código do Histórico',.T.},{'Codigo del Historial',.T.},{'History Code',.T.},{'',.T.},{"JA041CHAV('NTS').AND.ExistCpo('NU1','NU1_CHIST',1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'04',.T.},{'NTS_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"JA041CHAV('NTS')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NTS','NTS_COD',1)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'05',.T.},{'NTS_CSERV',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód serv tab',.T.},{'Cod serv tab',.T.},{'Tb. Ser. Cd.',.T.},{'Código do Serviço',.T.},{'Codigo del Servicio',.T.},{'Service Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRD' + SIMPLES + ',M->NTS_CSERV,1).AND.JA041VALID(' + DUPLAS  + 'NTS_CSERV' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRD2',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'06',.T.},{'NTS_DSERV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des serv tab',.T.},{'Des serv tab',.T.},{'Tb. Ser. Des',.T.},{'Descrição do serviço',.T.},{'Descripcion del servicio',.T.},{'Service Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRD' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS5' + DUPLAS  + ')+NTS->NTS_CSERV,' + DUPLAS  + 'NRD_DESCH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRD",1,xFilial("NS5")+NTS->NTS_CSERV,"NRD_DESCH")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'07',.T.},{'NTS_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor honor',.T.},{'Valor honor',.T.},{'Fee Value',.T.},{'Valor de Honorários',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTS_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'08',.T.},{'NTS_MAXSER',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Qtd máx serv',.T.},{'Ctd max ser',.T.},{'Max Serv Amt',.T.},{'Qtd máxima para serviço',.T.},{'Ctd maxima para servicio',.T.},{'Maximum Service Amount',.T.},{'@E 9,999,999,999,999,999',.T.},{'J42ValNeg("NTS_MAXSER")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'09',.T.},{'NTS_ADISER',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl adic serv',.T.},{'Vl adic serv',.T.},{'Add. Ser Amt',.T.},{'Valor adicional serviço',.T.},{'Valor adicional servicio',.T.},{'Additional Service Amount',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTS_ADISER")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'10',.T.},{'NTS_MOEDAT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda taxa',.T.},{'Moneda tasa',.T.},{'Fee Currency',.T.},{'Moeda da taxa de serviço',.T.},{'Moneda de la tasa servici',.T.},{'Service Fee Currency',.T.},{'',.T.},{"(ExistCpo('CTO',M->NTS_MOEDAT,1).AND.JAVLDCAMPO('NTSDETAIL', 'NTS_MOEDAT', 'CTO', 'CTO_BLOQ', '2' ) ).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'11',.T.},{'NTS_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símbolo Moed',.T.},{'Simbol Moned',.T.},{'Curr. Symbol',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NTS->NTS_MOEDAT,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NTS->NTS_MOEDAT,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'12',.T.},{'NTS_VALORT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor taxa',.T.},{'Valor tasa',.T.},{'Ser. Fee Vl.',.T.},{'Valor da taxa de serviço',.T.},{'Valor de la tasa de servi',.T.},{'Service Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTS_VALORT")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'13',.T.},{'NTS_MAXTAX',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Qtd máx taxa',.T.},{'Ctd max tasa',.T.},{'Max Fee Amt',.T.},{'Qtd máxima para taxa',.T.},{'Ctd maxima para tasa',.T.},{'Maximum Fee Amount',.T.},{'@E 9,999,999,999,999,999',.T.},{'J42ValNeg("NTS_MAXTAX")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTS',.T.},{'14',.T.},{'NTS_ADITAX',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl adic taxa',.T.},{'Vl adic tas',.T.},{'Add. Fee Vl',.T.},{'Valor adicional taxa',.T.},{'Valor adicional tasa',.T.},{'Additional Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTS_ADITAX")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'01',.T.},{'NTT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Filial',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'02',.T.},{'NTT_CTAB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tabela',.T.},{'Cod tabla',.T.},{'Table Code',.T.},{'Cód tabela de honorários',.T.},{'Cod tabla de honorarios',.T.},{'Fee Table Code',.T.},{'',.T.},{"JA042CHAV('NTT').AND.ExistCpo('NRF',M->NTT_CTAB,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'03',.T.},{'NTT_CHIST',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Hist',.T.},{'Cod Hist',.T.},{'Hist.Code',.T.},{'Código do histórico',.T.},{'Codigo del historial',.T.},{'History Code',.T.},{'',.T.},{"JA042CHAV('NTT').AND.ExistCPO('NTV',M->NTT_CHIST,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'04',.T.},{'NTT_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"JA042CHAV('NTT')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NTT','NTT_COD',1)",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'05',.T.},{'NTT_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PrtcptrAcron',.T.},{'Sigla do Participante',.T.},{'Sigla  Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NTT_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NTT_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NTT->NTT_CPART,'RD0_SIGLA'),'')",.T.},{'RD0HST',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NTT->NTT_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'06',.T.},{'NTT_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Partic',.T.},{'Cod Partic',.T.},{'Partic Code',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Partic.Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NTT_CPART,1).AND.JA042VLDCP('NTT_CPART').OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0HST',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'07',.T.},{'NTT_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Partic',.T.},{'Nomb Partic.',.T.},{'Partic Name',.T.},{'Nome do participante',.T.},{'Nombre del participante',.T.},{'Partic.Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NTT->NTT_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1,xFilial("RD0")+NTT->NTT_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'08',.T.},{'NTT_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Catg.Code',.T.},{'Código da categoria',.T.},{'Codigo de la categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NTT_CCAT,1).AND.JAVLDCAMPO('NTTDETAIL','NTT_CCAT','NRN','NRN_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'09',.T.},{'NTT_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc categ',.T.},{'Desc categ',.T.},{'Catg.Desc.',.T.},{'Descrição da categoria',.T.},{'Descripcion categoria',.T.},{'Category Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NTT->NTT_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NTT->NTT_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTT',.T.},{'10',.T.},{'NTT_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor hora',.T.},{'Valor hora',.T.},{'Hour Value',.T.},{'Exceção do Valor Hora',.T.},{'Excecp. de Valor Hora',.T.},{'Hour Value Exception',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTT_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'01',.T.},{'NTU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'02',.T.},{'NTU_CTAB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tabela',.T.},{'Cod tabla',.T.},{'Table Code',.T.},{'Cód tabela de honorários',.T.},{'Cod tabla de honorarios',.T.},{'Fee Table Code',.T.},{'',.T.},{"JA042CHAV('NTU').AND.ExistCpo('NRF',M->NTU_CTAB,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'03',.T.},{'NTU_CHIST',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Hist',.T.},{'Cod Hist',.T.},{'Hist.Code',.T.},{'Código do Histórico',.T.},{'Codigo del Historial',.T.},{'History Code',.T.},{'',.T.},{"JA042CHAV('NTU').AND.ExistCpo('NTV',M->NTU_CHIST,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'04',.T.},{'NTU_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"JA042CHAV('NTU')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{"GETSXENUM('NTU','NTU_COD',1)",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'05',.T.},{'NTU_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Catg.Code',.T.},{'Código da categoria',.T.},{'Codigo de la categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NTU_CCAT,1).AND.JAVLDCAMPO('NTUDETAIL','NTU_CCAT','NRN','NRN_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'06',.T.},{'NTU_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc categ',.T.},{'Desc categ',.T.},{'Catg.Desc.',.T.},{'Descrição da categoria',.T.},{'Descripcion categoria',.T.},{'Category Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NTU->NTU_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NTU->NTU_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTU',.T.},{'07',.T.},{'NTU_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor hora',.T.},{'Valor hora',.T.},{'Hour Value',.T.},{'Valor hora da categoria',.T.},{'Valor hora categoria',.T.},{'Catg.Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'J42ValNeg("NTU_VALORH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'01',.T.},{'NTV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'02',.T.},{'NTV_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"JA042CHAV('NTV')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{"GETSXENUM('NTV','NTV_COD',1)",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'03',.T.},{'NTV_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês ini',.T.},{'Ano-mes ini',.T.},{'Ini Mth-Yer',.T.},{'Ano-mês inicial',.T.},{'Ano-mes inicial',.T.},{'Initial Mth-Yer',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NTV")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'04',.T.},{'NTV_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês fim',.T.},{'Ano-mes fim',.T.},{'Fin.Mth-Yer',.T.},{'Ano-mês final',.T.},{'Ano-mes final',.T.},{'Final Mth-Yer',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NTV")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'05',.T.},{'NTV_CTAB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tabela',.T.},{'Cod tabla',.T.},{'Table Code',.T.},{'Cód tabela honoráios',.T.},{'Cod tabla honorarios',.T.},{'Fee Table Code',.T.},{'',.T.},{"JA042CHAV('NTV').AND.ExistCpo('NRF',M->NTV_CTAB,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'06',.T.},{'NTV_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da tabela',.T.},{'Descripcion de la tabla',.T.},{'Table Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'07',.T.},{'NTV_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moeda',.T.},{'Cod moneda',.T.},{'Curr.Code',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NTV_CMOEDA,1).AND.JAVLDCAMPO('NTVDETAIL','NTV_CMOEDA','CTO','CTO_BLOQ','2')).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTV',.T.},{'08',.T.},{'NTV_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curr.Desc.',.T.},{'Descrição da moeda',.T.},{'Descripcion de la moneda',.T.},{'Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NTV->NTV_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NTV->NTV_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTW',.T.},{'01',.T.},{'NTW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTW',.T.},{'02',.T.},{'NTW_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{"ExistCpo('NT0',M->NTW_CCONTR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTW',.T.},{'03',.T.},{'NTW_CTIPAC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Tp Acao',.T.},{'Cd Tp Accion',.T.},{'Action Tp Cd',.T.},{'Codigo do Tipo de Acao',.T.},{'Codigo del Tipo de Accion',.T.},{'Action Type Code',.T.},{'',.T.},{"ExistCpo('NQU',M->NTW_CTIPAC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQU',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTW',.T.},{'04',.T.},{'NTW_DTIPAC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Acao',.T.},{'Desc Tp Acc.',.T.},{'Action Tp De',.T.},{'Descricao do Tipo de Acao',.T.},{'Descripc. Tipo de Accion',.T.},{'Action Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQU' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQU' + DUPLAS  + ')+NTW->NTW_CTIPAC,' + DUPLAS  + 'NQU_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQU",1,xFilial("NQU")+NTW->NTW_CTIPAC,"NQU_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTX',.T.},{'01',.T.},{'NTX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTX',.T.},{'02',.T.},{'NTX_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod Part',.T.},{'Partic. Code',.T.},{'Código do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NTX_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTX',.T.},{'03',.T.},{'NTX_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo de Ausência',.T.},{'Tipo de Ausencia',.T.},{'Absence Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Falta;2=Ferias;3=Licenca',.T.},{'1=Falta;2=Vacaciones;3=Licencia',.T.},{'1=Absence; 2=Vacation; 3=Leave',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTX',.T.},{'04',.T.},{'NTX_DATAI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inicial',.T.},{'Fecha Inic.',.T.},{'Start Date',.T.},{'Data Inicial Da Ausência',.T.},{'Fecha Inicial Ausencia',.T.},{'Start Absence Date',.T.},{'',.T.},{"JA159VLDCP('NTX_DATAI')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTX',.T.},{'05',.T.},{'NTX_DATAF',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'Data Final Da Ausência',.T.},{'Fecha Final Ausencia',.T.},{'End Absence Date',.T.},{'',.T.},{"JA159VLDCP('NTX_DATAF')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'01',.T.},{'NTY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'02',.T.},{'NTY_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'@!',.T.},{"EXISTCHAV( 'NTY', M->NTY_TABELA + M->NTY_FUNCAO ).AND.EXISTCPO( 'SX2',M->NTY_TABELA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'03',.T.},{'NTY_DESC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{"EXISTCHAV( 'NTY', M->NTY_TABELA + M->NTY_FUNCAO )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NTY->NTY_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX2",1,NTY->NTY_TABELA,"X2_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'04',.T.},{'NTY_FUNCAO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Função',.T.},{'Funcion',.T.},{'Function',.T.},{'Nome da Função',.T.},{'Nombre de la Funcion',.T.},{'Function Name',.T.},{'@!',.T.},{"If(!FindFunction(M->NTY_FUNCAO),JurMsgErro('Funcao Nao Existe'),.T.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'05',.T.},{'NTY_SEQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Sequência',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequência das Legendas',.T.},{'Secuencia de las Leyendas',.T.},{'Caption Sequence',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'06',.T.},{'NTY_REGRA',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'@!',.T.},{'A370VerFor()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'07',.T.},{'NTY_COR',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Cor',.T.},{'Color',.T.},{'Color',.T.},{'Cor',.T.},{'Color',.T.},{'Color',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'08',.T.},{'NTY_LEGEND',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Legenda',.T.},{'Leyenda',.T.},{'Caption',.T.},{'Legenda',.T.},{'Leyenda',.T.},{'Caption',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'09',.T.},{'NTY_LEGENG',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Leg. Inglês',.T.},{'Ley. Ingles',.T.},{'Eng. Caption',.T.},{'Legenda em Inglês',.T.},{'Leyenda en Ingles',.T.},{'English Caption',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'10',.T.},{'NTY_LEGSPA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Leg. Espanh.',.T.},{'Ley. Espanol',.T.},{'Spa. Caption',.T.},{'Legenda em Espanhol',.T.},{'Leyenda en Espanol',.T.},{'Spanish Caption',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTY',.T.},{'11',.T.},{'NTY_PROPRI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Proprietário',.T.},{'Propietario',.T.},{'Owner',.T.},{'Proprietário',.T.},{'Propietario',.T.},{'Owner',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'01',.T.},{'NTZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'02',.T.},{'NTZ_ORIGEM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'Campo Origem',.T.},{'Campo Origen',.T.},{'Origin Field',.T.},{'@!',.T.},{'JurExistSX3(M->NTZ_ORIGEM)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURSX3',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'03',.T.},{'NTZ_DESORI',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Desc.Origem',.T.},{'Desc.Origen',.T.},{'Origin Desc.',.T.},{'Descricao Campo Origem',.T.},{'Descripcion Campo Origen',.T.},{'Origin Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, RETTITLE( M->NTZ_ORIGEM ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle(NTZ->NTZ_ORIGEM)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'04',.T.},{'NTZ_DESTIN',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Destino',.T.},{'Destino',.T.},{'Target',.T.},{'Campo Destino',.T.},{'Campo Destino',.T.},{'Target Field',.T.},{'@!',.T.},{'JurExistSX3(M->NTZ_DESTIN)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURSX3',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'05',.T.},{'NTZ_DESDES',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Desc.Destino',.T.},{'Desc.Destino',.T.},{'Target Desc.',.T.},{'Descricao Campo Destino',.T.},{'Descripcion Campo Destino',.T.},{'Target Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, RETTITLE( M->NTZ_DESTIN ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle(NTZ->NTZ_DESTIN)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'06',.T.},{'NTZ_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo da Regra',.T.},{'Tipo de la Regla',.T.},{'Rule Type',.T.},{'@!',.T.},{"Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"3"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pre-Valida;2=Pos-Valida;3=Ambos',.T.},{'1=Valida Prev;2=Valida Post;3=Ambos',.T.},{'1=Pre-Validation; 2=Post-Validation; 3=Both',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'07',.T.},{'NTZ_FUNCAO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Funcao',.T.},{'Funcion',.T.},{'Function',.T.},{'Nome da Funcao',.T.},{'Nombre de la Funcion',.T.},{'Function Name',.T.},{'@!',.T.},{"If(!FindFunction(M->NTZ_FUNCAO),JurMsgErro('Funcao Nao Existe'),.T.)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'08',.T.},{'NTZ_CONDIC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Condição',.T.},{'Condicion',.T.},{'Term',.T.},{'Condição Para Ativar Regr',.T.},{'Condicion P Activar Regla',.T.},{'Term to Activate Rule',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'09',.T.},{'NTZ_TABORI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tab.Cpo.Orig',.T.},{'Tab.Cpo.Orig',.T.},{'Or.Fld.Tb.',.T.},{'Tabela Campo Origem',.T.},{'Tabla Campo Origen',.T.},{'Origin Field Table',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'10',.T.},{'NTZ_TABDES',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tab.Cpo.Dest',.T.},{'Tab.Cpo.Dest',.T.},{'Tar.Fld.Tb.',.T.},{'Tabela do Campo Destino',.T.},{'Tabla del Campo Destino',.T.},{'Taget Field Table',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NTZ',.T.},{'11',.T.},{'NTZ_PROPRI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Proprietario',.T.},{'Propietario',.T.},{'Owner',.T.},{'Proprietario',.T.},{'Propietario',.T.},{'Owner',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NT0','1','NT0_FILIAL+NT0_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NT0','2','NT0_FILIAL+NT0_NOME','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NT0','3','NT0_FILIAL+NT0_COD+NT0_CRELAT','Código + Cod relat','Codigo + Cod Informe','Code + Report Code','S','','','N'} )
aAdd( aSIX, {'NT0','4','NT0_FILIAL+NT0_COD+NT0_CRELAT+NT0_CTPHON+NT0_ENCH+NT0_SIT','Código + Cod relat + Cód honor + Enc cob hon + Situacao','Codigo + Cod Informe + Cod honor + Dir cob hon + Situacion','Code + Report Code + Fee Code + Fee Col.Clos + Status','S','','','N'} )
aAdd( aSIX, {'NT0','5','NT0_FILIAL+NT0_CCLIEN+NT0_CLOJA','Cl Principal + Cod Loja','Cl Principal + Cod Tienda','MainCustomer + Unit Code','S','','','S'} )
aAdd( aSIX, {'NT0','6','NT0_FILIAL+NT0_CGRPCL+NT0_CCLIEN+NT0_CLOJA','Cód Grp Cli + Cl Principal + Cod Loja','Cod Grp Cli + Cl Principal + Cod Tienda','CustGrpCode + MainCustomer + Unit Code','S','','','S'} )
aAdd( aSIX, {'NT1','1','NT1_FILIAL+NT1_SEQUEN','Seq Parc','Sec. Cuota','Inst. Seq.','S','','','S'} )
aAdd( aSIX, {'NT1','2','NT1_FILIAL+NT1_CCONTR+NT1_PARC','Cod Contrato + Num Parcela','Cod Contrato + Num. Cuota','Contract Cd + Inst. Number','S','','','S'} )
aAdd( aSIX, {'NT1','3','NT1_FILIAL+NT1_CPREFT+NT1_CCONTR','Cod Pre-Fat + Cod Contrato','Cod Pre-Fact + Cod Contrato','PFInvoice Cd + Contract Cd','S','','','S'} )
aAdd( aSIX, {'NT2','1','NT2_FILIAL+NT2_CAJURI+NT2_COD','Cód Assunto + Codigo','Cod Asunto + Codigo','Subj.Code + Code','S','','','S'} )
aAdd( aSIX, {'NT2','2','NT2_FILIAL+NT2_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NT2','3','NT2_FILIAL+NT2_CTPGAR','Cód Tipo','Cod Tipo','Type Cd','S','','','S'} )
aAdd( aSIX, {'NT2','4','NT2_FILIAL+DTOS(NT2_DATA)','Data','Fecha','Date','S','','','S'} )
aAdd( aSIX, {'NT2','5','NT2_FILIAL+NT2_COD+NT2_CAJURI','Codigo + Cód Assunto','Codigo + Cod Asunto','Code + Subj.Code','S','','','N'} )
aAdd( aSIX, {'NT3','1','NT3_FILIAL+NT3_CAJURI+NT3_COD','Cod Assunto + Codigo','Cod Asunto + Codigo','Leg. Subject + Code','S','','','S'} )
aAdd( aSIX, {'NT3','2','NT3_FILIAL+NT3_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NT3','3','NT3_FILIAL+NT3_CTPDES','Cód Tipo','Cod Tipo','Type Cd','S','','','S'} )
aAdd( aSIX, {'NT4','1','NT4_FILIAL+NT4_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NT4','2','NT4_FILIAL+NT4_CAJURI','Cód Ass Jur','Cod As Jur','Legal M Code','S','','','S'} )
aAdd( aSIX, {'NT4','3','NT4_FILIAL+NT4_CATO','Cód Ato','Cod Acto','Act Code','S','','','S'} )
aAdd( aSIX, {'NT4','4','NT4_FILIAL+DTOS(NT4_DTANDA)+NT4_COD','Dt Andamento + Código','Fch.Tramitac + Codigo','Prog.Date + Code','S','','','S'} )
aAdd( aSIX, {'NT4','5','NT4_FILIAL+NT4_CFWLP','Cód Fwp','Cód Fwp','Foll.Code','S','','','N'} )
aAdd( aSIX, {'NT4','6','NT4_FILIAL+NT4_DTDESC','Ordem Desc','Orden Desc','Disc. Order','S','','','N'} )
aAdd( aSIX, {'NT5','1','NT5_FILIAL+NT5_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NT5','2','NT5_FILIAL+NT5_CCONTR','Cód Contrato','Cod Contrato','Contract Cod','S','','','N'} )
aAdd( aSIX, {'NT7','1','NT7_FILIAL+NT7_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NT7','2','NT7_FILIAL+NT7_CCLIEN+NT7_CLOJA+NT7_CCASO','Cód Cliente + Cód Loja + Cod Caso','Cod Cliente + Cod Tienda + Cod Caso','Customer Cod + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NT8','1','NT8_FILIAL+NT8_CODCAB+NT8_CODITE','Cod.Cabec. + Cod Item','Cod.Encabez. + Cod Item','Header Code + Item Code','S','','','N'} )
aAdd( aSIX, {'NT9','1','NT9_FILIAL+NT9_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NT9','2','NT9_FILIAL+NT9_CAJURI','Cod Ass Jur','Cod As Jur','Leg.Subj.Cd.','S','','','S'} )
aAdd( aSIX, {'NT9','3','NT9_FILIAL+NT9_CAJURI+NT9_TIPOEN+NT9_PRINCI','Cod Ass Jur + Polo + Principal?','Cod As Jur + Polo + ¿Principal?','Leg.Subj.Cd. + Party + Main?','S','','','S'} )
aAdd( aSIX, {'NT9','4','NT9_FILIAL+NT9_NOME','Nome','Nombre','Name','S','','','N'} )
aAdd( aSIX, {'NTA','1','NTA_FILIAL+NTA_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTA','2','NTA_FILIAL+NTA_CAJURI','Cód Ass Jur','Cod As Jur','Legal Mat Cd','S','','','S'} )
aAdd( aSIX, {'NTA','3','NTA_FILIAL+NTA_CFLWPP','Cód Fol Pai','Cod Fol Prin','Par. Fol. Cd','S','','','N'} )
aAdd( aSIX, {'NTA','4','NTA_FILIAL+NTA_CTIPO','Tipo','Tipo','Type','S','','','S'} )
aAdd( aSIX, {'NTA','5','NTA_FILIAL+NTA_CANDAM','Cód Andament','Cód Andament','Prog.Code','S','','','N'} )
aAdd( aSIX, {'NTB','1','NTB_FILIAL+NTB_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTB','2','NTB_FILIAL+NTB_CCLIEN+NTB_LOJACL','Cliente + Loja','Cliente + Tienda','Customer + Store','S','','','N'} )
aAdd( aSIX, {'NTB','3','NTB_FILIAL+NTB_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NTC','1','NTC_FILIAL+NTC_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NTD','1','NTD_FILIAL+NTD_CODJUI+NTD_CCOMAR+NTD_CFORO+NTD_CVARA','Cód Juiz + Cód Comarca + Cód 2o.Nível + Cód 3o.Nível','Cod Juez + Cod Jurisdic + Cod 2o.Nivel + Cod 3o.Nivel','Judge Code + City Code + Level 2 Code + Level 3 Cod.','S','','','N'} )
aAdd( aSIX, {'NTE','1','NTE_FILIAL+NTE_CPART+NTE_CFLWP','Cod Particip + Cod Followup','Cod.Partic. + Cod Followup','Partc.Cod. + Flw.Code','S','','','S'} )
aAdd( aSIX, {'NTE','2','NTE_FILIAL+NTE_CFLWP','Cod Followup','Cod Followup','Flw.Code','S','','','N'} )
aAdd( aSIX, {'NTF','1','NTF_FILIAL+NTF_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTF','2','NTF_FILIAL+NTF_CFLWP+NTF_CAJURI','Cod Followup + Cod Ass Jur','Cod Followup + Cod As. Jur','Follow-up C + Leg.Sub.Code','S','','','S'} )
aAdd( aSIX, {'NTG','1','NTG_FILIAL+NTG_CCORRE+NTG_LCORRE+NTG_CESPEC','Cod Corresp + Loja Corresp + Cod Especial','Cod Corresp + Tda Corresp + Cod Especial','Corresp. Cd + Corresp. St. + Special. Cd.','S','','','N'} )
aAdd( aSIX, {'NTH','1','NTH_FILIAL+NTH_CTPHON+NTH_CAMPO','Cód Tp Hon + Campo Contr','Cod Tp Hon + Campo Contr','Tp.Fee Code + Contr.Field','S','','','S'} )
aAdd( aSIX, {'NTI','1','NTI_FILIAL+NTI_CCONTR+STR(NTI_PARCEL)','Cod Contrato + Parcela','Cod Contrato + Cuota','Contract Cod + Installment','S','','','N'} )
aAdd( aSIX, {'NTJ','1','NTJ_FILIAL+NTJ_CCONTR+NTJ_CTPATV','Cód Contrato + Cód Tp Atv','Cod Contrato + Cod Tp Act','Contract Cod + Act Tp Code','S','','','S'} )
aAdd( aSIX, {'NTK','1','NTK_FILIAL+NTK_CCONTR+NTK_CTPDSP','Cod Contrato + Cod Tp Desp','Cod Contrato + Cod Tp Gast','Contract Cd. + Exp. Tp. Cd.','S','','','S'} )
aAdd( aSIX, {'NTL','1','NTL_FILIAL+NTL_CPART','Cod Part','Cod Part','Part. Code','S','','','S'} )
aAdd( aSIX, {'NTL','2','NTL_FILIAL+NTL_CGRUPO','Cod Grupo','Cod Grupo','Group Code','S','','','S'} )
aAdd( aSIX, {'NTM','1','NTM_FILIAL+NTM_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTM','2','NTM_FILIAL+NTM_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NTN','1','NTN_FILIAL+NTN_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTN','2','NTN_FILIAL+NTN_CESCR','Cod Escr','Cod Oficina','Firm Code','S','','','S'} )
aAdd( aSIX, {'NTN','3','NTN_FILIAL+NTN_CMOEDA','Cód moeda','Cod moneda','Cur. Code','S','','','S'} )
aAdd( aSIX, {'NTN','4','NTN_FILIAL+NTN_CESCR+NTN_CMOEDA','Cod Escr + Cód moeda','Cod Oficina + Cod moneda','Firm Code + Cur. Code','S','','','N'} )
aAdd( aSIX, {'NTO','1','NTO_FILIAL+NTO_CPART','Cod Revisor','Cod Revisor','Reviewer Cd.','S','','','N'} )
aAdd( aSIX, {'NTO','2','NTO_FILIAL+NTO_CPART2','Cod Revisado','Cod Revisado','Reviewed Cd.','S','','','N'} )
aAdd( aSIX, {'NTP','1','NTP_FILIAL+NTP_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NTP','2','NTP_FILIAL+NTP_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NTQ','1','NTQ_FILIAL+NTQ_CESCR+NTQ_CEMP','Cód esc prot + Cód empresa','Cod ofi prot + Cod empresa','Prot. esc cd + Comp. code','S','','','S'} )
aAdd( aSIX, {'NTR','1','NTR_FILIAL+NTR_CCONTR+STR(NTR_VLINI)+STR(NTR_VLFIM)','Cod Contrato + Vl Inicial + Vl Final','Cod Contrato + Val Inicial + Val Final','Contract Cd + Initial Vl. + Final Vl.','S','','','S'} )
aAdd( aSIX, {'NTS','1','NTS_FILIAL+NTS_CHIST+NTS_COD','Cód Históric + Código','Cod Histori + Codigo','Hist. Code + Code','S','','','N'} )
aAdd( aSIX, {'NTS','2','NTS_FILIAL+NTS_CHIST','Cód Históric','Cod Histori','Hist. Code','S','','','N'} )
aAdd( aSIX, {'NTS','3','NTS_FILIAL+NTS_CHIST+NTS_CSERV','Cód Históric + Cód serv tab','Cod Histori + Cod serv tab','Hist. Code + Tb. Ser. Cd.','S','','','N'} )
aAdd( aSIX, {'NTT','1','NTT_FILIAL+NTT_CTAB+NTT_COD','Cód tabela + Código','Cod tabla + Codigo','Table Code + Code','S','','','N'} )
aAdd( aSIX, {'NTT','2','NTT_FILIAL+NTT_CTAB+NTT_CHIST+NTT_CPART','Cód tabela + Cód Hist + Cód Partic','Cod tabla + Cod Hist + Cod Partic','Table Code + Hist.Code + Partic Code','S','','','N'} )
aAdd( aSIX, {'NTU','1','NTU_FILIAL+NTU_CTAB+NTU_COD','Cód tabela + Código','Cod tabla + Codigo','Table Code + Code','S','','','N'} )
aAdd( aSIX, {'NTU','2','NTU_FILIAL+NTU_CTAB+NTU_CHIST','Cód tabela + Cód Hist','Cod tabla + Cod Hist','Table Code + Hist.Code','S','','','N'} )
aAdd( aSIX, {'NTU','3','NTU_FILIAL+NTU_CTAB+NTU_CHIST+NTU_CCAT','Cód tabela + Cód Hist + Cód categ','Cod tabla + Cod Hist + Cod categ','Table Code + Hist.Code + Catg.Code','S','','','N'} )
aAdd( aSIX, {'NTV','1','NTV_FILIAL+NTV_CTAB+NTV_COD','Cód tabela + Código','Cod tabla + Codigo','Table Code + Code','S','','','N'} )
aAdd( aSIX, {'NTV','2','NTV_FILIAL+NTV_COD+NTV_CTAB+NTV_AMINI+NTV_AMFIM','Código + Cód tabela + Ano-mês ini + Ano-mês fim','Codigo + Cod tabla + Ano-mes ini + Ano-mes fim','Code + Table Code + Ini Mth-Yer + Fin.Mth-Yer','S','','','N'} )
aAdd( aSIX, {'NTW','1','NTW_FILIAL+NTW_CCONTR+NTW_CTIPAC','Cod Contrato + Cod Tp Acao','Cod Contrato + Cd Tp Accion','Contract Cd + Action Tp Cd','S','','','S'} )
aAdd( aSIX, {'NTX','1','NTX_FILIAL+DToS(NTX_DATAI)+DToS(NTX_DATAF)+NTX_CPART','Data Inicial + Data Final + Cód Part','Fecha Inic. + Fecha Final + Cod Part','Start Date + End Date + Partic. Code','S','','','S'} )
aAdd( aSIX, {'NTY','1','NTY_FILIAL+NTY_TABELA+NTY_FUNCAO+NTY_SEQ','Tabela + Função + Sequência','Tabla + Funcion + Secuencia','Table + Function + Sequence','S','','','S'} )
aAdd( aSIX, {'NTZ','1','NTZ_FILIAL+NTZ_ORIGEM+NTZ_DESTIN+NTZ_FUNCAO','Origem + Destino + Funcao','Origen + Destino + Funcion','Origin + Target + Function','S','','','N'} )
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

aAdd( aSX7, {'NT0_ATIVO','001','IF(M->NT0_ATIVO == ' + SIMPLES + '2' + SIMPLES + ',DATE(),' + DUPLAS  + '' + DUPLAS  + ')','NT0_DTENC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_CCLIEN','001','M->NT0_CCLIEN','NUT_CCLIEN','P','N','',0,'','S','INCLUI'} )
aAdd( aSX7, {'NT0_CESCR','001','NS7->NS7_NOME','NT0_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NT0_CESCR','S',''} )
aAdd( aSX7, {'NT0_CIDIO','001','NR1->NR1_DESC','NT0_DIDIO','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NT0_CIDIO")','S',''} )
aAdd( aSX7, {'NT0_CINDIC','001','NW5->NW5_DESC','NT0_DINDIC','P','S','NW5',1,'xFilial("NW5")+M->NT0_CINDIC','S',''} )
aAdd( aSX7, {'NT0_CLOJA','001','SA1->A1_GRPVEN','NT0_CGRPCL','P','S','SA1',1,'xFilial("SA1")+M->NT0_CCLIEN+M->NT0_CLOJA','S',''} )
aAdd( aSX7, {'NT0_CLOJA','002','M->NT0_CLOJA','NUT_CLOJA','P','N','',0,'','S','INCLUI'} )
aAdd( aSX7, {'NT0_CMOE','001','CTO->CTO_SIMB','NT0_DMOE','P','S','CTO',1,'XFILIAL("CTO")+M->NT0_CMOE','S',''} )
aAdd( aSX7, {'NT0_CMOEF','001','CTO->CTO_SIMB','NT0_DMOEF','P','S','CTO',1,'xFilial("CTO")+M->NT0_CMOEF','S',''} )
aAdd( aSX7, {'NT0_CMOELI','001','CTO->CTO_SIMB','NT0_DMOELI','P','S','CTO',1,'xFilial("CTO")+M->NT0_CMOELI','S',''} )
aAdd( aSX7, {'NT0_CMOELI','002','JA096SDLIM()','NT0_DISPON','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_CPART1','001','RD0->RD0_NOME','NT0_DPART1','P','S','RD0',1,'xFilial("RD0")+M->NT0_CPART1','S',''} )
aAdd( aSX7, {'NT0_CTIPOF','001','NR9->NR9_DESC','NT0_DTIPOF','P','S','NR9',1,'xFilial("NR9")+M->NT0_CTIPOF','S',''} )
aAdd( aSX7, {'NT0_CTPHON','001','JUR96INI()','NT0_CTPHON','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_CTPHON','002','NRA->NRA_DESC','NT0_DTPHON','P','S','NRA',1,'xFilial("NRA")+M->NT0_CTPHON','S',''} )
aAdd( aSX7, {'NT0_CTPHON','003','""','NT0_VALDIV','P','N','',0,'','S','EMPTY(M->NT0_CTPHON)'} )
aAdd( aSX7, {'NT0_CTPHON','004','""','NT0_TPVDIV','P','N','',0,'','S','EMPTY(M->NT0_CTPHON)'} )
aAdd( aSX7, {'NT0_CTPHON','005','""','NT0_DESPAD','P','N','',0,'','S','!J096CHON()'} )
aAdd( aSX7, {'NT0_DESPAR','001','NXK->NXK_DESC','NT0_DECPAR','P','S','NXK',1,"XFilial('NXK')+M->NT0_DESPAR",'S',''} )
aAdd( aSX7, {'NT0_DISCAS','001','""','NT0_TITFAT','P','N','',0,'','S','M->NT0_DISCAS=="1"'} )
aAdd( aSX7, {'NT0_SALDOI','001','JA096SDLIM()','NT0_DISPON','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_SIGLA1','001','""','NT0_DPART1','P','N','',0,'','S','EMPTY(M->NT0_SIGLA1)'} )
aAdd( aSX7, {'NT0_SIGLA1','002','RD0->RD0_CODIGO','NT0_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NT0_SIGLA1','S','!EMPTY(M->NT0_SIGLA1)'} )
aAdd( aSX7, {'NT0_SIGLA1','003','RD0->RD0_NOME','NT0_DPART1','P','S','RD0',9,'xFilial("RD0")+M->NT0_SIGLA1','S','!EMPTY(M->NT0_SIGLA1)'} )
aAdd( aSX7, {'NT0_TPCORR','001','""','NT0_CINDIC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_TPCORR','002','""','NT0_PERCOR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT0_TPERCD','001','""','NT0_DESPAD','P','N','',0,'','S','EMPTY(FWFLDGET("NT0_TPERCD"))'} )
aAdd( aSX7, {'NT0_VLRLI','001','JA096SDLIM()','NT0_DISPON','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT1_CMOEDA','001','CTO->CTO_SIMB','NT1_DMOEDA','P','S','CTO',1,'xFILIAL("CTO")+FwFldGet("NT1_CMOEDA")','S',''} )
aAdd( aSX7, {'NT1_CTPFTU','001','NR9->NR9_DESC','NT1_DTPFTU','P','S','NR9',1,'xFilial("NR9")+M->NT1_CTPFTU','S',''} )
aAdd( aSX7, {'NT1_VALORB','001','NT1_VALORB','NT1_VALORA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_CAJURI','001','NSZ->NSZ_CCLIEN','NT2_CCLIEN','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT2_CAJURI','S',''} )
aAdd( aSX7, {'NT2_CAJURI','002','NSZ->NSZ_LCLIEN','NT2_LCLIEN','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT2_CAJURI','S',''} )
aAdd( aSX7, {'NT2_CAJURI','003','SA1->A1_NOME','NT2_DCLIEN','P','S','SA1',1,"XFILIAL('SA1')+FWFLDGET('NT2_CCLIEN')+FWFLDGET('NT2_LCLIEN')",'S',''} )
aAdd( aSX7, {'NT2_CAJURI','004','NSZ->NSZ_NUMCAS','NT2_NUMCAS','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT2_CAJURI','S',''} )
aAdd( aSX7, {'NT2_CAJURI','005','NT9->NT9_NOME','NT2_PATIVO','P','S','NT9',3,'XFILIAL("NT9")+M->NT2_CAJURI+"1"+"1"','S',''} )
aAdd( aSX7, {'NT2_CAJURI','006','NT9->NT9_NOME','NT2_PPASSI','P','S','NT9',3,'XFILIAL("NT9")+M->NT2_CAJURI+"2"+"1"','S',''} )
aAdd( aSX7, {'NT2_CAJURI','007','NUQ->NUQ_NUMPRO','NT2_NUMPRO','P','S','NUQ',2,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NT2_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NT2_CAJURI','008','NUQ->NUQ_DTDIST','NT2_DTDIST','P','S','NUQ',1,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NT2_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NT2_CAJURI','009','JURA095SIT(NSZ->NSZ_SITUAC)','NT2_DSITUA','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT2_CAJURI','S',''} )
aAdd( aSX7, {'NT2_CAJURI','010','NVE->NVE_TITULO','NT2_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NT2_CCLIEN')+FwFldGet('NT2_LCLIEN')+FwFldGet('NT2_NUMCAS')",'S',''} )
aAdd( aSX7, {'NT2_CCOMON','001','NW7->NW7_DESC','NT2_DCOMON','P','S','NW7',1,"xFilial('NW7')+M->NT2_CCOMON",'S',''} )
aAdd( aSX7, {'NT2_CCONTA','001','SA6->A6_NOME','NT2_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NT2_CBANCO+M->NT2_CAGENC+M->NT2_CCONTA",'S',''} )
aAdd( aSX7, {'NT2_CCONTA','002','SA6->A6_NOMEAGE','NT2_DAGENC','P','S','SA6',1,"xFilial('SA6')+M->NT2_CBANCO+M->NT2_CAGENC+M->NT2_CCONTA",'S',''} )
aAdd( aSX7, {'NT2_CENVOL','001','NT9->NT9_NOME','NT2_DENVOL','P','S','NT9',1,'XFILIAL("NT9")+M->NT2_CENVOL','S',''} )
aAdd( aSX7, {'NT2_CFORNT','001',"''",'NT2_LFORNT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT2_CFORNT'))"} )
aAdd( aSX7, {'NT2_CFORNT','002',"''",'NT2_NOMEFT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT2_CFORNT'))"} )
aAdd( aSX7, {'NT2_CFORNT','003','SA2->A2_BANCO','NT2_CBANCO','P','S','SA2',1,"xFilial('SA2')+M->NT2_CFORNT+M->NT2_LFORNT",'S','J098VLFORN()'} )
aAdd( aSX7, {'NT2_CFORNT','004','SA2->A2_AGENCIA','NT2_CAGENC','P','S','SA2',1,"xFilial('SA2')+M->NT2_CFORNT+M->NT2_LFORNT",'S','J098VLFORN()'} )
aAdd( aSX7, {'NT2_CFORNT','005','SA2->A2_NUMCON','NT2_CCONTA','P','S','SA2',1,"xFilial('SA2')+M->NT2_CFORNT+M->NT2_LFORNT",'S','J098VLFORN()'} )
aAdd( aSX7, {'NT2_CMOEDA','001','CTO->CTO_SIMB','NT2_DMOEDA','P','S','CTO',1,"xFilial('CTO')+M->NT2_CMOEDA",'S',''} )
aAdd( aSX7, {'NT2_CTPGAR','001','NQW->NQW_DESC','NT2_DTPGAR','P','S','NQW',1,'XFILIAL("NQW")+M->NT2_CTPGAR','S',''} )
aAdd( aSX7, {'NT2_CTPGAR','002',"IF(NQW->NQW_TIPO == '1', '1', IF(NQW->NQW_TIPO == '2', '2', ' ' ) )",'NT2_MOVFIN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_CTPGAR','003',"IF(NQW->NQW_PRAZO == '1', '1', IF(NQW->NQW_PRAZO == '2', '2', ' ' ) )",'NT2_PRAZO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_LFORNT','001','SA2->A2_NOME','NT2_NOMEFT','P','S','SA2',1,"xFilial('SA2')+FWFLDGET('NT2_CFORNT')+FWFLDGET('NT2_LFORNT')",'S',''} )
aAdd( aSX7, {'NT2_LFORNT','002',"''",'NT2_NOMEFT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT2_LFORNT'))"} )
aAdd( aSX7, {'NT2_MOVFIN','001',"IF(M->NT2_MOVFIN == '1', ' ',M->NT2_CGARAN)",'NT2_CGARAN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','002',"IF(M->NT2_MOVFIN == '1',0,M->NT2_JUROS)",'NT2_JUROS','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','003',"IF(M->NT2_MOVFIN == '1',0,M->NT2_CREDIT)",'NT2_CREDIT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','004',"IF(M->NT2_MOVFIN == '1',0,M->NT2_DEBITO)",'NT2_DEBITO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','005',"IF(M->NT2_MOVFIN == '1',0,M->NT2_CPMF)",'NT2_CPMF','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','006',"IF(M->NT2_MOVFIN == '1',0,M->NT2_IR)",'NT2_IR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_MOVFIN','007',"IF(M->NT2_MOVFIN == '1',0,M->NT2_TEFBAN)",'NT2_TEFBAN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT2_PRAZO','001','""','NT2_DTVENC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT3_CAJURI','001','NSZ->NSZ_CCLIEN','NT3_CCLIEN','P','S','NSZ',1,'xFilial(' + DUPLAS  + 'NSZ' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NT3_CAJURI' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NT3_CAJURI','002','NSZ->NSZ_LCLIEN','NT3_LCLIEN','P','S','NSZ',1,'xFilial(' + DUPLAS  + 'NSZ' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NT3_CAJURI' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NT3_CAJURI','003','SA1->A1_NOME','NT3_DCLIEN','P','S','SA1',1,"XFILIAL('SA1')+FWFLDGET('NT3_CCLIEN')+FWFLDGET('NT3_LCLIEN')",'S',''} )
aAdd( aSX7, {'NT3_CAJURI','004','NSZ->NSZ_NUMCAS','NT3_NUMCAS','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT3_CAJURI','S',''} )
aAdd( aSX7, {'NT3_CAJURI','005','NT9->NT9_NOME','NT3_PATIVO','P','S','NT9',3,'XFILIAL("NT9")+M->NT3_CAJURI+"1"+"1"','S',''} )
aAdd( aSX7, {'NT3_CAJURI','006','NT9->NT9_NOME','NT3_PPASSI','P','S','NT9',3,'XFILIAL("NT9")+M->NT3_CAJURI+"2"+"1"','S',''} )
aAdd( aSX7, {'NT3_CAJURI','007','JURA095SIT(NSZ->NSZ_SITUAC)','NT3_DSITUA','P','S','NSZ',1,'XFILIAL("NSZ")+M->NT3_CAJURI','S',''} )
aAdd( aSX7, {'NT3_CAJURI','008','NUQ->NUQ_NUMPRO','NT3_NUMPRO','P','S','NUQ',2,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NT3_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NT3_CAJURI','009','NUQ->NUQ_DTDIST','NT3_DTDIST','P','S','NUQ',2,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NT3_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NT3_CAJURI','010','NVE->NVE_TITULO','NT3_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NT3_CCLIEN')+FwFldGet('NT3_LCLIEN')+FwFldGet('NT3_NUMCAS')",'S',''} )
aAdd( aSX7, {'NT3_CAJURI','011','JURSOMA( ' + SIMPLES + 'NT3_VALOR' + SIMPLES + ', ' + SIMPLES + 'NT3' + SIMPLES + ', M->NT3_CAJURI,M->NT3_COD,' + DUPLAS  + ' ' + DUPLAS  + ',M->NT3_VALOR)','NT3_SALDO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT3_CFORNT','001',"''",'NT3_LFORNT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT3_CFORNT'))"} )
aAdd( aSX7, {'NT3_CFORNT','002',"''",'NT3_NOMEFT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT3_CFORNT'))"} )
aAdd( aSX7, {'NT3_CMOEDA','001','CTO->CTO_SIMB','NT3_DMOEDA','P','s','CTO',1,"xFilial('CTO')+M->NT3_CMOEDA",'S',''} )
aAdd( aSX7, {'NT3_CTPDES','001','NSR->NSR_DESC','NT3_DTPDES','P','S','NSR',1,'XFILIAL("NSR")+M->NT3_CTPDES','S',''} )
aAdd( aSX7, {'NT3_LFORNT','001','SA2->A2_NOME','NT3_NOMEFT','P','S','SA2',1,"xFilial('SA2')+FWFLDGET('NT3_CFORNT')+FWFLDGET('NT3_LFORNT')",'S',''} )
aAdd( aSX7, {'NT3_LFORNT','002',"''",'NT3_NOMEFT','P','N','',0,'','S',"EMPTY(FWFLDGET('NT3_LFORNT'))"} )
aAdd( aSX7, {'NT3_VALOR','001','JURSOMA( ' + SIMPLES + 'NT3_VALOR' + SIMPLES + ', ' + SIMPLES + 'NT3' + SIMPLES + ', M->NT3_CAJURI,M->NT3_COD,' + DUPLAS  + ' ' + DUPLAS  + ',M->NT3_VALOR)','NT3_SALDO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_CAJURI','001','JURA100Fase()','NT4_FASEPR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_CAJURI','002','NSZ->NSZ_CCLIEN','NT4_CCLIEN','P','S','NSZ',1,'xFilial("NSZ")+M->NT4_CAJURI','S',''} )
aAdd( aSX7, {'NT4_CAJURI','003','NSZ->NSZ_LCLIEN','NT4_LCLIEN','P','S','NSZ',1,'xFilial("NSZ")+M->NT4_CAJURI','S',''} )
aAdd( aSX7, {'NT4_CAJURI','004','SA1->A1_NOME','NT4_DCLIEN','P','S','SA1',1,"XFILIAL('SA1')+FWFLDGET('NT4_CCLIEN')+FWFLDGET('NT4_LCLIEN')",'S',''} )
aAdd( aSX7, {'NT4_CAJURI','005','NSZ->NSZ_NUMCAS','NT4_NUMCAS','P','S','NSZ',1,'xFilial("NSZ")+M->NT4_CAJURI','S',''} )
aAdd( aSX7, {'NT4_CAJURI','006','NT9->NT9_NOME','NT4_PATIVO','P','S','NT9',3,"xFilial('NT9')+M->NT4_CAJURI+'1'+'1'",'S',''} )
aAdd( aSX7, {'NT4_CAJURI','007','NT9->NT9_NOME','NT4_PPASSI','P','S','NT9',3,"xFilial('NT9')+M->NT4_CAJURI+'2'+'1'",'S',''} )
aAdd( aSX7, {'NT4_CAJURI','008','JURA095SIT(NSZ->NSZ_SITUAC)','NT4_SITUAC','P','S','NSZ',1,'xFilial("NSZ")+M->NT4_CAJURI','S',''} )
aAdd( aSX7, {'NT4_CAJURI','009','NUQ->NUQ_NUMPRO','NT4_NUMPRO','P','S','NUQ',2,"xFilial('NUQ')+M->NT4_CAJURI+'1'",'S',''} )
aAdd( aSX7, {'NT4_CAJURI','010','NUQ->NUQ_DTDIST','NT4_DTDIST','P','S','NUQ',2,'xFilial(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NT4_CAJURI' + SIMPLES + ')+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NT4_CAJURI','011','NVE->NVE_TITULO','NT4_DCASO','P','S','NVE',1,"XFILIAL('NVE')+FWFLDGET('NT4_CCLIEN')+FWFLDGET('NT4_LCLIEN')+FWFLDGET('NT4_NUMCAS')",'S',''} )
aAdd( aSX7, {'NT4_CASSIS','001','NQL->NQL_NOME','NT4_DASSIS','P','S','NQL',1,"xFilial('NQL')+M->NT4_CASSIS",'S',''} )
aAdd( aSX7, {'NT4_CASSIS','002','Posicione("NQB",1,xFilial("NQB")+NQL->NQL_CESPEC,"NQB_DESC")','NT4_DASTES','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_CATO','001','NRO->NRO_DESC','NT4_DATO','P','S','NRO',1,"xFilial('NRO')+M->NT4_CATO",'S',''} )
aAdd( aSX7, {'NT4_CATO','002','NRO->NRO_CFASE','NT4_CFASE','P','S','NRO',1,"xFilial('NQG')+M->NT4_CATO",'S','EMPTY(M->NT4_CFASE)'} )
aAdd( aSX7, {'NT4_CATO','003','""','NT4_CJZREL','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CATO','004','""','NT4_CJZREV','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CATO','005','""','NT4_CJZVOG','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CATO','006','""','NT4_DJZREL','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CATO','007','""','NT4_DJZREV','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CATO','008','""','NT4_DJZVOG','P','N','',0,'','S','!JURA100JZ()'} )
aAdd( aSX7, {'NT4_CCLIEN','001','""','NT4_LCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_CCLIEN','002','""','NT4_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_CCLIEN','003','SA1->A1_LOJA','NT4_LCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NT4_CCLIEN','S',''} )
aAdd( aSX7, {'NT4_CCLIEN','004','SA1->A1_NOME','NT4_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NT4_CCLIEN+M->NT4_LCLIEN','S',''} )
aAdd( aSX7, {'NT4_CFASE','001','NQG->NQG_DESC','NT4_DFASE','P','S','NQG',1,"xFilial('NQG')+M->NT4_CFASE",'S',''} )
aAdd( aSX7, {'NT4_CJZREL','001','NQH->NQH_NOME','NT4_DJZREL','P','S','NQH',1,"xFilial('NQH')+M->NT4_CJZREL",'S',''} )
aAdd( aSX7, {'NT4_CJZREV','001','NQH->NQH_NOME','NT4_DJZREV','P','S','NQH',1,"xFilial('NQH')+M->NT4_CJZREV",'S',''} )
aAdd( aSX7, {'NT4_CJZVOG','001','NQH->NQH_NOME','NT4_DJZVOG','P','S','NQH',1,"xFilial('NQH')+M->NT4_CJZVOG",'S',''} )
aAdd( aSX7, {'NT4_CPERIT','001','NQL->NQL_NOME','NT4_DPERIT','P','S','NQL',1,"xFilial('NQL')+M->NT4_CPERIT",'S',''} )
aAdd( aSX7, {'NT4_CPERIT','002',"Posicione('NQB',1,xFilial('NQB')+NQL->NQL_CESPEC,'NQB_DESC')",'NT4_DPERES','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT4_DTANDA','001','DESCEND(DTOS(M->NT4_DTANDA))','NT4_DTDESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT5_CIDIOM','001','NR1->NR1_DESC','NT5_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NT5_CIDIOM','S',''} )
aAdd( aSX7, {'NT7_CIDIOM','001','NR1->NR1_DESC','NT7_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NT7_CIDIOM','S',''} )
aAdd( aSX7, {'NT9_CADVPC','001','NRS->NRS_DADVPC','NT9_DADVPC','P','S','NRS',1,"xFilial('NRS')+M->NT9_CADVPC",'S',''} )
aAdd( aSX7, {'NT9_CCGECL','001','NRP->NRP_DESC','NT9_DCGECL','P','S','NRP',1,"xFilial('NRP')+M->NT9_CCGECL",'S',''} )
aAdd( aSX7, {'NT9_CCRGDP','001','SQ3->Q3_DESCSUM','NT9_DCRGDP','P','S','SQ3',1,"xFilial('SQ3')+M->NT9_CCRGDP",'S',''} )
aAdd( aSX7, {'NT9_CEMPCL','001','""','NT9_LOJACL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_CEMPCL','002','""','NT9_NOME','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_CEMPCL','003','SA1->A1_LOJA','NT9_LOJACL','P','S','SA1',1,'xFilial("SA1")+M->NT9_CEMPCL','S',''} )
aAdd( aSX7, {'NT9_CEMPCL','004','SA1->A1_NOME','NT9_NOME','P','S','SA1',1,'xFilial("SA1")+M->NT9_CEMPCL+M->NT9_LOJACL','S',''} )
aAdd( aSX7, {'NT9_CESTCV','001','X5DESCRI()','NT9_DESTCV','P','S','SX5',1,'xFilial("SX5")+ "33" + M->NT9_CESTCV','S',''} )
aAdd( aSX7, {'NT9_CFUNCL','001','NS6->NS6_DESC','NT9_DFUNCL','P','S','NS6',1,"xFilial('NS6')+M->NT9_CFUNCL",'S',''} )
aAdd( aSX7, {'NT9_CFUNDP','001','SRJ->RJ_DESC','NT9_DFUNDP','P','S','SRJ',1,"xFilial('SRJ')+M->NT9_CFUNDP",'S',''} )
aAdd( aSX7, {'NT9_CLOCTR','001','NTB->NTB_DESC','NT9_DLOCTR','P','S','NTB',1,'xFilial("NTB")+M->NT9_CLOCTR','S',''} )
aAdd( aSX7, {'NT9_CLTDP','001','NS7->NS7_NOME','NT9_DLTDP','P','S','NS7',1,"xFilial('NS7')+M->NT9_CLTDP",'S',''} )
aAdd( aSX7, {'NT9_CMOEDA','001','CTO->CTO_SIMB','NT9_DMOEDA','P','S','CTO',1,"xFilial('CTO')+M->NT9_CMOEDA",'S',''} )
aAdd( aSX7, {'NT9_CMUNIC','001','CC2->CC2_MUN','NT9_DMUNIC','P','S','CC2',1,"xFilial('CC2')+M->NT9_ESTADO+M->NT9_CMUNIC",'S',''} )
aAdd( aSX7, {'NT9_CMUNIC','002','""','NT9_DMUNIC','P','N','',0,'','S','EMPTY(M->NT9_CMUNIC)'} )
aAdd( aSX7, {'NT9_CNACIO','001',"Tabela('34',M->NT9_CNACIO,.F.)",'NT9_DNACIO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_CNEGOC','001','NXT->NXT_DESC','NT9_DNEGOC','P','S','NXT',1,"xFilial('NXT')+M->NT9_CNEGOC",'S',''} )
aAdd( aSX7, {'NT9_CSITUA','001','NXU->NXU_DESC','NT9_DSITUA','P','S','NXU',1,"xFilial('NXU')+M->NT9_CSITUA",'S',''} )
aAdd( aSX7, {'NT9_CTPENV','001','NQA->NQA_DESC','NT9_DTPENV','P','S','NQA',1,"xFilial('NQA')+M->NT9_CTPENV",'S',''} )
aAdd( aSX7, {'NT9_LFORNE','001','SA2->A2_NOME','NT9_NOME','P','S','SA2',1,"xFilial('SA2')+M->NT9_CFORNE+M->NT9_LFORNE",'S',''} )
aAdd( aSX7, {'NT9_LOJACL','001',"IIF(SA1->A1_PESSOA == 'F','1','2')",'NT9_TIPOP','P','N','',0,'','S',"!EMPTY(FWFLDGET('NT9_LOJACL'))"} )
aAdd( aSX7, {'NT9_LOJACL','002','SA1->A1_CGC','NT9_CGC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','003','SA1->A1_NOME','NT9_NOME','P','S','SA1',1,'xFilial("SA1")+M->NT9_CEMPCL+M->NT9_LOJACL','S',''} )
aAdd( aSX7, {'NT9_LOJACL','004','SA1->A1_END','NT9_ENDECL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','005','SA1->A1_EMAIL','NT9_EMAICL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','006','SA1->A1_TEL','NT9_TELECL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','007','SA1->A1_DDD','NT9_DDDCLI','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','008','SA1->A1_RG','NT9_RG','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','009','SA1->A1_INSCR','NT9_INSCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_LOJACL','010','NUH->NUH_NIRE','NT9_NIRE','P','S','NUH',1,'xFilial("NUH")+M->NT9_CEMPCL +M->NT9_LOJACL','S',''} )
aAdd( aSX7, {'NT9_LOJACL','011','SA1->A1_INSCR','NT9_INSCR','P','S','SA1',1,"xFilial('SA1')+M->NT9_CEMPCL+M->NT9_LOJACL",'S',''} )
aAdd( aSX7, {'NT9_LOJACL','012','SA1->A1_INSCRM','NT9_INSCRM','P','S','SA1',1,"xFilial('SA1')+M->NT9_CEMPCL+NT9_LOJACL",'S',''} )
aAdd( aSX7, {'NT9_TIPOCL','001',"''",'NT9_CEMPCL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','002',"''",'NT9_LOJACL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','003','M->NT9_TIPOCL','NT9_RESP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','004',"''",'NT9_CCRGDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','005',"''",'NT9_DCRGDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','006',"''",'NT9_CLTDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','007',"''",'NT9_DLTDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','008',"''",'NT9_CFUNDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','009',"''",'NT9_DFUNDP','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','010',"''",'NT9_CCGECL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','011',"''",'NT9_DCGECL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','012',"''",'NT9_CFUNCL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','013',"''",'NT9_DFUNCL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','014',"''",'NT9_CLOCTR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','015',"''",'NT9_DLOCTR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOCL','016','""','NT9_NOME','P','N','',0,'','S',''} )
aAdd( aSX7, {'NT9_TIPOEN','001','""','NT9_CTPENV','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTA_CADVCR','001','SU5->U5_CONTAT','NTA_DADVCR','P','S','SU5',1,"xFilial('NRQ')+M->NTA_CADVCR",'S',''} )
aAdd( aSX7, {'NTA_CAJURI','001','NSZ->NSZ_CCLIEN','NTA_CCLIEN','P','S','NSZ',1,'xFilial(' + DUPLAS  + 'NSZ' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NTA_CAJURI' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NTA_CAJURI','002','NSZ->NSZ_LCLIEN','NTA_LCLIEN','P','S','NSZ',1,'xFilial(' + DUPLAS  + 'NSZ' + DUPLAS  + ')+FWFLDGET(' + SIMPLES + 'NTA_CAJURI' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NTA_CAJURI','003','SA1->A1_NOME','NTA_DCLIEN','P','S','SA1',1,"XFILIAL('SA1')+FWFLDGET('NTA_CCLIEN')+FWFLDGET('NTA_LCLIEN')",'S',''} )
aAdd( aSX7, {'NTA_CAJURI','004','NSZ->NSZ_NUMCAS','NTA_NUMCAS','P','S','NSZ',1,'XFILIAL("NSZ")+M->NTA_CAJURI','S',''} )
aAdd( aSX7, {'NTA_CAJURI','005','NT9->NT9_NOME','NTA_PATIVO','P','S','NT9',3,'XFILIAL("NT9")+M->NTA_CAJURI+"1"+"1"','S',''} )
aAdd( aSX7, {'NTA_CAJURI','006','NT9->NT9_NOME','NTA_PPASSI','P','S','NT9',3,'XFILIAL("NT9")+M->NTA_CAJURI+"2"+"1"','S',''} )
aAdd( aSX7, {'NTA_CAJURI','007','JURA095SIT(NSZ->NSZ_SITUAC)','NTA_DSITUA','P','S','NSZ',1,'XFILIAL("NSZ")+M->NTA_CAJURI','S',''} )
aAdd( aSX7, {'NTA_CAJURI','008','NUQ->NUQ_NUMPRO','NTA_NUMPRO','P','S','NUQ',2,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NTA_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NTA_CAJURI','009','NUQ->NUQ_DTDIST','NTA_DTDIST','P','S','NUQ',2,'XFILIAL(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+M->NTA_CAJURI+' + SIMPLES + '1' + SIMPLES + '','S',''} )
aAdd( aSX7, {'NTA_CAJURI','010','NVE->NVE_TITULO','NTA_DCASO','P','S','NVE',1,"xFilial('NVE')+FwFldGet('NTA_CCLIEN')+FwFldGet('NTA_LCLIEN')+FwFldGet('NTA_NUMCAS')",'S',''} )
aAdd( aSX7, {'NTA_CATO','001','NRO->NRO_DESC','NTA_DATO','P','S','NRO',1,"xFilial('NRO')+M->NTA_CATO",'S',''} )
aAdd( aSX7, {'NTA_CFASE','001','NQG->NQG_DESC','NTA_DFASE','P','S','NQG',1,"xFilial('NQG')+M->NTA_CFASE",'S',''} )
aAdd( aSX7, {'NTA_CPREPO','001','NQM->NQM_DESC','NTA_DPREPO','P','S','NQM',1,"xFilial('NQM')+M->NTA_CPREPO",'S',''} )
aAdd( aSX7, {'NTA_CRESUL','001','NQN->NQN_DESC','NTA_DRESUL','P','S','NQN',1,"xFilial('NQN')+M->NTA_CRESUL",'S',''} )
aAdd( aSX7, {'NTA_CTIPO','001','NQS->NQS_DESC','NTA_DTIPO','P','S','NQS',1,"xFilial('NQS')+M->NTA_CTIPO",'S',''} )
aAdd( aSX7, {'NTA_CTIPO','002','JURA106DPD(M->NTA_CTIPO)','NTA_DESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTA_CTIPO','003','JURA106DUR(M->NTA_CTIPO)','NTA_DURACA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTB_CCLIEN','001','SA1->A1_NOME','NTB_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NTB_CCLIEN+M->NTB_LOJACL",'S',''} )
aAdd( aSX7, {'NTB_LOJACL','001','SA1->A1_NOME','NTB_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NTB_CCLIEN+M->NTB_LOJACL",'S',''} )
aAdd( aSX7, {'NTD_CCOMAR','001','""','NTD_CFORO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CCOMAR','002','""','NTD_DFORO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CCOMAR','003','""','NTD_CVARA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CCOMAR','004','""','NTD_DVARA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CCOMAR','005','NQ6->NQ6_DESC','NTD_DCOMAR','P','S','NQ6',1,'xFilial("NQ6")+M->NTD_CCOMAR','S',''} )
aAdd( aSX7, {'NTD_CFORO','001','""','NTD_CVARA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CFORO','002','""','NTD_DVARA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CFORO','003','NQC->NQC_DESC','NTD_DFORO','P','S','NQC',1,'xFilial("NQC")+M->NTD_CFORO','S',''} )
aAdd( aSX7, {'NTD_CVARA','001',"''",'NTD_DVARA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTD_CVARA','002','NQE->NQE_DESC','NTD_DVARA','P','S','NQE',1,'xFilial("NQE")+M->NTD_CVARA','S',''} )
aAdd( aSX7, {'NTE_CPART','001','RD0->RD0_NOME','NTE_DPART','P','S','RD0',1,"xFilial('RD0')+FwFldGet('NTE_CPART')",'S',''} )
aAdd( aSX7, {'NTE_SIGLA','001','""','NTE_DPART','P','N','',0,'','S','EMPTY(M->NTE_SIGLA)'} )
aAdd( aSX7, {'NTE_SIGLA','002','RD0->RD0_CODIGO','NTE_CPART','P','S','RD0',9,'xFilial("RD0")+M->NTE_SIGLA','S','!EMPTY(M->NTE_SIGLA)'} )
aAdd( aSX7, {'NTE_SIGLA','003','RD0->RD0_NOME','NTE_DPART','P','S','RD0',9,'xFilial("RD0")+M->NTE_SIGLA','S','!EMPTY(M->NTE_SIGLA)'} )
aAdd( aSX7, {'NTF_CADVCR','001','NRQ->NRQ_DESC','NTF_DADVCR','P','N','NRQ',1,"xFilial('NRQ')+M->NTF_CADVCR",'S',''} )
aAdd( aSX7, {'NTF_CADVCR','002','NRQ->NRQ_EMAIL','NTF_EMAIL','P','S','NRQ',1,"xFilial('NRQ')+M->NTF_CADVCR",'S',''} )
aAdd( aSX7, {'NTF_CADVCR','003','NRQ->NRQ_TELEFO','NTF_TELEFO','P','S','NRQ',1,"xFilial('NRQ')+M->NTF_CADVCR",'S',''} )
aAdd( aSX7, {'NTF_CENVOL','001','NT9->NT9_NOME','NTF_DENVOL','P','S','NT9',1,"xFilial('NT9')+M->NTF_CENVOL",'S',''} )
aAdd( aSX7, {'NTF_CENVOL','002','NT9->NT9_TIPOEN','NTF_TIPOEN','P','s','NT9',1,"xFilial('NT9')+M->NTF_CENVOL",'S',''} )
aAdd( aSX7, {'NTF_CENVOL','003','NT9->NT9_EMAIL','NTF_EMAIL','P','s','NT9',1,"xFilial('NT9')+M->NTF_CENVOL",'S',''} )
aAdd( aSX7, {'NTF_CENVOL','004','NT9->NT9_TELEFO','NTF_TELEFO','P','s','NT9',1,"xFilial('NT9')+M->NTF_CENVOL",'S',''} )
aAdd( aSX7, {'NTF_CPREPO','001','NQM->NQM_DESC','NTF_DPREPO','P','S','NQM',1,"xFilial('NQM')+M->NTF_CPREPO",'S',''} )
aAdd( aSX7, {'NTF_CPREPO','002','NQM->NQM_EMAIL','NTF_EMAIL','P','s','NQM',1,"xFilial('NQM')+M->NTF_CPREPO",'S',''} )
aAdd( aSX7, {'NTF_CPREPO','003','NQM->NQM_TELEFO','NTF_TELEFO','P','s','NQM',1,"xFilial('NQM')+M->NTF_CPREPO",'S',''} )
aAdd( aSX7, {'NTF_CRESPA','001','NQN->NQN_DESC','NTF_DRESPA','P','S','NQN',1,"xFilial('NQN')+M->NTF_CRESPA",'S',''} )
aAdd( aSX7, {'NTG_CESPEC','001','NQB->NQB_DESC','NTG_DESPEC','P','S','NQB',1,"xFilial('NQB')+M->NTG_CESPEC",'S',''} )
aAdd( aSX7, {'NTH_CAMPO','001','RetTitle( M->NTH_CAMPO )','NTH_DESCPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTI_CCONTR','001','NT0->NT0_NOME','NTI_DCONTR','P','S','NT0',1,'xFilial("NT0")+M->NTI_CCONTR','S',''} )
aAdd( aSX7, {'NTJ_CTPATV','001','NRC->NRC_DESC','NTJ_DTPATV','P','S','NRC',1,'xFilial("NRC")+M->NTJ_CTPATV','S',''} )
aAdd( aSX7, {'NTK_CTPDSP','001','NRH->NRH_DESC','NTK_DTPDSP','P','S','NRH',1,'xFilial("NRH")+M->NTK_CTPDSP','S',''} )
aAdd( aSX7, {'NTL_CGRUPO','001','NTM->NTM_DESC','NTL_DGRUPO','P','S','NTM',1,'xFilial("NTM")+M->NTL_CGRUPO','S',''} )
aAdd( aSX7, {'NTL_CPART','001','RD0->RD0_NOME','NTL_DPART','P','S','RD0',1,'XFILIAL("RD0")+M->NTL_CPART','S',''} )
aAdd( aSX7, {'NTL_SIGLA','001','""','NTL_DPART','P','N','',0,'','S','EMPTY(M->NTL_SIGLA)'} )
aAdd( aSX7, {'NTL_SIGLA','002','RD0->RD0_CODIGO','NTL_CPART','P','S','RD0',9,'xFilial("RD0")+M->NTL_SIGLA','S','!EMPTY(M->NTL_SIGLA)'} )
aAdd( aSX7, {'NTL_SIGLA','003','RD0->RD0_NOME','NTL_DPART','P','S','RD0',9,'xFilial("RD0")+M->NTL_SIGLA','S','!EMPTY(M->NTL_SIGLA)'} )
aAdd( aSX7, {'NTM_PERMIS','001',"tabela( 'JU', M->NTM_PERMIS, .F. )",'NTM_DPERM','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTN_CESCR','001','NS7->NS7_NOME','NTN_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NTN_CESCR','S',''} )
aAdd( aSX7, {'NTN_CMOEDA','001','CTO->CTO_SIMB','NTN_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NTN_CMOEDA','S',''} )
aAdd( aSX7, {'NTO_CPART','001','RD0->RD0_NOME','NTO_DPART','P','S','RD0',1,'xFilial("RD0")+M->NTO_CPART','S',''} )
aAdd( aSX7, {'NTO_CPART2','001','RD0->RD0_NOME','NTO_DPART2','P','S','RD0',1,'xFilial("RD0")+M->NTO_CPART2','S',''} )
aAdd( aSX7, {'NTO_PERMIS','001',"tabela( 'JU', M->NTO_PERMIS, .F. )",'NTO_DPERM','P','n','',0,'','S',''} )
aAdd( aSX7, {'NTO_SIGLA','001','""','NTO_DPART','P','N','',0,'','S','EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTO_SIGLA','002','RD0->RD0_CODIGO','NTO_CPART','P','S','RD0',9,'xFilial("RD0")+M->NTO_SIGLA','S','!EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTO_SIGLA','003','RD0->RD0_NOME','NTO_DPART','P','S','RD0',9,'xFilial("RD0")+M->NTO_SIGLA','S','!EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTO_SIGLA2','001','""','NTO_DPART2','P','N','',0,'','S','EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTO_SIGLA2','002','RD0->RD0_CODIGO','NTO_DPART2','P','S','RD0',9,'xFilial("RD0")+M->NTO_SIGLA2','S','!EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTO_SIGLA2','003','RD0->RD0_NOME','NTO_DPART2','P','S','RD0',9,'xFilial("RD0")+M->NTO_SIGLA2','S','!EMPTY(M->NTO_SIGLA)'} )
aAdd( aSX7, {'NTP_CLOJA','001','SA1->A1_NOME','NTP_DCLIEN','P','S','SA1',1,'XFILIAL("SA1")+M->NTP_CCLIEN+M->NTP_CLOJA','S',''} )
aAdd( aSX7, {'NTQ_CESCR','001','NS7->NS7_NOME','NTQ_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NTQ_CESCR','S',''} )
aAdd( aSX7, {'NTR_CTABH','001','NRF->NRF_DESC','NTR_DTABH','P','S','NRF',1,'XFILIAL("NRF")+M->NTR_CTABH','S',''} )
aAdd( aSX7, {'NTR_TPVL','001',"CriaVar('NTR_CTABH',.F.)",'NTR_CTABH','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTR_TPVL','002',"CriaVar('NTR_DTABH',.F.)",'NTR_DTABH','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTR_TPVL','003',"CriaVar('NTR_VALOR',.F.)",'NTR_VALOR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTS_CSERV','001','NRD->NRD_DESCH','NTS_DSERV','P','S','NRD',1,'xFilial("NS5")+M->NTS_CSERV','S',''} )
aAdd( aSX7, {'NTS_MOEDAT','001','CTO->CTO_SIMB','NTS_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NTS_MOEDAT','S',''} )
aAdd( aSX7, {'NTT_CCAT','001','NRN->NRN_DESC','NTT_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NTT_CCAT','S',''} )
aAdd( aSX7, {'NTT_CPART','001','RD0->RD0_NOME','NTT_DPART','P','S','RD0',1,'xFilial("RD0")+M->NTT_CPART','S',''} )
aAdd( aSX7, {'NTT_SIGLA','001','""','NTT_DPART','P','N','',0,'','S','EMPTY(M->NTT_SIGLA)'} )
aAdd( aSX7, {'NTT_SIGLA','002','RD0->RD0_CODIGO','NTT_CPART','P','S','RD0',9,'xFilial("RD0")+M->NTT_SIGLA','S','!EMPTY(M->NTT_SIGLA)'} )
aAdd( aSX7, {'NTT_SIGLA','003','RD0->RD0_NOME','NTT_DPART','P','S','RD0',9,'xFilial("RD0")+M->NTT_SIGLA','S','!EMPTY(M->NTT_SIGLA)'} )
aAdd( aSX7, {'NTU_CCAT','001','NRN->NRN_DESC','NTU_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NTU_CCAT','S',''} )
aAdd( aSX7, {'NTV_CMOEDA','001','CTO->CTO_SIMB','NTV_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NTV_CMOEDA','S',''} )
aAdd( aSX7, {'NTV_CTAB','001','NRF->NRF_DESC','NTV_DESC','P','S','NRF',1,'xFilial("NRF")+M->NTV_CTAB','S',''} )
aAdd( aSX7, {'NTW_CTIPAC','001','NQU->NQU_DESC','NTW_DTIPAC','P','S','NQU',1,'xFilial("NQU")+M->NTW_CTIPAC','S',''} )
aAdd( aSX7, {'NTX_CPART','001','RD0->RD0_NOME','NTX_CPART','P','S','RD0',1,'xFilial("RD0")+M->NTX_CPART','S',''} )
aAdd( aSX7, {'NTY_TABELA','001',"InfoSX2( M->NTY_TABELA, 'X2_NOME' )",'NTY_DESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTZ_DESTIN','001','RetTitle( M->NTZ_DESTIN )','NTZ_DESDES','P','N','',0,'','S',''} )
aAdd( aSX7, {'NTZ_ORIGEM','001','RetTitle( M->NTZ_ORIGEM )','NTZ_DESORI','P','N','',0,'','S',''} )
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

aAdd( aSXA, {'NT0','1','Limite','Limite','Limit','S','',''} )
aAdd( aSXA, {'NT0','2','Faixas de Faturamento','Intervalos de Facturacion','Invoicing Ranges','S','',''} )
aAdd( aSXA, {'NT0','3','Fixo','Fijo','Fixed','S','',''} )
aAdd( aSXA, {'NT9','1','Cadastro','Archivo','Register','S','',''} )
aAdd( aSXA, {'NT9','2','Informacoes Funcionais','Informaciones Funcionales','Functional Information','S','',''} )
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
aAdd( aSXB, {'CC2NT9','1','01','DB','Municipios Envolvido','Municipios involucra','City Involved','CC2'} )
aAdd( aSXB, {'CC2NT9','2','01','02','Municipio','Municipio','City',''} )
aAdd( aSXB, {'CC2NT9','2','02','03','Estado + Município','Est/Prov/Reg + Munic','State + City',''} )
aAdd( aSXB, {'CC2NT9','4','01','01','Municipio','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NT9','4','01','02','Codigo IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NT9','4','01','03','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NT9','4','02','04','Municipio','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NT9','4','02','05','Código IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NT9','4','02','06','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NT9','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NT9','6','01','','','','','CC2->CC2_EST == M->NT9_ESTADO'} )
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
aAdd( aSXB, {'JURNTS','1','01','DB','Servicos Lanc Tabela','Servicios As. Tabla','Tbl.Entry Serv.','NTS'} )
aAdd( aSXB, {'JURNTS','2','01','01','Cód Históric+código','Cod Historial+codigo','History Code + Code',''} )
aAdd( aSXB, {'JURNTS','4','01','01','Descrição','Descripcion','Description','Posicione("NRD",1,xFilial("NS5")+NTS->NTS_CSERV,"NRD_DESCH")'} )
aAdd( aSXB, {'JURNTS','4','01','02','Código Serviço','Codigo Servicio','Service Code','NTS_CSERV'} )
aAdd( aSXB, {'JURNTS','4','01','03','Código','Codigo','Code','NTS_COD'} )
aAdd( aSXB, {'JURNTS','4','01','04','Código Histórico','Codigo Historial','History Code','NTS_CHIST'} )
aAdd( aSXB, {'JURNTS','4','01','05','Código Tabelado','Codigo Tabelado','Fixed Code','NTS_CTAB'} )
aAdd( aSXB, {'JURNTS','5','01','','','','','NTS->NTS_CSERV'} )
aAdd( aSXB, {'JURNTS','6','01','','','','','@#JURNTSCons()'} )
aAdd( aSXB, {'JURSQ3','1','01','DB','Cargo Participante','Cargo Participante','Participant Postion','SQ3'} )
aAdd( aSXB, {'JURSQ3','2','01','01','Cargo + Centro Custo','Cargo + Centro Costo','Position+Cost Center',''} )
aAdd( aSXB, {'JURSQ3','2','02','03','Desc.sumaria + Centr','Desc.sumaria + Centr','Overview + C. Center',''} )
aAdd( aSXB, {'JURSQ3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'JURSQ3','4','01','01','Cargo','Cargo','Position','Q3_CARGO'} )
aAdd( aSXB, {'JURSQ3','4','01','02','Desc.Sumaria','Desc.Sumaria','Overview','Q3_DESCSUM'} )
aAdd( aSXB, {'JURSQ3','4','02','03','Cargo','Cargo','Position','Q3_CARGO'} )
aAdd( aSXB, {'JURSQ3','4','02','04','Desc.Sumaria','Desc.Sumaria','Overview','Q3_DESCSUM'} )
aAdd( aSXB, {'JURSQ3','5','01','','','','','SQ3->Q3_CARGO'} )
aAdd( aSXB, {'JURSX3','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JURSX3','2','01','01','','','','JURF3SX3()'} )
aAdd( aSXB, {'JURSX3','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX3C','1','01','RE','Campos do Sistema','Campos del Sistema','System Fields','SX3'} )
aAdd( aSXB, {'JUSX3C','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + 'NT0' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3C','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NQ6','1','01','DB','Comarca Juridica','Jurisdiccion','Judicial District','NQ6'} )
aAdd( aSXB, {'NQ6','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ6','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ6','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ6','4','01','01','Codigo','Codigo','Code','NQ6_COD'} )
aAdd( aSXB, {'NQ6','4','01','02','Descricao','Descripcion','Description','NQ6_DESC'} )
aAdd( aSXB, {'NQ6','4','02','03','Codigo','Codigo','Code','NQ6_COD'} )
aAdd( aSXB, {'NQ6','4','02','04','Descrição','Descripcion','Description','NQ6_DESC'} )
aAdd( aSXB, {'NQ6','5','01','','','','','NQ6->NQ6_COD'} )
aAdd( aSXB, {'NQ6','9','01','AC','','','','JURA005'} )
aAdd( aSXB, {'NQANT9','1','01','DB','Tipo Envolvimento','Tipo Involucr.','Relationship Type','NQA'} )
aAdd( aSXB, {'NQANT9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQANT9','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQANT9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQANT9','4','01','01','Codigo','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQANT9','4','01','02','Descricao','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQANT9','4','02','03','Código','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQANT9','4','02','04','Descrição','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQANT9','5','01','','','','','NQA->NQA_COD'} )
aAdd( aSXB, {'NQANT9','6','01','','','','','@#JURA105TE()'} )
aAdd( aSXB, {'NQB','1','01','DB','Especialidade','Especialidad','Specialty','NQB'} )
aAdd( aSXB, {'NQB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQB','4','01','01','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','4','01','02','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','03','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','04','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','5','01','','','','','NQB->NQB_COD'} )
aAdd( aSXB, {'NQCNQH','1','01','DB','Loc 2oniv c/ Comarca','Asig 2oniv c/ Comarc','Rent 2oiv w/District','NQC'} )
aAdd( aSXB, {'NQCNQH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQCNQH','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQCNQH','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQH','4','01','02','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQH','4','02','03','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQH','4','02','04','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQH','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNQH','6','01','','','','','JURA12NQC()'} )
aAdd( aSXB, {'NQENQH','1','01','DB','Loc 3oNiv c/ 2oNiv','Loc 3oNiv c/ 2oNiv','Loc 3rd Lev w/2ndLev','NQE'} )
aAdd( aSXB, {'NQENQH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQENQH','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENQH','4','01','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENQH','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQENQH','6','01','','','','','JURA12NQE()'} )
aAdd( aSXB, {'NQG','1','01','DB','Fase Processual','Fase Procesual','Procedure Phase','NQG'} )
aAdd( aSXB, {'NQG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQG','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQG','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQG','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQG','4','01','01','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','4','01','02','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','01','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','4','02','02','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','03','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','04','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','5','01','','','','','NQG->NQG_COD'} )
aAdd( aSXB, {'NQHNT4','1','01','RE','Juizes Andamento','Jueces Proceso','Judges Progress','NQH'} )
aAdd( aSXB, {'NQHNT4','2','01','01','','','','JA100F3NQH(.F.)'} )
aAdd( aSXB, {'NQHNT4','5','01','','','','','NQH->NQH_COD'} )
aAdd( aSXB, {'NQLNT4','1','01','DB','Especialist Andament','Especialist.Proceso','Special In Progress','NQL'} )
aAdd( aSXB, {'NQLNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQLNT4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQLNT4','4','01','01','Codigo','Codigo','Code','NQL_COD'} )
aAdd( aSXB, {'NQLNT4','4','01','02','Nome','Nombre','Name','NQL_NOME'} )
aAdd( aSXB, {'NQLNT4','4','01','03','Especialidade','Especialidad','Specialty','Posicione("NQB",1,xFilial("NQB")+NQL->NQL_CESPEC,"NQB_DESC")'} )
aAdd( aSXB, {'NQLNT4','5','01','','','','','NQL->NQL_COD'} )
aAdd( aSXB, {'NQM','1','01','DB','Preposto','Apoderado','Agent','NQM'} )
aAdd( aSXB, {'NQM','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQM','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQM','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQM','4','01','01','Codigo','Codigo','Code','NQM_COD'} )
aAdd( aSXB, {'NQM','4','01','02','Descricao','Descripcion','Description','NQM_DESC'} )
aAdd( aSXB, {'NQM','4','02','03','Descrição','Descripcion','Description','NQM_DESC'} )
aAdd( aSXB, {'NQM','4','02','04','Código','Codigo','Code','NQM_COD'} )
aAdd( aSXB, {'NQM','5','01','','','','','NQM->NQM_COD'} )
aAdd( aSXB, {'NQN','1','01','DB','Resultado de Followu','Result. de Followup','Followu Result','NQN'} )
aAdd( aSXB, {'NQN','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQN','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQN','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQN','4','01','01','Codigo','Codigo','Code','NQN_COD'} )
aAdd( aSXB, {'NQN','4','01','02','Descricao','Descripcion','Description','NQN_DESC'} )
aAdd( aSXB, {'NQN','4','02','03','Codigo','Codigo','Code','NQN_COD'} )
aAdd( aSXB, {'NQN','4','02','04','Descricao','Descripcion','Description','NQN_DESC'} )
aAdd( aSXB, {'NQN','5','01','','','','','NQN->NQN_COD'} )
aAdd( aSXB, {'NQR','1','01','DB','Código Relatório','Codigo informe','Report Code','NQR'} )
aAdd( aSXB, {'NQR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQR','2','02','02','Descriçao','Descripcion','Description',''} )
aAdd( aSXB, {'NQR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQR','4','01','01','Código','Codigo','Code','NQR_COD'} )
aAdd( aSXB, {'NQR','4','01','02','Descrição','Descripcion','Description','NQR_NOMRPT'} )
aAdd( aSXB, {'NQR','4','02','03','Código','Codigo','Code','NQR_COD'} )
aAdd( aSXB, {'NQR','4','02','04','Descrição','Descripcion','Description','NQR_NOMRPT'} )
aAdd( aSXB, {'NQR','5','01','','','','','NQR->NQR_COD'} )
aAdd( aSXB, {'NQS','1','01','DB','Tipos de Follow-up','Tipos de Follow-up','Types of Follow-up','NQS'} )
aAdd( aSXB, {'NQS','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQS','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQS','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQS','4','01','01','Codigo','Codigo','Code','NQS_COD'} )
aAdd( aSXB, {'NQS','4','01','02','Descricao','Descripcion','Description','NQS_DESC'} )
aAdd( aSXB, {'NQS','4','02','03','Codigo','Codigo','Code','NQS_COD'} )
aAdd( aSXB, {'NQS','4','02','04','Descricao','Descripcion','Description','NQS_DESC'} )
aAdd( aSXB, {'NQS','5','01','','','','','NQS->NQS_COD'} )
aAdd( aSXB, {'NQU','1','01','DB','Tipo de Acao do Proc','Tipo Accion del Proc','Action Type of Proc','NQU'} )
aAdd( aSXB, {'NQU','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQU','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQU','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQU','4','01','01','Codigo','Codigo','Code','NQU_COD'} )
aAdd( aSXB, {'NQU','4','01','02','Descricao','Descripcion','Description','NQU_DESC'} )
aAdd( aSXB, {'NQU','4','02','01','Codigo','Codigo','Code','NQU_COD'} )
aAdd( aSXB, {'NQU','4','02','02','Descricao','Descripcion','Description','NQU_DESC'} )
aAdd( aSXB, {'NQU','5','01','','','','','NQU->NQU_COD'} )
aAdd( aSXB, {'NQW','1','01','DB','Tipo de Garantia','Tipo de garantia','Guarantee Type','NQW'} )
aAdd( aSXB, {'NQW','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQW','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQW','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQW','4','01','01','Codigo','Codigo','Code','NQW_COD'} )
aAdd( aSXB, {'NQW','4','01','02','Descricao','Descripcion','Description','NQW_DESC'} )
aAdd( aSXB, {'NQW','4','02','03','Codigo','Codigo','Code','NQW_COD'} )
aAdd( aSXB, {'NQW','4','02','04','Descricao','Descripcion','Description','NQW_DESC'} )
aAdd( aSXB, {'NQW','5','01','','','','','NQW->NQW_COD'} )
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
aAdd( aSXB, {'NRA','1','01','DB','Tipo de Honorários','Tipo de Honorarios','Fee Type','NRA'} )
aAdd( aSXB, {'NRA','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRA','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRA','4','01','01','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','01','02','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','4','02','01','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','02','02','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','4','02','03','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','02','04','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','5','01','','','','','NRA->NRA_COD'} )
aAdd( aSXB, {'NRA','6','01','','','','','NRA->NRA_ATIVO == "1"'} )
aAdd( aSXB, {'NRCCTR','1','01','DB','Tipo de Atividade TS','Tipo de Actividad TS','Type of TS Activity','NRC'} )
aAdd( aSXB, {'NRCCTR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRCCTR','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRCCTR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRCCTR','4','01','01','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCCTR','4','01','02','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCCTR','4','02','03','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCCTR','4','02','04','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCCTR','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRCCTR','6','01','','','','','NRC->NRC_ATIVO == "1" .AND. NRC->NRC_TEMPOZ = "1"'} )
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
aAdd( aSXB, {'NRJCTR','1','01','DB','Tipos de Relatorio F','Tipos de Informe F','Types of Report F','NRJ'} )
aAdd( aSXB, {'NRJCTR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRJCTR','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRJCTR','3','01','01','Cadastra Novo','RegistraNuevo','Add New','01'} )
aAdd( aSXB, {'NRJCTR','4','01','01','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','4','01','02','Desc relat','Desc inf','Report Description','NRJ_DESC'} )
aAdd( aSXB, {'NRJCTR','4','02','03','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','4','02','04','Desc relat','Desc inf','Report Desc','NRJ_DESC'} )
aAdd( aSXB, {'NRJCTR','5','01','','','','','NRJ->NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','6','01','','','','','NRJ->NRJ_ATIVO=="1" .AND. J096FILREL()'} )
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
aAdd( aSXB, {'NRO','1','01','DB','Ato Processual','Acto Procesal','Proceedings','NRO'} )
aAdd( aSXB, {'NRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRO','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRO','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRO','4','01','01','Codigo','Codigo','Code','NRO_COD'} )
aAdd( aSXB, {'NRO','4','01','02','Descricao','Descripcion','Description','NRO_DESC'} )
aAdd( aSXB, {'NRO','4','02','03','Codigo','Codigo','Code','NRO_COD'} )
aAdd( aSXB, {'NRO','4','02','04','Descricao','Descripcion','Description','NRO_DESC'} )
aAdd( aSXB, {'NRO','5','01','','','','','NRO->NRO_COD'} )
aAdd( aSXB, {'NRP1','1','01','RE','Cargo p/ Escr. Jurid','Cargo p/ Estud. Jur.','Legal Firm Position','NRP'} )
aAdd( aSXB, {'NRP1','2','01','01','','','','JA105F3NRP()'} )
aAdd( aSXB, {'NRP1','5','01','','','','','NRP->NRP_COD'} )
aAdd( aSXB, {'NRS','1','01','DB','Advg. Da Parte Contr','Abog. De Parte Contr','Other Part Attorney','NRS'} )
aAdd( aSXB, {'NRS','2','01','01','Cod AdvgPC','Cod AbogPC','Attorney OP Code',''} )
aAdd( aSXB, {'NRS','2','02','02','Desc Advgpc','Desc Abogpc','Attorney OP Descrip.',''} )
aAdd( aSXB, {'NRS','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRS','4','01','01','Cod Advogado','Cod Abogado','Attorney Code','NRS_CADVPC'} )
aAdd( aSXB, {'NRS','4','01','02','Nome','Nombre','Name','NRS_DADVPC'} )
aAdd( aSXB, {'NRS','4','02','03','Cod Advogado','Cod Abogado','Attorney Code','NRS_CADVPC'} )
aAdd( aSXB, {'NRS','4','02','04','Nome','Nombre','Name','NRS_DADVPC'} )
aAdd( aSXB, {'NRS','5','01','','','','','NRS->NRS_CADVPC'} )
aAdd( aSXB, {'NRX','1','01','DB','Empresas de E-billin','Empresas de E-billin','E-billing Companies','NRX'} )
aAdd( aSXB, {'NRX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRX','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRX','3','01','01','Cadastra Novo','Registra Nuevo','New Register','01'} )
aAdd( aSXB, {'NRX','4','01','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','01','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','4','02','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','02','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','5','01','','','','','NRX->NRX_COD'} )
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
aAdd( aSXB, {'NSR','1','01','DB','Despesa Juridica','Gasto juridico','Legal Expenses','NSR'} )
aAdd( aSXB, {'NSR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSR','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSR','4','01','01','Codigo','Codigo','Code','NSR_COD'} )
aAdd( aSXB, {'NSR','4','01','02','Descricao','Descripcion','Description','NSR_DESC'} )
aAdd( aSXB, {'NSR','4','02','03','Codigo','Codigo','Code','NSR_COD'} )
aAdd( aSXB, {'NSR','4','02','04','Descricao','Descripcion','Description','NSR_DESC'} )
aAdd( aSXB, {'NSR','5','01','','','','','NSR->NSR_COD'} )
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
aAdd( aSXB, {'NT2NT2','1','01','RE','Garantias','Garantias','Warranties','NT2'} )
aAdd( aSXB, {'NT2NT2','2','01','01','','','','JA098F3NT2()'} )
aAdd( aSXB, {'NT2NT2','5','01','','','','','NT2_SXB->NT2_COD'} )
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
aAdd( aSXB, {'NT9NT2','1','01','DB','Envolvido Garantia','Comprom Garantia','Involved Security','NT9'} )
aAdd( aSXB, {'NT9NT2','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NT9NT2','2','02','04','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NT9NT2','4','01','01','Codigo','Codigo','Code','NT9_COD'} )
aAdd( aSXB, {'NT9NT2','4','01','02','Nome','Nombre','Name','NT9_NOME'} )
aAdd( aSXB, {'NT9NT2','4','01','03','Envolvimento','Compromiso','Involvement',"Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC')"} )
aAdd( aSXB, {'NT9NT2','4','02','04','Codigo','Codigo','Code','NT9_COD'} )
aAdd( aSXB, {'NT9NT2','4','02','05','Nome','Nombre','Name','NT9_NOME'} )
aAdd( aSXB, {'NT9NT2','4','02','06','Envolvimento','Compromiso','Involvement',"Posicione('NQA',1,xFilial('NQA')+NT9->NT9_CTPENV,'NQA_DESC')"} )
aAdd( aSXB, {'NT9NT2','5','01','','','','','NT9->NT9_COD'} )
aAdd( aSXB, {'NT9NT2','6','01','','','','','NT9->NT9_CAJURI==M->NT2_CAJURI'} )
aAdd( aSXB, {'NT9NTF','1','01','RE','Envolvidos','Involucrados','Involved','NT9'} )
aAdd( aSXB, {'NT9NTF','2','01','01','','','',"JURA111NT9('NTAMASTER','NTA_CAJURI')"} )
aAdd( aSXB, {'NT9NTF','5','01','','','','','NT9 -> NT9_COD'} )
aAdd( aSXB, {'NT9NTF','5','02','','','','','NT9 -> NT9_NOME'} )
aAdd( aSXB, {'NTB','1','01','DB','Local de Trabalho','Lugar de Trabajo','Work Place','NTB'} )
aAdd( aSXB, {'NTB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NTB','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTB','3','01','01','Cadastra Novo','Nuevo Registro','New Register','01'} )
aAdd( aSXB, {'NTB','4','01','01','Codigo','Codigo','Code','NTB_COD'} )
aAdd( aSXB, {'NTB','4','01','02','Descricao','Descripcion','Description','NTB_DESC'} )
aAdd( aSXB, {'NTB','4','02','01','Codigo','Codigo','Code','NTB_COD'} )
aAdd( aSXB, {'NTB','4','02','02','Descricao','Descripcion','Description','NTB_DESC'} )
aAdd( aSXB, {'NTB','5','01','','','','','NTB->NTB_COD'} )
aAdd( aSXB, {'NTB','6','01','','','','','JURA105CLT()'} )
aAdd( aSXB, {'NTG','1','01','DB','Result Participacao','Result Participacion','Pariticipation Resul','NTG'} )
aAdd( aSXB, {'NTG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NTG','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTG','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NTG','4','01','01','Codigo','Codigo','Code','NTG_COD'} )
aAdd( aSXB, {'NTG','4','01','02','Descrição','Descripcion','Description','NTG_DESC'} )
aAdd( aSXB, {'NTG','4','02','03','Codigo','Codigo','Code','NTG_COD'} )
aAdd( aSXB, {'NTG','4','02','04','Descricao','Descripcion','Description','NTG_DESC'} )
aAdd( aSXB, {'NTG','5','01','','','','','NTG->NTG_COD'} )
aAdd( aSXB, {'NTH','1','01','DB','Campos Contrato do T','Campos Contrato de T','Contract Fields','NTH'} )
aAdd( aSXB, {'NTH','2','01','01','Cod Tp Hon','Cod Tp Hon','Code of Fee Type',''} )
aAdd( aSXB, {'NTH','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTH','3','01','01','Cadastra Nova','Nuevo Registro','Register New','01'} )
aAdd( aSXB, {'NTH','4','01','01','Cod Tp Hon','Cod Tp Hon','Code of Fee Type','NTH_CTPHON'} )
aAdd( aSXB, {'NTH','4','01','02','Desc Tp Hon','Desc Tp Hon','Desc of Fee Type','NTH_DTPHON'} )
aAdd( aSXB, {'NTH','4','02','01','Cod Tp Hon','Cod Tp Hon','Code of Fee Type','NTH_CTPHON'} )
aAdd( aSXB, {'NTH','4','02','02','Desc Tp Hon','Desc Tp Hon','Desc of Fee Type','NTH_DTPHON'} )
aAdd( aSXB, {'NTH','5','01','','','','','NTH->NTH_CTPHON'} )
aAdd( aSXB, {'NTH','5','02','','','','','NTH->NTH_CAMPO'} )
aAdd( aSXB, {'NTM','1','01','DB','Grupos de Revisores','Grupos de Revisores','Reviewer Groups','NTM'} )
aAdd( aSXB, {'NTM','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NTM','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTM','3','01','01','Cadastra Novo','Registra Nuevo','New Registration','01'} )
aAdd( aSXB, {'NTM','4','01','01','Codigo','Codigo','Code','NTM_COD'} )
aAdd( aSXB, {'NTM','4','01','02','Descricao','Descripcion','Description','NTM_DESC'} )
aAdd( aSXB, {'NTM','4','02','01','Codigo','Codigo','Code','NTM_COD'} )
aAdd( aSXB, {'NTM','4','02','02','Descricao','Descripcion','Description','NTM_DESC'} )
aAdd( aSXB, {'NTM','5','01','','','','','NTM->NTM_COD'} )
aAdd( aSXB, {'NTP','1','01','DB','Localidade Esc p/ Cl','Localidad Esc p/ Cl','Esc Location for Cli','NTP'} )
aAdd( aSXB, {'NTP','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NTP','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTP','3','01','01','Cadastra Novo','Registra Nuevo','Register New','01'} )
aAdd( aSXB, {'NTP','4','01','01','Codigo','Codigo','Code','NTP_COD'} )
aAdd( aSXB, {'NTP','4','01','02','Descricao','Descripcion','Description','NTP_DESC'} )
aAdd( aSXB, {'NTP','4','02','01','Codigo','Codigo','Code','NTP_COD'} )
aAdd( aSXB, {'NTP','4','02','02','Descricao','Descripcion','Description','NTP_DESC'} )
aAdd( aSXB, {'NTP','5','01','','','','','NTP->NTP_COD'} )
aAdd( aSXB, {'NTQ','1','01','DB','Escritorio E-billing','Oficina E-billing','E-billing Office','NTQ'} )
aAdd( aSXB, {'NTQ','2','01','01','Cod Empresa','Cod Empresa','Company Code',''} )
aAdd( aSXB, {'NTQ','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTQ','3','01','01','Cadastra Novo','Registra Nuevo','New Register','01'} )
aAdd( aSXB, {'NTQ','4','01','01','Cod Empresa','Cod Empresa','Company Code','NTQ_CEMP'} )
aAdd( aSXB, {'NTQ','4','01','02','Desc Empresa','Desc Empresa','Company Descr.','NTQ_DEMP'} )
aAdd( aSXB, {'NTQ','4','01','03','Cód esc ebil','Cod ofic ebil','Cod ebil esc','NTQ_CODIGO'} )
aAdd( aSXB, {'NTQ','4','01','04','Cod esc prot','Cod ofic prot','Cod prot esc','NTQ_CESCR'} )
aAdd( aSXB, {'NTQ','4','02','01','Cod Empresa','Cod Empresa','Company Code','NTQ_CEMP'} )
aAdd( aSXB, {'NTQ','4','02','02','Desc Empresa','Desc Empresa','Company Descr.','NTQ_DEMP'} )
aAdd( aSXB, {'NTQ','4','02','03','Cód esc ebil','Cod ofic ebil','Cod ebil esc','NTQ_CODIGO'} )
aAdd( aSXB, {'NTQ','4','02','04','Cod esc prot','Cod ofic prot','Cod prot esc','NTQ_CESCR'} )
aAdd( aSXB, {'NTQ','5','01','','','','','NTQ->NTQ_CEMP'} )
aAdd( aSXB, {'NTQ','5','02','','','','','NTQ->NTQ_CESCR'} )
aAdd( aSXB, {'NTSNV4','1','01','DB','Servicos Lanc Tabela','Servicios Reg Tabla','Table Entry Serv.','NTS'} )
aAdd( aSXB, {'NTSNV4','2','01','01','Cód Históric+código','Cod Histor+codigo','Hist.Cod+Code',''} )
aAdd( aSXB, {'NTSNV4','4','01','01','Cod tab serv','Cod tab serv','Serv.Tab.Code','NTS_CTAB'} )
aAdd( aSXB, {'NTSNV4','4','01','02','Cód Historic','Cod Histor.','Hist.Code','NTS_CHIST'} )
aAdd( aSXB, {'NTSNV4','4','01','03','Código','Codigo','Code','NTS_COD'} )
aAdd( aSXB, {'NTSNV4','4','01','04','Cod serv tab','Cod serv tab','Table Serv.Code','NTS_CSERV'} )
aAdd( aSXB, {'NTSNV4','4','01','05','Descrição','Descripcion','Description','Posicione("NRD",1,xFilial("NS5")+NTS->NTS_CSERV,"NRD_DESCH")'} )
aAdd( aSXB, {'NTSNV4','5','01','','','','','NTS->NTS_CSERV'} )
aAdd( aSXB, {'NTSNV4','6','01','','','','','@#J027FSrv4()'} )
aAdd( aSXB, {'NUQNT4','1','01','DB','Instancias','Instancias','Instances','NUQ'} )
aAdd( aSXB, {'NUQNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NUQNT4','4','01','01','Codigo','Codigo','Code','NUQ_COD'} )
aAdd( aSXB, {'NUQNT4','4','01','02','Instancia Atual','Instancia Actual','Current Instance','NUQ_INSATU'} )
aAdd( aSXB, {'NUQNT4','4','01','03','Instancia','Instancia','Instance','NUQ_INSTAN'} )
aAdd( aSXB, {'NUQNT4','4','01','04','Numero Processo','Numero Proceso','Process Number','NUQ_NUMPRO'} )
aAdd( aSXB, {'NUQNT4','4','01','05','Natureza Tipo Acao','Modalidad Tp Accion','Action Type Class',"Posicione('NQ1',1,xFilial('NQ1')+NUQ->NUQ_CNATUR,'NQ1_DESC')"} )
aAdd( aSXB, {'NUQNT4','4','01','06','Descricao Comarca','Descripcion Comarca','District Description',"Posicione('NQ6',1,xFilial('NQ6')+NUQ->NUQ_CCOMAR,'NQ6_DESC')"} )
aAdd( aSXB, {'NUQNT4','5','01','','','','','NUQ_COD'} )
aAdd( aSXB, {'NUQNT4','6','01','','','','',"(NUQ->NUQ_FILIAL==xFilial('NUQ')).And.(NUQ->NUQ_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NUTNT0','1','01','DB','Contratos do Faturam','Contratos de Fact','Invoicing Contracts','NT0'} )
aAdd( aSXB, {'NUTNT0','2','01','05','Cód Cliente+Cód Loja','Cod Cliente+Cod Tda','Client Cd.+Store Cd.',''} )
aAdd( aSXB, {'NUTNT0','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NUTNT0','2','03','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NUTNT0','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NUTNT0','4','01','01','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','4','01','02','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','01','03','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','01','04','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','01','05','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','02','06','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','02','07','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','02','08','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','02','09','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','02','10','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','4','03','11','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','03','12','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','03','13','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','03','14','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','03','15','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NUTNT0','9','01','AC','','','','JURA096'} )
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
aAdd( aSXB, {'NXK','1','01','DB','Descrição Parcela','Descripcion Parcela','Installment Desc.','NXK'} )
aAdd( aSXB, {'NXK','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NXK','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NXK','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXK','4','01','01','Código','Codigo','Code','NXK_COD'} )
aAdd( aSXB, {'NXK','4','01','02','Descrição','Descripcion','Description','NXK_DESC'} )
aAdd( aSXB, {'NXK','4','02','03','Descrição','Descripcion','Description','NXK_DESC'} )
aAdd( aSXB, {'NXK','4','02','04','Código','Codigo','Code','NXK_COD'} )
aAdd( aSXB, {'NXK','5','01','','','','','NXK->NXK_COD'} )
aAdd( aSXB, {'NXK','6','01','','','','',"NXK->NXK_ATIVO == '1'"} )
aAdd( aSXB, {'NXK','9','01','AC','','','','JURA102'} )
aAdd( aSXB, {'NXT','1','01','DB','Negociação','Negociacion','Negotiation','NXT'} )
aAdd( aSXB, {'NXT','2','01','01','NXT_FILIAL+NXT_COD','NXT_FILIAL+NXT_COD','NXT_FILIAL+NXT_COD',''} )
aAdd( aSXB, {'NXT','2','02','02','NXT_FILIAL+NXT_DESC','NXT_FILIAL+NXT_DESC','NXT_FILIAL+NXT_DESC',''} )
aAdd( aSXB, {'NXT','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXT','4','01','01','Código','Codigo','Code','NXT_COD'} )
aAdd( aSXB, {'NXT','4','01','02','Descrição','Descripcion','Description','NXT_DESC'} )
aAdd( aSXB, {'NXT','4','02','03','Código','Codigo','Code','NXT_COD'} )
aAdd( aSXB, {'NXT','4','02','04','Descrição','Descripcion','Description','NXT_DESC'} )
aAdd( aSXB, {'NXT','5','01','','','','','NXT->NXT_COD'} )
aAdd( aSXB, {'NXU','1','01','DB','Situação Envolvido','Situacion Involucrad','Involved Status','NXU'} )
aAdd( aSXB, {'NXU','2','01','01','NXU_FILIAL+NXU_COD','NXU_FILIAL+NXU_COD','NXU_FILIAL+NXU_COD',''} )
aAdd( aSXB, {'NXU','2','02','02','NXU_FILIAL+NXU_DESC','NXU_FILIAL+NXU_DESC','NXU_FILIAL+NXU_DESC',''} )
aAdd( aSXB, {'NXU','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXU','4','01','01','Código','Codigo','Code','NXU_COD'} )
aAdd( aSXB, {'NXU','4','01','02','Descrição','Descripcion','Description','NXU_DESC'} )
aAdd( aSXB, {'NXU','4','02','03','Código','Codigo','Code','NXU_COD'} )
aAdd( aSXB, {'NXU','4','02','04','Descrição','Descripcion','Description','NXU_DESC'} )
aAdd( aSXB, {'NXU','5','01','','','','','NXU->NXU_COD'} )
aAdd( aSXB, {'NXYNT4','1','01','DB','Aditivos','Adicionales','Amendments','NXY'} )
aAdd( aSXB, {'NXYNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NXYNT4','4','01','01','Codigo','Codigo','Code','NXY_COD'} )
aAdd( aSXB, {'NXYNT4','4','01','02','Aditivo','Adicionales','Code','NXY_ADITIV'} )
aAdd( aSXB, {'NXYNT4','4','01','03','Tipo do Aditivo','Tipo de  Adicional','Amendment Type','POSICIONE(' + SIMPLES + 'NXZ' + SIMPLES + ',1,XFILIAL(' + DUPLAS  + 'NXZ' + DUPLAS  + ')+NXY->NXY_CTIPO,' + SIMPLES + 'NXZ_DESC' + SIMPLES + ')'} )
aAdd( aSXB, {'NXYNT4','4','01','04','Numero do Contrato','Numero del Contrato','Contract Number','NXY_NUMCON'} )
aAdd( aSXB, {'NXYNT4','5','01','','','','','NXY_COD'} )
aAdd( aSXB, {'NXYNT4','6','01','','','','',"(NXY->NXY_FILIAL==xFilial('NXY')).And.(NXY->NXY_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NYJNT4','1','01','DB','Unidade','Unidad','Unit','NYJ'} )
aAdd( aSXB, {'NYJNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NYJNT4','4','01','01','Codigo','Codigo','Code','NYJ_COD'} )
aAdd( aSXB, {'NYJNT4','4','01','02','Unidade','Unidad','Unit','NYJ_UNIDAD'} )
aAdd( aSXB, {'NYJNT4','4','01','03','Nome Fantasia','Nombre Fantasia','Trade Name','NYJ_NOMEFT'} )
aAdd( aSXB, {'NYJNT4','4','01','04','Tipo Sociedade','Tipo Sociedad','Society Type','Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")'} )
aAdd( aSXB, {'NYJNT4','5','01','','','','','NYJ_COD'} )
aAdd( aSXB, {'NYJNT4','6','01','','','','',"(NYJ->NYJ_FILIAL==xFilial('NYJ')).And.(NYJ->NYJ_CAJURI==M->NT4_CAJURI)"} )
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
aAdd( aSXB, {'RD0HST','1','01','RE','Participantes Anomês','Participantes Anomes','Year/Month Participa','RD0'} )
aAdd( aSXB, {'RD0HST','2','01','01','','','','JA042F3HST()'} )
aAdd( aSXB, {'RD0HST','5','01','','','','','RD0->RD0_SIGLA'} )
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
aAdd( aSXB, {'SA1NT9','1','01','DB','Clientes Env','Clientes Env','Inv Customers','SA1'} )
aAdd( aSXB, {'SA1NT9','2','01','01','Codigo + Loja','Codigo + Loja','Code + Store',''} )
aAdd( aSXB, {'SA1NT9','2','02','02','Nome + Loja','Nombre + Loja','Name + Store',''} )
aAdd( aSXB, {'SA1NT9','4','01','01','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1NT9','4','01','02','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1NT9','4','01','03','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1NT9','4','01','04','CNPJ/CPF','RNPJ/RCF','CNPJ/CPF','A1_CGC'} )
aAdd( aSXB, {'SA1NT9','4','01','05','Endereco','Direccion','Address','A1_END'} )
aAdd( aSXB, {'SA1NT9','4','01','06','Telefone','Telefono','Telephone','A1_TEL'} )
aAdd( aSXB, {'SA1NT9','4','01','07','E-Mail','Email','E-Mail','A1_EMAIL'} )
aAdd( aSXB, {'SA1NT9','4','02','08','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1NT9','4','02','09','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1NT9','4','02','10','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1NT9','4','02','11','CNPJ/CPF','RNPJ/RCF','CNPJ/CPF','A1_CGC'} )
aAdd( aSXB, {'SA1NT9','4','02','12','Endereco','Direccion','Address','A1_END'} )
aAdd( aSXB, {'SA1NT9','4','02','13','Telefone','Telefono','Telephone','A1_TEL'} )
aAdd( aSXB, {'SA1NT9','4','02','14','E-Mail','Email','E-Mail','A1_EMAIL'} )
aAdd( aSXB, {'SA1NT9','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NT9','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA1NT9','6','01','','','','','@#JURA105ECL()'} )
aAdd( aSXB, {'SA1NUH','1','01','RE','Clientes','Clientes','Clients','SA1'} )
aAdd( aSXB, {'SA1NUH','2','01','01','','','','JURSA1PFL()'} )
aAdd( aSXB, {'SA1NUH','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NUH','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA2A','1','01','DB','Fornecedor+Loja','Proveedor+Tienda','Supplier+Unit','SA2'} )
aAdd( aSXB, {'SA2A','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SA2A','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA2A','2','03','03','CNPJ / CPF','RNPJ/RPF','CNPJ / CPF',''} )
aAdd( aSXB, {'SA2A','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA2A','4','01','01','Código','Codigo','Code','SA2->A2_COD'} )
aAdd( aSXB, {'SA2A','4','01','02','Loja','Tienda','Unit','SA2->A2_LOJA'} )
aAdd( aSXB, {'SA2A','4','01','03','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2A','4','02','04','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2A','4','02','05','Código','Codigo','Code','SA2->A2_COD'} )
aAdd( aSXB, {'SA2A','4','02','06','Loja','Tienda','Unit','SA2->A2_LOJA'} )
aAdd( aSXB, {'SA2A','4','03','07','CNPJ / CPF','RNPJ/RPF','CNPJ / CPF','A2_CGC'} )
aAdd( aSXB, {'SA2A','4','03','08','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2A','5','01','','','','','SA2->A2_COD'} )
aAdd( aSXB, {'SA2A','5','02','','','','','SA2->A2_LOJA'} )
aAdd( aSXB, {'SA6','1','01','DB','BancoAgênciaConta','BancoAgenciaCta','Bank Branch Account','SA6'} )
aAdd( aSXB, {'SA6','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SA6','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA6','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA6','4','01','01','Conta','Cuenta','Account','A6_NUMCON'} )
aAdd( aSXB, {'SA6','4','01','02','Nome','Nombre','Name','A6_NOME'} )
aAdd( aSXB, {'SA6','4','01','03','Código','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6','4','01','04','Agência','Agencia','Agency','A6_AGENCIA'} )
aAdd( aSXB, {'SA6','4','02','05','Conta','Cuenta','Account','A6_NUMCON'} )
aAdd( aSXB, {'SA6','4','02','06','Nome','Nombre','Name','A6_NOME'} )
aAdd( aSXB, {'SA6','4','02','07','Código','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6','4','02','08','Agência','Agencia','Agency','A6_AGENCIA'} )
aAdd( aSXB, {'SA6','5','01','','','','','SA6->A6_COD'} )
aAdd( aSXB, {'SA6','5','02','','','','','SA6->A6_AGENCIA'} )
aAdd( aSXB, {'SA6','5','03','','','','','SA6->A6_NUMCON'} )
aAdd( aSXB, {'SB1','1','01','DB','Produto','Producto','Product','SB1FA093SB1();Config;SBP->BP_BASE'} )
aAdd( aSXB, {'SB1','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SB1','2','02','03','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'SB1','2','03','04','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'SB1','3','01','01','Cadastra Novo','Registra nuevo','Add New','01#A010INCLUI#A010VISUL'} )
aAdd( aSXB, {'SB1','4','01','01','Código','Codigo','Code','B1_COD'} )
aAdd( aSXB, {'SB1','4','01','02','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','4','02','03','Código','Codigo','Code','B1_COD'} )
aAdd( aSXB, {'SB1','4','02','04','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','4','03','05','Grupo','Grupo','Group','B1_GRUPO'} )
aAdd( aSXB, {'SB1','4','03','06','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','5','01','','','','','SB1->B1_COD'} )
aAdd( aSXB, {'SE4','1','01','DB','Cond. de Pagamento','Cond.de Pago','Payment Term','SE4'} )
aAdd( aSXB, {'SE4','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SE4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#A360MAN("SE4",,3)#A360MAN("SE4",SE4->(RECNO()),2)'} )
aAdd( aSXB, {'SE4','4','01','01','Código','Codigo','Code','E4_CODIGO'} )
aAdd( aSXB, {'SE4','4','01','02','Condição','Condicion','Status','E4_DESCRI'} )
aAdd( aSXB, {'SE4','4','01','03','Tipo','Tipo','Type','E4_TIPO'} )
aAdd( aSXB, {'SE4','5','01','','','','','SE4->E4_CODIGO'} )
aAdd( aSXB, {'SED','1','01','DB','Natureza','Modalidad','Class','SED'} )
aAdd( aSXB, {'SED','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SED','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SED','4','01','01','Código','Codigo','Code','ED_CODIGO'} )
aAdd( aSXB, {'SED','4','01','02','Descrição','Descripcion','Description','ED_DESCRIC'} )
aAdd( aSXB, {'SED','5','01','','','','','SED->ED_CODIGO'} )
aAdd( aSXB, {'SED','6','01','','','','','SED->ED_TIPO $ " /2"'} )
aAdd( aSXB, {'SRJ','1','01','DB','Função','Funcion','Role','SRJ'} )
aAdd( aSXB, {'SRJ','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SRJ','2','02','03','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'SRJ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SRJ','4','01','01','Código Função','Codigo Funcion','Role Code','SRJ->RJ_FUNCAO'} )
aAdd( aSXB, {'SRJ','4','01','02','Descrição Função','Descripcion Funcion','Role Description','SRJ->RJ_DESC'} )
aAdd( aSXB, {'SRJ','4','02','03','Descrição Função','Descripcion Funcion','Role Description','SRJ->RJ_DESC'} )
aAdd( aSXB, {'SRJ','4','02','04','Código Função','Codigo Funcion','Role Code','SRJ->RJ_FUNCAO'} )
aAdd( aSXB, {'SRJ','5','01','','','','','SRJ->RJ_FUNCAO'} )
aAdd( aSXB, {'SU5NTA','1','01','RE','Advg do Corresponden','Abogado Correspond.','Correspondent Lawyer','SU5'} )
aAdd( aSXB, {'SU5NTA','2','01','01','','','',"JA106F3SU5('NTAMASTER', 'NTA_CAJURI')"} )
aAdd( aSXB, {'SU5NTA','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SX5JU','1','01','DB','Tabelas JU','Tablas JU','JU Tables','SX5'} )
aAdd( aSXB, {'SX5JU','2','01','01','Tabela + Chave','Tabla + Clave','Table + Key',''} )
aAdd( aSXB, {'SX5JU','4','01','01','Tabela','Tabla','Table','X5_TABELA'} )
aAdd( aSXB, {'SX5JU','4','01','02','Chave','Clave','Key','X5_CHAVE'} )
aAdd( aSXB, {'SX5JU','4','01','03','Descrição','Descripcion','Description','X5_DESCRI'} )
aAdd( aSXB, {'SX5JU','5','01','','','','','SX5->X5_CHAVE'} )
aAdd( aSXB, {'SX5JU','6','01','','','','','X5_TABELA == "JU"'} )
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

aAdd( aSX9, {'NT0','001','NT5','NT0_COD','NT5_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','002','NTK','NT0_COD','NTK_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','003','NVN','NT0_COD','NVN_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','004','NVV','NT0_COD','NVV_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','005','NTI','NT0_COD','NTI_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','006','NTJ','NT0_COD','NTJ_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','007','NTW','NT0_COD','NTW_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','008','NUT','NT0_COD','NUT_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','009','NT1','NT0_COD','NT1_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','010','NXP','NT0_COD','NXP_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','011','NW3','NT0_COD','NW3_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','012','NXB','NT0_COD','NXB_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','013','NX8','NT0_COD','NX8_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','014','NTR','NT0_COD','NTR_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','015','NW1','NT0_COD','NW1_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','001','NTF','NT9_COD','NTF_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','002','NT2','NT9_COD','NT2_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','003','NSY','NT9_COD','NSY_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NTA','001','NTE','NTA_COD','NTE_CFLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NTA','002','NTF','NTA_COD','NTF_CFLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NTB','001','NT9','NTB_COD','NT9_CLOCTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NTM','001','NUR','NTM_COD','NUR_CGRUPO','S','1','1','','','S'} )
aAdd( aSX9, {'NTM','002','NTM','NTM_COD','NTM_CGPAI','S','1','N','','S','S'} )
aAdd( aSX9, {'NTM','003','NTL','NTM_COD','NTL_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NTQ','001','NRX','NTQ_CEMP','NRX_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NTV','001','NTU','NTV_CTAB+NTV_COD','NTU_CTAB+NTU_CHIST','S','1','N','','S','S'} )
aAdd( aSX9, {'NTV','002','NTT','NTV_CTAB+NTV_COD','NTT_CTAB+NTT_CHIST','S','1','N','','S','S'} )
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
aAdd( aHlpPor, 'Descrição da filial de Contratos' )

PutHelp( "PNT0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do contrato' )

PutHelp( "PNT0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do contrato' )

PutHelp( "PNT0_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Grupo de Clientes' )

PutHelp( "PNT0_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Grupo Clientes' )

PutHelp( "PNT0_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNT0_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da loja' )

PutHelp( "PNT0_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome cliente' )

PutHelp( "PNT0_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNT0_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do revisor' )

PutHelp( "PNT0_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do revisor' )

PutHelp( "PNT0_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição doCodigo da moeda' )

PutHelp( "PNT0_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simblolo da moeda' )

PutHelp( "PNT0_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod escritorio a faturar' )

PutHelp( "PNT0_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do escritorio a faturar' )

PutHelp( "PNT0_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod tipo de relatorio' )

PutHelp( "PNT0_CRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de relatorio' )

PutHelp( "PNT0_DRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código do Idioma da' )
aAdd( aHlpPor, 'Pré-Fatura' )

PutHelp( "PNT0_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do idioma da Pré-Fatura' )

PutHelp( "PNT0_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data criacao do contrato' )

PutHelp( "PNT0_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario de inclusao' )

PutHelp( "PNT0_USRINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_USRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cód tipo de honorários' )

PutHelp( "PNT0_CTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de honorarios' )

PutHelp( "PNT0_DTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cobrar despesas' )

PutHelp( "PNT0_DESPES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DESPES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cobrar servicos tabelados' )

PutHelp( "PNT0_SERTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_SERTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Enc cobranca honorarios' )

PutHelp( "PNT0_ENCH  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_ENCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Enc cobranca despesas' )

PutHelp( "PNT0_ENCD  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_ENCD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Enc cobranca tabelados' )

PutHelp( "PNT0_ENCT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_ENCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contrato' )

PutHelp( "PNT0_CONTR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao do contrato' )

PutHelp( "PNT0_SIT   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_SIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contrato revisado?' )

PutHelp( "PNT0_REV   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_REV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda do valor limite' )

PutHelp( "PNT0_CMOELI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CMOELI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc moeda valor limite' )

PutHelp( "PNT0_DMOELI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DMOELI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor limite' )

PutHelp( "PNT0_VLRLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_VLRLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Saldo inicial vlr limite' )

PutHelp( "PNT0_SALDOI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_SALDOI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Disponivel' )

PutHelp( "PNT0_DISPON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DISPON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor limite por fatura' )

PutHelp( "PNT0_VLRLIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_VLRLIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data base do contrato' )

PutHelp( "PNT0_DTBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda do fixo' )

PutHelp( "PNT0_CMOEF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CMOEF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc moeda do fixo' )

PutHelp( "PNT0_DMOEF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DMOEF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor base do contrato' )

PutHelp( "PNT0_VLRBAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_VLRBAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Periodicidade do cob fixo' )

PutHelp( "PNT0_PERFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PERFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Periodicidade cob exced' )

PutHelp( "PNT0_PEREX ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PEREX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de cob excedente' )

PutHelp( "PNT0_TPCEXC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TPCEXC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Limite tipo exc por H' )

PutHelp( "PNT0_LIMEXH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_LIMEXH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de % desc tipo exced valor' )

PutHelp( "PNT0_PERCD ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PERCD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Parcelas fixas?' )

PutHelp( "PNT0_PARFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PARFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cobrar no fim do Caso' )

PutHelp( "PNT0_FINAJU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_FINAJU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Fixo e excedente juntos?' )

PutHelp( "PNT0_FIXEXC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_FIXEXC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de faturamento faixa' )

PutHelp( "PNT0_TPFX  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TPFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Desccrição de Calc faturamento faixa' )

PutHelp( "PNT0_CALFX ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CALFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Faixa caso enc mes' )

PutHelp( "PNT0_FXENCM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_FXENCM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Faixa Casos abertos mes' )

PutHelp( "PNT0_FXABM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_FXABM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Copia Fatura' )

PutHelp( "PNT0_COPFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_COPFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Percercentual de desconto Linear.' )

PutHelp( "PNT0_DESPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DESPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do percentual de desconto' )

PutHelp( "PNT0_TPERCD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TPERCD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de 1ª dt referencia inicial' )

PutHelp( "PNT0_DTREFI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTREFI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de 1ª dt referencia Final' )

PutHelp( "PNT0_DTREFF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTREFF" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor das quantidade de parcelas' )

PutHelp( "PNT0_QTPARC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_QTPARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data 1º vencimento parc' )

PutHelp( "PNT0_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Dia Maximo Emissao Fatura' )

PutHelp( "PNT0_DIAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DIAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Discrimina casos na fatur' )

PutHelp( "PNT0_DISCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DISCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo de Faturamento' )

PutHelp( "PNT0_TITFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TITFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data encerramento' )

PutHelp( "PNT0_DTENC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ativo?' )

PutHelp( "PNT0_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de Diviscao Vinculo' )

PutHelp( "PNT0_TPVDIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TPVDIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor da Divisao' )

PutHelp( "PNT0_VALDIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_VALDIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de Correcao' )

PutHelp( "PNT0_TPCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_TPCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Periodicidade correcao' )

PutHelp( "PNT0_PERCOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PERCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do indice' )

PutHelp( "PNT0_CINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do indice' )

PutHelp( "PNT0_DINDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DINDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao' )

PutHelp( "PNT0_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Parcelar?' )

PutHelp( "PNT0_PARCE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_PARCE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da Parcela' )

PutHelp( "PNT0_DESPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DESPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Fixo Limite?' )

PutHelp( "PNT0_CFXCVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CFXCVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição das Parcelas' )

PutHelp( "PNT0_DECPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DECPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Serv. Tabelado Limite?' )

PutHelp( "PNT0_CTBCVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CTBCVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Fat Adicional Limite?' )

PutHelp( "PNT0_CFACVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CFACVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Exito Limite?' )

PutHelp( "PNT0_CEXCVL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CEXCVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de fatura.' )

PutHelp( "PNT0_CTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_CTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de fatura.' )

PutHelp( "PNT0_DTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT0_DTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Marcar' )

PutHelp( "PNT1_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNT1_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do contrato' )

PutHelp( "PNT1_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNT1_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código da Loja' )

PutHelp( "PNT1_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNT1_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Sequencia das Parcelas' )

PutHelp( "PNT1_SEQUEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_SEQUEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero da Parcela' )

PutHelp( "PNT1_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Tipo de Honorarios' )

PutHelp( "PNT1_CTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Tipo Honorarios' )

PutHelp( "PNT1_DTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Referencia Inicial' )

PutHelp( "PNT1_DATAIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DATAIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Referencia Final' )

PutHelp( "PNT1_DATAFI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DATAFI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Base' )

PutHelp( "PNT1_VALORB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_VALORB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Atualizado' )

PutHelp( "PNT1_VALORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_VALORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Atualizacao' )

PutHelp( "PNT1_DATAAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DATAAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Vencimento' )

PutHelp( "PNT1_DATAVE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DATAVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao' )

PutHelp( "PNT1_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao de Faturamento' )

PutHelp( "PNT1_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Tipo de Fatura' )

PutHelp( "PNT1_CTPFTU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CTPFTU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Tipo de Fatura' )

PutHelp( "PNT1_DTPFTU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DTPFTU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Pre-Fatura' )

PutHelp( "PNT1_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Maxima Data Emissao' )

PutHelp( "PNT1_DTAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DTAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Marca Ok' )

PutHelp( "PNT1_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod moeda fatura' )

PutHelp( "PNT1_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo moeda fatura' )

PutHelp( "PNT1_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao 1' )

PutHelp( "PNT1_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cotacao 2' )

PutHelp( "PNT1_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT1_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Assunto Juridico' )

PutHelp( "PNT2_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNT2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Tipo' )

PutHelp( "PNT2_CTPGAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CTPGAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo' )

PutHelp( "PNT2_DTPGAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTPGAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo forma de correcao' )

PutHelp( "PNT2_CCOMON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CCOMON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao forma correcao' )

PutHelp( "PNT2_DCOMON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DCOMON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Movimentacao' )

PutHelp( "PNT2_MOVFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_MOVFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data' )

PutHelp( "PNT2_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNT2_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo da Moeda' )

PutHelp( "PNT2_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Data Ultima Atualizacao' )

PutHelp( "PNT2_DTULAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTULAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da Multa.' )

PutHelp( "PNT2_DTMULT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTMULT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual de Multa' )

PutHelp( "PNT2_PERMUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_PERMUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Multa Atualizado' )

PutHelp( "PNT2_MULATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_MULATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor' )

PutHelp( "PNT2_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Atualizado' )

PutHelp( "PNT2_VLRATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_VLRATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Financeiro' )

PutHelp( "PNT2_DTFIN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Prazo' )

PutHelp( "PNT2_PRAZO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_PRAZO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Vencimento' )

PutHelp( "PNT2_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Envolvido' )

PutHelp( "PNT2_CENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Envolvido' )

PutHelp( "PNT2_DENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Garantia' )

PutHelp( "PNT2_CGARAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CGARAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Valor Cpmf' )

PutHelp( "PNT2_CPMF  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CPMF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Juros' )

PutHelp( "PNT2_JUROS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_JUROS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor do Imposto' )

PutHelp( "PNT2_IR    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_IR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tarifa Bancaria' )

PutHelp( "PNT2_TEFBAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_TEFBAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Credito' )

PutHelp( "PNT2_CREDIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CREDIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Debito' )

PutHelp( "PNT2_DEBITO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DEBITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Garantia Atual' )

PutHelp( "PNT2_SGARA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_SGARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Alvara' )

PutHelp( "PNT2_SAL   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_SAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Alvara Liquido' )

PutHelp( "PNT2_SALLIQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_SALLIQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Juizo' )

PutHelp( "PNT2_SJUIZ ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_SJUIZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Juizo Atual' )

PutHelp( "PNT2_SJUIZA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_SJUIZA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao' )

PutHelp( "PNT2_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente' )

PutHelp( "PNT2_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja' )

PutHelp( "PNT2_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Razao Social' )

PutHelp( "PNT2_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Caso' )

PutHelp( "PNT2_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNT2_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Ativo Principal' )

PutHelp( "PNT2_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Passivo Principal' )

PutHelp( "PNT2_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNT2_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNT2_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Distribuicao' )

PutHelp( "PNT2_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da correção da garantia.' )

PutHelp( "PNT2_VCPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_VCPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Juros da garantia.' )

PutHelp( "PNT2_VJPROV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_VJPROV" )

aHlpPor := {}
aAdd( aHlpPor, 'Data dos juros.' )

PutHelp( "PNT2_DTJURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DTJURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo a ser usado no título a pagar' )

PutHelp( "PNT2_PREFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_PREFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código da natureza para geração' )
aAdd( aHlpPor, 'do título.' )

PutHelp( "PNT2_CNATUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CNATUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo do título.' )

PutHelp( "PNT2_CTIPOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CTIPOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do fornecedor' )

PutHelp( "PNT2_CFORNT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CFORNT" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do fornecedor' )

PutHelp( "PNT2_LFORNT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_LFORNT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do fornecedor' )

PutHelp( "PNT2_NOMEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_NOMEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Banco' )

PutHelp( "PNT2_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Agencia' )

PutHelp( "PNT2_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Conta' )

PutHelp( "PNT2_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Banco' )

PutHelp( "PNT2_DBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome da Agencia' )

PutHelp( "PNT2_DAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_DAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Marca OK' )

PutHelp( "PNT2_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT2_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNT3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Assunto Juridico' )

PutHelp( "PNT3_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNT3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo' )

PutHelp( "PNT3_CTPDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CTPDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo' )

PutHelp( "PNT3_DTPDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DTPDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data' )

PutHelp( "PNT3_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Moeda' )

PutHelp( "PNT3_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo da Moeda' )

PutHelp( "PNT3_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor' )

PutHelp( "PNT3_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Financeiro' )

PutHelp( "PNT3_DTFIN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DTFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Saldo' )

PutHelp( "PNT3_SALDO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_SALDO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao' )

PutHelp( "PNT3_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cliente' )

PutHelp( "PNT3_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Loja' )

PutHelp( "PNT3_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Razao Social' )

PutHelp( "PNT3_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero do Caso' )

PutHelp( "PNT3_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Caso' )

PutHelp( "PNT3_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Polo Ativo Principal' )

PutHelp( "PNT3_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Polo Passivo Principal' )

PutHelp( "PNT3_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao do Processo' )

PutHelp( "PNT3_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero do Processo' )

PutHelp( "PNT3_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de Distribuicao' )

PutHelp( "PNT3_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo a ser usado na geração do titulo' )
aAdd( aHlpPor, 'a pagar quando não é usado controle de' )
aAdd( aHlpPor, 'alçada' )

PutHelp( "PNT3_PREFIX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_PREFIX" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da natureza de operação.' )

PutHelp( "PNT3_CNATUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CNATUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do tipo de titulo' )

PutHelp( "PNT3_CTIPOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CTIPOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do fornecedor' )

PutHelp( "PNT3_CFORNT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CFORNT" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do fornecedor' )

PutHelp( "PNT3_LFORNT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_LFORNT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do fornecedor' )

PutHelp( "PNT3_NOMEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_NOMEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da condição de pagamento.' )

PutHelp( "PNT3_CONDPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_CONDPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Produto' )

PutHelp( "PNT3_PRODUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT3_PRODUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Andamento' )

PutHelp( "PNT4_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNT4_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Andamento' )

PutHelp( "PNT4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fase Processual' )

PutHelp( "PNT4_FASEPR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_FASEPR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Resumo do Andamento' )

PutHelp( "PNT4_RESUMO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_RESUMO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Andamento' )

PutHelp( "PNT4_DTANDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DTANDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Aparece Para Cliente?' )

PutHelp( "PNT4_PCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_PCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fase Processual' )

PutHelp( "PNT4_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Fase Processual' )

PutHelp( "PNT4_DFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Ato Processual' )

PutHelp( "PNT4_CATO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Ato Processual' )

PutHelp( "PNT4_DATO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Perito' )

PutHelp( "PNT4_CPERIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CPERIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Perito' )

PutHelp( "PNT4_DPERIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DPERIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Especialidade do Perito' )

PutHelp( "PNT4_DPERES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DPERES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Assistente' )

PutHelp( "PNT4_CASSIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CASSIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Assistente' )

PutHelp( "PNT4_DASSIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DASSIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Especialidade Assistente' )

PutHelp( "PNT4_DASTES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DASTES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juiz Relator' )

PutHelp( "PNT4_CJZREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CJZREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Juiz Relator' )

PutHelp( "PNT4_DJZREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DJZREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juiz Revisor' )

PutHelp( "PNT4_CJZREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CJZREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Juiz Revisor' )

PutHelp( "PNT4_DJZREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DJZREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juiz Vogal' )

PutHelp( "PNT4_CJZVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CJZVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Juiz Vogal' )

PutHelp( "PNT4_DJZVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DJZVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Importado Xml' )

PutHelp( "PNT4_IMPXML", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_IMPXML" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do E-mail Enviado' )

PutHelp( "PNT4_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Inclusao' )

PutHelp( "PNT4_DTINCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DTINCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario de Inclusao' )

PutHelp( "PNT4_USUINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_USUINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Ultima Alteracao' )

PutHelp( "PNT4_DTALTE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DTALTE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario da última Alteração' )

PutHelp( "PNT4_USUALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_USUALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNT4_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja' )

PutHelp( "PNT4_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Razao Social do Cliente' )

PutHelp( "PNT4_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Caso' )

PutHelp( "PNT4_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNT4_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição no Polo Ativo Principal' )

PutHelp( "PNT4_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Passivo Principal' )

PutHelp( "PNT4_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao do Processo' )

PutHelp( "PNT4_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do  Processo' )

PutHelp( "PNT4_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Distribuicao' )

PutHelp( "PNT4_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do follow-up originado pelo' )
aAdd( aHlpPor, 'andamento' )

PutHelp( "PNT4_CFWLP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_CFWLP" )

aHlpPor := {}
aAdd( aHlpPor, 'Data para ordenacao decrescente' )

PutHelp( "PNT4_DTDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_DTDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica os dados do registro' )

PutHelp( "PNT4_REGIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_REGIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Usado na configuração de envio de' )
aAdd( aHlpPor, 'e-mails referente a andamentos' )

PutHelp( "PNT4_FLAG01", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT4_FLAG01" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Sequencial' )

PutHelp( "PNT5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNT5_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Idioma' )

PutHelp( "PNT5_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Idioma' )

PutHelp( "PNT5_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo' )

PutHelp( "PNT5_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Revisado' )

PutHelp( "PNT5_REV   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT5_REV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Sequencial' )

PutHelp( "PNT7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNT7_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Loja' )

PutHelp( "PNT7_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNT7_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Idioma' )

PutHelp( "PNT7_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Idioma' )

PutHelp( "PNT7_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo' )

PutHelp( "PNT7_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Revisado' )

PutHelp( "PNT7_REV   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT7_REV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNT8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cabecalho' )

PutHelp( "PNT8_CODCAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT8_CODCAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do item' )

PutHelp( "PNT8_CODITE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT8_CODITE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Campo' )

PutHelp( "PNT8_TITULO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT8_TITULO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Campo' )

PutHelp( "PNT8_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT8_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNT9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNT9_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNT9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente' )

PutHelp( "PNT9_TIPOCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TIPOCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o envolvido é fornecedor ou' )
aAdd( aHlpPor, 'não' )

PutHelp( "PNT9_TFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Principal' )

PutHelp( "PNT9_PRINCI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_PRINCI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo do Envolvido' )

PutHelp( "PNT9_TIPOEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TIPOEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Isento de Anuidade' )

PutHelp( "PNT9_ISENTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_ISENTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Tipo Envolvimento' )

PutHelp( "PNT9_CTPENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CTPENV" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do  Tipo Envolvimento' )

PutHelp( "PNT9_DTPENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTPENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNT9_CEMPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CEMPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja' )

PutHelp( "PNT9_LOJACL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_LOJACL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Envolvido' )

PutHelp( "PNT9_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do fornecedor como' )
aAdd( aHlpPor, 'envolvido do contrato' )

PutHelp( "PNT9_CFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar a loja do fornecedor como' )
aAdd( aHlpPor, 'envolvido do contrato' )

PutHelp( "PNT9_LFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_LFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo Pessoa' )

PutHelp( "PNT9_TIPOP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TIPOP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cnpj/Cpf do Envolvido' )

PutHelp( "PNT9_CGC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CGC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Responde Valor Envolvido' )

PutHelp( "PNT9_RESP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_RESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Nascimento' )

PutHelp( "PNT9_DTNASC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTNASC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Admissao' )

PutHelp( "PNT9_DTADM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTADM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Demissao' )

PutHelp( "PNT9_DTDEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTDEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Adv Part Contraria' )

PutHelp( "PNT9_CADVPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Adv Part Contraria' )

PutHelp( "PNT9_DADVPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero Da Apolice' )

PutHelp( "PNT9_NUMAP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_NUMAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do DDD do telefone do' )
aAdd( aHlpPor, 'envolvido' )

PutHelp( "PNT9_DDD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DDD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Telefone' )

PutHelp( "PNT9_TELEFO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TELEFO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do E-mail Envia' )

PutHelp( "PNT9_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cart. Profis. Envolvido' )

PutHelp( "PNT9_CTPS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CTPS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Serie Cart. Profissional' )

PutHelp( "PNT9_SERIE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_SERIE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero PIS' )

PutHelp( "PNT9_PIS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_PIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Ultimo Salario' )

PutHelp( "PNT9_VLRUSA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_VLRUSA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cargo Func' )

PutHelp( "PNT9_CCRGDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CCRGDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Cargo Func' )

PutHelp( "PNT9_DCRGDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DCRGDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Funcao Func' )

PutHelp( "PNT9_CFUNDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CFUNDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Da Funcao Func' )

PutHelp( "PNT9_DFUNDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DFUNDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Local de Trabalho Fun' )

PutHelp( "PNT9_CLTDP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CLTDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Local Trabalho Func' )

PutHelp( "PNT9_DLTDP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DLTDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Observacao' )

PutHelp( "PNT9_OBSERV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_OBSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cargo Cliente' )

PutHelp( "PNT9_CCGECL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CCGECL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Cargo Client' )

PutHelp( "PNT9_DCGECL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DCGECL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Funcao Cliente' )

PutHelp( "PNT9_CFUNCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CFUNCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Da Funcao Clien' )

PutHelp( "PNT9_DFUNCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DFUNCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Local de Trabalho Cli' )

PutHelp( "PNT9_CLOCTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CLOCTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Local de Trabalho Cl' )

PutHelp( "PNT9_DLOCTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DLOCTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do DDD do telefone do' )
aAdd( aHlpPor, 'cliente' )

PutHelp( "PNT9_DDDCLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DDDCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Telefone do Cliente' )

PutHelp( "PNT9_TELECL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_TELECL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Endereco do Cliente' )

PutHelp( "PNT9_ENDECL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_ENDECL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do E-mail Cliente' )

PutHelp( "PNT9_EMAICL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_EMAICL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo para exportação personalizada,' )
aAdd( aHlpPor, 'para que os nomes do envolvidos sejam' )
aAdd( aHlpPor, 'concatenados.' )

PutHelp( "PNT9_CNOMEA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CNOMEA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo para exportação personalizada,' )
aAdd( aHlpPor, 'para que os nomes do envolvidos sejam' )
aAdd( aHlpPor, 'concatenados.' )

PutHelp( "PNT9_CNOMEP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CNOMEP" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data de saída que não pode ser' )
aAdd( aHlpPor, 'inferior a data de entrada' )

PutHelp( "PNT9_DTSAID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTSAID" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Conc. Terceiro Int.' )

PutHelp( "PNT9_CNOMET", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CNOMET" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do RG do envolvido' )

PutHelp( "PNT9_RG    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_RG" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número da inscrição estadual' )

PutHelp( "PNT9_INSCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_INSCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número da Inscrição Municipal' )

PutHelp( "PNT9_INSCRM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_INSCRM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o Número de Identificação do' )
aAdd( aHlpPor, 'Registro de Empresas na Junta Comercial' )

PutHelp( "PNT9_NIRE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_NIRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código da nacionalidade' )

PutHelp( "PNT9_CNACIO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CNACIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da nacionalidade' )

PutHelp( "PNT9_DNACIO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DNACIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do estado civil' )

PutHelp( "PNT9_CESTCV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CESTCV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do estado civil' )

PutHelp( "PNT9_DESTCV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DESTCV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da negociação' )

PutHelp( "PNT9_CNEGOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CNEGOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da negociação' )

PutHelp( "PNT9_DNEGOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DNEGOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data' )

PutHelp( "PNT9_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda' )

PutHelp( "PNT9_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda' )

PutHelp( "PNT9_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o preço' )

PutHelp( "PNT9_PRECO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_PRECO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a quantidade de parcelas' )

PutHelp( "PNT9_QTPARC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_QTPARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data de entrada que não pode' )
aAdd( aHlpPor, 'ser inferior a data de constituição da' )
aAdd( aHlpPor, 'aba de detalhe do processo' )

PutHelp( "PNT9_DTENTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DTENTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código da situação' )

PutHelp( "PNT9_CSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_CSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da situação' )

PutHelp( "PNT9_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o percentual de ações e quotas do' )
aAdd( aHlpPor, 'envolvido' )

PutHelp( "PNT9_PERCAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NT9_PERCAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNTA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Assunto Juridico' )

PutHelp( "PNTA_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Follow-up' )

PutHelp( "PNTA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de Follow-up' )

PutHelp( "PNTA_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr Tipo de Follow-up' )

PutHelp( "PNTA_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Reagendado?' )

PutHelp( "PNTA_REAGEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_REAGEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Original' )

PutHelp( "PNTA_DTORIG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTORIG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data do Follow-up' )

PutHelp( "PNTA_DTFLWP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTFLWP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora do Follow-up' )

PutHelp( "PNTA_HORA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_HORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Duracao do Follow-up' )

PutHelp( "PNTA_DURACA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DURACA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Preposto Follow-up' )

PutHelp( "PNTA_CPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr Preposto Follow-up' )

PutHelp( "PNTA_DPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Advogado' )

PutHelp( "PNTA_CADVCR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CADVCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Advogado' )

PutHelp( "PNTA_DADVCR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DADVCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Resultado Follow-up' )

PutHelp( "PNTA_CRESUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CRESUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Resultado Follow-up' )

PutHelp( "PNTA_DRESUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DRESUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod do Ato Processual' )

PutHelp( "PNTA_CATO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr do Ato Processual' )

PutHelp( "PNTA_DATO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Da Fase Processual' )

PutHelp( "PNTA_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr Da Fase Processual' )

PutHelp( "PNTA_DFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Follow-up' )

PutHelp( "PNTA_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Inclusao Follow-up' )

PutHelp( "PNTA_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Inclus Follow-up' )

PutHelp( "PNTA_USUINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_USUINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Dt Ult Alter Follow-up' )

PutHelp( "PNTA_DTALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição deUsuario Alt Follow-up' )

PutHelp( "PNTA_USUALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_USUALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Conclus Follow-up' )

PutHelp( "PNTA_USUCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_USUCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Conclusao Follow-up' )

PutHelp( "PNTA_DTCON ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Follow-up Pai' )

PutHelp( "PNTA_CFLWPP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CFLWPP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNTA_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Loja' )

PutHelp( "PNTA_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Razao Social do cliente' )

PutHelp( "PNTA_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Num Caso do Processo' )

PutHelp( "PNTA_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Caso' )

PutHelp( "PNTA_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Polo Ativo Principal' )

PutHelp( "PNTA_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Polo Passivo Principal' )

PutHelp( "PNTA_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situacao do Processo' )

PutHelp( "PNTA_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Num Processo' )

PutHelp( "PNTA_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Distrib' )

PutHelp( "PNTA_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Flag mail 1' )

PutHelp( "PNTA_FLAG01", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_FLAG01" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do andamento originado pelo' )
aAdd( aHlpPor, 'follow-up' )

PutHelp( "PNTA_CANDAM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTA_CANDAM" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNTB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código local de trabalho' )

PutHelp( "PNTB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição local trabalho' )

PutHelp( "PNTB_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTB_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente do local de Trabalho.' )

PutHelp( "PNTB_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTB_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do local de trabalho.' )

PutHelp( "PNTB_LOJACL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTB_LOJACL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNTC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNTC_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod. Ass Jur' )

PutHelp( "PNTC_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero do Processo' )

PutHelp( "PNTC_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Instancia' )

PutHelp( "PNTC_INSTAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_INSTAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Correspondente' )

PutHelp( "PNTC_CCORES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_CCORES" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição de Loja Correspondente' )

PutHelp( "PNTC_LCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_LCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Correspondente' )

PutHelp( "PNTC_DCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_DCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Motivo' )

PutHelp( "PNTC_MOTIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTC_MOTIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Juiz' )

PutHelp( "PNTD_CODJUI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_CODJUI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Comarca' )

PutHelp( "PNTD_CCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_CCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição da Comarca' )

PutHelp( "PNTD_DCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_DCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Loc. 2o. Nível' )

PutHelp( "PNTD_CFORO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_CFORO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Loc. 2o. Nível' )

PutHelp( "PNTD_DFORO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_DFORO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Loc. 3o. Nível' )

PutHelp( "PNTD_CVARA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_CVARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Loc. 3o. Nível' )

PutHelp( "PNTD_DVARA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTD_DVARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNTE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Follow-up' )

PutHelp( "PNTE_CFLWP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTE_CFLWP" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNTE_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTE_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Participante' )

PutHelp( "PNTE_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTE_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Participante' )

PutHelp( "PNTE_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTE_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNTF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Follow-up' )

PutHelp( "PNTF_CFLWP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CFLWP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Assunto Juridico' )

PutHelp( "PNTF_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Adv Credenciado' )

PutHelp( "PNTF_CADVCR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CADVCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Adv Credenciado' )

PutHelp( "PNTF_DADVCR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_DADVCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Envolvido' )

PutHelp( "PNTF_CENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Envolvido' )

PutHelp( "PNTF_DENVOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_DENVOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo do Envolvido' )

PutHelp( "PNTF_TIPOEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_TIPOEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Preposto Follow-up' )

PutHelp( "PNTF_CPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr Preposto Follow-up' )

PutHelp( "PNTF_DPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_DPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Resultado Particip' )

PutHelp( "PNTF_CRESPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_CRESPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descr Resultado Particip' )

PutHelp( "PNTF_DRESPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_DRESPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Compareceu?' )

PutHelp( "PNTF_COMPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_COMPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacoes' )

PutHelp( "PNTF_OBSERV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_OBSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Chegou Horario?' )

PutHelp( "PNTF_PONTUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_PONTUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Vestimenta Adequada?' )

PutHelp( "PNTF_VESTIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_VESTIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Telefone' )

PutHelp( "PNTF_TELEFO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_TELEFO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de E-mail' )

PutHelp( "PNTF_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTF_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Correspondente' )

PutHelp( "PNTG_CCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTG_CCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Loja do Correspondente' )

PutHelp( "PNTG_LCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTG_LCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Especialidade' )

PutHelp( "PNTG_CESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTG_CESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Especialidade' )

PutHelp( "PNTG_DESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTG_DESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Honorários' )

PutHelp( "PNTH_CTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_CTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Campo do Contrato' )

PutHelp( "PNTH_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNTH_DESCPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_DESCPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo' )

PutHelp( "PNTH_DESTIP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_DESTIP" )

aHlpPor := {}
aAdd( aHlpPor, 'Visível?' )

PutHelp( "PNTH_VISIV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_VISIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Obrigatório?' )

PutHelp( "PNTH_OBRIGA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_OBRIGA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Padrão' )

PutHelp( "PNTH_VLPAD ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_VLPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o campo aparecera na tela' )
aAdd( aHlpPor, 'principal ou em um botão' )
aAdd( aHlpPor, '0 = Tela Principal' )

PutHelp( "PNTH_BOTAO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_BOTAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Opções Disponíveis' )

PutHelp( "PNTH_DESCBX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTH_DESCBX" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNTI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Contrato' )

PutHelp( "PNTI_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Contrato' )

PutHelp( "PNTI_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Número da parcela' )

PutHelp( "PNTI_PARCEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_PARCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de dias considerada para' )
aAdd( aHlpPor, 'sugestão do vencimento das parcelas' )

PutHelp( "PNTI_DIAS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_DIAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual do Valor de Honorários da' )
aAdd( aHlpPor, 'Fatura. A soma das parcelas do' )
aAdd( aHlpPor, 'Cliente/Caso deve ser 100%' )

PutHelp( "PNTI_PERCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTI_PERCEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNTJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNTJ_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTJ_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Tipo de Ativ' )

PutHelp( "PNTJ_CTPATV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTJ_CTPATV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Tipo de Ativ' )

PutHelp( "PNTJ_DTPATV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTJ_DTPATV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de NTK' )

PutHelp( "PNTK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNTK_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTK_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo Codigo do Tipo de' )
aAdd( aHlpPor, 'despesa' )

PutHelp( "PNTK_CTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTK_CTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Tipo de desp' )

PutHelp( "PNTK_DTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTK_DTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNTL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNTL_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo' )

PutHelp( "PNTL_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo' )

PutHelp( "PNTL_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CGRUPO' )

PutHelp( "PNTL_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo.' )

PutHelp( "PNTL_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTL_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Grupos TS X' )
aAdd( aHlpPor, 'Participante' )

PutHelp( "PNTM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código' )

PutHelp( "PNTM_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Grupo Pai' )

PutHelp( "PNTM_CGPAI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_CGPAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNTM_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação' )

PutHelp( "PNTM_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Visão Horizontal' )

PutHelp( "PNTM_VISAOH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_VISAOH" )

aHlpPor := {}
aAdd( aHlpPor, 'Permissão Para Subniveis' )

PutHelp( "PNTM_PERMIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_PERMIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Permissao' )

PutHelp( "PNTM_DPERM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTM_DPERM" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial' )

PutHelp( "PNTN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código seqüêncial do bloqueio de moeda' )

PutHelp( "PNTN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório que terá a moeda' )
aAdd( aHlpPor, 'bloqueada' )

PutHelp( "PNTN_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Escritório' )

PutHelp( "PNTN_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Moeda que o escritório não' )
aAdd( aHlpPor, 'poderá emitir fatura' )

PutHelp( "PNTN_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda que o escritório não' )
aAdd( aHlpPor, 'poderá emitir fatura' )

PutHelp( "PNTN_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTN_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNTO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNTO_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CPART' )

PutHelp( "PNTO_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DPART' )

PutHelp( "PNTO_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisado' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNTO_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CPART2' )

PutHelp( "PNTO_CPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_CPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo DPART2' )

PutHelp( "PNTO_DPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_DPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo Permissão' )

PutHelp( "PNTO_PERMIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_PERMIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Permissao' )

PutHelp( "PNTO_DPERM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTO_DPERM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de  Localidade Esc' )
aAdd( aHlpPor, 'p/ Cliente' )

PutHelp( "PNTP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da localidade' )

PutHelp( "PNTP_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Localidade' )

PutHelp( "PNTP_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Quilometragem para o destino' )

PutHelp( "PNTP_KM    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_KM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente que será possível' )
aAdd( aHlpPor, 'utilizar a localidade' )

PutHelp( "PNTP_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód da Loja do cliente que será possível' )
aAdd( aHlpPor, 'utilizar a localidade' )

PutHelp( "PNTP_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do cliente que será possível' )
aAdd( aHlpPor, 'utilizar a localidade' )

PutHelp( "PNTP_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTP_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Empresa de E-billing' )

PutHelp( "PNTQ_CEMP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTQ_CEMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório na Empresa de' )
aAdd( aHlpPor, 'E-billing' )

PutHelp( "PNTQ_CODIGO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTQ_CODIGO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do escritório do Jurídico' )

PutHelp( "PNTQ_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTQ_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do escritório no Protheus' )

PutHelp( "PNTQ_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTQ_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNTR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Sequencial' )

PutHelp( "PNTR_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNTR_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Inicial' )

PutHelp( "PNTR_VLINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_VLINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Final' )

PutHelp( "PNTR_VLFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_VLFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo do Valor' )

PutHelp( "PNTR_TPVL  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_TPVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Utilizado' )

PutHelp( "PNTR_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Tabela de Honoraros' )

PutHelp( "PNTR_CTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_CTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Honorarios' )

PutHelp( "PNTR_DTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTR_DTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Hist . Valores' )
aAdd( aHlpPor, 'dos Serviços' )

PutHelp( "PNTS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tabela de Serviços' )

PutHelp( "PNTS_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do histórico' )

PutHelp( "PNTS_CHIST ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_CHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do histórico de valor para' )
aAdd( aHlpPor, 'serviços' )

PutHelp( "PNTS_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Serviço Tabelado' )

PutHelp( "PNTS_CSERV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_CSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Serviço Tabelado' )

PutHelp( "PNTS_DSERV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_DSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de Honorários' )

PutHelp( "PNTS_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade mínima de honorários' )

PutHelp( "PNTS_MAXSER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_MAXSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor adicional de honorários' )

PutHelp( "PNTS_ADISER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_ADISER" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda da taxa de serviço' )

PutHelp( "PNTS_MOEDAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_MOEDAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo da moeda da taxa do serviço' )

PutHelp( "PNTS_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da taxa de serviço' )

PutHelp( "PNTS_VALORT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_VALORT" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade mínima da taxa de serviço' )

PutHelp( "PNTS_MAXTAX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_MAXTAX" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor adicional da taxa de serviço' )

PutHelp( "PNTS_ADITAX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTS_ADITAX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód tabela de honorários' )

PutHelp( "PNTT_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do histórico' )

PutHelp( "PNTT_CHIST ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_CHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNTT_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla..' )

PutHelp( "PNTT_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNTT_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNTT_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria do participante' )

PutHelp( "PNTT_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria do participante' )

PutHelp( "PNTT_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Exceção do valor hora' )

PutHelp( "PNTT_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTT_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de honorários' )

PutHelp( "PNTU_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Histórico da tabela de' )
aAdd( aHlpPor, 'honorários' )

PutHelp( "PNTU_CHIST ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_CHIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNTU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria do participante' )

PutHelp( "PNTU_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria do participante' )

PutHelp( "PNTU_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor hora da categoria' )

PutHelp( "PNTU_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTU_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNTV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNTV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês inicial' )

PutHelp( "PNTV_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês final' )

PutHelp( "PNTV_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód tabela honoráios' )

PutHelp( "PNTV_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçã da tabela de honorários' )

PutHelp( "PNTV_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda' )

PutHelp( "PNTV_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda' )

PutHelp( "PNTV_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTV_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNTW_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTW_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Tipo de Acao' )

PutHelp( "PNTW_CTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTW_CTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Tipo de Acao' )

PutHelp( "PNTW_DTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTW_DTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNTX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Participante' )

PutHelp( "PNTX_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTX_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de Ausencia' )

PutHelp( "PNTX_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTX_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Inicial Da Ausencia' )

PutHelp( "PNTX_DATAI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTX_DATAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Final Da Ausencia' )

PutHelp( "PNTX_DATAF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTX_DATAF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Legendas' )

PutHelp( "PNTY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela' )

PutHelp( "PNTY_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNTY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Função' )

PutHelp( "PNTY_FUNCAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_FUNCAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia das Legendas' )

PutHelp( "PNTY_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Regra' )

PutHelp( "PNTY_REGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_REGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cor' )

PutHelp( "PNTY_COR   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_COR" )

aHlpPor := {}
aAdd( aHlpPor, 'Legenda' )

PutHelp( "PNTY_LEGEND", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_LEGEND" )

aHlpPor := {}
aAdd( aHlpPor, 'Legenda em Ingles' )

PutHelp( "PNTY_LEGENG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_LEGENG" )

aHlpPor := {}
aAdd( aHlpPor, 'Legenda em Espanhol' )

PutHelp( "PNTY_LEGSPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_LEGSPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Proprietario' )

PutHelp( "PNTY_PROPRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTY_PROPRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Regras de Preenchimento' )

PutHelp( "PNTZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo que ao ser digitado liberará a' )
aAdd( aHlpPor, 'digitação do Campo Destino' )

PutHelp( "PNTZ_ORIGEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_ORIGEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Campo Origem' )

PutHelp( "PNTZ_DESORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_DESORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo que so podera ser digitado apos a' )
aAdd( aHlpPor, 'digitacao do campo de Origem' )

PutHelp( "PNTZ_DESTIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_DESTIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Campo Destino' )

PutHelp( "PNTZ_DESDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_DESDES" )

aHlpPor := {}
aAdd( aHlpPor, '1 Para Pre-validação 2 Para' )
aAdd( aHlpPor, 'Pos-validação 3 Para ambos' )

PutHelp( "PNTZ_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Se o nome da função estiver preenchido' )
aAdd( aHlpPor, 'esta regra só será válida para a função' )
aAdd( aHlpPor, 'informada. Se o nome da função estiver' )
aAdd( aHlpPor, 'em branco a regra será valida para todas' )
aAdd( aHlpPor, 'as rotinas.' )

PutHelp( "PNTZ_FUNCAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_FUNCAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Condição Para Ativar a Regra de' )
aAdd( aHlpPor, 'preenchimento, se for deixada em branco' )
aAdd( aHlpPor, 'se não ha uma condição especifica' )

PutHelp( "PNTZ_CONDIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_CONDIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela a qual o Campo origem pertence.' )
aAdd( aHlpPor, 'Criado com carater informativo e para' )
aAdd( aHlpPor, 'otimização de performance de querys' )

PutHelp( "PNTZ_TABORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_TABORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela a qual o Campo destino pertence.' )
aAdd( aHlpPor, 'Criado com carater informativo e para' )
aAdd( aHlpPor, 'otimização de performance de querys' )

PutHelp( "PNTZ_TABDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_TABDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Proprietario' )

PutHelp( "PNTZ_PROPRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NTZ_PROPRI" )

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
