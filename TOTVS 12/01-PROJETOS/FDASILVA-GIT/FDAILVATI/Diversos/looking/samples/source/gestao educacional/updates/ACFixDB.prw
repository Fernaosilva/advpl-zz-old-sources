#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FixWindow ºAutor  ³Rafael Rodrigues    º Data ³ 09/Fev/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta janela para confirmacao da execucao dos diversos      º±±
±±º          ³Fix.                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FixWindow( nBOPS, bRun, cPerg )
Local cMsg		:= ""
Local lPerg		:= .T.
Local aSays		:= {}
Local aButtons	:= {}
Local nOpc		:= 0

cPerg := if( cPerg # nil, cPerg, "" )

Private oMainWnd

if !OpenSm0()
	Return
endif

aAdd(aSays, "Este programa tem como objetivo ajustar a base de dados afetada pela não-conformidade" )
aAdd(aSays, "registrada no BOPS nº "+Alltrim(Str(nBOPS))+".")
aAdd(aSays, " ")
aAdd(aSays, "O processamento da correçao pode levar alguns minutos.")

if !Empty(cPerg)
	lPerg := .F.
	aAdd(aButtons, { 5, .T., { || lPerg := Pergunte(cPerg,.T.) }})
endif
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte(cPerg,.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch("Ajuste de base de dados", aSays, aButtons)

if nOpc == 1
	Processa( {|| RunFix( nBOPS, bRun ) }, "Ajuste de base de dados" )
endif

Return

//
// RunFIX
//
Static Function RunFix( nBOPS, bRun )
Local aEmpOk	:= {}
Local cNomeArq	:= "FIX"+Alltrim(Str(nBOPS))
Local cExtArq	:= ".##R"
Local nRecSM0	:= 0

Private cLogFile

Set Dele On

// Faz o laco de repeticao para cada empresa do sistema
ProcRegua( SM0->( RecCount() ) )
SM0->( dbGotop() )

while SM0->( !eof() )
	IncProc( "Processando empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL )
	
	// Verifica se a empresa ja foi processada (em caso de tabelas compartilhadas)
	if SM0->( Deleted() ) .or. aScan( aEmpOk, SM0->M0_CODIGO ) > 0
		SM0->( dbSkip() )
		loop
	endif
	
	RPCSetType(3)
 	RPCSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
	lMsFinalAuto := .F.
	
	cLogFile	:= __RelDir + cNomeArq + cExtArq
	AcaLog( cLogFile, Dtoc( date() )+" "+Time()+" - Iniciando processamento na empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL+"." )
	
	// Se a tabela JC7 for compartilhada, efetua somente uma vez por empresa
	// se estiver exclusiva, efetua o processo para cada filial
	SX2->( dbSetOrder(1) )
	if SX2->( dbSeek("JC7") .and. Upper(X2_MODO) == "C" )
		aAdd( aEmpOk, SM0->M0_CODIGO )
	endif
	
	// Executa a correção para a empresa/filial
	Eval( bRun )
	
	AcaLog( cLogFile, Dtoc( date() )+" "+Time()+" - Fim do processamento na empresa "+SM0->M0_CODIGO+", filial "+SM0->M0_CODFIL+"." )
   
	nRecSM0 := SM0->( Recno() )
	RPCClearEnv()

	if Select("SM0") == 0
		OpenSm0()
		SM0->( dbGoTo(nRecSM0) )
	endif
	
	SM0->( dbSkip() )
end

AcaLog( cLogFile, Dtoc( date() )+" "+Time()+" - Processamento concluído." )
AcaLog( cLogFile, "" )

MsgAlert( "Programa de correçao finalizado!"+Chr(13)+Chr(10)+"Consulte o arquivo '"+cLogFile+"' para maiores detalhes." )

Return

//
// OpenSM0
//
Static Function OpenSM0()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .T., .T. )
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas!", { "Ok" }, 2 )
EndIf                                 

Return lOpen    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fix90953  ºAutor  ³Microsiga           º Data ³ 17/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige a base de dados afetada pela gravacao incorrega da  º±±
±±º          ³media final do aluno.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Fix90953()
FixWindow( 90953, {|| F90953Go() } )
Return

Static Function F90953Go()
Local cQuery	:= ""
Local cCodCur, cPerLet, cHabili, cTurma, cDiscip
Local i, nSeq	:= 0
Local aLote		:= {}
Local aAlunos	:= {}
Local aTables	:= {}
Local aRunning	:= {}

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Selecionando alunos" )

// Prepara todas as tabelas do GE para iniciarem no environment das threads
SX2->( dbSetOrder(1) )
SX2->( dbSeek( "J" ) )
while SX2->( !eof() .and. Left( X2_CHAVE, 1 ) == "J" )

	// Garante que todas as tabelas estarão abertas para assegurar que o xFilial retornara o valor certo.
	dbSelectArea( SX2->X2_CHAVE )
	
	aAdd( aTables, SX2->X2_CHAVE )
	SX2->( dbSkip() )
end
aAdd( aTables, "SA1" )
aAdd( aTables, "SE1" )
aAdd( aTables, "SE5" )
aAdd( aTables, "SEA" )
aAdd( aTables, "SED" )

// Monta a query para identificar os alunos afetados
cQuery := "select distinct JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, '2' JC7_OUTRAT "
cQuery += " from "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JBS")+" JBS, "
cQuery += RetSQLName("JBQ")+" JBQ "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ = ' ' "
cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' and JBS.D_E_L_E_T_ = ' ' "
cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' and JBQ.D_E_L_E_T_ = ' ' "
cQuery += "   and JC7_NUMRA  = JBS_NUMRA  "
cQuery += "   and JC7_CODCUR = JBS_CODCUR "
cQuery += "   and JC7_PERLET = JBS_PERLET "
cQuery += "   and JC7_HABILI = JBS_HABILI "
cQuery += "   and JC7_TURMA  = JBS_TURMA  "
cQuery += "   and JC7_DISCIP = JBS_CODDIS "
cQuery += "   and JBS_CODCUR = JBQ_CODCUR "
cQuery += "   and JBS_PERLET = JBQ_PERLET "
cQuery += "   and JBS_HABILI = JBQ_HABILI "
cQuery += "   and JBS_CODAVA = JBQ_CODAVA "
cQuery += "   and JBQ_TIPO   = '2' "					// Somente quem possui apontamento de exame
cQuery += "   and JBS_COMPAR = '1' "					// Somente quem compareceu ao exame
cQuery += "   and JC7_MEDANT = JC7_MEDFIM "				// com media anterior igual a media final.
cQuery += "   and JC7_OUTCUR = '      ' "

cQuery += " union "

cQuery += "select distinct JC7_NUMRA, JC7_OUTCUR JC7_CODCUR, JC7_OUTPER JC7_PERLET, JC7_OUTHAB JC7_HABILI, JC7_OUTTUR JC7_TURMA, JC7_DISCIP, '1' JC7_OUTRAT "
cQuery += " from "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JBS")+" JBS, "
cQuery += RetSQLName("JBQ")+" JBQ "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ = ' ' "
cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' and JBS.D_E_L_E_T_ = ' ' "
cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' and JBQ.D_E_L_E_T_ = ' ' "
cQuery += "   and JC7_NUMRA  = JBS_NUMRA  "
cQuery += "   and JC7_OUTCUR = JBS_CODCUR "
cQuery += "   and JC7_OUTPER = JBS_PERLET "
cQuery += "   and JC7_OUTHAB = JBS_HABILI "
cQuery += "   and JC7_OUTTUR = JBS_TURMA  "
cQuery += "   and JC7_DISCIP = JBS_CODDIS "
cQuery += "   and JBS_CODCUR = JBQ_CODCUR "
cQuery += "   and JBS_PERLET = JBQ_PERLET "
cQuery += "   and JBS_HABILI = JBQ_HABILI "
cQuery += "   and JBS_CODAVA = JBQ_CODAVA "
cQuery += "   and JBQ_TIPO   = '2' "					// Somente quem possui apontamento de exame
cQuery += "   and JBS_COMPAR = '1' "					// Somente quem compareceu ao exame
cQuery += "   and JC7_MEDANT = JC7_MEDFIM "				// com media anterior igual a media final.
cQuery += " order by JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_NUMRA "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "FIX", .F., .F. )

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"C.Vig  PL Habili Tur Disciplina      Aluno           Tipo" )

while FIX->( !eof() )
	cCodCur	:= FIX->JC7_CODCUR
	cPerLet  := FIX->JC7_PERLET
	cHabili	:= FIX->JC7_HABILI
	cTurma	:= FIX->JC7_TURMA
	cDiscip	:= FIX->JC7_DISCIP
	aAlunos	:= {}
	while FIX->( !eof() .and. JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP = cCodCur+cPerLet+cHabili+cTurma+cDiscip  )
		AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+cCodCur+" "+cPerLet+" "+cHabili+" "+cTurma+" "+cDiscip+" "+FIX->JC7_NUMRA+" "+if( FIX->JC7_OUTRAT == "1", "Outra turma", "Regular" ) )
		aAdd( aAlunos, { FIX->JC7_NUMRA, FIX->JC7_OUTRAT } )
		FIX->( dbSkip() )
	end
	
	aAdd( aLote, { cCodCur, cPerLet, cHabili, cTurma, cDiscip, aAlunos } )
	
	// A cada 20 turmas, fecha o lote e inicia uma thread para processamento
	if Len( aLote ) == 20 .or. FIX->( eof() )
		// Inicia uma thread para calculo deste lote
		aAdd( aRunning, "FIX90953."+StrZero(++nSeq,3) )
		StartJob( "U_FX90953T", GetEnvServer(), .F., { SM0->M0_CODIGO, SM0->M0_CODFIL, aTables, aLote, aRunning[Len(aRunning)] } )
		
		aLote := {}
		
		// Sempre que houver o limite de threads em execução, monitora até alguma finalizar
		// ou quando forem as ultimas threads do processamento, tambem aguarda todas finalizarem
		while ( Len( aRunning ) == 10 ) .or. ( FIX->( eof() ) .and. Len( aRunning ) > 0 )
			for i := 1 to len( aRunning )
				if i <= len( aRunning )
					if File( aRunning[i] )
						FErase( aRunning[i] )
						aRunning := aDel( aRunning, i )
						aRunning := aSize( aRunning, Len( aRunning ) - 1 )
					endif
				endif
			next i
			// Aguarda 1 segundo antes de verificar novamente
			sleep( 1000 )
		end
	endif
end

// Executa o recalculo do ultimo lote parcial, caso ainda tenha algo a processar
if Len( aLote ) > 0
	// Inicia uma thread para calculo deste lote
	aAdd( aRunning, "FIX90953."+StrZero(++nSeq,3) )
	StartJob( "U_F90953T", GetEnvServer(), .F., { SM0->M0_CODIGO, SM0->M0_CODFIL, aTables, aLote, aRunning[Len(aRunning)] } )
	
	aLote := {}
	
	// Sempre que houver o limite de threads em execução, monitora até alguma finalizar
	// ou quando forem as ultimas threads do processamento, tambem aguarda todas finalizarem
	while Len( aRunning ) > 0
		for i := 1 to len( aRunning )
			if i <= len( aRunning )
				if File( aRunning[i] )
					FErase( aRunning[i] )
					aRunning := aDel( aRunning, i )
					aRunning := aSize( aRunning, Len( aRunning ) - 1 )
				endif
			endif
		next i
		// Aguarda 1 segundo antes de verificar novamente
		sleep( 1000 )
	end
endif

FIX->( dbCloseArea() )

Return

//
// Funcao de multi-processamento do FIX90953
//
User Function F90953T( aDados )
Local cCodEmp	:= aDados[1]
Local cCodFil	:= aDados[2]
Local aTables	:= aDados[3]
Local aLote		:= aDados[4]
Local cFile		:= aDados[5]
Local i
Local cCodCur
Local cPerLet
Local cHabili
Local cTurma
Local cDiscip
Local aAlunos

// Abre conexão do ambiente
RPCSetType(3)
RPCSetEnv( cCodEmp, cCodFil,,,,, aTables )

// Garante que todas as tabelas estarao abertas para assegurar que o xFilial retornara o valor certo.
for i := 1 to len( aTables )
	dbSelectArea( aTables[i] )
next i

for i := 1 to len( aLote )
	cCodCur	:= aLote[i,1]
	cPerLet	:= aLote[i,2]
	cHabili	:= aLote[i,3]
	cTurma	:= aLote[i,4]
	cDiscip	:= aLote[i,5]
	aAlunos	:= aLote[i,6]

	AcaCalcMedia( cCodCur, cPerLet, cHabili, cTurma, cDiscip, aAlunos, "2", .T., 4, .F. )
next i

// Registra o fim do processamento para o robo monitorar
AcaLog( cFile, "Recálculo do lote concluído!" )

// Finaliza conexão
RPCClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fix91463  ºAutor  ³Alberto Deviciente  º Data ³ 31/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige a base de dados afetada pela gravacao incorreta da  º±±
±±º          ³Geracao de Pre-Matricula                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Fix91463()
FixWindow( 91463, {|| F91463Go() } )
Return    

Static Function F91463Go()
Local aArea		:= GetArea()
Local cQuery	:= ""

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Selecionando alunos" )

// Garante que a JBE esteja aberta
dbSelectArea("JBE")

// Monta a query para identificar os alunos afetados (Alunos que estao ATIVOS em dois periodos letivos para o mesmo curso)
cQuery := "select JBE_NUMRA, JBE_CODCUR "
cQuery += " from "
cQuery += RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_ATIVO = '1' " //Somente Alunos que estao ativos
cQuery += " group by JBE_NUMRA, JBE_CODCUR "
cQuery += "having count(*) > 1 " //Somente alunos que estao ATIVOS em mais de um periodo Letivo para o mesmo curso

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY1", .F., .F. )

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"C.Vig  PL Habili Tur Aluno          " )

while QRY1->( !eof() )
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek( xFilial("JBE")+QRY1->JBE_NUMRA+QRY1->JBE_CODCUR ) )
 	while JBE->( !eof() ) .and. JBE->JBE_FILIAL+JBE->JBE_NUMRA+JBE->JBE_CODCUR == xFilial("JBE")+QRY1->JBE_NUMRA+QRY1->JBE_CODCUR 
		if !LastPer( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET)
			AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+JBE->JBE_CODCUR+" "+JBE->JBE_PERLET+" "+JBE->JBE_HABILI+" "+JBE->JBE_TURMA+" "+JBE->JBE_NUMRA )			
			RecLock( "JBE", .F. )
			JBE->JBE_ATIVO := '2' //Desativa o aluno do periodo letivo anterior     
			JBE->( MsUnlock() )
		endif
		JBE->( dbSkip() )
	enddo
	QRY1->( dbSkip() )
end
  
QRY1->( dbCloseArea() )

RestArea( aArea )

Return

//
// LastPer, usada pelo FIX91463
//
Static Function LastPer( cRA, cCodcur, cPerLet )
Local aArea := GetArea()
Local cQuery	:= ""
Local lRet //Retorna (.T.) se o aluno esta ATIVO em mais de um periodo letivo para o mesmo curso

cQuery := "select max(JBE_PERLET) PERLET "
cQuery += " from "
cQuery += RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_ATIVO  = '1' " //Somente Alunos que estao ativos
cQuery += "   and JBE_NUMRA  = '"+cRA+"' " 
cQuery += "   and JBE_CODCUR = '"+cCodCur+"' " 

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY2", .F., .F. )

lRet := cPerLet == QRY2->PERLET 

QRY2->( dbCloseArea() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fix93086  ºAutor  ³Rafael Rodrigues    º Data ³ 09/Fev/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Correcao do JBE_ATIVO dos alunos afetados pelo BOPS 93086   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Fix93086()
FixWindow( 93086, {|| F93086Go() } )
Return

Static Function F93086Go()
Local aArea		:= GetArea()
Local cQuery	:= ""
Local lMySQL	:= "MYSQL"$Upper(TCGetDB())
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())
Local lLog

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Selecionando alunos" )

dbSelectArea("JBE")

// Monta a query para identificar os alunos afetados (Alunos que estao ATIVOS em dois periodos letivos para o mesmo curso)
cQuery := "select JBE.R_E_C_N_O_ RECJBE, SE1.R_E_C_N_O_ RECSE1 "
cQuery += " from "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("SE1")+" SE1 "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '"
cQuery += "   and E1_FILIAL  = '"+xFilial("SE1")+"' and SE1.D_E_L_E_T_ = ' '"
cQuery += "   and JBE_ATIVO  = '2'"
cQuery += "   and JBE_SITUAC = '1'"
cQuery += "   and E1_PREFIXO = 'MAT'"
cQuery += "   and E1_NUMRA   = JBE_NUMRA"
if lMySQL
	cQuery += "   and E1_NRDOC   = Concat( JBE_CODCUR, JBE_PERLET )"
elseif lMSSQL
	cQuery += "   and E1_NRDOC   = JBE_CODCUR+JBE_PERLET"
else
	cQuery += "   and E1_NRDOC   = JBE_CODCUR||JBE_PERLET"
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "FIX", .F., .F. )

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"C.Vig  PL Habili Tur Aluno          " )

while FIX->( !eof() )
	JBE->( dbGoTo( FIX->RECJBE ) )
	if JBE->( !Eof() )
		lLog := .F.
		
		JBE->( dbSetOrder(3) )
		if JBE->( dbSeek( xFilial("JBE")+"2"+JBE->JBE_NUMRA+JBE->JBE_CODCUR+StrZero(Val(JBE->JBE_PERLET)-1,2) ) )
			AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+JBE->JBE_CODCUR+" "+JBE->JBE_PERLET+" "+JBE->JBE_HABILI+" "+JBE->JBE_TURMA+" "+JBE->JBE_NUMRA )
			lLog := .T.
			
			JBE->(RecLock("JBE", .F.))
			JBE->JBE_ATIVO := "1"  // Ativo
			JBE->(MsUnLock())
		Endif
		
		SE1->( dbGoTo( FIX->RECSE1 ) )
		if SE1->( !eof() )
			if SE1->E1_SALDO == 0
				if !lLog
					AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+JBE->JBE_CODCUR+" "+JBE->JBE_PERLET+" "+JBE->JBE_HABILI+" "+JBE->JBE_TURMA+" "+JBE->JBE_NUMRA )			
				endif
				FA070Aca()
			endif
		endif
	endif
	FIX->( dbSkip() )
end
  
FIX->( dbCloseArea() )

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FixDup    ºAutor  ³Rafael Rodrigues    º Data ³ 08/Fev/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige duplicidades na base de dados                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FixDupl()
FixWindow( 0, {|| FDuplRun() } )
Return

Static Function FDuplRun()
Local cQuery	:= ""
Local i, j		:= 0
Local aAlias	:= {}
Local cChave, cKey

aAdd( aAlias, {"JAS", 6} )	// Utiliza indice 6
aAdd( aAlias, {"JAY", 5} )	// Utiliza indice 5

for i := 1 to len( aAlias )
	
	cChave := Posicione("SX2", 1, aAlias[i,1], "X2_UNICO")
	
	RecLock("SX2",.F.)
	SX2->X2_UNICO := ""
	msUnlock()

	TCSQLExec("DROP INDEX "+RetSQLName(aAlias[i,1])+"."+RetSQLName(aAlias[i,1])+"_UNQ")
	
	cKey := ParseKey(aAlias[i,1], cChave)
	
	cQuery := "select "+cKey+", Count( distinct R_E_C_N_O_ ) as QTD "
	cQuery += "  from "+RetSQLName(aAlias[i,1])
	cQuery += " where "+aAlias[i,1]+"_FILIAL = '"+xFilial(aAlias[i,1])+"' and D_E_L_E_T_ = ' '"
	cQuery += " group by "+cKey
	cQuery += " having Count( distinct R_E_C_N_O_ ) > 1"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "FIX", .F., .F. )
	
	if FIX->( !eof() )
		AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Tabela "+aAlias[i,1]+" - Recnos eliminados:" )
	else
		AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Tabela "+aAlias[i,1]+" - Nenhuma duplicidade encontrada." )
	endif
	
	dbSelectArea( aAlias[i,1] )
	dbSetOrder( aAlias[i,2] )
	while FIX->( !eof() )
		for j := 1 to FIX->QTD - 1
			if dbSeek( &("FIX->("+cChave+")") )
				AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+StrZero( Recno(), 10 ) )
				RecLock( aAlias[i,1], .F. )
				dbDelete()
				msUnlock()
				dbSkip()
			endif
		next j
		FIX->( dbSkip() )
	end

	dbSelectArea( aAlias[i,1] )
	dbCloseArea()

	SX2->( dbSeek( aAlias[i,1] ) )
	RecLock("SX2",.F.)
	SX2->X2_UNICO := cChave
	msUnlock()
	
	X31UpdTable( aAlias[i,1] )
	
	FIX->( dbCloseArea() )
next i

Return

//
// ParseKey, usada pelo FixDupl
//
Static Function ParseKey(cAlias, cChave)
cChave := StrTran( cChave, "+", ", " )
cChave := StrTran( Upper(cChave), "DTOS(", "" )
cChave := StrTran( Upper(cChave), "STRZERO(", "" )
cChave := StrTran( Upper(cChave), "STR(", "" )
cChave := StrTran( Upper(cChave), ")", "" )

Return cChave         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fix93048  ºAutor  ³Alberto Deviciente  º Data ³ 07/Mar/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige a base de dados onde alunos estao matriculados      º±±
±±º          ³(JBE_SITUAC = 2), mas estao com status provisorio           º±±
±±º          ³(JA2_STATUS = 2)                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Ajuste de base de dados                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Fix93048()
FixWindow( 93048, {|| F93048Go() } )
Return    

Static Function F93048Go()
Local aArea		:= GetArea()
Local cQuery	:= ""

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"Selecionando alunos" )

// Garante que a JA2 esteja aberta
dbSelectArea("JA2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query para identificar os alunos afetados.                                                    ³
//³ Alunos que estao "matriculados" (JBE_SITUAC = 2), mas estao com status "provisorio" (JA2_STATUS = 2)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cQuery := "select distinct JA2_NUMRA "
cQuery += " from "                 
cQuery += RetSQLName("JA2")+" JA2, "
cQuery += RetSQLName("JBE")+" JBE  "
cQuery += " where JA2_FILIAL = '"+xFilial("JA2")+"' and JA2.D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' ' "
cQuery += "   and JA2_STATUS = '2' " //Somente alunos que estejam com status "Provisorio" 
cQuery += "   and JA2_NUMRA  = JBE_NUMRA "
cQuery += "   and JBE_SITUAC = '2' " //Somente alunos que estejam com status "Matriculado"
 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY93048", .F., .F. )    

AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+"RA do Aluno" )

while QRY93048->( !eof() )
	JA2->( dbSetOrder(1) ) //ORDEM: JA2_FILIAL+JA2_NUMRA
	JA2->( dbSeek( xFilial("JA2")+QRY93048->JA2_NUMRA ) )  
		AcaLog( cLogFile, Space( Len( Dtoc( date() )+" "+Time()+" - " ) )+QRY93048->JA2_NUMRA )			
		RecLock( "JA2", .F. )
		JA2->JA2_STATUS := '1' //Efetiva o aluno que estava como provisorio     
		JA2->( MsUnlock() )
	QRY93048->( dbSkip() )
end
  
QRY93048->( dbCloseArea() )

RestArea( aArea )

Return