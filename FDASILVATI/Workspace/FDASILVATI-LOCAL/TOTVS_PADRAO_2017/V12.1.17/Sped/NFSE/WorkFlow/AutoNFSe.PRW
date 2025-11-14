#INCLUDE "XMLXFUN.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"   
#INCLUDE "FILEIO.CH" 
#INCLUDE "APWIZARD.CH" 
#INCLUDE "spednfe.ch"
#INCLUDE "Fisa022.ch"
#INCLUDE "PARMTYPE.CH" 
#DEFINE MAXJOBNOAR 20

//--------------------------------------------------------------
/*/{Protheus.doc} autoNfse001
job para transmissão automatica de nototas de servico para o TSS 

@author Renato Nagib
@since 21/11/2011
@version 1.0 

/*/
//--------------------------------------------------------------
MAIN Function AutoNfSe001()  

	Local aParams		:= ReadInfo()
	Local aJobWS		:= {}
	Local cAtivo		:= ""
	Local cNFSeJOB_WF	:= GetSrvProfString("NFSEJOB_WF","")
	Local lJobOn      	:=  File("autonfse.cfg")
	Local lOnDemand  	:=  .F.
	Local nX			:=	0
	Local nY			:=	0

	Private	__lPyme	:=	.F.	// EXISTBLOCK E EXECBLOCK

	If lJobOn .And. Len(aParams)>0
		
		While !KillApp()
			cHoraIni   := "00:00:01"
			cHoraFim   := "23:59:59"
			cAtivo     := "ON"
			
			//Verifica se a Rotina deve ser executada
			
			aJobWs:=Separa(cNFSeJOB_WF)
			
			For nX:=1 To Len(aJobWs)
				If cAtivo == "ON"
					For nY:=1 To Len(aParams)						
						//Cria o ambiente para a empresa a ser processada					
						RpcSetType(3)
						PREPARE ENVIRONMENT EMPRESA aParams[Ny][1] FILIAL aParams[Ny][2] MODULO "FAT" TABLES "SF1","SF2","SD1","SD2","SB1","SB5","SF3","SF4"
	                    If lOnDemand .And. cNFSeJOB_WF $ "1|0|ALL"
							StartJob("AutoJobNfse",GetEnvServer(),.F.,aParams[Ny][1],aParams[Ny][2],aParams[Ny][3],aParams[Ny][4],aParams[Ny][5],aParams[Ny][6],aParams[Ny][7],aJobWs[nX])
						Else
							AutoJobNfse(aParams[Ny][1],aParams[Ny][2],aParams[Ny][3],aParams[Ny][4],Padr(aParams[Ny][5],3),aParams[Ny][6],aParams[Ny][7],aJobWs[nX],Val(aParams[Ny][8]),Val(aParams[Ny][9]))
						Endif
																	
						// Encerra o ambiente                                                 
						RESET ENVIRONMENT						

						//Espera                                                             						
//						If nX == 1
//							Sleep(10000 * Val(aParams[Ny][3]))
//						Else
//							Sleep(1000 * Val(aParams[Ny][3]))
//						EndIf
					Next nY
				EndIf
			Next nX
	/*
			For nX := 0 To nSleepJob
				Sleep(1000)
				If KillApp()
					Exit
				EndIf
			Next nX
	*/
			If KillApp()
				Exit
			EndIf
		EndDo
	Else
		ConOut("AUTONFSE --> OFF")
	EndIf

Return

//--------------------------------------------------------------
/*/{Protheus.doc} AutoJobNfse
Job das nototas de servico para o TSS

@author Renato Nagib
@since 21/11/2011
@version 1.0 

@param		cEmpresa -Empresa a ser considerada para o processamento das notas
            cFilProc -Filial a ser considerada para o processamento das notas
            cWait    -Intervalo de tempo em segundos para a transmissao da notas
            cOpc     -Padrao 1
            cSerie   -Serie das notas fiscais a serem processadas
            cNotaIni -Numero inicial a ser considerado
            cNotaFim -Numero Final a ser considerado

@return nenhum		
/*/
//--------------------------------------------------------------
Static Function AutoJobNfse(cEmpresa,cFilProc,cWait,cOpc,cSerie,cNotaIni,cNotaFim,cJob,nMaxMon,nMaxtrans)

	Local aArea			:= GetArea()
	Local aPerg			:= {}
	Local aParam			:= {Space(TamSX3("F2_SERIE")[1]),Space(TamSX3("F2_DOC")[1]),Space(TamSX3("F2_DOC")[1])}
	Local aMonitor		:= {Array(10)}
	Local cParNfseRem		:= SM0->M0_CODIGO+SM0->M0_CODFIL+"AUTONFSEREM"
	Local cNotasOk		:= ""
	Local cLabel         := ""
	Local cCodMun			:= Alltrim(SM0->M0_CODMUN)
	Private cIdEnt		:= GetAutoIdEnt()
	Private cEntSai		:= "1"
	Private cURL			:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Private cAliasSF3Rec	:= GetNextAlias()
	Default nMaxMon		:= 100
	Default nMaxTrans		:= 1000

	PARAMTYPE 1 VAR cEmpresa	AS CHARACTER
	PARAMTYPE 2 VAR cFilProc	AS CHARACTER
	PARAMTYPE 3 VAR cWait	AS CHARACTER	OPTIONAL DEFAULT ""
	PARAMTYPE 4 VAR cOpc		AS CHARACTER	OPTIONAL DEFAULT ""
	PARAMTYPE 5 VAR cSerie	AS CHARACTER
	PARAMTYPE 6 VAR cNotaIni	AS CHARACTER
	PARAMTYPE 7 VAR cNotaFim	AS CHARACTER

	If cSerie == Nil
		MV_PAR01 := aParam[01] := PadR(ParamLoad(cParNfseRem,aPerg,1,aParam[01]),TamX3("F2_SERIE"	)[1])
		MV_PAR02 := aParam[02] := PadR(ParamLoad(cParNfseRem,aPerg,2,aParam[02]),TamX3("F2_DOC"		)[1])
		MV_PAR03 := aParam[03] := PadR(ParamLoad(cParNfseRem,aPerg,3,aParam[03]),TamX3("F2_DOC"		)[1])
	Else
		MV_PAR01 := aParam[01] := cSerie
		MV_PAR02 := aParam[02] := cNotaIni
		MV_PAR03 := aParam[03] := cNotaFim
	EndIf
		
	cLabel := IIF (cIdEnt == "000000" ,"Empresa: " + cEmpresa + " - " +"Filial: "+cFilProc,"Empresa: " + cEmpresa + " - " +"Filial: "+ cFilProc + "IdEnt :" + cIdEnt )

	If !Empty(cIdEnt)


		If cJob == "1"  .OR. Alltrim (Upper(cJob)) == "ALL"//transmissao
			Conout("[JOB  ]["+cLabel+"] - Iniciando transmissao NFS-e!")
			Fisa022Trs(cCodMun,aParam[1],aParam[2],aParam[3],,,@cNotasOk,,,,,,.T.,nMaxTrans,/*cGravaDest*/,/*lUsaColab*/,/*lNFTE*/, cEntSai)
			Conout("[JOB  ]["+cLabel+"] Transmissoes: "+Char(13)+Char(10)+Alltrim(cNotasOk))
			cNotasOk:=""
		EndIf

		If cJob == "2"  .OR. Alltrim (Upper(cJob)) == "ALL"//Monitoramento
			Conout("[JOB  ]["+cLabel+"] - Iniciando o monitoramento NFS-e!")
			Fisa022Mon(aParam[1] ,aParam[2]  ,aParam[3] ,@aMonitor  ,nMaxMon ,@cNotasOk )
			Conout("[JOB  ]["+cLabel+"] Monitor: "+CHR(10)+CHR(13)+Alltrim(cNotasOk))
		EndIf

		If cJob == "3"  .OR. Alltrim (Upper(cJob)) == "ALL"//Cancelamento
			Conout("[JOB  ]["+cLabel+"] - Iniciando Cancelamento NFS-e!")
			Fisa022Canc(.T.,@cNotasOk,aParam)
			Conout("[JOB  ]["+cLabel+"] Cancelamentos: "+Char(13)+Char(10)+Alltrim(cNotasOk))
			cNotasOk:=""
		EndIF

	EndIf

	RestArea(aArea)
Return

//---------------------------------------------------------------
/*/{Protheus.doc} Fisa022Mon
Obtem o codigo da entidade apos enviar o post para o Totvs Service

@author Cleiton Genuino
@since 22/07/2016
@version 1.0

@param aParam[01] := MV_PAR01 //Serie
@param aParam[02] := MV_PAR02 //Nota inicial
@param aParam[03] := MV_PAR03 //Nota final

@return nenhum
/*/
//-----------------------------------------------------------------------
Function Fisa022Mon(MV_PAR01 ,MV_PAR02 ,MV_PAR03 ,aMonitor  ,nMaxMon ,cNotasOk,lStarJob )

	Local aArea			:= GetArea()
	Local nx             := 0
	Local cF3_CODRSEF		:= ""
	Local cCodcanc		:= ""
	Local nConta			:= 0
	Local aParam			:= {Space(TamSX3("F2_SERIE")[1]),Space(TamSX3("F2_DOC")[1]),Space(TamSX3("F2_DOC")[1])}
	Local cAliasSF3Rec	:= GetNextAlias()
	Private cIdEnt		:= GetAutoIdEnt()
	Default aMonitor		:= {Array(6)}
	Default cNotasOk		:= ""
	Default nMaxMon		:= 100
	Default lStarJob     := .F.

			aParam[01] := MV_PAR01  //MV_PAR01 Serie
			aParam[02] := MV_PAR02  //MV_PAR02 Nota inicial
			aParam[03] := MV_PAR03  //MV_PAR03 Nota final

			cF3_CODRSEF:="%'T'%"
			cCodcanc:="%'C'%"

If lStarJob
				aParam[1]:= MV_PAR01
				aParam[2]:= MV_PAR02
				aParam[3]:= MV_PAR03
				 //Chamado monitor de notas
				 If Findfunction ("WsNFSeMnt")
						WsNFSeMnt(cIdEnt,aParam,,@aMonitor)
				 Else
					 conout ("Função WsNFSeMnt não encontrada atualizar o fonte  Fisa022")
				 EndIf

				For nx := 1 To len (aMonitor)
					Conout(Alltrim(aMonitor[nx][2])+"-"+Alltrim(aMonitor[nx][6]))
					cNotasOk := cValToChar(nConta++)
				Next
Else


			BeginSql Alias cAliasSF3Rec
				SELECT	MIN(R_E_C_N_O_) AS REC
				FROM %Table:SF3% SF3
				WHERE
				SF3.F3_FILIAL = %xFilial:SF3% AND
				SF3.F3_SERIE = %Exp:aParam[1]% AND
				SF3.F3_NFISCAL >= %Exp:aParam[2]% AND
				SF3.F3_NFISCAL <= %Exp:aParam[3]% AND
				SF3.F3_CODRSEF = 'T'
				OR( SF3.F3_CODRSEF <> ' ' AND SF3.F3_CODRET = 'T' ) 
				OR(SF3.F3_CODRSEF ='C' AND SF3.F3_CODRET='111')
				AND %notdel%
			EndSql
			If Empty(nMaxMon)
				nMaxMon:=100
			EndIf
            nRecIni:=(cAliasSF3Rec)->REC
            nRecfin:=nRecIni+nMaxMon
            (cAliasSF3Rec)->(dbCloseArea())

            cAliasSF3:=GetNextAlias()

			BeginSql Alias cAliasSF3
				SELECT	SF3.F3_NFISCAL,SF3.F3_CODRSEF,SF3.F3_CODRET,R_E_C_N_O_
				FROM %Table:SF3% SF3
				WHERE
				SF3.F3_FILIAL = %xFilial:SF3% AND
				SF3.F3_SERIE = %Exp:aParam[1]% AND
				SF3.F3_NFISCAL >= %Exp:aParam[2]% AND
				SF3.F3_NFISCAL <= %Exp:aParam[3]% AND
				SF3.F3_CODRSEF = 'T'				
			 	OR( SF3.F3_CODRSEF <> ' ' AND SF3.F3_CODRET = 'T' ) 
			 	OR(SF3.F3_CODRSEF ='C' AND SF3.F3_CODRET='111')				
				AND (R_E_C_N_O_  BETWEEN  %Exp:nRecIni% AND %Exp:nRecFin%)
				AND %notdel%
			EndSql

			autoNfseMsg ("[Query Monitoramento  ] "+ getlastquery()[2],.F.)

			While (cAliasSF3)->(!Eof())
	            aParam[2]:= MV_PAR02:=(cAliasSF3)->F3_NFISCAL
	            aParam[3]:= MV_PAR03:=(cAliasSF3)->F3_NFISCAL
				 //Chamado monitor de notas
				 If Findfunction ("WsNFSeMnt")
						WsNFSeMnt(cIdEnt,aParam,,@aMonitor)
				 Else
					 conout ("Função WsNFSeMnt não encontrada atualizar o fonte  Fisa022")
				 EndIf

				If !Empty(aMonitor)
					Conout(Alltrim(aMonitor[1][2])+"-"+Alltrim(aMonitor[1][6]))
					cNotasOk := cValToChar(nConta++)
				EndIf
				(cAliasSF3)->(dbSkip())
			End
			(cAliasSF3)->(dbCloseArea())
EndIf
RestArea(aArea)

Return aMonitor
//---------------------------------------------------------------
/*/{Protheus.doc} GetIdEnt
Obtem o codigo da entidade apos enviar o post para o Totvs Service

@author Renato Nagib
@since 21/11/2011
@version 1.0 

@param		nenhum
			  
@return cIdEnt		Entidade
/*/
//-----------------------------------------------------------------------
Function GetAutoIdEnt(cError)
Local cIdEnt 	  := ""
Local lUsaColab := UsaColaboracao("3")
Default cError  := ""

IF lUsaColab
	if !( ColCheckUpd() )
		Aviso("SPED","UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 3.0",{STR0114},3)
	else
		cIdEnt := "000000"
	endif
Else
		if isConnTSS(@cError) // Verifica a conexão do TSS antes de iniciar o processo de validação da entidade
			cIdEnt := getCfgEntidade(@cError)
		else
			autoNfseMsg( CRLF + " *** Verifique a conexao do TSS com o ERP *** " + CRLF+ cError )
		endif
EndIF


Return(cIdEnt)
//-----------------------------------------------------------------------
/*/{Protheus.doc} ReadInfo
Funcao de Leitura do arquivo de configuracao para processamento do JOB

@author Renato Nagib
@since 21/11/2011
@version 1.0 

@param		nenhum
			  
@return		aInfo	Array com com os parametro  para o processamento
					[x][1] - Empresa
					[x][2] - Filial
					[x][3] - Espera em segundos
					[x][4] - Modo de execucao(fixo 1) 
					[x][5] - Serie das nota a serem enviadas
					[x][6] - Nota inicial a ser procesada 
					[x][7] - Nota Final a ser procesada
/*/
//-----------------------------------------------------------------------
Static Function ReadInfo()

	Local aInfo := {}
	Local aDados:= {}
	Local cLinha:= ""           
	Local lBreak:= .F.
	
	If File("autonfse.cfg")
		If FT_FUse("autonfse.cfg")<> -1
			FT_FGOTOP()
	        While !lBreak
				cLinha := FT_FREADLN()
	            If Empty(cLinha)
	           		lBreak:= .T.
	            Else
		            aDados := Separa(cLinha,",",.T.)
		            AADD(aInfo,aDados)
					FT_FSKIP()
				EndIf
			EndDo
			FT_FUSE()		
		EndIf
	EndIf

Return(aInfo)                                                               

 //--------------------------------------------------------------
 /*/{Protheus.doc} CFGautonfs
 Monta arquivo de configuracao para AutoNfe.

@author Renato Nagib
@since 21/11/2011
@version 1.0 

/*/
//--------------------------------------------------------------
Main Function CFGautonfs()

	Local aSay    := {}
	Local aButton := {}
	
	Local cCadastro	:= OemToAnsi("Configuração da Transmissão Automatica de NFS-e" )
	Local nOpcao	:= 0
	Local cPerg		:= "AUTONFSE"
	
	ValidPerg(cPerg)
	Pergunte(cPerg,.F.)
	
	aAdd(aSay,"  ")
	aAdd(aSay,"        Este programa tem o objetivo de configurar os parâmetros para a .")
	aAdd(aSay,"        Transmissão Automatica de NFS-e . ")
	
//	aAdd(aButton, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButton, { 1,.T.,{|o| nOpcao := 1, o:oWnd:End() }} )
	aAdd(aButton, { 2,.T.,{|| FechaBatch() }} )
	FormBatch( cCadastro, aSay, aButton )
		
	If nOpcao == 1
		MsgRun("Aguarde","Carregando arquivo...",{|| 	GoCfgFile()})
		TXT->(DbCloseArea())
	Endif
	
Return()

//--------------------------------------------------------------
/*/{Protheus.doc} GoCfgFile
Rotina auxiliar para geração do VT.

@author Renato Nagib
@since 21/11/2011
@version 1.0 

/*/
//--------------------------------------------------------------
Static Function GoCfgFile()
	

	Local aHead		:= {}
	Local aCampos	:= {}                             
	Local aCols1	:= {} 
	Local aCols2	:= {} 
	Local aCols3	:= {} 
	Local aCols4	:= {} 
	Local aCols5	:= {} 
	Local aCols6	:= {}
	Local aParams	:= {}
	Local aStatusJob:={	}
	Local aJob		:={{"1","Ativar",.F.},{"2","Ativar",.F.},{"3","Ativar",.F.},{"ALL","Ativar",.F.}}
	Local nX		:= 0
	Local nOpc		:= GD_INSERT+GD_DELETE+GD_UPDATE

	Private ALTERA		:= .F.
	Private aPageCtrl1	:= {"Configuração","Serviço"}
	Private DELETA		:= .F.
	Private INCLUI		:= .F.
	Private oDlg
	Private oPageCtrl1
	Private VISUAL		:= .F.
	
	GetInfAuto(@aParams,1,@aJob)

	aAdd(aCampos,{'TXT_EMP'     ,'C',002,0})
	aAdd(aCampos,{'TXT_FILIAL'  ,'C',012,0})
	aAdd(aCampos,{'TXT_TEMPO'   ,'C',003,0})
	aAdd(aCampos,{'TXT_MODO'    ,'C',001,0})
	aAdd(aCampos,{'TXT_SERIE'   ,'C',003,0})
	aAdd(aCampos,{'TXT_NFINI'   ,'C',009,0})
	aAdd(aCampos,{'TXT_NFFIM'   ,'C',009,0})
	aAdd(aCampos,{'MAX_MON'  	,'C',004,0})
	aAdd(aCampos,{'MAX_TRANS'  	,'C',004,0})
	aAdd(aCampos,{'TXT_FOLDER'  ,'C',001,0})

    cArqTXT:= CriaTrab(aCampos,.T.)
	
	DbUseArea(.T.,,cArqTXT,"TXT",.F.,.F.)    
	
	// Importa o Arquivo Separando os campos por Virgula
	if File(MV_PAR01)
		APPEND FROM &MV_PAR01 DELIMITED WITH CHARACTER ,
	
		// Carrega aHead       
		Aadd(aHead,{'Empresa      ','TXT_EMP'    ,'@!' ,2  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'Filial       ','TXT_FILIAL' ,'@!' ,12  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'Tempo        ','TXT_TEMPO'  ,'999',3  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'Modo         ','TXT_MODO'   ,'9'  ,1  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'Serie        ','TXT_SERIE'  ,'@!' ,3  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'NF Inicial   ','TXT_NFINI'  ,'@!' ,9  ,0, '','€€€€€€€€€€€€€€ ','C','',''})
		Aadd(aHead,{'NF Final     ','TXT_NFFIM'  ,'@!' ,9  ,0, '','€€€€€€€€€€€€€€ ','C','',''})	
		Aadd(aHead,{'Max Monitor  ','MAX_MON'	 ,'@!' ,9  ,0, '','€€€€€€€€€€€€€€ ','C','',''})	
		Aadd(aHead,{'Max Trans    ','MAX_TRANS'  ,'@!' ,9  ,0, '','€€€€€€€€€€€€€€ ','C','',''})		
		DbSelectArea('TXT')
		DbGotop()
		               
		While !Eof()
			Aadd(aCols1,{TXT_EMP,TXT_FILIAL,TXT_TEMPO,TXT_MODO,TXT_SERIE,TXT_NFINI,TXT_NFFIM,MAX_MON,MAX_TRANS,.F.})
			DbSkip()
		EndDo
			
		DEFINE MSDIALOG oDlg TITLE "Configuração da AutoNfs-e" FROM 178,181 TO 532,717 PIXEL
		
		// Cria os Folders
		oPageCtrl1	:= TFolder():New(002,002,aPageCtrl1,{},oDlg,,,,.T.,.F.,266,149,)
		
		// Cria os Botoes
		@ 158,228 Button "OK"      Size 037,012 PIXEL OF oDlg ACTION (nOpca := 1, oDlg:End())
		@ 158,186 Button "Cancela" Size 037,012 PIXEL OF oDlg ACTION (nOpca := 0, oDlg:End())
	
		// Chamada da GetDados
	    oGet1 := MsNewGetDados():New(000,000, oPageCtrl1:aDialogs[1]:nClientHeight/2,oPageCtrl1:aDialogs[1]:nClientWidth/2,nOpc,,,,,,9999,,,,oPageCtrl1:aDialogs[1],aHead,aCols1)
		
		@ 05, 10 SAY "Serviço de Transmissão Automatica"  SIZE  165, 8 PIXEL OF oPageCtrl1:aDialogs[2]
		                                                                       
		@ 35, 55 CHECKBOX oTrans VAR aJob[1][3]	PROMPT "transmissao :"+aJob[1][2]	SIZE 90, 10 OF oPageCtrl1:aDialogs[2] PIXEL
		@ 45, 55 CHECKBOX oTrans VAR aJob[2][3]	PROMPT "monitor     :"+aJob[2][2]	SIZE 90, 10 OF oPageCtrl1:aDialogs[2] PIXEL
		@ 55, 55 CHECKBOX oTrans VAR aJob[3][3]	PROMPT "Cancelamento:"+aJob[3][2]	SIZE 90, 10 OF oPageCtrl1:aDialogs[2] PIXEL
	//	@ 65, 55 CHECKBOX oTrans VAR aJob[4][3]	PROMPT "Log Monitor :"+aJob[4][2]	SIZE 90, 10 OF oPageCtrl1:aDialogs[2] PIXEL	
		@ 65, 55 CHECKBOX oTrans VAR aJob[4][3]	PROMPT "Todos       :"+aJob[4][2]	SIZE 90, 10 OF oPageCtrl1:aDialogs[2] PIXEL
	
	
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT (nOpca := 0,.T.)
	    
		If nOpca == 1
			GetInfAuto(@aParams,2,@aJob)
		    GeraNvoArq()                                                                                                                      
		EndIf
	else
		MsgAlert ("Arquivo 'autonfse.cfg' não encontrado na system.")
		Return(.F.)
		
	endif
		
Return(.T.) 

//--------------------------------------------------------------
/*/{Protheus.doc} GeraNvoArq
Rotina auxiliar para geração do arquivo autonf.cfg . 

@author Renato Nagib
@since 21/11/2011
@version 1.0 

@return .T.
/*/
//--------------------------------------------------------------
Static Function GeraNvoArq()
	
	Local cArq  := Substr(Alltrim(MV_PAR01),1,Len(Alltrim(MV_PAR01))-3)+"0"+SM0->M0_CODFIL
	Local cEOL  := CHR(13)+CHR(10)
	Local i     := 0	

	If File(cArq)
		Delete File &(cArq)
	Endif

	RENAME (Alltrim(MV_PAR01)) To (cArq)
                                 
 	If File(MV_PAR01)
		Delete File &(MV_PAR01)
	Endif
	
	_cArqTXT := fCreate(MV_PAR01)
		
	For i:=1 to Len(oGet1:aCols)
		If !oGet1:aCols[i,10]
			fWrite( _cArqTXT ,;
			oGet1:aCols[i,1] +","+ ;
			oGet1:aCols[i,2] +","+ ;
			oGet1:aCols[i,3] +","+ ;
			oGet1:aCols[i,4] +","+ ;
			oGet1:aCols[i,5] +","+ ;
			oGet1:aCols[i,6] +","+ ;															
			oGet1:aCols[i,7] +","+ ;
			oGet1:aCols[i,8] +","+ ;
			oGet1:aCols[i,9] + cEOL )
			
		EndIf
	Next

    FClose(_cArqTXT) 
    
    If File(MV_PAR01)
		//	MsgInfo('Alteração efetuada com sucesso.')
	    Aviso("AUTONFSE","Alterações efetuadas com sucesso."+CRLF+" Para que os novos parametros entrem em vigor é necessária a reinicialização do Server do Protheus.",{"OK"},3)
    EndIf		
    
Return(.T.)

//--------------------------------------------------------------
/*/{Protheus.doc} ValidPerg
Cria as perguntas do programa no dicionario de perguntas

@author Renato Nagib
@since 21/11/2011
@version 1.0 

@param cPerg -Grupo de perguntas utilizado para a localizacao do arquivo de configuracao
/*/
//--------------------------------------------------------------
Static Function ValidPerg(cPerg)

	Local cStartPath  := GetSrvProfString("StartPath","")
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	DbGoTop()
	
	cPerg := PADR(cStartPath+"autonfse.cfg",8)
	
	//PutSx1(cPerg,"01","Local do Arquivo ","Local do Arquivo ","Local do Arquivo ","mv_ch1","C",60,0,0,"G","NaoVazio","DIR","","","mv_par01","","","",cStartPath+"autonfse.cfg","","","","","","","","","","","","","","","","","","DIR","")

Return()
 
//--------------------------------------------------------------
/*/{Protheus.doc} GetInfAuto
Cria as perguntas do programa no dicionario de perguntas

@author Renato Nagib
@since 21/11/2011
@version 1.0 
@param	aParams -parametros da configuracao da transmissao da nfse
		nTipo	-	1=carrega  2= inclui info 3= apaga (informacoes)
		aJob	-	Informaçoes do status dos jobs
/*/
//--------------------------------------------------------------
Static Function GetInfAuto(aParams,nTipo,aJob)

	Local aNewJob:=aClone(aJob)	
	Local cConteudo 	:= ""
	Local cSepara 	:= ""
	Local cEnvironment:=""
	Local cJobConfig	:=GetSrvProfString("NFSEJOB_WF","")
	Local nJ:=0
	Local nC:=0

	Default aParams		:= {}
	Default nTipo		:= 1

//	PARAMTYPE 3 VAR aJob	AS ARRAY 
	cConteudo:= GetPvProfString('ONSTART','JOBS',"",GetAdv97())
	cEnvironment:=GetEnvServer()	
	
	If !Empty(cConteudo)
		cSepara :=","
	EndIf
	
	If nTipo == 1
		If !Empty(cJobConfig)		
			aSepara:=Separa(cJobConfig,",")		
		Else      
			aSepara:={}
		EndIF 

		For nJ:=1 To Len(aJob)
			If AScan(aSepara,{|X| X == aJob[nJ][1]}) > 0
				aJob[nJ][2]:="Desativar"					
			Else
				aJob[nJ][2]:="Ativar"									
			EndIf				
		Next
	Else
		For nJ:=1 To Len(aJob)		
			If aJob[nJ][3]  
				If At(aJob[nJ][1],cJobConfig)== 0
					If !Empty(cJobConfig)
						cJobConfig+=","
					EndIf                             
					cJobConfig+=aJob[nJ][1]
					aJob[nJ][2]:="Desativar"
				Else			
					cJobConfig:=""				
					For nC:=1 To len(aJob)
				 		If nJ <> nC .And. aJob[nC][2] == "Desativar"   
							If !Empty(cJobConfig)
								cJobConfig+=","							
							EndIF
							cJobConfig+=aJob[nC][1]    						
					    EndIf
					Next
					aJob[nJ][2]:="Ativar"
				EndIF
			EndIf
		Next		
	    WritePProString(cEnvironment,"NFSEJOB_WF",cJobConfig,GetAdv97())
	EndIf    

	If nTipo == 2

		If "AUTO_NFSE" $ cConteudo  .And. !Empty(cJobConfig)  
			WritePProString('AUTO_NFSE','MAIN','AUTONFSE001',GetAdv97())
			WritePProString('AUTO_NFSE','ENVIRONMENT',GetEnvServer(),GetAdv97())	    
	    ElseIf "AUTO_NFSE" $ cConteudo .And. Empty(cJobConfig)  
		    //WriteSrvProString
			WritePProString('ONSTART'    ,'JOBS'      ,StrTran(cConteudo,"AUTO_NFSE",""),GetAdv97())
			WritePProString(cEnvironment ,"NFSEJOB_WF",""                              ,GetAdv97())
		ElseIf !("AUTO_NFSE") $ cConteudo .And. !Empty(cJobConfig)  
			WritePProString('ONSTART','JOBS',cConteudo+cSepara+"AUTO_NFSE",GetAdv97())
			WritePProString('AUTO_NFSE','MAIN','AUTONFSE001',GetAdv97())
			WritePProString('AUTO_NFSE','ENVIRONMENT',GetEnvServer(),GetAdv97())
		ElseIf !("AUTO_NFSE") $ cConteudo .And. Empty(cJobConfig)  
			WritePProString('AUTO_NFSE','MAIN','AUTONFSE001',GetAdv97())
			WritePProString('AUTO_NFSE','ENVIRONMENT',GetEnvServer(),GetAdv97())		
			WritePProString('ONSTART','JOBS',"",GetAdv97())
		EndIf			        		   				
	EndIf
	
	Aadd(aParams,{'ONSTART' ,cConteudo,Iif("AUTO_NFSE" $ cConteudo,"ATIVO","INATIVO"),aJob[1][2],aJob[2][2],aJob[3][2]/*,aJob[4][2]*/})
	If(Type("oPageCtrl1") <>"U", oPageCtrl1:Refresh(),"")
Return()
