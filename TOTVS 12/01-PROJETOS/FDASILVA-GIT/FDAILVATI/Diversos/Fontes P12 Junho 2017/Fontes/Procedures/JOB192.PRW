#INCLUDE "PROTHEUS.CH"
#INCLUDE "JOB192.CH"
#DEFINE __TENTATIVAS 5
Static lDebug	:=	.F.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³JOB192    ºAutor  ³Microsiga           º Data ³  01/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                					          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - Controladoria - CTB                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function JOB192( aParams )
Local lDoProc    := .F.
Local lManual    := aParams[1][1]
Local cEmpresa   := aParams[1][2]
Local cFilProc   := aParams[1][3]
Local cNomeJob   := aParams[1][4]
Local cArquivo   := aParams[1][5]
Local cArqLog    := aParams[1][6]
Local dDataIni   := aParams[1][7]
Local dDataFim   := aParams[1][8]
Local cTpSald    := aParams[1][9]
Local cMoeda     := aParams[1][10]
Local cMoedaEsp  := aParams[1][11]
Local lCusto     := aParams[1][12]
Local lItem      := aParams[1][13] 
Local lCLVL      := aParams[1][14]                             
Local nFKInUse   := aParams[1][15]
Local lDelFisico := aParams[1][16]
Local nIdJob     := aParams[1][17]
Local nQtdJobs   := aParams[1][18]
Local cUsuarioCTB:= aParams[1][19]
Local cMV_SOMA   := aParams[1][21]
Local nTimeOut := 0
Local lProcNext	:=	.T.
Private nTipoLog := aParams[1][20]

//BEGIN SEQUENCE


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for manual abre as tabelas							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lManual
	RpcSetType( 3 )
	RpcSetEnv( cEmpresa, cFilProc,,,'CTB' )	
EndIf	                     
If IsThreadOn(Val(GetGlbValue(cNomeJob+"_ID")) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STATUS 2 - Conexao efetuada com sucesso 					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PutGlbValue( cNomeJob , "2" )
	CTB192Proc( nTipoLog,STR0001,TConout("JOB "+cNomeJob+STR0002),,cUserName)  //"MENSAGEM"," ja foi iniciado..."
	Return Nil
Endif	

nTimeOut := GetNewPar( 'MV_CTB192T' , 3000 )

//cria um arquivo de controle para saber se o JOB esta no "ar"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ STATUS 1 - Iniciando execucao do Job						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutGlbValue(cNomeJob, "1" )
cUserName	:=	cUsuarioCTB
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o arquivo temporario de contas para processamento         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea( .T. ,'TOPCONN' , cArquivo , "TMPJOB"  , .T. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ STATUS 2 - Conexao efetuada com sucesso 					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutGlbValue( cNomeJob , "2" )
PutGlbValue( cNomeJob+"_ID" ,str(threadid(),10))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Iniciando o jobs                        					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cHoraIni := Time()
If lDebug
	ConOut( Replicate( "-" , 65 ))
	ConOut( cNomeJob + STR0003 + DToC( Date() ) + " - " + cHoraIni )  //" - Inicio: "
	ConOut( Replicate( "-" , 65 ))
Endif
CTB192Proc( nTipoLog,STR0001,STR0004+cNomeJob,,cUserName) //"MENSAGEM",'Iniciado JOB :'

DbSelectArea( "CT1" )
DbSetOrder( 1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Setando a condição do filtro                   				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNextFil	:=	GetNextFil(cArquivo)
TConout("NEXT FIL/"+CNOMEJOB+CNEXTFIL)
cFilAnt	:=	cNextFil
dbSelectArea( "TMPJOB" )
DbSetFilter( {|| &("(TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0') .And. '"+cFilAnt+"' == TMPJOB->FILPROC") },"(TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0') .And. '"+cFilAnt+"' == TMPJOB->FILPROC")

TMPJOB->( Dbgotop() )

CTB192Proc( nTipoLog,STR0001,TConout(STR0012+cFilAnt+"."),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Inicio processo filial "
nCont := 0                   

While !TMPJOB->(EOF()) .Or. lProcNext
	lProcNext	:=	.F.
	lDoProc := .F.
	dbSelectArea( "TMPJOB" )
	nCont++	
	lLocked	:=	.F.
	If !Eof()
		If RLock()
			lLocked	:=	.T.
			IF TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0'
				If TMPJOB->VEZES <= __TENTATIVAS
					If CT1->( DBSeek( xFilial('CT1') + TMPJOB->CONTA ) )
						IF Ct1MLock({TMPJOB->CONTA})// tenta fazer o travamento pela conta
 							lDoProc := .T.
							CTB192Proc( nTipoLog,STR0001,TConout(STR0005+Alltrim(TMPJOB->CONTA)+"/"+cFilAnt+"."),"JOB "+cNomeJob,cUserName) //"MENSAGEM","Inicio processo conta "
						Else
							CTB192Proc( nTipoLog,STR0001,TConout(STR0006+Alltrim(TMPJOB->CONTA)+"/"+cFilAnt+STR0007),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Conta "," nao pode ser travada, continuando com a proxima..."
						Endif
					Else
						CTB192Proc( nTipoLog,STR0008,TConout(STR0009+Alltrim(TMPJOB->CONTA)+"/"+cFilAnt),"JOB "+cNomeJob,cUserName)  //"ALERTA","ATENCAO : Conta nao encontrada no cadastro de contas : "
						REPLACE TMPJOB->SITUAC  WITH "3"
					Endif
				Else
					CTB192Proc( nTipoLog,STR0008,Tconout(STR0006+Alltrim(TMPJOB->CONTA)+"/"+cFilAnt+STR0010),"JOB "+cNomeJob,cUserName)  //"ALERTA","Conta "," falhou o processo 5 vezes, analisando a proxima."
				Endif
			Endif
		ElseIf !Empty(TMPJOB->JOB)
			CTB192Proc( nTipoLog,STR0001,TConout(STR0006+Alltrim(TMPJOB->CONTA)+"/"+cFilAnt+STR0011),"JOB "+cNomeJob,cUserName) //"MENSAGEM","Conta "," em processamento."
		Endif
		
	    If lDoProc
	
			REPLACE TMPJOB->JOB	   WITH cNomeJob
			REPLACE TMPJOB->INICIO WITH Time()
			REPLACE TMPJOB->DATAINI WITH Date()
			REPLACE TMPJOB->SITUAC  WITH "0" //Processando
	
			// Chama a procedure
			lOK := ProcCTB020(lCusto, lItem, lClvl, cFilAnt, dDataIni, dDataFim, cMoedaEsp, cMoeda, cTpSald, nFkInUse, lDelFisico, TMPJOB->CONTA, nIdJob, cNomeJob, cMV_SOMA )
		      
			dbSelectArea( "TMPJOB" )
			If lOk
				CTB192Proc( nTipoLog,STR0001,Tconout( STR0013+Alltrim(TMPJOB->CONTA) +"/"+cFilAnt+"."),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Finalizada conta "
	
				REPLACE TMPJOB->FIM 	WITH Time()
				REPLACE TMPJOB->DURACAO WITH ElapTime(TMPJOB->INICIO, TMPJOB->FIM)
				REPLACE TMPJOB->SITUAC  WITH "2"
				
				// adiciona na tabela de log o registro processado
				dbSelectArea( "TMPJOB" )
			Else
				CTB192Proc( nTipoLog,STR0014,TConout( STR0015+ Alltrim(TMPJOB->CONTA)+"/"+cFilAnt+STR0016+Str(__TENTATIVAS-TMPJOB->VEZES+1)+ STR0017 ),"JOB "+cNomeJob,cUserName)  //"ERRO","Falha na Procedure para a conta ",". Serao feitas mais "," tentativas."
				REPLACE TMPJOB->SITUAC  WITH "1"
				REPLACE TMPJOB->VEZES WITH TMPJOB->VEZES + 1
				IF TMPJOB->VEZES > __TENTATIVAS
					// se tentou mais que 5 vezes preenche os campos com os dados do erro
					REPLACE TMPJOB->FIM 	WITH Time()
					REPLACE TMPJOB->DURACAO WITH ElapTime(TMPJOB->INICIO, TMPJOB->FIM)
					REPLACE TMPJOB->SITUAC  WITH "3"
				Endif
			Endif
	
			FKCOMMIT()	
		Endif

		// Solta locks do JOB e do CT1
		If lLocked
			TMPJOB->( DbRunLock(Recno()) )
		//	CT1->( dbrunlock() )
			CT1MUnlock()
		Endif
		FKCOMMIT()	
	Endif
	dbSelectArea( "TMPJOB" )
	DbSkip()
	If EOF()             
		// Bateu em EOF, mas houveram registros "pulados" na base ... 
		// ou em processamento por outro job, ou por mim mesmo
		CTB192Proc( nTipoLog,STR0001,TConout(STR0018),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Verificando pendencias..."
		Sleep(1000)
		cNextFil	:=	GetNextFil(cArquivo)
		TConout("NEXT FIL/"+CnOMEjob +CNEXTFIL)
		If !Empty(cNextFil)
			cFilAnt	:=	cNextFil
			dbSelectArea( "TMPJOB" )
			SET FILTER TO
			DbSetFilter( {|| &("(TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0') .And. '"+cFilAnt+"' == TMPJOB->FILPROC") },"(TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0') .And. '"+cFilAnt+"' == TMPJOB->FILPROC")
			Tconout("Filter : (TMPJOB->SITUAC == '1' .Or. TMPJOB->SITUAC == '0') .And. '"+cFilAnt+"' == TMPJOB->FILPROC")
			lProcNext	:=	.T.
			CTB192Proc( nTipoLog,STR0001,TConout(STR0019+cNextFil+"."),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Inicio processo filial "
		Endif         
		TMPJOB->( DbGotop() )
		//Garante que entre no Loop novamente, mesmo estando em EOF para voltar a passar por aqui
	EndIf                                                               
EndDo
dbSelectArea( "TMPJOB" )
dbCloseArea()
CTB192Proc( nTipoLog,STR0001,TConout(STR0020),"JOB "+cNomeJob,cUserName)  //"MENSAGEM","Fim do processo. Sem pendencias."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for manual limpa o que foi carregado					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CTB192Proc( nTipoLog,STR0001,STR0021+cNomeJob,"JOB "+cNomeJob,cUserName) //"MENSAGEM",'Finalizado  JOB'

If ! lManual
	RpcClearEnv()
EndIf	

//END SEQUENCE

//ErrorBlock( bErrBlock )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  STATUS 3 - Processamento finalizado com sucesso			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutGlbValue( cNomeJob, "3" )


cHoraFim := Time()
cDuracao := ElapTime( cHoraIni, cHoraFim )


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ProcCTB020ºAutor  ³Microsiga           º Data ³  01/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                					          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - Controladoria - CTB                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcCTB020(lCusto, lItem, lClvl, cFilExec, dDataIni, dDataFim, cMoedaEsp, cMoeda, cTpSald, nFkInUse, lDelFisico, cConta, nSomaProc, cNomeJob, cMV_SOMA )
Local lRet := .F.
Local aResult
Private cCTB165  := IIF(FindFunction("GetSPName"), GetSPName("CTB165","07"), "CTB165")
Default nSomaProc	:=	0  
// Verifica se a procedure esta compilada no banco de dados
///*ver ID !!!!!
If !ExistProc( cCTB165 , VerIDProc() )
  	CTB192Proc( nTipoLog,STR0014,Tconout(STR0022),"JOB "+cNomeJob,cUserName)  //"ERRO","Procedure CTB165 nao encontrada."
Else          
	aResult := TCSPEXEC( xProcedures(cCTB165),;
							Iif(lCusto,'1','0'),;
							Iif(lItem,'1','0'),;
							Iif(lClVl,'1','0'),;
							cFilExec,;
							Dtos(dDataIni),;
							Dtos(dDataFim),;
							cMoedaEsp,;
							cMoeda,;
							cTpSald,;
							If(nFKInUse > 0, '1' , '0' ),;
							If(lDelFisico, '1', '0'),;
							cConta,;
							cMV_SOMA)

	IF Len( aResult ) > 0 .And.  ( ValType( aResult[1] ) == "C" )
		lRet := aResult[1] == '1'
	Else
		lRet := .F.
		CTB192Proc( nTipoLog,STR0014,TConOut( STR0023 ),"JOB "+cNomeJob,cUserName)  //"ERRO","Erro no retorno da procedure."
	Endif
EndIf							

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerIDProc ³ Autor ³ Marcelo Pimentel      ³ Data ³24.07.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Identifica a sequencia de controle do fonte ADVPL com a     ³±±
±±³          ³stored procedure, qualquer alteracao que envolva diretamente³±±
±±³          ³a stored procedure a variavel sera incrementada.            ³±±
±±³          ³Procedure CTB165                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
Static Function VerIDProc()
Return '010'


Static function TConout(cMsg)
cMsg	:="["+Str(ThreadId(),10)+"] "+cMsg
If lDebug
	Conout( cMsg)
Endif
PtInternal(1,cMsg)
Return cMsg


Static Function GetNextFil(cArquivo)
Local cQryCta	:=	""
Local cNextAlias	:=	GetNextAlias()
Local cNextFil		:=	""

cQryCta	:=	" SELECT MIN(FILPROC) FILIAL , COUNT(*) CONTA  FROM "+cArquivo
cQryCta	+=	"   WHERE SITUAC in ('0','1') "
cQryCta	+=	"   AND D_E_L_E_T_ =' ' "
cQryCta	+=	"   HAVING COUNT(*) > 0 "
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryCta), cNextAlias, .F., .T.)
If !Eof()
	cNextFil	:=	FILIAL
Endif
DbCloseArea()
Return cNextFil                                                              

