#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TBICONN.CH'

// Posicoes Vetor aConver
#DEFINE ACNVTABBCS     1
#DEFINE ACNVOWNER      2
#DEFINE ACNVTABPRO     3
#DEFINE ACNVFONTE      4
#DEFINE ACNVOK         5
#DEFINE ACNVDESC       6
#DEFINE ACNVTABDETBCS  7
#DEFINE ACNVTABDETPRO  8
#DEFINE ACNVGERAFON    9
#DEFINE ACNVMODELO    10
#DEFINE ACNVDESENV    11
#DEFINE ACNVTEMPK     12
#DEFINE ACNVCONSULTA  13
#DEFINE ACNVDESCMENU  14


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ JurDic   บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina auxiliar para gerar dicionarios do SIGAJURI         บฑฑ
ฑฑบ          ณ a partir de tab. EXCEL ja importada para o banco           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function JURDIC()
Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   cDesc1   := 'Este rotina irแ gerar os dicionแrios para o SIGAJURI - PROTHEUS com base nos dados'
Local   cDesc2   := 'das tabelas e campos do SISJURI - BCS, atrav้s da importa็ใo de planilha EXCEL.'
Local   cDesc3   := ''
Local   cPerg    := 'JURDIC'
Local   aParam   := {}
Local   lOk      := .T.

Private Titulo   := 'CONVERSรO DE TABELAS SISJURI PARA PROTHEUS'

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

//aAdd( aButton, { 5, .T., { || Parametros( @aParam )     } } )
aAdd( aButton, { 1, .T., { || nOpc := 1, FechaBatch() } } )
aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

RpcSetType( 3 )
RpcSetEnv( '01', '01'  )

FormBatch( Titulo, aSay, aButton )

If nOpc == 1
	
	
	oObj := MsNewProcess():New( { || lOk := RunProc( aParam, oObj ) }, 'Processando', 'Gerando...', .F. )
	oObj:Activate()
	
	If lOk
		MsgInfo( 'Processamento terminado OK.', 'ATENวรO' )
		
	Else
		MsgStop( 'Processamento realizado com erros/advertencias.', 'ATENวรO' )
		
	EndIf
	
EndIf

RpcClearEnv()


Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Runproc  บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina auxiliar de processamento                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Runproc( aParam, oObj )
Local lRet       := .T.
Local cQuery     := ''
Local cTmp       := ''
Local cTmpTab    := ''
Local cTmpCpo    := ''
Local cTmpInd    := ''
Local cTmpRel    := ''
Local cTabBCS    := ''
Local cSeqFonte  := ''
Local cReserv    := ''
Local cUsado     := ''
Local cObrigat   := ''
Local cOwner     := ''
Local cAliasPro  := ''
Local cNomeTab   := ''
Local cCpoFilial := ''
Local cPrefCpo   := ''
Local lChavePK   := .F.
Local cDescTab   := ''
Local cOrdem     := ''
Local cTipo      := ''
Local cCampo     := ''
Local cBox       := ''
Local cValid     := ''
Local cArqInd    := ''
Local cCmd       := ''
Local cPlanilha  := ''
Local cMenu      := ''
Local cMensagem  := ''
Local cNomeUpd   := ''
Local nCt        := 0
Local nI         := 0
Local nJ         := 0
Local nK         := 0
Local nHdlPrw    := 0
Local nHdlCh     := 0
Local nPosAlias  := 0
Local nPosFil    := 0
Local nNovoTam   := 0
Local nNovoDec   := 0
Local aInd       := {}
Local aCpoFil    := {}
Local aChavePK   := {}
Local aHelp      := {}
Local aCampos    := {}
Local aSX        := {}
Local aAuxSX2    := {}
Local aAuxSX3    := {}
Local aAuxSIX    := {}
Local aConver    := {}
Local lGeraFonte := .T.
Local lModelo1   := .T.
Local lModelo3   := .F.
Local lOk        := .T.
Local lCmd       := .T.
Local lTela      := .T.
Local cDir       := '\geracao\'
Local cDirLogs   := '\geracao\log\'
Local cDirModelo := '\geracao\modelo\'
Local aAuxCpos   := {}
Local aCposAux   := {}
Local aDesenv    := {}
Local aSX9       := {}
Local cAnexo     := ''
Local cAux       := ''
Local cChave     := ''
Local cChvPro    := ''
Local cDesc      := ''
Local cFonAdvPL  := ''
Local cIdSX9     := ''
Local cIndAnt    := ''
Local cMsg       := ''
Local cRelacao   := ''
Local cTabPro    := ''
Local cTmpSIX    := ''
Local cTmpSX2    := ''
Local cTmpSX3    := ''
Local cTmpSX7    := ''
Local cTmpSX9    := ''
Local cTmpSXB    := ''
Local cUpdPrw    := ''
Local lAchouSX3  := .T.
Local lContinua  := .T.
Local lPK        := .T.
Local lTabOk     := {}
Local nPos       := 0

aAdd( aDesenv, { 'Ernani Forastieri'            , '<ernani@totvs.com.br>'         , 'EFS' } )
aAdd( aDesenv, { 'Clovis E. Teixeira dos Santos', '<clovis.teixeira@totvs.com.br>', 'CTS' } )
aAdd( aDesenv, { 'David Gon็alves Fernandes'    , '<david.fernandes@totvs.com.br>', 'DGF' } )
aAdd( aDesenv, { 'Fabio Crespo Arruda'          , '<fabio.arruda@totvs.com.br>'   , 'FCA' } )
aAdd( aDesenv, { 'Felipe Bonvicini Conti'       , '<felipe.conti@totvs.com.br>'   , 'FBC' } )
aAdd( aDesenv, { 'Juliana Iwayama Velho'        , '<juliana.velho@totvs.com.br>'  , 'JIV' } )
aAdd( aDesenv, { 'Raphael Zei Cartaxo Silva'    , '<raphael.zei@totvs.com.br>'    , 'RZS' } )
aAdd( aDesenv, { 'Ricardo Cardoso Ribeiro'      , '<ricardo.ribeiro@totvs.com.br>', 'RCR' } )
aAdd( aDesenv, { 'Romeu Calmon Braga Mendon็a'  , '<romeu.mendonca@totvs.com.br>' , 'RBM' } )
aAdd( aDesenv, { 'Ronaldo dos Santos'           , '<ronaldo.santos@totvs.com.br>' , 'RON' } )

CabLog()
AutoGrLog( 'Mensagens:' )

cPlanilha := SelArq()

If Empty( cPlanilha )
	MsgLog(  'Planilha de importa็ใo nใo selecionada.'  )
	Return .F.
EndIf

MakeDir( cDir       )
MakeDir( cDirLogs   )
MakeDir( cDirModelo )


//
// Garda dados de campo Filial
//
SX3->( dbSetOrder( 2 ) )
SX3->( dbSeek( 'A1_FILIAL ' )  )

aCpoFil := {}

For nI := 1 To SX3->( FCount() )
	aAdd( aCpoFil,  SX3->( FieldGet( nI ) ) )
Next

nPosAlias := SX3->( FieldPos( 'X3_ARQUIVO' ) )
nPosFil   := SX3->( FieldPos( 'X3_CAMPO'   ) )
nPosFolder:= SX3->( FieldPos( 'X3_FOLDER'  ) )
aCpoFil[nPosFolder] := ' '

oDbExterno := ClsDBAccess():New( 'MSSQL7/SIGAJURI', 'fst-ernani' )
oDbExterno:SetShowError( .T. )

If !oDbExterno:AbreConexao()
	MsgLog(  'Falha Conexใo com a base de integra็ใo.' + CRLF + 'Erro: ' + AllTrim( Str( oDbExterno:nHandle ) ) )
	Return .F.
EndIf


If MsgYesNo( 'Importar Planilha ?' )
	//
	// Aba no Excel Tabelas
	//
	cCmd := "DROP TABLE TABELAS"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	//If !lCmd
	//	MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Command: [' + cCmd + ']' )
	//Endif
	
	cCmd := "SELECT * INTO TABELAS FROM OPENDATASOURCE('Microsoft.Jet.OLEDB.4.0',"
	cCmd += "'Data Source=" + '"' + cPlanilha + '"' + ";Extended Properties=Excel 8.0')...[TABELAS$]"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ TABELAS ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	cCmd := "DELETE TABELAS WHERE TABLE_NAME  IS NULL "
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ TABELAS ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	
	//
	// Aba no Excel Campos
	//
	cCmd := "DROP TABLE CAMPOS"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	//If !lCmd
	//	MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Command: [' + cCmd + ']' )
	//Endif
	
	cCmd := "SELECT * INTO CAMPOS FROM OPENDATASOURCE('Microsoft.Jet.OLEDB.4.0',"
	cCmd +=  "'Data Source=" + '"' + cPlanilha + '"' + ";Extended Properties=Excel 8.0')...[CAMPOS$]"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ CAMPOS ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	cCmd := "DELETE CAMPOS  WHERE COLUMN_NAME IS NULL "
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ CAMPOS ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	
	//
	// Aba no Excel Indices
	//
	cCmd := "DROP TABLE INDICES"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	//If !lCmd
	//	MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Command: [' + cCmd + ']' )
	//Endif
	
	cCmd := "SELECT * INTO INDICES FROM OPENDATASOURCE('Microsoft.Jet.OLEDB.4.0',"
	cCmd += "'Data Source=" + '"' + cPlanilha + '"' + ";Extended Properties=Excel 8.0')...[INDICES$]"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ INDICES ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	cCmd := "DELETE INDICES WHERE INDEX_NAME  IS NULL "
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ INDICES ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	
	//
	// Aba no Excel Relacao
	//
	cCmd := "DROP TABLE RELACAO"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	cCmd := "SELECT * INTO RELACAO FROM OPENDATASOURCE('Microsoft.Jet.OLEDB.4.0',"
	cCmd += "'Data Source=" + '"' + cPlanilha + '"' + ";Extended Properties=Excel 8.0')...[RELACAO$]"
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ RELACAO ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
	cCmd := "DELETE RELACAO WHERE CHAVE_ORIGEM IS NULL "
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro na importa็ใo da planilha EXCEL.' + CRLF + 'Planilha: [' + cPlanilha + '] / Aba: [ RELACAO ] / Command: [' + cCmd + ']' )
		Return .F.
	Endif
	
Endif

//
// Garda dados de reservado e usado
//
//SX3->( dbSetOrder( 2 ) )
//SX3->( dbSeek( 'AA1_USADO  ' )  )
cReserv  := 'þภ'
cUsado   := '€€€€€€€€€€€€€€ '
cObrigat := ''

cQuery := ""
cQuery += "SELECT "
cQuery += " ISNULL( TAB.[COMMENTS_30]  , '' ) COMMENTS,"
cQuery += " ISNULL( TAB.[DESENVOLVEDOR], '' ) DESENV,  "
cQuery += " ISNULL( TAB.[OWNER]        , '' ) OWNER,   "
cQuery += " ISNULL( TAB.[SUBIDO]       , '' ) SUBIDO,  "
cQuery += " ISNULL( TAB.[SUBIR]        , '' ) SUBIR,   "
cQuery += " ISNULL( TAB.[DETAIL]       , '' ) DETAIL,  "
cQuery += " ISNULL( TAB.[MODELO]       , '' ) MODELO,  "
cQuery += " ISNULL( TAB.[TABLE_NAME]   , '' ) TABBCS,  "
cQuery += " ISNULL( TAB.[CONSULTA]     , '' ) CONSULTA,"
cQuery += " ISNULL( TAB.[MENU_20]      , '' ) DESCMENU,"
cQuery += " ISNULL( ALI.[TABPRO]       , '' ) TABPRO,  "
cQuery += " ISNULL( ALI.[ROTINA]       , '' ) ROTINA   "
cQuery += "   FROM TABELAS TAB "
cQuery += "   LEFT JOIN TABIMPORT ALI "
cQuery += "     ON ALI.OWNERBCS = TAB.OWNER      "
cQuery += "    AND ALI.TABBCS   = TAB.TABLE_NAME "
cQuery += "  WHERE TAB.SUBIR IS NOT NULL  "
cQuery += "    AND TAB.SUBIR IN ( 'S', 's' )  "
cQuery += "    AND ( ALI.OWNERBCS IS NULL OR ( ALI.OWNERBCS IS NOT NULL AND ALI.FECHADO IS NULL ) ) "
cQuery += "  ORDER BY TAB.OWNER, TAB.TABLE_NAME "

cTmpTab := GetNextAlias()
cTmpTab := oDbExterno:NewAlias( cQuery, cTmpTab )

If oDbExterno:lErroQry
	MsgLog( 'Erro na query para sele็ใo das tabelas a converter.' )
	Return .F.
EndIf


nCt := 0
(cTmpTab)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
(cTmpTab)->( dbGoTop() )

oObj:SetRegua1( nCt )

While ! (cTmpTab)->( EOF() )
	cTabBCS    := AllTrim( (cTmpTab)->TABBCS )
	cOwner     := AllTrim( (cTmpTab)->OWNER  )
	cAliasPro  := ProxAlias( (cTmpTab)->TABPRO )
	cNomeTab   := cAliasPro + cEmpAnt + '0'
	cCpoFilial := cAliasPro + '_FILIAL'
	cPrefCpo   := cAliasPro + '_'
	lChavePK   := .F.
	cDescTab   := TrataStr( (cTmpTab)->COMMENTS,, .F. )
	cDescMenu  := TrataStr( (cTmpTab)->DESCMENU,, .F. )
	
	cAux := Upper( cDescTab )
	
	If     SubStr( cAux, 1, 11 ) == 'CADASTRO DE'
		cDescTab := AllTrim( SubStr( cDescTab, 12 ) )
	ElseIf SubStr( cAux, 1,  8 ) == 'CADASTRO'
		cDescTab := AllTrim( SubStr( cDescTab,  9 ) )
	ElseIf SubStr( cAux, 1,  7 ) == 'CADAST.'
		cDescTab := AllTrim( SubStr( cDescTab,  8 ) )
	ElseIf SubStr( cAux, 1,  4 ) == 'CAD.'
		cDescTab := AllTrim( SubStr( cDescTab,  5 ) )
	EndIf
	
	cDescTab   := Capital( cDescTab )
	
	
	cAux := Upper( cDescMenu )
	
	If     SubStr( cAux, 1, 11 ) == 'CADASTRO DE'
		cDescMenu := AllTrim( SubStr( cDescMenu, 12 ) )
	ElseIf SubStr( cAux, 1,  8 ) == 'CADASTRO'
		cDescMenu := AllTrim( SubStr( cDescMenu,  9 ) )
	ElseIf SubStr( cAux, 1,  7 ) == 'CADAST.'
		cDescMenu := AllTrim( SubStr( cDescMenu,  8 ) )
	ElseIf SubStr( cAux, 1,  4 ) == 'CAD.'
		cDescMenu := AllTrim( SubStr( cDescMenu,  5 ) )
	EndIf
	
	cDescMenu   := Capital( cDescMenu )
	
	lModelo1   := ( 'MODELO1' $ Upper( StrTran( (cTmpTab)->MODELO, ' ', '') ) )
	lModelo3   := ( 'MODELO3' $ Upper( StrTran( (cTmpTab)->MODELO, ' ', '') ) )
	lGeraFonte := ( lModelo1 .OR. lModelo3 )
	lOk	       := .T.
	
	oObj:IncRegua1( 'Gerando ' +  cTabBCS )
	
	If Empty( cDescTab )
		cDescTab := 'Tabela SIGAJURI ' + cAliasPro
		MsgLog( 'Descri็ใo da tabela SISJUR nใo informada. Rever no dicionแrio' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + ']', lTela )
		lRet := .F.
	EndIf
	
	If lModelo3 .AND. Empty( (cTmpTab)->DETAIL )
		MsgLog( 'Solicitado fonte Master/Detail mas nใo informado a tabela detail' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + ']', lTela )
		lRet := .F.
		lOk  := .F.
	EndIf
	
	//
	// Grava SX2
	//
	SX2->( dbSetOrder( 1 ) )
	RecLock( 'SX2', !SX2->( dbSeek( cAliasPro ) ) )
	SX2->X2_CHAVE   := cAliasPro
	SX2->X2_ARQUIVO := cNomeTab
	SX2->X2_NOME    := cDescTab
	SX2->X2_NOMESPA := cDescTab
	SX2->X2_NOMEENG := cDescTab
	SX2->X2_MODO    := 'C'
	SX2->X2_PYME    := 'N'
	SX2->X2_MODULO  := 76
	MsUnLock()
	
	
	//
	// Grava SX3
	//
	cQuery := ""
	cQuery += "SELECT "
	cQuery += " ISNULL( TAB.[COMMENTS_30]      , '' ) COMMENTS  ,  "
	cQuery += " ISNULL( TAB.[DESENVOLVEDOR]    , '' ) DESENV    ,  "
	cQuery += " ISNULL( TAB.[OWNER]            , '' ) OWNER     ,  "
	cQuery += " ISNULL( TAB.[SUBIDO]           , '' ) SUBIDO    ,  "
	cQuery += " ISNULL( TAB.[SUBIR]            , '' ) SUBIRTAB  ,  "
	cQuery += " ISNULL( TAB.[TABLE_NAME]       , '' ) TABBCS    ,  "
	cQuery += " ISNULL( CPO.[COLUMN_NAME]      , '' ) CAMPOBCS  ,  "
	cQuery += " ISNULL( CPO.[COMMENTS_HELP_F1] , '' ) HELPCAMPO ,  "
	cQuery += " ISNULL( CPO.[DATA_LENGTH]      , 0  ) TAMBCS    ,  "
	cQuery += " ISNULL( CPO.[DATA_PRECISION]   , 0  ) DECBCS    ,  "
	cQuery += " ISNULL( CPO.[DATA_TYPE]        , '' ) TIPOBCS   ,  "
	cQuery += " ISNULL( CPO.[OBSERVACAO]       , '' ) OBSBCS    ,  "
	cQuery += " ISNULL( CPO.[P_COL_NAME]       , '' ) CAMPOPRO  ,  "
	cQuery += " ISNULL( CPO.[P_DATA_LENGTH]    , 0  ) TAMPRO1   ,  "
	cQuery += " ISNULL( CPO.[P_DATA_LENGTH]    , 0  ) TAMPRO2   ,  "
	cQuery += " ISNULL( CPO.[P_DATA_SCALE]     , '' ) DECPRO    ,  "
	cQuery += " ISNULL( CPO.[P_DATA_TYPE]      , '' ) TIPOPRO   ,  "
	cQuery += " ISNULL( CPO.[P_TITULO_CURTO_12], '' ) TITCURTO  ,  "
	cQuery += " ISNULL( CPO.[P_TITULO_LONGO_25], '' ) TITLONGO  ,  "
	cQuery += " ISNULL( CPO.[SUBIR]            , '' ) SUBIRCPO  ,  "
	cQuery += " ISNULL( CPO.[INIC_PADRAO]      , '' ) INIPAD    ,  "
	cQuery += " ISNULL( CPO.[LISTA_OPCOES]     , '' ) LISTA     ,  "
	//	cQuery += " ISNULL( CPO.[ORDEM_CAMPO]      , '' ) ORDEM     ,  "
	cQuery += " UPPER( ISNULL( CPO.[OBRIGATORIO]   , '' ) ) OBRIGAT   ,  "
	cQuery += " ISNULL( CPO.[ORDEM_PK]         , '' ) ORDEMPK   ,  "
	cQuery += " UPPER( ISNULL( CPO.[SO_VISUALIZAR] , '' ) ) VISUAL    ,  "
	cQuery += " ISNULL( CPO.[VALIDACAO]        , '' ) VALID     ,  "
	cQuery += " UPPER( ISNULL( CPO.[VIRTUAL]       , '' ) ) VIRTUAL,      "
	cQuery += "  ORDEM = CASE "
	cQuery += " 	 WHEN [ORDEM_CAMPO] IS NULL THEN 99
	cQuery += " 	 WHEN [ORDEM_CAMPO] = 0     THEN 99
	cQuery += "      ELSE [ORDEM_CAMPO]
	cQuery += "  END
	cQuery += "   FROM TABELAS TAB "
	cQuery += "  INNER JOIN CAMPOS CPO "
	cQuery += "     ON CPO.OWNER      = TAB.OWNER "
	cQuery += "    AND CPO.TABLE_NAME = TAB.TABLE_NAME "
	cQuery += "    AND CPO.SUBIR      IS NOT NULL "
	cQuery += "    AND CPO.SUBIR IN ( 'S', 's' )  "
	cQuery += "  WHERE TAB.OWNER      = '" + cOwner   + "' "
	cQuery += "    AND TAB.TABLE_NAME = '" + cTabBCS  + "' "
	cQuery += "    AND TAB.SUBIR IS NOT NULL  "
	cQuery += "    AND TAB.SUBIR IN ( 'S', 's' ) "
	cQuery += "  ORDER BY CPO.OWNER, CPO.TABLE_NAME, CPO.ORDEM, CPO.COLUMN_NAME"
	
	cTmpCpo := GetNextAlias()
	cTmpCpo := oDbExterno:NewAlias( cQuery, cTmpCpo )
	nCt := 0
	(cTmpCpo)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
	(cTmpCpo)->( dbGoTop() )
	oObj:SetRegua2( nCt )
	
	If !(cTmpCpo)->( EOF() )
		
		//
		// Grava Filial
		//
		RecLock( 'SX3', !SX3->( dbSeek( PadR( cCpoFilial, 10 ) ) ) )
		For nI := 1 To Len( aCpoFil )
			If     nPosFil   == nI
				SX3->( FieldPut( nI, cCpoFilial ) )
			ElseIf nPosAlias == nI
				SX3->( FieldPut( nI, cAliasPro ) )
			Else
				SX3->( FieldPut( nI, aCpoFil[nI] ) )
			EndIf
		Next
		MsUnLock()
		
		aChavePK := {}
		
		//
		// Grava Campos
		//
		cOrdem   := '01'
		aAuxCpos := {}
		
		While ! (cTmpCpo)->( EOF() ) .AND. cTabBCS == AllTrim( (cTmpCpo)->TABBCS )
			
			cTipo    := TipoProt( (cTmpCpo)->TIPOPRO   )
			cCampo   := cPrefCpo + TrataStr( (cTmpCpo)->CAMPOPRO  )
			cObrigat := IIf( AllTrim( (cTmpCpo)->OBRIGAT ) == 'S' .OR. !Empty( (cTmpCpo)->ORDEMPK ) , '€', '' )
			cBox     := StrTran( TrataStr( (cTmpCpo)->LISTA,,.F.), '; ', ';' )
			cValid   := TrataValid( cOwner, cTabBCS, cAliasPro, (cTmpCpo)->VALID, @lOk )
			
			oObj:IncRegua2( 'Campo ' + cCampo )
			
			nNovoTam := 0
			nNovoDec := 0
			
			If !TrataTam( cTipo, (cTmpCpo)->TAMPRO1, (cTmpCpo)->TAMPRO2, (cTmpCpo)->DECPRO, @nNovoTam, @nNovoDec )
				MsgLog( 'Erro de tratamento do conte๚do do Tamanho.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Valid: [' + AllTrim( (cTmpCpo)->VALID ) + ']', lTela )
				lRet := .F.
				lOk  := .F.
			EndIf
			
			If !Empty( (cTmpCpo)->ORDEMPK )
				aAdd( aChavePK, { (cTmpCpo)->ORDEMPK, cCampo } )
			EndIf
			
			SX3->( dbSetOrder( 2 ) )
			lAchouSX3 := SX3->( dbSeek( PadR( cCampo, 10 ) ) )
			
			RecLock( 'SX3', !lAchouSX3 )
			
			SX3->X3_ARQUIVO := cAliasPro
			
			If !lAchouSX3
				cOrdem   := Soma1( cOrdem )
				SX3->X3_ORDEM   := cOrdem
			EndIf
			
			SX3->X3_CAMPO   := cCampo
			SX3->X3_TIPO    := cTipo
			SX3->X3_TAMANHO := nNovoTam
			SX3->X3_DECIMAL := nNovoDec
			SX3->X3_TITULO  := TrataStr( IIf( Empty( (cTmpCpo)->TITCURTO ) , 'Tit.Campo', (cTmpCpo)->TITCURTO ) ,, .F.  )
			SX3->X3_TITSPA  := SX3->X3_TITULO
			SX3->X3_TITENG  := SX3->X3_TITULO
			SX3->X3_DESCRIC := Capital( TrataStr( IIf( Empty( (cTmpCpo)->TITLONGO ) , 'Titulo do Campo', (cTmpCpo)->TITLONGO ) ,, .F.  ) )
			SX3->X3_DESCSPA := SX3->X3_DESCRIC
			SX3->X3_DESCENG := SX3->X3_DESCRIC
			SX3->X3_PICTURE := IIf( cTipo == 'C', IIf(SX3->X3_TAMANHO>100,'@S100',''), IIf ( cTipo == 'N', Mascara( SX3->X3_TAMANHO, SX3->X3_DECIMAL ) , '' ) )
			SX3->X3_VALID   := AllTrim( cValid ) + IIf( !Empty( cBox ) , IIf( Empty( cValid  ) , '', ' .AND. ' ) + TrataPert( cBox ) , '' )
			SX3->X3_USADO   := cUsado
			SX3->X3_NIVEL   := 1
			SX3->X3_RESERV  := cReserv
			SX3->X3_BROWSE  := 'S'
			SX3->X3_OBRIGAT := cObrigat
			SX3->X3_CBOX    := StrTran( cBox, ',', ';' )
			SX3->X3_CBOXSPA := SX3->X3_CBOX
			SX3->X3_CBOXENG := SX3->X3_CBOX
			SX3->X3_INIBRW  := ''
			SX3->X3_RELACAO := AllTrim( AllToChar( StrTran( (cTmpCpo)->INIPAD, ' ',  '' ) ) )
			SX3->X3_CONTEXT := IIf( AllTrim( (cTmpCpo)->VIRTUAL ) == 'S' , 'V', '' )
			SX3->X3_VISUAL  := IIf( AllTrim( (cTmpCpo)->VIRTUAL ) == 'S' .OR.  AllTrim( (cTmpCpo)->VISUAL ) == 'S', 'V', '' )
			SX3->X3_PROPRI  := IIf( 'FILIAL' $ SX3->X3_CAMPO, '', 'U') // Voltar para '' quando for para o AtuSX
			MsUnLock()
			
			If !Empty( (cTmpCpo)->HELPCAMPO  )
				aHelp := TxtToArray( StrTran( (cTmpCpo)->HELPCAMPO, '  ', ' ' ) , 40 )
				PutHelp( 'P' + PADR( cCampo, 10 ), aHelp, aHelp, aHelp, .T. )
			EndIf
			
			aAdd( aCampos, { SX3->X3_CAMPO , SX3->X3_TAMANHO , SX3->X3_DECIMAL } )
			
			aAdd( aAuxCpos, { SX3->X3_CAMPO, AllTrim( (cTmpCpo)->CAMPOBCS ), cOwner, cTabBCS, AllTrim( (cTmpCpo)->OBSBCS )  } )
			
			(cTmpCpo)->( dbSkip() )
			
		End // Mesma Tabela
		
		//SX3->( dbSetOrder( 1 ) )
		//SX3->( dbSeek( cAliasPro ) )
		//While ! SX3->( EOF() ) .AND. SX3->X3_ARQUIVO  == cAliasPro
		//	If !Empty( SX3->X3_VALID + X3_RELACAO )
		//		cValid   := ParseCpoTab( cOwner, cTabBCS, cAliasPro, aAuxCpos, SX3->X3_VALID  , @lOk, @lRet, .F. )
		//		cRelacao := ParseCpoTab( cOwner, cTabBCS, cAliasPro, aAuxCpos, SX3->X3_RELACAO, @lOk, @lRet, .F. )
		//		RecLock( 'SX3', .F. )
		//		SX3->X3_VALID   := cValid
		//		SX3->X3_RELACAO := cRelacao
		//		MSUnlock()
		//	EndIf
		//	SX3->( dbSkip() )
		//End
		
	EndIf
	
	If Len( aChavePK ) > 0
		aSort( aInd,,, { | x, y | x[1] + x[2] < y[1] + y[2] } )
		cAux := cCpoFilial
		
		For nI := 1 To Len( aChavePK )
			cAux += '+' + AllTrim( aChavePK[nI][2] )
		Next
		
		lChavePK   := .T.
		
		RecLock( 'SX2', .F. )
		SX2->X2_UNICO := cAux
		MsUnLock()
		
	Else
		lChavePK   := .F.
		
		MsgLog( 'Chave primaria nao definida para a tabela.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + ']', lTela )
		lRet := .F.
		lOk  := .F.
		
	EndIf
	
	
	//
	// Grava SIX
	//
	cQuery := ""
	cQuery += "    SELECT "
	cQuery += "    ISNULL( TAB.[COMMENTS_30]      , '' ) COMMENTS  , "
	cQuery += "    ISNULL( TAB.[DESENVOLVEDOR]    , '' ) DESENV    , "
	cQuery += "    ISNULL( TAB.[OWNER]            , '' ) OWNER     , "
	cQuery += "    ISNULL( TAB.[SUBIDO]           , '' ) SUBIDO    , "
	cQuery += "    ISNULL( TAB.[SUBIR]            , '' ) SUBIRTAB  , "
	cQuery += "    ISNULL( TAB.[TABLE_NAME]       , '' ) TABBCS    , "
	cQuery += "    ISNULL( CPO.[COLUMN_NAME]      , '' ) CAMPOBCS  , "
	cQuery += "    ISNULL( CPO.[COMMENTS_HELP_F1] , '' ) HELPCAMPO , "
	cQuery += "    ISNULL( CPO.[DATA_LENGTH]      , 0  ) TAMBCS    , "
	cQuery += "    ISNULL( CPO.[DATA_PRECISION]   , 0  ) DECBCS    , "
	cQuery += "    ISNULL( CPO.[DATA_TYPE]        , '' ) TIPOBCS   , "
	cQuery += "    ISNULL( CPO.[OBSERVACAO]       , '' ) OBSBCS    , "
	cQuery += "    ISNULL( CPO.[P_COL_NAME]       , '' ) CAMPOPRO  , "
	cQuery += "    ISNULL( CPO.[P_DATA_LENGTH]    , 0  ) TAMPRO1   , "
	cQuery += "    ISNULL( CPO.[P_DATA_SCALE]     , 0  ) TAMPRO2   , "
	cQuery += "    ISNULL( CPO.[P_DATA_PRECISION] , '' ) DECPRO    , "
	cQuery += "    ISNULL( CPO.[P_DATA_TYPE]      , '' ) TIPOPRO   , "
	cQuery += "    ISNULL( CPO.[P_TITULO_CURTO_12], '' ) TITCURTO  , "
	cQuery += "    ISNULL( CPO.[P_TITULO_LONGO_25], '' ) TITLONGO  , "
	cQuery += "    ISNULL( CPO.[SUBIR]            , '' ) SUBIRCPO  , "
	cQuery += "    ISNULL( IND.[COLUMN_POSITION]  , 0  ) POSICAO   , "
	cQuery += "    ISNULL( IND.[INDEX_NAME]       , '' ) INDNOME   , "
	cQuery += "    ISNULL( IND.[SUBIR]            , '' ) SUBIRIND "
	cQuery += "      FROM TABELAS TAB "
	cQuery += "     INNER JOIN INDICES IND "
	cQuery += "        ON IND.OWNER       = TAB.OWNER "
	cQuery += "       AND IND.TABLE_NAME  = TAB.TABLE_NAME "
	cQuery += "       AND IND.SUBIR      IS NOT NULL "
	cQuery += "       AND IND.SUBIR IN ( 'S', 's' )  "
	cQuery += "     INNER JOIN CAMPOS CPO "
	cQuery += "        ON CPO.OWNER       = IND.OWNER "
	cQuery += "       AND CPO.TABLE_NAME  = IND.TABLE_NAME "
	cQuery += "       AND CPO.COLUMN_NAME = IND.COLUMN_NAME "
	cQuery += "       AND CPO.SUBIR      IS NOT NULL "
	cQuery += "  WHERE TAB.OWNER      = '" + cOwner   + "' "
	cQuery += "    AND TAB.TABLE_NAME = '" + cTabBCS  + "' "
	cQuery += "    AND TAB.SUBIR IS NOT NULL  "
	cQuery += "    AND TAB.SUBIR IN ( 'S', 's' )  "
	cQuery += "  ORDER BY TAB.OWNER, TAB.TABLE_NAME, IND.INDEX_NAME, IND.COLUMN_POSITION "
	
	cArqInd := GetNextAlias()
	cArqInd := oDbExterno:NewAlias( cQuery, cArqInd )
	nCt := 0
	(cArqInd)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
	(cArqInd)->( dbGoTop() )
	oObj:SetRegua2( nCt )
	
	aInd    := {}
	
	While ! (cArqInd)->( EOF() ) .AND. cTabBCS == AllTrim( (cArqInd)->TABBCS )
		cIndAnt := AllTrim( (cArqInd)->INDNOME )
		cOrdem  := '0'
		cDesc   := ''
		cChave  := cCpoFilial
		nCt     := 1
		lPK     := ( Right( Expressao( cIndAnt ), 3 ) == '_PK' .OR.  Left( Expressao( cIndAnt ), 3 ) == 'PK_' )
		
		oObj:IncRegua2( 'Indice  ' + cIndAnt )
		
		While ! (cArqInd)->( EOF() ) .AND. cTabBCS == AllTrim( (cArqInd)->TABBCS ) .AND. cIndAnt == AllTrim( (cArqInd)->INDNOME )
			
			cTipo  := TipoProt( (cArqInd)->TIPOPRO )
			cCampo := cPrefCpo + Expressao( (cArqInd)->CAMPOPRO )
			
			If     cTipo == 'C'
				cChave += '+' + cCampo
				
			ElseIf cTipo == 'N'
				
				If ( nPos := aScan( aCampos, { |x| AllTrim( x[1] ) ==  AllTrim( cCampo ) } ) ) > 0
					cChave += '+Str(' + cCampo + ',' + AllTrim( Str( aCampos[nPos][2] ) ) + ',' + AllTrim( Str(  aCampos[nPos][3] ) ) + ')'
					
				Else
					MsgLog( 'Campo num้rico no ํndice mas nใo existe rela็ใo com campos informados da tabela.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Campo: [' + AllTrim( (cArqInd)->CAMPOBCS ) + ']', lTela )
					lRet := .F.
					lOk  := .F.
				Endif
				
			ElseIf cTipo == 'D'
				cChave += '+DToS(' + cCampo + ')'
				
			Else
				MsgLog( 'Tipo do campo estแ invแlido para uso em indice.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Campo: [' + AllTrim( (cArqInd)->CAMPOBCS ) + ']', lTela )
				lOk  := .F.
				lRet := .F.
			EndIf
			
			cDesc += ' + ' + IIf( Empty( (cArqInd)->TITCURTO ) , 'Tit.Campo', AllTrim( (cArqInd)->TITCURTO ) )
			
			(cArqInd)->( dbSkip() )
			
		End // Mesmo Indice
		
		aAdd( aInd, { cChave, cDesc, IIf( lPK, 0, nCt++ ), Len(aInd)+1  } )
		
	End // Mesma Tabela
	
	aSort( aInd,,, { | x, y | Str( x[3], 4 ) + Str( x[4], 4 ) < Str( y[3], 4 ) + Str( y[4], 4 ) } )
	
	If Len(  aInd ) == 0
		MsgLog( 'Tabela sem ํndice(s) informado(s).' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + ']', lTela )
		lOk  := .F.
		lRet := .F.
	Else
		For nI := 1 To Len(  aInd )
			cOrdem  := Soma1( cOrdem )
			cDesc   := SubStr( aInd[nI][2], 4 )
			cChave  := aInd[nI][1]
			SIX->( dbSetOrder( 1 ) )
			RecLock( 'SIX', !SIX->( dbSeek( cAliasPro + cOrdem ) ) )
			SIX->INDICE    := cAliasPro
			SIX->ORDEM     := cOrdem
			SIX->CHAVE     := cChave
			SIX->DESCRICAO := TrataStr( cDesc,, .F. )
			SIX->DESCSPA   := SIX->DESCRICAO
			SIX->DESCENG   := SIX->DESCRICAO
			SIX->PROPRI    := 'U' // Voltar para S quando for para o AtuSX
			SIX->F3        := ''
			SIX->NICKNAME  := ''
			SIX->SHOWPESQ  := 'S'
			MsUnLock()
		Next
	EndIf
	
	//
	// Geracao do Fonte
	//
	cFonAdvPL := ''
	
	
	//
	// Guarda tabela e campos gerados
	//
	cCmd := "UPDATE TABIMPORT SET OWNERBCS = '" + cOwner + "', TABBCS = '" + cTabBCS + "' "
	cCmd += " WHERE TABPRO = '" + cAliasPro + "' "
	
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If lCmd
		cCmd := "DELETE CPOIMPORT WHERE OWNERBCS = '" + cOwner + "' AND TABBCS = '" + cTabBCS + "'"
		lCmd := oDbExterno:ExecQuery( cCmd )
		
		If lCmd
			For nI := 1 To Len( aAuxCpos )
				
				cCmd := 'SELECT MAX( R_E_C_N_O_ ) + 1 NUMRECNO FROM CPOIMPORT'
				oDbExterno:NewAlias( cCmd,  'NUMRECNO' )
				
				cCmd := "INSERT CPOIMPORT ( OWNERBCS , TABBCS, CAMPOBCS, CAMPOPRO, D_E_L_E_T_, R_E_C_N_O_ , CONVER, TABPRO) "
				cCmd += "          VALUES ( '" + cOwner + "',  '" + cTabBCS + "', '" + aAuxCpos[nI][2] + "', '" + aAuxCpos[nI][1] + "', ' ', " + Str( NUMRECNO->NUMRECNO ) + ", '" + TrataObs( aAuxCpos[nI][5] ) + "','" + cAliasPro + "' )"
				lCmd := oDbExterno:ExecQuery( cCmd )
				
				If !lCmd
					MsgLog( 'Erro de INSERT ao atualizar CPOIMPORT.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Campo: [' + AllTrim( (cArqInd)->CAMPOBCS ) + ']', lTela )
					lOk  := .F.
					lRet := .F.
				EndIf
				
				NUMRECNO->( dbCloseArea() )
			Next
		Else
			MsgLog( 'Erro de DELETE ao atualizar CPOIMPORT.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Campo: [' + AllTrim( (cArqInd)->CAMPOBCS ) + ']', lTela )
			lOk  := .F.
			lRet := .F.
		EndIf
		
	Else
		MsgLog( 'Erro ao atualizar TABIMPORT.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / Campo: [' + AllTrim( (cArqInd)->CAMPOBCS ) + ']', lTela )
		lOk  := .F.
		lRet := .F.
	EndIf
	
	aAdd( aConver, { cTabBCS,  cOwner, cAliasPro, (cTmpTab)->ROTINA, lOk, cDescTab, (cTmpTab)->DETAIL, '', lGeraFonte, IIf( lModelo1, 1, 3 ), AllTrim( (cTmpTab)->DESENV ), lChavePK, AllTrim( (cTmpTab)->CONSULTA ), cDescMenu } )
	
	//
	// Proxima Tabela
	//
	(cTmpTab)->( dbSkip() )
	
End // EOF Tabela


//
// Processa SX9
//
cTmpSX9 := CriaTrab( SX9->( dbStruct() ) , .T.)
dbUseArea( .T.,, cTmpSX9 , cTmpSX9, .T., .F. )

cQuery := "SELECT "
cQuery += "REL.[CHAVE_DESTINO]   CHVDOM, "
cQuery += "REL.[CHAVE_ORIGEM]    CHVCDO, "
cQuery += "REL.[DESTINO (PAI)]   TABDOM, "
cQuery += "REL.[ORIGEM (FILHO)]  TABCDO, "
cQuery += "REL.[RELACAO_DESTINO] RELDOM, "
cQuery += "REL.[RELACAO_ORIGEM]  RELCDO  "
cQuery += "FROM RELACAO REL "
cQuery += "  WHERE REL.SUBIR IS NOT NULL  "
cQuery += "    AND REL.SUBIR IN ( 'S', 's' )  "


cTmpRel := GetNextAlias()
cTmpRel := oDbExterno:NewAlias( cQuery, cTmpRel )

If !oDbExterno:lErroQry
	
	nCt := 0
	(cTmpRel)->( dbEVal( { || nCt++ } ,, { || !EOF() } ) )
	(cTmpRel)->( dbGoTop() )
	
	oObj:SetRegua1( nCt )
	
	While ! (cTmpRel)->( EOF() )
		
		aSX9       := {}
		cNomeOwner := ''
		cNomeTab   := ''
		
		// Dominio
		cTabPro    := ''
		cChvPro    := ''
		
		If '%' $ (cTmpRel)->TABDOM
			ParseNTab( StrTran( (cTmpRel)->TABDOM, '%', '') , @cNomeOwner, @cNomeTab, '', '' )
			cTabPro := NomTabPro( cNomeOwner, cNomeTab )
		Else
			cTabPro := AllTrim( (cTmpRel)->TABDOM )
		EndIf
		
		If Empty( cTabPro )
			MsgLog( 'Nao foi possivel montar relacionamento para tabela.' + CRLF  + ' Tabela De: [' + AllTrim( (cTmpRel)->TABDOM ) + ']', lTela )
			lRet := .F.
			lOk  := .F.
			If ( nPosTabCom := aScan( aConver, {  |x| Alltrim( x[ACNVTABPRO] ) == Alltrim( cTabPro ) } ) ) > 0
				aConver[nPosTabCom ][ACNVOK] := .f.
			EndIf
		Else
			nPosTabCom := aScan( aConver, {  |x| Alltrim( x[ACNVTABPRO] ) == Alltrim( cTabPro ) } )
			aCposAux := StrToArray( (cTmpRel)->CHVDOM, '+' )
			
			aEval( aCposAux, { |uElemento,nPosicao| cChvPro += AllTrim( NomCpoPro( cNomeOwner, cNomeTab, StrTran( Expressao( uElemento ), "#", "" ) ) ) + '+',  } )
			cChvPro := SubStr( cChvPro, 1, Len( cChvPro ) - 1 )
			
			aAdd( aSX9, { PadR( cTabPro, 3 ), cChvPro, AllTrim( AllToChar( (cTmpRel)->RELDOM ) ) } )
			
			
			// Contra Dominio
			cTabPro    := ''
			cChvPro    := ''
			
			If '%' $ (cTmpRel)->TABCDO
				ParseNTab( StrTran( (cTmpRel)->TABCDO, '%', '') , @cNomeOwner, @cNomeTab, '', '' )
				cTabPro := NomTabPro( cNomeOwner, cNomeTab )
			Else
				cTabPro := AllTrim( (cTmpRel)->TABCDO )
			EndIf
			
			
			If Empty( cTabPro )
				MsgLog( 'Nao foi possivel montar relacionamento para tabela.' + CRLF  + ' Tabela De: [' + AllTrim( (cTmpRel)->TABDOM ) + CRLF  +  ' Tabela Para: [' + AllTrim( (cTmpRel)->TABCDO ) + ']', lTela )
				lRet := .F.
				lOk  := .F.
				If nPosTabCom > 0
					aConver[nPosTabCom ][ACNVOK] := .f.
				EndIf
			Else
				
				aCposAux := StrToArray( (cTmpRel)->CHVCDO, '+' )
				aEval( aCposAux, { |uElemento,nPosicao| cChvPro += AllTrim( NomCpoPro( cNomeOwner, cNomeTab, StrTran( Expressao( uElemento ), "#", "" ) ) ) + '+',  } )
				cChvPro := SubStr( cChvPro, 1, Len( cChvPro ) - 1 )
				
				aAdd( aSX9, { PadR( cTabPro, 3 ), cChvPro, AllTrim( AllToChar( (cTmpRel)->RELCDO ) ) } )
				
				// Atualiza aSX9
				aSort( aSX9,,, { | x, y | x[3] < y[3] } )
				
				cIdSX9 := '000'
				SX9->( dbSetOrder( 1 ) )
				SX9->( dbSeek( aSX9[1][1] ) )
				SX9->( dbEVal( { || cIdSX9 := IIf( SX9->X9_IDENT > cIdSX9, SX9->X9_IDENT, cIdSX9 ) } ,, { || !EOF() .AND. X9_DOM == aSX9[1][1] },,, .T. ) )
				
				//          X9_DOM    , X9_IDENT       , X9_CDOM   , X9_EXPDOM , X9_EXPCDOM, X9_PROPRI, X9_LIGDOM , X9_LIGCDOM, X9_CONDSQL, X9_USEFIL, X9_ENABLE
				cAux := AtuSX9( { { aSX9[1][1], Soma1( cIdSX9 ), aSX9[2][1], aSX9[1][2], aSX9[2][2], 'S'      , aSX9[1][3], aSX9[2][3], ''        , 'S'      , 'S'      } } )
				
				If !Empty( cAux )
					CopyReg( 'SX9', cTmpSX9, .T. )
				EndIf
				
			EndIf // Achou Tab C.Dominio
			
		EndIf // Achou Tab Dominio
		
		(cTmpRel)->( dbSkip() )
		
	End // EOF Relacao
	
Else
	
	MsgLog( 'Erro na query para sele็ใo das relacoes a converter.' )
	
EndIf

If (cTmpSX9)->( RecCount() ) > 0
	cNomeUpd := 'UPDSX9
	u_FSGerUpd( cNomeUpd, cDir, { { 'SX9', cTmpSX9 } } , .F.  )
	
	cUpdPrw +=  ( ';' + cDir + cNomeUpd + '.prw' )
EndIf

(cTmpSX9)->( dbCloseArea() )


oObj:SetRegua2( Len( aConver ) )

cDesenv := ''

For nI := 1 To Len( aConver )
	oObj:IncRegua2( 'Revisando ' + aConver[nI][ACNVTABPRO] )
	
	lOk := aConver[nI][ACNVOK]
	
	//
	// Parse de tabelas e campos
	//
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbSeek( aConver[nI][ACNVTABPRO] ) )
	
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek( aConver[nI][ACNVTABPRO] ) )
	
	While ! SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == aConver[nI][ACNVTABPRO]
		If !Empty( SX3->( X3_VALID + X3_RELACAO ) )
			
			cValid   := ParseCpoTab( aConver[nI][ACNVOWNER], aConver[nI][ACNVTABBCS], aConver[nI][ACNVTABPRO], {}, SX3->X3_VALID  , @lOk, @lRet, .T. )
			cValid   := TrataVld( SX3->X3_CAMPO, cValid )
			cValid   := CapsFunc( cValid )
			cRelacao := ParseCpoTab( aConver[nI][ACNVOWNER], aConver[nI][ACNVTABBCS], aConver[nI][ACNVTABPRO], {}, SX3->X3_RELACAO, @lOk, @lRet, .T. )
			cRelacao := CapsFunc( cRelacao )
			
			
			RecLock( 'SX3', .F. )
			SX3->X3_VALID   := cValid
			SX3->X3_RELACAO := cRelacao
			
			cAux := Upper( StrTran( AllTrim( SX3->X3_RELACAO ), '  ', '' ) )
			If SX3->X3_CONTEXT == 'V' .AND. At( '#', SX3->X3_RELACAO ) == 0 .AND. At( '%',  SX3->X3_RELACAO ) == 0 .AND.;
				( ;
				'GETADVFVAL(' $ cAux .OR. ;
				'TABELA('     $ cAux .OR. ;
				'POSICIONE('  $ cAux      ;
				)
				//SX3->X3_INIBRW := "IF(!INCLUI,"+AllTrim( StrTran( SX3->X3_RELACAO, 'M->', X3_ARQUIVO+'->' ) ) +",'')"
				//SX3->X3_INIBRW  := AllTrim( StrTran( SX3->X3_RELACAO, 'M->', X3_ARQUIVO+'->' ) )
				cAux := TrocaGet( AllTrim( StrTran( SX3->X3_RELACAO, 'M->', X3_ARQUIVO+'->' ) ) )
				SX3->X3_INIBRW  := cAux
				SX3->X3_RELACAO := "IF(!INCLUI," + cAux + ",'')"
			EndIf
			MSUnlock()
			
		EndIf
		
		SX3->( dbSkip() )
	End
	
	//
	// Geracao do fonte
	//
	cAliasItem := ''
	cFonAdvPL  := aConver[nI][ACNVFONTE]
	
	If aConver[nI][ACNVGERAFON]
		//cFonAdvPL := NomTabPro( aConver[nI][ACNVOWNER], aConver[nI][ACNVTABBCS], 'ROTINA' )
		//cFonAdvPL := ProxFonte( cFonAdvPL )
		cFonAdvPL := ProxFonte( cFonAdvPL )
		
		lContinua := .T.
		
		If File( cDir + cFonAdvPL + '.prw' )
			If !MsgYesNo( 'Fonte AdvPL [' + cFonAdvPL + '] referente a tabela [' + aConver[nI][ACNVTABPRO]  +  ;
				' - ' + AllTrim( SX2->X2_NOME ) + '] jแ existe.' + CRLF + 'Sobrepor o fonte ?' )
				lContinua := .F.
			EndIf
		EndIf
		
		//If File( cDir + cFonAdvPL + '.ch' )
		//	If !MsgYesNo( 'INCLUDE  ' + cFonAdvPL + ' jแ existe. Sobrep๕e ?' )
		//		lContinua := .F.
		//	EndIf
		//EndIf
		
		
		cDesenv := AllTrim( aConver[nI][ACNVDESENV] )
		If ( nPos := aScan( aDesenv, { |x| AllTrim( x[3] ) == cDesenv } ) ) > 0
			cDesenv := aDesenv[nPos][1]
		EndIf
		
		If lContinua
			If     aConver[nI][ACNVMODELO] == 1
				
				cAux := MemoRead( cDirModelo + 'modelo1.prw'  )
				cAux := StrTran( cAux, "%ROTINA%"   , cFonAdvPL               )
				cAux := StrTran( cAux, "%DESCRICAO%", aConver[nI][ACNVDESC]   )
				cAux := StrTran( cAux, "%AUTOR%"    , cDesenv                 )
				cAux := StrTran( cAux, "%DATA%"     , DToC( Date() )    )
				cAux := StrTran( cAux, "%ALIAS%"    , aConver[nI][ACNVTABPRO] )
				cAux := StrTran( cAux, "%PRIMARYK%" , IIf( aConver[nI][ACNVTEMPK], "", "Model:SetPrimarykey( { '' } ) " ) )
				MemoWrite( cDir + cFonAdvPL + '.prw', cAux )
				
				cAux := MemoRead( cDirModelo + 'modelo1.ch'  )
				cAux := StrTran( cAux, "%DESCRICAO%", aConver[nI][ACNVDESC] )
				MemoWrite( cDir + cFonAdvPL + '.ch' , cAux )
				
			ElseIf aConver[nI][ACNVMODELO] == 3
				cNomeOwner := ''
				cNomeTab  := ''
				
				ParseNTab( aConver[nI][ACNVTABDETBCS] , @cNomeOwner, @cNomeTab, aConver[nI][ACNVOWNER], '' )
				cAliasItem := AllTrim( NomTabPro(cNomeOwner, cNomeTab ) )
				
				cAux := MemoRead( cDirModelo + 'modelo3.prw'  )
				cAux := StrTran( cAux, "%ROTINA%"   , cFonAdvPL               )
				cAux := StrTran( cAux, "%DESCRICAO%", aConver[nI][ACNVDESC]   )
				cAux := StrTran( cAux, "%AUTOR%"    , cDesenv                 )
				cAux := StrTran( cAux, "%DATA%"     , DToC( Date() )          )
				cAux := StrTran( cAux, "%TABCABEC%" , aConver[nI][ACNVTABPRO] )
				cAux := StrTran( cAux, "%TABITEM%"  , cAliasItem        )
				cAux := StrTran( cAux, "%PRIMARYK%" , IIf( aConver[nI][ACNVTEMPK], "", "Model:SetPrimarykey( { '' } ) " ) )
				MemoWrite( cDir + cFonAdvPL + '.prw', cAux )
				
				cAux := MemoRead( cDirModelo + 'modelo3.ch'  )
				cAux := StrTran( cAux, "%DESCRICAO%", aConver[nI][ACNVDESC] )
				MemoWrite( cDir + cFonAdvPL + '.ch' , cAux )
				
				aConver[nI][ACNVTABDETPRO] := cAliasItem
				
			EndIf
			
		EndIf
		
		aConver[nI][ACNVFONTE] := cFonAdvPL
		
	EndIf	
	
	//
	// Se nao ha erros coloca status de encerrado na tabela
	//
	cCmd :=  "UPDATE TABIMPORT SET " + ;
	"ROTINA = '"    + AllTrim( aConver[nI][ACNVFONTE]     ) + "', " + ;
	"TABDETBCS  = '" + StrTran( UPPER( AllTrim( aConver[nI][ACNVTABDETBCS] ) ), '%', '' ) + "', " + ;
	"TABDETPRO  = '" + AllTrim( aConver[nI][ACNVTABDETPRO] ) + "', " + ;
	"MODELO     = '" + IIf( !aConver[nI][ACNVGERAFON],'',AllTrim( Str( aConver[nI][ACNVMODELO], 1 )    ) )+ "', " + ;
	"ROTIMP     = '" + IIf( !aConver[nI][ACNVGERAFON],'',Iif( aConver[nI][ACNVMODELO] == 1, 'JURIMPMX', 'JURIMPMX' ) )+ "', " + ;
	"DESENV     = '" + UPPER( AllTrim( aConver[nI][ACNVDESENV] )  ) + "', " + ;
	"DATAIMP    = '" + DtoS( Date() ) + "', " + ;
	"FILTRO     = '' , " + ;
    "COMPLQRY   = '' , " + ;
    "QUERYESP   = '' , " + ;
    "IMPORTAR   = 'R', " + ;
    "TABFILHO   = '' , " + ;
	"HORAIMP    = '" + Time() + "', "	+ ;
	"TABDETBCS2 = '', " + ;
	"TABDETPRO2 = ''  "  
	
	If lOk
		cCmd +=  ", FECHADO = 'S' "
	EndIf
	
	cCmd += " WHERE TABPRO = '" + aConver[nI][ACNVTABPRO] + "' "
	
	lCmd := oDbExterno:ExecQuery( cCmd )
	
	If !lCmd
		MsgLog( 'Erro ao atualizar TABIMPORT.' + CRLF  + 'Owner: [' + aConver[nI][ACNVOWNER] + '] /  Tabela: [' + aConver[nI][ACNVTABBCS] + ']', lTela )
		lOk  := .F.
		lRet := .F.
	EndIf
	
	aConver[nI][ACNVOK] := lOk
	
	
	//If lOk
	//
	// Guarda dados para update
	//
	cTmpSX2 := CriaTrab( SX2->( dbStruct() ) , .T.)
	dbUseArea( .T.,, cTmpSX2 , cTmpSX2, .T., .F. )
	
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbSeek(  aConver[nI][ACNVTABPRO] ) )
	
	While !SX2->( EOF() ) .AND. SX2->X2_CHAVE == aConver[nI][ACNVTABPRO]
		
		CopyReg( 'SX2', cTmpSX2, .T. )
		SX2->( dbSkip() )
	End
	
	(cTmpSX2)->( dbCloseArea() )
	
	cTmpSX7 := CriaTrab( SX7->( dbStruct() ) , .T.)
	dbUseArea( .T.,, cTmpSX7 , cTmpSX7, .T., .F. )
	
	
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek(  aConver[nI][ACNVTABPRO] ) )
	aCpoGat := {}
	
	While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == aConver[nI][ACNVTABPRO]
		
		If ( 'GETADVFVAL' $ Upper( SX3->X3_RELACAO ) .OR. 'POSICIONE' $ Upper( SX3->X3_RELACAO ) ) .AND. lOK
			aAdd( aCpoGat, GeraSX7( SX3->X3_CAMPO, SX3->X3_RELACAO, cTmpSX7 ) )
		EndIf
		
		SX3->( dbSkip() )
	End
	
	
	(cTmpSX7)->( dbGoTop() )
	(cTmpSX7)->( dbEVal( { || CopyReg( cTmpSX7, 'SX7' ) } ,, { || !EOF() } ) )
	(cTmpSX7)->( dbCloseArea() )
	
	
	For nJ := 1 To Len( aCpoGat )
		SX3->( dbSetOrder( 2 ) )
		If SX3->( dbSeek( PadR( aCpoGat[nJ][1], 10 ) )  )
			cAux  := 'ExistCpo("' + aCpoGat[nJ][2] + '",M->' + AllTrim( SX3->X3_CAMPO ) + ',1)'//'ExistCpo("' + aCpoGat[nJ][2] + '")'
			cAux2 := 'ExistCpo("' + aCpoGat[nJ][2] + '",M->' + AllTrim( SX3->X3_CAMPO ) + ',1)'
			cVal  := SX3->X3_VALID
			
			If Empty( cVal )
				If Empty( SX3->X3_OBRIGAT )
					cVal := cAux + '.OR.Vazio()'
				Else
					cVal := cAux
				EndIf
			Else
				If !Upper( StrTran( StrTran( cAux, ' ', '' ), "'", '"') ) $  Upper( StrTran( StrTran( cVal, ' ', '' ), "'", '"') )
					If Empty( SX3->X3_OBRIGAT )
						cVal := cVal + '.AND.(' + cAux + '.OR.Vazio())'
					Else
						cVal := cVal + '.AND.' + cAux
					EndIf
				EndIf
				
			EndIf
			
			cVal := IIf( Empty( cVal ), SX3->X3_VALID, cVal  )
			
			RecLock( 'SX3', .F. )
			SX3->X3_TRIGGER := 'S'
			SX3->X3_F3      := aCpoGat[nJ][2]
			SX3->X3_VALID   := cVal //IIf( Empty( SX3->X3_VALID ), cAux, IIf( Upper(StrTran(StrTran(cAux,' ',''),"'",'"')) $ Upper(StrTran(StrTran(SX3->X3_VALID,' ',''),"'",'"')), '', AllTrim( SX3->X3_VALID ) + '.AND.' + cAux ) )
			MsUnlock()
		EndIf
	Next
	
	
	cTmpSX3 := CriaTrab( SX3->( dbStruct() ) , .T.)
	dbUseArea( .T.,, cTmpSX3 , cTmpSX3, .T., .F. )
	
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek(  aConver[nI][ACNVTABPRO] ) )
	
	While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == aConver[nI][ACNVTABPRO]
		
		CopyReg( 'SX3', cTmpSX3, .T. )
		
		SX3->( dbSkip() )
	End
	
	(cTmpSX3)->( dbCloseArea() )
	
	
	cTmpSIX := CriaTrab( SIX->( dbStruct() ) , .T.)
	dbUseArea( .T.,, cTmpSIX , cTmpSIX, .T., .F. )
	
	SIX->( dbSetOrder( 1 ) )
	SIX->( dbSeek(  aConver[nI][ACNVTABPRO] ) )
	
	While !SIX->( EOF() ) .AND. SIX->INDICE == aConver[nI][ACNVTABPRO]
		
		CopyReg( 'SIX', cTmpSIX, .T. )
		SIX->( dbSkip() )
	End
	
	(cTmpSIX)->( dbCloseArea() )
	
	
	cTmpSXB := CriaTrab( SXB->( dbStruct() ) , .T.)
	cTmp  := GetNextAlias()
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmpSXB, .T., .F. )
	
	
	If aConver[nI][ACNVCONSULTA] $ 'S/s'
		GeraSXB( aConver[nI][ACNVTABPRO], cTmpSXB )
	EndIf
	
	SXB->( dbSetOrder( 1 ) )
	If SXB->( dbSeek( aConver[nI][ACNVTABPRO] ) )
		SXB->( dbEVal( { || Reclock('SXB',.F.), SXB->( dbDelete() ), MsUnlock() },,{ || !EOF() .AND. SXB->XB_ALIAS == aConver[nI][ACNVTABPRO] },,, .T. ) )
	EndIf
	
	
	(cTmpSXB)->( dbGoTop() )
	(cTmpSXB)->( dbEVal( { || CopyReg( cTmpSXB, 'SXB' ) } ,, { || !EOF() } ) )
	(cTmpSXB)->( dbCloseArea() )
	
	cNomeUpd := 'UPD' + aConver[nI][ACNVTABPRO]
	u_FSGerUpd( cNomeUpd, cDir, { { 'SX2', cTmpSX2 }, { 'SX3', cTmpSX3 }, { 'SIX', cTmpSIX }, { 'SX7', cTmpSX7 }, { 'SXB', cTmpSXB }, { 'HLP', cTmpSX3 } } , .F.  )
	
	cUpdPrw +=  ( ';' + cDir + cNomeUpd + '.prw' )
	
	fErase( cTmpSX2 + GetDBExtension() )
	fErase( cTmpSX3 + GetDBExtension() )
	fErase( cTmpSIX + GetDBExtension() )
	fErase( cTmpSX7 + GetDBExtension() )
	fErase( cTmpSXB + GetDBExtension() )
	fErase( cTmpSX9 + GetDBExtension() )
	
	//EndIf
	
Next

oDbExterno := oDbExterno:Finish()




/*
aDics := {}

If Select( cTmpSX2 ) > 0
aAdd( aDics,  { 'SX2', cTmpSX2 } )
EndIf
If Select( cTmpSX3 ) > 0
aAdd( aDics,  { 'SX3', cTmpSX3 } )
EndIf
If Select( cTmpSIX ) > 0
aAdd( aDics,  { 'SIX', cTmpSIX } )
EndIf
If Select( cTmpSX7 ) > 0
aAdd( aDics,  { 'SX7', cTmpSX7 } )
EndIf
If Select( cTmpSXB ) > 0
aAdd( aDics,  { 'SXB', cTmpSXB } )
EndIf
If Select( cTmpSX9 ) > 0
aAdd( aDics,  { 'SX9', cTmpSX9 } )
EndIf

cNomeUpd := 'UPD' + aConver[nI][ACNVTABPRO]
u_FSGerUpd( cNomeUpd, cDir, aDics , .F.  )

cUpdPrw +=  ( ';' + cDir + cNomeUpd + '.prw' )

If Select( cTmpSX2 ) > 0
(cTmpSX2)->( dbCloseArea() )
fErase( cTmpSX2 + GetDBExtension() )
EndIf
If Select( cTmpSX3 ) > 0
(cTmpSX3)->( dbCloseArea() )
fErase( cTmpSX3 + GetDBExtension() )
EndIf
If Select( cTmpSIX ) > 0
(cTmpSIX)->( dbCloseArea() )
fErase( cTmpSIX + GetDBExtension() )
EndIf
If Select( cTmpSX7 ) > 0
(cTmpSX7)->( dbCloseArea() )
fErase( cTmpSX7 + GetDBExtension() )
EndIf
If Select( cTmpSXB ) > 0
(cTmpSXB)->( dbCloseArea() )
fErase( cTmpSXB + GetDBExtension() )
EndIf
If Select( cTmpSX9 ) > 0
(cTmpSX9)->( dbCloseArea() )
fErase( cTmpSX9 + GetDBExtension() )
EndIf
*/


//
// Envio de e-mails
//
cAnexo := NomeAutolog()
MostraErro( cDirLogs, cAnexo )

cMensagem := MemoRead( cDirModelo + 'mensagem.htm'  )

cMsg := 'Seguem as convers๕es realizadas entre SisJuri x Protheus conforme planilha sua ' + cPlanilha +'. <br><br>'
cMsg += 'Abaixo segue a rela็ใo das convers๕es efetuadas e em anexo os fontes, arquivos de LOG gerados e menu das rotinas. <br><br>'
cMsg += 'O arquivo de menu pode ser utilizado para se acrescentar a funcionalidade ao menu SIGAJURI. O nome de menu faz referencia<br> <br>'
cMsg += 'a primeira rotina mesmo que hajam outras.<br> <br>'
If lRet
	cAnexo := ''
Else
	cMsg += '<br><FONT FACE="Arial" SIZE="3" COLOR="#FF0000">O arquivo anexo ' + cAnexo + ' refere-se a erros e/ou advert๊ncias encontrados no processo. Favor analisar.</FONT><br>'
	cAnexo := cDirLogs + cAnexo
EndIf

cMsg += '<br>Atualize os Campos "SUBIDO" de sua planilha. As manuten็๕es dos dicionแrios das tabelas jแ convertidas devem ser feitas diretamente<br>'
cMsg += 'no CONFIGURADOR Protheus, pois as mesmas nใo serใo convertidas novamente.<br>'

cMsg += '<br>Obrigado.<br>'


cMensagem := StrTran( cMensagem, "!MSG!", cMsg )

cMsg := ''
For nI := 1 To Len( aConver )
	cMsg +=  "<TR>"
	cMsg +=  "	  <TD WIDTH=20%>" + aConver[nI][ACNVTABBCS] + "</TD>"
	cMsg +=  "	  <TD WIDTH=20%>" + aConver[nI][ACNVOWNER]  + "</TD>"
	cMsg +=  "	  <TD WIDTH=20%>" + aConver[nI][ACNVTABPRO] + "</TD>"
	cMsg +=  "	  <TD WIDTH=20%>" + aConver[nI][ACNVFONTE]  + "</TD>"
	cMsg +=  "	  <TD WIDTH=20%>" + IIf( !aConver[nI][ACNVOK], '<FONT FACE="Arial" SIZE="3" COLOR="#FF0000">SIM</FONT>', 'NรO' ) + "</TD>"
	cMsg +=  "</TR>"
	If !Empty( aConver[nI][ACNVFONTE] )
		cAnexo += ( ';' + cDir + AllTrim( aConver[nI][ACNVFONTE] ) + '.prw' + ';' + cDir + AllTrim( aConver[nI][ACNVFONTE] ) + '.ch' )
	EndIf
Next
//cMensagem := StrTran( cMensagem, CRLF, '' )
//cMensagem := StrTran( cMensagem, CHR(9), '' )
//cMensagem := StrTran( cMensagem, '  '  , ' ' )
cMensagem := StrTran( cMensagem, "!LINHAS!", cMsg           )
cMensagem := StrTran( cMensagem, "!DATA!"  , DtoC( Date() ) )
cMensagem := StrTran( cMensagem, "!HORA!"  , Time()         )
cMensagem := StrTran( cMensagem, CRLF, '' )


// Geracao do menu
cAux := ''
cMenu := ''
cNomeMenu := ''
For nI := 1 To Len( aConver )
	cNomeMenu := Iif( Empty( cNomeMenu ), aConver[nI][ACNVFONTE], cNomeMenu )  // Pega o nome do primeiro fonte
	If !Empty( aConver[nI][ACNVFONTE] )
		cMenu += '            <MenuItem Status="Enable">' + CRLF
		cMenu += '                <Title lang="pt">' + aConver[nI][ACNVDESCMENU] + '</Title>' + CRLF
		cMenu += '                <Title lang="es">' + aConver[nI][ACNVDESCMENU] + '</Title>' + CRLF
		cMenu += '                <Title lang="en">' + aConver[nI][ACNVDESCMENU] + '</Title>' + CRLF
		cMenu += '                <Function>' + aConver[nI][ACNVFONTE] + '</Function>' + CRLF
		cMenu += '                <Type>1</Type>' + CRLF
		cMenu += '                <Tables>' + aConver[nI][ACNVTABPRO] + '</Tables>' + CRLF
		cMenu += '                <Access>xxxxxxxxxx</Access>' + CRLF
		cMenu += '                <Module>76</Module>' + CRLF
		cMenu += '                <Owner>0</Owner>' + CRLF
		cMenu += '            </MenuItem>' + CRLF
	EndIf
Next

If !Empty( cNomeMenu )
	cAux := MemoRead( cDirModelo + 'menu.xnu'  )
	cAux := StrTran( cAux, '!ITENSMENU!', cMenu )
	MemoWrite( cDir + cNomeMenu + '.xnu', cAux )
	cAnexo += ( ';' + cDir + cNomeMenu + '.xnu' )
EndIf


//
// Update
//
If !Empty( cUpdPrw )
	cAnexo += cUpdPrw
EndIf

TelaMail( "Ernani Forastieri", "ernani@totvs.com.br",, "Conversใo Tabelas SisJuri x Protheus " + Upper( cDesenv ), cAnexo, cMensagem, aDesenv )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProxAlias บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pega proximo Alias Protheus                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProxAlias( cTabPro )
Local aArea     := GetArea()
Local cRet      := ''
Local cQuery    := ''
Local cTmp      := ''

Default cTabPro := ''

If Empty( cTabPro )
	cQuery    += "SELECT ISNULL( MIN( TABPRO ) , '   ' ) PROXIMO FROM TABIMPORT "
	cQuery    += " WHERE TABBCS IS NULL"
	cTmp := GetNextAlias()
	cTmp := oDbExterno:NewAlias( cQuery, cTmp )
	cRet := (cTmp)->PROXIMO
	(cTmp)->( dbCloseArea() )
Else
	cRet := cTabPro
EndIf

RestArea( aArea )
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProxFonteบAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pega proximo Fonte Protheus                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProxFonte( cFonte )
Local aArea     := GetArea()
Local cRet      := ''
Local cQuery    := ''
Local cTmp      := ''
Local cAux      := ''

Default cFonte  := ''

If Empty( cFonte )
	cQuery    += "SELECT ISNULL( MAX( ROTINA ), 'JURA000' ) ULTIMO FROM TABIMPORT "
	//cQuery    += " WHERE TABBCS IS NULL"
	cTmp := GetNextAlias()
	cTmp := oDbExterno:NewAlias( cQuery, cTmp )
	
	cAux := (cTmp)->ULTIMO
	
	If Empty( (cTmp)->ULTIMO )
		cAux := 'JURA000'
	EndIf
	
	cRet := SOMA1OLD( Expressao( cAux) )
	
	(cTmp)->( dbCloseArea() )
	
Else
	cRet := cFonte
	
EndIf

RestArea( aArea )
Return Expressao( cRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TipoProt บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Define o tipo para Protheus                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TipoProt( cTipo )
Local cRet := ''

cTipo := Expressao( cTipo )

If     cTipo $ 'VARCHAR/VARCHAR2/CHAR/CARACTER'
	cRet := 'C'
ElseIf cTipo $ 'NUMBER/FLOAT'
	cRet := 'N'
ElseIf cTipo $ 'LONG LONG RAW/CLOB/MEMO'
	cRet := 'M'
ElseIf cTipo $ 'DATE/DATA'
	cRet := 'D'
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TrataStr บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tratamente de strings tirando acentos e acertando CASE     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TrataStr( cString, lFazTrim, lFazUpper )
Local   cRet := ''

Default lFazTrim  := .T.
Default lFazUpper := .T.

cRet := OemToAnsi( NoAcento( LimpaCpo( cString ) ) )

If lFazTrim
	cRet := AllTrim( cRet )
EndIf

If lFazUpper
	cRet := Upper( cRet )
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณTxtToArrayบ Autor ณ Ernani Forastieri  บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera Array conforme mensagem quebrando por linha           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TxtToArray( cString, nTamanho, lQuebra )
Local lContinua := .T.
Local aTexto    := {}
Local cTexto    := AllTrim( cString )
Local nBranco   := " "
Local cLinha    := ''
Local xQuebra   := CRLF
Local nQuebra   := 0
Local nI        := 0
Local aAuxTXT      := {}

Default lQuebra  := .T.
Default nTamanho := 40

If lQuebra .AND. At( xQuebra, cTexto ) > 0
	nQuebra := At( xQuebra, cTexto )
	
	While nQuebra > 0
		cLinha  := SubStr( cTexto, 1, nQuebra-1 )
		aAdd( aAuxTXT, cLinha )
		cTexto  := SubStr( cTexto, nQuebra + 2 )
		nQuebra := At( xQuebra, cTexto )
	EndDo
	
	If Len( cTexto ) > 0
		aAdd( aAuxTXT, cTexto )
		cTexto := Stuff( cTexto, 1, nTamanho, '' )
	EndIf
	
	cLinha := ''
	
Else
	aAdd( aAuxTXT, cTexto )
	
EndIf


For nI := 1 To Len( aAuxTXT )
	
	cTexto    := aAuxTXT[nI]
	lContinua := .T.
	cLinha    := ''
	
	While lContinua
		nBranco := At( " ", cTexto )
		If nBranco <= nTamanho
			If ( Len( cLinha ) + nBranco ) <= nTamanho
				If nBranco > 0
					cLinha += SubStr( cTexto, 1, nBranco )
					cTexto := Stuff( cTexto, 1, nBranco, '' )
				Else
					If Len( cLinha ) > 0
						If Len( cLinha + cTexto ) >= nTamanho
							aAdd( aTexto, cLinha )
							cLinha := ''
						EndIf
					EndIf
					cLinha += SubStr( cTexto, 1, nTamanho )
					cTexto := Stuff( cTexto, 1, nTamanho, '' )
					aAdd( aTexto, cLinha )
					cLinha := ''
				EndIf
			Else
				aAdd( aTexto, cLinha )
				cLinha := ''
			EndIf
			
		Else
			
			If nBranco > nTamanho .OR. ( Len( cLinha ) + nbranco ) > nTamanho
				aAdd( aTexto, cLinha )
				cLinha := ''
				cLinha += SubStr( cTexto, 1, nTamanho )
				aAdd( aTexto, cLinha )
				cLinha := ''
				cTexto := Stuff( cTexto, 1, nTamanho, '' )
				
			Else
				cLinha += SubStr( cTexto, 1, nTamanho )
				
			EndIf
			
			If Len( cLinha ) > 0
				aAdd( aTexto, cLinha )
				cLinha := ''
				cTexto := Stuff( cTexto, 1, nTamanho, '' )
			EndIf
			
		EndIf
		
		If Len( cTexto ) == 0
			lContinua := .F.
		EndIf
		
	End
	
	If Len( cLinha ) > 0
		aAdd( aTexto, cLinha )
		cLinha := ''
		cTexto := Stuff( cTexto, 1, nTamanho, '' )
	EndIf
	
Next

If Len( aTexto ) == 0
	aTexto := { ' ' }
EndIf

Return aClone( aTexto )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณLimpaCpo  บAutor  ณErnani Forastieri   บ Data ณ  10/10/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para "limpar" o campo                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LimpaCpo( cCpoLmp )
Local cAcentos  := "็ว€แ้ํ๓๚มษอำฺโ๊๎๔๛ยสฮิÛเ้ํ๓๚มษอำฺไ๋๏๖üฤหฯึÜใ๕รีภล… ฆๅศ่ฬกาึ“”•ขง๐ูฃ๙ั๑$þ๗Ýฐบชฌ"
Local cAcSubst  := "cCCcaeiouAEIOUaeiouAEIOUaeiouAEIOUaeiouAEIOUaoAOAAAAaaaaaaEEeeeIiiOOooooooUuuuNnScoiooaq"
Local nI        := 0
Local nPos      := 0

cCpoLmp := AllTrim( cCpoLmp )
//cCpoLmp := NoAcento( OemToAnsi( cCpoLmp ) )

// Troca Acentos
For nI := 1 To Len( cCpoLmp )
	If ( nPos := At( SubStr( cCpoLmp, nI, 1 ) , cAcentos ) ) > 0
		cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + SubStr( cAcSubst, nPos, 1 ) +  SubStr( cCpoLmp, nI + 1 )
	EndIf
Next

Return cCpoLmp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Mascara  บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Define mascara para campos numericos                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Mascara( nTam, nDec )
Local cInt   := ''
Local cDec   := ''
Local nAux   := 0
Local nInt   := 0
Local nResto := 0

Default nTam := 16
Default nDec := 2

cDec := Replicate( '9', nDec )

nAux := nTam - nDec - 1

nInt   := Int( nAux / 3 )
nResto := Mod( nAux , 3 )

cInt   := Replicate( '9'   , nResto )
cInt   += Replicate( ',999', nInt   )
cInt   := IIf( SubStr( cInt, 1, 1 ) == ',', SubStr( cInt, 2 ) , cInt )

Return '@E ' + cInt + IIf( !Empty( cDec ) , '.' + cDec, '' )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TrataPertบAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Trata PERTENCE do dicionario                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TrataPert( cBox )
Local aAux := StrToArray( StrTran( cBox, ',', ';' ), ';' )
Local nI   := 0
Local cRet := ''

For nI := 1 To Len( aAux )
	cRet += SubStr( Expressao( AllTrim( aAux[nI] ) ) , 1, 1 )
Next

Return 'Pertence("' + cRet + '") '


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTrataValidบAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Trata VALID    do dicionario                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TrataValid( cOwner, cTabBCS, cAliasPro, cValid, lOk )
//Local aArea   := GetArea()
//Local cRet    := ''
//Local cTabela := ''
Local cString := StrTran( Expressao( cValid ), ' ', '' )

Return cString


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MsgLog   บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagens de LOG em arquivo, tela e console                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MsgLog( cMsg, lTela )
Local cAux := TrataStr( cMsg, .F., .F.  )

Default lTela := .F.

AutoGrLog( cAux )
AutoGrLog( ' ' )
ConOut( '[' + SubStr( DtoC( Date() ), 1, 5 ) + ' ' + SubStr( Time(), 1, 5 ) + '] ' + cAux )
Alert( cMsg )

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TrataTam บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Trata TAMANHO do dicionario                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TrataTam( cTipo, nTam1, nTam2, nDec, nNovoTam, nNovoDec )

nDec := IIf( ValType( nDec ) == 'N', nDec, Val( nDec ) )

If     cTipo == 'C'
	nNovoTam := Min( nTam1, 500 )
	nNovoDec := 0
	
ElseIf cTipo == 'N'
	nNovoTam := Min( nTam2 + 1, 16 )
	nNovoDec := Max( Min( 15 - nNovoTam, nDec ), 0 )
	
ElseIf cTipo == 'M'
	nNovoTam := 10
	nNovoDec := 0
	
ElseIf cTipo == 'D'
	nNovoTam := 8
	nNovoDec := 0
	
Else
	nNovoTam := nTam1
	nNovoDec := nDec
	
EndIf

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ParseCpoTab( cOwner, cTabBCS, cAliasPro, aCampos, cString, lOk, lRet, lSetError )
Local aArea  := GetArea()
Local aAux   := {}
Local nI     := 1
Local cRet   := ''

cString := StrTran( cString, "“", '"' )
cString := StrTran( cString, "”", '"' )
cString := StrTran( cString, CHR(160), '' )
cString := TrataFVal( cString )

aAux    := StrToArray( cString, ',' )


For nI := 1 To Len(aAux)
	aAux[nI] := PCpoTab( cOwner, cTabBCS, cAliasPro, aCampos, aAux[nI], @lOk, @lRet, lSetError )
Next

aEval(aAux , {|x,y| cRet += IIf( y>1, ',', '' ) + x } )

RestArea( aArea )
Return cRet



Static Function PCpoTab( cOwner, cTabBCS, cAliasPro, aCampos, cString, lOk, lRet, lSetError )
Local aArea      := GetArea()

Local nI         := 0
Local nCt        := 0
Local aPosMalha  := {}
Local aPosPerc   := {}
Local aTabs      := {}
Local aCpos      := {}
Local nPos       := 0
Local nPosIni    := 1
Local cNomeOwner := cOwner
Local cNomeTab   := cTabBCS
Local cTabs      := ''
Local cCpo       := ''
Local cAux       := ''
Local cAux2      := ''
Local cQuery     := ''
Local cTmp       := ''

Default cOwner    := ''
Default cString   := ''
Default lSetError := .F.

If Empty( cString )
	Return cString
EndIf

cString := StrTran( cString, "“", '"' )
cString := StrTran( cString, "”", '"' )

//cString := TrataFVal( cString )

//
// Tabelas
//
aPosPerc  := AtAll( '%', cString )

If !Par( Len( aPosPerc ) )
	If lSetError
		MsgLog( 'Faltando caracter "%" em nomes de tabelas.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / String: [' + AllTrim( cString ) + ']', .T. )
		lOk  := .F.
		lRet := .F.
	EndIf
EndIf

aTabs := {}
cTabs := ''

For nI := 1 To Int( Len( aPosPerc ) / 2 ) * 2 Step 2
	cAux := AllTrim( SubStr( cString, aPosPerc[nI]+1 , aPosPerc[nI+1]  - aPosPerc[nI] -1 ) )
	
	//cNomeOwner := If(  '.' $ cAux, SubStr( cAux, 1, At( '.', cAux ) - 1 ), cOwner )
	//cNomeTab   := If(  '.' $ cAux, SubStr( cAux, At( '.', cAux ) + 1 ), cAux )
	ParseNTab( cAux, @cNomeOwner, @cNomeTab, cOwner, cAux )
	
	If aScan( aTabs, { |x| Expressao( x[1] ) == Expressao( cNomeTab ) } ) == 0
		aAdd( aTabs, { Upper( cNomeTab ), cNomeTab, IIf( Expressao( cNomeTab ) == Expressao( cTabBCS ), cAliasPro, '' ), Upper( cNomeOwner ) }  )
		cTabs += aTabs[ Len( aTabs ) ][1]  + ', '
	EndIf
	
Next

cTabs := SubStr( cTabs, 1, Len( cTabs ) - 2 )


//
// Campos
//
aPosMalha := AtAll( '#', cString )

If !Par( Len( aPosMalha ) )
	If lSetError
		MsgLog( 'Faltando caracter "#" em nomes de campos.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / String: [' + AllTrim( cString ) + ']', .T. )
	EndIf
EndIf


aCpos := {}
cCpos := ''

For nI := 1 To Int( Len( aPosMalha ) / 2 ) * 2 Step 2
	cAux  := AllTrim( SubStr( cString, aPosMalha[nI]+1 , aPosMalha[nI+1]  - aPosMalha[nI] -1 ) )
	
	ParseNCpo( cAux, @cNomeOwner, @cNomeTab, @cAux, cOwner, cTabBCS, cAux )
	
	If aScan( aCpos, { |x| AllTrim( x[1] ) == Expressao( cAux ) } ) == 0
		
		cAux2 := ''
		If ( nPos := aScan( aCampos, { |x| Expressao( x[2] ) == Expressao( cAux ) } ) ) > 0
			cAux2 := AllTrim( aCampos[nPos][1] )
		EndIf
		
		If  SubStr( cString, aPosMalha[nI] - 2, 2 ) == '->' ;
			.AND. !( Upper( SubStr( cString, aPosMalha[nI] - 3, 3 ) ) == 'M->' .AND. SubStr( cString, aPosMalha[nI] - 4, 1 ) $ ( '+-*/,()&$ ^' + '"' + "'" ) ) .AND. aPosMalha[nI] > 4 // Tem -> mas nao eด campo M->
			cNomeTab   := AteCarac( '%', SubStr( cString, 1, aPosMalha[nI] - 4 ), .T. )
			cNomeOwner := If(  '.' $ cNomeTab, SubStr( cNomeTab, 1, At( '.', cNomeTab ) - 1 ), cOwner )
			cNomeTab   := If(  '.' $ cNomeTab, SubStr( cNomeTab, At( '.', cNomeTab ) + 1 ), cNomeTab )
		EndIf
		
		aAdd( aCpos, { Upper( cAux ), cAux, cAux2, cNomeOwner, cNomeTab }  )
		cCpos += aCpos[ Len( aCpos ) ][1]  + ', '
		
	EndIf
	
Next

cCpos := SubStr( cCpos, 1, Len( cCpos ) - 2 )


If Len( aTabs ) > 0
	cQuery := ""
	cQuery += "SELECT
	cQuery += " ISNULL( ALI.[TABBCS], '' ) TABBCS,
	cQuery += " ISNULL( ALI.[TABPRO], '' ) TABPRO
	cQuery += "   FROM TABIMPORT ALI
	cQuery += "  WHERE ALI.TABBCS  IS NOT NULL "
	cQuery += "    AND ("
	cAux := ''
	For nI := 1 To Len( aTabs )
		cQuery += cAux + "( ALI.OWNERBCS = '" + aTabs[nI][4] + "' AND ALI.TABBCS = '" + aTabs[nI][1] + "' ) "
		cAux := ' OR '
	Next
	cQuery += " )"
	
	cTmp := GetNextAlias()
	cTmp := oDbExterno:NewAlias( cQuery, cTmp )
	
	While !(cTmp)->( EOF() )
		If ( nPos := aScan( aTabs, { |x| x[1] == AllTrim( (cTmp)->TABBCS ) } ) ) > 0
			If Empty( aTabs[nPos][3] )
				aTabs[nPos][3] := AllTrim( (cTmp)->TABPRO )
			EndIf
		EndIf
		(cTmp)->( dbSkip() )
	End
	(cTmp)->( dbCloseArea() )
	
	For nI := 1 to Len( aTabs )
		If !Empty( aTabs[nI][3] )
			cString := ExprTran( cString, '%' + aTabs[nI][4] + '.' + aTabs[nI][2] + '%', aTabs[nI][3] )
			cString := ExprTran( cString, '%' + aTabs[nI][2] + '%', aTabs[nI][3] )
		EndIf
	Next
EndIf

If Len( aCpos ) > 0
	cQuery := ""
	cQuery += "SELECT "
	cQuery += " ISNULL( CPO.[CAMPOBCS], '' ) CAMPOBCS,  "
	cQuery += " ISNULL( CPO.[CAMPOPRO], '' ) CAMPOPRO   "
	cQuery += "   FROM CPOIMPORT CPO "
	cQuery += "  WHERE CPO.CAMPOBCS IS NOT NULL "
	cQuery += "    AND (
	cAux := ''
	For nI := 1 To Len( aCpos )
		cQuery += cAux + "( CPO.OWNERBCS = '" + Upper( aCpos[nI][4] ) + "' AND CPO.TABBCS = '" + Upper( aCpos[nI][5] ) + "' AND CPO.CAMPOBCS = '" + Upper(  StrTran( StrTran( aCpos[nI][1]  ,'"',''),"'",'' ) ) + "' ) "
		cAux := ' OR '
	Next
	cQuery += " )"
	
	cTmp := GetNextAlias()
	cTmp := oDbExterno:NewAlias( cQuery, cTmp )
	
	While !(cTmp)->( EOF() )
		If ( nPos := aScan( aCpos, { |x| x[1] == AllTrim( (cTmp)->CAMPOBCS ) } ) ) > 0
			If Empty( aCpos[nPos][3] )
				aCpos[nPos][3] := AllTrim( (cTmp)->CAMPOPRO )
			EndIf
		EndIf
		(cTmp)->( dbSkip() )
	End
	(cTmp)->( dbCloseArea() )
	
	For nI := 1 to Len( aCpos )
		If !Empty( aCpos[nI][3] )
			cString := ExprTran( cString, '#' + aCpos[nI][4] +'.' + aCpos[nI][5] + '.' + aCpos[nI][2] + '#', aCpos[nI][3] )
			cString := ExprTran( cString, '#' + aCpos[nI][5] +'.' + aCpos[nI][2] + '#' , aCpos[nI][3] )
			cString := ExprTran( cString, '#' + aCpos[nI][2] +'#' , aCpos[nI][3] )
		EndIf
	Next
EndIf

cRet := cString

If '%' $ cRet
	If lSetError
		MsgLog( 'Nใo foi possํvel parsear nome de alguma tabela.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / String: [' + AllTrim( cRet ) + ']', .T. )
		lOk  := .F.
		lRet := .F.
	EndIf
EndIf


If '#' $ cRet
	If lSetError
		MsgLog( 'Nao foi possํvel parsear nome de algum campo.' + CRLF  + 'Owner: [' + cOwner + '] /  Tabela: [' + cTabBCS + '] / String: [' + AllTrim( cRet ) + ']', .T. )
		lOk  := .F.
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtAll( cCarac, cString )
Local aRet    := {}
Local nPos    := 0
Local nPosIni := 1

While ( nPos := At( cCarac, cString, nPosIni ) ) > 0
	aAdd( aRet, nPos )
	nPosIni := nPos + 1
End

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Expressao( cString )
Return Upper( AllTrim( cString ) )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//Static Function ContemExpr( cBuscado, cString )
//Return ( At( Expressao( cBuscado ), Expressao( cString ) ) > 0 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Par( nValor )
Default nValor := 0
Return ( Mod( nValor, 2 ) == 0 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExprTran( cString, cDe, cPara )
Local cStrMaiusc   := ''
Local aOcorrencias := {}

While .T.
	cStrMaiusc   := Expressao( cString )
	aOcorrencias := AtAll( Expressao(cDe), cStrMaiusc )
	
	If Len( aOcorrencias ) == 0
		Exit
	EndIf
	
	cString := StrTran( cString, SubStr( cString, aOcorrencias[1], Len( cDe ) ), cPara )
End

Return cString


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AteCarac( cCarac, cString, lInverso )
Local cRet := ''
Local nI   := 0

Default cCarac   := ''
Default cString  := ''
Default lInverso := .F.

If lInverso
	For nI := Len( cString ) To 1 Step -1
		If SubStr( cString, nI, 1 ) == cCarac
			Exit
		EndIf
		cRet := SubStr( cString, nI, 1 ) + cRet
	Next
Else
	For nI := 1 To Len( cString )
		If SubStr( cString, nI, 1 ) == cCarac
			Exit
		EndIf
		cRet += SubStr( cString, nI, 1 )
	Next
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ SELARQ   บAutor  ณErnani Forastieri   บ Data ณ  10/10/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina auxiliar para selecao do arquivo                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelArq()
Local cRet := cGetFile( "Planilha Excel (*.xls)|*.xls", "Selecione o Arquivo", ,"D:\PLANILHAS\" , .T., GETF_NETWORKDRIVE+GETF_LOCALFLOPPY+GETF_LOCALHARD)
cRet := AllTrim( cRet)
Return  cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ EnvMail  บAutor  ณErnani Forastieri   บ Data ณ  26/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina Generica de Envio de E-mail                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EnvMail( cDe, cPara, cCc, cAssunto, cAnexo, cMsg )
Local lResulConn := .T.
Local lResulsend := .T.
Local cError     := ''
Local cServer    := Trim( GetMV( 'MV_RELSERV',, '' ) )  // smtp.dominio.com.br ou 200.181.100.51
Local cEmail     := Trim( GetMV( 'MV_RELACNT',, '' ) )  // fulano@dominio.com.br
Local cPass      := Trim( GetMV( 'MV_RELPSW' ,, '' ) )  // senha
Local lAuth      :=       GetMV( 'MV_RELAUTH',, .F.  )  // Tem Autenticacao ?
Local cContAuth  := Trim( GetMV( 'MV_RELACNT',, '' ) )  // Conta Autenticacao
Local cPswAuth   := Trim( GetMV( 'MV_RELAPSW',, '' ) )  // Senha Autenticacao
Local lRet       := .T.
Local nA         := 0
Local cFrom      := ''

Default cMsg       := ''

If Empty( cServer ) .AND. Empty( cEmail ) .AND. Empty( cPass )
	lRet := .F.
	cMsg := 'Nใo foram definidos um ou mais parโmetros de configura็ใo para envio de e-mail pelo Protheus.'
	
	ConOut( cMsg )
	
	If !IsBlind()
		ApMsgStop( cMsg, cAssunto )
	EndIf
	
	Return lRet
EndIf

cDe      := IIf( cDe == NIL, GetMV( 'ES_REMMAIL',, 'Rotinas de Importa็ใo/Exporta็ใo de Arquivos'), AllTrim( cDe ) )
cDe      := IIf( Empty( cDe ), cEmail, cDe )
cPara    := AllTrim( cPara )
cCC      := AllTrim( cCC )
cAssunto := IIf( Empty( cAssunto), '<sem assunto>', AllTrim( cAssunto ) )
cAnexo   := AllTrim( cAnexo )
cAnexo   := IIf(  Left( cAnexo, 1 ) == ';', SubStr( cAnexo, 2 )                  , cAnexo )
cAnexo   := IIf( Right( cAnexo, 1 ) == ';', SubStr( cAnexo, 1, Len( cAnexo) - 1 ), cAnexo )

If lAuth
	If Empty( cContAuth ) .OR. Empty( cPswAuth )
		lRet := .F.
		cMsg := 'Nใo foram definidos conta ou senha de autentica็ใo para envio de e-mail pelo Protheus.'
		
		ConOut( cMsg )
		
		If !IsBlind()
			ApMsgStop( cMsg, cAssunto )
		EndIf
		
		Return lRet
	EndIf
EndIf

CONNECT SMTP SERVER cServer ACCOUNT cEmail PASSWORD cPass RESULT lResulConn

If !lResulConn
	lRet := .F.
	
	GET MAIL ERROR cError
	cMsg := 'Falha na conexใo para envio de e-mail ( ' + cError + ' ) '
	ConOut( cMsg )
	
	If !IsBlind()
		ApMsgStop( cMsg, cAssunto )
	EndIf
	
	Return lRet
EndIf

If lAuth
	//
	// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	//
	If !( lRet := MailAuth( cContAuth, cPswAuth )   )
		//
		// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
		// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
		//
		If !lRet
			nA        := At( '@', cContAuth )
			cContAuth := If( nA > 0, SubStr( cContAuth, 1, nA - 1 ), cContAuth )
			
			If !( lRet  := MailAuth( cContAuth, cPswAuth ) )
				lRet := .F.
				cMsg := 'Nใo conseguiu autenticar conta de e-mail ( ' + cContAuth + ' ) '
				
				ConOut( cMsg )
				
				If !IsBlind()
					ApMsgAlert( cMsg )
				EndIf
				
				DISCONNECT SMTP SERVER
				
				Return lRet
			EndIf
			
		EndIf
	EndIf
EndIf

cFrom := cDe
If AllTrim( Lower( cDe ) ) <> AllTrim( Lower( cEmail ) )
	cFrom := AllTrim( cDe ) + ' <' + AllTrim( cEmail ) + '>'
EndIf

If      Empty( cCc ) .AND.  Empty( cAnexo )
	SEND MAIL FROM cFrom TO cPara SUBJECT cAssunto BODY cMsg RESULT lResulSend
	
ElseIf  Empty( cCc ) .AND. !Empty( cAnexo )
	SEND MAIL FROM cFrom TO cPara SUBJECT cAssunto BODY cMsg ATTACHMENT cAnexo RESULT lResulSend
	
ElseIf !Empty( cCc ) .AND.  Empty( cAnexo )
	SEND MAIL FROM cFrom TO cPara CC cCc SUBJECT cAssunto BODY cMsg RESULT lResulSend
	
Else
	SEND MAIL FROM cFrom TO cPara CC cCc SUBJECT cAssunto BODY cMsg ATTACHMENT cAnexo RESULT lResulSend
	
EndIf

If !lResulSend
	GET MAIL ERROR cError
	lRet := .F.
	cMsg := 'Falha no envio do e-mail ( ' + cError + ' ) '
	
	ConOut( cMsg )
	
	If !IsBlind()
		ApMsgStop( cMsg, cAssunto )
	EndIf
	
Else
	ConOut( 'Enviado e-mail Para: [' + cPara    + ']'  )
	ConOut( '            Assunto: [' + cAssunto + ']'  )
	
EndIf

DISCONNECT SMTP SERVER

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TelaMail บ Autor ณ Ernani Forastieri บ Data  ณ  26/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Teste de envio de e-mail                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TelaMail(cDe, cPara, cCc, cAssunto, cAnexo, cMsg, aDesenv )

Local oDlg     := NIL
Local cMask    := 'Todos os arquivos ( *.* ) | *.* | '
Local oMsg     := NIL
Local cFrom    := ''
Local aCombo   := {}


aEval( aDesenv, { |x|  aAdd( aCombo, AllTrim( x[1] ) + ' ' + AllTrim( x[2] ) ) } )
/*
aAdd( aCombo, 'Ernani Forastieri <ernani@totvs.com.br>' )
aAdd( aCombo, 'Clovis Eduardo Teixeira dos Santos <clovis.teixeira@totvs.com.br> ' )
aAdd( aCombo, 'David Gon็alves Fernandes <david.fernandes@totvs.com.br>' )
aAdd( aCombo, 'Fabio Crespo Arruda <fabio.arruda@totvs.com.br> ' )
aAdd( aCombo, 'Felipe Bonvicini Conti <felipe.conti@totvs.com.br> ' )
aAdd( aCombo, 'Juliana Iwayama Velho <juliana.velho@totvs.com.br> ' )
aAdd( aCombo, 'Raphael Zei Cartaxo Silva <raphael.zei@totvs.com.br>' )
aAdd( aCombo, 'Ricardo Cardoso Ribeiro <ricardo.ribeiro@totvs.com.br>' )
aAdd( aCombo, 'Romeu Calmon Braga Mendon็a <romeu.mendonca@totvs.com.br>  ' )
aAdd( aCombo, 'Ronaldo dos Santos <ronaldo.santos@totvs.com.br>' )
*/
cDe      := PadR( cDe     , 300  )
cPara    := PadR( cPara   , 300  )
cCc      := PadR( 'Ernani Forastieri <ernani@totvs.com.br>', 300 )
cAssunto := PadR( cAssunto, 300  )
cAnexo   := PadR( cAnexo  , 1023 )


DEFINE MsDialog oDlg Title cAssunto From 0, 0 TO 530, 600 Of oDlg Pixel

@   3,  3 Say 'De'          Size  40, 7 Pixel Of oDlg
@  15,  3 Say 'Para'        Size  40, 7 Pixel Of oDlg
@  27,  3 Say 'Cc'          Size  40, 7 Pixel Of oDlg
@  39,  3 Say 'Assunto'     Size  40, 7 Pixel Of oDlg
@  51,  3 Say 'Anexo'       Size  40, 7 Pixel Of oDlg
@  63,  3 Say 'Mensagem'    Size  40, 7 Pixel Of oDlg

@   2, 45 MSGet cDe      Picture '@' Size 248, 8 Pixel Of oDlg
//@  14, 45 MSGet cPara    Picture '@' Size 248, 8 Pixel Of oDlg
cParaAux := AllTrim( cPara )
@  14, 45 ComboBox oCombo VAR cPara ITEMS aCombo Size 248, 8 Pixel Of oDlg On Change testex( @cPara, @cParaAux, oCombo, oDlg )
@  26, 45 MSGet cCc      Picture '@' Size 248, 8 Pixel Of oDlg
@  38, 45 MSGet cAssunto Picture '@' Size 248, 8 Pixel Of oDlg
@  50, 45 MSGet cAnexo   Picture '@' Size 230, 8 Pixel Of oDlg

//@ 134, 280 Button '...'      Size 13, 11 Pixel Of oDlg ;
//Action cAnexo := PegaAnexo( cMask, cAnexo )
//@  64, 45 Get oMsg Var cMsg MEMO Size 248,170 Pixel Of oDlg

@  64,  45 ScrollBox oScroll Size 170,248 Pixel Of oDlg
@   5,   0 Say oMsg Var cMsg HTML Size 400,1000 Pixel Of oScroll

@ 250, 213 Button '&Enviar'    Size 36, 13 Message 'Enviar E-Mail' Pixel Action EnviarMail( cDe, cPara, cCc, cAssunto, cAnexo, cMsg )
@ 250, 258 Button '&Abandonar' Size 36, 13 Message 'Abandonar'     Pixel Action oDlg:End()

Activate MsDialog oDlg Centered

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EnviarMail( cDe, cPara, cCc, cAssunto, cAnexo, cMsg )

If EnvMail( cDe, cPara, cCc, cAssunto, cAnexo, cMsg )
	MsgInfo( 'E-mail enviado com sucesso.' )
Else
	Alert( 'Erro ao enviar e-mail.' )
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CabLog()
AutoGrLog( Replicate('-', 78) )
AutoGrLog( Titulo )
AutoGrLog( Replicate('-', 78) )
AutoGrLog( 'Empresa/Filial .....: ' + cEmpAnt + '/' + cFilAnt )
AutoGrLog( 'Nome Empresa .......: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) )
AutoGrLog( 'Nome Filial ........: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) )
AutoGrLog( 'DataBase ...........: ' + DtoC( dDataBase ) )
AutoGrLog( 'Data/Hora ..........: ' + DtoC( Date() ) + ' / ' + Time() )
AutoGrLog( 'Environment ........: ' + GetEnvServer() )
AutoGrLog( 'RootPath ...........: ' + GetSrvProfString( 'RootPath', '' ) )
AutoGrLog( 'StartPath ..........: ' + GetSrvProfString( 'StartPath', '' ) )
AutoGrLog( 'Versao .............: ' + GetVersao(.T.) )
AutoGrLog( 'Modulo .............: ' + GetModuleFileName() )
AutoGrLog( 'Usuario Microsiga ..: ' + __cUserId + ' ' +  cUsername )
AutoGrLog( 'Computer Name ......: ' + GetComputerName() )
AutoGrLog( 'ProcName(1)/FunName : ' + ProcName( 1 ) + ' / ' + FunName() )
AutoGrLog( Replicate('-', 78) )
AutoGrLog( ' ' )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ParseNTab( cString, cOwner, cTabBCS, cOwnDef, cTabDef  )
Local aAux := StrToArray( StrTran( cString,  '%', '' ), '.' )
Local nQtd := Len( aAux )

Default cOwnDef := ''
Default cTabDef := ''

If     nQtd >= 2
	cOwner  := Upper( aAux[1] )
	cTabBCS := Upper( aAux[2] )
	
ElseIf nQtd >= 1
	cOwner  := Upper( cOwnDef  )
	cTabBCS := Upper( aAux[1]  )
	
Else
	cOwner  := Upper( cOwnDef )
	cTabBCS := Upper( cTabDef )
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ParseNCpo( cString, cOwner, cTabBCS, cCpoBCS, cOwnDef, cTabDef, cCpoDef  )
Local aAux := StrToArray( StrTran( cString,  '#', '' ), '.' )
Local nQtd := Len( aAux )

Default cOwnDef := ''
Default cTabDef := ''
Default cCpoDef := ''

If     nQtd >= 3
	cOwner  := Upper( aAux[1] )
	cTabBCS := Upper( aAux[2] )
	cCpoBCS := Upper( aAux[3] )
	
ElseIf nQtd >= 2
	cOwner  := Upper( cOwnDef )
	cTabBCS := Upper( aAux[1] )
	cCpoBCS := Upper( aAux[2] )
	
ElseIf nQtd >= 1
	cOwner  := Upper( cOwnDef )
	cTabBCS := Upper( cTabDef )
	cCpoBCS := Upper( aAux[1] )
	
Else
	cOwner  := Upper( cOwnDef )
	cTabBCS := Upper( cTabDef )
	cCpoBCS := Upper( cCpoDef )
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ NomTabProบAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna  o nome da tabela PROTHEUS para uma tabela         บฑฑ
ฑฑบ          ณ SISJUR                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function NomTabPro( cOwner, cTabBCS, cNomeCampo )
Local aArea      := GetArea()
Local cQuery     := ''
Local cTmp       := ''
Local cRet       := ''

Default cNomeCampo := "TABPRO"

cQuery := ""
cQuery += " SELECT "
cQuery += " ISNULL( ALI.[" + cNomeCampo + "], '' ) RESULTADO "
cQuery += "   FROM TABIMPORT ALI "
cQuery += "  WHERE ALI.OWNERBCS = '" + Upper( AllTrim( cOwner  ) ) + "' "
cQuery += "    AND ALI.TABBCS   = '" + Upper( AllTrim( cTabBCS ) ) + "' "

cTmp := GetNextAlias()
cTmp := oDbExterno:NewAlias( cQuery, cTmp )
cRet := (cTmp)->RESULTADO
(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return cRet

/*************************************************/
Static Function NomCpoPro( cOwner, cTabBCS, cCpoBCS, cNomeCampo )
Local aArea      := GetArea()
Local cQuery     := ''
Local cTmp       := ''
Local cRet       := ''

Default cNomeCampo := "CAMPOPRO"

cQuery := ""
cQuery += "SELECT "
cQuery += " ISNULL( CPO.[" + cNomeCampo + "], '' ) RESULTADO "
cQuery += "   FROM CPOIMPORT CPO "
cQuery += "  WHERE CPO.OWNERBCS = '" + Upper( cOwner   ) + "' "
cQuery += "    AND CPO.TABBCS   = '" + Upper( cTabBCS  ) + "' "
cQuery += "    AND CPO.CAMPOBCS = '" + Upper( cCpoBCS  ) + "' "

cTmp := GetNextAlias()
cTmp := oDbExterno:NewAlias( cQuery, cTmp )
cRet := IIf( Empty( (cTmp)->RESULTADO ), cCpoBCS, (cTmp)->RESULTADO )
(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TrataFValบAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Trata o GetAdvFVal                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TrataFVal( cString )
Local cAux  := ''
Local aPos  := {}
Local cRet  := cString
Local nPos  := 0

If ( nPos := AtExpr( 'GETADVFVAL', cString ) ) > 0
	
	cGetAdvfVal := AteCarac( ')', SubStr( cString, nPos ) )
	aAux := StrToArray( cGetAdvfVal, ',' )
	
	If Len( aAux ) > 0
		cAux  := AllTrim( StrTran( aAux[1], "'", '"' ) )
		aPos  := AtAll( '"', aAux[1] )
		If Len( aPos ) >= 2  .and. At( '.', aAux[2] ) == 0 .and. At( '#', aAux[2] ) > 0
			cAux  := AllTrim( SubStr( cAux, aPos[1] + 1 , aPos[2] - aPos[1] - 1 ) )
			cRet  := StrTran( cString, AllTrim( aAux[2] ), Stuff( aAux[2], At( '#', aAux[2] ), 1, '#' + StrTran( cAux, '%', '' ) + '.' ) )
			
		Else
			cRet := cString
		EndIf
		
	EndIf
	
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtExpr( cCarac, cString )
Local nRet := 0

Default cCarac   := ''
Default cString  := ''

cAux    := ''
cAuxCar := Upper( cCarac  )
cAuxStr := Upper( cString )

nRet := At( cCarac, cString )

Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
Static Function RegToArray( cAlias, aVetor, lPosiciona, cTabela, nOrdem, cChave )
Local aArea := GetArea()
Local nI    := 1

Default cTabela := Alias()
Default nOrdem  := IndexOrd()
Default cChave  := &( IndexKey() )

//If cTabela <> NIL .AND. nOrdem <> nil cChave

For nI := 1 To (cAlias)->( FCount() )
aAdd( aVetor, (cAlias)->( FieldGet( nI ) ) )
Next

RestArea( aArea )
Return  aVetor
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CopyReg( cTabDe, cTabPara, lMesmaStru )
Local aArea   := GetArea()
Local aStruct := {}
Local nI      := 0

Default lMesmaStru := .F.

If lMesmaStru
	RecLock( cTabPara, .T. )
	For nI := 1 To (cTabPara)->( fCount() )
		(cTabPara)->( FieldPut( nI, (cTabDe)->( FieldGet( nI ) ) ) )
	Next
	MsUnLock()
Else
	aStruct := (cTabPara)->( dbStruct() )
	RecLock( cTabPara, .T. )
	//For nI := 1 To Len( aStruct )
	aEval( aStruct, { |x,y| (cTabPara)->( FieldPut( y, (cTabDe)->( FieldGet( (cTabDe)->( FieldPos ( x[1] ) ) ) ) ) )} )
	//                     	(cTabPara)->( FieldPut( nI, (cTabDe)->( FieldGet( (cTabDe)->( FieldPos ( aStruct[nI][1] ) ) ) ) ) )
	//Next
	MsUnLock()
EndIf


//RecLock( cTabPara, .T. )
//For nI := 1 To (cTabPara)->( FCount() )
//	(cTabPara)->( FieldPut( nI, (cTabDe)->( FieldGet( (cTabDe)->( FieldPos ( (cTabPara)->( FieldName( nI ) ) ) ) ) ) ) )
//Next
//MsUnLock()

RestArea( aArea )
Return  NIL
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GeraSX7( cCpoDest, cX3Relacao, cTmpSX7 )
Local aArea    := GetArea()
Local aParser  := {}
Local cSeq     := '001'
Local cX7Alias := ''
Local cX7Regra := ''
Local cX7Campo := ''
Local cRelacao := ''

cRelacao := Upper( cX3Relacao )

aParser := StrToArray( cRelacao, ',' )
aEval( aParser, { |x,y| aParser[y] := AllTrim( StrTran( x,' ', '' ) ) } )

If 'GETADVFVAL' $ cRelacao
	cX7Alias   := SubStr( aParser[2], At( '(', aParser[2] ) + 2, 3 )
	cX7Regra   := cX7Alias + '->'  + StrTran( StrTran( aParser[3], '"', "" ), "'", '' )
	cX7Campo   := StrTran( SubStr( aParser[4], At( ')', aParser[4] ) + 2 ) ,'M->',   '' )
	
	RecLock( cTmpSX7, .T. )
	(cTmpSX7)->X7_CAMPO   := cX7Campo
	(cTmpSX7)->X7_SEQUENC := cSeq
	(cTmpSX7)->X7_REGRA   := CapsFunc( cX7Regra )
	(cTmpSX7)->X7_CDOMIN  := cCpoDest
	(cTmpSX7)->X7_TIPO    := 'P'
	(cTmpSX7)->X7_SEEK    := 'S'
	(cTmpSX7)->X7_ALIAS   := cX7Alias
	(cTmpSX7)->X7_ORDEM   := Val( aParser[5] )
	(cTmpSX7)->X7_CHAVE   := CapsFunc( aParser[4] )
	(cTmpSX7)->X7_PROPRI  := 'S'
	MsUnlock()
	
ElseIf 'POSICIONE' $ cRelacao
	cX7Alias   := SubStr( aParser[2], At( '(', aParser[2] ) + 2, 3 )
	cX7Regra   := cX7Alias + '->'  + StrTran( StrTran( StrTran( aParser[5], '"', "" ), "'", '' ), ")", '' )
	cX7Campo   := SubStr( aParser[4], At( ')', aParser[4] ) + 2 )
	cX7Campo   := SubStr( cX7Campo, At( '->', cX7Campo ) + 2 )
	cX7Chave   := StrTran( aParser[4], SubStr( aParser[4], At( '->',  aParser[4] ) - 3, 5 ), 'M->' )
	
	RecLock( cTmpSX7, .T. )
	(cTmpSX7)->X7_CAMPO   := cX7Campo
	(cTmpSX7)->X7_SEQUENC := cSeq
	(cTmpSX7)->X7_REGRA   := CapsFunc( cX7Regra )
	(cTmpSX7)->X7_CDOMIN  := cCpoDest
	(cTmpSX7)->X7_TIPO    := 'P'
	(cTmpSX7)->X7_SEEK    := 'S'
	(cTmpSX7)->X7_ALIAS   := cX7Alias
	(cTmpSX7)->X7_ORDEM   := Val( aParser[3] )
	(cTmpSX7)->X7_CHAVE   := CapsFunc( cX7Chave )
	(cTmpSX7)->X7_PROPRI  := 'S'
	MsUnlock()
EndIf

RestArea( aArea )

Return { cX7Campo, cX7Alias }


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GeraSXB( cAlias, cTmpSXB )
Local cDescTab :=  ''
Local aCpoPK   := {}
Local cXBAlias := cAlias
Local cSeq     := '00'
Local nI       := 0

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cXBAlias ) )

aCpoPK := StrToArray( SX2->X2_UNICO, '+' )
aEval( aCpoPK, { |x,y| aCpoPK[y] := AllTrim( x ) } )

// Tipo 1
RecLock( cTmpSXB, .T. )
(cTmpSXB)->XB_ALIAS   := cXBAlias
(cTmpSXB)->XB_TIPO    := '1'
(cTmpSXB)->XB_SEQ     := '01'
(cTmpSXB)->XB_COLUNA  := 'DB'
(cTmpSXB)->XB_DESCRI  := SX2->X2_NOME
(cTmpSXB)->XB_DESCSPA := SX2->X2_NOMESPA
(cTmpSXB)->XB_DESCENG := SX2->X2_NOMEENG
(cTmpSXB)->XB_CONTEM  := cXBAlias
MsUnlock()


// Tipo 2
If Len( aCpoPK ) > 1
	SX3->( dbSetOrder( 2 ) )
	If SX3->( dbSeek( PadR( aCpoPK[2], 10 ) ) )
		// Tipo 2
		RecLock( cTmpSXB, .T. )
		(cTmpSXB)->XB_ALIAS   := cXBAlias
		(cTmpSXB)->XB_TIPO    := '2'
		(cTmpSXB)->XB_SEQ     := '01'
		(cTmpSXB)->XB_COLUNA  := '01'
		(cTmpSXB)->XB_DESCRI  := SX3->X3_TITULO
		(cTmpSXB)->XB_DESCSPA := SX3->X3_TITSPA
		(cTmpSXB)->XB_DESCENG := SX3->X3_TITENG
		(cTmpSXB)->XB_CONTEM  := ''
		MsUnlock()
	Endif
EndIf


// Tipo 2
If Len( aCpoPK ) > 1
	
	// Tipo 2
	RecLock( cTmpSXB, .T. )
	(cTmpSXB)->XB_ALIAS   := cXBAlias
	(cTmpSXB)->XB_TIPO    := '2'
	(cTmpSXB)->XB_SEQ     := '02'
	(cTmpSXB)->XB_COLUNA  := '01'
	(cTmpSXB)->XB_DESCRI  := 'Descricao'
	(cTmpSXB)->XB_DESCSPA := 'Descricao'
	(cTmpSXB)->XB_DESCENG := 'Descricao'
	(cTmpSXB)->XB_CONTEM  := ''
	MsUnlock()
	
EndIf


// Tipo 3
RecLock( cTmpSXB, .T. )
(cTmpSXB)->XB_ALIAS   := cXBAlias
(cTmpSXB)->XB_TIPO    := '3'
(cTmpSXB)->XB_SEQ     := '01'
(cTmpSXB)->XB_COLUNA  := '01'
(cTmpSXB)->XB_DESCRI  := 'Cadastra Nova'
(cTmpSXB)->XB_DESCSPA := 'Registra Nuevo'
(cTmpSXB)->XB_DESCENG := 'Add New'
(cTmpSXB)->XB_CONTEM  := '01'
MsUnlock()


// Tipo 4
cSeq := '00'

SX3->( dbSetOrder( 1 ) )
If SX3->( dbSeek( cXBAlias ) )
	nCt  := 0
	While  nCt < 3
		If !'_FILIAL' $ SX3->X3_CAMPO
			cSeq := Soma1( cSeq )
			RecLock( cTmpSXB, .T. )
			(cTmpSXB)->XB_ALIAS   := cXBAlias
			(cTmpSXB)->XB_TIPO    := '4'
			(cTmpSXB)->XB_SEQ     := '01'
			(cTmpSXB)->XB_COLUNA  := cSeq
			(cTmpSXB)->XB_DESCRI  := SX3->X3_TITULO
			(cTmpSXB)->XB_DESCSPA := SX3->X3_TITSPA
			(cTmpSXB)->XB_DESCENG := SX3->X3_TITENG
			(cTmpSXB)->XB_CONTEM  := SX3->X3_CAMPO
			MsUnlock()
		EndIf
		nCt++
		SX3->( dbSkip() )
	End
EndIf


// Tipo 4
cSeq := '00'

SX3->( dbSetOrder( 1 ) )
If SX3->( dbSeek( cXBAlias ) )
	nCt  := 0
	While  nCt < 3
		If !'_FILIAL' $ SX3->X3_CAMPO
			cSeq := Soma1( cSeq )
			RecLock( cTmpSXB, .T. )
			(cTmpSXB)->XB_ALIAS   := cXBAlias
			(cTmpSXB)->XB_TIPO    := '4'
			(cTmpSXB)->XB_SEQ     := '02'
			(cTmpSXB)->XB_COLUNA  := cSeq
			(cTmpSXB)->XB_DESCRI  := SX3->X3_TITULO
			(cTmpSXB)->XB_DESCSPA := SX3->X3_TITSPA
			(cTmpSXB)->XB_DESCENG := SX3->X3_TITENG
			(cTmpSXB)->XB_CONTEM  := SX3->X3_CAMPO
			MsUnlock()
		EndIf
		nCt++
		SX3->( dbSkip() )
	End
EndIf

// Tipo 5
cSeq := '00'
For nI := 2 To Len( aCpoPK )
	cSeq := Soma1( cSeq )
	If !'_FILIAL' $ Upper( aCpoPK[nI] )
		RecLock( cTmpSXB, .T. )
		(cTmpSXB)->XB_ALIAS   := cXBAlias
		(cTmpSXB)->XB_TIPO    := '5'
		(cTmpSXB)->XB_SEQ     := cSeq
		(cTmpSXB)->XB_COLUNA  := ''
		(cTmpSXB)->XB_DESCRI  := ''
		(cTmpSXB)->XB_DESCSPA := ''
		(cTmpSXB)->XB_DESCENG := ''
		(cTmpSXB)->XB_CONTEM  := cXBAlias+'->'+aCpoPK[nI]
		MsUnlock()
	EndIf
Next

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  07/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CapsFunc( cTermo )
Local nI      := 0
Local nPos    := 0
Local cRet    := cTermo
Local aTermos := {}

aAdd( aTermos, 'Tabela'    )
aAdd( aTermos, 'ExistCpo'  )
aAdd( aTermos, 'ExistChav' )
aAdd( aTermos, 'GetAdvFVal')
aAdd( aTermos, 'GetSXENum' )
aAdd( aTermos, 'Posicione' )
aAdd( aTermos, 'Pertence'  )
aAdd( aTermos, 'xFilial'   )

For nI := 1 To Len( aTermos )
	If ( nPos := At( Upper( aTermos[nI] ), Upper( cTermo ) ) ) > 0
		cRet := Stuff( cRet, nPos, Len( aTermos[nI] ) , aTermos[nI] )
	EndIf
Next

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISAtuSX9 บAutor  ณMicrosiga           บ Data ณ  01/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualizando a tabela de relacionamentos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSX9( aSX9 )
Local   aArea   :=  GetArea()
Local	cTexto  := 	""
Local 	lSX9    := 	.F.
Local 	aEstrut :=  {}
Local 	nI	    := 	0
Local 	nJ      := 	0

aEstrut := { 'X9_DOM', 'X9_IDENT', 'X9_CDOM', 'X9_EXPDOM', 'X9_EXPCDOM', 'X9_PROPRI', 'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }

SX9->( dbSetOrder ( 2 ) )

For nI := 1 To Len ( aSX9 )
	If	!SX9->( dbSeek ( aSX9[nI][3] + aSX9[nI][1] ) )
		RecLock ( 'SX9', .T. )
		For nJ := 1 To Len ( aSX9[nI] )
			If SX9->( FieldPos ( aEstrut[nJ] ) > 0 )
				lSX9 := .T.
				SX9->( FieldPut ( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock ()
	EndIf
Next nI

If ( lSX9 )
	cTexto := 'Tabela de Relacionamentos foi alterada. Favor reindexar a tabela: SX9' + CRLF + CRLF
EndIf

RestArea( aArea )
Return cTexto


/*************************************************/
Static Function TrocaGet( cConteudo )
Local nI    := 0
Local nPos  := 0
Local aAux  := StrToArray( cConteudo, ',' )
Local cRet  := ''

For nI := 1 To Len( aAux )
	
	If ( nPos := At( 'GETADVFVAL', UPPER( aAux[nI] ) ) ) > 0
		aAux[nI]   := Stuff( aAux[nI], nPos, 10, 'Posicione' )
		uAux       := aAux[nI+1]
		aAux[nI+1] := aAux[nI+3]
		aAux[nI+3] := uAux
		aAux[nI+3] +=  ')'
		If Len(aAux) >= nI+4
			aDel( aAux,nI+4 )
		EndIf
		Exit
	EndIf
	
Next

For nI := 1 To Len( aAux ) - 1
	cRet += Iif( nI==1,'', ',') + aAux[nI]
Next

Return cRet

/*************************************************/
Static Function TrataObs( cString )
Local cAux    := cString
Local cRet    := ''
Local nI      := 0
Local nPos    := 0
Local aOpcoes := {}

cAux := Upper( NoAcento( LimpaCpo( cAux ) ) )
cAux := StrTran( cAux, '็ใ', 'CA' )
cAux := StrTran( cAux, 'วใ', 'CA' )
cAux := StrTran( cAux, '็ร', 'CA' )
cAux := StrTran( cAux, 'วร', 'CA' )
cAux := StrTran( cAux, ' ', '' )

If !'MIGRACAO' $ cAux
	Return cRet
EndIf

If !'=' $ cAux
	Return cRet
EndIf

aAux := StrToArray( cAux, ';' )

For nI := 1 To Len( aAux )
	aAux[nI] := StrTran( aAux[nI], 'MIGRACAO:', '')
	aAux[nI] := StrTran( aAux[nI], 'MIGRACAO', '')
	aAux[nI] := StrTran( aAux[nI], '"', '')
	aAux[nI] := StrTran( aAux[nI], "'", '')
	
	If (nPos := At( '=', aAux[nI] ) ) > 0
		aAdd( aOpcoes, { SubStr( aAux[nI], 1, nPos - 1 ), SubStr( aAux[nI], nPos + 1 ) }  )
	EndIf
Next

If Len(  aOpcoes ) > 0
	cAux2 := '{ |x| ***'
	cAux3 := 'IIf(x=="###","%%%",***)
	For nI := 1 To Len( aOpcoes )
		cAux2 := StrTran( cAux2, '***', cAux3 )
		cAux2 := StrTran( cAux2, '###', AllTrim( aOpcoes[nI][2] ) )
		cAux2 := StrTran( cAux2, '%%%', AllTrim( aOpcoes[nI][1] ) )
	Next
	cAux2 := StrTran( cAux2, '***', 'x' ) + '}
	cRet := cAux2
EndIf

Return cRet



Static function testex( cPara, cParaAux, oCombo, oDlg )
If !AllTrim(cPara) $ AllTrim(cParaAux)
	cPara    := AllTrim(cParaAux) +'; '+AllTrim(cPara)
	cParaAux := cPara
	oCombo:Refresh()
	oDlg:Refresh()
EndIf
Return nil




Static Function TrataVld( cCampo, cValid )
Local cRet      := cValid
Local nTamValid := Len( SX3->X3_VALID )
Local nI        := 1
Local cTab      := ''
Local nPosFim   := 0
Local lJaOk     := .F.
Local cNew      := ''
Local nAt       :=  0
Local lAspas    := .F.
Local lParen    := .F.
Local cCpoUpper := ''

cValid := StrTran( cValid, '.or.'   , '.OR.'    )
cValid := StrTran( cValid, '.Or.'   , '.OR.'    )
cValid := StrTran( cValid, '.oR.'   , '.OR.'    )
cValid := StrTran( cValid, '.and.'  , '.AND.'   )
cValid := StrTran( cValid, '.And.'  , '.AND.'   )
cValid := StrTran( cValid, 'VAZIO()', 'Vazio()' )
cValid := StrTran( cValid, 'vazio()', 'Vazio()' )
cCpoUpper := UPPER( cValid )

If 'EXISTCPO' $ cCpoUpper
	
	If ( nTamValid - Len( AllTrim( cValid ) ) ) >= 17
		
		cTab    := ''
		nPosFim := 0
		lJaOk   := .F.
		cNew    := ''
		nAt     := At( 'EXISTCPO', cCpoUpper )
		lAspas  := .F.
		lParen  := .F.
		
		For nI := nAt + 8 To nTamValid
			
			cCharac := SubStr( cCpoUpper, nI, 1 )
			
			If     cCharac == "(" .and. !lParen
				lParen := .T.
				
			ElseIf cCharac == ","
				lJaOk   := .T.
				AutoGrLog( cCampo + ' nao alterado o EXISTCPO '  +  cValid )
				AutoGrLog( '  ' )
				Exit
				
			ElseIf ( cCharac == "'"  .OR. cCharac == '"' ) .and. !lAspas
				lAspas  := .T.
				
			ElseIf ( cCharac == "'"  .OR. cCharac == '"' ) .and. lAspas
				lAspas  := .F.
				
			ElseIf cCharac == ")" .and. lParen
				lParen  := .F.
				nPosFim := nI
				Exit
				
			ElseIf !Empty( cCharac ) .AND. lAspas
				cTab += cCharac
				
			EndIf
			
		Next
		
		if !lJaOk
			cNew   := "ExistCpo('" + cTab + "',M->" + AllTrim( cCampo ) + ",1)"
			cNew   := SubStr( cValid, 1, nAt - 1 ) + cNew + SubStr( cValid, nPosFim + 1 )
			cRet   := cNew
			cValid := cNew
		EndIf
		
	EndIf
	
EndIf


If 'EXISTCHAV' $ cCpoUpper
	
	If ( nTamValid - Len( AllTrim( cValid ) ) ) >= 17
		
		cTab    := ''
		nPosFim := 0
		lJaOk   := .F.
		cNew    := ''
		nAt     :=  At( 'EXISTCHAV', cCpoUpper )
		lAspas  := .F.
		lParen  := .F.
		
		For nI := nAt + 9 To nTamValid
			
			cCharac := SubStr( cCpoUpper, nI, 1 )
			
			If     cCharac == "(" .and. !lParen
				lParen := .T.
				
			ElseIf cCharac == ","
				lJaOk   := .T.
				AutoGrLog( cCampo+ ' nao alterado o EXISTCHAV '  +  cValid )
				AutoGrLog( '  ' )
				Exit
				
			ElseIf ( cCharac == "'"  .OR. cCharac == '"' ) .and. !lAspas
				lAspas  := .T.
				
			ElseIf ( cCharac == "'"  .OR. cCharac == '"' ) .and. lAspas
				lAspas  := .F.
				
			ElseIf cCharac == ")" .and. lParen
				lParen  := .F.
				nPosFim := nI
				Exit
				
			ElseIf !Empty( cCharac ) .AND. lAspas
				cTab += cCharac
				
			EndIf
			
		Next
		
		if !lJaOk
			cNew := "ExistChav('" + cTab + "',M->" + AllTrim( cCampo ) + ",1)"
			cNew := SubStr( cValid, 1, nAt - 1 ) + cNew + SubStr( cValid, nPosFim + 1 )
			cRet := cNew
			
		EndIf
		
	EndIf
	
EndIf

Return AllTrim( cRet )

