/*    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACIPCJobNTบAutor  ณRafael Rodrigues    บ Data ณ  02/Dez/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACIPCJobNT()
Local cCodEmp	:= GetJobProfString('cCodEmp', '01')
Local cCodFil	:= GetJobProfString('cCodFil', '01')
Local cJobName	:= GetJobProfString('cJobName', 'IPCNota0101')
Local nSleep	:= Val( GetJobProfString('nSleepTime', '30' ) )
Local nTimeOut	:= Val( GetJobProfString('nTimeOut', '6000') ) / nSleep
Local nInativo	:= 0
Local aTables	:= { "JCY", "JCG" }
Local lJCGItem
Local cQuery
Local i

RPCSetType( 3 )	// Nใo consome licensa de uso
RpcSetEnv ( cCodEmp, cCodFil,,,"GE",, aTables )
lJCGItem := JCG->( FieldPos( "JCG_ITEM" ) > 0 )       

conout( dtoc( Date() )+" "+Time()+" Job Master de Notas da empresa "+cCodEmp+", filial "+cCodFil+" iniciada com sucesso." )

sleep( 10000 )	// aguarda 10 segundos para que as jobs IPC subam.

cQuery := " select distinct JCY_LOTE "
cQuery += "   from " + RetSQLName("JCY") + " JCY "
cQuery += "  where JCY_FILIAL = '" + xFilial("JCY") + "' "
cQuery += "    and JCY_CONF   = '1' "
cQuery += "    and JCY.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery( cQuery )

while !KillApp()
	
	dbUseArea( .T., "TopConn", TCGenQry(,, cQuery), "TRBJob", .F., .F. )
	
	if TRBJob->( !eof() )
		
		nInativo := 0	//Zera o contador de inatividade
		
		while !KillApp() .and. TRBJob->( !eof() )
			if !IPCGo( Upper( cJobName ), TRBJob->JCY_LOTE )	//Chama alguma thread disponivel da funcao de processamento
				conout( dtoc( Date() )+" "+Time()+" "+ "Job de Notas - Nenhum "+cJobName+" disponivel para o lote "+TRBJob->JCY_LOTE+"." )
				sleep( 3000 )	// 3 segundos
				loop
			endif
			TRBJob->( dbskip() )
		end
	else
		nInativo++	//Contador de inatividade
		if nInativo > nTimeOut .and. nTimeOut > 0
			conout( dtoc( Date() )+" "+Time()+" "+ "Job de Notas - Processo Finalizado por inatividade" )
			return
		endif
	endif
	
	TRBJob->( dbCloseArea() )
	
	for i := 1 to nSleep	// Tempo entre uma query e outra, em segundos
		if KillApp()
			return
		endif
		sleep( 1000 )
	next i
end

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACIPCNota บAutor  ณRafael Rodrigues    บ Data ณ  02/Dez/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACIPCNota()
Local cCodEmp	:= GetJobProfString('cCodEmp', '01')
Local cCodFil	:= GetJobProfString('cCodFil', '01')
Local cJobname	:= "IPCNota"+cCodEmp+cCodFil
Local aTables	:= { "JBR", "JBS", "JCY", "JCX", "JC7", "JAR", "JD7", "JCH", "JBQ", "JAE", "JAS", "JDF", "JBE" }
Local nWaitIPC	:= 1000	// Aguarda trabalho por 10 segundos
Local nTimeOut	:= Val( GetJobProfString('nTimeOut', '3000') ) * 1000 / nWaitIPC
Local nInativo	:= 0
Local cLote		:= ""
Local aTurmas	:= {}
Local cQuery
Local nHdlLock
Local nNota
Local lConceito
Local lFirst
Local cTipo
Local nTurma
Local lSubTurma := .F.
Local aAreaJCX	:= {}
Local aAlunos	:= {}

RPCSetType( 3 )	// Nใo consome licensa de uso
RpcSetEnv ( cCodEmp, cCodFil,,,"GE",, aTables )

conout( dtoc( Date() )+" "+Time()+" Working Thread de Notas da empresa "+cCodEmp+", filial "+cCodFil+" iniciada com sucesso." )

JCY->( dbSetOrder(1) )
JCX->( dbSetOrder(2) )
lSubTurma := JCX->( FieldPos( 'JCX_SUBTUR' ) ) > 0

while !KillApp()
	
	if !IPCWaitEx( Upper( cJobName ), nWaitIPC, @cLote )
		nInativo++	//Contador de inatividade
		if nInativo > nTimeOut .and. nTimeOut > 0
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" finalizado por inatividade" )
			return
		endif
		loop
	endif
	
	nInativo	:= 0	//Zera o contador de inatividade
	lFirst		:= .T.
	
	If ( nHdlLock := msFCreate( "NT"+Alltrim( cLote )+".L"+cCodEmp+cCodFil ) ) < 0
		loop
	EndIf
	
	conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" iniciando processamento do lote "+cLote )
	aTurmas := {}
	
	if !ExistBlock( "AC290Lot" ) .or. ExecBlock( "AC290Lot", .F., .F., cLote )
		
		if JCX->( dbSeek( xFilial("JCX")+cLote ) )
			
			while !KillApp() .and. JCX->( !eof() ) .and. JCX->( JCX_FILIAL+JCX_LOTE ) == xFilial("JCX")+cLote
				
				nTurma := aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JCX->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_TURMA ) } )
				if nTurma == 0
					aAdd( aTurmas, { JCX->JCX_CODCUR, JCX->JCX_PERLET, JCX->JCX_HABILI, JCX->JCX_TURMA, {} } )
					nTurma := len( aTurmas )
				endif
				JCX->( AcaGrvCNot( JCX_CODCUR, JCX_PERLET, JCX_TURMA, JCX_CODDIS, JCX_CODAVA, JCX_CODATI, JCX_MATPRF, JCX_HABILI, If( lSubTurma, JCX_SUBTUR, "" ) ) )
				
				if JCX->JCX_CONF == "1"
					aAdd( aTurmas[nTurma,5], { JCX->JCX_NUMRA, IIf( JCX->JCX_OUTCUR == "1","2","1") } )
				endif
				
				if !Empty( JCX->JCX_CODATI )
					cTipo := if( Posicione( "JDA", 1, xFilial("JBQ")+JCX->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_TURMA+JCX_CODDIS+JCX_CODAVA+JCX_CODATI ), "JDA_TIPO" ) == "2", "3", "1" )
				else
					cTipo := Posicione( "JBQ", 3, xFilial("JBQ")+JCX->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_CODAVA ), "JBQ_TIPO" )
				endif
				
				lConceito	:= AcaIsConce( JCX->JCX_CODCUR, JCX->JCX_PERLET )
				
				If lConceito .and. ( ( JCX->JCX_NOTA == "0" ) <> ( val( JCX->JCX_NOTA ) == 0 ) )
					nNota := ACACon2Not( JCX->JCX_NOTA, JCX->JCX_CODCUR, JCX->JCX_PERLET, JCX->JCX_HABILI )
				Else
					nNota := Val( JCX->JCX_NOTA )
				Endif
				
				// se o aluno for de DP nใo permite lan็ar nota integrada (lan็a como regular)
				If cTipo == "3" .and. JCX->JCX_OUTCUR == "2"
					cTipo := "1"
				EndIf
				
				/**************************************************************/
				If cTipo != "3"  // Avaliacao por disciplina, nao integrada.
				/**************************************************************/
					
					// ** GRAVANDO ITEM DE NOTA (JBS / JDC)
					JCX->( AcaGrvINot( JCX_CODCUR, JCX_PERLET, JCX_TURMA, JCX_CODDIS, JCX_CODAVA, JCX_CODATI, JCX_NUMRA, JCX_MATPRF, JCX_OUTCUR, JCX_DTCHAM, JCX_MOTALT, nNota, JCX_COMPAR, JCX_RETOP, JCX_HABILI ) )
					// Se for lan็amento de notas por atividade
					If !Empty( JCX->JCX_CODATI )
						JCX->( AcaLanJBS( JCX_CODCUR, JCX_PERLET, JCX_TURMA, JCX_CODDIS, JCX_CODAVA, JCX_MATPRF, JCX_NUMRA, if( JCX_OUTCUR == "1", "2","1" ), JCX_HABILI, If( lSubTurma, JCX_SUBTUR, "" ) ) )
					Endif
					
					// Adiciono aluno para calculo da media
					aAdd( aTurmas[nTurma,5], { JCX->JCX_NUMRA, IIf( JCX->JCX_OUTCUR == "1","2","1") })
					
				Else  // Avaliacao integrada, mesma nota para todas as disciplinas.
					
					cTipo := Posicione( "JBQ", 3, xFilial("JBQ")+JCX->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_CODAVA ), "JBQ_TIPO" )
					conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" processamento nota integrada - lote "+cLote )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Pesquisa as disciplinas do aluno.          ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cQuery := " select distinct JC7_DISCIP "
					cQuery += "   from " + RetSqlName("JC7") + " JC7 "
					cQuery += "  where JC7_FILIAL = '" + xFilial("JC7") + "' "
					cQuery += "    and JC7_NUMRA  = '" + JCX->JCX_NUMRA + "'"
					cQuery += "    and JC7_CODCUR = '" + JCX->JCX_CODCUR + "'"
					cQuery += "    and JC7_PERLET = '" + JCX->JCX_PERLET + "'"
					cQuery += "    and JC7_HABILI = '" + JCX->JCX_HABILI + "'"
					cQuery += "    and JC7_TURMA  = '" + JCX->JCX_TURMA + "'"
					cQuery += "    and JC7_OUTCUR = '' "
					cQuery += "    and JC7_OUTPER = '' "
					cQuery += "    and JC7_OUTTUR = '' "
					cQuery += "    and JC7_SITUAC in ('1','2','3','4','5','6') "
					cQuery += "    and JC7_SITDIS in ('001','002','006','010') "
					cQuery += "    and D_E_L_E_T_ <> '*' "
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,, cQuery), "TRBJC7", .F., .F. )
					
					while TRBJC7->( !eof() )//!KillApp() .and. TRBJC7->( !eof() )
						// Verifica se o apontamento da disciplina ้ por atividade
						conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" Nota integrada - lote "+cLote+" Discip "+TRBJC7->JC7_DISCIP+" - LOOP" )
						aAlunos := {}
						If !Empty(JCX->JCX_CODATI)
							JDA->(dbSetOrder(1))
							If JDA->( !dbSeek( xFilial("JDA") + JCX->JCX_CODCUR + JCX->JCX_PERLET + JCX->JCX_HABILI + JCX->JCX_TURMA + TRBJC7->JC7_DISCIP + JCX->JCX_CODAVA + JCX->JCX_CODATI ) )
								TRBJC7->( dbSkip() )
								Loop
							Endif
						Endif
						// Grava item da nota
						JCX->( AcaGrvINot( JCX_CODCUR, JCX_PERLET, JCX_TURMA, TRBJC7->JC7_DISCIP, JCX_CODAVA, JCX_CODATI, JCX_NUMRA, JCX_MATPRF, JCX_OUTCUR, JCX_DTCHAM, JCX_MOTALT, nNota, JCX_COMPAR, JCX_RETOP, JCX_HABILI ) )
						// Se for lan็amento de notas por atividade
						If !Empty( JCX->JCX_CODATI )
							JCX->( AcaLanJBS( JCX_CODCUR, JCX_PERLET, JCX_TURMA, TRBJC7->JC7_DISCIP, JCX_CODAVA, JCX_MATPRF, JCX_NUMRA, if( JCX_OUTCUR == "1", "2","1" ), JCX_HABILI, If( lSubTurma, JCX_SUBTUR, "" ) ) )
						Endif
						
						// Soh grava o cabecalho na primeira passagem
						if lFirst
							conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" Nota integrada - lote "+cLote+" Discip "+TRBJC7->JC7_DISCIP+" - cabecalho" )
							JCX->( AcaGrvCNot( JCX_CODCUR, JCX_PERLET, JCX_TURMA, TRBJC7->JC7_DISCIP, JCX_CODAVA, JCX_CODATI, JCX_MATPRF,JCX_HABILI, If( lSubTurma, JCX_SUBTUR, "" ) ) )
						Endif
						
						// Calculo a media
						conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" Nota integrada - lote "+cLote+" Discip "+TRBJC7->JC7_DISCIP+" - calculo da media" )
						aAreaJCX := GetArea("JCX")
						aAdd(aAlunos, { JCX->JCX_NUMRA, "2" })
						JCX->( AcaCalcMedia( JCX_CODCUR, JCX_PERLET, JCX_HABILI, JCX_TURMA, TRBJC7->JC7_DISCIP, aAlunos, cTipo, .T., 3 ) )
						conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" Media calculada - Nota integrada - lote "+cLote+" Discip "+TRBJC7->JC7_DISCIP)
						RestArea(aAreaJCX)
						TRBJC7->( dbSkip() )
					End
					
					TRBJC7->( dbCloseArea() )
					lFirst := .F.
					
				EndIf
				
				// Confirmo o item do Lote
				RecLock("JCX", .F.)
				JCX->JCX_CONF := "1"
				JCX->JCX_DATCOF := MsDate()
				JCX->( msUnlock() )
				
				JCX->( dbSetOrder(2) )
				JCX->( dbSkip() )
			end
		endif
		
		if !KillApp()
			JCY-> ( dbSetOrder(1) )
			JCY->( dbSeek( xFilial("JCY")+cLote ) )
			// Confirmo o Cabe็alho do Lote
			RecLock("JCY",.F.)
			JCY->JCY_CONF := "2"
			JCY->JCY_DATA := MsDate()
			JCY->JCY_HORA := Time()
			JCY->( msUnlock() )
			
			// Calculo a media
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" entrando no calculo das medias." )
			for nTurma := 1 to len( aTurmas )
				If len( aTurmas[nTurma,5] ) > 0  .and. cTipo <> "3"
   				   AcaCalcMedia( aTurmas[nTurma,1], aTurmas[nTurma,2], aTurmas[nTurma,3], aTurmas[nTurma,4], JCY->JCY_CODDIS, aTurmas[nTurma,5], cTipo, .T., 3 )
				EndIf
			next nTurma
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" calculou medias com sucesso." )
		else
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" interrompido pelo administrador." )
		endif
	endif
	
	FClose( nHdlLock )
	Ferase( "NT"+Alltrim( cLote )+".L"+cCodEmp+cCodFil )
	
	conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" processado." )
end

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACIPCJobFTบAutor  ณRafael Rodrigues    บ Data ณ  02/Dez/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณJob principal para verificar lotes pendentes de apontamentosบฑฑ
ฑฑบ          ณde faltas.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACIPCJobFT()
Local cCodEmp	:= GetJobProfString('cCodEmp', '01')
Local cCodFil	:= GetJobProfString('cCodFil', '01')
Local cJobname	:= GetJobProfString('cJobName', 'IPCFalta0101')
Local nSleep	:= Val( GetJobProfString('nSleepTime', '30' ) )
Local nTimeOut	:= Val( GetJobProfString('nTimeOut', '6000') ) / nSleep
Local nInativo	:= 0
Local aTables	:= { "JCV" }
Local cQuery	:= ""
Local i

RPCSetType( 3 )	// Nใo consome licensa de uso
RpcSetEnv ( cCodEmp, cCodFil,,,"GE",, aTables )

conout( dtoc( Date() )+" "+Time()+" Job Master de Faltas da empresa "+cCodEmp+", filial "+cCodFil+" iniciada com sucesso." )

sleep( 10000 )	// aguarda 10 segundos para que as jobs IPC subam.

cQuery := " select distinct JCV_LOTE "
cQuery += "   from " + RetSQLName("JCV") + " JCV "
cQuery += "  where JCV_FILIAL = '" + xFilial("JCV") + "' "
cQuery += "    and JCV_OK     = '1' "
cQuery += "    and JCV.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery( cQuery )

JCV->( dbSetOrder(3) )	// JCV_FILIAL+JCV_OK+DTOS(JCV_EMISS)

while !KillApp()
	
	dbUseArea( .T., "TopConn", TCGenQry(,, cQuery), "TRBJob", .F., .F. )
	
	if TRBJob->( !eof() )
		nInativo := 0	//Zera o contador de inatividade
		
		while !KillApp() .and. TRBJob->( !eof() )
			if !IPCGo( Upper( cJobName ), TRBJob->JCV_LOTE )	//Chama alguma thread disponivel da funcao de processamento
				// Nao tenho Job disponivel, aguardar carga ou liberacao
				conout( dtoc( Date() )+" "+Time()+" "+ "Job de Faltas - Nenhum Job "+cJobName+" disponivel para o lote "+TRBJob->JCV_LOTE+"." )
				sleep( 3000 )	// 3 segundos
				loop
			endif
			TRBJob->( dbskip() )
		end
	else
		nInativo++	//Contador de inatividade
		if nInativo > nTimeOut .and. nTimeOut > 0
			conout( dtoc( Date() )+" "+Time()+" "+ "Job de Faltas - Processo Finalizado por inatividade" )
			return
		endif
	endif
	
	TRBJob->( dbCloseArea() )
	
	for i := 1 to nSleep	// Tempo entre uma query e outra, em segundos
		if KillApp()
			return
		endif
		sleep( nSleep )
	next i
end

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACIPCFaltaบAutor  ณRafael Rodrigues    บ Data ณ  02/Dez/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณThread para gravacao das faltas na base.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACIPCFalta()
Local cCodEmp	:= GetJobProfString('cCodEmp', '01')
Local cCodFil	:= GetJobProfString('cCodFil', '01')
Local cJobname	:= "IPCFalta"+cCodEmp+cCodFil
Local aTables	:= { "JCW", "JCV", "JCG", "JCH", "JD8", "JBQ", "JC7", "JBR", "JBS", "JAR", "JD7", "JAE", "JAS", "JDF", "JBE" }
Local nWaitIPC	:= 1000	// Aguarda trabalho por 10 segundos
Local nTimeOut	:= Val( GetJobProfString('nTimeOut', '3000') ) * 1000 / nWaitIPC
Local nInativo	:= 0
Local cLote		:= ""
Local nHdlLock
Local cNotaUni
Local aTurmas	:= {}
Local nTurma
Local lSubTur1 := .F.
Local lSubTur2 := .F.
Local lJCGItem
Local lJCGMatprf
Local cQuery		:= ""
Local lAC590WGRV	:= ExistBlock( "AC590WGRV" )
Local nOpc 			:= 0

RPCSetType( 3 )	// Nใo consome licensa de uso
RpcSetEnv ( cCodEmp, cCodFil,,,"GE",, aTables )

lJCGItem := JCG->( FieldPos( "JCG_ITEM" ) > 0 )
lJCGMatprf := JCG->( FieldPos( "JCG_MATPRF" ) > 0 )

conout( dtoc( Date() )+" "+Time()+" Working Thread de Faltas da empresa "+cCodEmp+", filial "+cCodFil+" iniciada com sucesso." )

JCV->( dbSetOrder(1) )	//JCV_FILIAL+JCV_LOTE+JCV_OK+DTOS(JCV_EMISS)
JCW->( dbSetOrder(1) )	//JCW_FILIAL+JCW_LOTE+JCW_NUMRA+DTOS(JCW_DATA)
JCG->( dbSetOrder(1) )	//JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_TURMA+DTOS(JCG_DATA)+JCG_DISCIP
lSubTur1 := JCW->( FieldPos( 'JCW_SUBTUR' ) ) > 0
lSubTur2 := JCG->( FieldPos( 'JCG_SUBTUR' ) ) > 0

while !KillApp()
	
	if !IPCWaitEx( Upper( cJobName ), nWaitIPC, @cLote )
		nInativo++	//Contador de inatividade
		if nInativo > nTimeOut .and. nTimeOut > 0
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" finalizado por inatividade" )
			return
		endif
		loop
	endif
	
	nInativo	:= 0	//Zera o contador de inatividade
	
	If ( nHdlLock := msFCreate( "FT"+Alltrim( cLote )+".L"+cCodEmp+cCodFil ) ) < 0
		loop
	EndIf
	
	conout( dtoc( Date() )+" "+Time()+" "+ cJobName+" iniciando processamento do lote "+cLote )
	aTurmas := {}
	
	if !ExistBlock( "AC590Lot" ) .or. ExecBlock( "AC590Lot", .F., .F., cLote )
		
		JCW->( dbSeek( xFilial("JCW")+cLote ) )
		
		while !KillApp() .and. JCW->( !eof() ) .and. JCW->( JCW_FILIAL+JCW_LOTE ) == xFilial("JCW")+cLote
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณLotes finalizadosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if JCW->JCW_OK == "2"
				JCW->( dbSkip() )
				loop
			endif
			
			nTurma := aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JCW->( JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA ) } )
			if nTurma == 0
				aAdd( aTurmas, { JCW->JCW_CODCUR, JCW->JCW_PERLET, JCW->JCW_HABILI, JCW->JCW_TURMA, {}, Posicione( "JAS", 2, xFilial("JAS")+JCW->( JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_DISCIP ), "JAS_TIPNOT" ) } )
				nTurma := len( aTurmas )
			endif
			cTipo := ACAW590Tip( JCW->JCW_CODCUR, JCW->JCW_PERLET, JCW->JCW_HABILI )
			
			if JCG->( !dbSeek( xFilial("JCG")+JCW->( JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA+DTOS(JCW_DATA)+If(lJCGItem, JCW_ITEM, "")+JCW_DISCIP + JCW->JCW_CODAVA + If( lSubTur1, JCW_SUBTUR, "" )+ If( lJCGMatprf, JCW_MATPRF, "" )  ) ) )
				RecLock("JCG", .T.)
				JCG->JCG_FILIAL	:= xFilial("JCG")
				JCG->JCG_CODCUR	:= JCW->JCW_CODCUR
				JCG->JCG_PERLET	:= JCW->JCW_PERLET
				JCG->JCG_HABILI	:= JCW->JCW_HABILI
				JCG->JCG_TURMA	:= JCW->JCW_TURMA
				JCG->JCG_DISCIP	:= JCW->JCW_DISCIP
				JCG->JCG_TIPO	:= cTipo
				JCG->JCG_DATA	:= JCW->JCW_DATA
				JCG->JCG_CODAVA := JCW->JCW_CODAVA
				
				If lSubTur1 .And. lSubTur2
					JCG->JCG_SUBTUR := JCW->JCW_SUBTUR
				EndIf              
				
				If lJCGItem
					JCG->JCG_ITEM := JCW->JCW_ITEM
				EndIf

				If lJCGMatprf
					JCG->JCG_MATPRF := JCW->JCW_MATPRF
				EndIf

				JCG->( msUnlock() )
			endif

			JCV->( dbSeek( xFilial("JCV")+cLote ) )			

			if JCH->(FieldPos("JCH_MATPRF")) > 0 .AND. JCH->(FieldPos("JCH_ITEM")) > 0
										
				JCH->( dbSetOrder(1) )	//JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF
				JCH->( dbSeek( xFilial("JCH")+JCW->( JCW_NUMRA+JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA+DTOS(JCW_DATA)+If(lJCGItem, JCW_ITEM, "")+JCW_DISCIP+JCW_CODAVA+JCW_MATPRF ) ) )
			else
				JCH->( dbSetOrder(4) )	// JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_MATPRF+JCH_HORA1
				JCH->( dbSeek( xFilial("JCH")+JCW->( JCW_NUMRA+JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA+DTOS(JCW_DATA)+JCW_DISCIP )) )
			end
	
			if JCH->( Found() )
				RecLock("JCH", .F.)
				nOpc := 4 // Alteracao
			else
				RecLock("JCH", .T.)
				nOpc := 3	//Inclusao					
			endif
			
			JCH->JCH_FILIAL	:= xFilial("JCH")
			JCH->JCH_NUMRA	:= JCW->JCW_NUMRA
			JCH->JCH_CODCUR	:= JCW->JCW_CODCUR
			JCH->JCH_PERLET	:= JCW->JCW_PERLET
			JCH->JCH_HABILI	:= JCW->JCW_HABILI
			JCH->JCH_TURMA	:= JCW->JCW_TURMA
			JCH->JCH_DATA	:= JCW->JCW_DATA
			JCH->JCH_DISCIP	:= JCW->JCW_DISCIP
			JCH->JCH_HORA1	:= "  :  "
			JCH->JCH_TIPO	:= "1"
			JCH->JCH_QTD	:= JCW->JCW_QTD
			
			if JCH->(FieldPos("JCH_MATPRF")) > 0			
				JCH->JCH_MATPRF := JCW->JCW_MATPRF
			end

			if JCH->(FieldPos("JCH_ITEM")) > 0			
				JCH->JCH_ITEM := JCW->JCW_ITEM
			end

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณInclui Quantidade de Abonos informada no Hipersiteณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if JCH->( FieldPos( "JCH_ABNQTD" ) ) > 0 .and. JCW->( FieldPos( "JCW_ABONO" ) ) > 0
				JCH->JCH_ABNQTD	:= JCW->JCW_ABONO
			endif 
			
			if JCH->( FieldPos( "JCH_HISQTD" ) ) > 0 .and. JCW->( FieldPos( "JCW_HISQTD" ) ) > 0
				JCH->JCH_HISQTD	:= JCW->JCW_HISQTD
			endif
			
			if JCH->( FieldPos( "JCH_CODAVA" ) ) > 0 .and. JCW->( FieldPos( "JCW_CODAVA" ) ) > 0
				JCH->JCH_CODAVA := JCW->JCW_CODAVA
			endif
			
			cMemo := msmm( JCV->JCV_MEMO1 )
			
			if !empty( cMemo )
				MSMM(, TamSX3("JCH_JUSTIF")[1],, cMemo, 1,,, "JCH", "JCH_MEMO1")
			endif
			
			JCH->( msUnlock() )
			
			// carregar o array que sera passado no acalcmedia
			// ------------------------------------------------
			JC7->( dbSetOrder(8) )	// Ordem: RA + Outro Curso + Outro Periodo + Outra Turma + Disciplina
			If JC7->( dbSeek(xFilial("JC7")+JCH->( JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP ) ) )
				aadd( aTurmas[nTurma,5], { JCH->JCH_NUMRA, "1" } )
			Else
				aadd( aTurmas[nTurma,5], { JCH->JCH_NUMRA, "2" } )
			EndIf
			
			RecLock("JCW", .F.)
			JCW->JCW_OK	:= "2"
			JCW->( msUnlock() )

			if lAC590WGRV
				ExecBlock( "AC590WGRV", .F., .F.,{nOpc})
			endif			
			
			JCW->( dbSkip() )
		end
		
		if !KillApp()
			//JCV->( dbSeek( xFilial("JCV")+cLote ) )
			// verifica se todos os itens foram processados da JCW
			cQuery := " select JCW_LOTE, JCW_OK "
			cQuery += "   from " + RetSQLName("JCW") + " JCW "
			cQuery += "  where JCW_FILIAL = '" + xFilial("JCW") + "' "
			cQuery += "    and JCW_OK     <> '2' "
			cQuery += "    and JCW_LOTE   = '" + cLote + "' "			
			cQuery += "    and JCW.D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery( cQuery )   
			if Select("TRBJCW") > 0
				TRBJCW->( dbCloseArea() )
				dbselectarea("jcw")
			endif
			dbUseArea( .T., "TopConn", TCGenQry(,, cQuery), "TRBJCW", .F., .F. )
	
			if TRBJCW->( eof() )
				conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" todos itens processados" )			
				// Atualiza o status do Lote
				RecLock("JCV", .F.)
				JCV->JCV_OK	:= "2"
				JCV->( msUnlock() )
			EndIf
			
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" entrando no calculo das medias." )
			for nTurma := 1 to len( aTurmas )
				AcaCalcMedia( aTurmas[nTurma,1], aTurmas[nTurma,2], aTurmas[nTurma,3], aTurmas[nTurma,4] ,JCV->JCV_DISCIP, aTurmas[nTurma,5], if( aTurmas[nTurma,6] == "1", "4", "1" ),.T., 3)
			next nTurma
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" calculou medias com sucesso." )
		else
			conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" interrompido pelo administrador." )
		endif
	endif
	
	FClose( nHdlLock )
	Ferase( "FT"+Alltrim( cLote )+".L"+cCodEmp+cCodFil )
	
	conout( dtoc( Date() )+" "+Time()+" "+ cJobName+", lote "+cLote+" processado." )
	TRBJCW->( dbCloseArea() )
end

return
