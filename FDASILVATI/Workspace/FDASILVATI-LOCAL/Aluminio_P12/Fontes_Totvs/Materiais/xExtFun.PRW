#INCLUDE "EXTXDEF.CH"
#INCLUDE "XEXTFUN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} xTAFGetStru

	Funcao retorna a estrutura das tabelas
	
	@param:
	cTabStru - Tabela 
	
	@return:
	aEstru - Array contendo estrutura da tabela e indice
	
	@author Demetrio Fontes De Los Rios / Felipe C. Seolin
	@since 07/10/2013
	@version 1.0

/*/
//-------------------------------------------------------------------
Function xExtGetStru(cTabStru) 

Local aEstru	 := {}
Local aInd		 := {}  
Local aRet 		 := {}     

DEFAULT cTabStru := "TAFST2"

//-------------------------------------------------------------------
// ESTRUTURA DAS ST (SHARED TABLE)
If cTabStru$"TAFST1|TAFST2"      

	//-------------------------------------------------------------------
	// Estrutura Campos Tabela
	aAdd(aEstru,{"TAFFIL"   ,"C",010,0})      
	aAdd(aEstru,{"TAFCODMSG","C",001,0})
	aAdd(aEstru,{"TAFSEQ"   ,"C",003,0})
	aAdd(aEstru,{"TAFTPREG" ,"C",010,0})
	aAdd(aEstru,{"TAFKEY"   ,"C",100,0})
	aAdd(aEstru,{"TAFSTATUS","C",001,0})      
	aAdd(aEstru,{"TAFIDTHRD","C",010,0})
	aAdd(aEstru,{"TAFMSG"   ,"M",010,0})

	//-------------------------------------------------------------------
	// Indice - Unique
	aAdd(aInd,{"TAFFIL","TAFCODMSG","TAFSEQ","TAFTPREG","TAFKEY"})
	aAdd(aInd,{"TAFSTATUS","TAFIDTHRD","TAFSEQ"})

EndIf       
                                                                 
//-------------------------------------------------------------------
// Retorno sempre sera array de 2 posicioes
// onde a primeira e' a estrutura da tabela e segunda os indices.
aRet := { aEstru, aInd }

Return aRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtCriaTB - TAFAINTEG
	
	Funcao de criacao/abertura de tabelas nos bancos 
	
	@param:
	
	aTopInfo - Informacoes para conexao ao dbAccess 
	cTAB     - Nome da Tabela
	cAlias   - Alias da Tabela
	cDriver  - RDD Controlador
	adbStru  - Estrutura da Tabela
	aOrdBag  - Indices da Tabela 
	
	@return:
	
	lxExtCriaTB - lxExtCriaTB .T. tabela criada/aberta com sucesso, caso contrario .F.
	
	@author Demetrio Fontes De Los Rios / Felipe C. Seolin / Rodrigo dos Santos  
	@since 07/10/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtCriaTB(aTopInfo,cTAB,cAlias,cDriver,adbStru,aOrdBag) //xExtExtCriaTB
	
	Local cTopKey		:= "@!!@"
	Local cLockByName	:= "xExtCriaTB"+cTAB   //xExtCriaTB
	
	Local lTopKey		:= .F.
	Local lxExtCriaTB	:= .F.
	Local lLockByName	:= .F.
	
	Local nATT 

	//-------------------------------------------------------------------
	// Istanciando a estrutura da tabela 
	Local oFWStr		:= FWTableStruct():New(cTAB,cAlias,cDriver)

	//-------------------------------------------------------------------
	// Istanciando a conexao    
	Local oFWDDL		:= FWTableDDL():New()
	                 
	//-------------------------------------------------------------------
	// Adiciona a estrutura e indices da Tabela
	aEval(adbStru,{|x,y|oFWStr:AddField(adbStru[y][1],adbStru[y][2],adbStru[y][3],adbStru[y][4])}) 
	aEval(aOrdBag,{|x,y|oFWStr:AddIndex(AllTrim(StrZero(y,2)),aOrdBag[y])})
	oFWStr:Activate()	   
	
	//-------------------------------------------------------------------
	// Efetuando a Conexao
	lTopKey := .NOT.(SubStr(cTopKey,1,1)$aTopInfo[4])
	oFWDDL:AddDbAcess(aTopInfo[1],aTopInfo[2],aTopInfo[3],IF(lTopKey,cTopKey,"")+aTopInfo[4],aTopInfo[5])     
	oFWDDL:SetTableStruct(oFWStr)
	oFWDDL:Activate()
	
	//-------------------------------------------------------------------
	// Verifica se tabela existe para criar
	lxExtCriaTB := oFWDDL:TblExists()
	IF .NOT.(lxExtCriaTB)
		nATT		:= 0
		lLockByName	:= LockByName(cLockByName)
		While (.NOT.(lLockByName).and..NOT.(lxExtCriaTB))
			//-------------------------------------------------------------------
			// Verifica se a tabela foi criada por outra instancia
			lxExtCriaTB := oFWDDL:TblExists()
			IF(lxExtCriaTB)
				EXIT
			EndIF
			IF (++nATT>EXT_NATTEMPTS)
				EXIT
			ENDIF
			Sleep(EXT_NIPCSLEEP)
			lLockByName := LockByName(cLockByName)
		End While		
	EndIF
	
	//-------------------------------------------------------------------
	// Cria a Tabela
	IF (.NOT.(lxExtCriaTB).and.(lLockByName))
		nATT	:= 0
		While .NOT.(lxExtCriaTB)
			//-------------------------------------------------------------------
			// Tenta criar a Tabela
			oFWDDL:CreateTable()
			//-------------------------------------------------------------------
			// Verifica se a Tabela Existe
			lxExtCriaTB := oFWDDL:TblExists()
			IF(lxExtCriaTB)
				EXIT
			EndIF
			IF (++nATT>EXT_NATTEMPTS)
				EXIT
			ENDIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF

	//-------------------------------------------------------------------
	// Abre tabela existente
	IF (lxExtCriaTB)
		lxExtCriaTB	:= oFWDDL:OpenTable()
	EndIF	 

	//-------------------------------------------------------------------
	// Libera o Semaforo
	IF (lLockByName)
		UnLockByName(cLockByName)
	EndIF	

	//-------------------------------------------------------------------
	// Libera o Objeto
	oFWStr 	:= FreeObj(oFWStr)
	oFWDDL	:= FreeObj(oFWDDL)

Return(lxExtCriaTB)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtMsgJob

	Define o Destino das Mensagens. 
	
	DEFAULT 1-EXT_MSGCONOUT : Mensagem via ConOut
	
	@param:
	
	xOutPut - Mensagem a ser executada no server/monitor - Pode ser 'C' ou 'A'    
	nOutPut - Opcao de apresentacao da mensagem conforme constantes definidas em: EXTXDEF.PRW
		      1-EXT_MSGCONOUT     : Mensagem via ConOut
		      2-EXT_MSGALERT      : Mensagem via MsgAlert
		      3-EXT_MSGINFO       : Mensagem via MsgInfo
		      4-EXT_MSGSTOP       : Mensagem via MsgStop
		      5-EXT_MSGINTERNAL   : Mensagem via PTInternal
		      6-EXT_MSGHELP       : Mensagem via Help
		      7-EXT_MSGLOG        : Mensagem via LOG
	
	@return: cOutPut
	
	@author Demetrio Fontes De Los Rios / Rodrigo dos Santos  
	
	@since 07/10/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtMsgJob(xOutPut,nOutPut) 

	Local cCRLF
	Local cOutPut	 := ""
	Local cProcName	 := ProcName()
	Local cProcName1 := ProcName(1)

	DEFAULT nOutPut := EXT_MSGCONOUT		
	DEFAULT xOutPut	:= ""      
	
	IF .NOT.(nOutPut==EXT_MSGLOG)
		IF (ValType(xOutPut)=="A")
			cCRLF		 := CRLF
			aEval(xOutPut,{|x|cOutPut+=xOutPut[x]+cCRLF}) 
		Else
			cOutPut := xOutPut
		EndIF
		cOutPut := "[EXT]["+cProcName1+"]["+cEXT_NToS(ProcLine(1))+"]["+DToS(MsDate())+"]["+Time()+"][MSG]"+cOutPut
	EndIF
	
	IF (nOutPut==EXT_MSGCONOUT)
		ConOut(cOutPut)
	ElseIF (nOutPut==EXT_MSGALERT)
		ApMsgAlert(cOutPut,cProcName1)
	ElseIF (nOutPut==EXT_MSGINFO)
		APMsgInfo(cOutPut,cProcName1)
	ElseIF (nOutPut==EXT_MSGSTOP)
		APMsgStop(cOutPut,cProcName1)
	ElseIF (nOutPut==EXT_MSGINTERNAL)
		xExtInternal(cOutPut)
	ElseIF (nOutPut==EXT_MSGHELP)
		Help("",1,cProcName,NIL,OemToAnsi(cOutPut),1,0)
	ElseIF (nOutPut==EXT_MSGLOG)
		IF (ValType(xOutPut)=="A")
			xExtMakeLog({aLogFile},{cProcName1},NIL,.T.,NIL,cProcName1,"G","L",NIL,.F.)
		EndIF
	EndIF
	
Return(cOutPut)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtMakeLog

	Geração de Relatorio de LOG
	
	@param:
	
	aLogFile   - Array que contem os Detalhes de Ocorrencia de Log
	aLogTitle  - Array que contem os Titulos de Acordo com as Ocorrencias
	cPerg      - Pergunte a Ser Listado
	lShowLog   - Se mostrará o Log após o processamento MsSpool
	cLogName   - Nome Alternativo do Log
	cTitulo    - Titulo do Relatório de Log
	cTamanho   - Tamanho Vertical/Horizontal do Relatorio de Log ("P","M","G")
	cLandPort  - Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
	aRet       - Array com a Mesma Estrutura do aReturn
	lAddOldLog - Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
	
	@return: cLogFile
	
	@author Rodrigo dos Santos  
	
	@since 19/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtMakeLog(aLogFile,aLogTitle,cPerg,lShowLog,cLogName,cTitulo,cTamanho,cLandPort,aRet,lAddOldLog)
Return(fMakeLog(@aLogFile 	,;//Array que contem os Detalhes de Ocorrencia de Log
				@aLogTitle	,;//Array que contem os Titulos de Acordo com as Ocorrencias
				@cPerg		,;//Pergunte a Ser Listado
				@lShowLog	,;//Se Havera "Display" de Tela
				@cLogName	,;//Nome Alternativo do Log
				@cTitulo	,;//Titulo Alternativo do Log
				@cTamanho	,;//Tamanho Vertical/Horizontal do Relatorio de Log ("P","M","G")
				@cLandPort	,;//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
				@aRet		,;//Array com a Mesma Estrutura do aReturn
				@lAddOldLog	 ;//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
			   );
)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSlice

	Prepare os Registros para Execucao na Thread conforme cTopSelect
	
	@param:

	cTableName - Tabela que será utilizada
	cTopSelect - String contendo o numero maximo de registros para Processamento
	cIDThread  - ID que identifica a Thread em Processamento
	cStatusR   - Status a ser utilizado para Leitura
	cStatusW   - Status a ser utilizado para Gravacao
	lIDThread  - Se considera cIDThread no Processamento da Query
	lMsgJob	   - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	aDBMSConn  - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	
	@return:
	
	lExtSlice - .T. se o processamento foi OK , .F. Caso Contrário
		 
	@author Demetrio Fontes De Los Rios / Rodrigo dos Santos  
	
	@since 07/10/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSlice(cTableName,cTopSelect,cIDThread,cStatusR,cStatusW,lIDThread,lMsgJob,aDBMSConn)

	Local cSlcQry
	Local cUPdQry
	Local cTcGetDB		:= Upper(AllTrim(TcGetDB()))

	Local cFRecno
	Local cFDeleted

	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lExtSlice		:= .F.
	Local lLockByName	:= .F.

	Local nATT

	DEFAULT cTopSelect := "100"
	DEFAULT cIDThread  := "__NOID__"
	DEFAULT cStatusR   := xExtStsReady()
	DEFAULT cStatusW   := xExtStsProc()
	DEFAULT lIDThread  := .F.
	DEFAULT lMsgJob	   := .F.
	
	cFRecno 	:= IF(lAs400,"RRN("+cTableName+")","R_E_C_N_O_")
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")
	
	cSlcQry := "SELECT "+IF(!(cTcGetDB$"INFORMIX"),("TOP "+cTopSelect),/*("FIRST "+cTopSelect)*/"")+" EXTSLICE."+cFRecno
	cSlcQry += "  FROM "+cTableName+" EXTSLICE"
	cSlcQry += " WHERE EXTSLICE.EXTSTATUS='"+cStatusR+"' AND EXTSLICE.EXTCODMSG='2' AND EXTSLICE."+cFDeleted+"=' '"
	IF ( lIDThread )
		cSlcQry += "   AND EXTSLICE.EXTIDTHRD='"+cIDThread+"'"
	EndIF

	cUPdQry := "UPDATE "+cTableName
	cUPdQry += "   SET "+cTableName+".EXTSTATUS='"+cStatusW+"'"
	IF ( lIDThread )
		cUPdQry += " ,"+cTableName+".EXTIDTHRD='"+Space(Len(cIDThread))+"'"
	Else
		cUPdQry += " ,"+cTableName+".EXTIDTHRD='"+cIDThread+"'"
	EndIF
	cUPdQry += " WHERE "+cTableName+"."+cFRecno+" IN("+cSlcQry+")"

	nATT := 0
	While .NOT.(lLockByName:=LockByName("xExtSlice"))
		IF (++nATT>EXT_NATTEMPTS)
			EXIT
		ENDIF
		Sleep(EXT_NIPCSLEEP)
	End While
	
	IF (lLockByName)
		
		lExtSlice := xExtSQLExec(cUPdQry,aDBMSConn)
		
		IF (lMsgJob)
			IF (lExtSlice)
				xExtMsgJob("[IDTHREAD]["+cIDThread+"][TcSQLExec][Query]["+cUPdQry+"]")
			Else 
				xExtMsgJob("[IDTHREAD]["+cIDThread+"][TcSQLExec][TCSQLError]["+TCSQLError()+"][Query]["+cUPdQry+"]")
			EndIF
		EndIF	
		
		UnlockByName("xExtSlice")
		
	Else
	
		IF (lMsgJob)
			xExtMsgJob("[IDTHREAD]["+cIDThread+"][UNABLE TO LOCKBYNAME: xExtSlice]")
		EndIF
	
	EndIF
	
Return(lExtSlice)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtChkSlice

	Verificar Threads Pendentes (Executada apenas via StartJOB)

	@param:
	
	oProcess     - Objeto do tipo tNewProcess/MsNewProcess
	cTableName   - Tabela que sera verificada
	cProcName    - Funcao utilizada para semaforizar o Slice
	lMsgJob      - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	aDBMSConn    - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	
	@return:
	
	lExtChkSlice - .T. se o processamento foi OK , .F. Caso Contrário
		 
	@author Rodrigo dos Santos  
	
	@since 06/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtChkSlice(oProcess,cTableName,cProcName,lMsgJob,aDBMSConn)

	Local aFiles
	
	Local cExt
	Local cMask
	Local cFile
	Local cPath
	Local cPathFile
	Local cTopSelect
	Local cIDThreadFile
	
	Local cStatusR
	Local cStatusW
	
	Local cFiles
	Local cIncRegua

	Local lError
	Local loProcess		:= (ValType(oProcess)=="O")
	Local lExtChkSlice	:= .F.
	Local lLockByName	:= .F.
	
	Local nfh
	Local nATT
	Local nFile
	Local nFiles

	Local oRTime
	Local oProgress1
	Local oProgress2
	
	BEGIN SEQUENCE

		IF Empty(cProcName)
			BREAK
		EndIF

		//-------------------------------------------------------------------
		// Obtem o numero de registros a serem verificados por Thread
		// Observacao: Sempre considerar EXT_MAXDBSLICE na verificacao
		cTopSelect := cEXT_NToS(EXT_MAXDBSLICE)

		//-------------------------------------------------------------------
		// Carrega os "Status" a serem verificados
		cStatusR	:= xExtStsProc()
		cStatusW	:= xExtStsReady()

		//-------------------------------------------------------------------
		// Carrega os arquivos a serem verificados
		aFiles := Array(0)
		cExt   := ("."+Lower(cProcName))
		cPath  := EXT_CIPCPATHCONTROL
		cMask  := cPath
		cMask  += "*"+cExt+"*"
		nFiles := aDir(cMask,@aFiles)
		
		//-------------------------------------------------------------------
		// Atualiza informacoes de mensagens de Processamento
		IF (loProcess)
			cFiles		:= cEXT_NToS(nFiles)
			oProcess:SetRegua1(nFiles)
			oRTime		:= xExtRemaining():New(nFiles)
			oProgress1	:= xExtProgress():New()
			oProgress2	:= xExtProgress():New()
		EndIF

		For nFile := 1 To nFiles
			//-------------------------------------------------------------------
			// Obtem o arquivo a ser verificado
			cFile	  := Lower(aFiles[nFile])
			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				//-------------------------------------------------------------------
				// "Final"###"Média"
				cIncRegua := "["+oProgress1:Eval()+"]"
				cIncRegua += " | ["+cEXT_NToS(nFile)+"/"+cFiles+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime:GetdEndTime())+"]["+oRTime:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime:GetcMediumTime()+"]"
				oProcess:IncRegua1(cIncRegua)
				//-------------------------------------------------------------------
				//"Verificando o(s) Slice(s) Pendente(s): "
				cIncRegua := "["+oProgress2:Eval()+"]"
				cIncRegua += " | ["+STR0037+cFile+"]"
				oProcess:IncRegua2(cIncRegua)
			EndIF
			//-------------------------------------------------------------------
			// Carrega o Path do arquivo
			cPathFile := (cPath+cFile)
			//-------------------------------------------------------------------
			// Verifica se é um arquivo de erro
			lError	  := ("error"$cPathFile)
			//-------------------------------------------------------------------
			// Verifica a Existencia do arquivo
			IF File(cPathFile)
				//-------------------------------------------------------------------
				// Tenta obter a Exclusividade
				IF xExtSControl(@cPathFile,.F.)
					While .NOT.(lLockByName:=LockByName(cPathFile))
						IF (++nATT>EXT_NATTEMPTS)
							EXIT
						ENDIF
						Sleep(EXT_NIPCSLEEP)
						IF .NOT.(File(cPathFile))
							EXIT
						EndIF
					End While
					//-------------------------------------------------------------------
					// Verifica se Conseguiu o LOCK do arquivo
					IF (lLockByName)
						//-------------------------------------------------------------------
						// Uma nova verificacao. Se não existir foi utilizado por outro processo
						IF File(cPathFile)
							nfh := fOpen(cPathFile,FO_EXCLUSIVE)
							IF (fError()==0)
								cIDThreadFile := Upper(StrTran(cFile,cExt+(lError,"error",""),""))
								//-------------------------------------------------------------------
								// Efetua a "limpeza" para uso por uma nova Thread
								IF xExtSlice(@cTableName,@cTopSelect,@cIDThreadFile,@cStatusR,@cStatusW,.T.,@lMsgJob,@aDBMSConn)
									//-------------------------------------------------------------------
									// Se "limpeza" OK, libera e exclui os arquivos
									fClose(nfh)
									xExtSControl(@cPathFile,.T.)
									IF File(cPathFile)
										fErase(cPathFile)
									EndIF
									IF File(cPathFile+"error")
										fErase(cPathFile+"error")
									EndIF
								EndIF
							EndIF
						EndIF
						//-------------------------------------------------------------------
						// Libera o LOCK do arquivo
						UnLockByName(cPathFile)
					EndIF	
				EndIF
			EndIF
			//-------------------------------------------------------------------
			// Calcula o Tempo de Processamento
			IF (loProcess)
				oRTime:Calcule()
			EndIF	
		Next nFile
		
		lExtChkSlice := .T.

	END SEQUENCE

Return(lExtChkSlice)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSliceDel

	Funcao para Slice dos Registros a serem deletados
	
	@param:
	
	cTableName - Tabela que tera os registros deletados
	cTopSelect - Numero de Registros a serem Processados
	cIDThread  - ID que identifica a Thread em Processamento
	cStatusD   - Status para a Verificacao da Delecao
	lMsgJob    - Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	aDBMSConn  - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	
	@return:
	
	lExtSliceDel - .T. se o processamento foi OK , .F. Caso Contrário
		 
	@author Rodrigo dos Santos  
	
	@since 07/10/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSliceDel(cTableName,cTopSelect,cIDThread,cStatusD,lMsgJob,aDBMSConn)

	Local cSlcQry
	Local cUpdQry
	Local cTCGetDB		:= Upper(AllTrim(TcGetDB()))

	Local cFRecno
	Local cFDeleted

	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lExtSliceDel	:= .F.
	Local lLockByName	:= .F.
	
	Local nATT

	DEFAULT cTopSelect	:= "100"
	DEFAULT cStatusD   	:= xExtStsFinal()
	DEFAULT lMsgJob		:= .T.
	
	cFRecno 	:= IF(lAs400,"RRN("+cTableName+")","R_E_C_N_O_")
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")
	
	cSlcQry	:= "SELECT "+IF(!(cTcGetDB$"INFORMIX"),("TOP "+cTopSelect),/*("FIRST "+cTopSelect)*/"")+" EXTSLICE."+cFRecno
	cSlcQry	+= "  FROM "+cTableName+" EXTSLICE"
	IF ("!"$cStatusD)
		cStatusD := StrTran(cStatusD,"!","")
		cSlcQry	 += " WHERE EXTSLICE.EXTSTATUS<>'"+cStatusD+"' AND EXTSLICE."+cFDeleted+"<>'*'"
	Else
		cSlcQry	 += " WHERE EXTSLICE.EXTSTATUS='"+cStatusD+"' AND EXTSLICE."+cFDeleted+"<>'*'"
	EndIF	

	cUpdQry := "UPDATE "+cTableName
	cUpdQry += "   SET "+cTableName+"."+cFDeleted+"='*'"        
	cUpdQry += " WHERE "+cTableName+"."+cFRecno+" IN("+cSlcQry+")"
	
	nATT := 0
	While .NOT.(lLockByName:=LockByName("xExtSliceDel"))
		IF (++nATT>EXT_NATTEMPTS)
			EXIT
		ENDIF
		Sleep(EXT_NIPCSLEEP)
	End While
	
	IF (lLockByName)
	
		lExtSliceDel := xExtSQLExec(cUpdQry,aDBMSConn)
		
		IF (lMsgJob)
			DEFAULT cIDThread := "__NOID__"
			IF (lExtSliceDel)
				xExtMsgJob("[IDTHREAD]["+cIDThread+"][TcSQLExec][Query]["+cUpdQry+"]")
			Else 
				xExtMsgJob("[IDTHREAD]["+cIDThread+"][TcSQLExec][TCSQLError]["+TCSQLError()+"][Query]["+cUpdQry+"]")
			EndIF
		EndIF	
		
		UnlockByName("xExtSliceDel")
		
	Else

		IF (lMsgJob)
			xExtMsgJob("[IDTHREAD]["+cIDThread+"][UNABLE TO LOCKBYNAME: xExtSliceDel]")
		EndIF
	
	EndIF	
	
Return(lExtSliceDel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ExtGetData

	Transforma a data no formato AAAA-MM-DD para o formato indicado no
	parametro cFormato
	
	@param:	  
	cData    - Data a ser transformada
	cFormato - Formato no qual a data deve ser retornada
	cSep     - Indica o separador que deve ser utilizado no retorno
	
	@author Anderson Costa / Rodrigo dos Santos
	
	@since 28/10/2013
	@version 2.0
/*/
//-------------------------------------------------------------------
Function ExtGetData(cData,cFormato,cSep)

Local cRet := cData

Local cDia
Local cMes
Local cAno

IF !Empty(cData)

	DEFAULT cFormato := "DDMMAAAA"
	DEFAULT cSep     := ""
	
	IF (cFormato$"DDMMAAAA|AAAAMMDD")
	
		cSep := AllTrim(cSep)
	
		cDia := SubStr(cData,9,2)
		cMes := SubStr(cData,6,2)
		cAno := SubStr(cData,1,4)
	
		IF (cFormato=="DDMMAAAA")
			cRet := cDia+cSep+cMes+cSep+cAno
		ElseIF (cFormato=="AAAAMMDD")
			cRet := cAno+cSep+cMes+cSep+cDia
		EndIF

	EndIF

EndIF   

Return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtTabST1
	
	Retornar o Nome da Tabela EXT_ST1TAB
	
	@param: <void>
	
	@return: EXT_ST1TAB
	
	@author Rodrigo dos Santos  
	@author Rodrigo dos Santos  
	@author Rodrigo dos Santos  
	
	@since 16/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtTabST1()
Return(EXT_ST1TAB)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtTabST2

	Retornar o Nome da Tabela EXT_ST2TAB
	
	@param: <void>
	
	@return: EXT_ST2TAB
	
	@author Rodrigo dos Santos  
	
	@since 16/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtTabST2()
Return(EXT_ST2TAB)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtStsReady
	
	Retorna o Status "em leitura" de um processo do TAF
	
	@param: <void>
	
	@return: EXT_STSREADY (Status para Leitura)
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtStsReady()
Return(EXT_STSREADY)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtStsProc

	Retorna o Status "em Processamento" de um processo do EXT
	
	@param: <void>
	
	@return: EXT_STSPROC (Status para Processamento)
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtStsProc()
Return(EXT_STSPROC)
 
//-------------------------------------------------------------------
/*/{Protheus.doc} xExtStsFinal

	Retorna o Status "Final" de um processo do TAF
	
	@param: <void>
	
	@return: EXT_STSFINAL (Status de finalização de Processamento)
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtStsFinal()
Return(EXT_STSFINAL)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSemaphore

	Funcao para retornar os Semaforos para os processo via IPC
	
	@param:
	
	cType - Tipo do Semaforo (DEFAULT IPC)
	lInc  - Se Incrementa o Semaforo (DEFAULT .T.)
	nSize - Tamanho do Semaforo (DEFAULT 7)	  
	
	@return: cEXTSMPR
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSemaphore(cType,lInc,nSize)
	
	Local aFiles		:= Array(0)
	
	Local cExt
	Local cFile
	Local cEXTSMPR
	Local cEXTSMPF
	Local cProcName		:= ProcName()
	Local cFileControl
	Local cPathControl  := EXT_CIPCPATHCONTROL
	
	Local nATT			:= 0
	Local nType
	Local nFile
	Local nFiles
	Local nFileControl

	Local lFileControl
	
	Static __aEXTTSMT
	
	DEFAULT cType := "IPC"
	DEFAULT nSize := 7
	
	IF .NOT.( ValType(__aEXTTSMT)=="A" )
		__aEXTTSMT := Array(0)
	EndIF
	
	nType := aScan(__aEXTTSMT,{|e|e[1]==cType})
	IF ( nType == 0 )
		aAdd(__aEXTTSMT,{cType,nSize})
		nType	:= Len(__aEXTTSMT)
	EndIF
	nSize		:= __aEXTTSMT[nType][2]
	
	cExt		:= ("."+Lower(cType+cProcName))

	While .NOT.(LockByName(cExt))
		IF (++nATT>EXT_NATTEMPTS)
			//-------------------------------------------------------------------
			// "Impossivel Obter Semaforo em "
			UserException(STR0014+cProcName)
		ENDIF
		Sleep(EXT_NIPCSLEEP)
	End While
	
	cEXTSMPR	:= Replicate("0",nSize)
	
	nFiles		:= aDir(cPathControl+"*"+cExt,@aFiles)
	
	For nFile := 1 To nFiles
		cFile		 := Lower(aFiles[nFile])
		cFileControl := (cPathControl+cFile)
		IF (File(cFileControl))
			cEXTSMPF := Upper(StrTran(cFile,cExt,""))
			cEXTSMPR := IF((cEXTSMPR>cEXTSMPF),cEXTSMPR,cEXTSMPF)
			fErase(cFileControl)
		EndIF
	Next nFile
	
	DEFAULT lInc := .T.
	IF ( lInc )
		cEXTSMPR := __Soma1(cEXTSMPR)
	EndIF	
	
	cFileControl := (cPathControl+cEXTSMPR+cExt)
	lFileControl := xExtFControl(@cFileControl,@nFileControl,.F.,.F.)

	IF .NOT.(lFileControl)
		UnLockByName(cExt)
		//-------------------------------------------------------------------
		// "Impossivel Obter Semaforo para "
		UserException(STR0015+__aEXTTSMT[nType][1])
	EndIF
    
	fClose(nFileControl)

	UnLockByName(cExt)

Return(cEXTSMPR)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtIDThread

	Funcao para retornar as IDThreads para os processo do E-Social
	
	@param:
	
	nID   - Identificador
	nSize - Tamanho do Semaforo (DEFAULT 7)	  
	
	@return: cIDThread
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtIDThread(nID,nSize)
	DEFAULT nID   := 1
	DEFAULT nSize := 3
Return(StrZero(nID,nSize))

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtIPCControl

	Funcao para Controle de Processamento via IPC

	@param:
	
	cEmp       - Codigo da Empresa para RpcSetEnv
	cFil       - Codigo da Filial para RpcSetEnv
	cFunction  - Funcao a ser Executada
	nThreads   - Numero de Threads
	bIPCPSlice - (Opcional) Bloco que define o Slice Dinamico
	nIPCPSlice - (Opcional, Obrigatorio quando bIPCPSlice) Define o parametro uIPCPar02...uIPCPar20) que ira receber o retorno de bIPCPSlice
	oProcess   - (Opcional) Objeto do tipo tNewProcess/MsNewProcess
	lSaveLog   - Se, quando oProcess for tNewProcess(), utiliza o método :SaveLog()
	cIDThread  - (Obrigatorio) Parametro 01 da Funcao a ser executada : ID que identifica a Thread em Processamento 
	uIPCPar02  - (Opcional)    Parametro 02 da Funcao a Ser Executada
	uIPCPar03  - (Opcional)    Parametro 03 da Funcao a Ser Executada
	uIPCPar04  - (Opcional)    Parametro 04 da Funcao a Ser Executada
	uIPCPar05  - (Opcional)    Parametro 05 da Funcao a Ser Executada
	uIPCPar06  - (Opcional)    Parametro 06 da Funcao a Ser Executada
	uIPCPar07  - (Opcional)    Parametro 07 da Funcao a Ser Executada
	uIPCPar08  - (Opcional)    Parametro 08 da Funcao a Ser Executada
	uIPCPar09  - (Opcional)    Parametro 09 da Funcao a Ser Executada
	uIPCPar10  - (Opcional)    Parametro 10 da Funcao a Ser Executada
	uIPCPar11  - (Opcional)    Parametro 11 da Funcao a Ser Executada
	uIPCPar12  - (Opcional)    Parametro 12 da Funcao a Ser Executada
	uIPCPar13  - (Opcional)    Parametro 13 da Funcao a Ser Executada
	uIPCPar14  - (Opcional)    Parametro 14 da Funcao a Ser Executada
	uIPCPar15  - (Opcional)    Parametro 15 da Funcao a Ser Executada
	uIPCPar16  - (Opcional)    Parametro 16 da Funcao a Ser Executada
	uIPCPar17  - (Opcional)    Parametro 17 da Funcao a Ser Executada
	uIPCPar18  - (Opcional)    Parametro 18 da Funcao a Ser Executada
	uIPCPar19  - (Opcional)    Parametro 19 da Funcao a Ser Executada
	uIPCPar20  - (Opcional)    Parametro 20 da Funcao a Ser Executada
	
	@return: lExtIPCControl												                            
													                            	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtIPCControl(;
						;//-------------------------------------------------------------------
						;// Parâmetros Formais de xExtIPCControl()
						cEmp,cFil,cFunction,nThreads,bIPCPSlice,nIPCPSlice,oProcess,lSaveLog,;
						;//-------------------------------------------------------------------
						;// Parâmetros a serem enviados para cFunction
						cIDThread,uIPCPar02,uIPCPar03,uIPCPar04,uIPCPar05,;
                        uIPCPar06,uIPCPar07,uIPCPar08,uIPCPar09,uIPCPar10,;
						uIPCPar11,uIPCPar12,uIPCPar13,uIPCPar14,uIPCPar15,;
						uIPCPar16,uIPCPar17,uIPCPar18,uIPCPar19,uIPCPar20)	
	
	Local aIDThreads		:= Array(0)

	Local cThread			:= xExtSemaphore()

	//-------------------------------------------------------------------
	// Salva e Redefine InactiveTimeOut padrao
	Local cSTimeOut			:= xExtSTimeOut("0")

	Local cID
	
	Local cMsg1
	Local cMsg2
	
	Local cGlbError
	Local cGlbValue

	Local cGlbIDKey			:= ProcName()
	Local cGlbIDVar
	Local cGlbIDVal
	
	Local cIncRegua
	
	Local cEnvServer		:= GetEnvServer()

	Local cGlbErrorMsg
	Local cGlbErrorSTK
	
	Local cFileControl		:= EXT_CIPCFILECONTROL
    
	Local lError			:= .F.

	//-------------------------------------------------------------------
	// Conteúdo do parâmetro MV_EXTMSGJ. Indica se as Mensagens irão para o Console
	Local lMsgJob			:= GetNewPar("MV_EXTMSGJ",.F.)
	
	Local lGlbError			:= .F.
	Local lGlbValue			:= .F.
	Local loProcess			:= (ValType(oProcess)=="O")
	Local lForceExit		:= .F.
	
	//-------------------------------------------------------------------
	// Verifica se o Processo terá "Slice" dinâmico
	Local lbIPCPSlice		:= ((ValType(bIPCPSlice)=="B").and.((ValType(nIPCPSlice)=="N").and.((nIPCPSlice>=2).and.(nIPCPSlice<=20))))
	
	Local lExtIPCControl	:= .F.
	
	Local nATT
	Local nThread
	Local nAllThreadsOK		:= 0

	//-------------------------------------------------------------------
	// Parametro que define TimeOut da Bark -> DEFAULT 3600000 Milisegundos (1 hora)
	Local nTimeOut 			:= GetNewPar("MV_TOEXTBK",3600000)

	Local oRTime1
	Local oRTime2
	Local oProgress1
	Local oProgress2
	
	BEGIN SEQUENCE
	
		//-------------------------------------------------------------------
		// Verifico se foi solicitada a finalização da aplicação
		lForceExit := .NOT.(xExtFControl(@cFileControl))
		
		//-------------------------------------------------------------------
		// Abandona tudo em caso de interrupção forçada
		IF (lForceExit)
			BREAK
		ENDIF

		DEFAULT nThreads	:= 1
		DEFAULT lSaveLog	:= .F.	

		//-------------------------------------------------------------------
		// Atualiza informacoes de mensagens de Processamento
		IF (loProcess)
			oProcess:SetRegua1(nThreads)
			oProgress1	:= xExtProgress():New()
			oProgress2	:= xExtProgress():New()
			oRTime1		:= xExtRemaining():New(nThreads)
			oRTime2		:= xExtRemaining():New(0)
		EndIF

		//-------------------------------------------------------------------
		// Iniciando as Threads
		For nThread := 1 To nThreads
			
			cID		  := xExtIDThread(nThread)

			//-------------------------------------------------------------------
			// Controle das Threads
			cGlbIDVar := cGlbIDKey
			cGlbIDVar += cID
			
			//-------------------------------------------------------------------
			// Contole dos Processos nas Threads
			cIDThread := cThread
			cIDThread += cID
			
			//-------------------------------------------------------------------
			// Adiciona informações à Pilha de Threads em execução
			aAdd(aIDThreads,{cGlbIDVar,.F.,cIDThread,.F.,})
			
			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				//-------------------------------------------------------------------
				// "Final"###"Média"###"Iniciando Thread"
				cIncRegua := "["+oProgress1:Eval()+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime1:GetdEndTime())+"]["+oRTime1:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime1:GetcMediumTime()+"]"
				cIncRegua += " | "+STR0016+"["+cIDThread+"]"
				oProcess:IncRegua1(cIncRegua)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
			EndIF
	
			//-------------------------------------------------------------------
			// Obtem o estado da Thread. 1-Ativa, caso Contrario Inativa
			cGlbIDVal := xExtGetGlbValue(cGlbIDVar)

			//-------------------------------------------------------------------
			// Se não estiver "UP"
			IF .NOT.(cGlbIDVal=="1")
				//-------------------------------------------------------------------
				// Sobe a Thread
				StartJob("xExtBark",cEnvServer,.F.,cGlbIDVar,cEmp,cFil,nTimeOut)
            EndIF
            
			//-------------------------------------------------------------------
			// Inicia as Globais para Controle do Processamento
			xExtPutGlbValue(cIDThread,".F.")
			xExtPutGlbValue("EXTERROR"+cIDThread,".F.")
			xExtPutGlbValue("EXTERRORMSG"+cIDThread,"")
			xExtPutGlbValue("EXTERRORSTK"+cIDThread,"")
			
			//-------------------------------------------------------------------
			// Calcula o Tempo de Processamento
			IF (loProcess)
				oRTime1:Calcule()
			EndIF	
		
		Next nThread
		
		//-------------------------------------------------------------------
		// Aguarda EXT_NIPCSLEEP times antes iniciar a proxima verificação
		Sleep(EXT_NIPCSLEEP)
		
		//-------------------------------------------------------------------
		// Verifico se foi solicitada a finalização da aplicação
		lForceExit := xExtKillApp(@cFileControl)
		
		//-------------------------------------------------------------------
		// Atualiza informacoes de mensagens de Processamento
		IF ((loProcess) .and. .NOT.(lForceExit))
			oProcess:SetRegua1(nThreads)
			oRTime1:SetRemaining(nThreads)
		EndIF
		
		//-------------------------------------------------------------------
		// Preparando as Threads
		For nThread := 1 To nThreads
			
			//-------------------------------------------------------------------
			// Verifico se foi solicitada a finalização da aplicação
			lForceExit := xExtKillApp(@cFileControl)
			
			//-------------------------------------------------------------------
			// Abandona tudo em caso de interrupção forçada
			IF (lForceExit)
				IF (loProcess)
					oProcess:lEnd := .T.
				EndIF
				BREAK
			EndIF
			
			//-------------------------------------------------------------------
			// Obtem a Thread Atual
			cGlbIDVar := aIDThreads[nThread][1]

			//-------------------------------------------------------------------
			// Obtem o Processo Atual
			cIDThread := aIDThreads[nThread][3]
			
			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				//-------------------------------------------------------------------
				// "Final"###"Média"###"Preparando Thread"
				cIncRegua := "["+oProgress1:Eval()+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime1:GetdEndTime())+"]["+oRTime1:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime1:GetcMediumTime()+"]"
				cIncRegua += " | "+STR0017+"["+cIDThread+"]"
				oProcess:IncRegua1(cIncRegua)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
			EndIF			

			//-------------------------------------------------------------------
			// Verifica se tem Slice Dinamico
			IF (lbIPCPSlice)
				DO CASE
				CASE (nIPCPSlice==2)
					uIPCPar02 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
				CASE (nIPCPSlice==3)
					uIPCPar03 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
				CASE (nIPCPSlice==4)
					uIPCPar04 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
				CASE (nIPCPSlice==5)
					uIPCPar05 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
                CASE (nIPCPSlice==6)
                	uIPCPar06 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==7)
               		uIPCPar07 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==8)
               		uIPCPar08 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==9)
               		uIPCPar09 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==10)
               		uIPCPar10 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==11)
               		uIPCPar11 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==12)
               		uIPCPar12 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==13)
               		uIPCPar13 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==14)
               		uIPCPar14 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==15)
               		uIPCPar15 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==16)
               		uIPCPar16 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==17)
               		uIPCPar17 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==18)
               		uIPCPar18 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==19)
               		uIPCPar19 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	CASE (nIPCPSlice==20)
               		uIPCPar20 := Eval(bIPCPSlice,cIDThread,nThread,nThreads)
               	ENDCASE
			EndIF
			
			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				//-------------------------------------------------------------------
				// Adiciona + 1 pela tentativa Extra de processamento
				oProcess:SetRegua2(EXT_NATTEMPTS+1)
				oRTime2:SetRemaining(EXT_NATTEMPTS+1)
			EndIF

			//-------------------------------------------------------------------
			// Seta a Funcao a Ser Executada
			xExtPutGlbValue("EXTFUNCTION"+cIDThread,cFunction)

			//-------------------------------------------------------------------
			// Seta informacoes para xExtRPCSetEnv
			xExtPGlbVars("EXTRPCSETENV"+cIDThread,{cEmp,cFil})
			
			//-------------------------------------------------------------------
			// Envia mensagem para o "LISTNER" (IPCWaitEx) em xExtBark
			nATT := 0
			While .NOT.(IPCGo(cGlbIDVar,cIDThread,uIPCPar02,uIPCPar03,uIPCPar04,uIPCPar05,;
                                        uIPCPar06,uIPCPar07,uIPCPar08,uIPCPar09,uIPCPar10,;
										uIPCPar11,uIPCPar12,uIPCPar13,uIPCPar14,uIPCPar15,;
										uIPCPar16,uIPCPar17,uIPCPar18,uIPCPar19,uIPCPar20))
				
				//-------------------------------------------------------------------
				// Atualiza informacoes de mensagens de Processamento
				IF (loProcess)
					//-------------------------------------------------------------------
					// "Final"###"Média"####"Aguardando Thread"
					cIncRegua := "["+oProgress2:Eval()+"]"
					cIncRegua += " | "+STR0022+":["+DtoC(oRTime2:GetdEndTime())+"]["+oRTime2:GetcEndTime()+"]"
					cIncRegua += " | "+STR0023+":["+oRTime2:GetcMediumTime()+"]"
					cIncRegua += " | "+STR0031+"["+cIDThread+"]"
					oProcess:IncRegua2(cIncRegua)
					//-------------------------------------------------------------------
					// Usuario solicitou a interrupção do Processo atual
					IF (oProcess:lEnd)
						BREAK
					EndIF
				EndIF	

				//-------------------------------------------------------------------
				// Aborta apos EXT_NATTEMPTS
				IF (++nATT>EXT_NATTEMPTS)
					
					//-------------------------------------------------------------------
					// Informa que a Thread nao esta mais disponivel
					xExtPutGlbValue(cGlbIDVar,"0")
	
					//-------------------------------------------------------------------
					// Envia mensagem de finalização para o "LISTNER" (IPCWaitEx) em xExtBark
					aIDThreads[nThread][2] := IPCGo(cGlbIDVar,"_E_X_I_T_")

					//-------------------------------------------------------------------
					// Aguarda EXT_NIPCSLEEP tempinhos...
					Sleep(EXT_NIPCSLEEP)
					
					//-------------------------------------------------------------------
					// Nao Consegui subir, entao forco um .T. ...
					xExtPutGlbValue(cIDThread,".T.")
					
					//-------------------------------------------------------------------
					// ... e um erro
					xExtPutGlbValue("EXTERROR"+cIDThread,".T.")
				
					//-------------------------------------------------------------------
					// "Não foi possível a conexão com "
					xExtPutGlbValue("EXTERRORMSG"+cIDThread,STR0025+"["+cFunction+"]["+cIDThread+"]")
			
					//-------------------------------------------------------------------
					// "A função "###" não foi executada"
					xExtPutGlbValue("EXTERRORSTK"+cIDThread,STR0026+"["+cFunction+"]"+STR0027)
	
					//-------------------------------------------------------------------
					// Obtem o estado da Thread. 1-Ativa, caso Contrario Inativa
					cGlbIDVal := xExtGetGlbValue(cGlbIDVar)

					//-------------------------------------------------------------------
					// Se não estiver "UP"
					IF .NOT.(cGlbIDVal=="1")
						//-------------------------------------------------------------------
						// Sobe a Thread
						StartJob("xExtBark",cEnvServer,.F.,cGlbIDVar,cEmp,cFil,nTimeOut)
						//-------------------------------------------------------------------
						// Aguarda EXT_NIPCSLEEP tempinhos...
            			Sleep(EXT_NIPCSLEEP)
						//-------------------------------------------------------------------
						// Mais uma tentativa de Processar a Thread
            			IF (nATT==EXT_NATTEMPTS+1)
            				xExtPutGlbValue(cIDThread,".F.")
            				xExtPutGlbValue("EXTERROR"+cIDThread,".F.")
            				xExtPutGlbValue("EXTERRORMSG"+cIDThread,"")
            				xExtPutGlbValue("EXTERRORSTK"+cIDThread,"")
							//-------------------------------------------------------------------
							// Calcula o Tempo de Processamento
							IF (loProcess)
								oRTime2:Calcule()
							EndIF
            				Loop
            			EndIF	
            		EndIF
				
					EXIT
				
				ENDIF

				//-------------------------------------------------------------------
				// Aguardar EXT_NIPCSLEEP antes da proxima verificacao
				Sleep(EXT_NIPCSLEEP)

				//-------------------------------------------------------------------
				// Calcula o Tempo de Processamento
				IF (loProcess)
					oRTime2:Calcule()
				EndIF

			End While
			
			//-------------------------------------------------------------------
			// Uma boa pratica (para evitar DeadLock): Aguardar EXT_NIPCSLEEP tempinhos....
			Sleep(EXT_NIPCSLEEP)
		
			//-------------------------------------------------------------------
			// Calcula o Tempo de Processamento
			IF (loProcess)
				oRTime1:Calcule()
			EndIF
		
		Next nThread
		
		//-------------------------------------------------------------------
		// Aguarda EXT_NIPCSLEEP tempinhos...
		Sleep(EXT_NIPCSLEEP)
		
		//-------------------------------------------------------------------
		// Verifico se foi solicitada a finalização da aplicação
		lForceExit := xExtKillApp(@cFileControl)

		//-------------------------------------------------------------------
		// Atualiza informacoes de mensagens de Processamento
		IF ((loProcess) .and. .NOT.(lForceExit))
			nATT := 0
			oProcess:SetRegua1(EXT_NATTEMPTS)
			oRTime1:SetRemaining(EXT_NATTEMPTS)
		EndIF

		//-------------------------------------------------------------------
		// Aguardando a Finalização da(s) Thread(s)
		While .NOT.(lForceExit)

			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				IF (++nATT>EXT_NATTEMPTS)
					nATT := 1
					oProcess:SetRegua1(EXT_NATTEMPTS)
				EndIF
				//-------------------------------------------------------------------
				// "Final"###"Média"###"Aguardando a Finalização da(s) Thread(s)"
				cIncRegua := "["+oProgress1:Eval()+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime1:GetdEndTime())+"]["+oRTime1:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime1:GetcMediumTime()+"]"
				cIncRegua += " | "+STR0032
				oProcess:IncRegua1(cIncRegua)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
				oProcess:SetRegua2(nThreads)
				oRTime2:SetRemaining(nThreads)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
			EndIF

			//-------------------------------------------------------------------
			// Aguardando a Finalização da(s) Thread(s)
			For nThread := 1 To nThreads
		
				//-------------------------------------------------------------------
				// Verifico se foi solicitada a finalização da aplicação
				lForceExit := xExtKillApp(@cFileControl)

				//-------------------------------------------------------------------
				// Abandona tudo em caso de interrupção forçada
				IF (lForceExit)
					IF (loProcess)
						oProcess:lEnd := .T.
					EndIF
					BREAK
				EndIF
		
				//-------------------------------------------------------------------
				// Obtenho o IDThread a ser Verificado
				cIDThread	:= aIDThreads[nThread][3]
		
				//-------------------------------------------------------------------
				// Atualiza informacoes de mensagens de Processamento
				IF (loProcess)
					//-------------------------------------------------------------------
					// "Final"###"Média"###"Aguardando a Finalização da Thread"
					cIncRegua := "["+oProgress2:Eval()+"]"
					cIncRegua += " | "+STR0022+":["+DtoC(oRTime2:GetdEndTime())+"]["+oRTime2:GetcEndTime()+"]"
					cIncRegua += " | "+STR0023+":["+oRTime2:GetcMediumTime()+"]"
					cIncRegua += " | "+STR0018+"["+cIDThread+"]"
					oProcess:IncRegua2(cIncRegua)
					//-------------------------------------------------------------------
					// Usuario solicitou a interrupção do Processo atual
					IF (oProcess:lEnd)
						BREAK
					EndIF
				EndIF	

				//-------------------------------------------------------------------
				// Obtem o estado da Thread. 1-Ativa, caso Contrario Inativa ...
				cGlbIDVal := xExtGetGlbValue(cGlbIDVar)
				
				//-------------------------------------------------------------------
				// ... e os Valores das Globais para Verificacao do Processamento
				cGlbValue := xExtGetGlbValue(cIDThread)
				cGlbError := xExtGetGlbValue("EXTERROR"+cIDThread)
				lGlbError := &cGlbError
				lGlbError := IF(.NOT.(ValType(lGlbError)=="L"),.F.,lGlbError)

				//-------------------------------------------------------------------
				// Verifica o estado do Processamento
				IF .NOT.(aIDThreads[nThread][4])
					//-------------------------------------------------------------------
					// Verifica se a Thread esta ativa e se nao ocorreram erros
					IF ((cGlbIDVal=="1") .and. .NOT.(lGlbError))
						lGlbValue 				:= &cGlbValue
						aIDThreads[nThread][4]	:= lGlbValue
					Else
						//-------------------------------------------------------------------
						// Seto a ocorrencia de Erro e ...
						lError					:= .T.
						//-------------------------------------------------------------------
						// ... em funcao disso, que o processo esta OK para forcar a finalização
						aIDThreads[nThread][4]	:= .T.
						//-------------------------------------------------------------------
						// Se a Thread nao estiver ativa
						IF .NOT.(cGlbIDVal=="1")
							IF .NOT.(lGlbError)
								//-------------------------------------------------------------------
								// "Encerramento Inesperado da Thread: "
								xExtPutGlbValue("EXTERRORMSG"+cIDThread,STR0033+cGlbIDVar)
								//-------------------------------------------------------------------
								// "O Processo não foi concluido, a Thread "###" foi encerrada de forma inesperada."
								xExtPutGlbValue("EXTERRORSTK"+cIDThread,STR0034+cGlbIDVar+STR0035)
							EndIF		
						EndIF
					EndIF
				Else
					//-------------------------------------------------------------------
					// Acumula o Contador de Threads OK
					++nAllThreadsOK
				EndIF
				
				//-------------------------------------------------------------------
				// Envia mensagens para o Console
				IF (lMsgJob)
					IF ( aIDThreads[nThread][4] )
						xExtMsgJob("[IDTHREAD]["+cIDThread+"]["+cGlbValue+"][ERROR]["+cGlbError+"][OK]")
					Else
						xExtMsgJob("[IDTHREAD]["+cIDThread+"]["+cGlbValue+"][ERROR]["+cGlbError+"][NOT OK]")
					EndIF
				EndIF	
				
				//-------------------------------------------------------------------
				// Calcula o Tempo de Processamento
				IF (loProcess)
					oRTime2:Calcule()
				EndIF
			
			Next nThread
			
			//-------------------------------------------------------------------
			// Se tudo OK, segue para a proxima etapa
			IF (nAllThreadsOK==nThreads)
				EXIT
			EndIF
			
			//-------------------------------------------------------------------
			// Reinicializo nAllThreadsOK para a proxima verificacao
			nAllThreadsOK := 0
			
			//-------------------------------------------------------------------
			// Aguardo EXT_NIPCSLEEP antes da proxima verificacao
			Sleep(EXT_NIPCSLEEP)

			//-------------------------------------------------------------------
			// Verifico se foi solicitada a finalização da aplicação
			lForceExit := xExtKillApp(@cFileControl)

			//-------------------------------------------------------------------
			// Calcula o Tempo de Processamento
			IF (loProcess)
				oRTime1:Calcule()
			EndIF

		End While

		//-------------------------------------------------------------------
		// Verifico se foi solicitada a finalização da aplicação
		lForceExit := xExtKillApp(@cFileControl)

		//-------------------------------------------------------------------
		// Atualiza informacoes de mensagens de Processamento
		IF ((loProcess) .and. .NOT.(lForceExit))
			oProcess:SetRegua1(nThreads)
			oProcess:SetRegua2(nThreads)
			oRTime1:SetRemaining(nThreads)
			oRTime2:SetRemaining(nThreads)
		EndIF

		//-------------------------------------------------------------------
		// Finalizando a(s) Thread(s)
		For nThread := 1 To nThreads
			
			//-------------------------------------------------------------------
			// Verifico se foi solicitada a finalização da aplicação
			lForceExit := xExtKillApp(@cFileControl)
			
			IF (lForceExit)
				IF (loProcess)
					oProcess:lEnd := .T.
				EndIF
				BREAK
			EndIF
			
			//-------------------------------------------------------------------
			// Obtem o cIDThread do Processo a ser verificado
			cIDThread	:= aIDThreads[nThread][3]
			
			//-------------------------------------------------------------------
			// Atualiza informacoes de mensagens de Processamento
			IF (loProcess)
				//-------------------------------------------------------------------
				// "Final"###"Média"###"Aguardando a Finalização da(s) Thread(s)
				cIncRegua := "["+oProgress1:Eval()+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime1:GetdEndTime())+"]["+oRTime1:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime1:GetcMediumTime()+"]"
				cIncRegua += " | "+STR0032 
				oProcess:IncRegua1(cIncRegua)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
				//-------------------------------------------------------------------
				// "Final"###"Média"###"Finalizando a Thread"
				cIncRegua := "["+oProgress2:Eval()+"]"
				cIncRegua += " | "+STR0022+":["+DtoC(oRTime2:GetdEndTime())+"]["+oRTime2:GetcEndTime()+"]"
				cIncRegua += " | "+STR0023+":["+oRTime2:GetcMediumTime()+"]"
				cIncRegua += " | "+STR0019+"["+cIDThread+"]"
				oProcess:IncRegua2(cIncRegua)
				//-------------------------------------------------------------------
				// Usuario solicitou a interrupção do Processo atual
				IF (oProcess:lEnd)
					BREAK
				EndIF
			EndIF
			
			//-------------------------------------------------------------------
			// Obtem os valores das variaveis de Controle
			cGlbError    := xExtGetGlbValue("EXTERROR"+cIDThread)
			cGlbErrorMsg := xExtGetGlbValue("EXTERRORMSG"+cIDThread)
			cGlbErrorSTK := xExtGetGlbValue("EXTERRORSTK"+cIDThread)
			lGlbError 	 := &cGlbError
			lGlbError    := IF(.NOT.(ValType(lGlbError)=="L"),.F.,lGlbError)
			
			//-------------------------------------------------------------------
			// Verifica se ocorreram erros durante o processamento e obtem as mensagens
			IF (lGlbError)
				cMsg1	:= "[IDTHREAD]["+cIDThread+"][ERROR]["+cGlbError+"][ERRORMSG]["+cGlbErrorMsg+"]"
				cMsg2	:= "[IDTHREAD]["+cIDThread+"][ERROR]["+cGlbError+"][ERRORSTK]["+cGlbErrorSTK+"]"
				IF (lMsgJob)
					xExtMsgJob(cMsg1)
					xExtMsgJob(cMsg2)
				EndIF	
				//-------------------------------------------------------------------
				// Salva informações do Processamento
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg1)
					oProcess:SaveLog(cMsg2)
				EndIF
			Else
				//-------------------------------------------------------------------
				// Envia mensagem para o Console ?!
				cMsg1	:= "[IDTHREAD]["+cIDThread+"]["+cGlbValue+"][ERROR]["+cGlbError+"][OK]"
				IF (lMsgJob)
					xExtMsgJob(cMsg1)
				EndIF
				//-------------------------------------------------------------------
				// Salva informações do Processamento
				IF ((loProcess).and.(lSaveLog))
					oProcess:SaveLog(cMsg1)
				EndIF
			EndIF
			
			//-------------------------------------------------------------------
			// Limpa as Globais
			xExtClearGlbValue(cIDThread)
			xExtClearGlbValue("EXTERROR"+cIDThread)
			xExtClearGlbValue("EXTERRORMSG"+cIDThread)
			xExtClearGlbValue("EXTERRORSTK"+cIDThread)
			xExtClearGlbValue("EXTFUNCTION"+cIDThread)
			xExtClearGlbValue("EXTRPCSETENV"+cIDThread)
			
			//-------------------------------------------------------------------
			// Calcula o Tempo de Processamento
			IF (loProcess)
				oRTime2:Calcule()
				oRTime1:Calcule()
			EndIF	
		
		Next nThread
		
		//-------------------------------------------------------------------
		// Retorna .T. se não ocorreu nenhum erro
		lExtIPCControl	:= .NOT.(lError)

	END SEQUENCE	

	//-------------------------------------------------------------------
	// Limpa as Globais e Forca o Encerramento das Threads
	nThreads := Len(aIDThreads)
	For nThread := 1 To nThreads
		cGlbIDVar := aIDThreads[nThread][1]
		//-------------------------------------------------------------------
		// Verifica se deve forcar o encerramento das Threads
		IF (lForceExit)
			IF .NOT.(aIDThreads[nThread][2])
				nATT := 0
				//-------------------------------------------------------------------
				// Envia mensagem de finalização para o "LISTNER" (IPCWaitEx) em xExtBark
				While .NOT.(IPCGo(cGlbIDVar,"_E_X_I_T_"))
					IF (++nATT>EXT_NATTEMPTS)
						EXIT
					ENDIF
					Sleep(EXT_NIPCSLEEP)
				End While
			EndIF
			//-------------------------------------------------------------------
			// Informa a finalização da Thread
			xExtPutGlbValue(cGlbIDVar,"0")
			xExtClearGlbValue(cGlbIDVar)
		EndIF
		cIDThread := aIDThreads[nThread][3]
		//-------------------------------------------------------------------
		// Limpa as Globais
		xExtClearGlbValue(cIDThread)
		xExtClearGlbValue("EXTERROR"+cIDThread)
		xExtClearGlbValue("EXTERRORMSG"+cIDThread)
		xExtClearGlbValue("EXTERRORSTK"+cIDThread)
		xExtClearGlbValue("EXTFUNCTION"+cIDThread)
		xExtClearGlbValue("EXTRPCSETENV"+cIDThread)
	Next nThread
	
	//-------------------------------------------------------------------
	// Restaura InactiveTimeOut padrao
	xExtSTimeOut(cSTimeOut)
	
Return(lExtIPCControl)      

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtBark

	Funcao                                
	
	@param:
	
	cSemaphore - Semaforo de Controle
	cEmp       - Codigo da Empresa para RpcSetEnv
	cFil       - Codigo da Filial para RpcSetEnv
	nTimeOut   - TimeOut para IPCWaitEx. DEFAULT 3600000 Milisegundos (1 hora)
	
	@return: NIL
		 
	@author Demetrio Fontes De Los Rios / Rodrigo dos Santos  
	
	@since 07/10/2013
	@version 2.0
/*/
//-------------------------------------------------------------------
Function xExtBark(cSemaphore,cEmp,cFil,nTimeOut)

	Local aEmpFil		:= {cEmp,cFil}
	Local aRPCSetEnv
	
	Local bError
	Local cError
	
	Local cCRLF			:= CRLF

	//-------------------------------------------------------------------
	// Salva e Redefine InactiveTimeOut padrao
	Local cSTimeOut			:= xExtSTimeOut("0")

	Local cFunName
	Local cFunction
	Local cProcName		:= ProcName()
	
	Local cFileControl	:= EXT_CIPCFILECONTROL
	Local cFThdControl

	Local cIDThread,uIPCPar02,uIPCPar03,uIPCPar04,uIPCPar05,uIPCPar06,uIPCPar07,uIPCPar08,uIPCPar09,uIPCPar10,;
		  uIPCPar11,uIPCPar12,uIPCPar13,uIPCPar14,uIPCPar15,uIPCPar16,uIPCPar17,uIPCPar18,uIPCPar19,uIPCPar20    

	//-------------------------------------------------------------------
	// Salva o Estado de __SetCentury e Redefine para que todas as informações de Date()
	// sejam mostradas com 4 Digitos. Seu valor será restaurado na saida do Processamento
    Local lCentury		:= __SetCentury("ON")
    
    Local lFunction		:= .F.
    Local lForceExit	:= .F.

	Local cGlbError
	Local lGlbError
		  
	Local nATT
	
	Local xRet

	//-------------------------------------------------------------------
	// Informa a Inicializacao da Thread
	xExtPutGlbValue(cSemaphore,"1")

	//-------------------------------------------------------------------
	// Envia mensagem para os Monitores
	xExtInternal(cProcName)

	//-------------------------------------------------------------------
	// Redefine Bloco de Tratamento de Erro
	bError	:= ErrorBlock({|e|xExtIPCError(e,IF((ValType(cIDThread)=="C"),cIDThread,NIL))})

	BEGIN SEQUENCE

		//-------------------------------------------------------------------
		// Prepara o Embiente para Execucao do Processo
		xExtRpcSetEnv(cEmp,cFil)
		
		//-------------------------------------------------------------------
		// Garanto que todas as informacoes referente a Date() sejam mostradas com 4 Digitos.
		__SetCentury("ON")

		//-------------------------------------------------------------------
		// TimeOut da Bark -> DEFAULT 3600000 Milisegundos (1 hora)
		DEFAULT nTimeOut := 3600000

		While .NOT.(lForceExit)
			
			//-------------------------------------------------------------------
			// LISTEN - AGUARDANDO COMANDO GO
			IF IPCWaitEx(cSemaphore,nTimeOut,@cIDThread,;
											 @uIPCPar02,;
											 @uIPCPar03,;
											 @uIPCPar04,;
											 @uIPCPar05,;
											 @uIPCPar06,;
											 @uIPCPar07,;
											 @uIPCPar08,;
											 @uIPCPar09,;
											 @uIPCPar10,;
											 @uIPCPar11,;
											 @uIPCPar12,;
											 @uIPCPar13,;
											 @uIPCPar14,;
											 @uIPCPar15,;
											 @uIPCPar16,;
											 @uIPCPar17,;
											 @uIPCPar18,;
											 @uIPCPar19,;
											 @uIPCPar20;
						)

				//-------------------------------------------------------------------
				// Comando EXIT 
				IF ((ValType(cIDThread)=="C").and.(cIDThread=="_E_X_I_T_"))
					xExtInternal(xExtMsgJob("_E_X_I_T_!!!"))
					EXIT
				EndIF

				BEGIN SEQUENCE
					
					//-------------------------------------------------------------------
					// Obtem a Funcao a Ser Executada
					cFunction := xExtGetGlbValue("EXTFUNCTION"+cIDThread)
					
					//-------------------------------------------------------------------
					// Verifica se a funcao esta compilada
					lFunction := FindFunction(cFunction)
					
					IF .NOT.(lFunction)
						//-------------------------------------------------------------------
						// "Impossivel executar Processo: "
						UserException("[IDThread]["+cIDThread+"]["+STR0028+IF(Empty(cFunction),"__NOFUNCTION__",cFunction)+"]")
					EndIF

					//-------------------------------------------------------------------
					// Mensagem de Inicio do Processo
					xExtInternal(xExtMsgJob("[BEGIN EXECUTE]["+cFunction+"][IDTHREAD]["+cIDThread+"]"))

					//-------------------------------------------------------------------
					// Obtem informacoes para xExtRPCSetEnv
					aRPCSetEnv := xExtGGlbVars("EXTRPCSETENV"+cIDThread)
					IF .NOT.(Compare(aRPCSetEnv,aEmpFil))
						IF (;
								Empty(aRPCSetEnv);
								.or.;
								.NOT.(ValType(aRPCSetEnv)=="A");
								.or.;
								.NOT.(Len(aRPCSetEnv)==2);
							)
							//-------------------------------------------------------------------
							// "Impossivel executar Processo: "
							UserException("[IDThread]["+cIDThread+"]["+STR0028+cFunction+"]")
						EndIF
						aCopy(aRPCSetEnv,aEmpFil,1,2)
						cEmp    := aEmpFil[1]
						cFil    := aEmpFil[2]
						//-------------------------------------------------------------------
						// Prepara o Embiente para Execucao do Processo
						RpcClearEnv()
						xExtRpcSetEnv(cEmp,cFil)
						//-------------------------------------------------------------------
						// Garanto que todas as informacoes referente a Date() sejam mostradas com 4 Digitos.
						__SetCentury("ON")
					EndIF

					//-------------------------------------------------------------------
					// Define FunName
					cFunName := (cFunction+cIDThread)
	
					//-------------------------------------------------------------------
					// Semaforo de Execucao da Thread
					cFThdControl := (cIDThread+"."+Lower(cFunction))
					IF .NOT.(xExtSControl(@cFThdControl,.F.))
						//-------------------------------------------------------------------
						// "Impossivel executar Processo: "
						UserException("[IDThread]["+cIDThread+"]["+STR0028+cFunName+"]")
					EndIF
	
					//-------------------------------------------------------------------
					// Seta FunName
					SetFunName(cFunName)

					//-------------------------------------------------------------------
					// Envia mensagem para os Monitores
					xExtInternal(cFunName)
		
					//-------------------------------------------------------------------
					// Função a ser executada
					xRet := &cFunction.(cIDThread,;
										uIPCPar02,;
										uIPCPar03,;
										uIPCPar04,;
										uIPCPar05,;
										uIPCPar06,;
										uIPCPar07,;
										uIPCPar08,;
										uIPCPar09,;
										uIPCPar10,;
										uIPCPar11,;
										uIPCPar12,;
										uIPCPar13,;
										uIPCPar14,;
										uIPCPar15,;
										uIPCPar16,;
										uIPCPar17,;
										uIPCPar18,;
										uIPCPar19,;
										uIPCPar20;
										)
				END SEQUENCE
									
				//-------------------------------------------------------------------
				// Seta execucao de Processo OK
				IF (xExtGetGlbValue(cIDThread)==".F.")
					//-------------------------------------------------------------------
					// Apenas Quando .F., se .T. Tratamento de Excecao Forcou finalização 
					xExtPutGlbValue(cIDThread,".T.")
				EndIF
			
				//-------------------------------------------------------------------
				// Verifico a Ocorrencia de Erro durante o Processamento
				cGlbError := xExtGetGlbValue("EXTERROR"+cIDThread)
				lGlbError := &cGlbError
				lGlbError := IF(.NOT.(ValType(lGlbError)=="L"),.F.,lGlbError)

				//-------------------------------------------------------------------
				// Libera Semaforo de Execucao da Thread
				IF (((ValType(xRet)=="L").and.xRet) .and. .NOT.(lGlbError))
					//-------------------------------------------------------------------
					// Apenas Quando o Processo Executou Tudo OK
					xExtSControl(@cFThdControl,.T.)
				Else
					//-------------------------------------------------------------------
					// (Ocorreu algum erro????)
					//Espera-se que a funcao Retorne Valor Logico. Portanto Forco um aqui. 
					xRet := .F.
					//-------------------------------------------------------------------
					// Prepara Erro para gravação no arquivo de Controle
					cError := "[EXTERROR"+cIDThread+"]"
					cError += cCRLF
					cError += xExtGetGlbValue("EXTERROR"+cIDThread)
					cError += cCRLF
					cError += cCRLF
					cError += "[EXTERRORMSG"+cIDThread+"]"
					cError += cCRLF
					cError += xExtGetGlbValue("EXTERRORMSG"+cIDThread)
					cError += cCRLF
					cError += cCRLF
					cError += "[EXTERRORSTK"+cIDThread+"]"
					cError += cCRLF
					cError += xExtGetGlbValue("EXTERRORSTK"+cIDThread)
					//-------------------------------------------------------------------
					// Libero Semaforo para Gravacao do Erro
					xExtSControl(@cFThdControl,.T.)
					//-------------------------------------------------------------------
					// Recrio o semaforo com informacoes do Erro
					nATT := 0
					While .NOT.(MemoWrite(cFThdControl,cError))
						IF (++nATT>EXT_NATTEMPTS)
							//-------------------------------------------------------------------
							// Se nao conseguiu gravar o arquivo com as mensagens de Erro
							// Redefine o arquivo para a gravacao do Erro
							cFThdControl += "error"
							//-------------------------------------------------------------------
							// Grava a mensagem no novo arquivo
							MemoWrite(cFThdControl,cError)
							EXIT
						ENDIF
						Sleep(EXT_NIPCSLEEP)
					End While
				EndIF
									
				//-------------------------------------------------------------------
				// Mensagem de Finalização do Processo
				xExtInternal(xExtMsgJob("[END EXECUTE]["+IF(lFunction,cFunction,"__NOFUNCTION__")+"][IDTHREAD]["+cIDThread+"][RESULT]["+cValToChar(xRet)+"]"))

				//-------------------------------------------------------------------
				// Redefine FunName
				cFunName := cProcName
				
				//-------------------------------------------------------------------
				// Seta FunName
				SetFunName(cFunName)

				//-------------------------------------------------------------------
				// Envia mensagem para os Monitores
				xExtInternal(cFunName)
			
			Else
			
				//-------------------------------------------------------------------
				// Abandona por TimeOut
				xExtInternal(xExtMsgJob("_T_I_M_E_O_U_T_!!!"))
				EXIT
			
			EndIF
		
			//-------------------------------------------------------------------
			// Verifico se foi solicitada a finalização da aplicação
			lForceExit := xExtKillApp(@cFileControl)
		
		End While
		
	END SEQUENCE

	//-------------------------------------------------------------------
	// Informa a finalização da Thread
	xExtPutGlbValue(cSemaphore,"0")

	//-------------------------------------------------------------------
	// Restaura Bloco de Tratamento de Erro Padrao
	ErrorBlock(bError)

	//-------------------------------------------------------------------
	// Limpa o ambiente corrente
	RpcClearEnv()

	//-------------------------------------------------------------------
	// Restaura o estado de __SetCentury
	IF .NOT.(lCentury)
		__SetCentury("OFF")
	EndIF

	//-------------------------------------------------------------------
	// Restaura InactiveTimeOut padrao
	xExtSTimeOut(cSTimeOut)

	//-------------------------------------------------------------------
	// Sinaliza o Final do APP
	KillApp(.T.)

Return(NIL)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtKillApp

	Verifica se deve encerrar os processos do TAF
	
	@param:
	
	cFileControl - Arquivo de Controle
	lForce       - Se .T. Fora a Exclusao de cFileControl e um KillApp(.T.)
	
	@return: lKillApp (Forcou um KillApp)
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtKillApp(cFileControl,lForce)
	
	Local cSPDrive
	Local cSPPath
	Local cSPFile
	Local cSPExt
	
	Local cPathControl  := EXT_CIPCPATHCONTROL
	
	Local lKillApp
	
	DEFAULT cFileControl := EXT_CIPCFILECONTROL
	
	SplitPath(cFileControl,@cSPDrive,@cSPPath,@cSPFile,@cSPExt)
	
	cFileControl := cPathControl
	cFileControl += cSPFile
	cFileControl += cSPExt

	DEFAULT lForce		 := .F.
	IF (lForce)
		fErase(cFileControl)
	EndIF
	
	lKillApp := IF((.NOT.(File(cFileControl)).or.lForce),(KillApp(.T.),.T.),KillApp())

Return(lKillApp)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtIPCError

	Funcao para Tratamento dos erros ocorridos durante o processo IPC
	
	@param:
	e         - Error Object
	cIDThread - ID que identifica a Thread em Processamento
	
	@return: NIL
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtIPCError(e,cIDThread)
	//-------------------------------------------------------------------
	// Obtenho cIDThread para atualização das mensagens
	Local cID := IF((ValType(cIDThread)=="C"),cIDThread,"__NOID__")
	IF .NOT.(cID=="__NOID__")
		//-------------------------------------------------------------------
		// Na ocorrencia de uma "Exception" forço uma Thread OK para sair do Laço de verificação ...
		xExtPutGlbValue(cID,".T.")
		//-------------------------------------------------------------------
		// ... informo a ocorrência de erro e atualizo as mensagens.
		xExtPutGlbValue("EXTERROR"+cID,".T.")
		xExtPutGlbValue("EXTERRORMSG"+cID,"[ERROR][Description]["+e:Description+"]")
		xExtPutGlbValue("EXTERRORSTK"+cID,"[ERROR][Stack]["+e:ErrorStack+"]")
	EndIF
	//-------------------------------------------------------------------
	// está em uma transação????
	IF (InTransact())
		//-------------------------------------------------------------------
		// desarme-a.
		DisarmTransaction()
	EndIF
	//-------------------------------------------------------------------
	// Libera os Locks pendentes.
	msUnLockAll()
	//-------------------------------------------------------------------
	// envio para o console os error ocorridos durante o processamento.
	xExtMsgJob("[ERROR][IDThread]["+cID+"]")
	xExtMsgJob("[ERROR][IDThread]["+cID+"][Description]["+e:Description+"]")      
	xExtMsgJob("[ERROR][IDThread]["+cID+"][Stack]["+e:ErrorStack+"]")
	BREAK
Return( NIL )

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtFControl
	
	Funcao para Controle de Processamento via IPC
	
	@param:
	
	cFileControl - Arquivo de Controle
	nFileControl - Handle do arquivo de Controle
	lfClose      - Se libera arquivo da memoria depois da criacao
	
	@return: lFile (.T. Criou ou Encontrou o arquivo e .F. Caso contrario)
	
	@author Rodrigo dos Santos
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtFControl(cFileControl,nFileControl,lfClose,lExclusive)

	Local cSPDrive
	Local cSPPath
	Local cSPFile
	Local cSPExt

	Local cPathControl  := EXT_CIPCPATHCONTROL

	Local lFile         := .F.
	Local lLockByName	:= .F.
	Local lfoExclusive  := .T.
	
	Local nATT          := 0

	IF .NOT.(lIsDir(cPathControl))
		MakeDir(cPathControl)
	EndIF

	SplitPath(cFileControl,@cSPDrive,@cSPPath,@cSPFile,@cSPExt)

	cFileControl := cPathControl
	cFileControl += cSPFile
	cFileControl += cSPExt

	IF .NOT.(File(cFileControl))
		While .NOT.(lLockByName:=LockByName(cFileControl))
			IF (++nATT>EXT_NATTEMPTS)
				EXIT
			ENDIF
			Sleep(EXT_NIPCSLEEP)
			IF File(cFileControl)
				EXIT
			EndIF
		End While
		IF (lLockByName)
			IF .NOT.(File(cFileControl))
				nFileControl := fCreate(cFileControl)
				//-------------------------------------------------------------------
				// Por DEFAULT libera o Bloqueio. Quem desejar o bloqueio deverá ser explicito. Ex.: xExtSControl
				DEFAULT lfClose    := .T.
				DEFAULT lExclusive := .F.
				fClose(nFileControl)
				IF (lfClose)
					nFileControl := -1
				EndIF
				IF (lExclusive)
					nFileControl := fOpen(cFileControl,FO_EXCLUSIVE)
					lfoExclusive := (fError()==0)
				ENDIF
			EndIF
			UnlockByName(cFileControl)
		EndIF
	EndIF

	lFile := (File(cFileControl).and.(lfoExclusive))

	IF .NOT.(lFile)
		//-------------------------------------------------------------------
		// "Impossivel Criar : "
		xExtMsgJob("["+STR0020+cFileControl+"]")
	EndIF

Return(lFile)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtPathControl
	
	Retorna Path TAF para controle dos Processamentos
	
	@param: <void>
	
	@return: EXT_CIPCPATHCONTROL
	
	@author Rodrigo dos Santos  
	
	@since 03/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtPathControl()
Return(EXT_CIPCPATHCONTROL)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtdbQuery

	Funcao Providenciar um Alias Válido para uso com TCQUERY
	
	@param:
	
	adbQuery	- (Referencia)Array que contem os Alias utilizados por xExtdbQuery
	cQuery		- Comando SQL a ser Executado
	cAlias		- (Opcional/Referencia) Alias utilizado na abertura da View
	lChgQuery	- Quando .T. executa ChangeQuery(). DEFAULT .F.
	aDBMSConn   - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	aSetField   - (Opcional) Vetor com os campos para execucao de TCSetField com a estrutura:
				  [1] Nome do Campo
				  [2] Tipo
				  [3] Tamanho
				  [4] Decimal
	
	@return: lExtdbQuery ( .T. quando View Aberta e com Registros, caso contrario .F. )
	
	@author Rodrigo dos Santos  
	
	@since 07/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtdbQuery(adbQuery,cQuery,cAlias,lChgQuery,aDBMSConn,aSetField)
  
    Local cNewAlias
    
    Local cFWDBKey
    Local lFWDBKey
 
    Local lExtdbQuery	:= .F.
  
    Local nAliasAT
  
    Local lNewFWDB
    Local lFWDBACCESS	:= .NOT.(Empty(aDBMSConn))
    
    Local oFWDBAccess
  
    DEFAULT adbQuery := Array(0)
    DEFAULT cAlias   := GetNextAlias()
    
   	nAliasAT := aScan(adbQuery,{|e|(e[1]==cAlias)})
	IF nAliasAT==0
    	aAdd(adbQuery,{cAlias,.F.,NIL,NIL})
    	nAliasAT := Len(adbQuery)
	EndIF
    
    DEFAULT lChgQuery	:= .F.
    IF lChgQuery
    	cQuery := ChangeQuery(cQuery)
    EndIF
	
	IF lFWDBACCESS
		lNewFWDB		:= .T.
		IF adbQuery[nAliasAT][2]
			IF ValType(adbQuery[nAliasAT][3])=="O"
				IF .NOT.(Compare(adbQuery[nAliasAT][4],aDBMSConn))
					cAlias   := GetNextAlias()
            		aAdd(adbQuery,{cAlias,.F.,NIL,NIL})
            		nAliasAT := Len(adbQuery)
				Else
					lNewFWDB	:= .F.
					oFWDBAccess	:= adbQuery[nAliasAT][3]
				EndIF
			Else
				adbQuery[nAliasAT][2] := .F.
			EndIF
		EndIF
		IF Select(cAlias)>0
			(cAlias)->(dbCloseArea())
		EndIF
		IF lNewFWDB
			cFWDBKey 	:= "@!!@"
			lFWDBKey	:= .NOT.(SubStr(cFWDBKey,1,1)$aDBMSConn[1])
			oFWDBAccess	:= FWDBAccess():New(IF(lFWDBKey,cFWDBKey,"")+aDBMSConn[1],aDBMSConn[2],aDBMSConn[3])
			oFWDBAccess:SetConsoleError(.T.)
		EndIF	
		IF oFWDBAccess:HasConnection().or.oFWDBAccess:OpenConnection()
			cNewAlias := oFWDBAccess:NewAlias(cQuery,cAlias,aSetField)
			IF .NOT.(oFWDBAccess:HasError())
				cAlias := cNewAlias
				adbQuery[nAliasAT][1] := cAlias
				IF (lNewFWDB)
					adbQuery[nAliasAT][2] := .T.
					adbQuery[nAliasAT][3] := oFWDBAccess
					adbQuery[nAliasAT][4] := aDBMSConn
				EndIF
			EndIF
		EndIF
	Else
		IF Select(cAlias)>0
    	    (cAlias)->(dbCloseArea())
    	EndIF
		TCQUERY (cQuery) ALIAS (cAlias) NEW
		IF .NOT.(aSetField==NIL)
			aEval(aSetField,{|e|TCSetField(cAlias,e[DBS_NAME],e[DBS_TYPE],e[DBS_LEN],e[DBS_DEC])})
		EndIF
    EndIF

    lExtdbQuery := (Select(cAlias)>0.and..NOT.((cAlias)->(Eof())))

Return(lExtdbQuery)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtCdbQuery

	Fechar os Aliases abertos pela xExtdbQuery
	
	@param:
	
	adbQuery - Array retornado por Referencia em xExtdbQuery
	
	@return: .T.
	
	@author Rodrigo dos Santos  
	
	@since 07/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtCdbQuery(adbQuery)
	Local cAlias
	Local nAlias
	Local nAliases
	IF (ValType(adbQuery)=="A")
		nAliases := Len(adbQuery)
		For nAlias := 1 To nAliases
			cAlias  := adbQuery[nAlias][1]
			IF (Select(cAlias)>0)
				(cAlias)->(dbCloseArea())
			EndIF
			IF (adbQuery[nAlias][2])
				IF (ValType(adbQuery[nAlias][3])=="O")
					IF (adbQuery[nAlias][3]:HasConnection())
						adbQuery[nAlias][3]:CloseConnection()
					EndIF
					adbQuery[nAlias][3] := FreeObj(adbQuery[nAlias][3])
				EndIF
			EndIF
		Next nAlias
		aSize(adbQuery,0)
	EndIF	
Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtInternal
	
	Envia mensagens para os Monitores
	
	@param:
	
	cOutInternal - Mensagem a ser Encaminhada
	
	@return: cOutInternal
	
	@author Rodrigo dos Santos  
	
	@since 07/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtInternal(cOutInternal)
	PTInternal(1,cOutInternal)
	#IFDEF TOP
		TCInternal(1,cOutInternal)	
	#ENDIF
Return(cOutInternal)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtGetfyx

	Retorna a Posicao do Eixo y de Acordo com o Eixo x
	
	@param:
	
	x     - Coordenada X
	y     - Coordenada y
	nSub  - Valor a Subtrair da Operacao
	nPlus - Valor a Adicionar a Operacao
	
	Return: Coordenada Relativa
	
	@author Rodrigo dos Santos  
	
	@since 16/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtGetfyx(x,y,nSub,nPlus)
	DEFAULT nSub  := 1
	DEFAULT nPlus := 1
Return(((x*(y-nSub))+nPlus))

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtIArray

	Retornar Array com valores Inteiros Validos como Indice de Array
	
	@param:
	
	nIntVal - Um valor Inteiro que será utilizado como Dividendo
	nParts  - Um valor Inteiro que será utilizado como Divisor
	nMax    - Número máximo de Registros existentes (Quociente + Fracao do Resto)
	
	@return: aIArray
	
	@author Rodrigo dos Santos  
	
	@since 16/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtIArray(nIntVal,nParts,nMax)	
	
	Local aIArray
	
	Local nInt
	Local nRes
	
	DEFAULT nIntVal := 1
	DEFAULT nParts  := 1
	
	aIArray	:= Array(nParts)	
	nInt	:= Int(nIntVal/nParts)
	nMax    := nInt
	aFill(aIArray,nMax)
	nRes	:= (nIntVal-(nMax*nParts))
	While (nRes>0)
		For nInt := 1 To Min(nRes,nParts)
			aIArray[nInt] += 1
			nRes 		  -= 1
			nMax		  := Max(nMax,aIArray[nInt])
		Next nInt
	End While	
		
Return(aIArray)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSQLDelete

	Eliminar registros de Tabela SQL
	
	@param:
	
	cTableName - Tabela que tera os registros "Eliminados"
	cWhere     - Condicao para "Eliminacao" dos Registros
	lPack      - Se efetuara um "pack" (para registros deletados "Logicamente" : D_E_L_E_T_='*' )
	nStep      - Intervalo em que os Registros serao "Eliminados"
	oProcess   - Objeto do Tipo tNewProcess/MsNewProcess
	aDBMSConn   - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	
	@return: .T.
	
	@author Rodrigo dos Santos  
	
	@since 16/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSQLDelete(cTableName,cWhere,lPack,nStep,oProcess,aDBMSConn)

	Local adbQuery
	
	Local cQuery
	Local cFRecno
	Local cFDeleted
	Local cIncRegua
	Local cMinRecno
	Local cMaxRecno
	Local cNextAlias
	
	Local lWhere		:= .NOT.(Empty(cWhere))
	Local lAs400		:= (TcSrvType()=="AS/400")
	Local lSQLExec		:= .T.
	Local lDBMSConn		:= .NOT.(Empty(aDBMSConn))
	Local lChgQuery		:= .F.
	Local loProcess		:= (ValType(oProcess)=="O")

	Local nDBMSConn
	Local nMinRecno
	Local nMaxRecno
	Local nProcRegua
	
	Local oFWDBAccess
	
	Local oRTime
	Local oProgress1
	Local oProgress2
	
	DEFAULT lPack		:= .F.
	DEFAULT nStep		:= 1024
	
	cFRecno 	:= IF(lAs400,"RRN("+cTableName+")","R_E_C_N_O_")
	cFDeleted	:= IF(lAs400,"@DELETED@","D_E_L_E_T_")

	cQuery := "SELECT MIN("+cFRecno+") MINRECNO"
	cQuery += "      ,MAX("+cFRecno+") MAXRECNO"
	cQuery += "  FROM "+cTableName
	IF ( ( lPack ) .or. ( lWhere ) )
		cQuery += " WHERE "
		IF ( lPack )
			cQuery += cFDeleted+"='*'"
		EndIF
		IF ( lWhere )
			cQuery += "   AND "
			cQuery += cWhere
		EndIF
	EndIF

	IF xExtdbQuery(@adbQuery,@cQuery,@cNextAlias,@lChgQuery,@aDBMSConn)

		TCSetField(cNextAlias,"MINRECNO","N",18,0)
		TCSetField(cNextAlias,"MAXRECNO","N",18,0)
	
		nMinRecno	:= (cNextAlias)->MINRECNO
		nMaxRecno	:= (cNextAlias)->MAXRECNO
		
		IF (loProcess)
			nProcRegua := ((nMaxRecno-nMinRecno)+1)
			IF (nProcRegua>=nStep)
				nProcRegua := Round((nProcRegua/nStep),0)
				nProcRegua := Int(nProcRegua)
			EndIF
			oProcess:SetRegua1(nProcRegua)
			oProcess:SetRegua2(nProcRegua)
			oProgress1	:= xExtProgress():New()
			oProgress2  := xExtProgress():New()
			oRTime		:= xExtRemaining():New(nProcRegua)
		EndIF

		cMaxRecno := cEXT_NToS(nMaxRecno,18,0)

		IF (lDBMSConn)
			nDBMSConn := aScan(adbQuery,{|e|e[1]==cNextAlias})
			lDBMSConn := ((nDBMSConn>0).and.(adbQuery[nDBMSConn][2]))
			IF (lDBMSConn)
				oFWDBAccess := adbQuery[nDBMSConn][3]
			Else
				lSQLExec := .F.	
			EndIF	
		EndIF
		
		IF (lSQLExec)

			While (nMinRecno<=nMaxRecno)
				cMinRecno := cEXT_NToS(nMinRecno,18,0)
				IF (loProcess)
					//-------------------------------------------------------------------
					// Define a mensagem para a primeira Gauge
					cIncRegua := "["+oProgress1:Eval()+"]"
					//-------------------------------------------------------------------
					// "Final"###"Média"
					cIncRegua += " | "+STR0022+":["+DtoC(oRTime:GetdEndTime())+"]["+oRTime:GetcEndTime()+"]"
					cIncRegua += " | "+STR0023+":["+oRTime:GetcMediumTime()+"]"
					cIncRegua += " | "+"["+cMinRecno+"/"+cMaxRecno+"]"
					oProcess:IncRegua1(cIncRegua)
					IF (oProcess:lEnd)
						EXIT
					EndIF
				EndIF
				cQuery := "DELETE FROM "+cTableName
				cQuery += "      WHERE "
				cQuery += cFRecno+">="+cMinRecno
				cQuery += "        AND "
				cQuery += cFRecno+"<="+cEXT_NToS(nMinRecno+=nStep,18,0)
				IF ( lPack )
					cQuery += "    AND "
					cQuery += cFDeleted+"='*'"
				EndIF
				IF ( lWhere )
					cQuery += "    AND "
					cQuery += cWhere
				EndIF
				IF (lDBMSConn)
					xExtSQLExec(cQuery,NIL,oFWDBAccess,.F.)
				Else					
					IF (xExtSQLExec(cQuery))
						TCRefresh(cTableName)
					EndIF
				EndIF
				//-------------------------------------------------------------------
				// Calcula o Tempo de Processamento
				IF (loProcess)
					oRTime:Calcule()
					//-------------------------------------------------------------------
					// Define a mensagem para a segunda Gauge
					cIncRegua := "["+oProgress2:Eval()+"]"
					// "Processando..."
					cIncRegua += STR0036
					cIncRegua += "["+cEXT_NToS(oRTime:GetnProgress())+"/"+cEXT_NToS(oRTime:GetnTotal())+"]"
					cIncRegua += "["+cEXT_NToS((oRTime:GetnProgress()/oRTime:GetnTotal())*100)+"%]"
					//-------------------------------------------------------------------
					oProcess:IncRegua2(cIncRegua)
					IF (oProcess:lEnd)
						EXIT
					EndIF
				EndIF
			End While

		EndIF
	
	EndIF

	xExtCdbQuery(@adbQuery)

Return( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtPrcExc

	Controle de processos Excludentes (Mutex)
	
	@param:
	
	cProcA  - Processo que Obtera a Exclusividade
	cProcB  - Processo que devera ser verificado para a Obtenção da Exclusividade
	lfClose - Quando .F. Tenta obter a Exclusividade, .T. Libera
	
	@return: lxExtPrcExc
	
	@author Rodrigo dos Santos  
	
	@since 17/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtPrcExc(cProcA,cProcB,lfClose)
	
	Local cProcName		:= ProcName()	
	
	Local cGlbValPA
	Local cGlbVarPA
	Local cFileProcA
	
	Local cGlbValPB
	Local cGlbVarPB
	Local cFileProcB

	Local lxExtPrcExc	:= .F.

	Local nATT
	
	Local nATProcA
	Local nFileProcA

	Local nATProcB
	Local nFileProcB

	Static xExtPrcExc
	
	DEFAULT xExtPrcExc	:= Array(0)
	DEFAULT lfClose		:= .F.

	BEGIN SEQUENCE

		nATT := 0
		While .NOT.(LockByName(cProcName))
			IF (++nATT>EXT_NATTEMPTS)
				BREAK
			ENDIF
			Sleep(EXT_NIPCSLEEP)
		End While
	
		cProcA		:= Lower(cProcA)
		cGlbVarPA	:= cProcName+cProcA
		cGlbValPA	:= xExtGetGlbValue(cGlbVarPA)
		
		IF Empty(cGlbValPA)
			xExtPutGlbValue(cGlbVarPA,".F.")
			cGlbValPA	:= xExtGetGlbValue(cGlbVarPA)
		EndIF
	
		cProcB		:= Lower(cProcB)
		cGlbVarPB	:= cProcName+cProcB
		cGlbValPB	:= xExtGetGlbValue(cGlbVarPB)
		
		IF Empty(cGlbValPB)
			xExtPutGlbValue(cGlbVarPB,".F.")
			cGlbValPB := xExtGetGlbValue(cGlbVarPB)
		EndIF

		DEFAULT lfClose := .F.

		IF .NOT.(lfClose)
			lxExtPrcExc := (&cGlbValPA.and..NOT.(&cGlbValPB))
			IF (lxExtPrcExc)
				BREAK
			EndIF
		EndIF
		
		nATProcA	:= aScan(xExtPrcExc,{|e|e[1]==cProcA.and.e[2]==cProcB} )
		IF ( nATProcA == 0 )
			aAdd(xExtPrcExc,{cProcA,cProcB,cProcA+"-"+cProcB+".lck",-1})
			nATProcA := Len(xExtPrcExc)
		EndIF
		
		nATProcB	:= aScan(xExtPrcExc,{|e|e[1]==cProcB.and.e[2]==cProcA} )
		IF ( nATProcB == 0 )
			aAdd(xExtPrcExc,{cProcB,cProcA,cProcB+"-"+cProcA+".lck",-1})
			nATProcB := Len(xExtPrcExc)
		EndIF
		
		cFileProcA	:= xExtPrcExc[nATProcA][3]
		nFileProcA	:= xExtPrcExc[nATProcA][4]
			
		lxExtPrcExc	:= xExtFControl(@cFileProcA,@nFileProcA,@lfClose)
		
		IF .NOT.(xExtPrcExc[nATProcA][3]==cFileProcA)
			xExtPrcExc[nATProcA][3] := cFileProcA
		EndIF	
		
		IF .NOT.(xExtPrcExc[nATProcA][4]==nFileProcA)
			xExtPrcExc[nATProcA][4] := nFileProcA
		EndIF

		cFileProcB	:= xExtPrcExc[nATProcB][3]
		nFileProcB	:= xExtPrcExc[nATProcB][4]

		IF ( lxExtPrcExc )
			lxExtPrcExc	:= xExtFControl(@cFileProcB,@nFileProcB,@lfClose)
			IF .NOT.(xExtPrcExc[nATProcB][3]==cFileProcB)
				xExtPrcExc[nATProcB][3] := cFileProcB
			EndIF	
			IF .NOT.(xExtPrcExc[nATProcB][4]==nFileProcB)
				xExtPrcExc[nATProcB][4] := nFileProcB
			EndIF
			IF (lxExtPrcExc)
				IF (nFileProcB>=0)
					fClose(nFileProcB)
				EndIF
				fErase(cFileProcB)
				lxExtPrcExc	:= ((nFileProcB>=0).and..NOT.(File(cFileProcB)))
				xExtPutGlbValue(cGlbVarPA,cValToChar(lxExtPrcExc))
			EndIF		
		EndIF
		
		IF ( (lfClose) .or. .NOT.(lxExtPrcExc) )
			IF (nFileProcA>=0)
				fClose(nFileProcA)
			EndIF
			fErase(cFileProcA)
			lxExtPrcExc	:= .NOT.(File(cFileProcA))
			IF (lxExtPrcExc)
				aDel(xExtPrcExc,nATProcA)
				aSize(xExtPrcExc,Len(xExtPrcExc)-1)
				IF (nFileProcB>=0)
					fClose(nFileProcB)
				EndIF
				fErase(cFileProcB)
				nATProcB := aScan(xExtPrcExc,{|e|e[1]==cProcB.and.e[2]==cProcA} )
				IF (nATProcB>0)
					aDel(xExtPrcExc,nATProcB)
					aSize(xExtPrcExc,Len(xExtPrcExc)-1)
				EndIF
				xExtPutGlbValue(cGlbVarPA,".F.")
			EndIF
			IF .NOT.(lfClose)
				lxExtPrcExc := .F.
				IF .NOT.(lxExtPrcExc)
					xExtPutGlbValue(cGlbVarPA,".F.")
				EndIF
			EndIF
		EndIF

	END SEQUENCE

	UnlockByName(cProcName)

Return(lxExtPrcExc)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSControl

	Semaforo para Controle de Processo
	
	@param:
	
	cSemaphore - Codigo do Semaforo a ser criado/verificado
	lfClose    - Quando .F. Cria/Verifica o semaforo, .T. Libera/Exclui
	lExclusive - Se abre em Modo Exclusivo
	
	@return: lxExtSControl
	
	@author Rodrigo dos Santos  
	
	@since 17/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSControl(cSemaphore,lfClose,lExclusive)

	Local cFileControl

	Local lxExtSControl		:= .F.

	Local nAT
	
	Local nFileControl
	
	Static xExtSControl
	DEFAULT xExtSControl	:= Array(0)

	cSemaphore		:= Lower(cSemaphore)
	cFileControl	:= cSemaphore

	nAT		:= aScan(xExtSControl,{|e|e[1]==cFileControl} )
	IF ( nAT == 0 )
		aAdd(xExtSControl,{cSemaphore,cFileControl,-1})
		nAT := Len(xExtSControl)
	EndIF

	cFileControl 	:= xExtSControl[nAT][2]
	nFileControl 	:= xExtSControl[nAT][3]

	DEFAULT lfClose		:= .F.
	DEFAULT lExclusive	:= .T.
	
	lxExtSControl	:= xExtFControl(@cFileControl,@nFileControl,@lfClose,@lExclusive)

	IF .NOT.(xExtSControl[nAT][2]==cFileControl)
		xExtSControl[nAT][2] := cFileControl
	EndIF                     	

	IF .NOT.(xExtSControl[nAT][3]==nFileControl)
		xExtSControl[nAT][3] := nFileControl
	EndIF
	
	IF (lExclusive)
		lxExtSControl	:= LockByName(cFileControl)
	EndIF	

	IF (lfClose)
		IF (lxExtSControl)
			IF (nFileControl>=0)
				fClose(nFileControl)
			EndIF
			fErase(cFileControl)
			lxExtSControl	:= .NOT.(File(cFileControl))
			IF (lxExtSControl)
				UnLockByName(cFileControl)
				aDel(xExtSControl,nAT)
				aSize(xExtSControl,Len(xExtSControl)-1)
			EndIF
		EndIF
	EndIF
	
Return(lxExtSControl)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtRpcSetEnv

	Preparacao de Ambiente para o SIGATAF
	
	@param:
	
	cRPCEmp      - Codigo da Empresa para RPCSetEnv
	cRPCFil      - Codigo da Filial  para RPCSetEnv
	cEnvUser     - ID do Usuario
	cEnvPass     - PWD do Usuario
	cEnvMod      - Modulo
	cFunName     - Parametro para SetFunName
	aTables      - Tabelas a serem abertas
	lShowFilial  - Se mostrará a filial
	lAbend       - Se abortara caso nao consiga preparar o Ambiente
	lOpenSX      - Se efetuara a abertura dos SXS (.F. torna o processo de preparacao + rapido)
	lConnect     - Se fará a conexão com dbAccess
	
	@return: xExtRpcSetEnv
	
	@author Rodrigo dos Santos  
	
	@since 19/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtRpcSetEnv(cRPCEmp,cRPCFil,cEnvUser,cEnvPass,cEnvMod,cFunName,aTables,lShowFilial,lAbend,lOpenSX,lConnect)
	Local xExtRpcSetEnv
	DEFAULT cEnvMod		:= "TAF"
	DEFAULT cFunName	:= "SIGATAF"
	xExtMsgJob(ProcName(),EXT_MSGINTERNAL)
	RpcSetType(3)
	xExtRpcSetEnv := RpcSetEnv(@cRPCEmp,@cRPCFil,@cEnvUser,@cEnvPass,@cEnvMod,@cFunName,@aTables,@lShowFilial,@lAbend,@lOpenSX,@lConnect)
	xExtMsgJob(cFunName,EXT_MSGINTERNAL)
	xExtSTimeOut("0")
Return(xExtRpcSetEnv)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSTimeOut

	Redefine TimeOut padrao
	
	@param:
	
	xSet - (xNewTimeOut) Novo Valor para TimeOut. 
	       Tipos Válidos N ou String Numerica.
	       Devera ser Passado em Segundos. 
	       Ex.: Para 1 Hora
	       		N : 3600 
	            C : "3600"
	            
	@return: cLastTimeOut
	
	@author Rodrigo dos Santos  
	
	@since 19/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSTimeOut(xSet)
	Local cTOut
	Local cType
	cType := ValType(xSet)
	IF .NOT.(cType$"CN")
		cTOut := cEXT_NToS(PtInternal(2,"0"))
		PtInternal(2,cTOut)
	ElseIF (cType=="N")
		cTOut := cEXT_NToS(xSet)
	Else
		cTOut := xSet
	EndIF
Return(cEXT_NToS(PtInternal(2,cTOut)))

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtGetGlbValue

	Tratamento para GetGlbValue
	
	@param:
	
	cGlbName - Variavel Global para obtenção do Conteúdo
	lGlbLock - Se evetua o Lock das Globais antes de Obter o Valor
	
	@return:
	
	cGlbValue - Conteúdo Retornado para a variável Global
	
	@author Rodrigo dos Santos  
	
	@since 21/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtGetGlbValue(cGlbName,lGlbLock)
	Local cGlbValue	 := ""
	Local nATT		 := 0
	DEFAULT lGlbLock := (EXT_GLBLOCK==1) 
	IF (lGlbLock)
		While .NOT.(GlbLock())
			IF (++nATT>EXT_NATTEMPTS)
				UserException("["+ProcName()+"][UNABLE TO GLOBAL LOCK]")
			ENDIF
			IF (KillApp())
				UserException("["+ProcName()+"][RECEIVED][KILLAPP]")
			EndIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF
	cGlbValue := GetGlbValue(cGlbName)		
	IF (lGlbLock)
		GlbUnLock()
	EndIF
Return(cGlbValue)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtPutGlbValue

	Tratamento para PutGlbValue
	
	@param:
	
	cGlbName  - Variavel Global para Atribuicao do Conteúdo
	cGlbValue - Valor a Ser Atribuido
	lGlbLock  - Se evetua o Lock das Globais antes de Abrituir o Valor
	
	@return:
	
	cLGValue - Valor anterior da Variavel Global
	
	@author Rodrigo dos Santos  
	
	@since 21/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtPutGlbValue(cGlbName,cGlbValue,lGlbLock)
	Local cLGValue
	Local nATT		 := 0
	DEFAULT lGlbLock := (EXT_GLBLOCK==1) 
	IF (lGlbLock)
		While .NOT.(GlbLock())
			IF (++nATT>EXT_NATTEMPTS)
				UserException("["+ProcName()+"][UNABLE TO GLOBAL LOCK]")
			ENDIF
			IF (KillApp())
				UserException("["+ProcName()+"][RECEIVED][KILLAPP]")
			EndIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF
	cLGValue := xExtGetGlbValue(cGlbName,lGlbLock)
	PutGlbValue(cGlbName,cGlbValue)
	IF (lGlbLock)
		GlbUnLock()
	EndIF
Return(cLGValue)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtClearGlbValue

	Tratamento para ClearGlbValue
	
	@param:
	
	cGlbName  - Variavel Global a ser Limpa
	lGlbLock  - Se evetua o Lock das Globais antes de Limpar o Valor
	
	@return:
	
	cLGValue - Valor anterior da Variavel Global
	
	@author Rodrigo dos Santos  
	
	@since 21/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtClearGlbValue(cGlbName,lGlbLock)
	Local cLGValue
	Local nATT		 := 0
	DEFAULT lGlbLock := (EXT_GLBLOCK==1) 
	IF (lGlbLock)
		While .NOT.(GlbLock())
			IF (++nATT>EXT_NATTEMPTS)
				UserException("["+ProcName()+"][UNABLE TO GLOBAL LOCK]")
			ENDIF
			IF (KillApp())
				UserException("["+ProcName()+"][RECEIVED][KILLAPP]")
			EndIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF
	cLGValue := xExtGetGlbValue(cGlbName,lGlbLock)
	ClearGlbValue(cGlbName)
	IF (lGlbLock)
		GlbUnLock()
	EndIF
Return(cLGValue)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtGGlbVars

	Tratamento para GetGlbVars
	
	@param:
	
	cGlbName  - Variavel Global para obtencao dos valores
	lGlbLock  - Se evetua o Lock das Globais antes de Obter o Valor
	
	@return:
	
	aGlbValues - Array com os valores de cGlbName
	
	@author Rodrigo dos Santos  
	
	@since 21/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtGGlbVars(cGlbName,lGlbLock)
	Local aGlbValues := Array(0)
	Local nATT		 := 0
	DEFAULT lGlbLock := (EXT_GLBLOCK==1) 
	IF (lGlbLock)
		While .NOT.(GlbLock())
			IF (++nATT>EXT_NATTEMPTS)
				UserException("["+ProcName()+"][UNABLE TO GLOBAL LOCK]")
			ENDIF
			IF (KillApp())
				UserException("["+ProcName()+"][RECEIVED][KILLAPP]")
			EndIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF
	GetGlbVars(cGlbName,@aGlbValues)
	IF (lGlbLock)
		GlbUnLock()
	EndIF
Return(aGlbValues)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtPGlbVars

	Tratamento para PutGlbVars
	
	@param:
	
	cGlbName   - Variavel Global para Atribuicao dos valores
	aGlbValues - Array com os Valores a serem Atribuidos
	lGlbLock   - Se evetua o Lock das Globais antes de Abrituir o Valor
	
	@return:
	
	aLGlbValues - Array com os valores Anteriores de cGlbName
	
	@author Rodrigo dos Santos  
	
	@since 21/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtPGlbVars(cGlbName,aGlbValues,lGlbLock)
	Local aLGlbValues
	Local nATT		 := 0
	DEFAULT lGlbLock := (EXT_GLBLOCK==1)
	IF (lGlbLock)
		While .NOT.(GlbLock())
			IF (++nATT>EXT_NATTEMPTS)
				UserException("["+ProcName()+"][UNABLE TO GLOBAL LOCK]")
			ENDIF
			IF (KillApp())
				UserException("["+ProcName()+"][RECEIVED][KILLAPP]")
			EndIF
			Sleep(EXT_NIPCSLEEP)
		End While
	EndIF
	aLGlbValues := xExtGGlbVars(cGlbName,lGlbLock)
	DEFAULT aGlbValues := Array(0)
	PutGlbVars(cGlbName,aGlbValues)
	IF (lGlbLock)
		GlbUnLock()
	EndIF
Return(aLGlbValues)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtProcRedefine

	Redefine Fonte e Coordenadas de tNewProcess/MsNewProcess
	
	@param:
	
	oProcess  - Objeto tipo tNewProcess/MsNewProcess
	oFont     - Objeto tipo tFont
	nLeft     - Valor a ser Subtraido de :nLeft
	nWidth    - Valor a ser Somado a :nWidth
	nCTLFLeft - Valor a ser Somado a :nCTLFLeft
	lODlgF    - Se atribui a Fonte ao Dialog
	lODlgW    - Se redimeniona o Dialog
	
	@return:
	
	lProcRedefine - .T. Redefiniu oProcess, Caso contrario .F.
	
	@author Rodrigo dos Santos  
	
	@since 28/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtProcRedefine(oProcess,oFont,nLeft,nWidth,nCTLFLeft,lODlgF,lODlgW)
	Local aClassData
	Local laMeter
	Local nObj
	Local nMeter
	Local nMeters
	Local lProcRedefine := .F.
	IF (ValType(oProcess)=="O")
		aClassData	:= ClassDataArr(oProcess)
		laMeter		:= (aScan(aClassData,{|e|e[1]=="AMETER"})>0)
		IF (laMeter)
			DEFAULT oFont := TFont():New("Lucida Console",NIL,12,NIL,.T.)
			DEFAULT nLeft 					:= 40
			DEFAULT nWidth  				:= 95
			nMeters := Len(oProcess:aMeter)
			For nMeter := 1 To nMeters
				For nObj := 1 To 2
					oProcess:aMeter[nMeter][nObj]:oFont 	:= oFont
					oProcess:aMeter[nMeter][nObj]:nWidth	+= nWidth
					oProcess:aMeter[nMeter][nObj]:nLeft 	-= nLeft
				Next nObj
			Next nMeter
		Else
			DEFAULT oFont := TFont():New("Lucida Console",NIL,18,NIL,.T.)
			DEFAULT lODlgF 					:= .T.
			DEFAULT lODlgW 					:= .F. 
			DEFAULT nLeft 					:= 100	
			DEFAULT nWidth  				:= 200
			DEFAULT nCTLFLeft				:= IF(lODlgW,nWidth,nWidth/2)
			IF (lODlgF)
				oProcess:oDlg:oFont  		:= oFont
			EndIF
			IF (lODlgW)
				oProcess:oDlg:nWidth 		+= nWidth
				oProcess:oDlg:nLeft 		-= (nWidth/2)
			EndIF
			oProcess:oMsg1:oFont 			:= oFont
			oProcess:oMsg2:oFont 			:= oFont
			oProcess:oMsg1:nLeft 			-= nLeft
			oProcess:oMsg1:nWidth 			+= nWidth
			oProcess:oMsg2:nLeft 			-= nLeft
			oProcess:oMsg2:nWidth 			+= nWidth
			oProcess:oMeter1:nWidth 		+= nWidth
			oProcess:oMeter1:nLeft 			-= nLeft
			oProcess:oMeter2:nWidth			+= nWidth    
			oProcess:oMeter2:nLeft 			-= nLeft
			oProcess:oDlg:oCTLFocus:nLeft	+= nCTLFLeft
			oProcess:oDlg:Refresh(.T.)
		EndIF
		lProcRedefine := .T.
	EndIF
Return(lProcRedefine)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtStrToKArr

	Tratamento para DOUBLE TOKEN em StrToKArray
	
	@param:
	
	cStr   - String a Ser "Tokenizada"
	cToken - Token a ser utilizado no Processo
	
	@return: Array
	
	@author Rodrigo dos Santos  
	
	@since 24/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtStrToKArr(cStr,cToken)
	Local cDToken
	DEFAULT cStr   := ""
	DEFAULT cToken := ";"
	cDToken := (cToken+cToken)
	While (cDToken$cStr)
		cStr := StrTran(cStr,cDToken,cToken+" "+cToken)
	End While
Return(StrToKArr(cStr,cToken))

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtSQLExec

	Tratamento para TCSQLExec possibilitando a execução em mais de 1 TCLink
	
	@param:
	
	cQuery      - Instrução a ser executada
	aDBMSConn   - (Opcional) Vetor com os Parametros de Conexao para FWDBAccess
				  [1] cDBMS/Alias
				  [2] cServer
				  [3] nPort
	oFWDBAccess - (Opcional) Objeto do Tipo FWDBAccess
	lFWDBClose  - (Opcional) Se, quando FWDBAccess, encerra e fecha a conexao
	lFWDBTTS    - (Opcional) Se, quando FWDBAccess, executara Controle de Transacao. DEFAULT .T.
	
	@return: lExtSQLExec ( .T. TCSQLExec() Executado com sucesso, caso contrario .F. )
	
	@author Rodrigo dos Santos  
	
	@since 24/12/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtSQLExec(cQuery,aDBMSConn,oFWDBAccess,lFWDBClose,lFWDBTTS)

	Local cFWDBKey
	Local lFWDBKey
	
	Local lExtSQLExec	:= .F.
	
	Local lFWDBACCESS	:= (.NOT.(Empty(aDBMSConn)).or.(ValType(oFWDBAccess)=="O"))
	
	IF (lFWDBACCESS) 
	
		IF .NOT.(ValType(oFWDBAccess)=="O")
			cFWDBKey 	:= "@!!@"
			lFWDBKey	:= .NOT.(SubStr(cFWDBKey,1,1)$aDBMSConn[1])
			oFWDBAccess	:= FWDBAccess():New(IF(lFWDBKey,cFWDBKey,"")+aDBMSConn[1],aDBMSConn[2],aDBMSConn[3])
			oFWDBAccess:SetConsoleError(.T.)
			oFWDBAccess:OpenConnection()
		EndIF	
		
		IF (oFWDBAccess:HasConnection().or.oFWDBAccess:OpenConnection())
			DEFAULT lFWDBTTS := .T.
			IF (lFWDBTTS)
				oFWDBAccess:TransBegin()
			EndIF
			lExtSQLExec := oFWDBAccess:SQLExec(cQuery)
			IF ((lFWDBTTS) .and. .NOT.(lExtSQLExec))
				oFWDBAccess:TransDisarm()
			EndIF
			IF (lFWDBTTS)
				oFWDBAccess:TransEnd()
			EndIF	
		EndIF
		
		DEFAULT lFWDBClose := .T.
		IF (lFWDBClose)
			IF (oFWDBAccess:HasConnection())
				oFWDBAccess:CloseConnection()
			EndIF	
			oFWDBAccess := FreeObj(oFWDBAccess)
		EndIF

	Else

		lExtSQLExec := (TCSQLExec(cQuery)>=0)

	EndIF
	
Return(lExtSQLExec)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtRpoVer

	Retorna versao de RPO Compatível como TAF
	
	@param: <void>
	
	@return: EXT_MINRPOVER
	
	@author Rodrigo dos Santos  
	
	@since 31/01/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtRpoVer()
Return(EXT_MINRPOVER)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtChkRpo

	Testa a Versao do RPO para ver se é compatível com a versão do TAF
	
	@param: (por referencia) cRpoVer - Retorna a versão atual
	
	@return: lOK
	
	@author Rodrigo dos Santos  
	
	@since 31/01/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtChkRpo(cRpoVer)
	Local cTAFRpo	:= xExtRpoVer()
	Local cRPORel	:= ""
	Local cFRelease := "GetRPORelease"
	Local lFRelease := FindFunction(cFRelease)
	cRpoVer	:= GetSrvProfString("RpoVersion","")
	IF (lFRelease)
		cRPORel := &cFRelease.(,)
	EndIF
	IF .NOT.(Empty(cRPORel))
		cRpoVer	:= SubStr(cRpoVer,1,(Len(cRpoVer)-Len(StrTran(cRPORel,"R",""))))
		cRpoVer += cRPORel
	EndIF
	IF .NOT.("R"$cRpoVer)
		cTAFRpo := StrTran(cTAFRpo,"R","")
	EndIF
Return(cRpoVer>=cTAFRpo)

//-------------------------------------------------------------------
/*/{Protheus.doc} xExtGetNAlias

	Retorna GetNextAlias usando como prefixo cAlias
	
	@param: cAlias
	
	@return: GetNextAlias()
	
	@author Rodrigo dos Santos  
	
	@since 17/02/2013
	@version 1.0
/*/
//-------------------------------------------------------------------
Function xExtGetNAlias(cAlias)
	DEFAULT cAlias := ""
Return(cAlias+SubStr(GetNextAlias(),Len(cAlias)+1)) 