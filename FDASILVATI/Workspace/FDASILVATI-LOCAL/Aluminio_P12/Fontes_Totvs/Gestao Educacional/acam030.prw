#INCLUDE "acam030.ch" 
#include "Protheus.CH"
#include "TopConn.CH"


Static aMemoARQ	:= {}
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM030   บAutor  ณRafael Rodrigues    บ Data ณ  29/Jun/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportar Arquivamento - Importacao dos arquivos com os dadosบฑฑ
ฑฑบ          ณde alunos inativos.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6-GE                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAM030()
Local aSays		:= {}
Local aButtons	:= {}
Local lPerg		:= .F.
Local nOpc		:= 0
Local cPath

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

// mv_par01 - Diretorio de Origem

aAdd(aSays, STR0001 ) //" Este programa tem como objetivo realizar a importa็ใo dos dados "
aAdd(aSays, STR0002 ) //" dos alunos selecionados para arquivamento. "

Pergunte("ACM030",.F.)

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACM030",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACM030",.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( STR0003, aSays, aButtons ) //"Importa็ใo de Arquivos para arquivamento"

if nOpc <> 1
	Return nil
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณverifica se o diretorio de destino existeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cPath := Alltrim( mv_par01 ) + if( Right( Alltrim( mv_par01 ), 1 ) != "\", "\", "" )
if !File( cPath+"*.*" )
	Aviso( STR0004, STR0005, {"Ok"} ) //"Diret๓rio invแlido"###"O diret๓rio de origem nใo existe. Informe um caminho a partir da raiz do servidor Protheus."
	Return nil
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณChama a rotina de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa( {|| ACM030Grv( cPath ) } )

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM030Grv บAutor  ณRafael Rodrigues    บ Data ณ  29/Jun/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os arquivos de destino e alimenta com os dados de      บฑฑ
ฑฑบ          ณexportacao.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM030Grv( cPath )
Local i, j
Local cFileExt	:= SM0->( M0_CODIGO + M0_CODFIL + ".ARQ" )
Local lTodos	:= .T.
Local aTables	:= {}
Local cLog	 	:= 'ACM030LOG'
Local cLogFile	:= GetMv('MV_RELT')+cLog+'.##R'
Local cAlias, cTrab, cChave, cCampo

if File(cLogFile)
	FErase(cLogFile)
endif

aAdd( aTables, "JA2" )
aAdd( aTables, "JA3" )
aAdd( aTables, "JA4" )
aAdd( aTables, "JA5" )
aAdd( aTables, "JAE" )
aAdd( aTables, "JAF" )
aAdd( aTables, "JAG" )
aAdd( aTables, "JAH" )
aAdd( aTables, "JAJ" )
aAdd( aTables, "JAK" )
aAdd( aTables, "JAR" )
aAdd( aTables, "JAS" )
aAdd( aTables, "JAT" )
aAdd( aTables, "JAU" )
aAdd( aTables, "JAW" )
aAdd( aTables, "JAY" )
aAdd( aTables, "JAZ" )
aAdd( aTables, "JB1" )
aAdd( aTables, "JB3" )
aAdd( aTables, "JB5" )
aAdd( aTables, "JBC" )
aAdd( aTables, "JBD" )
aAdd( aTables, "JBE" )
aAdd( aTables, "JBF" )
aAdd( aTables, "JBG" )
aAdd( aTables, "JBH" )
aAdd( aTables, "JBI" )
aAdd( aTables, "JBJ" )
aAdd( aTables, "JBK" )
aAdd( aTables, "JBL" )
aAdd( aTables, "JBN" )
aAdd( aTables, "JBO" )
aAdd( aTables, "JBQ" )
aAdd( aTables, "JBR" )
aAdd( aTables, "JBS" )
aAdd( aTables, "JBT" )
aAdd( aTables, "JBU" )
aAdd( aTables, "JBV" )
aAdd( aTables, "JBZ" )
aAdd( aTables, "JC1" )
aAdd( aTables, "JC3" )
aAdd( aTables, "JC4" )
aAdd( aTables, "JC5" )
aAdd( aTables, "JC6" )
aAdd( aTables, "JC7" )
aAdd( aTables, "JC8" )
aAdd( aTables, "JC9" )
aAdd( aTables, "JCB" )
aAdd( aTables, "JCC" )
aAdd( aTables, "JCG" )
aAdd( aTables, "JCH" )
aAdd( aTables, "JCM" )
aAdd( aTables, "JCO" )
aAdd( aTables, "JCS" )
aAdd( aTables, "JCT" )
aAdd( aTables, "JD1" )
aAdd( aTables, "JD2" )
aAdd( aTables, "JD5" )
aAdd( aTables, "JD6" )
aAdd( aTables, "JD7" )
aAdd( aTables, "JD8" )
aAdd( aTables, "JD9" )
aAdd( aTables, "JDA" )
aAdd( aTables, "JDB" )
aAdd( aTables, "JDC" )
aAdd( aTables, "JDD" )
aAdd( aTables, "JDE" )
aAdd( aTables, "JDF" )
aAdd( aTables, "SA1" )
aAdd( aTables, "SE1" )
aAdd( aTables, "SE5" )
aAdd( aTables, "SEA" )
aAdd( aTables, "SYP" )

ProcRegua( len( aTables ) )

AcaLog(cLogFile, STR0006) //"Os seguintes arquivos de origem nใo foram encontrados:"
for i := 1 to len(aTables)
	if !File(cPath+aTables[i]+cFileExt)
		AcaLog(cLogFile, "- "+cPath+aTables[i]+cFileExt)
		lTodos := .F.
	endif

	if Select(aTables[i]) == 0
		ChkFile(aTables[i], .F.)
	endif
next i

if !lTodos
	if MsgYesNo(STR0007+Chr(13)+Chr(10)+STR0008) //"Nใo foram encontrados todos os arquivos necessแrios para prosseguir com a importa็ใo."###"Deseja visualizar o arquivo de log?"
		OurSpool(cLog)
	endif
	Return nil
else
	FErase(cLogFile)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOrdena todas as tabelas antes do loop, para nao reordenar a cada RA processadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JA2->( dbSetOrder( 1 ) )
JA3->( dbSetOrder( 1 ) )
JA4->( dbSetOrder( 1 ) )
JA5->( dbSetOrder( 1 ) )
JAE->( dbSetOrder( 1 ) )
JAF->( dbSetOrder( 1 ) )
JAG->( dbSetOrder( 1 ) )
JAH->( dbSetOrder( 1 ) )
JAJ->( dbSetOrder( 1 ) )
JAK->( dbSetOrder( 1 ) )
JAR->( dbSetOrder( 1 ) )
JAS->( dbSetOrder( 1 ) )
JAT->( dbSetOrder( 1 ) )
JAU->( dbSetOrder( 1 ) )
JAW->( dbSetOrder( 1 ) )
JAY->( dbSetOrder( 1 ) )
JAZ->( dbSetOrder( 1 ) )
JB1->( dbSetOrder( 1 ) )
JB3->( dbSetOrder( 1 ) )
JB5->( dbSetOrder( 1 ) )
JBC->( dbSetOrder( 1 ) )
JBD->( dbSetOrder( 1 ) )
JBE->( dbSetOrder( 1 ) )
JBF->( dbSetOrder( 1 ) )
JBG->( dbSetOrder( 1 ) )
JBH->( dbSetOrder( 1 ) )
JBI->( dbSetOrder( 1 ) )
JBJ->( dbSetOrder( 1 ) )
JBK->( dbSetOrder( 1 ) )
JBL->( dbSetOrder( 1 ) )
JBN->( dbSetOrder( 1 ) )
JBO->( dbSetOrder( 1 ) )
JBQ->( dbSetOrder( 1 ) )
JBR->( dbSetOrder( 1 ) )
JBS->( dbSetOrder( 2 ) )
JBT->( dbSetOrder( 1 ) )
JBU->( dbSetOrder( 1 ) )
JBV->( dbSetOrder( 1 ) )
JBZ->( dbSetOrder( 1 ) )
JC1->( dbSetOrder( 1 ) )
JC3->( dbSetOrder( 1 ) )
JC4->( dbSetOrder( 1 ) )
JC5->( dbSetOrder( 1 ) )
JC6->( dbSetOrder( 1 ) )
JC7->( dbSetOrder( 1 ) )
JC9->( dbSetOrder( 1 ) )
JCB->( dbSetOrder( 2 ) )
JCC->( dbSetOrder( 4 ) )
JCG->( dbSetOrder( 1 ) )
JCH->( dbSetOrder( 1 ) )
JCM->( dbSetOrder( 1 ) )
JCO->( dbSetOrder( 1 ) )
JCS->( dbSetOrder( 1 ) )
JCT->( dbSetOrder( 1 ) )
JD1->( dbSetOrder( 1 ) )
JD2->( dbSetOrder( 1 ) )
JD5->( dbSetOrder( 1 ) )
JD6->( dbSetOrder( 1 ) )
JD7->( dbSetOrder( 1 ) )
JD8->( dbSetOrder( 1 ) )
JD9->( dbSetOrder( 1 ) )
JDA->( dbSetOrder( 1 ) )
JDB->( dbSetOrder( 1 ) )
JDC->( dbSetOrder( 2 ) )
JDD->( dbSetOrder( 1 ) )
JDE->( dbSetOrder( 1 ) )
JDF->( dbSetOrder( 1 ) )
SA1->( dbSetOrder( 1 ) )
SE1->( dbSetOrder( 1 ) )
SE5->( dbSetOrder( 2 ) )
SEA->( dbSetOrder( 1 ) )
SYP->( dbSetOrder( 1 ) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre os arquivos de destino com extensao .ARQ          ณ
//ณA estrutura do nome dos arquivos eh: XXXEEFF.ARQ, onde:ณ
//ณXXX - Alias da tabela (ex: JA2)                        ณ
//ณEE - Codigo da empresa do sistema                      ณ
//ณFF - Codigo da filial do sistema                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for i := 1 to len(aTables)
	cAlias	:= aTables[i]
	cTrab	:= aTables[i]+"ARQ"
	cChave	:= (cAlias)->(IndexKey())

	IncProc( STR0009+cAlias+cFileExt ) //"Importando arquivo "

	dbUseArea(.T., "DBFCDX", cPath+cAlias+cFileExt, cTrab, .F., .F.)

	while (cTrab)->(!eof())

		RecLock(cAlias, (cAlias)->(!dbSeek((cTrab)->(&cChave))))
		for j := 1 to (cAlias)->(FCount())
			cCampo := (cAlias)->(FieldName(j))
			if (cTrab)->(FieldPos(cCampo)) > 0
				(cAlias)->(FieldPut(j, (cTrab)->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		(cAlias)->(msUnlock())

		(cTrab)->(dbSkip())
	end
	
	dbSelectArea( cTrab )
	dbCloseArea()
next i

Aviso( STR0010, STR0011, {"Ok"} ) //"Sucesso"###"Importa็ใo realizada com sucesso."

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM030RecuบAutor  ณRafael Rodrigues    บ Data ณ  10/Jul/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecupera um aluno arquivado em outro banco de dados.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM030Recu( cNumRA )
Local cIniFile	:= GetADV97()
Local cAmbARQ	:= GetMV( "MV_ACARQUI" )
Local cServer	:= GetPvProfString( cAmbARQ, "TopServer"  , "", cInIfile )
Local cDBType	:= GetPvProfString( cAmbARQ, "TopDataBase", "", cInIfile )
Local cAlias	:= GetPvProfString( cAmbARQ, "TopAlias"   , "", cInIfile )
Local nAmbTOP	:= advConnection()
Local nAmbARQ

cNumRA := RTrim( cNumRA )

if Empty( cAmbARQ )
	Aviso( "Problema", STR0012, {"Ok"} ) //"Ambiente de arquivamento nใo definido no configurador."
	Return .F.
endif

if Empty( cServer ) .or. Empty( cDBType ) .or. Empty( cAlias )
	Aviso( STR0013, STR0014, {"Ok"} ) //"Problema"###"Ambiente de arquivamento nใo configurado corretamente no arquivo AP6Srv.ini."
	Return .F.
endif

nAmbARQ	:= TCLINK( cDBType+"/"+cAlias, cServer )

if nAmbARQ < 0	// menor que zero eh c๓digo de erro
	Aviso( STR0013, STR0015+Alltrim(Str(nHandle)), {"Ok"} ) //"Problema"###"Erro de conexใo com o ambiente de arquivamento. C๓digo do erro: "
	Return .F.
endif

Begin Transaction

	Processa({|| ACM030RunR( cNumra, nAmbTOP, nAmbARQ )})

End Transaction

Aviso( STR0010, STR0016, {"Ok"} ) //"Sucesso"###"Recupera็ใo realizada com sucesso."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC240Rec  บAutor  ณRafael Rodrigues    บ Data ณ  10/Jul/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecupera um aluno arquivado em outro banco de dados.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM030RunR( cNumRA, nAmbTOP, nAmbARQ )
Local i, j
Local lGetMemos	:= Empty( aMemoARQ )
Local aCurVig	:= {}
Local aTabAlu	:= {}
Local aTabCur	:= {}
Local cCurVig
Local cQuery
Local cIN		:= ""
Local cINMemos	:= ""
Local cINAux	:= ""
Local cINAux2	:= ""
Local cChave
Local lOracle	:= "ORACLE"$Upper(TCGetDB())             
Local lPostgres := "POSTGRES"$Upper(TCGetDB())

ProcRegua( 83 )

IncProc( STR0017 ) //"Preparando ambiente... "

TCSetConn( nAmbTOP )

aAdd( aTabAlu, "JBH" )
aAdd( aTabAlu, "JBI" )
aAdd( aTabAlu, "JBR" )
aAdd( aTabAlu, "JBS" )
aAdd( aTabAlu, "JBU" )
aAdd( aTabAlu, "JC1" )
aAdd( aTabAlu, "JC5" )
aAdd( aTabAlu, "JC6" )
aAdd( aTabAlu, "JC7" )
aAdd( aTabAlu, "JC9" )
aAdd( aTabAlu, "JCG" )
aAdd( aTabAlu, "JCH" )
aAdd( aTabAlu, "JCM" )
aAdd( aTabAlu, "JCO" )
aAdd( aTabAlu, "JCS" )
aAdd( aTabAlu, "JCT" )
aAdd( aTabAlu, "JD1" )
aAdd( aTabAlu, "JD6" )
aAdd( aTabAlu, "JD7" )
aAdd( aTabAlu, "JD8" )
aAdd( aTabAlu, "JDB" )
aAdd( aTabAlu, "JDC" )
aAdd( aTabAlu, "SE1" )
aAdd( aTabAlu, "SE5" )
aAdd( aTabAlu, "SEA" )
aAdd( aTabAlu, "SYP" )

aAdd( aTabCur, "JAJ" )
aAdd( aTabCur, "JAR" )
aAdd( aTabCur, "JAS" )
aAdd( aTabCur, "JAT" )
aAdd( aTabCur, "JAU" )
aAdd( aTabCur, "JB1" )
aAdd( aTabCur, "JB5" )
aAdd( aTabCur, "JBK" )
aAdd( aTabCur, "JBL" )
aAdd( aTabCur, "JBN" )
aAdd( aTabCur, "JBO" )
aAdd( aTabCur, "JBQ" )
aAdd( aTabCur, "JD2" )
aAdd( aTabCur, "JD9" )
aAdd( aTabCur, "JDA" )

SX3->( dbSetOrder( 1 ) )

for i := 1 to len( aTabAlu )
	IncProc( STR0018+AllTrim(Str(i,2))+STR0019 ) //"Abrindo tabela "###" de 41"

	if Select(aTabAlu[i]) == 0
		ChkFile(aTabAlu[i], .F.)
	endif
	
	if lGetMemos
		SX3->( dbSeek( aTabAlu[i] ) )
		while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == aTabAlu[i]
			if SX3->X3_TIPO == "M"
				cCampo := ""
				j := At( "MSMM(", Upper( SX3->X3_RELACAO ) )
				if j > 0
					cCampo := Alltrim( Subs( SX3->X3_RELACAO, j + 5 , At( ")", Upper( Subs( SX3->X3_RELACAO, j+5, len( SX3->X3_RELACAO ) ) ) ) - 1 ) )
					if At( "->", cCampo ) > 0
						cCampo := Alltrim( Subs( cCampo, At( "->", cCampo ) + 2 ) )
					endif
					if At( ",", cCampo ) > 0
						cCampo := Alltrim( Left( cCampo, At( ",", cCampo ) - 1 ) )
					endif
				endif
				
				if !Empty( cCampo ) .and. aScan( aMemoARQ, {|x| x[2] == cCampo } ) == 0
					aAdd( aMemoARQ, { aTabAlu[i], cCampo } )
				endif
			endif
			SX3->( dbSkip() )
		end
	endif
next i

for i := 1 to len( aTabCur )
	IncProc( STR0018+AllTrim(Str(len(aTabAlu)+i,2))+STR0019 ) //"Abrindo tabela "###" de 41"

	if Select(aTabCur[i]) == 0
		ChkFile(aTabCur[i], .F.)
	endif
	
	if lGetMemos
		SX3->( dbSeek( aTabCur[i] ) )
		while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == aTabCur[i]
			if SX3->X3_TIPO == "M"
				cCampo := ""
				j := At( "MSMM(", Upper( SX3->X3_RELACAO ) )
				if j > 0
					cCampo := Alltrim( Subs( SX3->X3_RELACAO, j + 5 , At( ")", Upper( Subs( SX3->X3_RELACAO, j+5, len( SX3->X3_RELACAO ) ) ) ) - 1 ) )
					if At( "->", cCampo ) > 0
						cCampo := Alltrim( Subs( cCampo, At( "->", cCampo ) + 2 ) )
					endif
					if At( ",", cCampo ) > 0
						cCampo := Alltrim( Left( cCampo, At( ",", cCampo ) - 1 ) )
					endif
				endif
				
				if !Empty( cCampo ) .and. aScan( aMemoARQ, {|x| x[2] == cCampo } ) == 0
					aAdd( aMemoARQ, { aTabCur[i], cCampo } )
				endif
			endif
			SX3->( dbSkip() )
		end
	endif
next i

JA2->( dbSetOrder( 1 ) )
JAH->( dbSetOrder( 1 ) )
JAJ->( dbSetOrder( 1 ) )
JAR->( dbSetOrder( 1 ) )
JAS->( dbSetOrder( 1 ) )
JAT->( dbSetOrder( 1 ) )
JAU->( dbSetOrder( 1 ) )
JB1->( dbSetOrder( 1 ) )
JB5->( dbSetOrder( 1 ) )
JBE->( dbSetOrder( 1 ) )
JBH->( dbSetOrder( 1 ) )
JBI->( dbSetOrder( 1 ) )
JBK->( dbSetOrder( 1 ) )
JBL->( dbSetOrder( 1 ) )
JBN->( dbSetOrder( 1 ) )
JBO->( dbSetOrder( 1 ) )
JBQ->( dbSetOrder( 1 ) )
JBR->( dbSetOrder( 1 ) )
JBS->( dbSetOrder( 2 ) )
JBU->( dbSetOrder( 1 ) )
JC1->( dbSetOrder( 1 ) )
JC5->( dbSetOrder( 1 ) )
JC6->( dbSetOrder( 1 ) )
JC7->( dbSetOrder( 1 ) )
JC9->( dbSetOrder( 1 ) )
JCG->( dbSetOrder( 1 ) )
JCH->( dbSetOrder( 2 ) )
JCM->( dbSetOrder( 1 ) )
JCO->( dbSetOrder( 1 ) )
JCS->( dbSetOrder( 1 ) )
JCT->( dbSetOrder( 1 ) )
JD1->( dbSetOrder( 1 ) )
JD2->( dbSetOrder( 1 ) )
JD6->( dbSetOrder( 1 ) )
JD7->( dbSetOrder( 1 ) )
JD8->( dbSetOrder( 1 ) )
JD9->( dbSetOrder( 1 ) )
JDA->( dbSetOrder( 1 ) )
JDB->( dbSetOrder( 1 ) )
JDC->( dbSetOrder( 2 ) )
SA1->( dbSetOrder( 1 ) )
SE1->( dbSetOrder( 1 ) )
SE5->( dbSetOrder( 2 ) )
SEA->( dbSetOrder( 1 ) )
SYP->( dbSetOrder( 1 ) )
SX3->( dbSetOrder( 1 ) )

IncProc( STR0020 ) //"Analisando cursos a serem recuperados..."

// Verifica quais cursos vigentes foram realmente eliminados e precisam ser trazidos de volta
JBE->( dbSeek( xFilial("JBE")+cNumRA ) )
while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA ) == xFilial("JBE")+cNumRA
	if aScan( aCurVig, JBE->JBE_CODCUR ) == 0 .and. JAR->( !dbSeek( xFilial("JAR")+JBE->JBE_CODCUR ) )
		aAdd( aCurVig, JBE->JBE_CODCUR )
		cIN += "'"+JBE->JBE_CODCUR+"', "
	endif
	
	cCurVig := JBE->JBE_CODCUR
	
	while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA+JBE_CODCUR ) == xFilial("JBE")+cNumRA+cCurVig
		JBE->( dbSkip() )
	end
end

// Importa primeiramente os dados dos cursos vigentes
//
// Todas as tabelas envolvidas com o curso vigente possuem o campo _CODCUR, por isso a importacao destas
// tabelas eh feita num loop, para economizar codigo.
//
if !Empty( cIN )
	cIN := Left( cIN, Len(cIN)-2 )
	
	for i := 1 to len( aTabCur )
		IncProc( STR0021+Space(i) ) //"Recuperando os cursos vigentes do aluno"

		cChave	:= ( aTabCur[i] )->( IndexKey() )
		
		// Alterna o TOP para o ambiente do arquivamento
		TCSetConn( nAmbARQ )
		
		cQuery := "SELECT * "
		cQuery += " FROM "+RetSQLName( aTabCur[i] )+" "
		cQuery += "WHERE "
		cQuery +=          aTabCur[i]+"_FILIAL = '"+xFilial( aTabCur[i] )+"' and D_E_L_E_T_ <> '*' "
		cQuery += "  and "+aTabCur[i]+"_CODCUR in ( "+cIN+" ) "
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
		ACM030RecF( aTabCur[i] )	// Executa os TCSetField necessarios
		
		// Alterna o TOP para o ambiente padrao
		TCSetConn( nAmbTOP )
		
		while TRB->( !eof() )
			if ( aTabCur[i] )->( !dbSeek( TRB->(&cChave) ) )
				RecLock( aTabCur[i], .T. )
				for j := 1 to ( aTabCur[i] )->(FCount())
					cCampo := ( aTabCur[i] )->(FieldName(j))
					if TRB->(FieldPos(cCampo)) > 0
						( aTabCur[i] )->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
					endif
				next j
				( aTabCur[i] )->( MsUnlock() )
				
				cINMemos += ACM030RecM( aTabCur[i] )
			endif
			
			TRB->( dbSkip() )
		end
		
		TRB->( dbCloseArea() )
	next i
endif

//
//	JC7
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0022 ) //"Recuperando grade de disciplinas do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JC7" )+" "
cQuery += "WHERE "
cQuery += "      JC7_FILIAL = '"+xFilial( "JC7" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JC7_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JC7" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JC7->( !dbSeek( TRB->(&(JC7->(IndexKey()))) ) )
		RecLock( "JC7", .T. )
		for j := 1 to JC7->(FCount())
			cCampo := JC7->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JC7->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JC7->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JC7" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

//
//	JBH
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0023 ) //"Recuperando requerimentos do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JBH" )+" "
cQuery += "WHERE "
cQuery += "      JBH_FILIAL = '"+xFilial( "JBH" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JBH_CODIDE = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JBH" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JBH->( !dbSeek( TRB->(&(JBH->(IndexKey()))) ) )
		RecLock( "JBH", .T. )
		for j := 1 to JBH->(FCount())
			cCampo := JBH->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JBH->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JBH->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JBH" )
		cINAux += "'" + RTrim(JBH->JBH_NUM) + "', "
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

IncProc( STR0024 ) //"Recuperando fluxos dos requerimentos do aluno"

if !Empty( cINAux )
	cINAux := Left( cINAux, Len( cINAux ) - 2 )
	
	//
	//	JBI
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JBI" )+" "
	cQuery += "WHERE "
	cQuery += "      JBI_FILIAL = '"+xFilial( "JBI" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and JBI_NUM in ("+cINAux+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JBI" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JBI->( !dbSeek( TRB->(&(JBI->(IndexKey()))) ) )
			RecLock( "JBI", .T. )
			for j := 1 to JBI->(FCount())
				cCampo := JBI->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JBI->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JBI->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JBI" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	//
	//	JCS
	//
	// Alterna o TOP para o ambiente do arquivamento
	IncProc( STR0025 ) //"Recuperando anแlises de grade do aluno"

	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JCS" )+" "
	cQuery += "WHERE "
	cQuery += "      JCS_FILIAL = '"+xFilial( "JCS" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and JCS_NUMREQ in ("+cINAux+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JCS" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JCS->( !dbSeek( TRB->(&(JCS->(IndexKey()))) ) )
			RecLock( "JCS", .T. )
			for j := 1 to JCS->(FCount())
				cCampo := JCS->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JCS->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JCS->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JCS" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	//
	//	JCT
	//
	// Alterna o TOP para o ambiente do arquivamento
	IncProc( STR0026 ) //"Recuperando itens das anแlises de grade do aluno"

	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JCT" )+" "
	cQuery += "WHERE "
	cQuery += "      JCT_FILIAL = '"+xFilial( "JCT" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and JCT_NUMREQ in ("+cINAux+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JCT" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JCT->( !dbSeek( TRB->(&(JCT->(IndexKey()))) ) )
			RecLock( "JCT", .T. )
			for j := 1 to JCT->(FCount())
				cCampo := JCT->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JCT->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JCT->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JCT" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	//
	//	JD1
	//
	// Alterna o TOP para o ambiente do arquivamento
	IncProc( STR0027 ) //"Recuperando equival๊ncias das anแlises de grade do aluno"

	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JD1" )+" "
	cQuery += "WHERE "
	cQuery += "      JD1_FILIAL = '"+xFilial( "JD1" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and JD1_NUMREQ in ("+cINAux+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JD1" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JD1->( !dbSeek( TRB->(&(JD1->(IndexKey()))) ) )
			RecLock( "JD1", .T. )
			for j := 1 to JD1->(FCount())
				cCampo := JD1->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JD1->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JD1->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JD1" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	//
	//	JD6
	//
	// Alterna o TOP para o ambiente do arquivamento
	IncProc( STR0028 ) //"Recuperando documentos dos requerimentos do aluno"

	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JD6" )+" "
	cQuery += "WHERE "
	cQuery += "      JD6_FILIAL = '"+xFilial( "JD6" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and JD6_NUM in ("+cINAux+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JD6" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JD6->( !dbSeek( TRB->(&(JD6->(IndexKey()))) ) )
			RecLock( "JD6", .T. )
			for j := 1 to JD6->(FCount())
				cCampo := JD6->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JD6->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JD6->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JD6" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINAux := ""
endif

//
//	JBS
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0029 ) //"Recuperando apontamento de notas do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JBS" )+" "
cQuery += "WHERE "
cQuery += "      JBS_FILIAL = '"+xFilial( "JBS" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JBS_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JBS" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JBS->( !dbSeek( TRB->(&(JBS->(IndexKey()))) ) )
		RecLock( "JBS", .T. )
		for j := 1 to JBS->(FCount())
			cCampo := JBS->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JBS->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JBS->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JBS" )
		cINAux += "'" + JBS->( JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA ) + "', "
		cINAux2 += "'" + JBS->( JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_MATPRF ) + "', "
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

IncProc( STR0030 ) //"Recuperando header dos apontamento de notas do aluno"

if !Empty( cINAux )
	cINAux := Left( cINAux, Len( cINAux ) - 2 )
	
	//
	//	JBR
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JBR" )+" "
	cQuery += "WHERE "
	cQuery += "      JBR_FILIAL = '"+xFilial( "JBR" )+"' and D_E_L_E_T_ <> '*' "
	if lOracle .or. lPostgres
		cQuery += "  and JBR_CODCUR || JBR_PERLET || JBR_HABILI || JBR_TURMA || JBR_CODDIS||JBR_CODAVA in ("+cINAux+") "
	else
		cQuery += "  and JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA in ("+cINAux+") "
	endif
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JBR" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JBR->( !dbSeek( TRB->(&(JBR->(IndexKey()))) ) )
			RecLock( "JBR", .T. )
			for j := 1 to JBR->(FCount())
				cCampo := JBR->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JBR->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JBR->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JBR" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINAux := ""
endif	

IncProc( STR0031 ) //"Recuperando log de altera็ใo de notas do aluno"

if !Empty( cINAux2 )
	cINAux2 := Left( cINAux2, Len( cINAux2 ) - 2 )
	
	//
	//	JD7
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JD7" )+" "
	cQuery += "WHERE "
	cQuery += "      JD7_FILIAL = '"+xFilial( "JD7" )+"' and D_E_L_E_T_ <> '*' "
	if lOracle .or. lPostgres
		cQuery += "  and JD7_CODCUR || JD7_PERLET || JD7_HABILI || JD7_TURMA || JD7_CODDIS || JD7_MATPRF in ("+cINAux2+") "
	else
		cQuery += "  and JD7_CODCUR+JD7_PERLET+JD7_HABILI+JD7_TURMA+JD7_CODDIS+JD7_MATPRF in ("+cINAux2+") "
	endif
	cQuery += "  and JD7_NUMRA = '"+cNumRA+"' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JD7" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JD7->( !dbSeek( TRB->(&(JD7->(IndexKey()))) ) )
			RecLock( "JD7", .T. )
			for j := 1 to JD7->(FCount())
				cCampo := JD7->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JD7->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JD7->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JD7" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINAux2 := ""
endif	

//
//	JBU
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0032 ) //"Recuperando ocorr๊ncias do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JBU" )+" "
cQuery += "WHERE "
cQuery += "      JBU_FILIAL = '"+xFilial( "JBU" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JBU_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JBU" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JBU->( !dbSeek( TRB->(&(JBU->(IndexKey()))) ) )
		RecLock( "JBU", .T. )
		for j := 1 to JBU->(FCount())
			cCampo := JBU->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JBU->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JBU->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JBU" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

//
//	JC9
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0033 ) //"Recuperando documentos das ocorr๊ncias do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JC9" )+" "
cQuery += "WHERE "
cQuery += "      JC9_FILIAL = '"+xFilial( "JC9" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JC9_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JC9" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JC9->( !dbSeek( TRB->(&(JC9->(IndexKey()))) ) )
		RecLock( "JC9", .T. )
		for j := 1 to JC9->(FCount())
			cCampo := JC9->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JC9->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JC9->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JC9" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

//
//	JC1
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0034 ) //"Recuperando os responsแveis pelo aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JC1" )+" "
cQuery += "WHERE "
cQuery += "      JC1_FILIAL = '"+xFilial( "JC1" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JC1_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JC1" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JC1->( !dbSeek( TRB->(&(JC1->(IndexKey()))) ) )
		RecLock( "JC1", .T. )
		for j := 1 to JC1->(FCount())
			cCampo := JC1->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JC1->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JC9->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JC1" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )


//
//	JC5
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0035 ) //"Recuperando bolsas do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JC5" )+" "
cQuery += "WHERE "
cQuery += "      JC5_FILIAL = '"+xFilial( "JC5" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JC5_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JC5" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JC5->( !dbSeek( TRB->(&(JC5->(IndexKey()))) ) )
		RecLock( "JC5", .T. )
		for j := 1 to JC5->(FCount())
			cCampo := JC5->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JC5->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JC5->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JC5" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )


//
//	JC6
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0036 ) //"Recuperando documentos do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JC6" )+" "
cQuery += "WHERE "
cQuery += "      JC6_FILIAL = '"+xFilial( "JC6" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JC6_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JC6" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JC6->( !dbSeek( TRB->(&(JC6->(IndexKey()))) ) )
		RecLock( "JC6", .T. )
		for j := 1 to JC6->(FCount())
			cCampo := JC6->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JC6->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JC6->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JC6" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

//
//	JCH
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0037 ) //"Recuperando apontamentos de faltas do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JCH" )+" "
cQuery += "WHERE "
cQuery += "      JCH_FILIAL = '"+xFilial( "JCH" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JCH_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JCH" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JCH->( !dbSeek( TRB->(&(JCH->(IndexKey()))) ) )
		RecLock( "JCH", .T. )
		for j := 1 to JCH->(FCount())
			cCampo := JCH->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JCH->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JCH->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JCH" )
		cINAux += "'" + JCH->( JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA ) + "', "
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

IncProc( STR0038 ) //"Recuperando header dos apontamentos de faltas do aluno"

if !Empty( cINAux )
	cINAux := Left( cINAux, Len( cINAux ) - 2 )
	
	//
	//	JCG
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JCG" )+" "
	cQuery += "WHERE "
	cQuery += "      JCG_FILIAL = '"+xFilial( "JCG" )+"' and D_E_L_E_T_ <> '*' "
	if lOracle .or. lPostgres
		cQuery += "  and JCG_CODCUR || JCG_PERLET || JCG_HABILI || JCG_TURMA || JCG_DATA || JCG_DISCIP || JCG_CODAVA in ("+cINAux+") "
	else
		cQuery += "  and JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA+JCG_DATA+JCG_DISCIP+JCG_CODAVA in ("+cINAux+") "
	endif
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JCG" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JCG->( !dbSeek( TRB->(&(JCG->(IndexKey()))) ) )
			RecLock( "JCG", .T. )
			for j := 1 to JCG->(FCount())
				cCampo := JCG->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JCG->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JCG->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JCG" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINAux := ""
endif	


//
//	JCM
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0039 ) //"Recuperando regimes domiciliares do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JCM" )+" "
cQuery += "WHERE "
cQuery += "      JCM_FILIAL = '"+xFilial( "JCM" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JCM_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JCM" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JCM->( !dbSeek( TRB->(&(JCM->(IndexKey()))) ) )
		RecLock( "JCM", .T. )
		for j := 1 to JCM->(FCount())
			cCampo := JCM->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JCM->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JCM->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JCM" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )


//
//	JCO
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0040 ) //"Recuperando aproveitamentos de estudos do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JCO" )+" "
cQuery += "WHERE "
cQuery += "      JCO_FILIAL = '"+xFilial( "JCO" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JCO_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JCO" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JCO->( !dbSeek( TRB->(&(JCO->(IndexKey()))) ) )
		RecLock( "JCO", .T. )
		for j := 1 to JCO->(FCount())
			cCampo := JCO->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JCO->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JCO->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JCO" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )


//
//	JD8
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0041 ) //"Recuperando logs de altera็ใo de faltas do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JD8" )+" "
cQuery += "WHERE "
cQuery += "      JD8_FILIAL = '"+xFilial( "JD8" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JD8_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JD8" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JD8->( !dbSeek( TRB->(&(JD8->(IndexKey()))) ) )
		RecLock( "JD8", .T. )
		for j := 1 to JD8->(FCount())
			cCampo := JD8->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JD8->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JD8->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JD8" )
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

//
//	JDC
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0042 ) //"Recuperando apontamentos de notas das atividades do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "JDC" )+" "
cQuery += "WHERE "
cQuery += "      JDC_FILIAL = '"+xFilial( "JDC" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and JDC_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "JDC" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if JDC->( !dbSeek( TRB->(&(JDC->(IndexKey()))) ) )
		RecLock( "JDC", .T. )
		for j := 1 to JDC->(FCount())
			cCampo := JDC->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				JDC->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		JDC->( MsUnlock() )
		
		cINMemos += ACM030RecM( "JCH" )
		cINAux += "'" + JDC->( JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ) + "', "
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

IncProc( STR0043 ) //"Recuperando header dos apontamentos de notas das atividades do aluno"

if !Empty( cINAux )
	cINAux := Left( cINAux, Len( cINAux ) - 2 )
	
	//
	//	JDB
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "JDB" )+" "
	cQuery += "WHERE "
	cQuery += "      JDB_FILIAL = '"+xFilial( "JDB" )+"' and D_E_L_E_T_ <> '*' "
	if lOracle .or. lPostgres
		cQuery += "  and JDB_CODCUR || JDB_PERLET || JDB_HABILI || JDB_TURMA || JDB_CODDIS || JDB_CODAVA || JDB_ATIVID in ("+cINAux+") "
	else
		cQuery += "  and JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID in ("+cINAux+") "
	endif
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "JDB" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if JDB->( !dbSeek( TRB->(&(JDB->(IndexKey()))) ) )
			RecLock( "JDB", .T. )
			for j := 1 to JDB->(FCount())
				cCampo := JDB->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					JDB->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			JDB->( MsUnlock() )
			
			cINMemos += ACM030RecM( "JDB" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINAux := ""
endif	

//
//	SE1
//
// Alterna o TOP para o ambiente do arquivamento
IncProc( STR0044 ) //"Recuperando tํtulos do aluno"

TCSetConn( nAmbARQ )

cQuery := "SELECT * "
cQuery += " FROM "+RetSQLName( "SE1" )+" "
cQuery += "WHERE "
cQuery += "      E1_FILIAL = '"+xFilial( "SE1" )+"' and D_E_L_E_T_ <> '*' "
cQuery += "  and E1_NUMRA = '"+cNumRA+"' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
ACM030RecF( "SE1" )	// Executa os TCSetField necessarios

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while TRB->( !eof() )
	if SE1->( !dbSeek( TRB->(&(SE1->(IndexKey()))) ) )
		RecLock( "SE1", .T. )
		for j := 1 to SE1->(FCount())
			cCampo := SE1->(FieldName(j))
			if TRB->(FieldPos(cCampo)) > 0
				SE1->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
			endif
		next j
		SE1->( MsUnlock() )
		
		cINMemos += ACM030RecM( "SE1" )
		cINAux += "'" + SE1->( E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) + "', "
		cINAux2 += "'" + SE1->( E1_NUMBOR+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) + "', "
	endif
	
	TRB->( dbSkip() )
end

TRB->( dbCloseArea() )

IncProc( STR0045 ) //"Recuperando baixas dos tํtulos do aluno"

if !Empty( cINAux )
	cINAux := Left( cINAux, Len( cINAux ) - 2 )
	
	//
	//	SE5
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "SE5" )+" "
	cQuery += "WHERE "
	cQuery += "      E5_FILIAL = '"+xFilial( "SE5" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and (( E5_RECPAG = 'R' and E5_TIPODOC not in ('ES', 'DB') ) "
	cQuery += "       or ( E5_RECPAG <> 'R' and E5_TIPODOC in ('ES', 'DB') )) "
	if lOracle .or. lPostgres
		cQuery += "  and E5_PREFIXO || E5_NUMERO || E5_PARCELA || E5_TIPO in ("+cINAux+") "
	else
		cQuery += "  and E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO in ("+cINAux+") "
	endif
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "SE5" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if SE5->( !dbSeek( TRB->(&(SE5->(IndexKey()))) ) )
			RecLock( "SE5", .T. )
			for j := 1 to SE5->(FCount())
				cCampo := SE5->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					SE5->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			SE5->( MsUnlock() )
			
			cINMemos += ACM030RecM( "SE5" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
endif

IncProc( STR0046 ) //"Recuperando movimenta็๕es de tํtulos do aluno"

if !Empty( cINAux2 )
	cINAux2 := Left( cINAux2, Len( cINAux2 ) - 2 )

	//
	//	SEA
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "SEA" )+" "
	cQuery += "WHERE "
	cQuery += "      EA_FILIAL = '"+xFilial( "SEA" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and EA_CART = 'R' "
	if lOracle .or. lPostgres
		cQuery += "  and EA_NUMBOR || EA_PREFIXO || EA_NUM || EA_PARCELA || EA_TIPO in ("+cINAux2+") "
	else
		cQuery += "  and EA_NUMBOR+EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO in ("+cINAux2+") "
	endif
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "SEA" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if SEA->( !dbSeek( TRB->(&(SEA->(IndexKey()))) ) )
			RecLock( "SEA", .T. )
			for j := 1 to SEA->(FCount())
				cCampo := SEA->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					SEA->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			SEA->( MsUnlock() )
			
			cINMemos += ACM030RecM( "SEA" )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )

	cINAux2 := ""
endif	

IncProc( STR0047 ) //"Recuperando memos dos dados recuperados"

if !Empty( cINMemos )
	cINMemos := Left( cINMemos, Len( cINMemos ) - 2 )
	
	//
	//	SYP
	//
	// Alterna o TOP para o ambiente do arquivamento
	TCSetConn( nAmbARQ )
	
	cQuery := "SELECT * "
	cQuery += " FROM "+RetSQLName( "SYP" )+" "
	cQuery += "WHERE "
	cQuery += "      YP_FILIAL = '"+xFilial( "SYP" )+"' and D_E_L_E_T_ <> '*' "
	cQuery += "  and YP_CHAVE in ("+cINMemos+") "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T.)
	ACM030RecF( "SYP" )	// Executa os TCSetField necessarios
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while TRB->( !eof() )
		if SYP->( !dbSeek( TRB->(&(SYP->(IndexKey()))) ) )
			RecLock( "SYP", .T. )
			for j := 1 to SYP->(FCount())
				cCampo := SYP->(FieldName(j))
				if TRB->(FieldPos(cCampo)) > 0
					SYP->(FieldPut(j, TRB->(FieldGet(FieldPos(cCampo)))))
				endif
			next j
			SYP->( MsUnlock() )
		endif
		
		TRB->( dbSkip() )
	end
	
	TRB->( dbCloseArea() )
	
	cINMemos := ""
endif

JA2->( dbSetOrder(1) )
JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
RecLock( "JA2", .F. )
JA2->JA2_STATUS := "1"
JA2->( msUnlock() )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM030RecMบAutor  ณRafael Rodrigues    บ Data ณ  10/Jul/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os c๓digos de memos no formato de string separado   บฑฑ
ฑฑบ          ณpor virgulas.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAC240Rec                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM030RecM( cAlias )
Local cChave
Local j		:= aScan( aMemoARQ, {|x| Upper( Alltrim( x[1] ) ) == Upper( Alltrim( cAlias ) )} )
Local cRet	:= ""

if j > 0
	while Upper( Alltrim( aMemoARQ[j,1] ) ) == Upper( Alltrim( cAlias ) )
		cChave := &( Alltrim( cAlias ) + "->" + aMemoARQ[j,2] )
		if !Empty( cChave )
			cRet += "'"+cChave+"', "
		endif
		
		j++
		if j > len( aMemoARQ )
			exit
		endif
	end
endif

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM030RecFบAutor  ณRafael Rodrigues    บ Data ณ  10/Jul/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta os TCSetField necessarios nas queries, de acordo    บฑฑ
ฑฑบ          ณcom a estrutura de cada tabela no SX3                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAC240Rec                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM030RecF( cAlias )

SX3->( dbSeek( cAlias ) )
while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == cAlias
	if SX3->X3_TIPO$"ND" .and. SX3->X3_CONTEXT <> "V"
		TCSetField( "TRB", SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL )
	endif
	SX3->( dbSkip() )
end

Return nil
