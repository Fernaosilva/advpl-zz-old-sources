#INCLUDE 'PROTHEUS.CH'

#DEFINE IDLETIME	20

STATIC __lConOutR	:= FindFunction( "CONOUTR" )
STATIC lDebug		:=	.F.

//Atualiza็ใo CTC e CT6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBSLDJOB บAutor  ณMicrosiga           บ Data ณ  xx/xx/xx   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function CTBSLDJOB2(aParams)

Local cEmpresa	:=	aParams[1]
Local cFilProc	:=	aParams[2]
Local lManual	:=	If(Len(aParams) >= 4, aParams[4], .F.)
Local lContinua	:=	.T.
Local nSecs			:=	Seconds()
Local nCiclo		:=		0
Local nMovs			:= 	0
Local l192			:=		.F.
Local aSM0
Local nContFil		:= 0 
Local cNomeJob		:= aParams[5]

If GETSRVPROFSTRING( "SuspendJobCTB" , "2"  ) <> "1" 

	If !lManual
		RpcSetType( 3 )
		RpcSetEnv( cEmpresa, cFilProc,,,'CTB' )	
	Endif

	DbSelectArea("CT7")
	DbSelectArea("CT4")
	DbSelectArea("CT3")
	DbSelectArea("CTI")		   
	DbSelectArea("CT6")
	DbSelectArea("CTC")

	If LockByName(cNomeJob,.T.,.F.,.T.) 
		aSM0	:= AdmAbreSM0()
		nCiclo	:=	0

		While lContinua .And. !KillApp()

			//Verificar se foi enviado comando para suspender o JOb do CTB
			If !CTBA192IsOn(cEmpresa) 
				DbSelectArea("CVO")   
				DbSetORder(1)
				nCiclo++

				ConoutA(cNomeJob+"-Recomecando : "+Alltrim(Str(nCiclo)) )

				nMovs	:=	0
				For nContFil := 1 to Len(aSM0)
					If KillApp()
						UnLockByName(cNomeJob ,.T., .F., .T. )
						FreeUsedCodes()
						Exit
					EndIf
					
					If aSM0[nContFil][SM0_GRPEMP] != cEmpresa 
						Loop
					EndIf
					
					DbSelectArea("CVO")
					If DbSeek(xFilial("CVO",aSM0[nContFil][SM0_CODFIL]))
						ConoutA(cNomeJob+"-Chamando procedure filial "+aSM0[nContFil][SM0_CODFIL])
					 	nSecs		:=	Seconds()
				  		nSecsIni	:=	Seconds()

						DbSelectArea("CVO")

						If Upper(Alltrim(tcGetDb())) == "INFORMIX"
							If TCSPExist("TX")
								tcSPExec("TX")
							EndIf
						End                

					 	aResult := TCSPEXEC( xProcedures('CTB150A'), xFilial("CVO",aSM0[nContFil][SM0_CODFIL]))
					 	
					 	//Retirado o TCSPEXEC("COMMIT") que estava for็ando a atualiza็ใo de saldo, devido a erro do Top

		   				If Empty(aResult).Or. aResult[1] = '0'    
		   			  		If Empty(aResult)
								ConoutA(cNomeJob+"-Erro na chamada do processo - Gravacao de Saldos - CTB150:"+TCSQLERROR())
							Else
								ConoutA(cNomeJob+"-ROLLBACK chamada do processo - Gravacao de Saldos - CTB150:"+TCSQLERROR())						
							Endif
							If Upper(Alltrim(tcGetDb())) != "INFORMIX"
								DISARMTRANSACTION()
							EndIf
						Else
							nSecsFim	:=	Seconds()
							//Se passou da meianoite
							If nSecsFim < nSecs
								nSecsFim	:=	nSecsFim + (60*60*24)
							Endif	
							nTimeProc:=	nSecsFim	- nSecsIni
							ConoutA(cNomeJob+"-Procedure executada em  "+StrZero(nTimeProc,6,2)+" Segundos.")		
						Endif
					Else
						ConoutA(cNomeJob+"-Sem pendencias para a filial "+ aSM0[nContFil][SM0_CODFIL])
					Endif				
				Next nContFil                                                                             

		  		nSecsAtu	:=	Seconds()

				//Se passou da meianoite
				If nSecsAtu < nSecs
					nSecsAtu	:=	nSecsAtu + (60*60*24)
				Endif	
				nTime			:=	nSecsAtu	- nSecs
				DbSelectArea('CVO' )  
				DbGoTop()
				lContinua	:= !EOF()

				If !lContinua .And.	nTime <= 60*IDLETIME //menos de meia hora
					lContinua	:=	.T.       
				Endif	

				Sleep(30000)
			Else
				l192	:=	.T.			 
				Exit
			Endif	
		Enddo

		If l192	
			ConoutA(cNomeJob+"-Finalizando JOB para iniciar o reprocessmamento de saldos CTBA192.")
			If KillApp()
				UnLockByName(cNameJob ,.T., .F., .T. )
				FreeUsedCodes()
			Else
				ConoutA(cNomeJob+"-Erro ao finalizar o job")
			EndIf
		ElseIf !KillApp()
			ConoutA(cNomeJob+"-Finalizando JOB depois de "+StrZero(IDLETIME,2)+" minutos sem atualizacoes na fila.")
		Else
			ConoutA(cNomeJob+"-Thread interrompida pelo administrador.")
		Endif
	Else
		Conout(cNomeJob + " - Nao foi possivel fazer o LOCKBYNAME.")	
	Endif
	
Else
	ConoutA(cNomeJob+"-Job suspenso (chave SuspendJobCTB do server) .")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConoutA   บAutor  ณMicrosiga           บ Data ณ  xx/xx/xx   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function ConoutA(cMsg,lLog)
Default lLog	:=	GetNewPar( 'MV_CTB192L' , .F. )
Default cMsg := ""

If Valtype(cMsg) # "C"
	cMsg := ""
Endif
 
cMsg := "THREAD: " + Alltrim(Str( ThreadId())) + "|Data: " + Dtoc(Date()) + " | " + Time()  + " | Usuario: " + Substr(cUsuario,1,6) + "| Processo: " + ProcName() + "| Proc. Anterior: " + ProcName(1) + "| Mensagem: " + cMsg

If lLog
	Conout( cMsg)
Endif

PtInternal(1,cMsg)

Return cMsg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณCTBA192IsOnบAutor  ณMicrosiga           บ Data ณ  xx/xx/xx   บฑฑ
ฑฑฬอออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBA192IsOn(cEmpresa,lPrende)
Local nIDJob	:=	1
Local nJobs		:=	GetNewPar( 'MV_CTB192J' , 5 )
Local nX		:=	0
Local lRet		:=	.F.                   

DEFAULT lPrende := .F.

lRet	:=	!LockByName('CTBA192_'+cEmpresa ,.T., .F., .T. )

If !lRet                                                    
	For nIDJob := 1 To nJobs
		If !LockByName('CTBA192_'+StrZero(nIdJob,2)+"_"+cEmpresa ,.T., .F., .T. )
			lRet	:=	.T.
			Exit
		Endif
	Next     
Endif

For nX := 1 To nIdJob - 1 
	UnLockByName('CTBA192_'+StrZero(nX,2)+"_"+cEmpresa ,.T., .F., .T. )
Next	

//Solta no fim para evitar que entre outra
If !lPrende
	UnLockByName('CTBA192_'+cEmpresa ,.T., .F., .T. )		
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBSLDJOB บAutor  ณMicrosiga           บ Data ณ  xx/xx/xx   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBA192Off(cEmpresa)

UnLockByName('CTBA192_'+cEmpresa ,.T., .F., .T. )

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAdmAbreSM0ณ Autor ณ Orizio                ณ Data ณ 22/01/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRetorna um array com as informacoes das filias das empresas ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AdmAbreSM0()
Local aArea			:= SM0->( GetArea() )
Local aAux			:= {}
Local aRetSM0		:= {}
Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

If lFWLoadSM0
	aRetSM0	:= FWLoadSM0()
Else
	DbSelectArea( "SM0" )
	SM0->( DbGoTop() )
	While SM0->( !Eof() )
		aAux := { 	SM0->M0_CODIGO,;
					IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
					"",;
					"",;
					"",;
					SM0->M0_NOME,;
					SM0->M0_FILIAL }

		aAdd( aRetSM0, aClone( aAux ) )
		SM0->( DbSkip() )
	End
EndIf

RestArea( aArea )
Return aRetSM0


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณCTBJobIsOnบAutor  ณMicrosiga           บ Data ณ  xx/xx/xx   บฑฑ
ฑฑฬอออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBJobIsOn(cNomeJob)
Local lRet	:=	.F.                   

Default cNomeJob := "JOB_CTB_SALDO2_" + cEmpAnt + cFilAnt 
conout("Verifiquei se o job estแ no ar. |" + Funname())

lRet := !LockByName(cNomeJob ,.T., .F., .T. )

If !lRet
	conout("Job nใo estแ no ar, livre para startar")
	UnLockByName(cNomeJob ,.T., .F., .T. )
EndIf

Return lRet
