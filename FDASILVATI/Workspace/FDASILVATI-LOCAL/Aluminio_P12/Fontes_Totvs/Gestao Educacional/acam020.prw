#INCLUDE "acam020.ch" 
#include "Protheus.CH"


Static aMemos := {}
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAM020   ºAutor  ³Rafael Rodrigues    º Data ³  23/Mai/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gerar Arquivamento - Geracao de arquivos para armazenar os  º±±
±±º          ³dados de alunos inativos em outra base de dados, de acordo  º±±
±±º          ³com o ano/semestre especificados.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AP6-GE                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAM020()
Local aSays		:= {}
Local aButtons	:= {}
Local lPerg		:= .F.
Local nOpc		:= 0
Local lOracle	:= "ORACLE"$Upper(TCGetDB())             
Local lPostgres := "POSTGRES"$Upper(TCGetDB())
Local cPath
Local cQryAlu
Local cQryJBE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

// mv_par01 - RA Inicial
// mv_par02 - RA Final
// mv_par03 - Unidade Inicial
// mv_par04 - Unidade Final
// mv_par05 - Ano Limite
// mv_par06 - Periodo do Ano
// mv_par07 - Tipo de Operacao
// mv_par08 - Diretorio de Destino

aAdd(aSays, STR0001 ) //" Este programa tem como objetivo realizar duas tarefas: "
aAdd(aSays, STR0002 ) //" . exportar arquivos para arquivamento de dados em outra base; ou "
aAdd(aSays, STR0003 ) //" . eliminar da base de dados os registros já exportados. "
aAdd(aSays, STR0004 ) //" Os nomes dos arquivos gerados seguem a estrutura xxxEEFF.arq, onde  "
aAdd(aSays, STR0005 ) //" . xxx identifica a tabela de dados do sistema "
aAdd(aSays, STR0006 ) //" . EE identifica a empresa do sistema de onde os dados foram extraídos "
aAdd(aSays, STR0007 ) //" . FF identifica a filial do sistema de onde os dados foram extraídos "

Pergunte("ACM020",.F.)

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACM020",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACM020",.T.), 1, 2 ), if( nOpc == 1 .and. ( mv_par07 == 1 .or. Aviso( STR0008, STR0009+Chr(13)+Chr(10)+STR0010, { STR0011, STR0012 } ) == 1 ), FechaBatch(), nil ) }}) //"Atenção"###"Esta operação irá eliminar informações da base de dados. É extremamente importante que os dados já tenham sido inseridos com segurança na base de arquivamento."###"Deseja prosseguir com a operação?"###"Confirma"###"Cancela"
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( STR0013, aSays, aButtons ) //"Geração de Arquivos para arquivamento"

if nOpc <> 1
	Return nil
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se o diretorio de destino existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPath := Alltrim( mv_par08 ) + if( Right( Alltrim( mv_par08 ), 1 ) != "\", "\", "" )
if !File( cPath+"*.*" )
	Aviso( STR0014, STR0015, {"Ok"} ) //"Diretório inválido"###"O diretório de destino não existe. Informe um caminho a partir da raiz do servidor Protheus."
	Return nil
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara a subquery no JBE que sera usada nas outras queries³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryJBE	:= "Select distinct "
cQryJBE	+= " JBE_NUMRA "
cQryJBE	+= "From "
cQryJBE	+= " " + RetSQLName("JBE") + " SubJBE "
cQryJBE	+= "Where "
cQryJBE	+= "     SubJBE.JBE_FILIAL = '"+xFilial("JBE")+"' and SubJBE.D_E_L_E_T_ <> '*' "
cQryJBE	+= " and SubJBE.JBE_NUMRA = JBE.JBE_NUMRA "
cQryJBE	+= " and ( SubJBE.JBE_ATIVO = '1' or "
if lOracle .or. lPostgres
	cQryJBE	+= " SubJBE.JBE_ANOLET || SubJBE.JBE_PERIOD > '"+mv_par05+mv_par06+"' ) "
else
	cQryJBE	+= " SubJBE.JBE_ANOLET + SubJBE.JBE_PERIOD > '"+mv_par05+mv_par06+"' ) "
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os alunos a exportar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQryAlu	:= "Select distinct "
cQryAlu	+= " JBE_NUMRA, JBE_CODCUR "
cQryAlu	+= "From "
cQryAlu	+= " " + RetSQLName("JA2") + " JA2, "
cQryAlu	+= " " + RetSQLName("JBE") + " JBE, "
cQryAlu	+= " " + RetSQLName("JAH") + " JAH "
cQryAlu	+= "Where "
cQryAlu	+= "     JA2_FILIAL = '" + xFilial("JA2") + "' and JA2.D_E_L_E_T_ <> '*' "
cQryAlu	+= " and JBE_FILIAL = '" + xFilial("JBE") + "' and JBE.D_E_L_E_T_ <> '*' "
cQryAlu	+= " and JAH_FILIAL = '" + xFilial("JAH") + "' and JAH.D_E_L_E_T_ <> '*' "
if lOracle .or. lPostgres
	cQryAlu	+= " and JBE_ANOLET || JBE_PERIOD <= '"+mv_par05+mv_par06+"' "
else
	cQryAlu	+= " and JBE_ANOLET + JBE_PERIOD <= '"+mv_par05+mv_par06+"' "
endif
cQryAlu	+= " and JA2_NUMRA = JBE_NUMRA "
cQryAlu	+= " and JAH_CODIGO = JBE_CODCUR "
cQryAlu	+= " and JA2_STATUS = '1' "
cQryAlu	+= " and JAH_UNIDAD between '"+mv_par03+"' and '"+mv_par04+"' "
cQryAlu	+= " and JA2_NUMRA between '"+mv_par01+"' and '"+mv_par02+"' "
cQryAlu	+= " and JBE_NUMRA between '"+mv_par01+"' and '"+mv_par02+"' "
cQryAlu	+= " and JBE_NUMRA not in (" + cQryJBE + ") "

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQryAlu),"TRBALU", .F., .T.)

if TRBALU->( eof() )
	Aviso( STR0016, STR0017, {"Ok"} ) //"Aviso"###"Não existem dados a serem exportados"
	
	dbSelectArea( "TRBALU" )
	dbCloseArea()
	
	Return nil
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a rotina de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par07 == 1	// Exportar dados
	Processa( {|| ACM020Grv( cPath ) } )
else
	Processa( {|| ACM020Del( cPath ) } )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha os arquivos de trabalho abertos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TRBALU" )
dbCloseArea()

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM020Grv ºAutor  ³Rafael Rodrigues    º Data ³  25/Mai/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os arquivos de destino e alimenta com os dados de      º±±
±±º          ³exportacao.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM020Grv( cPath )
Local i, j, nOpc
Local lTodos	:= .F.
Local cChave1, cChave2
Local cFileExt	:= SM0->( M0_CODIGO + M0_CODFIL + ".ARQ" )
Local lGetMemos	:= Empty( aMemos )
Local aRequer	:= {}
Local aCurVig	:= {}
Local aDepto	:= {}
Local aCurPad	:= {}
Local aLocais	:= {}
Local aHorari	:= {}
Local aAreas	:= {}
Local aGrpDoc	:= {}
Local aDiscip	:= {}
Local aEquiva	:= {}
Local aCalFin	:= {}
Local aBolsa	:= {}
Local aEqvCon	:= {}
Local aCalAca	:= {}
Local aTables	:= {}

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

dbSelectArea( "TRBALU" )
count to i

ProcRegua( len( aTables ) + ( i * 17) + 13 )

SX3->( dbSetOrder(1) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria os arquivos de destino com extensao .ARQ          ³
//³A estrutura do nome dos arquivos eh: XXXEEFF.ARQ, onde:³
//³XXX - Alias da tabela (ex: JA2)                        ³
//³EE - Codigo da empresa do sistema                      ³
//³FF - Codigo da filial do sistema                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for i := 1 to len( aTables )
	IncProc( STR0018+aTables[i]+cFileExt ) //"Criando arquivos de destino: "
	if Select( aTables[i] ) == 0
		ChkFile( aTables[i], .F. )
	endif
	if File( cPath+aTables[i]+cFileExt )
		if !lTodos
			nOpc := Aviso( STR0019, STR0020+cPath+aTables[i]+cFileExt+STR0021, {STR0022, STR0023, STR0024}, 3 ) //"Arquivo já existe"###"O arquivo "###" já existe. Deseja sobrescrevê-lo?"###"Sim"###"Todos"###"Cancelar"
			lTodos := ( nOpc == 2 )
		endif
		
		if lTodos .or. nOpc == 1
			FErase( cPath+aTables[i]+cFileExt )
			if File( cPath+aTables[i]+cFileExt )
				Aviso( STR0025, STR0026+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0027, {"Ok"} ) //"Problema"###"Não foi possível excluir o arquivo. O arquivo pode estar em uso."###"A exportação não será realizada."
				nOpc := 3
			endif
		endif
		
		if nOpc == 3
			for j := 1 to i-1
				dbSelectArea( aTables[j]+"ARQ" )
				dbCloseArea()
				FErase( cPath+aTables[j]+cFileExt )
			next j
			Return nil
		endif
	endif
	dbCreate( cPath+aTables[i]+cFileExt , &( aTables[i]+"->( dbStruct() )" ) )
	dbUseArea( .T., "DBFCDX", cPath+aTables[i]+cFileExt, aTables[i]+"ARQ", .F., .F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica os campos memo desta tabela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lGetMemos
		SX3->( dbSeek( aTables[i] ) )
		while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == aTables[i]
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
				
				if !Empty( cCampo ) .and. aScan( aMemos, {|x| x[2] == cCampo } ) == 0
					aAdd( aMemos, { aTables[i], cCampo } )
				endif
			endif
			SX3->( dbSkip() )
		end
	endif
	
next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordena todas as tabelas antes do loop, para nao reordenar a cada RA processado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
JBH->( dbSetOrder( 5 ) )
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
JCH->( dbSetOrder( 2 ) )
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
SA1->( dbSetOrder( 7 ) )
SE1->( dbSetOrder(18 ) )
SE5->( dbSetOrder( 7 ) )
SEA->( dbSetOrder( 1 ) )
SYP->( dbSetOrder( 1 ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exporta os dados relacionados aos alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBALU->( dbGoTop() )
while TRBALU->( !eof() )
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JA2->( dbSeek( xFilial( "JA2" ) + TRBALU->JBE_NUMRA ) )
	while JA2->( !eof() ) .and. JA2->( JA2_FILIAL+JA2_NUMRA ) == xFilial("JA2")+TRBALU->JBE_NUMRA
		RecLock( "JA2ARQ", .T. )
		for i := 1 to JA2ARQ->( FCount() )
			JA2ARQ->( FieldPut( i, JA2->( FieldGet( i ))))
		next i
		JA2ARQ->( MsUnlock() )
		ACM020GrvM( "JA2" )
		
		JA2->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JBE->( dbSeek( xFilial( "JBE" ) + TRBALU->JBE_NUMRA ) )
	while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA ) == xFilial("JBE")+TRBALU->JBE_NUMRA
		RecLock( "JBEARQ", .T. )
		for i := 1 to JBEARQ->( FCount() )
			JBEARQ->( FieldPut( i, JBE->( FieldGet( i ))))
		next i
		JBEARQ->( MsUnlock() )
		ACM020GrvM( "JBE" )
		
		if aScan( aCurVig, JBE->JBE_CODCUR ) == 0
			aAdd( aCurVig, JBE->JBE_CODCUR )
		endif
		
		JBE->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JBH->( dbSeek( xFilial( "JBH" ) + TRBALU->JBE_NUMRA ) )
	while JBH->( !eof() ) .and. RTrim( JBH->JBH_FILIAL+JBH->JBH_CODIDE ) == RTrim( xFilial("JBH")+TRBALU->JBE_NUMRA )
		RecLock( "JBHARQ", .T. )
		for i := 1 to JBHARQ->( FCount() )
			JBHARQ->( FieldPut( i, JBH->( FieldGet( i ))))
		next i
		JBHARQ->( MsUnlock() )
		ACM020GrvM( "JBH" )
		
		JBI->( dbSeek( xFilial("JBI")+JBH->JBH_NUM ) )
		while JBI->( !eof() ) .and. JBI->( JBI_FILIAL+JBI_NUM ) == xFilial("JBI")+JBH->JBH_NUM
			RecLock( "JBIARQ", .T. )
			for i := 1 to JBIARQ->( FCount() )
				JBIARQ->( FieldPut( i, JBI->( FieldGet( i ))))
			next i
			JBIARQ->( MsUnlock() )
			ACM020GrvM( "JBI" )
			
			if aScan( aDepto, JBI->JBI_CODDEP ) == 0
				aAdd( aDepto, JBI->JBI_CODDEP )
			endif
			
			JBI->( dbSkip() )
		end
		
		JCS->( dbSeek( xFilial("JCS")+JBH->JBH_NUM ) )
		while JCS->( !eof() ) .and. JCS->( JCS_FILIAL+JCS_NUMREQ ) == xFilial("JCS")+JBH->JBH_NUM
			RecLock( "JCSARQ", .T. )
			for i := 1 to JCSARQ->( FCount() )
				JCSARQ->( FieldPut( i, JCS->( FieldGet( i ))))
			next i
			JCSARQ->( MsUnlock() )
			ACM020GrvM( "JCS" )
			
			JCS->( dbSkip() )
		end
		
		JCT->( dbSeek( xFilial("JCT")+JBH->JBH_NUM ) )
		while JCT->( !eof() ) .and. JCT->( JCT_FILIAL+JCT_NUMREQ ) == xFilial("JCT")+JBH->JBH_NUM
			RecLock( "JCTARQ", .T. )
			for i := 1 to JCTARQ->( FCount() )
				JCTARQ->( FieldPut( i, JCT->( FieldGet( i ))))
			next i
			JCTARQ->( MsUnlock() )
			ACM020GrvM( "JCT" )
			
			JCT->( dbSkip() )
		end
		
		JD1->( dbSeek( xFilial("JD1")+JBH->JBH_NUM ) )
		while JD1->( !eof() ) .and. JD1->( JD1_FILIAL+JD1_NUMREQ ) == xFilial("JD1")+JBH->JBH_NUM
			RecLock( "JD1ARQ", .T. )
			for i := 1 to JD1ARQ->( FCount() )
				JD1ARQ->( FieldPut( i, JD1->( FieldGet( i ))))
			next i
			JD1ARQ->( MsUnlock() )
			ACM020GrvM( "JD1" )
			
			JD1->( dbSkip() )
		end
		
		JD6->( dbSeek( xFilial("JD6")+JBH->JBH_NUM ) )
		while JD6->( !eof() ) .and. JD6->( JD6_FILIAL+JD6_NUM ) == xFilial("JBI")+JBH->JBH_NUM
			RecLock( "JD6ARQ", .T. )
			for i := 1 to JD6ARQ->( FCount() )
				JD6ARQ->( FieldPut( i, JD6->( FieldGet( i ))))
			next i
			JD6ARQ->( MsUnlock() )
			ACM020GrvM( "JD6" )
			
			JD6->( dbSkip() )
		end
		
		if aScan( aRequer, {|x| x[1]+x[2] == JBH->( JBH_TIPO+JBH_VERSAO )} ) == 0
			aAdd( aRequer, { JBH->JBH_TIPO, JBH->JBH_VERSAO } )
		endif
		
		JBH->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JBS->( dbSeek( xFilial( "JBS" ) + TRBALU->JBE_NUMRA ) )
	while JBS->( !eof() ) .and. JBS->( JBS_FILIAL+JBS_NUMRA ) == xFilial("JBS")+TRBALU->JBE_NUMRA
		
		JD7->( dbSeek( xFilial("JD7")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_MATPRF+TRBALU->JBE_NUMRA) ) )
		
		while JD7->( !eof() ) .and. JD7->( JD7_FILIAL+JD7_CODCUR+JD7_PERLET+JD7_HABILI+JD7_TURMA+JD7_CODDIS+JD7_MATPRF+JD7_NUMRA ) == xFilial("JD7")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_MATPRF+TRBALU->JBE_NUMRA)
			RecLock( "JD7ARQ", .T. )
			for i := 1 to JD7ARQ->( FCount() )
				JD7ARQ->( FieldPut( i, JD7->( FieldGet( i ))))
			next i
			JD7ARQ->( MsUnlock() )
			ACM020GrvM( "JD7" )
			
			JD7->( dbSkip() )
		end
		
		cChave1 := JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS )
		
		while JBS->( !eof() ) .and. JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS ) == cChave1
			JBR->( dbSeek( xFilial("JBR")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA) ) )
			
			RecLock( "JBRARQ", .T. )
			for i := 1 to JBRARQ->( FCount() )
				JBRARQ->( FieldPut( i, JBR->( FieldGet( i ))))
			next i
			JBRARQ->( MsUnlock() )
			ACM020GrvM( "JBR" )
			
			cChave2 := JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA )
			
			while JBS->( !eof() ) .and. JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA ) == cChave2
				RecLock( "JBSARQ", .T. )
				for i := 1 to JBSARQ->( FCount() )
					JBSARQ->( FieldPut( i, JBS->( FieldGet( i ))))
				next i
				JBSARQ->( MsUnlock() )
				ACM020GrvM( "JBS" )
				
				JBS->( dbSkip() )
			end
		end
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JBU->( dbSeek( xFilial( "JBU" ) + TRBALU->JBE_NUMRA ) )
	while JBU->( !eof() ) .and. JBU->( JBU_FILIAL+JBU_NUMRA ) == xFilial("JBU")+TRBALU->JBE_NUMRA
		
		RecLock( "JBUARQ", .T. )
		for i := 1 to JBUARQ->( FCount() )
			JBUARQ->( FieldPut( i, JBU->( FieldGet( i ))))
		next i
		JBUARQ->( MsUnlock() )
		ACM020GrvM( "JBU" )
		
		JBU->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JC9->( dbSeek( xFilial( "JC9" ) + TRBALU->JBE_NUMRA ) )
	while JC9->( !eof() ) .and. JC9->( JC9_FILIAL+JC9_NUMRA ) == xFilial("JC9")+TRBALU->JBE_NUMRA
		
		RecLock( "JC9ARQ", .T. )
		for i := 1 to JC9ARQ->( FCount() )
			JC9ARQ->( FieldPut( i, JC9->( FieldGet( i ))))
		next i
		JC9ARQ->( MsUnlock() )
		ACM020GrvM( "JC9" )
		
		JC9->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JC1->( dbSeek( xFilial( "JC1" ) + TRBALU->JBE_NUMRA ) )
	while JC1->( !eof() ) .and. JC1->( JC1_FILIAL+JC1_NUMRA ) == xFilial("JC1")+TRBALU->JBE_NUMRA
		
		RecLock( "JC1ARQ", .T. )
		for i := 1 to JC1ARQ->( FCount() )
			JC1ARQ->( FieldPut( i, JC1->( FieldGet( i ))))
		next i
		JC1ARQ->( MsUnlock() )
		ACM020GrvM( "JC1" )
		
		JC1->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JC5->( dbSeek( xFilial( "JC5" ) + TRBALU->JBE_NUMRA ) )
	while JC5->( !eof() ) .and. JC5->( JC5_FILIAL+JC5_NUMRA ) == xFilial("JC5")+TRBALU->JBE_NUMRA
		
		RecLock( "JC5ARQ", .T. )
		for i := 1 to JC5ARQ->( FCount() )
			JC5ARQ->( FieldPut( i, JC5->( FieldGet( i ))))
		next i
		JC5ARQ->( MsUnlock() )
		ACM020GrvM( "JC5" )
		
		if aScan( aBolsa, JC5->JC5_TIPBOL ) == 0
			aAdd( aBolsa, JC5->JC5_TIPBOL )
		endif
		
		JC5->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JC6->( dbSeek( xFilial( "JC6" ) + TRBALU->JBE_NUMRA ) )
	while JC6->( !eof() ) .and. JC6->( JC6_FILIAL+JC6_NUMRA ) == xFilial("JC6")+TRBALU->JBE_NUMRA
		
		RecLock( "JC6ARQ", .T. )
		for i := 1 to JC6ARQ->( FCount() )
			JC6ARQ->( FieldPut( i, JC6->( FieldGet( i ))))
		next i
		JC6ARQ->( MsUnlock() )
		ACM020GrvM( "JC6" )
		
		JC6->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JC7->( dbSeek( xFilial( "JC7" ) + TRBALU->JBE_NUMRA ) )
	while JC7->( !eof() ) .and. JC7->( JC7_FILIAL+JC7_NUMRA ) == xFilial("JC7")+TRBALU->JBE_NUMRA
		
		RecLock( "JC7ARQ", .T. )
		for i := 1 to JC7ARQ->( FCount() )
			JC7ARQ->( FieldPut( i, JC7->( FieldGet( i ))))
		next i
		JC7ARQ->( MsUnlock() )
		ACM020GrvM( "JC7" )
		
		JC7->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JCH->( dbSeek( xFilial( "JCH" ) + TRBALU->JBE_NUMRA ) )
	while JCH->( !eof() ) .and. JCH->( JCH_FILIAL+JCH_NUMRA ) == xFilial("JCH")+TRBALU->JBE_NUMRA
		
		JCG->( dbSeek( xFilial("JCG")+JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA) ) )
		
		RecLock( "JCGARQ", .T. )
		for i := 1 to JCGARQ->( FCount() )
			JCGARQ->( FieldPut( i, JCG->( FieldGet( i ))))
		next i
		JCGARQ->( MsUnlock() )
		ACM020GrvM( "JCG" )
		
		cChave1 := JCH->( JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA )
		
		while JCH->( !eof() ) .and. JCH->( JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA ) == cChave1
			RecLock( "JCHARQ", .T. )
			for i := 1 to JCHARQ->( FCount() )
				JCHARQ->( FieldPut( i, JCH->( FieldGet( i ))))
			next i
			JCHARQ->( MsUnlock() )
			ACM020GrvM( "JCH" )
			
			JCH->( dbSkip() )
		end
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JCM->( dbSeek( xFilial( "JCM" ) + TRBALU->JBE_NUMRA ) )
	while JCM->( !eof() ) .and. JCM->( JCM_FILIAL+JCM_NUMRA ) == xFilial("JCM")+TRBALU->JBE_NUMRA
		
		RecLock( "JCMARQ", .T. )
		for i := 1 to JCMARQ->( FCount() )
			JCMARQ->( FieldPut( i, JCM->( FieldGet( i ))))
		next i
		JCMARQ->( MsUnlock() )
		ACM020GrvM( "JCM" )
		
		JCM->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JCO->( dbSeek( xFilial( "JCO" ) + TRBALU->JBE_NUMRA ) )
	while JCO->( !eof() ) .and. JCO->( JCO_FILIAL+JCO_NUMRA ) == xFilial("JCO")+TRBALU->JBE_NUMRA
		
		RecLock( "JCOARQ", .T. )
		for i := 1 to JCOARQ->( FCount() )
			JCOARQ->( FieldPut( i, JCO->( FieldGet( i ))))
		next i
		JCOARQ->( MsUnlock() )
		ACM020GrvM( "JCO" )
		
		JCO->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JD8->( dbSeek( xFilial( "JD8" ) + TRBALU->JBE_NUMRA ) )
	while JD8->( !eof() ) .and. JD8->( JD8_FILIAL+JD8_NUMRA ) == xFilial("JD8")+TRBALU->JBE_NUMRA
		
		RecLock( "JD8ARQ", .T. )
		for i := 1 to JD8ARQ->( FCount() )
			JD8ARQ->( FieldPut( i, JD8->( FieldGet( i ))))
		next i
		JD8ARQ->( MsUnlock() )
		ACM020GrvM( "JD8" )
		
		JD8->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	JDC->( dbSeek( xFilial( "JDC" ) + TRBALU->JBE_NUMRA ) )
	while JDC->( !eof() ) .and. JDC->( JDC_FILIAL+JDC_NUMRA ) == xFilial("JDC")+TRBALU->JBE_NUMRA
		
		JDB->( dbSeek( xFilial("JDB")+JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID) ) )
		
		RecLock( "JDBARQ", .T. )
		for i := 1 to JDBARQ->( FCount() )
			JDBARQ->( FieldPut( i, JDB->( FieldGet( i ))))
		next i
		JDBARQ->( MsUnlock() )
		ACM020GrvM( "JDB" )
		
		cChave1 := JDC->( JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID )
		
		while JDC->( !eof() ) .and. JDC->( JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ) == cChave1
			RecLock( "JDCARQ", .T. )
			for i := 1 to JDCARQ->( FCount() )
				JDCARQ->( FieldPut( i, JDC->( FieldGet( i ))))
			next i
			JDCARQ->( MsUnlock() )
			ACM020GrvM( "JDC" )
			
			JDC->( dbSkip() )
		end
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	SA1->( dbSeek( xFilial( "SA1" ) + TRBALU->JBE_NUMRA ) )
	while SA1->( !eof() ) .and. SA1->( A1_FILIAL+A1_NUMRA ) == xFilial("SA1")+TRBALU->JBE_NUMRA
		
		RecLock( "SA1ARQ", .T. )
		for i := 1 to SA1ARQ->( FCount() )
			SA1ARQ->( FieldPut( i, SA1->( FieldGet( i ))))
		next i
		SA1ARQ->( MsUnlock() )
		ACM020GrvM( "SA1" )
		
		SA1->( dbSkip() )
	end
	
	IncProc( STR0028+Alltrim(TRBALU->JBE_NUMRA) ) //"Exportando dados do aluno "
	
	SE1->( dbSeek( xFilial( "SE1" ) + TRBALU->JBE_NUMRA ) )
	while SE1->( !eof() ) .and. SE1->( E1_FILIAL+E1_NUMRA ) == xFilial("SE1")+TRBALU->JBE_NUMRA
		
		RecLock( "SE1ARQ", .T. )
		for i := 1 to SE1ARQ->( FCount() )
			SE1ARQ->( FieldPut( i, SE1->( FieldGet( i ))))
		next i
		SE1ARQ->( MsUnlock() )
		ACM020GrvM( "SE1" )
		
		SE5->( dbSeek( xFilial("SE5")+SE1->( E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) ) )
		while SE5->( !eof() ) .and. SE5->( E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO ) == xFilial("SE5")+SE1->( E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO )
			if ( SE5->E5_RECPAG$"R" ) == ( !SE5->E5_TIPODOC$"ES/DB" )
				RecLock( "SE5ARQ", .T. )
				for i := 1 to SE5ARQ->( FCount() )
					SE5ARQ->( FieldPut( i, SE5->( FieldGet( i ))))
				next i
				SE5ARQ->( MsUnlock() )
				ACM020GrvM( "SE5" )
			endif
			SE5->( dbSkip() )
		end
		
		SEA->( dbSeek( xFilial("SEA")+SE1->( E1_NUMBOR+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) ) )
		while SEA->( !eof() ) .and. SEA->( EA_FILIAL+EA_NUMBOR+EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO ) == xFilial("SEA")+SE1->( E1_NUMBOR+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO )
			if SEA->EA_CART == "R"
				RecLock( "SEAARQ", .T. )
				for i := 1 to SEAARQ->( FCount() )
					SEAARQ->( FieldPut( i, SEA->( FieldGet( i ))))
				next i
				SEAARQ->( MsUnlock() )
				ACM020GrvM( "SEA" )
			endif
			SEA->( dbSkip() )
		end
		
		SE1->( dbSkip() )
	end
	
	TRBALU->( dbSkip() )
end

IncProc( STR0029 ) //"Exportando as configurações de requerimentos utilizados"

for j := 1 to len( aRequer )
	JBF->( dbSeek( xFilial("JBF")+aRequer[j,1]+aRequer[j,2] ) )
	RecLock( "JBFARQ", .T. )
	for i := 1 to JBFARQ->( FCount() )
		JBFARQ->( FieldPut( i, JBF->( FieldGet( i ))))
	next i
	JBFARQ->( MsUnlock() )
	ACM020GrvM( "JBF" )
	
	JBG->( dbSeek( xFilial("JBG")+JBF->( JBF_COD+JBF_VERSAO ) ) )
	while JBG->( !eof() ) .and. JBG->( JBG_FILIAL+JBG_COD+JBG_VERSAO ) == xFilial("JBG")+JBF->( JBF_COD+JBF_VERSAO )
		RecLock( "JBGARQ", .T. )
		for i := 1 to JBGARQ->( FCount() )
			JBGARQ->( FieldPut( i, JBG->( FieldGet( i ))))
		next i
		JBGARQ->( MsUnlock() )
		ACM020GrvM( "JBG" )
		
		JBG->( dbSkip() )
	end
	
	JC3->( dbSeek( xFilial("JC3")+JBF->( JBF_COD+JBF_VERSAO ) ) )
	while JC3->( !eof() ) .and. JC3->( JC3_FILIAL+JC3_COD+JC3_VERSAO ) == xFilial("JC3")+JBF->( JBF_COD+JBF_VERSAO )
		RecLock( "JC3ARQ", .T. )
		for i := 1 to JC3ARQ->( FCount() )
			JC3ARQ->( FieldPut( i, JC3->( FieldGet( i ))))
		next i
		JC3ARQ->( MsUnlock() )
		ACM020GrvM( "JC3" )
		
		JC3->( dbSkip() )
	end
	
	JD5->( dbSeek( xFilial("JD5")+JBF->( JBF_COD+JBF_VERSAO ) ) )
	while JD5->( !eof() ) .and. JD5->( JD5_FILIAL+JD5_COD+JD5_VERSAO ) == xFilial("JD5")+JBF->( JBF_COD+JBF_VERSAO )
		RecLock( "JD5ARQ", .T. )
		for i := 1 to JD5ARQ->( FCount() )
			JD5ARQ->( FieldPut( i, JD5->( FieldGet( i ))))
		next i
		JD5ARQ->( MsUnlock() )
		ACM020GrvM( "JD5" )
		
		JD5->( dbSkip() )
	end
	
next j

IncProc( STR0030 ) //"Exportando os tipos de bolsas utilizados"

for j := 1 to len( aBolsa )
	
	JC4->( dbSeek( xFilial("JC4")+aBolsa[j] ) )
	RecLock( "JC4ARQ", .T. )
	for i := 1 to JC4ARQ->( FCount() )
		JC4ARQ->( FieldPut( i, JC4->( FieldGet( i ))))
	next i
	JC4ARQ->( MsUnlock() )
	ACM020GrvM( "JC4" )
	
	JDD->( dbSeek( xFilial("JDD")+JC4->JC4_COD ) )
	while JDD->( !eof() ) .and. JDD->( JDD_FILIAL+JDD_COD ) == xFilial("JDD")+JC4->JC4_COD
		RecLock( "JDDARQ", .T. )
		for i := 1 to JDDARQ->( FCount() )
			JDDARQ->( FieldPut( i, JDD->( FieldGet( i ))))
		next i
		JDDARQ->( MsUnlock() )
		ACM020GrvM( "JDD" )
		
		JDD->( dbSkip() )
	end
	
next j

IncProc( STR0031 ) //"Exportando departamentos utilizados"

for j := 1 to len( aDepto )
	
	JBJ->( dbSeek( xFilial("JBJ")+aDepto[j] ) )
	RecLock( "JBJARQ", .T. )
	for i := 1 to JBJARQ->( FCount() )
		JBJARQ->( FieldPut( i, JBJ->( FieldGet( i ))))
	next i
	JBJARQ->( MsUnlock() )
	ACM020GrvM( "JBJ" )
	
next j

IncProc( STR0032 ) //"Exportando cursos vigentes utilizados"

for j := 1 to len( aCurVig )
	
	JAH->( dbSeek( xFilial("JAH")+aCurVig[j] ) )
	RecLock( "JAHARQ", .T. )
	for i := 1 to JAHARQ->( FCount() )
		JAHARQ->( FieldPut( i, JAH->( FieldGet( i ))))
	next i
	JAHARQ->( MsUnlock() )
	ACM020GrvM( "JAH" )
	
	JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO ) )
	while JAR->( !eof() ) .and. JAR->( JAR_FILIAL+JAR_CODCUR ) == xFilial("JAR")+JAH->JAH_CODIGO
		RecLock( "JARARQ", .T. )
		for i := 1 to JARARQ->( FCount() )
			JARARQ->( FieldPut( i, JAR->( FieldGet( i ))))
		next i
		JARARQ->( MsUnlock() )
		ACM020GrvM( "JAR" )
		
		if aScan( aEqvCon, JAR->JAR_EQVCON ) == 0
			aAdd( aEqvCon, JAR->JAR_EQVCON )
		endif
		
		if aScan( aCalAca, JAR->JAR_CALACA ) == 0
			aAdd( aCalAca, JAR->JAR_CALACA )
		endif
		
		JAR->( dbSkip() )
	end
	
	JAS->( dbSeek( xFilial("JAS")+JAH->JAH_CODIGO ) )
	while JAS->( !eof() ) .and. JAS->( JAS_FILIAL+JAS_CODCUR ) == xFilial("JAS")+JAH->JAH_CODIGO
		RecLock( "JASARQ", .T. )
		for i := 1 to JASARQ->( FCount() )
			JASARQ->( FieldPut( i, JAS->( FieldGet( i ))))
		next i
		JASARQ->( MsUnlock() )
		ACM020GrvM( "JAS" )
		
		JAS->( dbSkip() )
	end
	
	JAT->( dbSeek( xFilial("JAT")+JAH->JAH_CODIGO ) )
	while JAT->( !eof() ) .and. JAT->( JAT_FILIAL+JAT_CODCUR ) == xFilial("JAT")+JAH->JAH_CODIGO
		RecLock( "JATARQ", .T. )
		for i := 1 to JATARQ->( FCount() )
			JATARQ->( FieldPut( i, JAT->( FieldGet( i ))))
		next i
		JATARQ->( MsUnlock() )
		ACM020GrvM( "JAT" )
		
		JAT->( dbSkip() )
	end
	
	JAU->( dbSeek( xFilial("JAU")+JAH->JAH_CODIGO ) )
	while JAU->( !eof() ) .and. JAU->( JAU_FILIAL+JAU_CODCUR ) == xFilial("JAU")+JAH->JAH_CODIGO
		RecLock( "JAUARQ", .T. )
		for i := 1 to JAUARQ->( FCount() )
			JAUARQ->( FieldPut( i, JAU->( FieldGet( i ))))
		next i
		JAUARQ->( MsUnlock() )
		ACM020GrvM( "JAU" )
		
		JAU->( dbSkip() )
	end
	
	JAJ->( dbSeek( xFilial("JAJ")+JAH->JAH_CODIGO ) )
	while JAJ->( !eof() ) .and. JAJ->( JAJ_FILIAL+JAJ_CODCUR ) == xFilial("JAJ")+JAH->JAH_CODIGO
		RecLock( "JAJARQ", .T. )
		for i := 1 to JAJARQ->( FCount() )
			JAJARQ->( FieldPut( i, JAJ->( FieldGet( i ))))
		next i
		JAJARQ->( MsUnlock() )
		ACM020GrvM( "JAJ" )
		
		JAJ->( dbSkip() )
	end
	
	JBK->( dbSeek( xFilial("JBK")+JAH->JAH_CODIGO ) )
	while JBK->( !eof() ) .and. JBK->( JBK_FILIAL+JBK_CODCUR ) == xFilial("JBK")+JAH->JAH_CODIGO
		RecLock( "JBKARQ", .T. )
		for i := 1 to JBKARQ->( FCount() )
			JBKARQ->( FieldPut( i, JBK->( FieldGet( i ))))
		next i
		JBKARQ->( MsUnlock() )
		ACM020GrvM( "JBK" )
		
		JBK->( dbSkip() )
	end
	
	JB1->( dbSeek( xFilial("JB1")+JAH->JAH_CODIGO ) )
	while JB1->( !eof() ) .and. JB1->( JB1_FILIAL+JB1_CODCUR ) == xFilial("JB1")+JAH->JAH_CODIGO
		RecLock( "JB1ARQ", .T. )
		for i := 1 to JB1ARQ->( FCount() )
			JB1ARQ->( FieldPut( i, JB1->( FieldGet( i ))))
		next i
		JB1ARQ->( MsUnlock() )
		ACM020GrvM( "JB1" )
		
		if aScan( aDiscip, JB1->JB1_CODDIS ) == 0
			aAdd( aDiscip, JB1->JB1_CODDIS )
		endif
		
		if aScan( aDiscip, JB1->JB1_CODCOR ) == 0
			aAdd( aDiscip, JB1->JB1_CODCOR )
		endif
		
		JB1->( dbSkip() )
	end
	
	JB5->( dbSeek( xFilial("JB5")+JAH->JAH_CODIGO ) )
	while JB5->( !eof() ) .and. JB5->( JB5_FILIAL+JB5_CODCUR ) == xFilial("JB5")+JAH->JAH_CODIGO
		RecLock( "JB5ARQ", .T. )
		for i := 1 to JB5ARQ->( FCount() )
			JB5ARQ->( FieldPut( i, JB5->( FieldGet( i ))))
		next i
		JB5ARQ->( MsUnlock() )
		ACM020GrvM( "JB5" )
		
		if aScan( aCalFin, JB5->JB5_CODFIN ) == 0
			aAdd( aCalFin, JB5->JB5_CODFIN )
		endif
		
		JB5->( dbSkip() )
	end
	
	JBL->( dbSeek( xFilial("JBL")+JAH->JAH_CODIGO ) )
	while JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR ) == xFilial("JBL")+JAH->JAH_CODIGO
		RecLock( "JBLARQ", .T. )
		for i := 1 to JBLARQ->( FCount() )
			JBLARQ->( FieldPut( i, JBL->( FieldGet( i ))))
		next i
		JBLARQ->( MsUnlock() )
		ACM020GrvM( "JBL" )
		
		if aScan( aLocais, JBL->JBL_CODLOC ) == 0
			aAdd( aLocais, JBL->JBL_CODLOC )
		endif
		
		if aScan( aHorari, JBL->JBL_CODHOR ) == 0
			aAdd( aHorari, JBL->JBL_CODHOR )
		endif
		
		JBL->( dbSkip() )
	end
	
	JBN->( dbSeek( xFilial("JBN")+JAH->JAH_CODIGO ) )
	while JBN->( !eof() ) .and. JBN->( JBN_FILIAL+JBN_CODCUR ) == xFilial("JBN")+JAH->JAH_CODIGO
		RecLock( "JBNARQ", .T. )
		for i := 1 to JBNARQ->( FCount() )
			JBNARQ->( FieldPut( i, JBN->( FieldGet( i ))))
		next i
		JBNARQ->( MsUnlock() )
		ACM020GrvM( "JBN" )
		
		JBN->( dbSkip() )
	end
	
	JBO->( dbSeek( xFilial("JBO")+JAH->JAH_CODIGO ) )
	while JBO->( !eof() ) .and. JBO->( JBO_FILIAL+JBO_CODCUR ) == xFilial("JBO")+JAH->JAH_CODIGO
		RecLock( "JBOARQ", .T. )
		for i := 1 to JBOARQ->( FCount() )
			JBOARQ->( FieldPut( i, JBO->( FieldGet( i ))))
		next i
		JBOARQ->( MsUnlock() )
		ACM020GrvM( "JBO" )
		
		if aScan( aLocais, JBO->JBO_CODLOC ) == 0
			aAdd( aLocais, JBO->JBO_CODLOC )
		endif
		
		JBO->( dbSkip() )
	end
	
	JBQ->( dbSeek( xFilial("JBQ")+JAH->JAH_CODIGO ) )
	while JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR ) == xFilial("JBQ")+JAH->JAH_CODIGO
		RecLock( "JBQARQ", .T. )
		for i := 1 to JBQARQ->( FCount() )
			JBQARQ->( FieldPut( i, JBQ->( FieldGet( i ))))
		next i
		JBQARQ->( MsUnlock() )
		ACM020GrvM( "JBQ" )
		
		JBQ->( dbSkip() )
	end
	
	JD2->( dbSeek( xFilial("JD2")+JAH->JAH_CODIGO ) )
	while JD2->( !eof() ) .and. JD2->( JD2_FILIAL+JD2_CODCUR ) == xFilial("JD2")+JAH->JAH_CODIGO
		RecLock( "JD2ARQ", .T. )
		for i := 1 to JD2ARQ->( FCount() )
			JD2ARQ->( FieldPut( i, JD2->( FieldGet( i ))))
		next i
		JD2ARQ->( MsUnlock() )
		ACM020GrvM( "JD2" )
		
		JD2->( dbSkip() )
	end
	
	JD9->( dbSeek( xFilial("JD9")+JAH->JAH_CODIGO ) )
	while JD9->( !eof() ) .and. JD9->( JD9_FILIAL+JD9_CODCUR ) == xFilial("JD9")+JAH->JAH_CODIGO
		RecLock( "JD9ARQ", .T. )
		for i := 1 to JD9ARQ->( FCount() )
			JD9ARQ->( FieldPut( i, JD9->( FieldGet( i ))))
		next i
		JD9ARQ->( MsUnlock() )
		ACM020GrvM( "JD9" )
		
		JD9->( dbSkip() )
	end
	
	JDA->( dbSeek( xFilial("JDA")+JAH->JAH_CODIGO ) )
	while JDA->( !eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR ) == xFilial("JDA")+JAH->JAH_CODIGO
		RecLock( "JDAARQ", .T. )
		for i := 1 to JDAARQ->( FCount() )
			JDAARQ->( FieldPut( i, JDA->( FieldGet( i ))))
		next i
		JDAARQ->( MsUnlock() )
		ACM020GrvM( "JDA" )
		
		JDA->( dbSkip() )
	end
	
	if aScan( aCurPad, {|x| x[1]+x[2] == JAH->( JAH_CURSO+JAH_VERSAO )} ) == 0
		aAdd( aCurPad, { JAH->JAH_CURSO, JAH->JAH_VERSAO } )
	endif
	
	if aScan( aGrpDoc, JAH->JAH_GRPDOC ) == 0
		aAdd( aGrpDoc, JAH->JAH_GRPDOC )
	endif
	
	if aScan( aLocais, JAH->JAH_UNIDAD ) == 0
		aAdd( aLocais, JAH->JAH_UNIDAD )
	endif
	
next j

IncProc( STR0033 ) //"Exportando calendários financeiros utilizados"

for j := 1 to len( aCalFin )
	
	JCB->( dbSeek( xFilial("JCB")+aCalFin[j] ) )
	RecLock( "JCBARQ", .T. )
	for i := 1 to JCBARQ->( FCount() )
		JCBARQ->( FieldPut( i, JCB->( FieldGet( i ))))
	next i
	JCBARQ->( MsUnlock() )
	ACM020GrvM( "JCB" )
	
	JCC->( dbSeek( xFilial("JCC")+JCB->JCB_CODFIN ) )
	while JCC->( !eof() ) .and. JCC->( JCC_FILIAL+JCC_CODFIN ) == xFilial("JCC")+JCB->JCB_CODFIN
		RecLock( "JCCARQ", .T. )
		for i := 1 to JCCARQ->( FCount() )
			JCCARQ->( FieldPut( i, JCC->( FieldGet( i ))))
		next i
		JCCARQ->( MsUnlock() )
		ACM020GrvM( "JCC" )
		
		JCC->( dbSkip() )
	end
	
next j

IncProc( STR0034 ) //"Exportando equivalências de conceitos utilizadas"

for j := 1 to len( aEqvCon )
	
	JDE->( dbSeek( xFilial("JCB")+aEqvCon[j] ) )
	RecLock( "JDEARQ", .T. )
	for i := 1 to JDEARQ->( FCount() )
		JDEARQ->( FieldPut( i, JDE->( FieldGet( i ))))
	next i
	JDEARQ->( MsUnlock() )
	ACM020GrvM( "JDE" )
	
	JDF->( dbSeek( xFilial("JDF")+JDE->JDE_CODIGO ) )
	while JDF->( !eof() ) .and. JDF->( JDF_FILIAL+JDF_CODIGO ) == xFilial("JDF")+JDE->JDE_CODIGO
		RecLock( "JDFARQ", .T. )
		for i := 1 to JDFARQ->( FCount() )
			JDFARQ->( FieldPut( i, JDF->( FieldGet( i ))))
		next i
		JDFARQ->( MsUnlock() )
		ACM020GrvM( "JDF" )
		
		JDF->( dbSkip() )
	end
	
next j

IncProc( STR0035 ) //"Exportando calendários acadêmicos utilizadas"

for j := 1 to len( aCalAca )
	
	JBV->( dbSeek( xFilial("JBV")+aCalAca[j] ) )
	RecLock( "JBVARQ", .T. )
	for i := 1 to JBVARQ->( FCount() )
		JBVARQ->( FieldPut( i, JBV->( FieldGet( i ))))
	next i
	JBVARQ->( MsUnlock() )
	ACM020GrvM( "JBV" )
	
next j

IncProc( STR0036 ) //"Exportando cadastros de horários utilizados"

for j := 1 to len( aHorari )
	
	JBC->( dbSeek( xFilial("JBC")+aHorari[j] ) )
	RecLock( "JBCARQ", .T. )
	for i := 1 to JBCARQ->( FCount() )
		JBCARQ->( FieldPut( i, JBC->( FieldGet( i ))))
	next i
	JBCARQ->( MsUnlock() )
	ACM020GrvM( "JBC" )
	
	JBD->( dbSeek( xFilial("JBD")+JBC->JBC_CODIGO ) )
	while JBD->( !eof() ) .and. JBD->( JBD_FILIAL+JBD_CODIGO ) == xFilial("JBD")+JBC->JBC_CODIGO
		RecLock( "JBDARQ", .T. )
		for i := 1 to JBDARQ->( FCount() )
			JBDARQ->( FieldPut( i, JBD->( FieldGet( i ))))
		next i
		JBDARQ->( MsUnlock() )
		ACM020GrvM( "JBD" )
		
		JBD->( dbSkip() )
	end
	
next j

IncProc( STR0037 ) //"Exportando grupos de documentos utilizados"

for j := 1 to len( aGrpDoc )
	
	JAK->( dbSeek( xFilial("JAK")+aGrpDoc[j] ) )
	RecLock( "JAKARQ", .T. )
	for i := 1 to JAKARQ->( FCount() )
		JAKARQ->( FieldPut( i, JAK->( FieldGet( i ))))
	next i
	JAKARQ->( MsUnlock() )
	ACM020GrvM( "JAK" )
	
next j

IncProc( STR0038 ) //"Exportando locais utilizados"

for j := 1 to len( aLocais )
	
	JA3->( dbSeek( xFilial("JA3")+aLocais[j] ) )
	RecLock( "JA3ARQ", .T. )
	for i := 1 to JA3ARQ->( FCount() )
		JA3ARQ->( FieldPut( i, JA3->( FieldGet( i ))))
	next i
	JA3ARQ->( MsUnlock() )
	ACM020GrvM( "JA3" )
	
	JA4->( dbSeek( xFilial("JA4")+JA3->( JA3_CODLOC ) ) )
	while JA4->( !eof() ) .and. JA4->( JA4_FILIAL+JA4_CODLOC ) == xFilial("JA4")+JA3->( JA3_CODLOC )
		RecLock( "JA4ARQ", .T. )
		for i := 1 to JA4ARQ->( FCount() )
			JA4ARQ->( FieldPut( i, JA4->( FieldGet( i ))))
		next i
		JA4ARQ->( MsUnlock() )
		ACM020GrvM( "JA4" )
		
		JA4->( dbSkip() )
	end
	
	JA5->( dbSeek( xFilial("JA5")+JA3->( JA3_CODLOC ) ) )
	while JA5->( !eof() ) .and. JA5->( JA5_FILIAL+JA5_CODLOC ) == xFilial("JA5")+JA3->( JA3_CODLOC )
		RecLock( "JA5ARQ", .T. )
		for i := 1 to JA5ARQ->( FCount() )
			JA5ARQ->( FieldPut( i, JA5->( FieldGet( i ))))
		next i
		JA5ARQ->( MsUnlock() )
		ACM020GrvM( "JA5" )
		
		JA5->( dbSkip() )
	end
	
next j

IncProc( STR0039 ) //"Exportando os cursos padrão utilizados"

for j := 1 to len( aCurPad )
	JAF->( dbSeek( xFilial("JAF")+aCurPad[j,1]+aCurPad[j,2] ) )
	RecLock( "JAFARQ", .T. )
	for i := 1 to JAFARQ->( FCount() )
		JAFARQ->( FieldPut( i, JAF->( FieldGet( i ))))
	next i
	JAFARQ->( MsUnlock() )
	ACM020GrvM( "JAF" )
	
	JAW->( dbSeek( xFilial("JAW")+JAF->( JAF_COD+JAF_VERSAO ) ) )
	while JAW->( !eof() ) .and. JAW->( JAW_FILIAL+JAW_CURSO+JAW_VERSAO ) == xFilial("JAW")+JAF->( JAF_COD+JAF_VERSAO )
		RecLock( "JAWARQ", .T. )
		for i := 1 to JAWARQ->( FCount() )
			JAWARQ->( FieldPut( i, JAW->( FieldGet( i ))))
		next i
		JAWARQ->( MsUnlock() )
		ACM020GrvM( "JAW" )
		
		JAW->( dbSkip() )
	end
	
	JAY->( dbSeek( xFilial("JAY")+JAF->( JAF_COD+JAF_VERSAO ) ) )
	while JAY->( !eof() ) .and. JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO ) == xFilial("JAY")+JAF->( JAF_COD+JAF_VERSAO )
		RecLock( "JAYARQ", .T. )
		for i := 1 to JAYARQ->( FCount() )
			JAYARQ->( FieldPut( i, JAY->( FieldGet( i ))))
		next i
		JAYARQ->( MsUnlock() )
		ACM020GrvM( "JAY" )
		
		if aScan( aDiscip, JAY->JAY_CODDIS ) == 0
			aAdd( aDiscip, JAY->JAY_CODDIS )
		endif
		
		JAY->( dbSkip() )
	end
	
	JAZ->( dbSeek( xFilial("JAZ")+JAF->( JAF_COD+JAF_VERSAO ) ) )
	while JAZ->( !eof() ) .and. JAZ->( JAZ_FILIAL+JAZ_CURSO+JAZ_VERSAO ) == xFilial("JAZ")+JAF->( JAF_COD+JAF_VERSAO )
		RecLock( "JAZARQ", .T. )
		for i := 1 to JAZARQ->( FCount() )
			JAZARQ->( FieldPut( i, JAZ->( FieldGet( i ))))
		next i
		JAZARQ->( MsUnlock() )
		ACM020GrvM( "JAZ" )
		
		JAZ->( dbSkip() )
	end
	
	JB3->( dbSeek( xFilial("JB3")+JAF->( JAF_COD+JAF_VERSAO ) ) )
	while JB3->( !eof() ) .and. JB3->( JB3_FILIAL+JB3_CURSO+JB3_VERSAO ) == xFilial("JB3")+JAF->( JAF_COD+JAF_VERSAO )
		RecLock( "JB3ARQ", .T. )
		for i := 1 to JB3ARQ->( FCount() )
			JB3ARQ->( FieldPut( i, JB3->( FieldGet( i ))))
		next i
		JB3ARQ->( MsUnlock() )
		ACM020GrvM( "JB3" )
		
		JB3->( dbSkip() )
	end
	
	// So vai exportar a JBT se for a primeira ocorrencia do curso padrao na aCurPad
	if aScan( aCurPad, {|x| x[1] == JAF->JAF_COD } ) == j
		JBT->( dbSeek( xFilial("JBT")+JAF->JAF_COD ) )
		while JBT->( !eof() ) .and. JBT->( JBT_FILIAL+JBT_CODCUR ) == xFilial("JBT")+JAF->JAF_COD
			RecLock( "JBTARQ", .T. )
			for i := 1 to JBTARQ->( FCount() )
				JBTARQ->( FieldPut( i, JBT->( FieldGet( i ))))
			next i
			JBTARQ->( MsUnlock() )
			ACM020GrvM( "JBT" )
			
			JBT->( dbSkip() )
		end
	endif
	
	JBZ->( dbSeek( xFilial("JBZ")+JAF->( JAF_COD+JAF_VERSAO ) ) )
	while JBZ->( !eof() ) .and. JBZ->( JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO ) == xFilial("JBZ")+JAF->( JAF_COD+JAF_VERSAO )
		RecLock( "JBZARQ", .T. )
		for i := 1 to JBZARQ->( FCount() )
			JBZARQ->( FieldPut( i, JBZ->( FieldGet( i ))))
		next i
		JBZARQ->( MsUnlock() )
		ACM020GrvM( "JBZ" )
		
		JBZ->( dbSkip() )
	end
	
	if aScan( aAreas, JAF->JAF_AREA ) == 0
		aAdd( aAreas, JAF->JAF_AREA )
	endif
	
next j

IncProc( STR0040 ) //"Exportando disciplinas utilizadas"

for j := 1 to len( aDiscip )
	
	JAE->( dbSeek( xFilial("JAE")+aDiscip[j] ) )
	RecLock( "JAEARQ", .T. )
	for i := 1 to JAEARQ->( FCount() )
		JAEARQ->( FieldPut( i, JAE->( FieldGet( i ))))
	next i
	JAEARQ->( MsUnlock() )
	ACM020GrvM( "JAE" )
	
	JC8->( dbSetOrder( 1 ) )
	JC8->( dbSeek( xFilial("JC8")+JAE->JAE_CODIGO ) )
	while JC8->( !eof() ) .and. JC8->( JC8_FILIAL+JC8_DISC1 ) == xFilial("JC8")+JAE->JAE_CODIGO
		RecLock( "JC8ARQ", .T. )
		for i := 1 to JC8ARQ->( FCount() )
			JC8ARQ->( FieldPut( i, JC8->( FieldGet( i ))))
		next i
		JC8ARQ->( MsUnlock() )
		ACM020GrvM( "JC8" )
		
		if aScan( aEquiva, JC8->JC8_DISC2 ) == 0 .and. aScan( aDiscip, JC8->JC8_DISC2 ) == 0
			aAdd( aEquiva, JC8->JC8_DISC2 )
		endif
		
		JC8->( dbSkip() )
	end
	
	JC8->( dbSetOrder( 2 ) )
	JC8->( dbSeek( xFilial("JC8")+JAE->JAE_CODIGO ) )
	while JC8->( !eof() ) .and. JC8->( JC8_FILIAL+JC8_DISC2 ) == xFilial("JC8")+JAE->JAE_CODIGO
		RecLock( "JC8ARQ", .T. )
		for i := 1 to JC8ARQ->( FCount() )
			JC8ARQ->( FieldPut( i, JC8->( FieldGet( i ))))
		next i
		JC8ARQ->( MsUnlock() )
		ACM020GrvM( "JC8" )
		
		if aScan( aEquiva, JC8->JC8_DISC1 ) == 0 .and. aScan( aDiscip, JC8->JC8_DISC1 ) == 0
			aAdd( aEquiva, JC8->JC8_DISC1 )
		endif
		
		JC8->( dbSkip() )
	end
	
next j

for j := 1 to len( aEquiva )
	
	JAE->( dbSeek( xFilial("JAE")+aEquiva[j] ) )
	RecLock( "JAEARQ", .T. )
	for i := 1 to JAEARQ->( FCount() )
		JAEARQ->( FieldPut( i, JAE->( FieldGet( i ))))
	next i
	JAEARQ->( MsUnlock() )
	ACM020GrvM( "JAE" )
	
next j

IncProc( STR0041 ) //"Exportando áreas de ensino utilizadas"

for j := 1 to len( aAreas )
	
	JAG->( dbSeek( xFilial("JAG")+aAreas[j] ) )
	RecLock( "JAGARQ", .T. )
	for i := 1 to JAGARQ->( FCount() )
		JAGARQ->( FieldPut( i, JAG->( FieldGet( i ))))
	next i
	JAGARQ->( MsUnlock() )
	ACM020GrvM( "JAG" )
	
next j

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha os arquivos exportados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for i := 1 to len( aTables )
	dbSelectArea( aTables[i]+"ARQ" )
	dbCloseArea()
next i

Aviso( STR0042, STR0043, {"Ok"} ) //"Sucesso"###"Exportação realizada com sucesso."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM020GrvMºAutor  ³Rafael Rodrigues    º Data ³  30/Mai/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe campos tipo memo na tabela desejada, e   º±±
±±º          ³alimenta o SYP para exportacao dos memos referentes ao      º±±
±±º          ³registro corrente daquela tabela.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAM020                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM020GrvM( cAlias )
Local cChave
Local i
Local j := aScan( aMemos, {|x| Upper( Alltrim( x[1] ) ) == Upper( Alltrim( cAlias ) )} )

if j > 0
	while Upper( Alltrim( aMemos[j,1] ) ) == Upper( Alltrim( cAlias ) )
		cChave := &( Alltrim( cAlias ) + "->" + aMemos[j,2] )
		if !Empty( cChave )
			SYP->( dbSeek( xFilial("SYP")+cChave ) )
			while SYP->( !eof() ) .and. SYP->( YP_FILIAL+YP_CHAVE ) == xFilial("SYP")+cChave
				RecLock( "SYPARQ", .T. )
				for i := 1 to SYPARQ->( FCount() )
					SYPARQ->( FieldPut( i, SYP->( FieldGet( i ))))
				next i
				
				SYP->( dbSkip() )
			end
		endif
		
		j++
		if j > len( aMemos )
			exit
		endif
	end
endif

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM020Del ºAutor  ³Rafael Rodrigues    º Data ³  23/Jun/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina da base os dados ja exportados.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM020Del( cPath )
Local i, j
Local lGetMemos	:= Empty( aMemos )
Local aTables	:= {}
Local aNotas	:= {}
Local aFaltas	:= {}
Local aAtivid	:= {}
Local aCurVig	:= {}

aAdd( aTables, "JA2" )
aAdd( aTables, "JAH" )
aAdd( aTables, "JAJ" )
aAdd( aTables, "JAR" )
aAdd( aTables, "JAS" )
aAdd( aTables, "JAT" )
aAdd( aTables, "JAU" )
aAdd( aTables, "JB1" )
aAdd( aTables, "JB5" )
aAdd( aTables, "JBE" )
aAdd( aTables, "JBH" )
aAdd( aTables, "JBI" )
aAdd( aTables, "JBK" )
aAdd( aTables, "JBL" )
aAdd( aTables, "JBN" )
aAdd( aTables, "JBO" )
aAdd( aTables, "JBQ" )
aAdd( aTables, "JBR" )
aAdd( aTables, "JBS" )
aAdd( aTables, "JBU" )
aAdd( aTables, "JC1" )
aAdd( aTables, "JC5" )
aAdd( aTables, "JC6" )
aAdd( aTables, "JC7" )
aAdd( aTables, "JC9" )
aAdd( aTables, "JCG" )
aAdd( aTables, "JCH" )
aAdd( aTables, "JCM" )
aAdd( aTables, "JCO" )
aAdd( aTables, "JCS" )
aAdd( aTables, "JCT" )
aAdd( aTables, "JD1" )
aAdd( aTables, "JD2" )
aAdd( aTables, "JD6" )
aAdd( aTables, "JD7" )
aAdd( aTables, "JD8" )
aAdd( aTables, "JD9" )
aAdd( aTables, "JDA" )
aAdd( aTables, "JDB" )
aAdd( aTables, "JDC" )
aAdd( aTables, "SA1" )
aAdd( aTables, "SE1" )
aAdd( aTables, "SE5" )
aAdd( aTables, "SEA" )
aAdd( aTables, "SYP" )

dbSelectArea( "TRBALU" )
count to i

ProcRegua( len( aTables ) + ( i * 17) + 13 )

SX3->( dbSetOrder( 1 ) )

for i := 1 to len( aTables )
	if Select(aTables[i]) == 0
		ChkFile(aTables[i], .F.)
	endif
	
	if lGetMemos
		SX3->( dbSeek( aTables[i] ) )
		while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == aTables[i]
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
				
				if !Empty( cCampo ) .and. aScan( aMemos, {|x| x[2] == cCampo } ) == 0
					aAdd( aMemos, { aTables[i], cCampo } )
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
JBH->( dbSetOrder( 5 ) )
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
SA1->( dbSetOrder( 7 ) )
SE1->( dbSetOrder(18 ) )
SE5->( dbSetOrder( 7 ) )
SEA->( dbSetOrder( 1 ) )
SYP->( dbSetOrder( 1 ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui os dados relacionados aos alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBALU->( dbGoTop() )
while TRBALU->( !eof() )
	
	if aScan( aCurVig, TRBALU->JBE_CODCUR ) == 0
		aAdd( aCurVig, TRBALU->JBE_CODCUR )
	endif
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while SE1->( dbSeek( xFilial( "SE1" ) + TRBALU->JBE_NUMRA ) )
		
		SEA->( dbSeek( xFilial("SEA")+SE1->( E1_NUMBOR+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) ) )
		while SEA->( !eof() ) .and. SEA->( EA_FILIAL+EA_NUMBOR+EA_PREFIXO+EA_NUMERO+EA_PARCELA+EA_TIPO ) == xFilial("SEA")+SE1->( E1_NUMBOR+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO )
			if SEA->EA_CART == "R"
				ACM020DelM( "SEA" )
				
				RecLock( "SEA", .F. )
				SEA->( dbDelete() )
				SEA->( MsUnlock() )
			endif
			SEA->( dbSkip() )
		end
		
		SE5->( dbSeek( xFilial("SE5")+SE1->( E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) ) )
		while SE5->( !eof() ) .and. SE5->( E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO ) == xFilial("SE5")+SE1->( E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO )
			if ( SE5->E5_RECPAG$"R" ) == ( !SE5->E5_TIPODOC$"ES/DB" )
				ACM020DelM( "SE5" )
				
				RecLock( "SE5", .F. )
				SE5->( dbDelete() )
				SE5->( MsUnlock() )
			endif
			SE5->( dbSkip() )
		end
		
		ACM020DelM( "SE1" )
		
		RecLock( "SE1", .F. )
		SE1->( dbDelete() )
		SE1->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while SA1->( dbSeek( xFilial( "SA1" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "SA1" )
		
		RecLock( "SA1", .F. )
		SA1->( dbDelete() )
		SA1->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JDC->( dbSeek( xFilial( "JDC" ) + TRBALU->JBE_NUMRA ) )
		
		if aScan( aAtivid, JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID) ) == 0
			aAdd( aAtivid, JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID) )
		endif
		
		ACM020DelM( "JDC" )
		
		RecLock( "JDC", .F. )
		JDC->( dbDelete() )
		JDC->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JD8->( dbSeek( xFilial( "JD8" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JD8" )
		
		RecLock( "JD8", .F. )
		JD8->( dbDelete() )
		JD8->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JCO->( dbSeek( xFilial( "JCO" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JCO" )
		
		RecLock( "JCO", .F. )
		JCO->( dbDelete() )
		JCO->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JCM->( dbSeek( xFilial( "JCM" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JCM" )
		
		RecLock( "JCM", .F. )
		JCM->( dbDelete() )
		JCM->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JCH->( dbSeek( xFilial( "JCH" ) + TRBALU->JBE_NUMRA ) )
		
		if aScan( aFaltas, { |x| x[1] == JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA) } ) == 0
			aAdd( aFaltas, { JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA), JCH->(JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP+JCH_CODAVA) } )
		endif
		
		ACM020DelM( "JCH" )
		
		RecLock( "JCH", .F. )
		JCH->( dbDelete() )
		JCH->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JC7->( dbSeek( xFilial( "JC7" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JC7" )
		
		RecLock( "JC7", .F. )
		JC7->( dbDelete() )
		JC7->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JC6->( dbSeek( xFilial( "JC6" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JC6" )
		
		RecLock( "JC6", .F. )
		JC6->( dbDelete() )
		JC6->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JC5->( dbSeek( xFilial( "JC5" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JC5" )
		
		RecLock( "JC5", .F. )
		JC5->( dbDelete() )
		JC5->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JC1->( dbSeek( xFilial( "JC1" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JC1" )
		
		RecLock( "JC1", .F. )
		JC1->( dbDelete() )
		JC1->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JC9->( dbSeek( xFilial( "JC9" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JC9" )
		
		RecLock( "JC9", .F. )
		JC9->( dbDelete() )
		JC9->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JBU->( dbSeek( xFilial( "JBU" ) + TRBALU->JBE_NUMRA ) )
		
		ACM020DelM( "JBU" )
		
		RecLock( "JBU", .F. )
		JBU->( dbDelete() )
		JBU->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JBS->( dbSeek( xFilial( "JBS" ) + TRBALU->JBE_NUMRA ) )
		
		while JD7->( dbSeek( xFilial("JD7")+JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_MATPRF+TRBALU->JBE_NUMRA) ) )
			ACM020DelM( "JD7" )
			
			RecLock( "JD7", .F. )
			JD7->( dbDelete() )
			JD7->( msUnlock() )
		end
		
		if aScan( aNotas, JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA) ) == 0
			aAdd( aNotas, JBS->(JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA) )
		endif
		
		ACM020DelM( "JBS" )
		
		RecLock( "JBS", .F. )
		JBS->( dbDelete() )
		JBS->( MsUnlock() )
	end
	
	IncProc( STR0044+Alltrim(TRBALU->JBE_NUMRA) ) //"Excluindo dados do aluno "
	
	while JBH->( dbSeek( xFilial( "JBH" ) + TRBALU->JBE_NUMRA ) )
		
		while JBI->( dbSeek( xFilial("JBI")+JBH->JBH_NUM ) )
			
			ACM020DelM( "JBI" )
			
			RecLock( "JBI", .F. )
			JBI->( dbDelete() )
			JBI->( MsUnlock() )
		end
		
		while JCS->( dbSeek( xFilial("JCS")+JBH->JBH_NUM ) )
			ACM020DelM( "JCS" )
			
			RecLock( "JCS", .F. )
			JCS->( dbDelete() )
			JCS->( MsUnlock() )
		end
		
		while JCT->( dbSeek( xFilial("JCT")+JBH->JBH_NUM ) )
			ACM020DelM( "JCT" )
			
			RecLock( "JCT", .F. )
			JCT->( dbDelete() )
			JCT->( MsUnlock() )
		end
		
		while JD1->( dbSeek( xFilial("JD1")+JBH->JBH_NUM ) )
			ACM020DelM( "JD1" )
			
			RecLock( "JD1", .F. )
			JD1->( dbDelete() )
			JD1->( MsUnlock() )
		end
		
		while JD6->( dbSeek( xFilial("JD6")+JBH->JBH_NUM ) )
			ACM020DelM( "JD6" )
			
			RecLock( "JD6", .F. )
			JD6->( dbDelete() )
			JD6->( MsUnlock() )
		end
		
		ACM020DelM( "JBH" )
		
		RecLock( "JBH", .F. )
		JBH->( dbDelete() )
		JBH->( MsUnlock() )
	end
	
	IncProc( STR0045+Alltrim(TRBALU->JBE_NUMRA) ) //"Alterando status do aluno "
	
	JA2->( dbSeek( xFilial( "JA2" ) + TRBALU->JBE_NUMRA ) )
	ACM020DelM( "JA2" )
	
	RecLock( "JA2", .F. )
	JA2->JA2_STATUS := "3"	//Arquivado
	JA2->( MsUnlock() )
	
	TRBALU->( dbSkip() )
end

IncProc( STR0046 ) //"Excluindo os apontamentos de atividades utilizados"

JDC->( dbSetOrder(1) )

for j := 1 to len( aAtivid )
	if JDC->( !dbSeek( xFilial("JDC")+aAtivid[j] ) )
		JDB->( dbSeek( xFilial("JDB")+aAtivid[j] ) )
		
		ACM020DelM( "JDB" )
		
		RecLock( "JDB", .F. )
		JDB->( dbDelete() )
		JDB->( MsUnlock() )
	endif
next j

IncProc( STR0047 ) //"Excluindo os apontamentos de faltas utilizados"

JCH->( dbSetOrder(3) )
for j := 1 to len( aFaltas )
	if JCH->( !dbSeek( xFilial("JCH")+aFaltas[j,2] ) )
		JCG->( dbSeek( xFilial("JCG")+aFaltas[j,1] ) )
		
		ACM020DelM( "JCG" )
		
		RecLock( "JCG", .F. )
		JCG->( dbDelete() )
		JCG->( MsUnlock() )
	endif
next j

IncProc( STR0048 ) //"Excluindo os apontamentos de notas utilizados"

JBS->( dbSetOrder( 1 ) )
for j := 1 to len( aNotas )
	if JBS->( !dbSeek( xFilial("JBS")+aNotas[j] ) )
		JBR->( dbSeek( xFilial("JBR")+aNotas[j] ) )
		
		ACM020DelM( "JBR" )
		
		RecLock( "JBR", .F. )
		JBR->( dbDelete() )
		JBR->( MsUnlock() )
	endif
next j

JC7->( dbSetOrder(2) )

for j := 1 to len( aCurVig )
	
	IncProc( STR0049 ) //"Excluindo cursos vigentes utilizados"
	
	JAH->( dbSeek( xFilial("JAH")+aCurVig[j] ) )

	if JAH->JAH_STATUS <> "1" .and. JC7->( !dbSeek( xFilial("JC7")+JAH->JAH_CODIGO ) )

		while JDA->( dbSeek( xFilial("JDA")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JDA" )

			RecLock( "JDA", .F. )
			JDA->( dbDelete() )
			JDA->( MsUnlock() )
		end

		while JD9->( dbSeek( xFilial("JD9")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JD9" )

			RecLock( "JD9", .F. )
			JD9->( dbDelete() )
			JD9->( MsUnlock() )
		end

		while JBQ->( dbSeek( xFilial("JBQ")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JBQ" )

			RecLock( "JBQ", .F. )
			JBQ->( dbDelete() )
			JBQ->( MsUnlock() )
		end

		while JBO->( dbSeek( xFilial("JBO")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JBO" )

			RecLock( "JBO", .F. )
			JBO->( dbDelete() )
			JBO->( MsUnlock() )
		end
		
		while JBN->( dbSeek( xFilial("JBN")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JBN" )

			RecLock( "JBN", .F. )
			JBN->( dbDelete() )
			JBN->( MsUnlock() )
		end

		while JD2->( dbSeek( xFilial("JD2")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JD2" )

			RecLock( "JD2", .F. )
			JD2->( dbDelete() )
			JD2->( MsUnlock() )
		end

		while JBL->( dbSeek( xFilial("JBL")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JBL" )

			RecLock( "JBL", .F. )
			JBL->( dbDelete() )
			JBL->( MsUnlock() )
		end

		while JB5->( dbSeek( xFilial("JB5")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JB5" )

			RecLock( "JB5", .F. )
			JB5->( dbDelete() )
			JB5->( MsUnlock() )
		end

		while JB1->( dbSeek( xFilial("JB1")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JB1" )

			RecLock( "JB1", .F. )
			JB1->( dbDelete() )
			JB1->( MsUnlock() )
		end

		while JBK->( dbSeek( xFilial("JBK")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JBK" )

			RecLock( "JBK", .F. )
			JBK->( dbDelete() )
			JBK->( MsUnlock() )
		end
		
		while JAJ->( dbSeek( xFilial("JAJ")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JAJ" )

			RecLock( "JAJ", .F. )
			JAJ->( dbDelete() )
			JAJ->( MsUnlock() )
		end

		while JAU->( dbSeek( xFilial("JAU")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JAU" )

			RecLock( "JAU", .F. )
			JAU->( dbDelete() )
			JAU->( MsUnlock() )
		end

		while JAT->( dbSeek( xFilial("JAT")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JAT" )

			RecLock( "JAT", .F. )
			JAT->( dbDelete() )
			JAT->( MsUnlock() )
		end

		while JAS->( dbSeek( xFilial("JAS")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JAS" )

			RecLock( "JAS", .F. )
			JAS->( dbDelete() )
			JAS->( MsUnlock() )
		end
		
		while JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO ) )
			ACM020DelM( "JAR" )

			RecLock( "JAR", .F. )
			JAR->( dbDelete() )
			JAR->( MsUnlock() )
		end
	endif
	
next j

Aviso( STR0042, STR0050, {"Ok"} ) //"Sucesso"###"Exclusão realizada com sucesso."

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM020DelMºAutor  ³Rafael Rodrigues    º Data ³  30/Mai/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina os memos do SYP.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAM020                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM020DelM( cAlias )
Local cChave
Local j := aScan( aMemos, {|x| Upper( Alltrim( x[1] ) ) == Upper( Alltrim( cAlias ) )} )

if j > 0
	while Upper( Alltrim( aMemos[j,1] ) ) == Upper( Alltrim( cAlias ) )
		cChave := &( Alltrim( cAlias ) + "->" + aMemos[j,2] )
		if !Empty( cChave )
			while SYP->( dbSeek( xFilial("SYP")+cChave ) )
				RecLock( "SYP", .F. )
				SYP->( dbDelete() )
				SYP->( msUnlock() )
			end
		endif
		
		j++
		if j > len( aMemos )
			exit
		endif
	end
endif

Return nil
