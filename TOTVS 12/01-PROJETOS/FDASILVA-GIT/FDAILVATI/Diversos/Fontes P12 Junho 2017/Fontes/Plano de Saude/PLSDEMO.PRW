#INCLUDE "PLSDEMO.ch" 
#include "PROTHEUS.CH"

STATIC cChaveTab := "SAUDE"//chave das tabelas que serao geradas 
STATIC cPath     := "\TabelasBanco\"//diretorio aonde as tabelas serao geradas
STATIC cSenhaGer := "SAUDETAB201003"//senha de geracao do arquivo MZP
STATIC cDirRaiz  := "\TabelasBaseDemoSAUDE\"//caminho no servidor que serao descompactadas as tabelas 
STATIC cArqMZIP  := "SAUDEPROTHEUS.MZP"//nome do arquivo MZP 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SaudeTab³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PSAUDEEXP()
LOCAL aNome := {} 
LOCAL lOk 	:= .T. 
LOCAL cRet  := ""
LOCAL nI	:= 1
               
cLOCAL := AllTrim(Upper(GetPvProfString(GetEnvServer(), "LocalFiles", "ADS", GetADV97())))
Do Case
	Case cLOCAL == "ADS"
   		cExt := ".DBF"
	Case cLOCAL == "CTREE" 
		cExt := ".DTC"            
	OtherWise
		cExt := ".DBF"
EndCase

If ! MsgYesNo(STR0001 +cExt+ STR0002 +cPath+ "?") //"Confirma a geração em "###" das tabelas do banco na pasta"
   lOk := .F.
Endif

If lOk .and. !ExistDir(cPath)
	If MakeDir( cPath ) <> 0
		MsgStop(STR0003+cPath+STR0004) //"Diretorio "###" não encontrado e não foi possivel criá-lo."
   		lOk := .F.
	Endif
EndIf   

If lOk            

   	Processa({||UpdEmp2(cPath,cChaveTab,cExt)},STR0005,STR0006,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
   	
   	Processa({||fs_cpSx6(cPath,cChaveTab,cExt)},STR0005,STR0007,.F.) //"Processando"###"Aguarde, copiando SX6..."
	
	If MsgYesNo(STR0008+cPath+"] ?") //"Deseja compactar os arquivos gerados, no formato MZP, na pasta ["
		
		aNome := {}
		ADIR( cPath+"\*.*", aNome )
		
		For nI:=1 to Len(aNome)
			aNome[nI] := cPath+aNome[nI]
		Next                                   
		
		cRet := MsCompress ( aNome,cPath+cArqMZIP,cSenhaGer )
	   	
	   	If Empty(cRet)
	   		MsgStop(STR0009) //"Nao foi possivel compactar os arquivos. "
	   		lOk := .F.
		Endif 
		
	Endif
Endif

If lOk	
	MsgInfo(STR0010) //"Processamento concluido com sucesso"
Endif

Return          

static function UpdEmp2(cPath,cChaveTab,cExt) 
ProcRegua(SX2->(Reccount()))	 

	SX2->(DbGoTop())
	While !SX2->(Eof())
	
			IncProc(STR0011+SX2->X2_CHAVE+"] ["+upper(padr(alltrim(SX2->X2_NOME),20))+"]") //"Processando ["
			ProcessMessage()      
			//tratamento para pegar erros de dicionario
			If Select('ARQ1') > 0
				ARQ1->(dbCloseArea())
			Endif
			
		    dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
			If NetErr()  
				SX2->(DbSkip())
			    loop
			Else
				ARQ1->(dbCloseArea())
			Endif
			//fim tratamento
		    If ChkFile(SX2->X2_CHAVE) 
			    DbSelectArea(SX2->X2_CHAVE)
			    If MsSeek(xFilial(SX2->X2_CHAVE)) //SE TEM PELO MENOS UM REGISTRO
			     	If !File(cPath+SX2->X2_CHAVE+cChaveTab+cExt)
			     		Copy To &(cPath+SX2->X2_CHAVE+cChaveTab) For .T.
			    	Endif
			    Endif
			    (SX2->X2_CHAVE)->( dbClosearea() )        
			Endif
		
		SX2->(DbSkip())
	Enddo    
	
Return

/*
###################################################################################
###################################################################################
### Programa  # fs_vlrSx6     ### Autor #  Saude       ### Data #   15/05/2012  ###  
###################################################################################
### Descricao # Copia o conteudo do arquivo SX6 para posterior ajuste de param  ###
###################################################################################
### Parametro #                                                                 ###
###################################################################################
### Retorno   #                                                                 ###
###################################################################################
### Uso       # GH                                                              ###
###################################################################################
*/  
static function fs_cpSx6(cPath,cChaveTab,cExt)
local aArea := getArea()

DbSelectArea("SX6")
Copy To &(cPath + "SX6MZP") For .T.

restArea(aArea)
return

Function PSAUDEIMP
LOCAL aTabelas  := {}     				 			 
LOCAL cCamOut    
LOCAL nI
LOCAL nTotTab   
LOCAL cFileTrb
LOCAL cArqImp  := ""
LOCAL lOk 	   := .T.
LOCAL cLOCAL   := ""
LOCAL cExt	   := ""
LOCAL aErro	   := {}
LOCAL aParSau  :=   {{'MV_PLATIOD' , '1' 		 ,'C' },;
					 {'MV_PLSCDCO' , '0110101012','C'},;
					 {'MV_PLSNFBR' , '0','C'},;
					 {'MV_PLSATIV' , '.T.'		 ,'L'},;
					 {'MV_PLSREGE' , '2'		 ,'C'},;
					 {'MV_AUDMEST' , '1'		 ,'C'},;
					 {'MV_CPAGHSP' , '001'		 ,'C'},;
					 {'MV_HSPPRE'  , '000001'    ,'C'},;
					 {'MV_HSPSERI' , 'HSP'		 ,'C'},;
					 {'MV_IMPTISS' , 'S'		 ,'C'},;
					 {'MV_LOCCONT' , '0'		 ,'C'},;
					 {'MV_LOJAHSP' , 'T'		 ,'C'},;
					 {'MV_PREVIMP' , 'S'		 ,'C'},;
					 {'MV_REPCDSC' , 'F'		 ,'C'},;
					 {'MV_SB1MATM' , 'SB1PROC'	 ,'C'},;                                                                                                                                                                                                                                                   
					 {'MV_SB1PROC' , 'SB1PROC'	 ,'C'},;
					 {'MV_SB1SEXT' , 'SB1PROC'	 ,'C'},;
					 {'MV_SB1TAXD' , 'SB1PROC'	 ,'C'},;
					 {'MV_TMEEENT' , '001'		 ,'C'},;
					 {'MV_TMEESAI' , '501'		 ,'C'},;
					 {'MV_TMESENT' , '001'		 ,'C'},;
					 {'MV_TMESSAI' , '501'		 ,'C'},;
					 {'MV_TMPADM'  , '501'		 ,'C'},;
					 {'MV_TMVACE'  , '001'		 ,'C'},;
					 {'MV_TMVACS'  , '501'		 ,'C'},;
					 {'MV_TPMADM'  , '501'		 ,'C'},;
					 {'MV_TPMVEN'  , '001'		 ,'C'},;
					 {'MV_TPMVSA'  , '501'		 ,'C'}}
local lAdminEmp := .F.
local cDate := dToS(date())
local cHora := time()
local nLast       := 0
local cLine       := ""
local cMsgAdd     := ""
local nret        := 0
LOCAL lGerLog 	 := GETNEWPAR("MV_LOGMZP",.F.) 
Private cEnvServ    := GetEnvServer()
//Private cDirLogs    := GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97())  + "\cfglog\"
Private cDirLogs    := ""

Private cNomLogMZP := "psaudeimp_log.log"
Private cNomLogRec := "psaudeimp_recov.log"
Private cNomLogOk  := "psaudeimp_ok.log"
Private nHandleMZP := 0
Private nHandleRec := 0
Private nHandleOK  := 0
Private aTabsOk    := {}
Private aTabsErro  := {}
Private nErros      := 0
Private cTabPartida := ""
Private lRecovery   := .F.
Private lRestart    := .F.

if lOk .and. __cUserId # '000000'
	lAdminEmp := .T.
	MsgStop(STR0012 + chr(10) + chr(13) + STR0013)  //"Somente o usuário administrador poderá executar esta rotina."###"Processamento abortado."
   	lOk := .F.
endif

//Exibe mensagem de alerta sobre a execução da rotina
If lOk
	fs_alertMZP()
EndIf

if !existDir("\cfglog")
	nRet := makeDir( "\cfglog" )
	if nRet != 0
		lAdminEmp := .T.
		lOk := .F.
		cMsgAdd := STR0014 + "(" + GetPvProfString(cEnvServ, "RootPath", STR0068, GetADV97()) + "\cfglog" + ")"  //"Não foi possível criar o diretório \cfglog no servidor"###"C:\MP811\Protheus_Data"
		MsgStop(cMsgAdd + chr(10) + chr(13) + STR0013) //"Processamento abortado."
	endIf
endif

if lOk
	//curDir("\cfglog")
	cDirLogs := "\cfglog\"

	//Le arquivo de tabelas importadas
	aTabsOk := fs_readLinArq( cDirLogs + cNomLogOk )
	
	//Verifica se o arquivo de log existe e/ou contem tabelas que nao foram importadas
	aTabsErro := fs_readLinArq( cDirLogs + cNomLogRec )

endif

if lOk .and. SM0->M0_CODIGO # "99"
	lAdminEmp := .T.
	MsgStop(STR0015 + chr(10) + chr(13) + STR0013) //"Esta rotina pode ser executada SOMENTE para a empresa 99 de testes"###"Processamento abortado."
   	lOk := .F.
endif

If lOk .and. ! MsgYesNo(STR0016) //"Confirma a execução do [SAÚDE BASE DE DEMONSTRAÇÃO] Versão Protheus 11.5?"
   lOk := .F.
Endif

If lOk .and. ! MsgYesNo(STR0017) //"Esse processo irá carregar dados de exemplo na empresa que você esta utilizando neste momento. Ele vai manipular a sua base de dados atual. Confirma  a execução ?"
   lOk := .F.
Endif        

If lOk             
	cArqImp := cGetFile(STR0018,STR0019,0,"",.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE,.F.) //"Arquivos Microsiga ZIP (*.MZP) |*.mzp|"###"Selecione o arquivo MZP fornecido pela TOTVS"
Endif
       
If lOk .and. Empty(cArqImp)
   lOk := .F.
Endif             
        
If lOk .and. !ExistDir(cDirRaiz)
	If MakeDir( cDirRaiz ) <> 0
		MsgStop(STR0003+cDirRaiz+STR0020) //"Diretorio "###" não encontrado e não foi possivel cria-lo."
   		lOk := .F.
	Endif
EndIf   

If lOk 
	If !CpyT2S( cArqImp, cDirRaiz )//copia do cliente para o servidor                          
		MsgStop(STR0021 +cArqImp+STR0022+cDirRaiz+"]") //"Não foi possível copiar o arquivo de ["###"] para ["
   		lOk := .F.
	Endif
Endif
      
If lOk .and. !MsDecomp( cDirRaiz+cArqMZIP, cDirRaiz, cSenhaGer )//senha para descompatar os arquivos 
	MsgStop(STR0023+cDirRaiz+cArqMZIP+STR0024+cDirRaiz+"]") //"Não foi possível descompactar o arquivo ["###"] na pasta ["
 	lOk := .F.
Endif

cLOCAL := AllTrim(Upper(GetPvProfString(GetEnvServer(), "LocalFiles", "ADS", GetADV97())))
Do Case
	Case cLOCAL == "ADS"
   		cExt := ".DBF"
	Case cLOCAL == "CTREE" 
		cExt := ".DTC"            
	OtherWise
		cExt := ".DBF"
EndCase
		
If lOk .and.  Aviso(STR0025, STR0026 , {STR0027,STR0028}) == 1 //"SAÚDE Base de Demonstração"###"Confirma a criação da base de demonstração ?"###"Sim"###"Não"
	Processa({|| lOk := UpdEmp3(aErro,aTabelas,cExt,cDirRaiz)},STR0005,STR0006,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
Else
 	lOk := .F.
Endif

If lOk 
	Proc2BarGauge({|| UpdEmp(aTabelas,cDirRaiz,cExt,aParSau) }, STR0005) //"Processando"
	
	Processa( {|| fs_vlrSx6(cDirRaiz, cExt) }, STR0029, STR0030,.F.) //"Aguarde..."###"Ajustando valores do dicionário SX6..."
	
	
	//Verifica se o arquivo de log existe e/ou contem tabelas que nao foram importadas
	aTabsErro := fs_readLinArq( cDirLogs + cNomLogRec )
	If lGerLog
		If nErros > 0 .or. len(aTabsErro) > 0
			cMsgAdd := chr(10) + chr(13) + chr(10) + chr(13) + ;
			STR0031 + STR0032 + ;  //"Foram encontradas inconsistências no dicionario durante o processamento."###" Verifique o arquivo"
			GetPvProfString(cEnvServ, "RootPath", STR0068, GetADV97()) + GetSrvProfString("Startpath","") + cNomLogMZP + ;//"C:\MP811\Protheus_Data"
			STR0033 + ; //" no servidor para visualizar os detalhes."
			chr(10) + chr(13) + chr(10) + chr(13) + ;
			STR0034 //"Faça as correções no dicionário e execute a rotina novamente."
		Endif	
	Endif	
	
	MsgAlert(STR0035 + cMsgAdd) //"Processamento concluido"
	
Elseif !lAdminEmp
	MsgAlert(STR0036) //"Processamento abortado"
Endif


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static function UpdEmp3(aErro,aTabelas,cExt, cCamOut)
local lOk 	      := .T.	 
local nI 	      := 1 
LOCAL aPLTab      := PlRePlTb()
LOCAL nInicio     := 1
//LOCAL cTabPartida := GetNewPar("MV_PLSLDIN","")
local aErrSx3    := {}
Local nX         := 0
Local cMsgLog    := ""
local aTabTemp   := {}
local nPosTab    := 0
local cLastTabOk := ""
local nLastTabOk := 0
local cTabErro   := ""
local aStrTabOri := {}
local cAliasTrb  := ""


ADIR( cDirRaiz+"\*"+cExt, aTabTemp )

//Verificando ultima tabela importada
if len(aTabsOk) > 0
	ASort(aTabsOk)
	cLastTabOk := aTabsOk[len(aTabsOk)]
endif

//Verificando se o processamento foi interrompido
if len(aTabsOk) > 0
	nLastTabOk := aScan(aTabTemp, {|aVet| upper(alltrim(substr(aVet, 1, 3))) == alltrim(cLastTabOk)})
	if nLastTabOk + 1 > len(aTabTemp)
		cTabErro := ""
	else
		cTabErro := aTabTemp[nLastTabOk + 1]	
	endif
	
	if nLastTabOk < len(aTabTemp)
		if msgYesNo(STR0037 + chr(13) + chr(10) + ; //"Foi verificado que houve interrupção em um processamento anterior, deseja reiniciar o processamento a partir das tabelas nao importadas anteriormente?"
				STR0038) //"(Caso selecione NÃO, o processamento será executado para todas tabelas novamente)"
			lRestart  := .T.
			cTabPartida := substr(cTabErro, 1, 3)
			if !fs_erroSx3(cTabPartida)[1]
				TCSQLEXEC("DELETE FROM " + RetSQLName(cTabPartida))
			endif
			
			//ADIR( cDirRaiz+"\*"+cExt, aTabelas )
			for nX := 1 to len(aTabTemp)
				nPosTab := aScan(aTabsOk, {|aVet| aVet == aTabTemp[nX]})
				if nPosTab == 0
					aAdd(aTabelas, aTabTemp[nX])
				endif
			next nX	
			nHandleMZP := fOpen(cNomLogMZP, 2)
			nHandleOk  := fOpen(cDirLogs + cNomLogOk, 2)
			nHandleRec := fOpen(cDirLogs + cNomLogRec, 2)
	
		else
			fClose(nHandleRec)
			fClose(nHandleOK)
			fClose(nHandleMZP)
			
			FErase(cDirLogs +cNomLogRec)
			FErase(cDirLogs +cNomLogOk)
			FErase(cNomLogMZP)
			
			ADIR( cDirRaiz+"\*"+cExt, aTabelas )
			
			nHandleRec := FCreate(cDirLogs + cNomLogRec, 0, ,.F.)
			nHandleOk  := FCreate(cDirLogs + cNomLogOk, 0, ,.F.)
			nHandleMZP := FCreate(cNomLogMZP, 0, ,.F.)
			
		endif
	else
		if len(aTabsErro) >= 1 .and. msgYesNo(STR0039 + chr(13) + chr(10) + ; //"Foram encontradas inconsistências no dicionário na última importação, deseja processar somente as tabelas nao importadas anteriormente?"
						STR0038) //"(Caso selecione NÃO, o processamento será executado para todas tabelas novamente)"
				lRecovery := .T.
				cTabPartida := aTabsErro[1]
				for nX := 1 to len(aTabsErro)
					nPosTab := aScan(aTabTemp, {|aVet| substr(aVet, 1, 3) == aTabsErro[nX]})
					if nPosTab > 0
						aAdd(aTabelas, aTabTemp[nPosTab])
						//Obtendo a estrutura da tabela origem
						cAliasTrb := aTabTemp[nPosTab]
						dbUseArea(.T.,, cCamOut + substr(cAliasTrb,1,3) + cChaveTab+cExt, cAliasTrb, .F., .F. )
						aStrTabOri := (cAliasTrb)->(dbStruct())
						(cAliasTrb)->( dbClosearea() )
						aErrSx3 := fs_erroSx3(substr(cAliasTrb,1,3), aStrTabOri )
						if !aErrSx3[1]
							if MsFile(RetSQLName(substr(aTabTemp[nPosTab], 1, 3)))
								TCSQLEXEC("DELETE FROM " + RetSQLName(substr(aTabTemp[nPosTab], 1, 3)))
							endif
						else
							Alert(STR0040 + substr(aTabTemp[nPosTab],1,3) + STR0041 ) //"Ajuste o dicionario para a tabela "###" e execute a rotina novamente."
							return .F.
						endif
					endif
				next nX	
				
				fClose(nHandleMZP)
				FErase(cNomLogMZP)
				nHandleMZP := FCreate(cNomLogMZP, 0, ,.F.)
				//So abre os demais		
				nHandleOk  := fOpen(cDirLogs + cNomLogOk, 2)
				nHandleRec  := fOpen(cDirLogs + cNomLogRec, 2)			
			//Nao altera cNomLogOk
		else
			fClose(nHandleRec)
			fClose(nHandleOK)
			fClose(nHandleMZP)
			
			FErase(cDirLogs +cNomLogRec)
			FErase(cDirLogs +cNomLogOk)
			FErase(cNomLogMZP)
			
			ADIR( cDirRaiz+"\*"+cExt, aTabelas )
			
			nHandleRec := FCreate(cDirLogs + cNomLogRec, 0, ,.F.)
			nHandleOk  := FCreate(cDirLogs + cNomLogOk, 0, ,.F.)
			nHandleMZP := FCreate(cDirLogs + cNomLogOk, 0, ,.F.)
		endif  	
	endif
else
	if len(aTabsErro) >= 1 .and. msgYesNo(STR0039 + chr(13) + chr(10) +; //"Foram encontradas inconsistências no dicionário na última importação, deseja processar somente as tabelas nao importadas anteriormente?"
					STR0042) //"Caso selecione NÃO, o processamento será executado para todas tabelas novamente"
		lRecovery := .T.
		cTabPartida := aTabsErro[1] 
		for nX := 1 to len(aTabsErro)
			nPosTab := aScan(aTabTemp, {|aVet| substr(aVet, 1, 3) == aTabsErro[nX]})
			if nPosTab > 0
				aAdd(aTabelas, aTabTemp[nPosTab])
				
				//Obtendo a estrutura da tabela origem
				cAliasTrb := aTabTemp[nPosTab]
				dbUseArea(.T.,, cCamOut + substr(cAliasTrb,1,3) + cChaveTab+cExt, cAliasTrb, .F., .F. )
				aStrTabOri := (cAliasTrb)->(dbStruct())
				(cAliasTrb)->( dbClosearea() )
				aErrSx3 := fs_erroSx3(substr(cAliasTrb,1,3), aStrTabOri )
				if !aErrSx3[1]
					if MsFile(RetSQLName(substr(aTabTemp[nPosTab], 1, 3)))  
					   TCSQLEXEC("DELETE FROM " + RetSQLName(substr(aTabTemp[nPosTab], 1, 3)))
					Endif
				else
					Alert(STR0040 + substr(aTabTemp[nPosTab],1,3) +  STR0041 ) //"Ajuste o dicionario para a tabela "###" e execute a rotina novamente."
					return .F.
				endif
			endif
		next nX	
		
		fClose(nHandleMZP)
		FErase(cNomLogMZP)
		nHandleMZP := FCreate(cNomLogMZP, 0, ,.F.)
		//So abre os demais		
		nHandleOk  := fOpen(cDirLogs + cNomLogOk, 2)
		nHandleRec  := fOpen(cDirLogs + cNomLogRec, 2)		
		//Nao altera cNomLogOk	
	else
		fClose(nHandleRec)
		fClose(nHandleOK)
		fClose(nHandleMZP)
		
		nHandleRec := FErase(cDirLogs + cNomLogRec)
		nHandleOk  := FErase(cDirLogs + cNomLogOk)
		nHandleMZP := FErase(cNomLogMZP)
		
		ADIR( cDirRaiz+"\*"+cExt, aTabelas )
		
		nHandleRec := FCreate(cDirLogs + cNomLogRec, 0, ,.F.)
		nHandleOk  := FCreate(cDirLogs + cNomLogOk, 0, ,.F.)
		nHandleMZP := FCreate(cNomLogMZP, 0, ,.F.)
	endif  		
endif
if nHandleRec < 0 .or. nHandleRec < 0
	MsgStop(STR0043 + " \cfglog(" + ; //"Não foi possível criar os arquivos de controle da rotina no diretório"
	GetPvProfString(cEnvServ, "RootPath", STR0068, GetADV97()) + "\cfglog" + ;//"C:\MP811\Protheus_Data"
	") " + STR0044 + "!")  //"do servidor"
	lOk := .F.
	return lOk
elseif nHandleMZP < 0
	MsgStop(STR0045 + " system(" + ; //"Não foi possível criar o arquivo de log da rotina no diretório"
	GetPvProfString(cEnvServ, "RootPath", STR0068, GetADV97()) + GetSrvProfString("Startpath","") + ;//"C:\MP811\Protheus_Data"
	") " + STR0044 + "!") //"do servidor"
	lOk := .F.
	return lOk	
endif

fClose(nHandleMZP)
fClose(nHandleRec)
fClose(nHandleOk)

ProcRegua(Len(aTabelas))

If ! Empty(cTabPartida)
   nInicio := ascan(aTabelas,cTabPartida)
Endif   

For nI := nInicio To Len(aTabelas)                                                                         
	
	If Len(aTabelas[nI]) == 16 //tabelas do DW
		aTabelas[nI] := subs(alltrim(aTabelas[nI]),1,7)
	Else
		
		cAliasTrb := aTabelas[nI]
		
		aTabelas[nI] := subs(alltrim(aTabelas[nI]),1,3)
		
		SX2->(DbSetOrder(1))
		If ! SX2->(DbSeek(aTabelas[nI]))
		   Loop
		Endif   
		                    
		SIX->(DbSetOrder(1))
		If ! SIX->(DbSeek(aTabelas[nI]))
		   Loop
		Endif   
	                            	
		SX3->(DbSetOrder(1))
		If ! SX3->(DbSeek(aTabelas[nI]))
		   Loop
		Endif   
	
	    dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
		If NetErr()  
		   loop
		Endif                                          
		ARQ1->(DbCloseArea())
		
		//Obtendo a estrutura da tabela origem
		dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
		aStrTabOri := (cAliasTrb)->(dbStruct())
		(cAliasTrb)->( dbClosearea() )
					
		aErrSx3 := fs_erroSx3(aTabelas[nI], aStrTabOri )
		if !aErrSx3[1]
			IncProc(STR0011+aTabelas[nI]+"] ["+alltrim(upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME")))+"]") //"Processando ["
			If aScan(aPLTab,{|x| aTabelas[nI] == x}) == 0 .and. !(aTabelas[nI] $ "SX5,AE9,AEA,BID,CC2,SYA,RE8,CVJ,CVG,CVA")
			   DbSelectArea(aTabelas[nI])
			   If MsSeek(xFilial(aTabelas[nI]))
			   	  aadd(aErro,{aTabelas[nI],upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME"))})	
			   Endif
			Endif
		endif   
	Endif
Next nI

If Len(aErro) > 0
	MsgStop(STR0046) //"Não é possível fazer o processamento devido a existência de registros na sua base de dados. Por definição, este processo deve ser realizado em um banco sem dados."
	PLSCRIGEN(aErro,{ {STR0047,"@C",24} , {STR0048,"@C",200 } },STR0049) //"Tabela"###"Descrição da tabela"###"Tabelas encontradas com dados:"
	lOk := .F.
Endif

return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aTabelas,cCamOut,cExt,aParSau) 
local nX 		:= 1
local nI 		:= 1
local cAliasTrb := ""
local nJ		:= 0 
local nTot		:= RecCount()   
local lAchou	:= .T.
LOCAL nInicio     := 1
//LOCAL cTabPartida := ""

local aErrSx3     := {}
//Local nX          := 0
Local cMsgLog     := ""
local nFile       := ""
local aStrTabOri := {}
local aTemp       := {}

if empty(cTabPartida)
	cTabPartida := GetNewPar("MV_PLSLDIN","")
endif

BarGauge1Set(len(aTabelas))     

DbSelectArea("SX6")            
DbSetOrder(1)
For nI:=1 to Len(aParSau)
      
      lAchou := MsSeek(xFilial("SX6")+aParSau[nI][1])
      
      SX6->(Reclock("SX6",!lAchou))
	      SX6->X6_FIL     := xFilial("SX6")
	      SX6->X6_VAR  	  := aParSau[nI][1]
	      SX6->X6_TIPO 	  := aParSau[nI][3]
	      SX6->X6_CONTEUD := aParSau[nI][2]
	      SX6->X6_CONTSPA := aParSau[nI][2]
	      SX6->X6_CONTENG := aParSau[nI][2]      
      SX6->(MsUnlock())
      
Next
   
If ! Empty(cTabPartida)
   nInicio := ascan(aTabelas,cTabPartida)
Endif 

if !lRecovery .and. !lRestart
	fClose(nHandleRec)
	FErase(cDirLogs +cNomLogRec)
	nHandleRec := FCreate(cDirLogs + cNomLogRec, 0)
	fClose(nHandleRec)
endif
 
For nI:=nInicio to Len(aTabelas)  
		
		If Len(aTabelas[nI]) == 7 //tabelas do DW
			IncProcG1(STR0050+aTabelas[nI]+"] ["+"TABELA DW"+"]") //"Processando tabela ["
			ProcessMessage()		

			cAliasTrb := aTabelas[nI]+cChaveTab
			If !File(cCamOut+aTabelas[nI]+cChaveTab+cExt)
				MsgStop(STR0051+aTabelas[nI]+cChaveTab+"]") //"Arquivo não encontrado! ["
				Loop
			Endif    
			dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
			COPY TO &aTabelas[nI] VIA "TOPCONN" 
			(cAliasTrb)->( dbClosearea() )
	    Else    
			SX2->(DbSetOrder(1))
			If ! SX2->(DbSeek(aTabelas[nI]))
			   Loop
			Endif   
			
			SIX->(DbSetOrder(1))
			If ! SIX->(DbSeek(aTabelas[nI]))
			   Loop
			Endif   
		    
			SX3->(DbSetOrder(1))
			If ! SX3->(DbSeek(aTabelas[nI]))
			   Loop
			Endif   

			cAliasTrb := aTabelas[nI]+cChaveTab
			//Obtendo a estrutura da tabela origem
			dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
			aStrTabOri := (cAliasTrb)->(dbStruct())
			(cAliasTrb)->( dbClosearea() )
					
			aErrSx3 := fs_erroSx3(aTabelas[nI], aStrTabOri)
			
			if !aErrSx3[1]
			
				DbSelectArea(aTabelas[nI])
				IncProcG1(STR0050+aTabelas[nI]+"] ["+alltrim(upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME")))+"]") //"Processando tabela ["
				ProcessMessage()
				
				//cAliasTrb := aTabelas[nI]+cChaveTab

				If !File(cCamOut+aTabelas[nI]+cChaveTab+cExt)
					MsgStop(STR0051+aTabelas[nI]+cChaveTab+"]") //"Arquivo não encontrado! ["
					loop
				Endif      
		
		        dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
			    If NetErr()  
			       loop
			    Endif                                          
			    ARQ1->(DbCloseArea())
		
				dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
				aStru := (cAliasTrb)->(dbStruct()) 
				DbSelectArea(cAliasTrb)                        
				BarGauge2Set(1)
				IncProcG2(STR0052+aTabelas[nI]+"]") //"Excluindo dados da tabela ["
				ProcessMessage()
				TCSQLEXEC("DELETE FROM "+RetSqlName(aTabelas[nI])) 
				      
				DbSelectArea(cAliasTrb)                        
				nTot:= RecCount() 
				BarGauge2Set(nTot)
				nJ:=0  
				NK:=0 
				DbSelectArea(cAliasTrb)                        
				DbGoTop()
				While !Eof()
					
					IncProcG2(STR0053+alltrim(str(nJ))+STR0054+alltrim(str(nTot))+"]") //"Processando registros ["###" de "
					ProcessMessage()
				
					aTrb := {}                                                                           
				
					For nX := 1 to Len(aStru)      
						cConteudo := FieldGet(FieldPos(aStru[nX][1]))
						DbSelectArea(cAliasTrb)                        
						Aadd(aTrb,{FieldName(nX),cConteudo})
					Next		
				    
					PlsLoadAlias(aTabelas[nI],aTrb)
				
					DbSelectArea(cAliasTrb)                        
					dbSkip()
					nJ++ 
					NK++	
				Enddo
				(cAliasTrb)->( dbClosearea() )
				(aTabelas[nI])->( dbClosearea() )
				//Log usuario
				cMsgLog := "[" + PADR( STR0055, len(STR0055) ) + "] - " + STR0056 + aTabelas[nI] + STR0057 //"OK"###"OK"###"Tabela "###" importada com sucesso."
				
				 
				nHandleMZP := fOpen(cNomLogMZP, 2)
				FSEEK(nHandleMZP, 0, 2) // 2 = FS_END  
				fWrite(nHandleMZP, cMsgLog + CHR(13) + CHR(10), Len(cMsgLog + CHR(13) + CHR(10)))
				fClose(nHandleMZP)

				//Log OK
				nHandleOk := fOpen(cDirLogs + cNomLogOk, 2)
				FSEEK(nHandleOk, 0, 2) // 2 = FS_END
				fWrite(nHandleOk, aTabelas[nI] + CHR(13) + CHR(10), Len(aTabelas[nI] + CHR(13) + CHR(10)))
				fClose(nHandleOk)
				
				//retira a tabela que foi rceuperada do arquivo de recuperacao
				aTabsErro := fs_readLinArq( cDirLogs + cNomLogRec )
				if lRecovery
					for nX := 1 to len(aTabsErro)
						if alltrim(aTabsErro[nX]) # alltrim(aTabelas[nI])
							aAdd(aTemp, alltrim(aTabsErro[nX]))
						endif
					next nX
					fClose(nHandleRec)
					FErase(cDirLogs +cNomLogRec)
					nHandleRec := FCreate(cDirLogs + cNomLogRec, 0)
					FSEEK(nHandleRec, 0, 2) // 2 = FS_END					
					for nX := 1 to len(aTemp)
						fWrite(nHandleRec, aTemp[nX] + CHR(13) + CHR(10), Len(aTemp[nX] + CHR(13) + CHR(10)))
					next nX
					fClose(nHandleRec)
					aTemp := {}
				endif
			else
				nErros++
				for nX := 1 to len(aErrSx3[2])
					//Log usuario
					if len(aErrSx3[2]) == 1 .and. aErrSx3[2][nX][1] == "T"
						cMsgLog := "[" + STR0056 + cAliasTrb + STR0058  + "] - " + aErrSx3[2][nX][2]   //"Tabela "###" nao está cadastrada no dicionário SX2/3 não foi importada."
					else
						cMsgLog := "[" + STR0056 + cAliasTrb + STR0058  + "] - " + STR0056 + aTabelas[nI] + STR0059 + aErrSx3[2][nX][2] + STR0060 //"Tabela "###" nao está cadastrada no dicionário SX2/3 não foi importada."###"Tabela "###" sem o campo "###" no dicionário SX3 não foi importada."
					endif 
					nHandleMZP := fOpen(cNomLogMZP, 2)
					FSEEK(nHandleMZP, 0, 2) // 2 = FS_END
					nFile := fWrite(nHandleMZP, cMsgLog + CHR(13) + CHR(10), Len(cMsgLog + CHR(13) + CHR(10)))
					fClose(nHandleMZP)
				next nX
				if !lRecovery
					//Log Recovery
					cMsgLog := alltrim(aTabelas[nI])
					nHandleRec := fOpen(cDirLogs + cNomLogRec, 2)
					FSEEK(nHandleRec, 0, 2) // 2 = FS_END
					nFile := fWrite(nHandleRec, cMsgLog + CHR(13) + CHR(10), Len(cMsgLog + CHR(13) + CHR(10)))
					fClose(nHandleRec)
				endif
			endif
		Endif
	Next	

Return                     

/*
###################################################################################
###################################################################################
### Programa  # fs_vlrSx6     ### Autor #  Saude       ### Data #   15/05/2012  ###  
###################################################################################
### Descricao # Ajusta os valores dos registros no SX6 com base no conteudo do  ###
###           # SX6 contido no arquivo MZP                                      ###
###################################################################################
### Parametro #                                                                 ###
###################################################################################
### Retorno   #                                                                 ###
###################################################################################
### Uso       # GH                                                              ###
###################################################################################
*/  
static function fs_vlrSx6(cPath,cExt)
local aArea      := getArea()
local cArqSX6    :=  cPath + "SX6MZP" + cExt
local nRegSx6Mzp := 0
//local nRegAtuMzp := 0
//local nCount      := 0
local cVar        := ""
local cConteud    := ""
//local cContSpa    := ""
//local cContEng    := ""  

//Verifica se o arquivo foi extraido na pasta
if file(cArqSX6, 0 ,.T.)
	dbUseArea(.T.,, cPath + "SX6MZP" + cExt, "SX6MZP", .F., .F. )
	DbSelectArea("SX6MZP")
	SX6MZP->(dbGoTop())
	nRegSx6Mzp := lastRec()
	ProcRegua(RecCount())
	While !SX6MZP->(Eof())
		IncProc()
		cVar     := SX6MZP->X6_VAR
		cConteud := SX6MZP->X6_CONTEUD
		//Verifica se o registro existe no Dicionario SX6 destino e se houver, ajusta seu valor
		DbSelectArea("SX6")
		SX6->(dbGoTop())
		DbSetOrder(1) 
		if SX6->(dbSeek(xFilial("SX6") + cVar)) 
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := cConteud
			SX6->X6_CONTSPA := cConteud
			SX6->X6_CONTENG := cConteud
			MsUnLock()
		endif
		DbSelectArea("SX6MZP")
		SX6MZP->(dbSkip())
	end
	SX6MZP->(dbCloseArea())
endif
restArea(aArea)
return

/*
###################################################################################
###################################################################################
### Programa  # fs_readLinArq ### Autor #  Saude       ### Data #   29/03/2012  ###  
###################################################################################
### Descricao # Lê o arquivo especificado e retorna um array contendo cada linha###
###           # do arquivo                                                      ###
###################################################################################
### Parametro #                                                                 ###
###           # cArquivo  : Arquivo a ser verificado (path completo)            ###
###################################################################################
### Retorno   #                                                                 ###
###           # aRetorno : Array com as linhas do arquivo (cada posicao do array###
###           #            corresponde a uma linha)                             ###
###################################################################################
### Uso       # GH                                                              ###
###################################################################################
*/  

static function fs_readLinArq(cArquivo)
local aRetorno := {}
local nLast     := 0
local cLine     := ""

//Le arquivo de tabelas importadas
if file(cArquivo)
	FT_FUse( cArquivo )
	FT_FGoTop()
	nLast := FT_FLastRec()
	if nLast >= 1
		While !FT_FEOF() 
			cLine := FT_FReadLn()
			If !Empty(cLine)
				aAdd(aRetorno, upper(alltrim(cLine)))
			endif
			FT_FSKIP()
		end	
	endif
	// Fecha o Arquivo
	FT_FUSE()
endif

return aRetorno

/*
###################################################################################
###################################################################################
### Programa  # fs_alertMZP   ### Autor #  Saude       ### Data #   09/04/2012  ###  
###################################################################################
### Descricao # Exibe mensagem com alertas sobre a importacao da base MZP       ###
###################################################################################
### Parametro #                                                                 ###
###################################################################################
### Retorno   #                                                                 ###
###################################################################################
### Uso       # GH                                                              ###
###################################################################################
*/  
static Function fs_alertMZP()
Local oButton1
Local oFont1 := TFont():New("Arial",,022,,.T.,,,,,.F.,.F.)
Local oSay1
Local oSay2
Local oSay3
Local oSay4
Static oDlg

  DEFINE MSDIALOG oDlgMZP TITLE "Aviso" FROM 000, 000  TO 320, 500 COLORS 0, 16777215 PIXEL

    @ 004, 005 SAY oSay1 PROMPT STR0061 SIZE 239, 046 OF oDlg FONT oFont1 COLORS 255, 16777215 PIXEL // //"As informações geradas por esta rotina são exclusivas para uso em demonstrações e capacitações em bases de dados para testes e/ou demonstrações (Empresa 99 - Teste)"
    @ 057, 005 SAY oSay2 PROMPT STR0062 SIZE 239, 037 OF oDlg FONT oFont1 COLORS 255, 16777215 PIXEL  //"Em nenhuma hipótese esta rotina deverá ser executada  em  ambientes  de  produção  do  cliente"
    @ 100, 005 SAY oSay4 PROMPT STR0063 SIZE 238, 024 OF oDlg FONT oFont1 COLORS 255, 16777215 PIXEL //"Somente o usuário administrador do sistema terá permissão para execução desta rotina"
    @ 130, 205 BUTTON oButton1 PROMPT STR0055 SIZE 037, 012 OF oDlg ACTION oDlgMZP:END() PIXEL //"Ok"


  ACTIVATE MSDIALOG oDlgMZP CENTERED

Return     

/*
###################################################################################
###################################################################################
### Programa  # fs_erroSx3    ### Autor #  Saude       ### Data #   29/03/2012  ###  
###################################################################################
### Descricao # Verifica a validade do dicionario para as tabelas que serao     ###
###           # importadas                                                      ###
###################################################################################
### Parametro #                                                                 ###
###           # cAlias  : Alias a ser verificado                                ###
###           # aCposOri: Campos da tabela de origem da importacao que devem    ###
###           #           existir na tabela SX3 da base destino                 ###
###################################################################################
### Retorno   #                                                                 ###
###           # lRet    : Informa se o dicionario apresenta erro                ###
###           # aCposErr: Campos com inconsistencia/inexistentes na base destino###
###################################################################################
### Uso       # GH                                                              ###
###################################################################################
*/  
//Verificando se ha algum que nao exista no dicionario
static function fs_erroSx3(cAlias, aCposOri)
local aArea     := getArea()
local nI        := 0
local nJ        := 0
local aCpoChv  := {}
local cTemp    := ""
local cSix     := ""
local cSx2     := ""
local cCampo   := ""
local aCposErr  := {}
local aCpInd   := {}
local aCpUni  := {}
local lRetorno := .F.
local aCposSx3 := {}
local cDelimit := ",() +"

Default aCposOri := {}   

IF "BAU" $ CALIAS
     CONOUT(CALIAS)
ENDIF

//Verificando se tabela existe em SX2
dbSelectArea("SX2")
dbSetOrder(1)
if !dbSeek(cAlias)
	return {.F., {"T", STR0056 + cAlias + STR0064 }} //"Tabela "###" nao está cadastrada no dicionário SX2 não foi importada."
endif

//Verifica os campos e se a tabela existe em SX3
dbSelectArea("SX3")
dbSetOrder(1)
if dbSeek(cAlias)
	while SX3->X3_ARQUIVO == cAlias
		aAdd(aCposSX3, SX3->X3_CAMPO)
		SX3->(dbSkip())
	end
else
	return {.F., {"T", STR0056 + cAlias + STR0065}} //"Tabela "###" nao está cadastrada no dicionário SX3 não foi importada."
endif  

//Verifica se ha algum campo referenciado em SIX ou SX2 que nao exista em SX3
dbSelectArea("SIX")
dbSetOrder(1)
if dbSeek(cAlias)
	while 	SIX->INDICE == cAlias
		cSix := upper(alltrim(SIX->CHAVE))
		for nI := 1 to len(cSix)		
			if substr(cSix, nI, 1) == "_"
				if nI >= 3
					cTemp := substr(cSix, nI - 3, len(SX3->X3_CAMPO)+1)
				else
					cTemp := substr(cSix, nI - 2, len(SX3->X3_CAMPO)+1)
				endif
				for nJ := 1 to len(cTemp)
					if !(substr(cTemp,nJ,1) $ cDelimit)
						cCampo += substr(cTemp,nJ,1)
					else
						if nJ > 1 
							exit
						endif
					endif
				next nJ
				
				if substr(cCampo, 1, 3) == cAlias .or. substr(cCampo, 1, 2) == substr(cAlias, 2, 2)
					if  aScan(aCpInd, {|aVet| alltrim(aVet) == alltrim(cCampo)}) == 0 
						aAdd(aCpInd, cCampo)
					endif
				endif
				cCampo := ""
				cTemp  := ""
			endif
		next nI
		SIX->(dbSkip())
	end
endif

dbSelectArea("SX2")
dbSetOrder(1)
if dbSeek(cAlias)
	cSx2 := upper(alltrim(SX2->X2_UNICO))
	for nI := 1 to len(cSx2)		

		if substr(cSx2, nI, 1) == "_"
			if nI >= 3
				cTemp := substr(cSx2, nI - 3, len(SX3->X3_CAMPO)+1)
			else
				cTemp := substr(cSx2, nI - 2, len(SX3->X3_CAMPO)+1)
			endif
			for nJ := 1 to len(cTemp)
				if !(substr(cTemp,nJ,1) $ cDelimit)
					cCampo += substr(cTemp,nJ,1)
				else
					if nJ > 1 
						exit
					endif
				endif
			next nJ  

			if substr(cCampo, 1, 3) == cAlias .or. substr(cCampo, 1, 2) == substr(cAlias, 2, 2)
				if  aScan(aCpUni, {|aVet| alltrim(aVet) == alltrim(cCampo)}) == 0 
					aAdd(aCpUni, cCampo)
				endif
			endif
			cCampo := ""
			cTemp  := ""
		endif

	next nI	
endif

//Verificando campos da tabela origem
if len(aCposOri) > 0
	for nI := 1 to len(aCposOri)
		aAdd(aCpoChv, aCposOri[nI][1])
	next nI
endif

//Verificando campos da chave/indices nao existentes em SX3
for nI := 1 to len(aCpoChv)
	if aScan(aCposSX3, {|aVet| alltrim(aVet) == aCpoChv[nI]}) == 0
		If aScan(aCpInd, {|aVet| alltrim(aVet) == aCpoChv[nI]}) > 0
			aAdd(aCposErr, {"C", aCpoChv[nI]})
			lRetorno := .T.
		EndIf		
		If aScan(aCpUni, {|aVet| alltrim(aVet) == aCpoChv[nI]}) > 0
			aAdd(aCposErr, {"C", aCpoChv[nI]})
			lRetorno := .T.
		EndIf
	
	endif	
next nI

restArea(aArea)
return {lRetorno, aCposErr}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PlsLoadAlias | Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³					     								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)
Local nY := 0
Local nX := 0 
Local aArea := GetArea()

dbSelectArea("SX2")
dbSeek(cAlias)

dbSelectArea(cAlias)    
(cAlias)->( dbSetorder(01) ) 
	
RecLock(cAlias,.T.)
For nX := 1 to Len(aTrab)
	If &(cAlias)->(FieldPos(aTrab[nX][1])) > 0
		If ValType(&(aTrab[nX][1])) == ValType(aTrab[nX][2])		                
			If !("_FILIAL" $ aTrab[nX][1])
				&(aTrab[nX][1]) := aTrab[nX][2]
		    Else
		    	&(aTrab[nX][1]) := xFilial(cAlias)
		    Endif 
		Endif              
    Endif
Next nX
MsUnlock()

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SaudeTab³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PSaudeT()
LOCAL aNome := {} 
LOCAL lOk 	:= .T. 
LOCAL cRet  := ""
LOCAL nI	:= 1
               
cLOCAL := AllTrim(Upper(GetPvProfString(GetEnvServer(), "LocalFiles", "ADS", GetADV97())))
Do Case
	Case cLOCAL == "ADS"
   		cExt := ".DBF"
	Case cLOCAL == "CTREE" 
		cExt := ".DTC"            
	OtherWise
		cExt := ".DBF"
EndCase

If ! MsgYesNo(STR0066+cExt+STR0067+cPath+"] ?") //"Confirma a geração em ["###"] das tabelas do banco na pasta ["
   lOk := .F.
Endif

If lOk .and. !ExistDir(cPath)
	If MakeDir( cPath ) <> 0
		MsgStop(STR0003+cPath+STR0004) //"Diretorio "###" não encontrado e não foi possivel criá-lo."
   		lOk := .F.
	Endif
EndIf   

If lOk            

   	Processa({||UpdEmp2(cPath,cChaveTab,cExt)},STR0005,STR0006,.F.) //"Processando"###"Aguarde, processando preparação dos arquivos"
   	
   	Processa({||fs_cpSx6(cPath,cChaveTab,cExt)},STR0005,STR0007,.F.) //"Processando"###"Aguarde, copiando SX6..."
	
	If MsgYesNo(STR0008+cPath+"] ?") //"Deseja compactar os arquivos gerados, no formato MZP, na pasta ["
		
		aNome := {}
		ADIR( cPath+"\*.*", aNome )
		
		For nI:=1 to Len(aNome)
			aNome[nI] := cPath+aNome[nI]
		Next                                   
		
		cRet := MsCompress ( aNome,cPath+cArqMZIP,cSenhaGer )
	   	
	   	If Empty(cRet)
	   		MsgStop(STR0009) //"Nao foi possivel compactar os arquivos. "
	   		lOk := .F.
		Endif 
		
	Endif
Endif

If lOk	
	MsgInfo(STR0010) //"Processamento concluido com sucesso"
Endif

Return               