#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "FOLDER.CH"

/*
Sugestão de INI

[ONSTART]
JOBS=XML_ROTBOT
REfreshRate=600 ;; a cada 600 segundos o protheus verifica se os jobs estão no ar. é recomendavel a cada 10 minutos

[XML_ROTBOT]
Environment=PRODUCAO
main=XmlRoute

*/
                       
//funcao para chamar a rotina manualmente, sem estar no startjob do server
//para desenvolvedor 
user Function rodaXML()

	putGlbValue( "para", "0" )

	DEFINE MSDIALOG oDlg TITLE "Rodando" FROM 0,0 TO  165, 300 PIXEL //"Sobre o TSS..."

	@001, 050 BUTTON oBtn PROMPT "RODAR" SIZE 055, 025 ACTION ( u_rodando() )  OF oDlg PIXEL

	@030, 050 BUTTON oBtn PROMPT "PARAR" SIZE 055, 025 ACTION ( putGlbValue( "para", "1" ) )  OF oDlg PIXEL

	ACTIVATE MSDIALOG oDlg CENTERED

return

//------------------------------------------------------------------------------

user function rodando()

	startJob("XmlRoute",GetEnvServer(),.F.)

return 

//------------------------------------------------------------------------------

/*/{Protheus.doc} roboProcPeg
//TODO Descrição auto-gerada.
@author henrique.souza/romulo.ferrari
@since 03/02/2017
@version 12.1.7

@type function
/*/  
function XmlRoute()

	local cLock := "roboProcPeg.lck"
	local nHdl    	 := -1
	local nHdlThread := -1
	local maxThread := 0
	local nQtd  	:= 0
	local aRecBxx   := {}
	local cSrvName  := Upper(AllTrim(GetPvProfString( GetEnvServer(), "PLSROBONAME", "", GetADV97() )))//'ROBOPLS01'	
	local cEmpPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "EMPROBOXML", "", GetADV97() )))//'99'
	local cFilPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "FILROBOXML", "", GetADV97() )))//'01'
	local cCodInt	:= ''
	
	local nMaxXML	 := 0
	local lOk := .F.
	rpcSetType(3)    
	rpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )	
	
	//se nao foi definido a tag PLSROBONEME no .INI, utilizamos a porta do server para criar o nome do arquivo de lock
	if empty(cSrvName)
		cSrvName  := Upper(AllTrim(GetPvProfString( "TCP", "PORT", "", GetADV97() )))	
	endIf
	
	//OBS:Todas as funcoes necesarias para a rotina devem ser chamadas abaixo do RpcSetEnv
	
	
	cCodInt	:= PlsIntPad()
	
	BA0->(dbSetOrder(1))
	IF !BA0->(MsSeek(xfilial("BA0")+cCodInt))
		
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Operadora padrao nao localizada pela funcao PlsIntPad()" , 0, 0, {})
		
		RPCClearEnv()
		
		return
		
	endIf
	
	maxThread := getNewPar("MV_PLSMAXT", 15 )

	if ( !empty(cSrvName) )
		
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "XMLROUTE - " + AllTrim(cSrvName) , 0, 0, {})
		while !killApp() //.and. getGlbValue( "para" ) == "0" //usar este getGlbValue apenas para debug
			
			//verifica se o server tem thread para processar
			while nQtd <= maxThread

				nQtd++

				cLockThread := cSrvName + allTrim(str(nQtd)) + ".lck"

				nHdlThread := semafControl( cLockThread )

				if ( nHdlThread >= 0 )

					while nHdl < 0 

						nHdl := semafControl( cLock )
						
						if ( nHdl >= 0 )
							exit
						endif

						sleep( 1000 )

					end

					cAlias := getNextAlias()

					BeginSql Alias cAlias

					select r_e_c_n_o_  recbxx 
					from %table:BXX% BXX
					where bxx_filial = %exp:xFilial("BXX")% 
					and bxx_codint = %exp:cCodInt%
					and bxx_status = '0'//Nao processado
					and bxx_tpnfs  = '1'//Sim
					and BXX.%notDel%

					EndSql

					if ( !(cAlias)->(Eof()) )

						BXX->(dbGoTo((cAlias)->recbxx))

						BXX->(recLock("BXX",.F.))          
						BXX->BXX_STATUS := '4'//Aberto
						BXX->(MsUnlock())    
						

						nRecno := (cAlias)->(recbxx)
	
						(cAlias)->(dbCloseArea())
	
						semafControl( cLock, .T., nHdl )
						
						processaXml( nHdlThread, nRecno, cLockThread )

					else       
	
						(cAlias)->(dbCloseArea())
	
						semafControl( cLock, .T., nHdl )
						
						exit       
						
					endif

				endif

				sleep(1500)

			end

			nQtd := 0

			sleep( 10000 )

		end

	else

		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Para que o robo processe deve ser definido o nome deste server atraves do parametro 'ROBONAME' no appserver.ini.", 0, 0, {})

	endif
	
	RPCClearEnv()
	
return

//-------------------------------------------------------------------

static function processaXml( nHdlThread, nRecno, cLockThread )

	fClose( nHdlThread )

	startJob("executeProcXml",GetEnvServer(),.F.,nRecno, cLockThread)

return

//-------------------------------------------------------------------

function executeProcXml( nRecno, cLockThread )

	local nHdl
	local cDirRaiz 	:= ""
	local cDirUpload:= ""
	local cDirBkp 	:= ""
	local nTry		:= 0         
	local cEmpPos 	:= ''
	local cFilPos 	:= ''
	//	local bError 	:= errorBlock( {|e| restoreProc( nRecno, e ) } )

	nHdl := semafControl( cLockThread )

	cEmpPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "EMPROBOXML", "", GetADV97() )))//'99'
	cFilPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "FILROBOXML", "", GetADV97() )))//'01'

	rpcSetType(3)    
	rpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )	

	begin sequence                                 

		If p973cest() 

			cDirRaiz 	:= PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
			cDirUpload  := PLSMUDSIS( cDirRaiz+"UPLOAD\")
			cDirBkp 	:= PLSMUDSIS( cDirRaiz+"UPLOAD\BACKUP\")	

			//funcao que processa e peg

			BXX->(DbGoTo(nRecno))

			cCodRDA := BXX->BXX_CODRDA
			cFilesU := allTrim( BXX->BXX_ARQIN ) 

			aRet := {}

			nTotFile	:= 0
			nVlrTot		:= 0
			nTotEve		:= 0 
			nTotGui		:= 0 
			nCont		:= 0 
			nValTot		:= 0 
			cNomArq		:= ""    
			cMsg		:= ""
			cTipGui		:= "" 
			cLotGui		:= ""
			cTissVer	:= ""

			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "INICIO PROCESSAMENTO ARQUIVO ["+cDirUpload+cFilesU+"]", 0, 0, {})
			
			if File(cDirUpload+cFilesU ) 
			
				__CopyFile( cDirUpload+cFilesU , cDirBkp+cFilesU ) 

				ptInternal(1,"Submetendo XML: " + BXX->BXX_SEQUEN) 
	
				aRet := PLSA973L(cDirUpload+cFilesU ,cCodRda,.T.,.F.,@cTipGui,@cLotGui,@nTotEve,@nTotGui,@nValTot,BXX->BXX_SEQUEN,,@cTissVer)
	
				PLSMANBXX(cCodRDA,cFilesU,cTipGui,cLotGui,nTotEve,nTotGui,nValTot,/*K_Incluir*/ 3 ,/*nRecno*/,/*lProcOk*/,aRet,,,,cTissVer)
	
				CNULL := PLSINALUP('PLROBOTXML', cCodRDA, .T., .F., cDirUpload+cFilesU,aRet) 
	
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "FINALIZANDO PROCESSAMENTO ARQUIVO ["+cDirUpload+cFilesU+"]", 0, 0, {})
				
				If ckTamArq(cDirBkp,cFilesU) > 0
					If FERASE(cDirUpload+cFilesU) == -1
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Arquivo não excluido da pasta'+cDirUpload+cFilesU, 0, 0, {})
					Else
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Arquivo excluido da pasta'+cDirUpload+cFilesU, 0, 0, {})
					Endif
				Endif
			
			else
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Arquivo não encontrado na pasta ' + cDirUpload, 0, 0, {})
			endIf
		Endif

	end sequence   

	semafControl( cLockThread, .T., nHdl )
	
	RPCClearEnv()
return

Static function ckTamArq(cDirBkp,cFile)
Local oFile
Local cNomFull := cDirBkp + cFile
Local nTamFil := 0

oFile := FWFileReader():New(cNomFull)
if (oFile:Open())
   nTamFil := oFile:getFileSize()
   oFile:Close()
endif

Return nTamFil

//-------------------------------------------------------------------

static function semafControl( cLock, lLibera, nHdl )

	default lLibera := .F.

	makeDir(GetPathSemaforo())

	if ( lLibera )
		fClose( nHdl )
	else

		If file(cLock)
			nHdl := fOpen(cLock,16)
		Else
			nHdl := fCreate(cLock)
		EndIf 

	endif

return nHdl
                                                         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³XmlRoute  ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Importante:[Romulo Ferrari 13/02/2017] - A função abaixo é a antiga XmlRoute. Teve seu nome alterado para que 
os clientes não precisem alterar o appserver.ini para começar a usar a nova função do robo.
Esta função foi mantida no fonte para eventual consulta, mas não será mais utilizada. 


/*/    
Function OldXmlRoute

Local nH		:= 0
Local nI 		:= 1 
Local nJ		:= 1
Local nCont 	:= 0        
Local nTry 		:= 1
LOCAL nkJS 		:= 0 
LOCAL aJbs 		:= {}
Local aSlvArq 	:= {} 
LOCAL aFilesImp := {}
LOCAL aFilReal  := {}
LOCAL lProcess  := .T.
LOCAL lImport	:= .T.
LOCAL lJob 		:= .T.
LOCAL cDirRaiz 	:= ""
LOCAL cDirUpload:= ""
LOCAL cDirBkp 	:= "" 	
LOCAL cEmpPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "EMPROBOXML", "", GetADV97() )))//'99'
LOCAL cFilPos 	:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "FILROBOXML", "", GetADV97() )))//'01'

 

rpcSetType(3)    
RpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )

 
 
 
// Monta semáforo para não chamar mais que um robo, nao foi possivel inciar o PLSABRESEM pois ele fica em loop infinito... nesse caso aqui depois de 10 tentativas eu derrubo ele..
While nCont <= 10
	nH := fcreate('XMLFROUTE.SMF')
	If nH == -1
		nCont++
		Sleep(100)
		Loop
	EndIf
	Exit
EndDo

If nH == -1
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Robo de importação/processamento XML ja esta iniciado em outra Thread e nao sera iniciado novamente.", 0, 0, {})
	RETURN
endif
	
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Robo de importação/validacao XML iniciado com sucesso!!", 0, 0, {})

	If !p973cest()    
	     return
	Endif      
	      
	cDirRaiz 	:= PLSMUDSIS( GetNewPar("MV_TISSDIR","\TISS\") )
	cDirUpload  := PLSMUDSIS( cDirRaiz+"UPLOAD\")
	cDirBkp 	:= PLSMUDSIS( cDirRaiz+"UPLOAD\BACKUP\") 	
    		
	aFilesProc  := Directory(cDirUpload+"\*.xml") //pego os arquivos a serem validados, e coloco o processo para durmir
	sleep(5000)	
	aFiles2     := Directory(cDirUpload+"\*.xml") //pego os arquivos a serem validados, e vou comparar com o anterior
    
	For nI:=1 to Len(aFiles2)
 		//se o arquivo é igual e o tamanho eh igual eu processo ele, pois isso significa que o arquivo ja foi submetido 
 		//Daher - LEMBRANDO QUE ESTOU FAZENDO ASSIM POIS EXISTE UMA LIMITACAO NO PROTHEUS QUE QUANDO VC SUBMETE VIA PORTAL O ARQUIVO ELE NAO SOLTA O ARQUIVO
 		//ELE FICA PRESO ATE O MOMENTO QUE O WS CAI, POR ISSO QUE A FORMA DE ABRIR O ARQUIVO EXCLUSIVO NAO FUNCIONA...
 		If (nJ := Ascan(aFilesProc,{|x| x[1] == aFiles2[nI][1] .and. x[2] == aFiles2[nI][2] .and. x[3] == aFiles2[nI][3] .and. x[4] == aFiles2[nI][4] .and. x[5] == aFiles2[nI][5] })) > 0
 	    	aadd(aFilReal,aFilesProc[nJ])
 	   	Endif
 	   	
    Next
    
    aFilesProc := aClone(aFilReal)
    For nI:=1 to Len(aFilesProc)   //significa que o arquivo ja foi processado
    	If File(cDirBkp+aFilesProc[nI][1])  
    		//se o arquivo esta na caixa de backup e nao esta na BXX significa que o prestador deletou ele via portal entao eu deleto ele da caixa de backup
    		cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
			cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
			cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
			cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
			cSql += " and D_E_L_E_T_ = ' ' "  
			PlsQuery(cSql,"TTrbBXX")
    		
    		If TTrbBXX->(Eof()) .or. TTrbBXX->REC == 0
    			Erase(cDirBkp+aFilesProc[nI][1])
    		Else	
    			Erase(cDirUpload+aFilesProc[nI][1])//tento apagar o arquivo... uma hora eu vou conseguir apaga-lo...
	    		aFilesProc[nI][1] := ""
    		Endif
    		TTrbBXX->(DbCloseArea())
    	Endif
    Next    

	If lProcess
		
		For nI:=1 To Len(aFilesProc)
			If Empty(aFilesProc[nI][1])
			     loop
			Endif

			cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
			cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
			cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
			cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
			cSql += " and BXX_STATUS = '0' "//enviado
			cSql += " and BXX_TPNFS  = '1' "
			cSql += " and D_E_L_E_T_ = ' ' "  
			PlsQuery(cSql,"TrbBXX")
			
			If !TrbBXX->(Eof()) .and. !Empty(TrbBXX->REC)
				                                      
    			aJbs 	:= {}
				nRecBxx := TrbBXX->REC
    			BXX->(DbGoTo(nRecBXX))
    			
    			cCodRDA := BXX->BXX_CODRDA
              cFilesU := aFilesProc[nI][1]   		    			
         		
         		aadd(aJbs,{nRecBxx,cCodRDA,cDirUpload,cFilesU,cDirBkp})
				plrrjob(aJbs)
				
			Else
				
				cSql := " select R_E_C_N_O_ REC from "+RetSqlname("BXX")
				cSql += " where BXX_FILIAL = '"+xFilial("BXX")+"'"
				cSql += " and BXX_CODINT = '"+PlsIntPad()+"'"
				cSql += " and (BXX_ARQIN  = '"+lower(aFilesProc[nI][1])+"' OR BXX_ARQIN  = '"+aFilesProc[nI][1]+"')"
				cSql += " and BXX_STATUS <> '0' "
				cSql += " and D_E_L_E_T_ = ' ' "  
				PlsQuery(cSql,"Tr2BXX")

				If !Tr2BXX->(Eof()) .and. !Empty(Tr2BXX->(REC)) .and. File(cDirUpload+aFilesProc[nI][1]) 
					nHIn := 0
					If !File(cDirBkp+aFilesProc[nI][1])  
						__CopyFile( cDirUpload+aFilesProc[nI][1] , cDirBkp+aFilesProc[nI][1] ) 
					Endif
					
					If ckTamArq(cDirBkp,aFilesProc[nI][1]) > 0
						Erase(cDirUpload+aFilesProc[nI][1])
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "PLROBOTXML -> arquivo ja processado ["+aFilesProc[nI][1]+"], efetuando a exclusao fisica do xml do servidor....", 0, 0, {})
					Endif                                                                                                                        
					
				Elseif File(cDirUpload+aFilesProc[nI][1]) //arquivo esta na pastinha e nao esta no BXX, é porque alguem jogou ele lá... eu deleto ele...
					nHIn := 0
					If !File(cDirBkp+aFilesProc[nI][1])  
						__CopyFile( cDirUpload+aFilesProc[nI][1] , cDirBkp+aFilesProc[nI][1] ) 
					Endif
					If ckTamArq(cDirBkp,aFilesProc[nI][1]) > 0
						Erase(cDirUpload+aFilesProc[nI][1])
						FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "PLROBOTXML -> arquivo na pasta de upload, sem estar no BXX, ["+aFilesProc[nI][1]+"], efetuando a exclusao fisica do xml do servidor....", 0, 0, {})
					Endif
					
				Endif       
				Tr2BXX->(DbCloseArea())	
				
			Endif
			TrbBXX->(DbCloseArea())
		Next          
	Endif

fclose(nH) // Libera semáforo do Routeador

Return
      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³plrrjob   ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/    
function plrrjob(aJbs)
LOCAL nI   :=1   
LOCAL nTry := 1
LOCAL nHIn := 0
	
For nI:=1 to Len(aJbs)    
	nRecBXX		:= aJbs[nI][1]	
	cCodRDA     := aJbs[nI][2]
	cDirUpload	:= aJbs[nI][3]
	cFilesU		:= aJbs[nI][4]
	cDirBkp		:= aJbs[nI][5]
	                
	BXX->(DbGoTo(nRecBXX))
										
	aRet := {}

	nTotFile		:= 0
	nVlrTot		:= 0
	nTotEve		:= 0 
	nTotGui		:= 0 
	nCont			:= 0 
	nValTot		:= 0 
	cNomArq		:= ""    
	cMsg			:= ""
	cTipGui		:= "" 
	cLotGui		:= ""
	cTissVer		:= ""
	
	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "ROBOT PROCESSANDO ARQUIVO ["+cDirUpload+cFilesU+"]", 0, 0, {})
	
	aRet := PLSA973L(cDirUpload+cFilesU,cCodRda,.t.,.f.,@cTipGui,@cLotGui,@nTotEve,@nTotGui,@nValTot,BXX->BXX_SEQUEN,,@cTissVer)
				
	PLSMANBXX(cCodRDA,cFilesU,cTipGui,cLotGui,nTotEve,nTotGui,nValTot,K_Incluir,/*nRecno*/,/*lProcOk*/,aRet,,,,cTissVer)
	
	CNULL := PLSINALUP('PLROBOTXML', cCodRDA, .T., .F., cDirUpload+cFilesU,aRet) 

	FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "ROBOT FINALIZANDO PROCESSAMENTO DE ARQUIVO ["+cDirUpload+cFilesU+"]", 0, 0, {})
	 
	__CopyFile( cDirUpload+cFilesU , cDirBkp+cFilesU ) 
	
	If ckTamArq(cDirBkp,cFilesU) > 0
		
		nHIn := fopen(cDirUpload+cFilesU)
		
		FClose(nHIn)
		If FERASE(cDirUpload+cFilesU) == -1
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01','Arquivo não excluido da pasta'+cDirUpload+cFilesU, 0, 0, {})
  		Else
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', 'Arquivo excluido da pasta'+cDirUpload+cFilesU, 0, 0, {})
  		Endif
		   
	Endif            
	
Next        

return    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³p973cest  ³Autor  ³ Daher			              ³ Data ³ 09.11.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
function p973cest() 
LOCAL nI	:= 1 
LOCAL lRet  := .T.  
LOCAL cDirRaiz := GetNewPar("MV_TISSDIR","\TISS\")      
LOCAL aDirs := {PLSMUDSIS( cDirRaiz ),;
				PLSMUDSIS( cDirRaiz+"CAIXAENTRADA\" ),;
				PLSMUDSIS( cDirRaiz+"SCHEMAS\" ),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\"),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\BACKUP\") ,;
				PLSMUDSIS( cDirRaiz+"LOG\" ),;
				PLSMUDSIS( cDirRaiz+"TEMP\" ),;
				PLSMUDSIS( cDirRaiz+"CAIXASAIDA\" ),;
				PLSMUDSIS( cDirRaiz+"PROCESSADOS\" ),;
				PLSMUDSIS( cDirRaiz+"NAOPROCESSADOS\" ),;
				PLSMUDSIS( cDirRaiz+"DOWNLOAD\"),;
				PLSMUDSIS( cDirRaiz+"UPLOAD\MANUAL\")}

For nI:=1 to Len(aDirs)	                 
	If !ExistDir(aDirs[ni])
		If MakeDir( aDirs[ni] ) <> 0
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Diretorio não encontrado e não foi possivel cria-lo ["+aDirs[ni]+")", 0, 0, {})
			lRet := .F.
		EndIf
	EndIf
Next
return lRet
