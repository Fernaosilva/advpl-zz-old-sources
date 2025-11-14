#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#DEFINE TITULO   'Importa็ใo da Base SISJURI para a base Protheus'

#DEFINE DPCPOPRO 1
#DEFINE DPCPOBCS 2
#DEFINE DPBLOCNV 3
#DEFINE DPFORCE  4
#DEFINE DPTEMPRO 5
#DEFINE DPTEMBCS 6
#DEFINE DPTIPPRO 7
#DEFINE DPTIPBCS 8

#DEFINE HIERATAB    1 // Tabela no Protheus
#DEFINE HIERABCS    2 // Tabela no BCS
#DEFINE HIERAID     3 // Id da Tabela no Model da rotina da tabela
#DEFINE HIERAEPRO   4 // Estrutura da Tabela no Protheus
#DEFINE HIERAEBCS   5 // Estrutura da Tabela no BCS
#DEFINE HIERAEDP    6 // Estrutura da Tabela De/Para
#DEFINE HIERADEP    7 // Depedencias
#DEFINE HIERARELA   8 // Relacionamento com a tabela do Nivel Superior
#DEFINE HIERASETF   9 // Campos que precisam de TcSetField
#DEFINE HIERACPOSE 10 // String de campos da Select para obter os dados no BCS
#DEFINE HIERACQRY  11 // Complemento para query
#DEFINE HIERACFLT  12 // Filtro (complemnto de where) para query
#DEFINE HIERADADOS 13 // Dados para importacao

#DEFINE 	HIERADADOSCPOPRO 1 // Campo Protheus
#DEFINE 	HIERADADOSCONPRO 2 // Conteudo para o Campo Protheus
#DEFINE 	HIERADADOSCPOBCS 3 // Campo BCS
#DEFINE 	HIERADADOSCONBCS 4 // Conteudo para o Campo BCS

#DEFINE HIERATIPO  14 // Tipo do Elemento do Model (FIELD/GRID)
#DEFINE HIERAQUERY 15 // Query Especifica de extracao de dados
#DEFINE HIERAJUSTE 16 // Bloco de codigo para ajuste de dados do registro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ JURAIMP  บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para importar tabelas do SisJuri para o Protheus    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function JURAIMP()
Local lAlone := ( Select ( 'SM0' ) == 0 )

aFormBatch:={}

If 	lAlone
	MsApp():New( 'SIGAESP' )
	oApp:lMenu      := .F.
	oApp:lShortCut	:= .F.
	oApp:cInternet  := NIL
	oApp:cModDesc	:= TITULO
	oApp:bMainInit  := { || Abertura( ,, {} ) , RunImport( oApp:cModDesc ) }
	SetFunName( 'JURAIMP' )
	PtSetTheme( 'OCEAN'  )
	oApp:CreateEnv()
	oApp:RunApp( .T. )
	
Else
	Alert( 'Execute a importa็ใo diretamente da tela do TotvsSmartClient' )
	Final( 'STRING1', 'STRING2' )
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRunImport บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina auxiliar para importar tabelas do SisJuri para      บฑฑ
ฑฑบ          ณ o Protheus                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RunImport( cTitulo )
Local   cEmpJob  := cEmpAnt
Local   cFilJob  := cFilAnt
Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   cDesc5   := ''
Local   aParam   := { '', '', 10, '', '', '' }
Local   lOk      := .T.
Local   cMsg     := 'Processamento cancelado.'

aAdd( aSay, 'Este rotina ira fazer a IMPORTACAO dos dados do SISJURI para as respectivas' )
aAdd( aSay, 'tabelas PROTHEUS baseado na tabela de integracao.'  )

Parametros( .F., @aParam, 'JURIMPORT.INI' )

aAdd( aButton, { 10, .T., { || JURAIMPSEL( aParam[4] ) }, 'Tabelas' } )
aAdd( aButton, {  5, .T., { || Parametros( .T., @aParam, 'JURIMPORT.INI' ) } } )
aAdd( aButton, {  1, .T., { || nOpc := 1, FechaBatch() } } )
aAdd( aButton, {  2, .T., { || FechaBatch()            } } )

Parametros( .F., @aParam, 'JURIMPORT.INI' )

MyFormBatch( cTitulo, aSay, aButton, { || MsgYesNo( 'Confirma a execu็ใo da importa็ใo ?' + CRLF + 'Certifique-se que tenha informado os parโmetros e a forma importa็ใo das tabelas.' ) } )

If nOpc == 1
	If MsgYesNo( 'Confirma a execu็ใo da importa็ใo ?' + CRLF + 'Certifique-se que tenha informado os parโmetros e a forma importa็ใo das tabelas.' )
		
		Processa( { || lOk := RunProc( cTitulo ) } , 'Aguarde', 'Processando...', .F. )
		
		If lOk
			cMsg := 'Processamento terminado.'
			
		Else
			cMsg := 'Processamento terminados com problemas.'
			
		EndIf
	EndIf
	
EndIf

Final( cTitulo, cMsg )

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RunProc  บAutor  ณ Ernani Forastieri  บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina controle do processamento                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RunProc( cTitulo )
Local aInfo      := {}
Local aParam     := {}
Local aTabAProc  := {}
Local cConBanco  := ''
Local cCpoImport := ''
Local cDirLogs   := ''
Local cOrdem     := ''
Local cQuery     := ''
Local cREf       := ''
Local cSrvBanco  := ''
Local cTabImp    := ''
Local cTabImport := ''
Local cTmp       := ''
Local lRet       := .T.
Local nCtx       := 0
Local nI         := 0
Local nQtdThread := 0
Local nThreads   := 0
Local nTotTab    := 0
Local nValDelay  := 2


If !Parametros( .F., @aParam, 'JURIMPORT.INI' )
	Return .F.
EndIf

cSrvBanco  := AllTrim( aParam[1] )
cConBanco  := AllTrim( aParam[2] )
nThreads   := aParam[3]
cTabImport := AllTrim( aParam[4] )
cCpoImport := AllTrim( aParam[5] )
cDirLogs   := AllTrim( aParam[6] )

JurMkDir( cDirLogs )

If !MsFile( cTabImport )
	JurCabLog( 'IMPORTACAO TABELAS SISJURI PARA PROTHEUS' )
	ApMsgStop(  'Nใo existe tabela de/para de arquivos SISJURI x Protheus.' + CRLF + 'Tabela [' + cTabImport + ']', 'IMPORTACAO SISJURI' )
	FechaLog( 'INICIANDO', cDirLogs )
	Return .F.
EndIf

If !MsFile( cCpoImport )
	JurCabLog( 'IMPORTACAO TABELAS SISJURI PARA PROTHEUS' )
	ApMsgStop(  'Nใo existe tabela de/para de campos SISJURI x Protheus.' + CRLF + 'Tabela [' + cCpoImport + ']', 'IMPORTACAO SISJURI' )
	FechaLog( 'INICIANDO', cDirLogs )
	Return .F.
EndIf

/*
oDbExterno := ClsDBAccess():New( cConBanco, cSrvBanco )
oDbExterno:SetShowError( .T. )

If !oDbExterno:AbreConexao()
JurCabLog( 'IMPORTACAO TABELAS SISJURI PARA PROTHEUS' )
ApMsgStop(  'Falha Conexใo com a base de importa็ใo.' + CRLF + 'Erro: ' + AllTrim( Str( oDbExterno:nHandle ) ) , 'IMPORTACAO SISJURI' )
FechaLog( 'INICIANDO', cDirLogs )
Return .F.
EndIf
*/
//
// Abrir o SM0 Exclusivo para garantir que nao ha ninguem utilizando o sistema
//
//If !JurSM0Ex()
//	Return .F.
//EndIf


//
// Tabela de DE/PARA das tabelas Protheus x SisJuri
//
dbUseArea( .T., 'TOPCONN', cTabImport, 'TabDP', .T., .F. )

If !MsFile( cTabImport, cTabImport + 'A' )
	dbCreateInd( cTabImport + 'A', 'TABPRO'   , { || 'TABPRO' } )
EndIf

If !MsFile( cTabImport, cTabImport + 'B' )
	dbCreateInd( cTabImport + 'B', 'TABDETPRO', { || 'TABDETPRO' } )
EndIf

If !MsFile( cTabImport, cTabImport + 'C' )
	dbCreateInd( cTabImport + 'C', 'TABDETPRO2', { || 'TABDETPRO2' } )
EndIf
dbClearInd()

dbSetIndex( cTabImport + 'A' )
dbSetIndex( cTabImport + 'B' )
dbSetIndex( cTabImport + 'C' )

TABDP->( dbCloseArea() )

//
// Tabela de DE/PARA dos compos Protheus x SisJuri
//
dbUseArea( .T., 'TOPCONN', cCpoImport, 'CpoDP', .T., .F. )

If !MsFile( cCpoImport, cCpoImport + 'A' )
	dbCreateInd( cCpoImport + 'A', 'OWNERBCS + TABBCS', { || 'OWNERBCS + TABBCS' } )
EndIf

If !MsFile( cCpoImport, cCpoImport + 'B' )
	dbCreateInd( cCpoImport + 'B', 'CAMPOPRO'         , { || 'CAMPOPRO' } )
EndIf

dbClearInd()

dbSetIndex( cCpoImport + 'A' )
dbSetIndex( cCpoImport + 'B' )

cQuery :=''
//cQuery += "SELECT TABPRO, MODELO, TABDETPRO, TABDETPRO2 FROM "  + cTabImport
cQuery += "SELECT TABPRO, TABFILHO FROM "  + cTabImport
cQuery += " WHERE JAIMPORT IS NULL "
cQuery += "   AND ROTINA <> '' "
cQuery += "   AND ROTIMP <> '' "
cQuery += "   AND FECHADO IS NOT NULL "
cQuery += " ORDER BY MODELO, TABPRO "
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , 'TRAB', .T., .T. )
aTabAproc := {}
//TRAB->( dbEVal( { || aAdd( aTabAproc, { TABPRO, 0, MODELO, TABDETPRO, TABDETPRO2 } ) } ,, { || !EOF() } ) )
TRAB->( dbEVal( { || aAdd( aTabAproc, { TABPRO, 99999, TABFILHO } ) } ,, { || !EOF() } ) )
TRAB->( dbCloseArea() )

cTmp := CriaTrab( { { 'TABELA', 'C', 3, 0 }, { 'ORDEM', 'C', 3,  0 },  { 'MODELO', 'C', 3,  0 } }, .T. )
dbUseArea( .T.,, cTmp, 'GUIA', .T., .F. )
dbCreateInd( cTmp + 'A', 'ORDEM+MODELO+TABELA', { || 'ORDEM+MODELO+TABELA' } )
dbClearInd()
dbSetIndex( cTmp + 'A' )

AvaliaDic( @aTabAproc )

For nI := 1 To Len( aTabAproc )
	RecLock( 'GUIA', .T. )
	GUIA->TABELA := aTabAproc[nI][1]
	GUIA->ORDEM  := StrZero( aTabAproc[nI][2], 3 )
	GUIA->MODELO := aTabAproc[nI][3]
	MsUnlock()
Next

/*
ChkFile( 'NTZ' )  // Rules
ChkFile( 'NTY' )  // Legendas
ChkFile( 'NVX' )  // Agrupamentos
ChkFile( 'NUY' )  // Agrupamentos
ChkFile( 'NUX' )  // Agrupamentos
*/
GUIA->( dbGoTop() )
ProcRegua( GUIA->( RecCount() ) )

NTOTTAB := 0

While !GUIA->( EOF() )
	cTabImp := GUIA->TABELA
	cOrdem  := GUIA->ORDEM
	
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbSeek( cTabImp  ) )
	//
	// Verifica quanda threads estao usando a rotina
	//
	aInfo      := GetUserInfo()
	nQtdThread := 0
	aEVal( aInfo, { | x, y | IIf( 'JURIMP_' $ Upper( x[5] ), nQtdThread++, ) } )
	
	If nQtdThread < nThreads
		cRef :=  'JURIMP_'+cOrdem
		nCtx := 0
		aEVal( aInfo, { | x, y | IIf( PadR( Upper( AllTrim( x[5] ) ), 10 )  < cRef .AND. 'JURIMP_' $ x[5], nCtx++, ) } )
		If nCtx == 0
			IncProc()
			PtInternal( 1, 'Start de Importa็ใo de ' + cTabImp + ' ' + SX2->X2_NOME )
			StartJob( 'JURIMP_'+cOrdem, GetEnvServer(), .F., cEmpAnt, cFilAnt, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cOrdem )
			
			NTOTTAB++
			GUIA->( dbSkip() )
			
		EndIf
		//Inkey( nValDelay )
	Else
		// Inkey( nValDelay )
	EndIf
	//
	// Delay de n segundos antes de verificar novamente para evitar sobrecarga no server
	//
	Inkey( nValDelay )
End
//CONOUT( 'TOTAL TABELAS' )
//CONOUT( NTOTTAB++ )
PtInternal( 1, 'Processo de Importa็ใo finalizado.' )
GUIA->( dbCloseArea() )
FErase( cTmp + OrdBagExt() )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณParametrosบAutor  ณ Ernani Forastieri  บ Data ณ  12/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Parametros da Rotina                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Parametros( lTela, aParam, cIniFile )
Local lRet       := .T.
Local aPar       := {}
Local cSrvBanco  := Space( 20 )
Local cConBanco  := Space( 20 )
Local cDirLogs   := Space( 100 )
Local nThreads   := '10'
Local cTabImport := 'TABIMPORT'
Local cCpoImport := 'CPOIMPORT'
Local cDataBase  := ''
Local cAlias     := ''
Local cIniServer := GetAdv97()
Local cAux       := ''

Default lTela := .T.

If !File( cIniFile )
	
	If !lTela
		ApMsgStop( 'Informe os parametros.', 'ATENวรO' )
		Return .F.
	EndIf
	
	// Implementa็ใo TotvsDBAccess
	cDataBase  := GetPvProfString("TotvsDBAccess","DataBase" ,"ERROR", cIniServer )
	cAlias	   := GetPvProfString("TotvsDBAccess","Alias"    ,"ERROR", cIniServer )
	cSrvBanco  := GetPvProfString("TotvsDBAccess","Server"   ,"ERROR", cIniServer )
	
	// Implementa็ใo TopConnect
	cDataBase  := GetPvProfString("TopConnect"   ,"DataBase" ,"ERROR", cIniServer )
	cAlias	   := GetPvProfString("TopConnect"   ,"Alias"    ,"ERROR", cIniServer )
	cSrvBanco  := GetPvProfString("TopConnect"   ,"Server"   ,"ERROR", cIniServer )
	
	// Ajuste pelo Environment do Server
	cDataBase := GetSrvProfString("TopDataBase"  , cDataBase)
	cAlias	  := GetSrvProfString("TopAlias"     , cAlias)
	cSrvBanco := GetSrvProfString("TopServer"    , cSrvBanco)
	
	cAux := '[JURIMPORT]' + CRLF
	cAux += 'SRVIMPORT='  + AllTrim( cSrvBanco  ) + CRLF
	cAux += 'CONIMPORT='  + AllTrim( cDataBase+'/'+cAlias ) + CRLF
	cAux += 'THRIMPORT='  + AllTrim( nThreads   ) + CRLF
	cAux += 'TABIMPORT='  + AllTrim( cTabImport ) + CRLF
	cAux += 'CPOIMPORT='  + AllTrim( cCpoImport ) + CRLF
	cAux += 'DIRLOGS='    + AllTrim( cDirLogs   ) + CRLF
	cAux += CRLF
	MemoWrit( cIniFile, cAux )
	
EndIf

cSrvBanco  := TplProfString( 'JURIMPORT', 'SRVIMPORT',  cSrvBanco , cIniFile )
cConBanco  := TplProfString( 'JURIMPORT', 'CONIMPORT',  cConBanco , cIniFile )
nThreads   := Val( TplProfString( 'JURIMPORT', 'THRIMPORT',  nThreads  , cIniFile ) )
cTabImport := TplProfString( 'JURIMPORT', 'TABIMPORT',  cTabImport, cIniFile )
cCpoImport := TplProfString( 'JURIMPORT', 'CPOIMPORT',  cCpoImport, cIniFile )
cDirLogs   := TplProfString( 'JURIMPORT', 'DIRLOGS'  ,    cDirLogs, cIniFile )

If lTela
	aAdd( aPar, { 1, 'Servidor'        , PadR( cSrvBanco ,  20 ) , '@!'   , '', '', '',, .T. } )
	aAdd( aPar, { 1, 'String Conexao'  , PadR( cConBanco ,  20 ) , '@!'   , '', '', '',, .T. } )
	aAdd( aPar, { 1, 'Threads'         , nThreads                , '99'   , '', '', '',, .T. } )
	aAdd( aPar, { 1, 'De/Para Tabelas' , PadR( cTabImport,  20 ) , '@!'   , '', '', '',, .T. } )
	aAdd( aPar, { 1, 'De/Para Campo'   , PadR( cCpoImport,  20 ) , '@!'   , '', '', '',, .T. } )
	aAdd( aPar, { 6, 'Diretorio LOGS'  , Padr( cDirLogs  , 100 ) , '@!S30', '', '', 60,  .T., 'Selecione o Diretorio',, GETF_ONLYSERVER+GETF_RETDIRECTORY } )
	
	If !ParamBox( aPar, 'Parametros', @aParam,,,,,,,, .F. )
		lRet := .F.
	EndIf
	
Else
	aParam := {}
	aAdd( aParam, cSrvBanco  )
	aAdd( aParam, cConBanco  )
	aAdd( aParam, nThreads   )
	aAdd( aParam, cTabImport )
	aAdd( aParam, cCpoImport )
	aAdd( aParam, cDirLogs   )
	
EndIf

If lRet
	cAux := '[JURIMPORT]' + CRLF
	cAux += 'SRVIMPORT='  + AllTrim( aParam[1] ) + CRLF
	cAux += 'CONIMPORT='  + AllTrim( aParam[2] ) + CRLF
	cAux += 'THRIMPORT='  + AllTrim( Str( aParam[3] ) ) + CRLF
	cAux += 'TABIMPORT='  + AllTrim( aParam[4] ) + CRLF
	cAux += 'CPOIMPORT='  + AllTrim( aParam[5] ) + CRLF
	cAux += 'DIRLOGS='    + AllTrim( aParam[6] ) + CRLF
	cAux += CRLF
	MemoWrit( cIniFile, cAux )
EndIf


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ JURAIMP  บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para importar tabelas do SisJuri para o Protheus    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Local aAux         := {}
Local aCampos      := {}
Local aCamposOri   := {}
Local aChvRela2    := {}
Local aCposDet2    := {}
Local aCposDet3    := {}
Local aDetail      := {}
Local aDetail2     := {}
Local aErro        := {}
Local aMaster      := {}
Local aNCBCS       := {}
Local aNCPro       := {}
Local aStTabBCS    := {}
Local aStTabDP     := {}
Local aStTabDP1    := {}
Local aStTabDP2    := {}
Local aStTabPro    := {}
Local aStrDtBCS2   := {}
Local aStrDtDP2    := {}
Local aStrDtPro2   := {}
Local aTcSetFld    := {}
Local cCampos      := ''
Local cCamposWhere := ''
Local cCompleQry   := ''
Local cErro        := ''
Local cMsgRunTime  := ''
Local cNoDetBCS    := ''
Local cNomTabBCS   := ''
Local cQuery       := ''
Local cTbImpDet2   := ''
Local cTbImpDet3   := ''
Local lGeraLog     := .F.
Local lRet         := .T.
Local nI           := 0
Local nJ           := 0
Local nAt          := 0
Local nPos         := 0
Local xConteudo    := NIL
Local xConteudo2   := NIL
Local nModAnt      := ''
Local cModAnt      := ''
Local cNumBco      := ''
Local cNumAge      := ''
Local cNumCta      := ''
Local cNumBcoOri   := ''
Local cNumAgeOri   := ''
Local cNumCtaOri   := ''
Local cNumCC       := ''
Local cNumCCOri    := ''
Local cNumMoe      := ''
Local cNumMoeOri   := ''
Local nOpc         := 0
Local lPrimVez     := .T.

RpcSetType(3)
RpcSetEnv( cEmpJob, cFilJob )

__cUserId := '000000'
cUsername := 'Administrador'
cModulo := 'JURI'
nModulo := 76


//-----------------------------------------------
Begin Sequence
cMsgRunTime:= ''
cResult    := ''
bBlockErro := ErrorBlock( { |oErroArq| ChkErro( oErroArq, @cMsgRunTime)  } )
//-----------------------------------------------

SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek( cTabImp ) )
PtInternal( 1, Padr( cSeq, 3 ) + ' Importa็ใo de ' + SX2->X2_CHAVE + ' ' + SX2->X2_NOME )

dbUseArea( .T., 'TOPCONN', cTabImport, 'TABDP', .T., .F. )
dbClearInd()
dbSetIndex( cTabImport + 'A' )
dbSetIndex( cTabImport + 'B' )
dbSetIndex( cTabImport + 'C' )
dbUseArea( .T., 'TOPCONN', cCpoImport, 'CPODP', .T., .F. )
dbClearInd()
dbSetIndex( cCpoImport + 'A' )
dbSetIndex( cCpoImport + 'B' )

TABDP->( dbSetOrder( 1 ) )
If !TABDP->( dbSeek( cTabImp ) )
	
	TABDP->( dbSetOrder( 2 ) )
	
	If TABDP->( dbSeek( cTabImp ) )
		Return .T.
	Else
		JurCabLog( 'IMPORTACAO TABELAS SISJURI PARA PROTHEUS' )
		AutoGrLog( 'Tabela Protheus nao encontrada na tabela DE/PARA. Tabela Protheus: [' + cTabImp + ']' )
		lGeraLog := .T.
		Return .F.
	EndIf
EndIf

If TABDP->JAIMPORT == 'S'
	Return .T.
EndIf

JurCabLog( 'IMPORTACAO TABELAS SISJURI PARA PROTHEUS' )
AutoGrLog( 'Tabela SISJURI  : ' + AllTrim( TABDP->OWNERBCS ) + '.' + AllTrim( TABDP->TABBCS ) )
AutoGrLog( 'Tabela PROTHEUS : ' + cTabImp )
AutoGrLog( ' ' )
AutoGrLog( 'Fonte Manutencao: ' + TABDP->ROTINA )
AutoGrLog( 'Fonte Importacao: ' + TABDP->ROTIMP )
AutoGrLog( ' ' )
AutoGrLog( 'Iniciado   ' + DToC( Date() ) + ' - ' + Time() )
AutoGrLog( ' ' )
AutoGrLog( Replicate( '-', 78 ) )
AutoGrLog( ' ' )


If !TABDP->( dbSeek( cTabImp ) )
	AutoGrLog( 'Tabela Protheus nao encontrada na tabela DE/PARA. Tabela Protheus: [' + cTabImp + ']' )
	lGeraLog := .T.
	Return .F.
EndIf

If Empty( TABDP->ROTINA )
	AutoGrLog( 'Funcao para importacao da tabela nao definida. Tabela Protheus: [' + cTabImp + '] / Funcao: [' + AllTrim( TABDP->ROTINA ) + ']' )
	FechaLog( cTabImp, cDirLogs )
	Return .F.
EndIf

oDbExterno := ClsDBAccess():New( cConBanco, cSrvBanco )
oDbExterno:SetShowError( .T. )

If !oDbExterno:AbreConexao()
	ApMsgStop(  'Falha Conexใo com a base de importa็ใo.' + CRLF + 'Erro: ' + AllTrim( Str( oDbExterno:nHandle ) ) , 'IMPORTACAO SISJURI' )
	lGeraLog := .T.
	FechaLog( cTabImp, cDirLogs )
	Return .F.
EndIf


If !(FindFunction( AllTrim( TABDP->ROTINA ) ) .OR. ExistBlock( AllTrim( TABDP->ROTINA ) ) )
	lGeraLog := .T.
	AutoGrLog( 'Funcao para importacao da tabela nao existe no repositorio. Tabela Protheus: [' + cTabImp + '] / Funcao: [' + AllTrim( TABDP->ROTINA ) + ']' )
	FechaLog( cTabImp, cDirLogs )
	Return .F.
EndIf

If  TABDP->IMPORTAR == 'R'
	If     Alltrim( TABDP->ROTIMP ) == 'JUIMPNUM'
		
		cQuery := ""
		cQuery += "SELECT ID_FOLLOWUP        NUM_CENTID, DOC_ID NUM_DOC, DOC_NUMBER NUM_NUMERO, DOC_DESCRIPTION NUM_DESC, DOC_EXTENSION             , 'NTA' NUM_ENTIDA FROM SSJR.JUR_FOLLOWUPDOCUMENTO"
		cQuery += " UNION "
		cQuery += "SELECT ID_SOLICITACAO_DOC NUM_CENTID, DOC_ID NUM_DOC, DOC_NUMBER NUM_NUMERO, DOC_DESCRIPTION NUM_DESC, DOC_EXTENSION             , 'NUN' NUM_ENTIDA FROM SSJR.SAPC_DOCSRH_SOLICITACAO_ANEXOS"
		cQuery += " UNION "
		cQuery += "SELECT LAUCNCODIGO        NUM_CENTID, DOC_ID NUM_DOC, DOC_NUMBER NUM_NUMERO, DOC_DESCRIPTION NUM_DESC, DOC_EXTESION DOC_EXTESION , 'NUQ' NUM_ENTIDA FROM SSJR.JUR_LAUDO_DOCUMENTO"
		cQuery += " UNION "
		cQuery += "SELECT COD_CONTRATO       NUM_CENTID, DOC_ID NUM_DOC, DOC_NUMBER NUM_NUMERO, DOC_DESCRIPTION NUM_DESC, DOC_EXTENSION             , 'NT2' NUM_ENTIDA FROM SSJR.SAPC_GARANTIA_DOCUMENTO"
		cQuery += " UNION "
		cQuery += "SELECT COD_CONTRATO       NUM_CENTID, DOC_ID NUM_DOC, DOC_NUMBER NUM_NUMERO, DOC_DESCRIPTION NUM_DESC, DOC_EXTENSION             , 'NUQ' NUM_ENTIDA FROM SSJR.SAPC_SENTENCA_DOCUMENTO"
		
		
		Reclock( 'NUM', .T. )
		NUM->NUM_FILIAL := xFilial( 'NUM' )
		NUM->NUM_COD    := GETSXENUM("NUM","NUM_COD")
		NUM->NUM_FILENT := xFilial( (cTmp)->NUM_ENTIDA )
		NUM->NUM_ENTIDA := (cTmp)->NUM_ENTIDA
		NUM->NUM_CENTID := (cTmp)->NUM_CENTID
		NUM->NUM_DOC    := (cTmp)->NUM_DOC
		NUM->NUM_NUMERO := (cTmp)->NUM_NUMERO
		NUM->NUM_DESC   := (cTmp)->NUM_DESC
		NUM->NUM_EXTEN  := ''
		
		(cTmp)->( dbCloseArea() )
		
		
		
		
	ElseIf Alltrim( TABDP->ROTIMP ) == 'JUIMPNSZ'
		
		/////////////
		//
		// Tratamento da importacao tabela NSZ
		//
		/////////////
		
		aDeParaX := {}
		//                 Protheus      Autor	           Reu	              Terceiros        	 Conver   Force
		aAdd( aDeParaX, { 'NT9_PRINCI', 'AUTOR_PRINCIPAL' , 'REU_PRINCIPAL'  , 'TERC_INT_PRINCIPAL', 'N' , '{ |x| IIf(x=="S","1",IIf(x=="N","2",x))}' }  )
		aAdd( aDeParaX, { 'NT9_CGC'   , 'CGC_CPF'         , 'CGC_CPF'        , 'CGC_CPF'           , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_TIPOCL', 'CLIENTE'         , 'CLIENTE'        , 'CLIENTE'           , 'N' , '{ |x| IIf(x=="S","1",IIf(x=="N","2",x))}' }  )
		aAdd( aDeParaX, { 'NT9_CEMPCL', 'CO_EMPRESA'      , 'CO_EMPRESA'     , 'CO_EMPRESA'        , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_COD'   , 'COD_AUTOR'       , 'COD_REU'        , 'COD_TERC_INT'      , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_CAJURI', 'COD_INTERNO'     , 'COD_INTERNO'    , 'COD_INTERNO'       , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_CCGECL', 'CRGCCODIG'       , 'CRGCCODIG'      , 'CRGCCODIG'         , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_PIS'   , 'CUSTOM_DESCR_1'  , ''               , ''                  , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_DTADM' , 'DATA_ADMISSAO'   , 'DATA_ADMISSAO'  , 'DATA_ADMISSAO'     , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_DTNASC', 'DATA_NASCIMENTO' , 'DATA_NASCIMENTO', 'DATA_NASCIMENTO'   , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_DTDEMI', 'DATA_SINISTRO'   , 'DATA_SINISTRO'  , 'DATA_SINISTRO'     , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_EMAIL' , 'EMAIL'           , 'EMAIL'          , 'EMAIL'             , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_CTPENV', 'ENTCCODIG'       , 'ENTCCODIG'      , 'ENTCCODIG'         , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_CADVPC', 'ID_CUSTOM7'      , 'ID_CUSTOM7'     , 'ID_CUSTOM7'        , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_ISENTO', 'ISENTO_ANUIDADE' , ''               , ''                  , 'N' , '{ |x| IIf(x=="S","1",IIf(x=="N","2",x))}' }  )
		aAdd( aDeParaX, { 'NT9_CLOCTR', 'LCTCCODIG'       , 'LCTCCODIG'      , 'LCTCCODIG'         , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_NOME'  , 'NOME'            , 'NOME'           , 'NOME'              , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_NUMAP' , 'NUM_APOLICE'     , 'NUM_APOLICE'    , 'NUM_APOLICE'       , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_CTPS'  , 'NUMSINISTRO'     , 'NUMSINISTRO'    , 'NUMSINISTRO'       , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_OBSERV', 'PARTE_CONTRARIA' , 'PARTE_CONTRARIA', 'PARTE_CONTRARIA'   , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_TIPOP' , 'PESSOA_TIPO'     , 'PESSOA_TIPO'    , 'PESSOA_TIPO'       , 'N' , '{ |x| IIf(x=="F","1",IIf(x=="J","2",x))}' }  )
		aAdd( aDeParaX, { 'NT9_RESP'  , 'RESPONDE'        , 'RESPONDE'       , 'RESPONDE'          , 'N' , '{ |x| IIf(x=="S","1",IIf(x=="N","2",x))}' }  )
		aAdd( aDeParaX, { 'NT9_TELEFO', 'TELEFONE'        , 'TELEFONE'       , 'TELEFONE'          , 'N' , ''  }                                         )
		aAdd( aDeParaX, { 'NT9_VLRUSA', 'VALOR_RESERVA'   , 'VALOR_RESERVA'  , 'VALOR_RESERVA'     , 'N' , ''  }                                         )
		
		aDeParaX   := JurVet2Aut( aDeParaX, 'NT9', .F. )
		
		If !Carrega( 1, cTabImp, cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aStTabPro, @aStTabBCS, @aStTabDP )
			lGeraLog := .T.
			FechaLog( cTabImp, cDirLogs )
			Return .F.
		EndIf
		
		aStTabDP   := JurVet2Aut( aStTabDP, cTabImp, .F. )
		
		cNomTabBCS := AllTrim( TABDP->OWNERBCS ) + '.' + AllTrim( TABDP->TABBCS )
		
		cTbImpDet  := TABDP->TABDETPRO
		
		aStDetPro  := {}
		aStDetBCS  := {}
		aStDetDP   := {}
		
		If !Carrega( 2, cTbImpDet, cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aStDetPro, @aStDetBCS, @aStDetDP )
			lGeraLog := .T.
			FechaLog( cTabImp, cDirLogs )
			Return .F.
		EndIf
		
		aStDetDP  := JurVet2Aut( aStDetDP, cTbImpDet, .F. )
		
		If ( nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == 'NT9_TIPOEN' } ) ) > 0
			aStDetDP[nAt][DPBLOCNV] := { || '1' }
		EndIf
		
		cNoDetBCS := AllTrim( TABDP->TABDETBCS )
		
		aChvRela  := CarRelac( cTabImp, cTbImpDet, aStTabDP, aStDetDP )
		
		If Empty(aChvRela)
			lGeraLog := .T.
			FechaLog( cTabImp, cDirLogs )
			Return .F.
		EndIf
		
		aTcSetFld := {}
		cCampos   := MontaCpos( aStTabDP, @aTcSetFld )
		
		If Empty( cCampos )
			lGeraLog := .T.
			AutoGrLog( 'Estruturas de DE/PARA nao conferem. Tabela [' + cTabImp + ']' )
			
		Else
			
			cQuery := ""
			cQuery += "SELECT " + cCampos
			cQuery += ",INSTANCIA1  AUX_INST1, INSTANCIA2 AUX_INST2, INSTANCIA3 AUX_INST3,"
			cQuery += "ARQUIVADO2  AUX_ARQ2, ARQUIVADO3 AUX_ARQ3,   "
			cQuery += "OBSERVACAO2 AUX_OBS2, OBSERVACAO3  AUX_OBS3  "
			cQuery += "  FROM " + cNomTabBCS
			If !Empty( TABDP->FILTRO )
				cQuery += " WHERE " + Alltrim( TABDP->FILTRO )
				
			EndIf
			//so para teste
			//cQuery += " WHERE COD_INTERNO IN (6461,6507,6522,6547,6550,6551,6553,6637,6651,6652,6653,6669,6684,6687,6689,6729,6732,6739 )"
			
			oDbExterno:NewAlias( cQuery, 'BCS', aTcSetFld )
			
			oModel := FWLoadModel( TABDP->ROTINA )
			oModel:SetOperation( 3 )
			
			While !BCS->( EOF() )
				aCampos := {}
				aErro   := {}
				aMaster := {}
				aDetail := {}
				
				For nI := 1 To Len( aStTabDP )
					If     aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
						xConteudo := BCS->( & (aStTabDP[nI][DPCPOPRO] ) )
						xConteudo := IIf( Empty( xConteudo ), Criavar( aStTabDP[nI][DPCPOPRO], .T.), xConteudo )
						aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV], xConteudo ) } )
					ElseIf aStTabDP[nI][DPFORCE] == 'S'
						aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV] ) } )
					EndIf
				Next
				
				aCposDet := {}
				
				//
				// NT9 - Autor
				//
				For nI := 1 To Len( aDeParaX )
					If (nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == PadR( aDeParaX[nI][1], 10 ) } ) ) > 0
						aStDetDP[nAt][DPCPOBCS] := aDeParaX[nI][2]
						aStDetDP[nAt][DPTEMPRO] := .T.
						aStDetDP[nAt][DPTEMBCS] := !Empty( aDeParaX[nI][2] )
					EndIf
				Next
				
				If ( nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == 'NT9_TIPOEN' } ) ) > 0
					aStDetDP[nAt][DPBLOCNV] := { || '1' }
				EndIf
				
				aTcSetFld     := {}
				cCampos       := MontaCpos( aStDetDP, @aTcSetFld )
				cCamposWhere  := ''
				aEval( aChvRela, { |x,y| cCamposWhere += IIf( y == 1, '', ' AND ' )  + AllTrim( x[4] ) + '=' + Converte( BCS->( &( AllTrim( x[1] ) ) ) ) } )
				
				cQuery := ""
				cQuery += "SELECT " + cCampos
				cQuery += "  FROM " + cNoDetBCS
				cQuery += " WHERE " + cCamposWhere
				oDbExterno:NewAlias( cQuery, 'BCSDET', aTcSetFld )
				
				While !BCSDET->( EOF() )
					
					aAux := {}
					For nI := 1 To Len( aStDetDP )
						If     aStDetDP[nI][DPTEMPRO] .AND. aStDetDP[nI][DPTEMBCS]
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV], BCSDET->( & (aStDetDP[nI][DPCPOPRO] ) ) ) } )
						ElseIf aStDetDP[nI][DPFORCE] == 'S'
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV] ) } )
						EndIf
					Next
					
					If !Empty( aAux )
						aAdd( aCposDet, aAux )
					EndIf
					
					BCSDET->( dbSkip() )
				End
				
				BCSDET->( dbCloseArea() )
				
				
				//
				// NT9 - Reu
				//
				For nI := 1 To Len( aDeParaX )
					If (nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == PadR( aDeParaX[nI][1], 10 ) } ) ) > 0
						aStDetDP[nAt][DPCPOBCS] := aDeParaX[nI][3]
						aStDetDP[nAt][DPTEMPRO] := .T.
						aStDetDP[nAt][DPTEMBCS] := !Empty( aDeParaX[nI][3] )
					EndIf
				Next
				
				If ( nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == 'NT9_TIPOEN' } ) ) > 0
					aStDetDP[nAt][DPBLOCNV] := { || '2' }
				EndIf
				
				aTcSetFld := {}
				cCampos       := MontaCpos( aStDetDP, @aTcSetFld )
				cCamposWhere  := ''
				aEval( aChvRela, { |x,y| cCamposWhere += IIf( y == 1, '', ' AND ' )  + AllTrim( x[4] ) + '=' + Converte( BCS->( &( AllTrim( x[1] ) ) ) ) } )
				
				cQuery := ""
				cQuery += "SELECT " + cCampos
				cQuery += "  FROM " + 'SAPC.REU'
				cQuery += " WHERE " + cCamposWhere
				oDbExterno:NewAlias( cQuery, 'BCSDET', aTcSetFld )
				
				While !BCSDET->( EOF() )
					
					aAux := {}
					For nI := 1 To Len( aStDetDP )
						If     aStDetDP[nI][DPTEMPRO] .AND. aStDetDP[nI][DPTEMBCS]
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV], BCSDET->( & (aStDetDP[nI][DPCPOPRO] ) ) ) } )
						ElseIf aStDetDP[nI][DPFORCE] == 'S'
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV] ) } )
						EndIf
					Next
					
					If !Empty( aAux )
						aAdd( aCposDet, aAux )
					EndIf
					
					BCSDET->( dbSkip() )
				End
				
				BCSDET->( dbCloseArea() )
				
				//
				// NT9 - Terceiro
				//
				For nI := 1 To Len( aDeParaX )
					If (nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == PadR( aDeParaX[nI][1], 10 ) } ) ) > 0
						aStDetDP[nAt][DPCPOBCS] := aDeParaX[nI][4]
						aStDetDP[nAt][DPTEMPRO] := .T.
						aStDetDP[nAt][DPTEMBCS] := !Empty( aDeParaX[nI][4] )
					EndIf
				Next
				
				If ( nAt := aScan( aStDetDP, {|aX| PadR( aX[DPCPOPRO], 10 ) == 'NT9_TIPOEN' } ) ) > 0
					aStDetDP[nAt][DPBLOCNV] := { || '3' }
				EndIf
				
				aTcSetFld := {}
				cCampos       := MontaCpos( aStDetDP, @aTcSetFld )
				cCamposWhere  := ''
				aEval( aChvRela, { |x,y| cCamposWhere += IIf( y == 1, '', ' AND ' )  + AllTrim( x[4] ) + '=' + Converte( BCS->( &( AllTrim( x[1] ) ) ) ) } )
				
				cQuery := ""
				cQuery += "SELECT " + cCampos
				cQuery += "  FROM " + 'SAPC.TERCEIRO_INTERESSADO'
				cQuery += " WHERE " + cCamposWhere
				oDbExterno:NewAlias( cQuery, 'BCSDET', aTcSetFld )
				
				While !BCSDET->( EOF() )
					
					aAux := {}
					For nI := 1 To Len( aStDetDP )
						If     aStDetDP[nI][DPTEMPRO] .AND. aStDetDP[nI][DPTEMBCS]
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV], BCSDET->( & (aStDetDP[nI][DPCPOPRO] ) ) ) } )
						ElseIf aStDetDP[nI][DPFORCE] == 'S'
							aAdd( aAux, { aStDetDP[nI][DPCPOPRO], Eval( aStDetDP[nI][DPBLOCNV] ) } )
						EndIf
					Next
					
					If !Empty( aAux )
						aAdd( aCposDet, aAux )
					EndIf
					
					BCSDET->( dbSkip() )
				End
				
				BCSDET->( dbCloseArea() )
				
				dbSelectArea( 'NSZ' )
				
				aErro := {}
				If !JurImpM3( oModel, cTabImp, cTbImpDet, aCampos, aCposDet, TABDP->ROTINA, @aErro, @aMaster, @aDetail )
					lGeraLog := .T.
					//aEval( aErro, { |x| AutoGrLog( x ) } )
					ListErro( aErro, aCampos, aCposDet, aMaster, aDetail )
				EndIf
				
				dbSelectArea( 'BCS' )
				BCS->( dbSkip() )
				
			End
			
			BCS->( dbCloseArea() )
		EndIf
		
		/////////////
		//
		// Fim do Tratamento da importacao da tabela NSZ
		//
		/////////////
		
	ElseIf Alltrim( TABDP->ROTIMP ) == 'JURIMPMX'
		
		/////////////
		//
		// Tratamento da importacao Modelo X
		//
		/////////////
		
		cFonte := AllTrim( TABDP->ROTINA )
		lRet   := .T.
		
		oModel := FWLoadModel( cFonte )
		oModel:SetOperation( 3 )
		
		aVetStru  := {}
		lGeraLog  := .F.
		
		
		// Monta Hierarquia do Modelo
		aHierarquia := {}   //                                                              \/ Retirar, apenas para teste...
		//MontaHiera( aHierarquia, oModel:aModelStruct[1], 'NS52_OLD/NUQDETAIL/NSZMASTER2/' + 'NU1DETAIL/NTSDETAIL/' )
		MontaHiera( aHierarquia, oModel:aModelStruct[1], IDExcecao( cFonte ) )
		PegaQuery( @aHierarquia, cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp )
		lQryEsp := !Empty(  aHierarquia[1][HIERAQUERY]  )
		
		// Pega as estrutura das tabelas da Hierarquia
		If MontaStru( @aHierarquia, cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp, !lQryEsp )
			
			// Pega os relacionamentos das tabelas da Hierarquia
			If MontaRela( @aHierarquia[1], cTabImport, cCpoImport, cDirLogs, @lGeraLog )
				
				// Pega as campos de select das tabelas da Hierarquia
				If MontaCpoSel( @aHierarquia[1], cTabImport, cCpoImport, cDirLogs, @lGeraLog )
					
					// Trata os dados a partir do pai 1 nivel
					If !lQryEsp
						cQuery := ""
						cQuery += "SELECT " + aHierarquia[1][HIERACPOSE]
						If !Empty( aHierarquia[1][HIERACQRY] )
							cCompleQry := AllTrim( aHierarquia[1][HIERACQRY])
							If SubStr( cCompleQry, Len( cCompleQry ), 1 ) == ','
								cCompleQry := SubStr( cCompleQry, 1, Len( cCompleQry )-1 )
							EndIf
							cQuery += ',' + cCompleQry + ' '
						EndIf
						cQuery += "  FROM " + aHierarquia[1][HIERABCS]
						If !Empty( aHierarquia[1][HIERACFLT] )
							cQuery += " WHERE " + Alltrim( aHierarquia[1][HIERACFLT] )
						EndIf
					Else
						cQuery := aHierarquia[1][HIERAQUERY]
						
					EndIf
					
					oDbExterno:NewAlias( cQuery, 'BCS', aHierarquia[1][HIERASETF] )
					
					If lQryEsp
						aAux := BCS->( dbStruct() )
						SetConvCpo( @aHierarquia[1][HIERAEDP], aHierarquia[1][HIERAEPRO], aAux, 2 )
						SetTcField( 'BCS', aHierarquia[1][HIERAEDP], aHierarquia[1][HIERAEPRO], aAux )
					EndIf
					
					lPrimVez := .T.
					
					While !BCS->( EOF() )
						lRet  := .T.
						oModel:Activate()
						
						aHierarquia[1][HIERADADOS] := {}
						
						For nI := 1 To Len( aHierarquia[1][HIERAEDP] )
							If     aHierarquia[1][HIERAEDP][nI][DPTEMPRO] .AND. aHierarquia[1][HIERAEDP][nI][DPTEMBCS]
								xConteudo  := BCS->( & (aHierarquia[1][HIERAEDP][nI][DPCPOPRO] ) )
								xConteudo  := IIf( Empty( xConteudo ), Criavar( aHierarquia[1][HIERAEDP][nI][DPCPOPRO], .T.), xConteudo )
								xConteudo2 := Eval( aHierarquia[1][HIERAEDP][nI][DPBLOCNV], xConteudo )
								aAdd( aHierarquia[1][HIERADADOS], { aHierarquia[1][HIERAEDP][nI][DPCPOPRO], xConteudo2, aHierarquia[1][HIERAEDP][nI][DPCPOBCS], xConteudo } )
								If !Empty( xConteudo2 )
									If !oModel:SetValue( aHierarquia[1][HIERAID], aHierarquia[1][HIERAEDP][nI][DPCPOPRO], xConteudo2 )
										lRet := .F.
										Exit
									EndIf
								EndIf
							ElseIf aHierarquia[1][HIERAEDP][nI][DPFORCE] == 'S'
								xConteudo2 := Eval( aHierarquia[1][HIERAEDP][nI][DPBLOCNV] )
								aAdd( aHierarquia[1][HIERADADOS], { aHierarquia[1][HIERAEDP][nI][DPCPOPRO], Eval( aHierarquia[1][HIERAEDP][nI][DPBLOCNV] ), aHierarquia[1][HIERAEDP][nI][DPCPOBCS], Eval( aHierarquia[1][HIERAEDP][nI][DPBLOCNV] ) } )
								If !Empty( xConteudo2 )
									If !oModel:SetValue( aHierarquia[1][HIERAID], aHierarquia[1][HIERAEDP][nI][DPCPOPRO], xConteudo2  )
										lRet := .F.
										Exit
									EndIf
								EndIf
							EndIf
						Next
						
						For nI := 1 To Len(  aHierarquia[1][HIERADEP] )
							If !MontaDados( oModel, aHierarquia[1][HIERADEP][nI], aHierarquia[1][HIERADADOS], cTabImport, cCpoImport, cDirLogs, lGeraLog, lPrimVez )
								lRet := .F.
								Exit
							EndIf
						Next
						
						lErroPK := .F.
						If cTabImp == 'RD0'
							lErroPK := !OkPK( cTabImp,, .F., 1 )
							lRet := lErroPK
						EndIf
						
						If lRet
							If ( lRet := oModel:VldData() )
								oModel:CommitData()
							EndIf
						EndIf
						
						If !lRet
							lGeraLog := .T.
							
							If cTabImp <> 'RD0' .OR. ( cTabImp == 'RD0' .AND. !lErroPK )
								aErro    := oModel:GetErrorMessage()
								aMaster  := oModel:GetModel( cTabImp + 'MASTER' ):aDataModel
								ListErro( aErro, aHierarquia[1][HIERADADOS], , aMaster )
							EndIf
						EndIf
						
						oModel:DeActivate()
						
						dbSelectArea( 'BCS' )
						BCS->( dbSkip() )
						
					End
					
					lPrimVez := .F.
					
					BCS->( dbCloseArea() )
					
				Else
					
					lGeraLog := .T.
					AutoGrLog( 'Estruturas de DE/PARA nao conferem. Tabela [' + cTabImp + ']' )
					FechaLog( cTabImp, cDirLogs )
					
				EndIf
				
			Else
				
				lGeraLog := .T.
				AutoGrLog( 'Problemas na Montagem do Relacionamemento de tabelas' )
				FechaLog( cTabImp, cDirLogs )
				
			EndIf
			
		Else
			lGeraLog := .T.
			AutoGrLog( 'Problemas na Montagem da estrutura de tabelas' )
			FechaLog( cTabImp, cDirLogs )
		EndIf
		
		
		
		/////////////
		//
		// Fim do Tratamento da importacao por rotina modelox
		//
		/////////////
		
	ElseIf Alltrim( TABDP->ROTIMP ) == 'JURIMPSA6'
		
		/////////////
		//
		// Tratamento da importacao SA6
		//
		/////////////
		
		CHKFILE( 'SA6' )
		
		If !Carrega( 1, cTabImp, cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aStTabPro, @aStTabBCS, @aStTabDP )
			lGeraLog := .T.
			FechaLog( cTabImp, cDirLogs )
			Return .F.
		EndIf
		
		aStTabDP   := JurVet2Aut( aStTabDP, cTabImp, .F. )
		
		cNomTabBCS := AllTrim( TABDP->OWNERBCS ) + '.' + AllTrim( TABDP->TABBCS )
		
		cQuery := InfoTabImp( cTabImp, cTabImport, 'QUERYESP' )
		
		oDbExterno:NewAlias( cQuery, 'BCS', aTcSetFld )
		
		aAux := BCS->( dbStruct() )
		SetConvCpo( @aStTabDP, aStTabPro, aAux, 2 )
		SetTcField( 'BCS', aStTabDP, aStTabPro, aAux )
		
		
		While !BCS->( EOF() )
			aCampos    := {}
			aCamposOri := {}
			aErro      := {}
			aMaster    := {}
			
			For nI := 1 To Len( aStTabDP )
				If     aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
					xConteudo := BCS->( & (aStTabDP[nI][DPCPOPRO] ) )
					xConteudo := IIf( Empty( xConteudo ), Criavar( aStTabDP[nI][DPCPOPRO], .T.), xConteudo )
					aAdd( aCampos   , { Padr( aStTabDP[nI][DPCPOPRO],10), Eval( aStTabDP[nI][DPBLOCNV], xConteudo ), NIL } )
					aAdd( aCamposOri, { Padr( aStTabDP[nI][DPCPOPRO],10), xConteudo } )
				ElseIf aStTabDP[nI][DPFORCE] == 'S'
					aAdd( aCampos   , { Padr( aStTabDP[nI][DPCPOPRO],10), Eval( aStTabDP[nI][DPBLOCNV] ), NIL } )
					aAdd( aCamposOri, { Padr( aStTabDP[nI][DPCPOPRO],10), Eval( aStTabDP[nI][DPBLOCNV] )  } )
				EndIf
			Next
			
			nModAnt := nModulo
			cModAnt := cModulo
			
			nModulo := 6
			cModulo := 'FIN'
			
			nAux := aScan( aCampos, { |x| PadR( x[1], 10 ) == 'A6_COD    ' } )
			aCampos[nAux][2] := PadR( aCampos[nAux][2],TamSX3('A6_COD')[1] )
			cNumBco  := aCampos[nAux][2]
			
			nAux := aScan( aCampos, { |x| PadR( x[1], 10 ) == 'A6_AGENCIA' } )
			aCampos[nAux][2] := PadR( aCampos[nAux][2],TamSX3('A6_AGENCIA')[1] )
			cNumAge  := aCampos[nAux][2]
			
			nAux := aScan( aCampos, { |x| PadR( x[1], 10 ) == 'A6_NUMCON ' } )
			aCampos[nAux][2] := PadR( aCampos[nAux][2],TamSX3('A6_NUMCON')[1] )
			cNumCta  := aCampos[nAux][2]
			
			cNumBcoOri  := AllTrim( aCamposOri[aScan( aCamposOri, { |x| PadR( x[1], 10 ) == 'A6_COD    ' } )][2] )
			cNumAgeOri  := AllTrim( aCamposOri[aScan( aCamposOri, { |x| PadR( x[1], 10 ) == 'A6_AGENCIA' } )][2] )
			cNumCtaOri  := AllTrim( aCamposOri[aScan( aCamposOri, { |x| PadR( x[1], 10 ) == 'A6_NUMCON ' } )][2] )
			
			dbSelectArea( 'SA6' )
			SA6->( dbSetOrder( 1 ) )
			
			nOpc := IIf( SA6->( dbSeek( xFilial( 'SA6' ) + cNumBco + cNumAge + cNumCta ) ), 4, 3 )
			
			If nOpc == 3
				SA6->( dbGoTop() )
			EndIf
			
			lMsErroAuto    := .F.
			lAutoErrNoFile := .T.
			aLogOpera      := {}
			
			MSExecAuto( { | x, y | MATA070( x, y ) }, aCampos, nOpc )
			
			nModulo := nModAnt
			cModulo := cModAnt
			
			If  lMsErroAuto
				lGeraLog := .T.
				
				If __lSX8
					RollBackSX8()
				EndIf
				
				lGeraLog := .T.
				
				aLogOpera := GetAutoGrLog()
				
				AutoGrLog(  'Erro MSEXECAUTO DE BANCOS' )
				AutoGrLog( ' ' )
				
				aEval( aLogOpera, { |x| AutoGrLog( x ) } )
				
			Else
				
				If __lSX8
					ConfirmSX8()
				EndIf
				
				cCmd  := "UPDATE RCR.CONTAS "
				cCmd  += " SET CODIGOPROTHEUSBANCO = '" + cNumBco + "' ,"
				cCmd  += "     CODIGOPROTHEUSAG    = '" + cNumAge + "' ,"
				cCmd  += "     CODIGOPROTHEUSCONTA = '" + cNumCta + "'  "
				cCmd  += " WHERE "
				cCmd  += "      BANCCODIGO  = '" + cNumBcoOri + "' "
				cCmd  += " AND  CTACAGENCIA = '" + cNumAgeOri + "' "
				cCmd  += " AND  CTACCONTA   = '" + cNumCtaOri + "' "
				
				If oDbExterno:ExecQuery( cCmd, 'BCS' )
					If !oDbExterno:ExecQuery( 'COMMIT', 'BCS' )
						lGeraLog := .T.
						AutoGrLog(  'Erro no COMMIT da tabela de BANCOS NO ORACLE' )
						AutoGrLog(  'Tentou Gravar: ' )
						AutoGrLog(  "  CODIGOPROTHEUSBANCO = '" + cNumBco + "' " )
						AutoGrLog(  "  CODIGOPROTHEUSAG    = '" + cNumAge + "' " )
						AutoGrLog(  "  CODIGOPROTHEUSCONTA = '" + cNumCta + "' " )
						AutoGrLog(  'Para o Banco: ' )
						AutoGrLog(  "  BANCCODIGO  = '" + cNumBcoOri + "' " )
						AutoGrLog(  "  CTACAGENCIA = '" + cNumAgeOri + "' " )
						AutoGrLog(  "  CTACCONTA   = '" + cNumCtaOri + "' " )
						AutoGrLog(  'Comando: ' )
						AutoGrLog( cCmd )
					EndIf
				Else
					lGeraLog := .T.
					AutoGrLog(  'Erro no UPDATE da tabela de BANCOS NO ORACLE' )
					AutoGrLog(  'Tentou Gravar: ' )
					AutoGrLog(  "  CODIGOPROTHEUSBANCO = '" + cNumBco + "' " )
					AutoGrLog(  "  CODIGOPROTHEUSAG    = '" + cNumAge + "' " )
					AutoGrLog(  "  CODIGOPROTHEUSCONTA = '" + cNumCta + "' " )
					AutoGrLog(  'Para o Banco: ' )
					AutoGrLog(  "  BANCCODIGO  = '" + cNumBcoOri + "' " )
					AutoGrLog(  "  CTACAGENCIA = '" + cNumAgeOri + "' " )
					AutoGrLog(  "  CTACCONTA   = '" + cNumCtaOri + "' " )
					AutoGrLog(  'Comando: ' )
					AutoGrLog( cCmd )
				EndIf
				
			EndIf
			
			BCS->( dbSkip() )
			
		End
		
		BCS->( dbCloseArea() )
		
		lGeraLog := .T.
		
		/////////////
		//
		// Fim do Tratamento da importacao SA6
		//
		/////////////
		
		
	ElseIf Alltrim( TABDP->ROTIMP ) == 'JURIMPCTT'
		
		/////////////
		//
		// Tratamento da importacao CTT
		//
		/////////////
		
		CHKFILE( 'CTT' )
		CTT->( dbSetOrder( 1 ) )
		
		If !CTT->( dbSeek( xFilial( 'CTT' ) ) )
			
			If !Carrega( 1, cTabImp, cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aStTabPro, @aStTabBCS, @aStTabDP )
				lGeraLog := .T.
				FechaLog( cTabImp, cDirLogs )
				Return .F.
			EndIf
			
			aStTabDP   := JurVet2Aut( aStTabDP, cTabImp, .F. )
			
			cNomTabBCS := AllTrim( TABDP->OWNERBCS ) + '.' + AllTrim( TABDP->TABBCS )
			
			aTcSetFld := {}
			cCampos := MontaCpos( aStTabDP, @aTcSetFld )
			
			If Empty( cCampos )
				lGeraLog := .T.
				AutoGrLog( 'Estruturas de DE/PARA nao conferem. Tabela [' + cTabImp + ']' )
				
			Else
				
				cQuery := ""
				cQuery += "SELECT " + cCampos
				If !Empty( TABDP->COMPLQRY )
					cCompleQry := AllTrim( TABDP->COMPLQRY )
					If SubStr( cCompleQry, Len( cCompleQry ), 1 ) == ','
						cCompleQry := SubStr( cCompleQry, 1, Len( cCompleQry )-1 )
					EndIf
					cQuery += ',' + cCompleQry + ' '
				EndIf
				cQuery += "  FROM " + cNomTabBCS
				If !Empty( TABDP->FILTRO )
					cQuery += " WHERE " + Alltrim( TABDP->FILTRO )
				EndIf
				
				oDbExterno:NewAlias( cQuery, 'BCS', aTcSetFld )
				
				While !BCS->( EOF() )
					aCampos   := {}
					aCamposOri:= {}
					aErro     := {}
					aMaster   := {}
					
					For nI := 1 To Len( aStTabDP )
						If     aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
							xConteudo := BCS->( & (aStTabDP[nI][DPCPOPRO] ) )
							xConteudo := IIf( Empty( xConteudo ), Criavar( aStTabDP[nI][DPCPOPRO], .T.), xConteudo )
							aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV], xConteudo ), NIL } )
							aAdd( aCamposOri, { Padr( aStTabDP[nI][DPCPOPRO],10), xConteudo  } )
							
						ElseIf aStTabDP[nI][DPFORCE] == 'S'
							aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV] ), NIL } )
							aAdd( aCamposOri, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV] ) } )
						EndIf
						
					Next
					
					nAux := aScan( aCampos, { |x| PadR( x[1], 10 ) == 'CTT_CUSTO ' } )
					aCampos[nAux][2] := PadR( aCampos[nAux][2],TamSX3('CTT_CUSTO')[1] )
					cNumCC := aCampos[nAux][2]
					
					cNumCCOri := AllTrim( aCamposOri[aScan( aCamposOri, { |x| PadR( x[1], 10 ) == 'CTT_CUSTO ' } )][2] )
					
					lMsErroAuto    := .F.
					lAutoErrNoFile := .T.
					aLogOpera      := {}
					
					MSExecAuto( { | x, y | CTBA030( x, y ) }, aCampos, 3 )
					
					If  lMsErroAuto
						
						If __lSX8
							RollBackSX8()
						EndIf
						
						lGeraLog := .T.
						
						aLogOpera := GetAutoGrLog()
						
						AutoGrLog( 'Erro MSEXECAUTO DE CENTRO DE CUSTOS' )
						AutoGrLog( ' ' )
						
						aEval( aLogOpera, { |x| AutoGrLog( x ) } )
						
					Else
						
						If __lSX8
							ConfirmSX8()
						EndIf
						
						cCmd  := "UPDATE RCR.AREA "
						cCmd  += " SET CODIGOPROTHEUSCC = '" + cNumCC + "' "
						cCmd  += " WHERE SIGLA = '" + cNumCCOri + "' "
						
						If oDbExterno:ExecQuery( cCmd, 'BCS' )
							If !oDbExterno:ExecQuery( 'COMMIT', 'BCS' )
								lGeraLog := .T.
								AutoGrLog(  'Erro no COMMIT da tabela de CENTRO DE CUSTOS NO ORACLE' )
								AutoGrLog(  'Tentou Gravar: ' )
								AutoGrLog(  "  CODIGOPROTHEUSCC = '" + cNumCC + "' " )
								AutoGrLog(  'Para o Banco: ' )
								AutoGrLog(  "  SIGLA = '" + cNumCCOri + "' " )
								AutoGrLog(  'Comando: ' )
								AutoGrLog( cCmd )
							EndIf
						Else
							lGeraLog := .T.
							AutoGrLog(  'Erro no UPDATE da tabela de CENTRO DE CUSTOS NO ORACLE' )
							AutoGrLog(  'Tentou Gravar: ' )
							AutoGrLog(  "  CODIGOPROTHEUSCC = '" + cNumCC + "' " )
							AutoGrLog(  'Para o Banco: ' )
							AutoGrLog(  "  SIGLA = '" + cNumCCOri + "' " )
							AutoGrLog(  'Comando: ' )
							AutoGrLog( cCmd )
							AutoGrLog( cCmd )
						EndIf
						
					EndIf
					
					BCS->( dbSkip() )
					
				End
				
				BCS->( dbCloseArea() )
				
			EndIf
			
		Else
			lGeraLog := .T.
			AutoGrLog(  'TABELA DE CENTRO DE CUSTOS JA POPULADA. LIMPE PARA FAZER IMPORTACAO' )
			
		EndIf
		
		lGeraLog := .T.
		
		/////////////
		//
		// Fim do Tratamento da importacao CTT
		//
		/////////////
		
		
	ElseIf Alltrim( TABDP->ROTIMP ) == 'JURIMPCTO'
		
		/////////////
		//
		// Tratamento da importacao CTO
		//
		/////////////
		
		CHKFILE( 'CTO' )
		CTO->( dbSetOrder( 1 ) )
		
		If !CTO->( dbSeek( xFilial( 'CTO' ) ) )
			
			If !Carrega( 1, cTabImp, cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aStTabPro, @aStTabBCS, @aStTabDP )
				lGeraLog := .T.
				FechaLog( cTabImp, cDirLogs )
				Return .F.
			EndIf
			
			aStTabDP   := JurVet2Aut( aStTabDP, cTabImp, .F. )
			
			cNomTabBCS := AllTrim( TABDP->OWNERBCS ) + '.' + AllTrim( TABDP->TABBCS )
			
			aTcSetFld := {}
			cCampos := MontaCpos( aStTabDP, @aTcSetFld )
			
			If Empty( cCampos )
				lGeraLog := .T.
				AutoGrLog( 'Estruturas de DE/PARA nao conferem. Tabela [' + cTabImp + ']' )
				
			Else
				
				cQuery := ""
				cQuery += "SELECT " + cCampos
				If !Empty( TABDP->COMPLQRY )
					cCompleQry := AllTrim( TABDP->COMPLQRY )
					If SubStr( cCompleQry, Len( cCompleQry ), 1 ) == ','
						cCompleQry := SubStr( cCompleQry, 1, Len( cCompleQry )-1 )
					EndIf
					cQuery += ',' + cCompleQry + ' '
				EndIf
				cQuery += "  FROM " + cNomTabBCS
				If !Empty( TABDP->FILTRO )
					cQuery += " WHERE " + Alltrim( TABDP->FILTRO )
				EndIf
				
				oDbExterno:NewAlias( cQuery, 'BCS', aTcSetFld )
				cSeqMoeda := '01'
				
				While !BCS->( EOF() )
					aCampos   := {}
					aCamposOri:= {}
					aErro     := {}
					aMaster   := {}
					
					For nI := 1 To Len( aStTabDP )
						If     aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
							xConteudo := BCS->( & (aStTabDP[nI][DPCPOPRO] ) )
							xConteudo := IIf( Empty( xConteudo ), Criavar( aStTabDP[nI][DPCPOPRO], .T.), xConteudo )
							aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV], xConteudo ), NIL } )
							aAdd( aCamposOri, { Padr( aStTabDP[nI][DPCPOPRO],10), xConteudo  } )
							
						ElseIf aStTabDP[nI][DPFORCE] == 'S'
							aAdd( aCampos, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV] ), NIL } )
							aAdd( aCamposOri, { aStTabDP[nI][DPCPOPRO], Eval( aStTabDP[nI][DPBLOCNV] ) } )
						EndIf
						
					Next
					
					nAux := aScan( aCampos, { |x| PadR( x[1], 10 ) == 'CTO_MOEDA ' } )
					aCampos[nAux][2] := PadR( aCampos[nAux][2],TamSX3('CTO_MOEDA')[1] )
					cNumMoe:= aCampos[nAux][2]
					
					cNumMoeOri := AllTrim( aCamposOri[aScan( aCamposOri, { |x| PadR( x[1], 10 ) == 'CTO_MOEDA ' } )][2] )
					
					lMsErroAuto    := .F.
					lAutoErrNoFile := .T.
					aLogOpera      := {}
					
					//MSExecAuto( { | x, y | CTBA030( x, y ) }, aCampos, 3 )
					If AllTrim( cNumMoeOri ) == 'R'
						cNumMoe   := '01'
					Else
						cSeqMoeda := Soma1( cSeqMoeda )
						cNumMoe   := cSeqMoeda
					EndIf
					
					RecLock( 'CTO', .T. )
					For nI := 1 To Len( aCampos )
						If ( nAux := CTO->( FieldPos( aCampos[nI][1] ) ) ) > 0
							CTO->( FieldPut( nAux, aCampos[nI][2] ) )
						EndIf
					Next
					CTO->CTO_MOEDA := cNumMoe
					CTO->CTO_FILIAL:= xFilial( 'CTO' )
					MsUnlock()
					
					/*
					If  lMsErroAuto
					
					If __lSX8
					RollBackSX8()
					EndIf
					
					lGeraLog  := .T.
					aLogOpera := GetAutoGrLog()
					
					AutoGrLog( 'Erro MSEXECAUTO DE MOEDAS' )
					AutoGrLog( ' ' )
					
					aEval( aLogOpera, { |x| AutoGrLog( x ) } )
					
					Else
					
					If __lSX8
					ConfirmSX8()
					EndIf
					
					cCmd  := "UPDATE RCR.MOEDA "
					cCmd  += " SET MOEDAINTEGRACAO = '" + cNumMoe + "' "
					cCmd  += " WHERE CODIGO = '" + cNumMoeOri + "' "
					
					If oDbExterno:ExecQuery( cCmd, 'BCS' )
					If !oDbExterno:ExecQuery( 'COMMIT', 'BCS' )
					lGeraLog := .T.
					AutoGrLog(  'Erro no COMMIT da tabela de MOEDAS NO ORACLE' )
					AutoGrLog(  'Tentou Gravar: ' )
					AutoGrLog(  "  MOEDAINTEGRACAO = '" + cNumMoe + "' " )
					AutoGrLog(  'Para o Banco: ' )
					AutoGrLog(  "  CODIGO = '" + cNumMoeOri + "' " )
					AutoGrLog(  'Comando: ' )
					AutoGrLog( cCmd )
					EndIf
					Else
					lGeraLog := .T.
					AutoGrLog(  'Erro no UPDATE da tabela de MOEDAS NO ORACLE' )
					AutoGrLog(  'Tentou Gravar: ' )
					AutoGrLog(  "  MOEDAINTEGRACAO = '" + cNumMoe + "' " )
					AutoGrLog(  'Para o Banco: ' )
					AutoGrLog(  "  CODIGO = '" + cNumMoeOri + "' " )
					AutoGrLog(  'Comando: ' )
					AutoGrLog( cCmd )
					EndIf
					
					EndIf
					*/
					BCS->( dbSkip() )
					
				End
				
				BCS->( dbCloseArea() )
				
			EndIf
			
		Else
			lGeraLog := .T.
			AutoGrLog(  'TABELA DE MOEDAS JA POPULADA. LIMPE PARA FAZER IMPORTACAO' )
			
		EndIf
		
		lGeraLog := .T.
		
		/////////////
		//
		// Fim do Tratamento da importacao CTO
		//
		/////////////
		
		
	Else
		lGeraLog := .T.
		AutoGrLog( 'Funcao para importacao da tabela nao existe no repositorio. Tabela Protheus: [' + cTabImp + '] / Funcao: [' + AllTrim( TABDP->ROTIMP) + ']' )
		FechaLog( cTabImp, cDirLogs )
		
	EndIf
	
ElseIf TABDP->IMPORTAR == 'P'
	
	/////////////
	//
	// Tratamento da importacao Por Procedure
	//
	/////////////
	/*
	cFonte := AllTrim( TABDP->ROTINA )
	oModel := FWLoadModel( cFonte )
	oModel:SetOperation( 3 )
	
	aVetStru  := {}
	lGeraLog  := .F.
	
	// Monta Hierarquia do Modelo
	aHierarquia := {}
	MontaHiera( aHierarquia, oModel:aModelStruct[1], IDExcecao( cFonte ) )
	PegaQuery( @aHierarquia, cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp )
	
	// Pega as estrutura das tabelas da Hierarquia
	If MontaStru( @aHierarquia, cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp )
	
	cProc := "declare "
	cProc += "  cursor cCursor is "
	cProc += "     select "
	
	aStruBCS    := aHierarquia[1][HIERAEBCS]
	aStruPRO    := aHierarquia[1][HIERAEPRO]
	aStruDP     := aHierarquia[1][HIERAEDP]
	cAuxNVLCHAR := "NVL( ##BCS##, ' ')"
	cAuxNVLNUM  := "NVL( ##BCS##, 0  )"
	cAuxTOCHAR  := "TO_CHAR( ##BCS##, 'yyyymmdd' )"
	cAuxPADL    := "LPAD( ##BCS##, ##TAM## )"
	cAuxPADR    := "RPAD( ##BCS##, ##TAM## )"
	
	
	For nI := 1 To Len( aStruDP )
	
	nPosPro := aScan( aStruPRO, { |x| AllTrim( x[1] ) == AllTrim( aStruDP[nI][DPCPOPRO] ) } )
	nPosBCS := aScan( aStruBCS, { |x| AllTrim( x[1] ) == AllTrim( aStruDP[nI][DPCPOBCS] ) } )
	cAux := ''
	If nPosPro > 0 .AND. nPosPro nPosBCS > 0
	
	If     aStruBCS[nI][DPTIPBCS] == 'D'
	cAux := StrTran( cAuxTOCHAR , '##BCS##', aStruDP[nI][DPCPOBCS]  )
	cAux := StrTran( cAuxNVLCHAR, '##BCS##', cAux )
	ElseIf aStruBCS[nI][DPTIPBCS] == 'C'
	cAux := StrTran( cAuxNVLCHAR, '##BCS##', aStruDP[nI][DPCPOBCS] )
	ElseIf aStruBCS[nI][DPTIPBCS] == 'N'
	cAux := StrTran( cAuxNVLNUM , '##BCS##', aStruDP[nI][DPCPOBCS] )
	EndIf
	
	EndIf
	
	
	For nI := 1 To Len( aStTabDP )
	
	aStTabDP[nI][DPTEMPRO] := .F.
	aStTabDP[nI][DPTEMBCS] := .F.
	
	nPosPro := aScan( aStTabPro, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][DPCPOPRO] ) } )
	nPosBCS := aScan( aStTabBCS, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][nRefBCS]  ) } )
	
	If  nPosPro > 0
	aStTabDP[nI][DPTEMPRO] := .T.
	EndIf
	
	If   nPosBCS > 0
	aStTabDP[nI][DPTEMBCS] := .T.
	EndIf
	
	If  nPosPro > 0 .AND. nPosBCS > 0
	
	If 	Empty( aStTabDP[nI][DPBLOCNV] )
	
	If     aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'N'
	//
	// Alguns campo passaram de numerico para string
	//
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadL( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ', "0" ) }' )
	
	ElseIf aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'C' .AND. aStTabPro[nPosPro][3] <> aStTabBCS[nPosBCS][3] .and. Empty( aStTabDP[nI][DPBLOCNV] )
	//
	// Alguns campos mudaram o tamanho
	//
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadR( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ') }' )
	
	ElseIf Empty( aStTabDP[nI][DPBLOCNV] )
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
	
	EndIf
	
	EndIf
	
	Else
	If 	Empty( aStTabDP[nI][DPBLOCNV] )
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
	EndIf
	
	EndIf
	
	Next
	
	
	Next
	
	EndIf
	
	*/
EndIf

cCmd := "UPDATE TABIMPORT SET JAIMPORT = 'S' WHERE TABPRO = '" + cTabImp + "' "
lCmd := ( ( nErro := TcSqlExec( cCmd ) ) == 0 )

If !lCmd
	lGeraLog := .T.
	lRet     := .F.
	AutoGrLog( 'Erro ao atualizar flag de Ja Importado da tabela. Tabela [' + cTabImp + ']' )
Endif

If lGeraLog
	FechaLog( cTabImp, cDirLogs )
Else
	FErase( NomeAutoLog() )
EndIf

//-----------------------------------------------
Recover
lGeraLog := .T.
AutoGrLog( cMsgRuntime )
FechaLog( cTabImp, cDirLogs )

End Sequence
ErrorBlock( bBlockErro )
//-----------------------------------------------

RpcClearEnv()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ JURIMPM3 บAutor  ณ Ernani Forastieri  บ Data ณ  25/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Modelo3 Generica para importar do SisJuri para o Protheus  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function JURIMPM3( oModel, cMaster, cDetail, aCpoMaster, aCpoDetail, cFonte, aErro, aMaster, aDetail )
Local  oAux, oStruct
Local  nI        := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.

dbSelectArea( cDetail )
dbSetOrder( 1 )

dbSelectArea( cMaster )
dbSetOrder( 1 )

oModel:Activate()

oAux    := oModel:GetModel( cMaster + 'MASTER' )
oStruct := oAux:GetStruct()
aAux	:= oStruct:GetFields()

If lRet
	For nI := 1 To Len( aCpoMaster )
		If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoMaster[nI][1] ) } ) ) > 0
			If !Empty( aCpoMaster[nI][2] )
				If !( lAux := oModel:SetValue( cMaster + 'MASTER', aCpoMaster[nI][1], aCpoMaster[nI][2] ) )
					lRet    := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
EndIf


If lRet
	oAux     := oModel:GetModel( cDetail + 'DETAIL' )
	oStruct  := oAux:GetStruct()
	aAux	 := oStruct:GetFields()
	nItErro  := 0
	
	For nI := 1 To Len( aCpoDetail )
		If nI > 1
			If  ( nItErro := oAux:AddLine() ) <> nI
				lRet    := .F.
				Exit
			EndIf
		EndIf
		
		For nJ := 1 To Len( aCpoDetail[nI] )
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoDetail[nI][nJ][1] ) } ) ) > 0
				If !Empty( aCpoDetail[nI][nJ][2]  )
					If !( lAux := oModel:SetValue( cDetail + 'DETAIL', aCpoDetail[nI][nJ][1], aCpoDetail[nI][nJ][2] ) )
						lRet    := .F.
						nItErro := nI
						Exit
					EndIf
				EndIf
			EndIf
		Next
		
		If !lRet
			Exit
		EndIf
		
	Next
	
EndIf

If lRet
	If ( lRet := oModel:VldData() )
		oModel:CommitData()
	EndIf
EndIf

If !lRet
	aErro   := oModel:GetErrorMessage()
	aAdd( aErro, nItErro )
	aMaster := oModel:GetModel( cMaster + 'MASTER' ):aDataModel
	aDetail := aClone( aCpoDetail )
	//aC := oModel:GetModel( cDetail + 'DETAIL' ):aCols
	//aH := oModel:GetModel( cDetail + 'DETAIL' ):aHeader
	
	//For nI := 1 To Len( aCpoDetail )
	//	aAux := {}
	
	//	For nJ := 1 To Len( aCpoDetail[nI] )
	//		aAdd( aAux, { aH[nJ], aCpoDetail[nI][nJ][1] }
	//Next
	//		aEval( aH, { |x,y| aAdd( aAux, { x[2], aC[nI][y] } ) } )
	//		aAdd( aDetail, aAux )
	//	Next
	//Next
	
EndIf

oModel:DeActivate()

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ExistBCS บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica a existencia de uma tabela na base a ser          บฑฑ
ฑฑบ          ณ importada                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExistBCS( cOwner, cTabela )
Local aArea  := GetArea()
Local cQuery := ''
Local lRet   := .F.

cQuery += "SELECT COUNT(*) QTD FROM all_objects "
cQuery += " WHERE object_type = 'TABLE' "
cQuery += "   AND OWNER = '" + AllTrim( cOwner ) + "' "
cQuery += "   AND OBJECT_NAME = '" + AllTrim( cTabela ) + "' "
oDbExterno:NewAlias( cQuery, 'TMP1' )

lRet := ( TMP1->QTD > 0 )

TMP1->( dbCloseArea() )

RestArea( aArea )

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ StrutBCS บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a estrutura de uma tabela da base a ser importada  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function StrutBCS( cOwner, cTabela )
Local aArea  := GetArea()
Local cQuery := ''
Local aRet   := {}

cQuery += "SELECT A.COLUMN_NAME CAMPO, A.DATA_TYPE TIPO, A.DATA_LENGTH TAMANHO, A.DATA_PRECISION DEC, A.DATA_SCALE , B.COMMENTS "
cQuery += "  FROM  sys.all_tab_columns A  "
cQuery += " INNER JOIN sys.all_col_comments B "
cQuery += "    ON B.OWNER       = A.OWNER "
cQuery += "   AND B.TABLE_NAME  = A.TABLE_NAME "
cQuery += "   AND B.COLUMN_NAME = A.COLUMN_NAME "
cQuery += " WHERE A.TABLE_NAME = '" + AllTrim( cTabela ) + "' "
cQuery += "   AND A.OWNER = '" + AllTrim( cOwner ) + "' "
//dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , 'TMP1', .T., .T. )
oDbExterno:NewAlias( cQuery, 'TMP1' )

TMP1->( dbEVal( { || aAdd( aRet, { AllTrim( TMP1->CAMPO ), TipoProt( TMP1->TIPO ), TMP1->TAMANHO, TMP1->DEC } ) } ,, { || !EOF() } ) )
TMP1->( dbCloseArea() )

RestArea( aArea )
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ JURAIMP  บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para importar tabelas do SisJuri para o Protheus    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function StrutDP( cTabela, cTabImp, cCpoImp )
Local aArea  := GetArea()
Local cQuery := ''
Local aRet   := {}
Local cTmp   := GetNextAlias()

cQuery += "SELECT CAMPOPRO, CAMPOBCS, CONVER, FORCEIMP "
cQuery += "  FROM " + cTabImp + " TAB "
cQuery += " INNER JOIN " + cCpoImp + " CPO "
cQuery += "    ON CPO.TABBCS   = TAB.TABBCS "
cQuery += "   AND CPO.OWNERBCS = TAB.OWNERBCS "
cQuery += "   AND CPO.TABPRO   = '" + cTabela + "' "
cQuery += "   AND CPO.CAMPOPRO LIKE '" +  PrefixoCpo( cTabela ) + "_%'
cQuery += " WHERE TAB.TABPRO = '" + AllTrim( cTabela ) + "' "
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .T. )

//(cTmp)->( dbEVal( { || aAdd( aRet, { AllTrim( (cTmp)->CAMPOPRO), AllTrim( (cTmp)->CAMPOBCS ), IIf( Empty( (cTmp)->CONVER ), {|x| x}, &((cTmp)->CONVER)) } ) } ,, { || !EOF() } ) )
(cTmp)->( dbEVal( { || aAdd( aRet, { AllTrim( (cTmp)->CAMPOPRO), AllTrim( (cTmp)->CAMPOBCS ), IIf( Empty( (cTmp)->CONVER ), '', &((cTmp)->CONVER)), (cTmp)->FORCEIMP } ) } ,, { || !EOF() } ) )
(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDadosBCS บAutor  ณ Ernani Forastieri   บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pega o dados da tabela                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DadosBCS( cTabela, cTabImp, cTabBCS, cComplQry, cFiltro )
Local aArea  := GetArea()
Local cQuery := ''
//Local cRet   := ''
Local cTmp   := GetNextAlias()

Default cTabBCS   := ''
Default cComplQry := ''
Default cFiltro   := ''

cQuery += "SELECT OWNERBCS, TABBCS, COMPLQRY, FILTRO "
cQuery += "  FROM " + cTabImp + " TAB "
cQuery += " WHERE TABPRO = '" + AllTrim( cTabela ) + "' "
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .T. )

If !(cTmp)->( EOF() )
	cTabBCS   := AllTrim( (cTmp)->OWNERBCS  - '.' - (cTmp)->TABBCS )
	cComplQry := AllTrim( (cTmp)->COMPLQRY )
	cFiltro   := AllTrim( (cTmp)->FILTRO   )
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณInfoTabImบAutor  ณ Ernani Forastieri   บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pega o dados da tabela de importacao                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InfoTabImp( cTabela, cTabImport, cCpoRet )
Local aArea  := GetArea()
Local cQuery := ''
//Local cRet   := ''
Local cTmp   := GetNextAlias()

Default cCpoRet := 'TABPRO'

cQuery += "SELECT R_E_C_N_O_ RECNO  "
cQuery += "  FROM " + cTabImport + " TAB "
cQuery += " WHERE TABPRO = '" + AllTrim( cTabela ) + "' "
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .T. )

If !(cTmp)->( EOF() )
	TABDP->( dbGoTo( (cTmp)->RECNO ) )
	cRet := TABDP->( FieldGet( FieldPos( cCpoRet ) ) )
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TipoProt บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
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

cTipo := Upper( Alltrim( cTipo ) )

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
ฑฑบPrograma  ณMontaCposบAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta string para select de campos                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaCpos( aStTabDP, aTcSetFld )
Local cRet := ''
Local nI   := 0


For nI := 1 To Len( aStTabDP )
	If aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
		If     aStTabDP[nI][DPTIPBCS] == 'D'
			cRet += "TO_CHAR(" + AllTrim( aStTabDP[nI][DPCPOBCS] ) + ", 'yyyymmdd')"
			aAdd( aTcSetFld, { aStTabDP[nI][DPCPOPRO], 'D',  8, 0 } )
			//		ElseIf aStTabDP[nI][DPTIPBCS]=='C'
			//			cRet += "'" + AllTrim( aStTabDP[nI][DPCPOBCS] ) + "'"
		Else
			cRet += AllTrim( aStTabDP[nI][DPCPOBCS] )
		EndIf
		cRet += ' ' + aStTabDP[nI][DPCPOPRO] + ', '
	EndIf
Next

cRet := SubStr( cRet, 1, Len( cRet ) - 2   )
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FechaLog บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Finaliza arquivo de LOG                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FechaLog( cTabela, cDirLogs )
Local cArqLog := cTabela + '_' + DToS( Date() ) + '_' + StrTran( Time(), ':', '' ) + '.log'
AutoGrLog( Replicate( '-', 78 ) )
AutoGrLog( ' ' )
AutoGrLog( 'Finalizado ' + DToC( Date() ) + ' - ' + Time() )
//conout( 'Fechando tabela ' + ctabela + ' movendo ' + cArqLog )
MostraErro( cDirLogs, cArqLog )
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Carrega( nOpera, cTabImp, cTabImport, cCpoImport, cDirLogs, lGeraLog, aStTabPro, aStTabBCS, aStTabDP, lSetConver )
Local aArea     := GetArea()
Local aAreaDP   := TABDP->( GetArea() )
Local lRet      := .T.
Local aAux      := {}
Local cOwnerBCS := ''
Local cTabBCS   := ''
Local nPos      := 0
Local nI        := 0
Local nPosPro   := 0
Local nPosBCS   := 0
Local lContinua := .T.

Default lSetConver := .T.


If     nOpera == 1
	TABDP->( dbSetOrder( 1 ) )
ElseIf nOpera == 2
	TABDP->( dbSetOrder( 2 ) )
ElseIf nOpera == 3
	TABDP->( dbSetOrder( 3 ) )
EndIf

If !TABDP->( dbSeek( cTabImp ) )
	AutoGrLog( 'Tabela Protheus nao encontrada na tabela DE/PARA. Tabela Protheus: [' + cTabImp + ']' )
	lGeraLog := .T.
	Return .F.
EndIf

If     nOpera == 1
	cOwnerBCS := TABDP->OWNERBCS
	cTabBCS   := TABDP->TABBCS
ElseIf nOpera == 2
	cOwnerBCS := SubStr( TABDP->TABDETBCS,  1, At('.', TABDP->TABDETBCS ) - 1 )
	cTabBCS   := SubStr( TABDP->TABDETBCS,  At('.', TABDP->TABDETBCS )+ 1)
ElseIf nOpera == 3
	cOwnerBCS := SubStr( TABDP->TABDETBCS2, 1, At('.', TABDP->TABDETBCS2 ) - 1 )
	cTabBCS   := SubStr( TABDP->TABDETBCS2, At('.', TABDP->TABDETBCS2 )+ 1)
EndIf

If Empty( cOwnerBCS )
	If     nOpera == 1
		AutoGrLog( 'Owner Tabela SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	ElseIf nOpera == 2
		AutoGrLog( 'Owner Tabela de Detalhe SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	Elseif nOpera == 3
		AutoGrLog( 'Owner Tabela de Detalhe 2 SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	EndIf
	lContinua := .F.
EndIf

If Empty( cTabBCS )
	If     nOpera == 1
		AutoGrLog( 'Tabela SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	ElseIf nOpera == 2
		AutoGrLog( 'Tabela de Detalhe SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	ElseIf  nOpera == 3
		AutoGrLog( 'Tabela de Detalhe SisJuri nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + ']' )
	EndIf
	lContinua := .F.
EndIf

If     TABDP->MODELO == '4' .AND. ( Empty( TABDP->TABDETPRO2 ) .OR. Empty( TABDP->TABDETPRO  ) )
	AutoGrLog( 'Tabela de Detalhe 2 Protheus nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + ']' )
	lContinua := .F.
ElseIf TABDP->MODELO == '3' .AND. Empty( TABDP->TABDETPRO  )
	AutoGrLog( 'Tabela de Detalhe Protheus nao informado na tabela DE/PARA. Tabela Protheus: [' + cTabImp + ']' )
	lContinua := .F.
EndIf

If !ExistBCS( cOwnerBCS, cTabBCS )
	AutoGrLog( 'Tabela SisJuri nao encontrada na tabela DE/PARA. Tabela Protheus: [' + cTabImp + '] / Owner BCS: [' + cOwnerBCS + '] / Tabela BCS: [' + cTabBCS + ']' )
	lContinua := .F.
EndIf

If !lContinua
	lGeraLog := .T.
	Return .F.
EndIf

aStTabPro := (cTabImp)->( dbStruct() )
aStTabBCS := StrutBCS( cOwnerBCS, cTabBCS )
aStTabDP  := StrutDP( cTabImp, cTabImport, cCpoImport )

aAux := {}
aEval( aStTabDP, { |x,y| aAdd( aStTabDP[y], .F. ), aAdd( aStTabDP[y], .F. ), aAdd( aStTabDP[y], '' ),  aAdd( aStTabDP[y], '' ) } )

//
// Verifica tipo de cada campo
//
For nI := 1 To Len( aStTabDP )
	If ( nPos := aScan( aStTabPro, { |z| AllTrim( z[1] ) == AllTrim( aStTabDP[nI][DPCPOPRO] ) } ) ) > 0
		aStTabDP[nI][DPTIPPRO] := aStTabPro[nPos][2]
	EndIf
	If ( nPos := aScan( aStTabBcs, { |z| AllTrim( z[1] ) == AllTrim( aStTabDP[nI][DPCPOBCS] ) } ) ) > 0
		aStTabDP[nI][DPTIPBCS] := aStTabBcs[nPos][2]
	EndIf
Next


//
// Verifica campos da estrutura atual da tabela Protheus que nao existem
// na tabela de/para
//
For nI := 1 To Len( aStTabPro )
	If !'_FILIAL' $ aStTabPro[nI][1]
		If ( nPos := aScan( aStTabDP, { |z| AllTrim( z[DPCPOPRO] ) == AllTrim( aStTabPro[nI][1] ) } ) ) == 0
			lGeraLog := .T.
			AutoGrLog( 'Campo do PROTHEUS nใo encontrado na tabela de/para. Tabela [' + cTabImp + '] / Campo [' + aStTabPro[nI][1] + ']' )
		Else
			aStTabDP[nPos][DPTEMPRO] := .T.
		Endif
	Endif
Next

//
// Verifica campos da estrutura atual da tabela BCS que nao existem
// na tabela de/para
//
For nI := 1 To Len( aStTabBCS )
	If ( nPos := aScan( aStTabDP, { |z| AllTrim( z[DPCPOBCS] ) == AllTrim( aStTabBCS[nI][1] ) } ) ) == 0
		lGeraLog := .T.
		AutoGrLog( 'Campo do SISJURI nใo encontrado na tabela de/para. Tabela  [' + cTabImp + '] / Campo [' + aStTabBCS[nI][1] + ']' )
	Else
		aStTabDP[nPos][DPTEMBCS] := .T.
	Endif
Next

If lSetConver
	SetConvCpo( @aStTabDP, aStTabPro, aStTabBCS, 1 )
	/*
	For nI := 1 To Len( aStTabDP )
	nPosPro := aScan( aStTabPro, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][DPCPOPRO] ) } )
	nPosBCS := aScan( aStTabBCS, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][DPCPOBCS] ) } )
	
	If nPosPro > 0 .AND. nPosBCS > 0
	If 	Empty( aStTabDP[nI][DPBLOCNV] )
	
	If     aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'N'
	//
	// Alguns campo passaram de numerico para string
	//
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadL( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ', "0" ) }' )
	
	ElseIf aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'C' .AND. aStTabPro[nPosPro][3] <> aStTabBCS[nPosBCS][3] .and. Empty( aStTabDP[nI][DPBLOCNV] )
	//
	// Alguns campos mudaram o tamanho
	//
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadR( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ') }' )
	
	ElseIf Empty( aStTabDP[nI][DPBLOCNV] )
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
	
	EndIf
	EndIf
	Else
	If 	Empty( aStTabDP[nI][DPBLOCNV] )
	aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
	EndIf
	EndIf
	Next
	*/
EndIf

If lGeraLog
	AutoGrLog( ' ' )
	AutoGrLog( Replicate( '-', 78 ) )
EndIf

RestArea( aAreaDP )
RestArea( aArea )
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarRelac( cTabImp, cTabImpDet, aStTabDP, aStDetDP )
Local aArea       := GetArea()
Local aRet        := {}
Local aCposPaiPro := {}
Local aCposFilPro := {}
Local nI          := 0
Local nPosPai     := 0
Local nPosFil     := 0

SX9->( dbSetOrder( 2 ) )
If !SX9->( dbSeek( cTabImpDet + cTabImp ) )
	lGeraLog := .T.
	aRet     := {}
	AutoGrLog( 'Nao encontrada relacao no SX9 para a Master/Detail. Tabela Master [' + cTabImp + '] / Tabela Detail [' + cTabImpDet + ']' )
	Return aRet
EndIf

aCposPaiPro := StrToArray( SX9->X9_EXPDOM  )
aCposFilPro := StrToArray( SX9->X9_EXPCDOM )

For nI := 1 To Len( aCposPaiPro )
	If ( nPosPai := aScan( aStTabDP, { |x| AllTrim( aCposPaiPro[nI] ) == AllTrim( x[DPCPOPRO] ) } ) ) == 0
		lGeraLog := .T.
		aRet     := {}
		AutoGrLog( 'Campo da relacao da tabela Master nao encontado na tabela de/para. Tabela Master [' + cTabImp + '] / Campo [' + AllTrim( aCposPaiPro[nI] ) + ']' )
		Exit
	EndIf
	
	If ( nPosFil := aScan( aStDetDP, { |x| AllTrim( aCposFilPro[nI] ) == AllTrim( x[DPCPOPRO] ) } ) ) == 0
		lGeraLog := .T.
		aRet     := {}
		AutoGrLog( 'Campo da relacao da tabela Detail nao encontado na tabela de/para. Tabela Master [' + cTabImpDet + '] / Campo [' + AllTrim( aCposFilPro[nI] ) + ']' )
		
		aRet := {}
		Exit
	EndIf
	
	aAdd( aRet, { aCposPaiPro[nI], aCposFilPro[nI], aStTabDP[nPosPai][DPCPOBCS], aStDetDP[nPosFil][DPCPOBCS] } )
Next

RestArea( aArea )

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAJURI                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Converte( uConteudo, lAllTrim )
cTipo := ValType(uConteudo)

Default lAllTrim := .T.

If     cTipo == "C"
	If lAllTrim
		cRet := "'" + AllTrim( uConteudo ) + "'"
	Else
		cRet := "'" + uConteudo + "'"
	EndIf
	
Elseif cTipo == "N"
	cRet := AllTrim( Str( uConteudo ) )
	
Elseif cTipo == "D"
	cRet := "To_Date('" +  DToS( uConteudo ) + "', 'yyyymmdd')"
Else
	cRet := AllToCHar( uConteudo )
	
Endif

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ListErro( aErro, aVar, aVarDet, aMaster, aDetail, aDetail2, lMod4 )
/*
[1] Id do formulแrio de origem
[2] Id do campo de origem
[3] Id do formulแrio de erro
[4] Id do campo de erro
[5] Id do erro
[6] mensagem do erro
[7] mensagem da solu็ใo
[8] Valor atribuido
[9] Valor anterior
*/
Local nTamVet := Len( aErro )
Local cRet    := ''
Local cAux    := ''
Local aAux    := {}

cRet += 'Id do formulแrio de origem: [' + AllToChar( aErro[1]  ) + ']' + CRLF
cRet += 'Id do campo de origem:      [' + AllToChar( aErro[2]  ) + ']' + CRLF
cRet += 'Id do formulแrio de erro:   [' + AllToChar( aErro[3]  ) + ']' + CRLF
cRet += 'Id do campo de erro:        [' + AllToChar( aErro[4]  ) + ']' + CRLF
cRet += 'Id do erro:                 [' + AllToChar( aErro[5]  ) + ']' + CRLF

If nTamVet >= 6
	aAux := JurTxt2Arr( aErro[6] )
	cAux := 'Mensagem do erro:           ['
	aEval( aAux, { |x| cRet += cAux + AllToChar( x ) + ']' + CRLF, cAux := Space( Len( cAux ) - 1 ) + '[' } )
	//	cRet += 'Mensagem do erro:           [' + AllToChar( aErro[6]  ) + ']' ) + CRLF
EndIf

If nTamVet >= 7
	aAux := JurTxt2Arr( aErro[7] )
	cAux := 'Mensagem da solu็ใo:        ['
	aEval( aAux, { |x| cRet += cAux + AllToChar( x ) + ']' + CRLF, cAux := Space( Len( cAux ) - 1 ) + '[' } )
	//cRet += 'Mensagem da solu็ใo:        [' + AllToChar( aErro[7]  ) + ']' ) + CRLF
EndIf

If nTamVet >= 8
	cRet += 'Valor atribuido:            [' + AllToChar( aErro[8]  ) + ']' + CRLF
EndIf

If nTamVet >= 9
	cRet += 'Valor anterior:             [' + AllToChar( aErro[9]  ) + ']' + CRLF
EndIf

If nTamVet >= 10
	cRet += 'Erro no Item detalhe:       [' + AllToChar( aErro[10]  ) + ']' + CRLF
EndIf

If nTamVet >= 11
	cRet += 'Erro no Item detalhe 2:     [' + AllToChar( aErro[11]  ) + ']' + CRLF
EndIf


AutoGrLog( cRet )

If aMaster <> NIL
	aAux := {}
	aEval( aMaster, { |x| aAdd( aAux, { x[1], RetTitle( x[1] ), x[2], GetCbSource( AvSx3( x[1], 7 ) ), IIf( x[3], 'Obrigatorio', '' ) }  ) } )
	AutoGrLog( 'Dados Informados: ' )
	AutoGrLog( '----------------- ' )
	AutoGrLog( VarInfo( 'Dados', aAux, 0, .F., .F. ) )
EndIf

If aDetail <> NIL
	
	If lMod4
		AutoGrLog( 'Dados Informados Itens: ' )
		AutoGrLog( '----------------------- ' )
		AutoGrLog( VarInfo( 'Itens ', aDetail, 0, .F., .F. ) )
		
	Else
		aAux  := {}
		aAux2 := {}
		aEval( aDetail, { |x| aAux2 := {}, aEval( x, { |z| aAdd( aAux2, { z[1], RetTitle( z[1] ), z[2], GetCbSource( AvSx3( z[1], 7 ) ) }  ) } ), aAdd( aAux, aAux2 )  } )
		//aEval( aDetail, { |x| aAdd( aAux, { x[1], RetTitle( x[1] ), x[2], GetCbSource( AvSx3( x[1], 7 ) ), IIf( x[3], 'Obrigatorio', '' ) }  ) } )
		AutoGrLog( 'Dados Informados Itens: ' )
		AutoGrLog( '----------------------- ' )
		AutoGrLog( VarInfo( 'Itens ', aAux, 0, .F., .F. ) )
	EndIf
	
EndIf

If aDetail2 <> NIL
	
	aAux  := {}
	aAux2 := {}
	aEval( aDetail2, { |x| aAux2 := {}, aEval( x, { |z| aAdd( aAux2, { z[1], RetTitle( z[1] ), z[2], GetCbSource( AvSx3( z[1], 7 ) ) }  ) } ), aAdd( aAux, aAux2 )  } )
	//aEval( aDetail, { |x| aAdd( aAux, { x[1], RetTitle( x[1] ), x[2], GetCbSource( AvSx3( x[1], 7 ) ), IIf( x[3], 'Obrigatorio', '' ) }  ) } )
	AutoGrLog( 'Dados Informados Itens 2: ' )
	AutoGrLog( '------------------------- ' )
	AutoGrLog( VarInfo( 'Itens 2 ', aAux, 0, .F., .F. ) )
	
EndIf

AutoGrLog( Replicate( '-', 78 ) )

Return NIL



Static Function AvaliaDic( aTabAproc )
Local aCnt   := {}
Local aDep   := {}
Local aPos   := {}
Local cAux   := ''
Local cTab   := ''
Local nI     := 0
Local nJ     := 0
Local nK     := 0
Local nPos   := 0
Local nAux   := 0
Local aPrior := {}
Local aAux   := {}


For nI := 1 To Len( aTabAproc )
	VerExist( aTabAproc[nI][1], aTabAproc[nI][2], @aCnt, '' )
	aAux := StrToArray( aTabAproc[nI][3], '/' )
	
	For nJ := 1 To Len( aAux )
		VerExist( aAux[nJ], aTabAproc[nI][2], @aCnt, aTabAproc[nI][1] )
		//
		// Guarda dependencias
		//
		nPosF := PosTab( @aCnt, aAux[nJ] )
		nPosP := PosTab( @aCnt, aTabAproc[nI][1])
		For nK := 1 To Len( aCnt[nPosF][3] )
			If aScan( aCnt[nPosP][3], { |x| x == aCnt[nPosF][3][nK] } ) == 0 .AND. aCnt[nPosF][3][nK] <> aTabAproc[nI][1]
				aAdd( aCnt[nPosP][3], aCnt[nPosF][3][nK] )
			EndIf
		Next
	Next
	
Next

x:=0

//aEval( aCnt, { |x,y| aCnt[y][2] := IIf( Len( x[3] ) == 0, 0, 99999 ) } )
aEval( aCnt, { |x,y| aCnt[y][2] := IIf( Len( x[3] ) == 0, 0, aCnt[y][2] ) } )

x:=0
For nI := 1 To Len( aTabAproc )
	If ( nPos := aScan( aCnt, { |x| x[1] == aTabAproc[nI][1] } ) ) > 0
		aTabAproc[nI][2] := aCnt[nPos][2]
	EndIf
Next

If ( nAux := aScan( aTabAproc, { |x| x[1] == 'CTT' } ) ) > 0
	aTabAproc[nAux][2] := 0
EndIf

If ( nAux := aScan( aTabAproc, { |x| x[1] == 'CTO' } ) ) > 0
	aTabAproc[nAux][2] := 0
EndIf

If ( nAux := aScan( aTabAproc, { |x| x[1] == 'SA6' } ) ) > 0
	aTabAproc[nAux][2] := 0
EndIf


If ( nPos := aScan( aTabAproc, { |x| x[1] == 'NSZ' } ) ) > 0
	nAux := aTabAproc[nPos][2]
	
	If ( nPos := aScan( aTabAproc, { |x| x[1] == 'SA1' } ) ) > 0
		aTabAproc[nPos][2] := Max( 0, Min( aTabAproc[nPos][2], nAux - 1 ) )
	EndIf
	
EndIf

If ( nPos := aScan( aTabAproc, { |x| x[1] == 'SA1' } ) ) > 0
	nAux := aTabAproc[nPos][2]
	
	If ( nPos := aScan( aTabAproc, { |x| x[1] == 'SA6' } ) ) > 0
		aTabAproc[nPos][2] := Max( 0, Min( aTabAproc[nPos][2], nAux - 1 ) )
	EndIf
	
	If ( nPos := aScan( aTabAproc, { |x| x[1] == 'RD0' } ) ) > 0
		aTabAproc[nPos][2] := Max( 0, Min( aTabAproc[nPos][2], nAux - 1 ) )
	EndIf
	
EndIf




aSort( aTabAproc,,, { |x,y| Str( x[2], 6 ) + x[1] < Str( y[2], 6 ) + y[1] } )

nOrdAnt := -99999
nCt     := 899
For nI := 1 To Len( aTabAproc )
	
	If !aTabAproc[nI][2] == nOrdAnt
		nCt++
		nOrdAnt := aTabAproc[nI][2]
	EndIf
	aTabAproc[nI][2] := nCt
Next

aSort( aTabAproc,,, { |x,y| Str( x[2], 6 ) + x[1] < Str( y[2], 6 ) + y[1] } )
Return aTabAproc


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PosTab( aCnt, cTab )
Local nPos := 0

If ( nPos := aScan( aCnt, { |x| x[1] == cTab } ) ) == 0
	aAdd( aCnt, { cTab, 99999, {} } )
	nPos := Len( aCnt )
EndIf

Return nPos


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static aPilhaTab := {}

Static Function Dependencia( aCnt, aTabDep, nPosRef )
Local nPos     := 0
Local nJ       := 0
Local cRetPesq := ''
Local nAtPilha := 0


If Len( aTabDep ) > 0
	For nJ := 1 To Len( aTabDep )
		nPos := PosTab( @aCnt, aTabDep[nJ] )
		cRetPesq := aCnt[nPos][1]
		aCnt[nPos][2] := Max( 0, Min( aCnt[nPos][2], nPosRef ) - 1 )
		If Len( aCnt[nPos][1] ) > 0 .and. aScan( aPilhaTab, { |x| x == aCnt[nPos][1] } )  == 0
			aAdd( aPilhaTab, aCnt[nPos][1] )
			nAtPilha := Len( aPilhaTab )
			Dependencia( @aCnt, aCnt[nPos][3], aCnt[nPos][2] )
			aDel( aPilhaTab, nAtPilha )
		EndIf
	Next
EndIf

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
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
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ  01/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ChkErro( oErroArq, cMsg )

If oErroArq:GenCode > 0
	cMsg := ''
	cMsg := Chr(10) + oErroArq:ErrorStack + Chr(10) + Chr(10) + 'Variaveis em uso' + Chr(10) + oErroArq:ErrorEnv
	cMsg := StrTran( cMsg,  Chr(10) , ( '  ' + Chr(13) + Chr(10) ) )
EndIf
Break

Return cMsg


/*--------------------------------------------------------------------------------------------------------------------------*/
Function JURIMP_900( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_901( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_902( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_903( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_904( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_905( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_906( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_907( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_908( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_909( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_910( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_911( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_912( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_913( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_914( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_915( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_916( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_917( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_918( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_919( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_920( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_921( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_922( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_923( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_924( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_925( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_926( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_927( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_928( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_929( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_930( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_931( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_932( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_933( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_934( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_935( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_936( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_937( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_938( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_939( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_940( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_941( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_942( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_943( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_944( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_945( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_946( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_947( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_948( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_949( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_950( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_951( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_952( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_953( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_954( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_955( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_956( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_957( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_958( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_959( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_960( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_961( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_962( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_963( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_964( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_965( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_966( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_967( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_968( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_969( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_970( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_971( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_972( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_973( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_974( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_975( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_976( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_977( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_978( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_979( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_980( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_981( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_982( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_983( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_984( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_985( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_986( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_987( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_988( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_989( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_990( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_991( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_992( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_993( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_994( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_995( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_996( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_997( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_998( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Function JURIMP_999( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )
Return JURIMPB( cEmpJob, cFilJob, cTabImp, cSrvBanco, cConBanco, cTabImport, cCpoImport, cDirLogs, cSeq )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//
//--- Funcao para converter o Idioma
//
Static Function JUIMIDIO( cSigla )
Local aArea    := GetArea()
Local aAreaNR1 := NR1->( GetArea() )
Local cRet     := cSigla

vARINFO( 'cSigla', cSigla )

NR1->( dbSetOrder( 2 ) )

If NR1->( dbSeek( xFilial( 'NR1') + cSigla ) )
	cRet := NR1->NR1_COD
EndIf

RestArea( aAreaNR1 )
RestArea( aArea )

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//
//--- Funcao para converter a Campos especificos da NSZ
//
Static Function JUNSZ001( xConteudo, cCampo )
Local xRet := xConteudo
X:=0

If     cCampo == 'NSZ_SITUAC'
	If      BCS->AUX_INST1 == 1
		If     xConteudo == 'S'
			xRet := '1'
		ElseIf xConteudo == 'N'
			xRet := '2'
		Else
			xRet := xConteudo
		EndIf
	ElseIf	BCS->AUX_INST2 == 2
		If     BCS->AUX_ARQ2 == 'S'
			xRet := '1'
		ElseIf BCS->AUX_ARQ2 == 'N'
			xRet := '2'
		Else
			xRet := BCS->AUX_ARQ2
		EndIf
	ElseIf	BCS->AUX_INST2 == 3
		If     BCS->AUX_ARQ3 == 'S'
			xRet := '1'
		ElseIf BCS->AUX_ARQ3 == 'N'
			xRet := '2'
		Else
			xRet := BCS->AUX_ARQ3
		EndIf
	EndIf
	
ElseIf cCampo == 'NSZ_JUSTIF'
	If      BCS->AUX_INST1 == 1
		If     xConteudo == 'S'
			xRet := '1'
		ElseIf xConteudo == 'N'
			xRet := '2'
		Else
			xRet := xConteudo
		EndIf
	ElseIf	BCS->AUX_INST2 == 2
		If     BCS->AUX_OBS2 == 'S'
			xRet := '1'
		ElseIf BCS->AUX_OBS2 == 'N'
			xRet := '2'
		Else
			xRet := BCS->AUX_OBS2
		EndIf
	ElseIf	BCS->AUX_INST2 == 3
		If     BCS->AUX_OBS3 == 'S'
			xRet := '1'
		ElseIf BCS->AUX_OBS3 == 'N'
			xRet := '2'
		Else
			xRet := BCS->AUX_OBS3
		EndIf
	EndIf
EndIf

Return xRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//
//--- Funcao para converter a Resultado da tabela NRT
//
// A tabela NQN ja deve ter sido importada manualmente

Static cTipoResP := NIL
Static cTipoResE := NIL
Static cTipoResC := NIL

Static Function JURNRT01()
Local cRet     := ''
Local cQuery   := ''
Local cTemp    := ''

If     BCS->CONCLUIDO == 'P'
	If cTipoResP == NIL
		
		cQuery :=''
		cQuery += "SELECT MIN( NQN_COD ) NQN_COD FROM " + RetSQLName( 'NQN' )
		cQuery += " WHERE NQN_FILIAL = '" + xFilial("NQN") + "'  "
		cQuery += "   AND NQN_TIPO = '1'  "
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		cTemp := GetNextAlias()
		
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTemp, .T., .T. )
		cTipoResP := (cTemp)->NQN_COD
		(cTemp)->( dbCloseArea() )
		
	EndIf
	
	cRet := cTipoResP
	
	
ElseIf BCS->CONCLUIDO == 'E'
	
	If cTipoResE == NIL
		
		cQuery :=''
		cQuery += "SELECT MIN( NQN_COD ) NQN_COD FROM " + RetSQLName( 'NQN' )
		cQuery += " WHERE NQN_FILIAL = '" + xFilial("NQN") + "'  "
		cQuery += "   AND NQN_TIPO = '2'  "
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		cTemp := GetNextAlias()
		
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTemp, .T., .T. )
		cTipoResE := (cTemp)->NQN_COD
		(cTemp)->( dbCloseArea() )
		
	EndIf
	
	cRet := cTipoResE
	
ElseIf BCS->CONCLUIDO == 'C'
	
	If cTipoResC == NIL
		
		cQuery :=''
		cQuery += "SELECT MIN( NQN_COD ) NQN_COD FROM " + RetSQLName( 'NQN' )
		cQuery += " WHERE NQN_FILIAL = '" + xFilial("NQN") + "'  "
		cQuery += "   AND NQN_TIPO = '3'  "
		cQuery += "   AND D_E_L_E_T_ = ' ' "
		cTemp := GetNextAlias()
		
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTemp, .T., .T. )
		cTipoResC := (cTemp)->NQN_COD
		(cTemp)->( dbCloseArea() )
		
	EndIf
	
	cRet := cTipoResC
	
EndIf

Return cRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaHiera( aHierarquia, aModelStruct, cExcecao )
Local nI      := 0
Local nPosAtu := 0

If !( AllTrim( aModelStruct[2] ) +'/' $ cExcecao  )
	aAdd( aHierarquia, { Left(aModelStruct[2],3), '', aModelStruct[2], {}, {}, {}, {}, {}, {}, '', '', '', {}, aModelStruct[1], '', '' }  )
	
	If Len( aModelStruct[4] ) > 0
		For nI := 1 To Len( aModelStruct[4] )
			nPosAtu := Len(aHierarquia)
			MontaHiera( aHierarquia[nPosAtu][HIERADEP], aModelStruct[4][nI], cExcecao )
		Next
	EndIf
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PegaQuery( aHierarquia, cTabImport, cCpoImport, cDirLogs, lGeraLog )
Local nI   := 0
Local lRet := .T.

For nI := 1 To Len( aHierarquia )
	
	aHierarquia[nI][HIERAQUERY] := InfoTabImp( aHierarquia[nI][HIERATAB], cTabImport, 'QUERYESP' )
	aHierarquia[nI][HIERAJUSTE] := InfoTabImp( aHierarquia[nI][HIERATAB], cTabImport, 'AJUSTE'   )
	
	If Len( aHierarquia[nI][HIERADEP] ) > 0
		PegaQuery( aHierarquia[nI][HIERADEP], cTabImport, cCpoImport, cDirLogs, @lGeraLog )
	EndIf
	
Next

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaStru( aHierarquia, cTabImport, cCpoImport, cDirLogs, lGeraLog, cTabImp, lSetConver )
Local nI   := 0
Local lRet := .T.

For nI := 1 To Len( aHierarquia )
	
	If PegaStru( @aHierarquia[nI], cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp, lSetConver )
		
		If Len( aHierarquia[nI][HIERADEP] ) > 0
			MontaStru( aHierarquia[nI][HIERADEP], cTabImport, cCpoImport, cDirLogs, @lGeraLog, cTabImp, Empty( aHierarquia[nI][HIERAQUERY] ) )
		EndIf
		
	Else
		Return .F.
		
	EndIf
	
Next

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PegaStru( aHierarquia, cTabImport, cCpoImport, cDirLogs, lGeraLog, cTabImp, lSetConver )
//Local aAux := {}
Local lRet := .T.

lGeraLog  := .F.
//aHierarquia[HIERABCS] := TabelaBCS( aHierarquia[HIERATAB], cTabImport  )
DadosBCS( aHierarquia[HIERATAB], cTabImport, @aHierarquia[HIERABCS], @aHierarquia[HIERACQRY], @aHierarquia[HIERACFLT] )

If !Carrega( 1, aHierarquia[HIERATAB], cTabImport, cCpoImport, cDirLogs, @lGeraLog, @aHierarquia[HIERAEPRO], @aHierarquia[HIERAEBCS], @aHierarquia[HIERAEDP], lSetConver )
	lGeraLog := .T.
	FechaLog( cTabImp, cDirLogs )
	Return .F.
EndIf

aHierarquia[HIERAEDP] := JurVet2Aut( aHierarquia[HIERAEDP], aHierarquia[HIERATAB], .F. )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaRela( aHierarquia, cTabImport, cCpoImport, cDirLogs, lGeraLog )
Local nI   := 0
Local lRet := .T.

For nI := 1 To Len( aHierarquia[HIERADEP] )
	
	aHierarquia[HIERADEP][nI][HIERARELA] := CarRelac( aHierarquia[HIERATAB], aHierarquia[HIERADEP][nI][HIERATAB], aHierarquia[HIERAEDP], aHierarquia[HIERADEP][nI][HIERAEDP] )
	
	If Empty( aHierarquia[HIERADEP][nI][HIERARELA] )
		lGeraLog := .T.
		Return .F.
	EndIf
	
	If Len( aHierarquia[HIERADEP][nI][HIERADEP] ) > 0
		MontaRela( @aHierarquia[HIERADEP][nI], cTabImport, cCpoImport, cDirLogs, @lGeraLog )
	EndIf
	
Next

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaCpoSel( aHierarquia, cTabImport, cCpoImport, cDirLogs, lGeraLog )
Local nI   := 0
Local lRet := .T.

aHierarquia[HIERACPOSE] := MontaCpos( aHierarquia[HIERAEDP], @aHierarquia[HIERASETF] )

If Empty( aHierarquia[HIERACPOSE] )
	lGeraLog := .T.
	Return .F.
EndIf

For nI := 1 To Len( aHierarquia[HIERADEP] )
	MontaCpoSel( @aHierarquia[HIERADEP][nI], cTabImport, cCpoImport, cDirLogs, @lGeraLog )
Next

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaDados( oModel, aHierarquia, aDadosSup, cTabImport, cCpoImport, cDirLogs, lGeraLog, lRefazCnv )
Local aAux          := {}
Local cCamposWhere  := ''
Local cQuery        := ''
Local cTab          := GetNextAlias()
Local lQryEsp       := .F.
Local lRet          := .T.
Local nAt           := 0
Local nCt           := 0
Local nI            := 0
Local nJ            := 0
Local oModelAtu
Local oStruct
Local xConteudo     := ''
Local xConteudo2    := ''
Local aArea         := GetArea()

lQryEsp := !Empty( aHierarquia[HIERAQUERY] )

If !lQryEsp
	//
	// Monta dados a partir do relacionamento
	//
	For nJ := 1 To Len( aHierarquia[HIERARELA] )
		If ( nAt := aScan( aDadosSup, { |x| AllTrim( x[HIERADADOSCPOPRO] ) == AllTrim( aHierarquia[HIERARELA][nJ][1] )  }  ) ) > 0
			xConteudo := aDadosSup[nAt][HIERADADOSCONBCS]
			cCamposWhere += IIf( nJ == 1, '', ' AND ' )
			cCamposWhere += AllTrim( aHierarquia[HIERARELA][nJ][4] ) + '=' + Converte( xConteudo )
		EndIf
	Next
	
	cQuery := ""
	cQuery += "SELECT " + aHierarquia[HIERACPOSE]
	If !Empty( aHierarquia[HIERACQRY] )
		cCompleQry := AllTrim( aHierarquia[HIERACQRY])
		If SubStr( cCompleQry, Len( cCompleQry ), 1 ) == ','
			cCompleQry := SubStr( cCompleQry, 1, Len( cCompleQry )-1 )
		EndIf
		cQuery += ',' + cCompleQry + ' '
	EndIf
	cQuery += "  FROM " + aHierarquia[HIERABCS]
	cQuery += " WHERE " + cCamposWhere
Else
	//
	// Monta dados a partir de query especifica
	//
	cQuery := aHierarquia[HIERAQUERY]
	
	For nJ := 1 To Len( aDadosSup )
		If '%%' + aDadosSup[nJ][HIERADADOSCPOBCS] + '%%' $ cQuery
			cQuery := StrTran( cQuery, '%%' + aDadosSup[nJ][HIERADADOSCPOBCS]+ '%%', Converte( aDadosSup[nJ][HIERADADOSCONBCS] ) )
		EndIf
	Next
	
EndIf

oDbExterno:NewAlias( cQuery, cTab, aHierarquia[HIERASETF] )

If lQryEsp
	//	If lRefazCnv
	aAux := (cTab)->( dbStruct() )
	SetConvCpo( @aHierarquia[HIERAEDP], aHierarquia[HIERAEPRO], aAux, 2 )
	SetTcField( cTab, aHierarquia[HIERAEDP], aHierarquia[HIERAEPRO], aAux )
	//	EndIf
	
	//	For nI := 1 To Len( aHierarquia[HIERAEDP] )
	//		aHierarquia[HIERAEDP][nI][DPTEMPRO] := .F.
	//		aHierarquia[HIERAEDP][nI][DPTEMBCS] := .F.
	//		If  aScan( aAux, { |x| AllTrim( x[1] ) = AllTrim( aHierarquia[HIERAEDP][nI][DPCPOPRO] ) } ) > 0
	//			aHierarquia[HIERAEDP][nI][DPTEMPRO] := .T.
	//			aHierarquia[HIERAEDP][nI][DPTEMBCS] := .T.
	//		EndIf
	//	Next
EndIf

aHierarquia[HIERADADOS] := {}

nCt := 0
oStruct   := oModel:GetModel( aHierarquia[3]):GetStruct()
oModelAtu := oModel:GetModel( aHierarquia[HIERAID])

While !(cTab)->( EOF() )
	
	nCt++
	aAux := {}
	
	If aHierarquia[HIERATIPO] == 'GRID' .AND. nCt > 1
		oModelAtu:SetMaxLine( 999 )
		If oModelAtu:AddLine() <> nCt
			lRet := .F.
			Exit
		EndIf
	EndIf
	
	For nJ := 1 To Len( aHierarquia[HIERAEDP] )
		If     aHierarquia[HIERAEDP][nJ][DPTEMPRO] .AND. aHierarquia[HIERAEDP][nJ][DPTEMBCS]
			xConteudo  := (cTab)->( & (aHierarquia[HIERAEDP][nJ][DPCPOPRO] ) )
			xConteudo  := IIf( Empty( xConteudo ), Criavar( aHierarquia[HIERAEDP][nJ][DPCPOPRO], .T.), xConteudo )
			xConteudo2 := Eval( aHierarquia[HIERAEDP][nJ][DPBLOCNV], xConteudo )
			aAdd( aAux, { aHierarquia[HIERAEDP][nJ][DPCPOPRO], xConteudo2, aHierarquia[HIERAEDP][nJ][DPCPOBCS], xConteudo } )
			If aScan( oStruct:AFIELDS,{ |aX| aX[3] == aHierarquia[HIERAEDP][nJ][DPCPOPRO] } ) > 0 .AND. !Empty( xConteudo2 )
				If !oModelAtu:SetValue( aHierarquia[HIERAEDP][nJ][DPCPOPRO], xConteudo2 )
					lRet := .F.
					Exit
				EndIf
			EndIf
			//aAdd( aAux, { aHierarquia[HIERAEDP][nJ][DPCPOPRO], Eval( aHierarquia[HIERAEDP][nJ][DPBLOCNV] ), aHierarquia[HIERAEDP][nJ][DPCPOBCS], Eval( aHierarquia[HIERAEDP][nJ][DPBLOCNV] ) } )
		ElseIf aHierarquia[HIERAEDP][nJ][DPFORCE] == 'S'
			xConteudo2 := Eval( aHierarquia[HIERAEDP][nJ][DPBLOCNV] )
			aAdd( aAux, { aHierarquia[1][HIERAEDP][nI][DPCPOPRO], xConteudo2, aHierarquia[1][HIERAEDP][nI][DPCPOBCS], xConteudo2 } )
			If aScan( oStruct:AFIELDS, { |aX| aX[3] == aHierarquia[HIERAEDP][nJ][DPCPOPRO] } ) > 0 .AND. !Empty( xConteudo2 )
				If !oModelAtu:SetValue( aHierarquia[HIERAEDP][nJ][DPCPOPRO], xConteudo2 )
					lRet := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
	
	If 	!lRet
		Exit
	EndIf
	
	If !Empty( aAux )
		aAdd( aHierarquia[HIERADADOS], aAux )
	EndIf
	
	For nI := 1 To Len(  aHierarquia[HIERADEP] )
		If !MontaDados( oModel, aHierarquia[HIERADEP][nI], aHierarquia[HIERADADOS][nI], cTabImport, cCpoImport, cDirLogs, lGeraLog )
			lRet := .F.
			Exit
		EndIf
	Next
	
	(cTab)->( dbSkip() )
End

(cTab)->( dbCloseArea() )

RestArea( aArea )
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SetConvCpo( aStTabDP, aStTabPro, aStTabBCS, nForma )
Local nPosPro := 0
Local nPosBCS := 0
Local nI      := 0
Local nRefBCS := 0

Default nForma := 1

nRefBCS := IIf( nForma == 1, DPCPOBCS, DPCPOPRO )

For nI := 1 To Len( aStTabDP )
	
	aStTabDP[nI][DPTEMPRO] := .F.
	aStTabDP[nI][DPTEMBCS] := .F.
	
	nPosPro := aScan( aStTabPro, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][DPCPOPRO] ) } )
	nPosBCS := aScan( aStTabBCS, { |x| AllTrim( x[1] ) == AllTrim( aStTabDP[nI][nRefBCS]  ) } )
	
	If  nPosPro > 0
		aStTabDP[nI][DPTEMPRO] := .T.
	EndIf
	
	If   nPosBCS > 0
		aStTabDP[nI][DPTEMBCS] := .T.
	EndIf
	
	If  nPosPro > 0 .AND. nPosBCS > 0
		
		If 	Empty( aStTabDP[nI][DPBLOCNV] )
			
			If     aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'N'
				//
				// Alguns campo passaram de numerico para string
				//
				aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadL( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ', "0" ) }' )
				
			ElseIf aStTabPro[nPosPro][2] == 'C' .AND. aStTabBCS[nPosBCS][2] == 'C' .AND. aStTabPro[nPosPro][3] <> aStTabBCS[nPosBCS][3] .and. Empty( aStTabDP[nI][DPBLOCNV] )
				//
				// Alguns campos mudaram o tamanho
				//
				aStTabDP[nI][DPBLOCNV] := &( '{ |x| PadR( x, ' + Str( aStTabPro[nPosPro][3], 4 ) + ') }' )
				
			ElseIf Empty( aStTabDP[nI][DPBLOCNV] )
				aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
				
			EndIf
			
		EndIf
		
	Else
		If 	Empty( aStTabDP[nI][DPBLOCNV] )
			aStTabDP[nI][DPBLOCNV] := &( '{ |x| x }' )
		EndIf
		
	EndIf
	
Next

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SetTcField( cAlias, aStTabDP, aStTabPro, aStTabBCS, nForma )
Local nI := 0

For nI := 1 To Len( aStTabDP )
	If aStTabDP[nI][DPTEMPRO] .AND. aStTabDP[nI][DPTEMBCS]
		If   aStTabDP[nI][DPTIPPRO] == 'D'
			TcSetField( cAlias, aStTabDP[nI][DPCPOPRO], 'D',  8, 0 )
		EndIf
	EndIf
Next

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ Ernani Forastieri  บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OkPK( cTabela, oModel, lPorQuery, nIndice )
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSX2   := SX2->( GetArea() )
Local aAreaTab   := (cTabela)->( GetArea() )
Local aPK        := {}
Local aAux       := {}
Local nI         := 0
Local cPK        := ''
Local cAux       := ''

Default lPorQuery := .T.
Default nIndice   := 1

If lPorQuery
	
	If !JurChkPK( cTabela, oModel )
		lRet     := .F.
		
		AutoGrLog( ' ' )
		AutoGrLog( 'Chave Unica ja existe' )
		
		SX2->( dbSetOrder( 1 ) )
		SX2->( dbSeek( cTabela ) )
		
		If !Empty( SX2->X2_UNICO )
			aPK := StrToArray( SX2->X2_UNICO, '+' )
			
			For nI := 1 To Len( aPK )
				AutoGrLog( aPK[nI] + ' : ' + AllToChar( FwFldGet( aPK[nI],, oModel ) ) )
			Next
			
			AutoGrLog( ' ' )
			AutoGrLog( Replicate( '-', 78 ) )
		EndIf
		
	EndIf
	
Else
	
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbSeek( cTabela ) )
	
	If !Empty( SX2->X2_UNICO )
		aPK := StrToArray( SX2->X2_UNICO, '+' )
		
		cPK := ''
		For nI := 1 To Len( aPK )
			cAux := IIf( '_FILIAL' $ aPK[nI], xFilial( cTabela ), AllToChar( FwFldGet( aPK[nI],, oModel ) )  )
			cPK += cAux
			aAdd( aAux, aPK[nI] + ' : ' + cAux )
		Next
		
		(cTabela)->( dbSetOrder( nIndice ) )
		
		If (cTabela)->( dbSeek( cPk ) )
			lRet := .F.
			
			AutoGrLog( ' ' )
			AutoGrLog( 'Chave Unica ja existe' )
			
			aEval( aAux, { |x| AutoGrLog( x ) } )
			
			AutoGrLog( ' ' )
			AutoGrLog( Replicate( '-', 78 ) )
		EndIf
		
	EndIf
	
EndIf

RestArea( aAreaTab )
RestArea( aAreaSX2 )
RestArea( aArea )

Return lRet


Static Function BCSCC( cBCSCC )
Local aArea  := GetArea()
Local cQuery := ''
Local cTmp   := GetNextAlias()
Local cRet   := cBCSCC

cQuery += "SELECT CODIGOPROTHEUSCC CCUSTO "
cQuery += "  FROM RCR.AREA "
cQuery += " WHERE SIGLA = '" + AllTrim( cBCSCC ) + "' "
oDbExterno:NewAlias( cQuery, cTmp )

If !(cTmp)->( EOF() )
	cRet := AllTrim( (cTmp)->CCUSTO )
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return cRet


//Static Function BCSMOEDA( cBCSMoeda )
Static Function JUIMCVMO( cBCSMoeda )
Local aArea  := GetArea()
Local cQuery := ''
Local cTmp   := GetNextAlias()
Local cRet   := cBCSMoeda

cQuery += "SELECT MOEDAINTEGRACAO MOEDA "
cQuery += "  FROM RCR.MOEDA "
cQuery += " WHERE CODIGO = '" + AllTrim( cBCSMoeda ) + "' "
oDbExterno:NewAlias( cQuery, cTmp )

If !(cTmp)->( EOF() )
	cRet := AllTrim( (cTmp)->MOEDA )
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return cRet



Static Function BCSBANCO( aDados, aNCpoBco, aNCpoAge, aNCpoCta )
Local aArea   := GetArea()
Local cQuery  := ''
Local cTmp    := GetNextAlias()
Local nBCSBco := aScan( aDados, { |aX| PadR( aX[HIERADADOSCPOPRO], 10 ) ==  PadR( aNCpoBco, 10 ) } )
Local nBCSAge := aScan( aDados, { |aX| PadR( aX[HIERADADOSCPOPRO], 10 ) ==  PadR( aNCpoAge, 10 ) } )
Local nBCSCta := aScan( aDados, { |aX| PadR( aX[HIERADADOSCPOPRO], 10 ) ==  PadR( aNCpoCta, 10 ) } )

If nBCSBco == 0 .OR. nBCSAge == 0 .OR. nBCSCta == 0
	Return NIL
EndIf

cQuery += "SELECT CODIGOPROTHEUSBANCO BANCO, CODIGOPROTHEUSAG AGENCIA, CODIGOPROTHEUSCONTA CONTA "
cQuery += "  FROM RCR.CONTAS "
cQuery += " WHERE BANCCODIGO  = '" + AllTrim( aDados[nBCSBco][HIERADADOSCONBCS] ) + "' "
cQuery += "   AND CTACAGENCIA = '" + AllTrim( aDados[nBCSAge][HIERADADOSCONBCS] ) + "' "
cQuery += "   AND CTACCONTA   = '" + AllTrim( aDados[nBCSCta][HIERADADOSCONBCS] ) + "' "

oDbExterno:NewAlias( cQuery, cTmp )

If !(cTmp)->( EOF() )
	aDados[nBCSBco][HIERADADOSCONPRO] := (cTmp)->BANCO
	aDados[nBCSAge][HIERADADOSCONPRO] := (cTmp)->AGENCIA
	aDados[nBCSCta][HIERADADOSCONPRO] := (cTmp)->CONTA
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return NIL



Static Function BCSCLIENTE( aDados, cCodBCS )
Local aArea   := GetArea()
Local cQuery  := ''
Local cTmp    := GetNextAlias()

If nBCSBco == 0 .OR. nBCSAge == 0 .OR. nBCSCta == 0
	Return NIL
EndIf

cBCSBco := aDados[nBCSBco][4]
cBCSAge := aDados[nBCSAge][4]
cBCSCta := aDados[nBCSCta][4]

cQuery += "SELECT CODIGOPROTHEUSCLI CLIENTE, CODIGOPROTHEUSLOJA LOJA "
cQuery += "  FROM RCR.ENDERECO "
cQuery += " WHERE COD_CLIENTE  = '" + AllTrim( cCodBCS ) + "' "

oDbExterno:NewAlias( cQuery, cTmp )

If !(cTmp)->( EOF() )
	aDados[nBCSBco][4] := (cTmp)->BANCO
	aDados[nBCSAge][4] := (cTmp)->AGENCIA
	aDados[nBCSCta][HIERADADOSCPOPRO] := (cTmp)->CONTA
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )
Return cRet



Static Function IDExcecao( cFonte )
Local cRet := ''

cRet += 'NS52_OLD/NUQDETAIL/NSZMASTER2/'

If cFonte == 'JURA050'
	cRet += 'NR2DETAIL/'
EndIf

If cFonte == 'JURA040'
	cRet += 'NR3DETAIL/'
EndIf

If cFonte == 'JURA044'
	cRet += 'NR4DETAIL/'
EndIf

If cFonte == 'JURA039'
	cRet += 'NR5IDIOMA/'
EndIf

//If cFonte == 'JURA029'
//	cRet += 'NR2DETAIL/NR3DETAIL/NR4DETAIL/NR5DETAIL/'
//EndIf


// Retirar posteriormente, esta apenas para teste
cRet += 'NU1DETAIL/NTSDETAIL/'


Return cRet




Static Function VerExist( cTabela, nPosRef, aCnt, cTabPai )
Local nI, nJ

SX3->( dbSetOrder( 1 ) )
SX3->( dbSeek( cTabela ) )

While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO  == cTabela
	
	aDep := {}
	
	If 'EXISTCPO' $ UPPER( SX3->X3_VALID )
		cAux := STRTRAN( STRTRAN( UPPER( SX3->X3_VALID ), ' ', '' ), '"', "'" )
		aPos := AtAll( 'EXISTCPO', cAux )
		
		For nI := 1 To Len( aPos )
			cTab := SubStr( cAux, aPos[nI]+10, 3 )
			If cTab <> SX3->X3_ARQUIVO .AND. cTab <> cTabPai// nao deixa tabelas que chamam elas mesmas
				nPos := PosTab( @aCnt, cTab )
				aAdd( aDep, aCnt[nPos][1] )
				aCnt[nPos][2]:= Max( 0, Min( aCnt[nPos][2], nPosRef ) - 1 )
				If Len( aCnt[nPos][3] ) > 0
					Dependencia( @aCnt, aCnt[nPos][3], nPosRef )
				EndIf
			EndIf
		Next
	EndIf
	
	If 'EXISTCPO' $ UPPER( SX3->X3_VLDUSER )
		cAux := STRTRAN( STRTRAN( UPPER( SX3->X3_VLDUSER ), ' ', '' ), '"', "'" )
		aPos := AtAll( 'EXISTCPO', cAux )
		
		For nI := 1 To Len( aPos )
			cTab := SubStr( cAux, aPos[nI]+10, 3 )
			If cTab <> SX3->X3_ARQUIVO .AND. cTab <> cTabPai // nao deixa tabelas que chamam elas mesmas
				nPos := PosTab( @aCnt, cTab )
				aAdd( aDep, aCnt[nPos][1] )
				aCnt[nPos][2]:= Max( Min( aCnt[nPos][2], nPosRef ) - 1, 0 )
				If Len( aCnt[nPos][3] ) > 0
					Dependencia( @aCnt, aCnt[nPos][3], nPosRef )
				EndiF
			EndiF
		Next
	EndIf
	
	//
	// Guarda dependencias
	//
	nPos := PosTab( @aCnt, SX3->X3_ARQUIVO )
	For nI := 1 To Len( aDep )
		If aScan( aCnt[nPos][3], { |x| x == aDep[nI] } ) == 0
			aAdd( aCnt[nPos][3], aDep[nI] )
		EndIf
	Next
	
	SX3->( dbSkip() )
End

Return NIL


Static Function Subtrai( aCnt, aTab, nPosRef )
Local nI, nJ
Local nPos     := 0
Local nAtPilha := 0
Local nAtPilhap := 0

For nI := 1 To Len( aTab )
	If ( nPos := aScan( aCnt, { |x| x[1] == aTab[nI] } ) ) > 0
		nAtPilhap := 0
		If aScan( aPilhaTab, { |x| x[1] == aTab[nI] } )  == 0
			aAdd( aPilhaTab, {aTab[nI], ''} )
			nAtPilhap := Len( aPilhaTab )
		EndIf
		aCnt[nPos][2] := Max( 0, Min( nPosRef, aCnt[nPos][2] ) - 1 )
		For nJ := 1 To Len( aCnt[nPos][3] )
			If aScan( aPilhaTab, { |x| x[1] == aCnt[nPos][3][nJ] } ) == 0
				aAdd( aPilhaTab, { aCnt[nPos][3][nJ], aCnt[nPos][1] } )
				nAtPilha := Len( aPilhaTab )
				Subtrai( aCnt, aCnt[nPos][3], aCnt[nPos][2] )
				aDel( aPilhaTab, nAtPilha )
				aSize( aPilhaTab, Len( aPilhaTab ) - 1 )
			Else
				x:=0
			EndIF
		Next
		if nAtPilhap > 0
			aDel( aPilhaTab, nAtPilhap )
			aSize( aPilhaTab, Len( aPilhaTab ) - 1 )
		eNDiF
	EndIF
	
Next

Return NIL



#DEFINE LARGURA_DO_SBUTTON 32

Static Function MyFormBatch( cTitle, aSays, aButtons, bValid, nAltura, nLargura )

Local nButtons:= Len(aButtons),;
nSays:= Len(aSays),;
oSay,odlg,;
i,nTop, nType, lEnabled, oFormPai, oFont,;
nLarguraBox, nAlturaBox, nLarguraSay, cTextSay

DEFAULT aSays:={}, aButtons:={}
DEFAULT nAltura:= 250, nLargura:= 520

// Numero maximo de linhas //
If( nSays>7 )
	nSays:=7
EndIf

// Numero maximo de botoes //
If( nButtons>5 )
	nButtons:= 5
EndIf

oFormPai:= Atail(aFormBatch)
If( oFormPai==NIL )
	oFormPai:= oMainWnd
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0,0 TO nAltura,nLargura OF oFormPai PIXEL

AADD(aFormBatch,oDlg)

nAlturaBox:= (nAltura-60)/2
nLarguraBox:= (nLargura-20)/2
@ 10,10 TO nAlturaBox,nLarguraBox OF oDlg PIXEL

//======================================================//
// monta says (bof)												 //
//======================================================//
nTop:=20

nLarguraSay:= nLarguraBox-30
For i:=1 to nSays
	cTextSay:= "{||'"+aSays[i]+"'}"
	oSay := TSay():New( nTop, 20, MontaBlock(cTextSay),oDlg,, oFont, .F., .F., .F., .T.,,, nLarguraSay, 10, .F., .F., .F., .F., .F. )
	nTop+= 10
Next

//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
nPosIni:= ((nLargura-20)/2) - (nButtons* LARGURA_DO_SBUTTON )
nAlturaButton:= nAlturaBox+10

For i:=1 to nButtons
	nType:= aButtons[i,1]
	lEnabled:= aButtons[i,2]
	
	DEFAULT lEnabled:= .T.
	
	If lEnabled
		If Len(aButtons[i]) > 3 .And. ValType(aButtons[i,4]) == "C"
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,aButtons[i,4])
		Else
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,,)
		Endif
	Else
		SButton():New( nAlturaButton, nPosIni, nType,,oDlg,.F.,,)
	EndIf
	
	nPosIni+= LARGURA_DO_SBUTTON
Next
//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
oDlg:Activate( ,,,.T.,bValid,,,, )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑFuno	 ณFechaBatchณ Autor ณ Juan Jose Pereira	    ณ Data ณ 04/12/98 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Fecha Ultima tela de batch 								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ FechaBatch()												  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FechaBatch()

Local oDlg:= Atail( aFormBatch )

If ValType(oDlg) == "O"
	oDlg:End()
	
	ASize( aFormBatch,Len(aFormBatch)-1 )
EndIf

Return nil
