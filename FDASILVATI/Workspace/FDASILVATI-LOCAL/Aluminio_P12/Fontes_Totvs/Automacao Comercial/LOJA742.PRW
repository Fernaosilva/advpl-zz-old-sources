#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJA742.CH" 

#Define TERMWSDL 	".apw"		// Terminacao do WSDL
#Define DEF_STFLAG	"A"			// Campo para seek (_STFALG)
#Define DEF_STABERR	"AE"		// _STFALG aberto/com erro
#Define DEF_PRD_SIM "13"		// Ordem da integracao de produto similar
#Define DEF_LT_PRC 	"17"		// Ordem da integracao de lista de preco
#Define DEF_IMP_PRD "27" 		// Ordem da integracao de impostos de produto

Static aImpPrd	:= {"",0}		// Array para tratamento especifico para Impostos de Produto
Static aRecsMF2	:= {}

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA742
JOB para envio dos dados na integrados com o Bridge

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cTarefa 	Grupo de tarefa de execucao dos webservices.
@param cJobName Nome do Job que esta executando a rotina.        

@author Carlos.Gorgulho
@since 12/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA742(	lJob		, cEmpJob			, cFilJob	, cTarefa	,;
					cJobName	, cIntegracao 	) 

Local aEmps		:= {}				// Array contendo as empresas para processamento
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local cQry		:= ""				// Query para filtro dos dados na tabela MF1
Local cAls		:= GetNextAlias()	// Alias da query
Local lOk		:= .T.				// Informa se o processamento esta OK
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para processar
Local nRecMF1	:= 0				// Informa o recno da tabela MDY
Local cOrdUser	:= "14"				// Informa a ordem da integração de usuario

Default lJob     	:= .F.
Default cEmpJob 	:= "99"
Default cFilJob  	:= "01"
Default cTarefa  	:= "A"
Default cJobName   	:= "JOBCLI01"
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID  

cJobName := cJobName+"-"+cFilJob

If Empty(cIntegracao)
	cIntegracao := "A" //Integracao padrao "A" = Ecommerce
EndIf

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf            

//Aguarda para evitar erro de __CInternet
Sleep(4000)                
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a quantidade de empresas/filiais para processamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !( LJ742Emps(	"LOJA742"	, cEmpJob		, cFilJob, @nEmpProc,;
					 @aEmps 	, cIntegracao	)) 
	lOk := .F.
Else

	ConOut("LOJA742: " + STR0001 + STR0002 + " " + STR0003 + cJobName + " - " + Time())		//"Iniciando processamento de Exportacao!"#"Gerando a intermediaria!"#"Job: "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa cada uma das empresas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to nEmpProc
	
		cEmpNow := aEmps[nFor][1]
		cFilNow  := aEmps[nFor][2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o ambiente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lJob
			
			RpcClearEnv()			

			ConOut("LOJA742: " + STR0004 + cEmpNow + "/" + cFilNow + " - " + Time())	//"Iniciando Empresa/Filial: "

			RpcSetType(3)

			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJ")

			If !lOk
				ConOut("LOJA742: " + STR0006 + STR0005)		//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!"
				Exit
			EndIf 	

		ElseIf (nFor > 1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//?Caso nao seja Job nao permite processar 		?
			//?mais de uma vez na mesma empresa e filial.   ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			Exit
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		//?Verifica se a integracao Synthesis esta ativa ?
		//?Parametro MV_LJSYNT 0=Inativo/1=Ativo         ?
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		
		If (SuperGetMV("MV_LJSYNT",,"0") == "0") .AND. (cIntegracao $ "A1" )
	        ConOut("LOJA742: " + STR0007 + STR0003 + cJobName)	//"Execução interrompida pelo par?etro MV_LJSYNT!"#"Job: "
	        Exit
	    EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para filtrar os WS ativos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := " SELECT "
		cQry += " 	R_E_C_N_O_ as RECNOMF1 "
		cQry += " FROM " + RetSQLName("MF1") + " MF1 "
		cQry += " WHERE "
		cQry += " 		MF1.MF1_FILIAL = '" + FwXFilial("MF1") +"' "
		cQry += " 	AND MF1.MF1_STFLAG = '" + cIntegracao + "' "
		cQry += " 	AND MF1.MF1_ECFLAG = 'I' 	"
		cQry += " 	AND	MF1.MF1_ECTARF = '" + cTarefa +"' "
		cQry += " 	AND MF1.MF1_ECORD <> '" + cOrdUser + "'	"
		cQry += " 	AND MF1.D_E_L_E_T_ <> '*' "
		
		cQry := ChangeQuery( cQry )
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
		While (cAls)->( !EOF() )
      		
      		nRecMF1 := (cAls)->RECNOMF1
	  
			DbSelectArea("MF1")
			DbSetOrder(3)  //MF1_FILIAL+MF1_STFLAG+MF1_ECTARF+MF1_ECSEQ
			MF1->( dbGoTo(nRecMF1) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa o WS ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(MF1->MF1_ECQRY)
				LJ742Proc(cJobName , cIntegracao)
			EndIf

			If MF1->MF1_STFLAG == "3" .AND. AllTrim(MF1->MF1_ECTARF) == "A"  .AND. AllTrim(MF1->MF1_ECALIA) <> "SB2"
				MF1->( RecLock("MF1", .F.) )
				MF1->MF1_ECPARM := '"' + DTos(Date()) + Left(Time(),8) + '"' // Ex: "2014072110:41:30"     
				MF1->( MsUnLock() )
			EndIf
		
			(cAls)->( DbSkip() )
		End	
	
		(cAls)->( dbCloseArea() )
	
	Next nFor
	
	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA742: " + STR0008 + " - " + Time())	//"Finalizando o processo!"

EndIf


Return lOk


//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Emps
Verifica as empresas e filiais que deverao ser processadas.

@param cProgName	Nome do programa em execucao
@param cEmpJob 		Grupo de Empresas que deverao ser processadas.
@param cFilJob 		Filiais que deverao ser processados.
@param nEmpProc 	Calcula a quantidade de empresas a ser processada
@param aEmps 		Retorna as empresas e filiais em matriz.

@author Carlos.Gorgulho
@since 12/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Emps(	cProgName	, cEmpJob			, cFilJob, nEmpProc,;
						aEmps		, cIntegracao, aCfgIni 	)

Local aEmpJb		:= {}		// Array com as empresas configuradas no Job
//Local aCfgIni		:= {}		// Array com as configuracoes do SYNT_BRIDGE.ini
Local aFilJb		:= {}		// Array com as filiais configuradas no Job
Local cArqWS		:= ""		// Arquivo com os enderecos dos WSs
Local cWSCfg		:= ""		// Configuracao do WebService
Local cEndWS		:= ""		// Endereco do WebService
Local cConfig		:= ""		// Configuracao do SYNT_BRIDGE.ini
Local nHandle		:= 0		// Handle do arquivo de config. dos WSs
Local nCfgIni		:= 0		// Tamanho do ini de configuracao
Local lRet			:= .T.		// Variavel de retorno da funcao
Local nFor1			:= 0		// Contador do For
Local nFor2			:= 0		// Contador do For
Local nFor3			:= 0		// Contador do For
Local nEmpJb		:= 0		// Tamanho do array de empresas
Local nFilJb		:= 0		// Tamanho do array de filiais

Default cProgName	:= "LOJA742"
Default cEmpJob		:= cEmpAnt
Default cFilJob		:= cFilAnt
Default nEmpProc	:= 0
Default aEmps		:= {}      
Default aCfgIni		:= {}
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de empresas conforme parametrizacao do Job³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEmpJb	:= &( "{'" + StrTran(cEmpJob,",","','") + "'}")
nEmpJb	:= Len(aEmpJb)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de filiais conforme parametrizacao do Job ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFilJb	:= &( "{'" + StrTran(cFilJob,",","','") + "'}")
nFilJb	:= Len(aFilJb)

aEmps 	:= {}
aCfgIni	:= {}

Begin Sequence

	If (nEmpJb <= 0) .Or. (nEmpJb <> nFilJb)
		ConOut(cProgName + ":LJ742Emps: " + STR0006 + STR0005)		//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
		lRet := .F.
		Break
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com as empresas e filiais configuradas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor1 := 1 to nEmpJb

	    aAdd( aEmps, { 	Alltrim(aEmpJb[nFor1])	,;
	    				Alltrim(aFilJb[nFor1])	,;
	    				""						})

	Next nFor1

	nEmpProc := Len(aEmps) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o arquivo com os enderecos dos WSs - SYNT_BBRIDGE.ini ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cIntegracao == "A" 
		cArqWS := StrTran(GetSrvProfString("Startpath","") + "\SYNT_BRIDGE.ini","\\","\")
	Else
		cArqWS := StrTran(GetSrvProfString("Startpath","") + "\INTENDWS" + cIntegracao + ".ini","\\","\")
	EndIf
   
	If !File(cArqWS)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso nao exista, cria um modelo e solicita a configuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		nHandle := FCreate(cArqWS)
		
		If (nHandle <= -1)
			ConOut(cProgName + ":LJ742Emps: " + STR0009 + STR0005)	//"Problema para criação do arquivo de configuracao SYNT_BRIDGE.ini!"#"Cancelando Execução!")
			lRet := .F.
			Break
		EndIf
		FWrite(nHandle, "WSLOCATION " + STR0010 + STR0011 + " = <URL - " + STR0012)		// "<GRUPO DE EMPRESA>"#"<FILIAL>"#"ENDERECO WEBSERVICE DO POS>"
		FClose(nHandle)

		ConOut(cProgName + ":LJ742Emps: " + STR0013 + STR0005)		//"Arquivo de configuração SYNT_BRIDGE.ini não configurado!"#"Cancelando Execução!")
		lRet := .F.
		Break
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo .ini e cria o array com as configuracoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	nHandle := FOPEN(cArqWS, 0)

	If ( FError() <> 0 ) .AND. ( nHandle <= -1 )
		ConOut(cProgName + ":LJ742Emps: " + STR0014 + STR(FERROR()))	//"Erro de abertura do arquivo de configuração SYNT_BRIDGE.ini! Código: "
		lRet := .F.
		Break
	EndIf

	cConfig := FReadStr(nHandle, 65000)
    
	If Empty(cConfig)
		ConOut(cProgName + ":LJ742Emps: " + STR0015 + STR0005)		//"Dados do arquivo de configuração SYNT_BRIDGE.ini não encontrados!"#"Cancelando Execução!")
		lRet := .F.
		Break
    EndIf   
    
    FClose(nHandle)
 
    aCfgIni := &("{'" + StrTran(cConfig,CRLF,"','") + "'}")
    
    nCfgIni := Len(aCfgIni)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem configuracao de cada empresa/filial para processamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	For nFor1 := 1 to nEmpJb

	    cWSCfg := "WSLOCATION" + Alltrim(aEmps[nFor1][1]) + Alltrim(aEmps[nFor1][2])
	    
		For nFor2 := 1 to nCfgIni
	    
			aCfgIni[nFor2] := Alltrim(aCfgIni[nFor2])
	    	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ignora linha em branco ou comentada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If Empty(aCfgIni[nFor2]) .OR. ( Left(aCfgIni[nFor2],1) == ";" )  //Caso seja linha comentada no INI entao ignora.
				Loop
			EndIf    
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Obtem endereco do WS para empresa/filial ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If ( cWSCfg == Left(aCfgIni[nFor2],Len(cWSCfg) ) )
	
				nFor3 := At("=", aCfgIni[nFor2])

				cEndWS := Alltrim(SubStr(aCfgIni[nFor2], nFor3+1))
	            
				If (nFor3 <= 0) .OR. Empty(cEndWS)
					ConOut(cProgName + ":LJ742Emps: " + STR0016 + STR0005)		//"Problema na configuração do arquivo SYNT_BRIDGE.ini!"#"Cancelando Execução!")
					lRet := .F.
					Break
			    EndIf

		    	If (Right(cEndWS,1) != "/") .AND. cIntegracao == "A"
					cEndWS += "/"
				EndIf

				aEmps[nFor1][3] := cEndWS
	            
				Exit
			
			EndIf

		Next nFor2
    
		If  Empty( aEmps[nFor1][3] )
			ConOut(cProgName + ":LJ742Emps: " + STR0017 + STR0005)	//"WSLOCATION não configurado para todas as empresas no arquivo SYNT_BRIDGE.ini!"#"Cancelando Execução!")
			lRet := .F.
			Break

		EndIf

	Next nFor1
    
End Sequence

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Proc
Gravacao da Tabela Intermediaria dos dados a serem enviados ao Bridge

@param cJbName	Nome do Job que esta executando a rotina.

@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Proc(cJbName , cIntegracao)
   
Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aDtExp		:= {}				// Array com as datas de exportacao
Local aAlias		:= {}				// Array com os alias informados na MF1
Local aParams  		:= {} 				// Array com os parametros da query
Local aSubPar		:= {}				// Array com os parametros para substituicao
Local aCfgIni		:= {}
Local aEmps			:= {} 
Local aImpTS		:= {}
Local bDtExp		:= {||}				// Verifica se deve gravar a data de exportacao no processo atual
Local bCondMF3		:= {||}				// Valida se grava intermediaria
Local bErrBkp		:= {||}				// Bkp do ErrorBlock
Local cKeyInt		:= ""				// Chave unica da tabela intermediaria
Local cKeyMF3		:= ""				// Chave da tabela MF3
Local cMsgProc		:= ""				// Mensagem de erro no processamento
Local cWSName		:= ""				// Nome do WebService
Local cOrdem		:= ""				// Ordem de execucao
Local cMetodo		:= ""				// Nome do metodo do WS
Local cCpoData		:= ""				// Campo para informar a exportacao da intermediaria
Local cCpoSeq		:= ""				// Troca campos para gravacao posterior.
Local cAlsQry		:= GetNextAlias()	// Alias para criacao do arquivo temporario
Local cSeqMF3		:= ""				// Numero sequencial da intermediaria
Local cAlsAux		:= ""				// Variavel auxiliar de alias
Local cAlsPai		:= ""				// Alias principal do processamento
Local cCpoAls		:= ""				// Alias que sera travado para gravar os campos ???_ECDTEX e ???_ECSEQ.
Local cPref			:= ""				// Prefixo do alias
Local cSeqInt		:= ""				// Sequencia de gravacao na tabela intermediaria
Local cQryInt		:= ""				// Query para verificar os registros para envio
Local cError		:= ""
Local cErrorE		:= ""    
Local cTienda		:= ""
Local nFor			:= 0				// Contador do For
Local nPosDt		:= 0				// Posicao da data encontrada no array
Local nIndPai		:= 0				// Indice do alias principal
Local nPosUn		:= 0				// Posicao do o underline para verificar o prefixo do campo.
Local nRecnoQry		:= 0				// RECNO retornado pela Query
Local nPosREC		:= 0				// Posicao do recno da tabela na query
Local nX			:= 0 
Local nEmpProc      := 0
Local lRet			:= .T.				// Variavel de retorno da funcao
Local lAchou		:= .F.				// Informa se existe o regitro na intermediaria
Local lInterm		:= .F.				// Informa se o processamento esta ocorrendo pela intermediaria                            
Local lGrvMF3 		:= .T.
Local lAtuSLJ		:= .T.
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de erro na execucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Local oError := ErrorBlock({|e|     Conout("LOJA742 - ERRORBLOCK: " +chr(10)+ e:Description +chr(10)+ e:ERRORSTACK)})     
Local oError := ErrorBlock( {|x| SyntVerErro(x) } ) // muda code-block de erro

Default cJbName   := ""
Default cIntegracao := "A"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a qtde de vez que uma data exportacao e gravada pelos metodos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDtExp := LJ742DTExp( cIntegracao )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array utilizando os campos informados no campo MF1_ECALIA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAlias	:= &('{"' + StrTran(Alltrim(MF1->MF1_ECALIA),'|','","') + '"}')
cAlsPai	:= aAlias[1]
nIndPai := Val(MF1->MF1_ECIND)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem os dados do WS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWSName	:= Alltrim(MF1->MF1_ECWS)
cOrdem	:= Alltrim(MF1->MF1_ECORD)
cCpoData := Alltrim(MF1->MF1_ECDTEX)
cCpoSeq := StrTran(cCpoData,"DTEX","SEQ")

If cCpoSeq == cCpoData
	cCpoSeq := StrTran(cCpoData,"DTE","SEQ")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta os Execblocks³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bDtExp 	:= &("{|| " + AllTrim(MF1->MF1_ECCNDX) + " }")
bCondMF3:= &("{|x| " + AllTrim(MF1->MF1_ECFVAL) + " }")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arrays com os parametros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParams	:= &( "{" + Alltrim(MF1->MF1_ECPARM) + "}" )
aSubPar	:= &( "{" + Alltrim(MF1->MF1_MVPAR) + "}" )

Begin Sequence

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abertura dos alias para processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("MF3")
	MF3->(DbSetOrder(1)) //MF3_FILIAL+MF3_ECSEQ
	
	DbSelectArea(cAlsPai)
	DbSetOrder(nIndPai)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta e executa query para verificar os registros para envio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LJ742MtQry(aAlias, aParams, aSubPar, @cQryInt, cMsgProc )
		ConOut("LOJA742INT: BREAK - LINHA 482 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
		Break
	EndIf	

	cQryInt := ChangeQuery( cQryInt )
	
	If Select(cAlsQry) > 0
		(cAlsQry)->( dbCloseArea() )
	EndIf
	
	DbUseArea(.T., "TOPCONN", TcGenQry(Nil, Nil, cQryInt), cAlsQry, .F., .T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desliga filtro de registros deletados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SET DELETED OFF 

    While (cAlsQry)->( !EOF() )
                          
		cCpoAls	:= ""         
		nPosUn	:= At("_", cCpoData)
		cPref	:= Left(cCpoData, nPosUn-1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona cada tabela no recno retornado pela Query ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        For nFor := 1 to Len(aAlias)
        
	        cAlsAux := aAlias[nFor] 
			nPosREC := (cAlsQry)->(FieldPos(cAlsAux+"RECNO")) 
            If (nPosREC > 0 )
				nRecnoQry := (cAlsQry)->(FieldGet(nPosREC))
				(cAlsAux)->( dbGoto(nRecnoQry) )
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define o alias para travar pelo prefixo do campo gravado no MF1_ECDTEX.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cPref) .AND. (cPref == Right(cAlsAux, Len(cPref) ) )
				cCpoAls := cAlsAux
			EndIf    
            
        Next nFor               
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trava alias para gravacao dos campos de controle ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cCpoAls)
			cCpoAls := aAlias[1]
		EndIf
                               
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao consegue travar passa para o proximo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cCpoAls) .AND. (cCpoAls)->( !Eof() ) .AND. !(cCpoAls)->(SoftLock(cCpoAls) )
			(cAlsQry)->( dbSkip() )
			Loop
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa pre-validacao antes da gravacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If !Empty(MF1->MF1_ECFVAL) .AND. !Eval(bCondMF3, @cMsgProc)
			ConOut("LOJA742: ANTES LJ742ErrLog - LINHA 545 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
			LJ742ErrLog(	lInterm	, cWSName	, cOrdem	, cAlsPai+StrZero((cAlsPai)->(Recno()),7),;
							cMetodo	, cJbName	, 			, cMsgProc	 ,;		
							cIntegracao 	)
			ConOut("LOJA742: DEPOIS LJ742ErrLog - LINHA 549 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
			cMsgProc := ""
			(cAlsQry)->( dbSkip() )
			Loop
        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define a operacao: Incluir/Alterar ou Excluir. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAlsPai)->( Deleted() ) .AND. !Empty(MF1->MF1_ECMET2)
			cMetodo := Alltrim(MF1->MF1_ECMET2)
		Else	
			cMetodo := Alltrim(MF1->MF1_ECMET1)
		EndIf

    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
    	//?Caso nao necessite do intermediario, ira enviar os dados diretamente.     ?
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
     	
    	lInterm := (MF1->MF1_ECINTR == "1") .OR. Empty(MF1->MF1_ECINTR)
            
     	//Tratamento multi tiendas                               
     	If AllTrim(FWModeAccess(cAlsPai, 3)) ==  "C"   

			LJ742Emps("LOJA742"	, cEmpAnt , cFilAnt, @nEmpProc, @aEmps	, cIntegracao, @aCfgIni 	)
				
			For nX := 1 to Len(aCfgIni)
				
				If Empty(aCfgIni[nX])
					Loop
				EndIf
				
				cTienda := SubStr(aCfgIni[nX],13,2) 
			
				If  !lInterm		
					If  !( LJ742Send(	lInterm		, cWSName		, cMetodo		, cJbName		,;
					                  	cAlsPai		, cOrdem		, 				, @cMsgProc	,;
					                  cIntegracao, , , cTienda 	) )           				
						
						ConOut("LOJA742: ANTES LJ742ErrLog - LINHA 588 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT						
						LJ742ErrLog(	lInterm		, cWSName		, cOrdem		, cAlsPai+StrZero((cAlsPai)->(Recno()),7) ,;
										cMetodo		, cJbName		, 				, cMsgProc 									 ,;
										cIntegracao, cTienda  	) 
						ConOut("LOJA742: DEPOIS LJ742ErrLog - LINHA 592 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT							
					    
					    cMsgProc := ""
					    
					EndIf			
					(cAlsQry)->( dbSkip() )
					Loop	
				EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se ja existe uma Intermediaria em aberto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cKeyInt := (cAlsPai)->( &(IndexKey()) )
				cKeyMF3 := FWxFilial("MF3") + MF1->MF1_ECWS + MF1->MF1_ECORD + cAlsPai + MF1->MF1_ECIND + Pad(cKeyInt,TamSX3("MF3_ECVCHV")[1]) + cTienda
				
				lGrvMF3 := .T.
		        
		        If AllTrim(MF1->MF1_ECORD) == "27" //Tratamento para impostos x produtos
					dbSelectArea("SB1")
					SB1->(dbSetOrder(1))
					If SB1->(dbSeek(cKeyInt))	
				    	If !Empty(SB1->B1_TS)
							dbSelectArea("SFB")
							SFB->(dbSetOrder(1))
							aImpTS := TESIMPINF(SB1->B1_TS)		
							If Len(aImpTS) > 0
								For nFor := 1 to Len(aImpTS)		
									If SFB->(dbSeek(FWXFilial("SFB") + aImpTS[nFor][1]))
								 	    If SFB->FB_CLASSIF == "2" .AND. SFB->FB_CLASSE == "I"
								 			lGrvMF3 := .T.
								    	Else								    	
			    				 			lGrvMF3 := .F.
								    	EndIf								     
									Else
										lGrvMF3 := .F.
									EndIf									
								Next nFor
							Else
								lGrvMF3 := .F.
							EndIf            				
					    Else
					    	lGrvMF3 := .F.
					    EndIf				    
				    Else
						lGrvMF3 := .F.
					EndIf		        
		        Else	
		        	lGrvMF3 := .T.
		        EndIf		                     		        
		        
		        lAchou := .F.
		
				MF3->( DbSetOrder(4) ) //MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV+MF3_LOJA
		     	MF3->( DbSeek(cKeyMF3) )
		     	
				//While MF3->( !Eof() ) .AND. ( MF3->(MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+Pad(cKeyInt,TamSX3("MF3_ECVCHV")[1])) + cTienda == cKeyMF3 )
				While MF3->( !Eof() ) .AND. ( MF3->(MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV) + cTienda == cKeyMF3 )
		
					If  (MF3->MF3_STFLAG $ DEF_STABERR) //Em aberto ou com erro
		     	        
						ConOut("...")
						ConOut("LOJA742: LJ742Proc: " + STR0018 + cKeyMF3 )	//"Encontrado Intermediária em aberto ou com erro! Chave: "
						ConOut("...")
						lAchou := .T.
		     	    	Exit
		
					EndIf
		     	    
					MF3->( DbSkip() )
		
				End    	
		     	
		     	//A loja deve enviar somente uma loja que deve ser a loja correspondente.
				If AllTrim(cAlsPai)  == "SLJ"
					If SLJ->LJ_RPCFIL <> cTienda  
						lAtuSLJ := .F.
						Loop 
					EndIf	
				EndIf
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava tabela intermediaria MF3 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If 	lGrvMF3
					
					If !lAchou .AND. !Lj742GMF3(	cWSName		 ,cOrdem	,cMetodo		, cAlsPai		,;
													MF1->MF1_ECIND ,cKeyInt	,@cMsgProc		, cIntegracao,;
													dDataBase , cTienda	)          
						Loop
						//Break
					EndIf
					
                EndIf
                
			Next nX
    
        Else //Quando tabela eh exclusiva

			If  !lInterm		
				If  !( LJ742Send(	lInterm		, cWSName		, cMetodo		, cJbName		,;
				                  	cAlsPai		, cOrdem		, 				, @cMsgProc	,;
				                  cIntegracao	, 				, 				, FWxFilial(cAlsPai)	) )           	
				                  
					ConOut("LOJA742: ANTES LJ742ErrLog - LINHA 694 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT											
					LJ742ErrLog(	lInterm		, cWSName		, cOrdem		, cAlsPai+StrZero((cAlsPai)->(Recno()),7) ,;
									cMetodo		, cJbName		, 				, cMsgProc 									 ,;
									cIntegracao 	) 
					ConOut("LOJA742: DEPOIS LJ742ErrLog - LINHA 698 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
						
				    cMsgProc := ""
				    
				EndIf			
				(cAlsQry)->( dbSkip() )
				Loop	
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ja existe uma Intermediaria em aberto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cKeyInt := (cAlsPai)->( &(IndexKey()) )
			cKeyMF3 := FWxFilial("MF3") + MF1->MF1_ECWS + MF1->MF1_ECORD + cAlsPai + MF1->MF1_ECIND + Pad(cKeyInt,TamSX3("MF3_ECVCHV")[1])+FWxFilial(cAlsPai)
            
			lGrvMF3 := .T.

	        If AllTrim(MF1->MF1_ECORD) == "27" //Tratamento para impostos x produtos
				dbSelectArea("SB1")
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(cKeyInt))	
			    	If !Empty(SB1->B1_TS)
						dbSelectArea("SFB")
						SFB->(dbSetOrder(1))
						aImpTS := TESIMPINF(SB1->B1_TS)		
						If Len(aImpTS) > 0
							For nFor := 1 to Len(aImpTS)		
								If SFB->(dbSeek(FWXFilial("SFB") + aImpTS[nFor][1]))
							 	    If SFB->FB_CLASSIF == "2" .AND. SFB->FB_CLASSE == "I"
							 			lGrvMF3 := .T.
							    	Else								    	
		    				 			lGrvMF3 := .F.
							    	EndIf								     
								Else
									lGrvMF3 := .F.
								EndIf									
							Next nFor
						Else
							lGrvMF3 := .F.
						EndIf            				
				    Else
				    	lGrvMF3 := .F.
				    EndIf				    
			    Else
					lGrvMF3 := .F.
				EndIf		        
	        Else	
	        	lGrvMF3 := .T.
	        EndIf		                     		        
	
	        lAchou := .F.
	
			MF3->( DbSetOrder(4) ) //MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV+MF3_LOJA
	     	MF3->( DbSeek(cKeyMF3) )
	     	
			While MF3->(!Eof()) .AND. (MF3->(MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+Pad(cKeyInt,TamSX3("MF3_ECVCHV")[1]))+FWxFilial(cAlsPai) == cKeyMF3)
	
				If  (MF3->MF3_STFLAG $ DEF_STABERR) //Em aberto ou com erro
	     	        
					ConOut("...")
					ConOut("LOJA742: LJ742Proc: " + STR0018 + cKeyMF3 )	//"Encontrado Intermediária em aberto ou com erro! Chave: "
					ConOut("...")
					lAchou := .T.
	     	    	Exit
	
				EndIf
	     	    
				MF3->( DbSkip() )
	
			End    	
	     	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava tabela intermediaria MF3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	lGrvMF3
				If !lAchou .AND. !Lj742GMF3(	cWSName		 ,cOrdem	,cMetodo		, cAlsPai		,;
												MF1->MF1_ECIND ,cKeyInt	,@cMsgProc		, cIntegracao, ;
												dDataBase , FWxFilial(cAlsPai) 	)			
					Break
				EndIf
			EndIf

        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza tabela origem dos dados com a data e sequencia de exportacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cCpoAls) //.AND. lAtuSLJ

			nPosDt := Ascan(aDtExp, {|x| x[1] == Alltrim(MF1->MF1_ECDTEX) })
                       
			If !Empty(cCpoData)
				
				If Empty(MF1->MF1_ECCNDX) .OR. (nPosDt <= 0) .OR. (aDtExp[nPosDt][2] <= 1) .OR. Eval(bDtExp)
					(cCpoAls)->( FieldPut(FieldPos(cCpoData), DtoS( date() ) ) )
				EndIf	
				
				If FieldPos(cCpoSeq) > 0
					(cCpoAls)->( FieldPut(FieldPos(cCpoSeq), cSeqMF3) )
                EndIf  
                
			EndIf
			
			(cCpoAls)->( MSUnLock() )		

		EndIf	
		
		// A cada gravacao da intermediaria grava data e hora de alteracao no alias 	
		If cIntegracao == "3" 
			If cCpoAls == "SB0"  .AND. SB0->(FieldPos("B0_DTHRALT") > 0) .AND. Empty(SB0->B0_DTHRALT)
				RecLock("SB0",.F.)
				REPLACE SB0->B0_DTHRALT		   WITH	SubStr(MF1->MF1_ECPARM,2 ,16)
				SB0->(MsUnLock())
			ElseIf cCpoAls == "SLK"  .AND. SLK->(FieldPos("LK_DTHRALT") > 0) .AND. Empty(SLK->LK_DTHRALT)
				RecLock("SLK",.F.)
				REPLACE SLK->LK_DTHRALT		   WITH	SubStr(MF1->MF1_ECPARM,2 ,16)
				SLK->(MsUnLock())
			EndIf						
		EndIf	
		
		(cAlsQry)->( dbSkip() )
	End

	Recover 
		lRet 		:= .F. 
		cErrorE		:= oError:ErrorStack
		cError      := oError:Description
		Conout("***************************LOJA742****************************")	
		Conout(cErrorE)
		Conout(cError)
		Conout("**************************************************************")		
		cMsgProc	:= cError

End Sequence
     
ErrorBlock(oError)    

If !Empty(cMsgProc)
	ConOut("LOJA742: ANTES LJ742ErrLog - LINHA 836 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	LJ742ErrLog(	lInterm		, cWSName		, cOrdem	, cAlsPai+StrZero((cAlsPai)->(Recno()),7) ,;
					cMetodo		, cJbName		, 			, cMsgProc ,;
					cIntegracao 	)
	ConOut("LOJA742: DEPOIS LJ742ErrLog - LINHA 840 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	lRet := .F.
EndIf	

If Select(cAlsQry) > 0
	(cAlsQry)->(dbCloseArea())
Endif    	

RestArea( aArea )

Return lRet 

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742MtQry
Monta query para buscar os dados para envio ao Bridge

@param aAlias	Lista de alias que serao verificados dentro da Query.
@param aParams 	Parametros para adicionar condicoes da Query.                                    
@param cQryInt 	Query que sera tratada e executada.              
@param cMsgProc	Mensagem de erro de execucao do processo.     

@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ742MtQry(aAlias, aParams, aSubPar,cQryInt, cMsgProc )

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cAlsAux		:= ""	   			// Variavel auxiliar para troca de alias
Local cFilAux		:= ""	  			// Variavel auxiliar para troca de filial
Local cParmAux		:= ""	   			// Variavel auxiliar para troca de parametros
Local cContMv		:= ""				// Conteudo do parametro MV
Local lRet			:= .T.				// Retorno da funcao
Local nFor			:= 0				// Contador do For
Local nLenAls		:= Len(aAlias)		// Tamanho do array de alias
Local nLenParm		:= Len(aParams)		// Tamanho do array de parametros
Local nLenSbPr		:= Len(aSubPar)		// Tamanho de aSubPar

Default aAlias		:= {}
Default aParams		:= {}
Default cQryInt		:= ""
Default cMsgProc	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ilustrando a funcionalidade                                                             ³
//³O Campo MF1_QUERY tera a seguinte Query:                                                ³
//³                                                                                        ³
//³ SELECT SA2.R_E_C_N_O_ SA2RECNO                                                         ³
//³  FROM __SA2 SA2                       ==> Ira substituir __SA2 por RetSqlName('SA2')   ³
//³  INNER JOIN __SA5 SA5                                                                  ³
//³  ON  SA5.A5_FILIAL  = SA2.A2_FILIAL                                                    ³
//³  AND SA5.A5_FORNECE = SA2.A2_COD                                                       ³
//³  AND SA5.A5_LOJA    = SA2.A2_LOJA                                                      ³
//³  WHERE SA2.A2_FILIAL = __FILIALSA2    ==> Ira substituir __FILIALSA2 por xFilial('SA2')³
//³    AND SA2.A2_ECSTATU <> ' '                                                           ³
//³    AND SA2.A2_ECDTEX = ' '                                                             ³
//³    AND SA2.A2_COD >= __PARAM01        ==> Ira substituir __PARAM01 por '      '        ³
//³    AND SA2.A2_COD <= __PARAM02        ==> Ira substituir __PARAM02 por 'zzzzzz'        ³
//³  Group by SA2.R_E_C_N_O_                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQryInt := Alltrim(MF1->MF1_ECQRY)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitui os alias e filiais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to nLenAls

	cAlsAux := "__" + aAlias[nFor]
	cFilAux := "__FILIAL" + aAlias[nFor]
    
	cQryInt := StrTran(cQryInt, cAlsAux , RetSqlName(aAlias[nFor]) )
	cQryInt := StrTran(cQryInt, cFilAux, ValToSQL(xFilial(aAlias[nFor])))
    
Next nFor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitui os parametros conforme os valores do array  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to nLenParm
    
	cParmAux := "__PARAM" + StrZero(nFor,2)
	cQryInt := StrTran(cQryInt, cParmAux , ValToSQL(aParams[nFor]))
    
Next nFor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitui os valores de parametros na query  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to nLenSbPr
    
	cParmAux := "__MV" + StrZero(nFor,2)
	cContMv := ValToSQL(SuperGetMv(aSubPar[nFor],,""))
	cQryInt := StrTran(cQryInt, cParmAux , cContMv)
    
Next nFor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ocorreu erro na montagem da query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgProc) .OR. Empty(cQryInt)

	cMsgProc := STR0020 + CRLF + cMsgProc		//"Problema configuração da Query: "
	cQryInt := ""
	lRet := .F.

ElseIf At("__", cQryInt) > 0 

	cMsgProc := STR0021			//	"Problema de MacroSubstituicao na Query!"
	lRet := .F.

EndIf

RestArea(aArea)
        	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742GMF3
Rotina para gravacao da tabela intermediaria MF3

@param cWSName		Nome do WS		
@param cOrdem		Ordem de execucao
@param cMetodo		Metodo do WS
@param cAlsPai		Alias principal
@param cIndice		Indice do alias
@param cKeyInt		Chave do alias principal
@param cMsgProc		Mensagem caso ocorra erro
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742GMF3(	cWSName	,	cOrdem		,cMetodo	,	cAlsPai		,;
					cIndice	,	cKeyInt		,cMsgProc	,	cIntegracao ,;
					dDtMF3 , cTienda	) 


Local aArea		:= GetArea()
Local cSeqMF3	:= ""	 
Local lRet		:= .T.

Default cIntegracao	:= "A"			// Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID 
Default dDtMF3		:= dDataBase   
Default cTienda 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem numero sequencial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeqMF3 := GetSx8Num("MF3","MF3_ECSEQ")
ConfirmSX8()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento contra erro chave sequencial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MF3->( DbSetOrder(1) ) //MF3_FILIAL+MF3_ECSEQ
If  MF3->( DbSeek(xFilial("MF3")+cSeqMF3) )
	cMsgProc := "LOJA742: LJ742Proc: " + STR0019 		//"Problema na Numeracao Sequencial do arquivo MF3! Favor verificar!"
	ConOut(cMsgProc)
	lRet	:= .F.
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava registro na intermediaria ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MF3->( RecLock("MF3", .T.) )

	MF3->MF3_FILIAL := FWxFilial("MF3")
	
	IF cIntegracao == "A"	 
		MF3->MF3_ECFLAG := "X"
	Else
		MF3->MF3_ECFLAG := "1"	//0=Inativo; 1=Ativo; 2=Erro; 3=Finalizado
	EndIf
	
	MF3->MF3_STFLAG := cIntegracao
	MF3->MF3_ECSEQ  := cSeqMF3
	MF3->MF3_ECWS   := cWSName
	MF3->MF3_ECORD  := cOrdem
	MF3->MF3_ECMETO := cMetodo
	MF3->MF3_ECALIA := cAlsPai
	MF3->MF3_ECIND  := cIndice
	MF3->MF3_ECCCHV := Iif(!Empty(cAlsPai),(cAlsPai)->( IndexKey() ),"")
	MF3->MF3_ECVCHV := cKeyInt
	MF3->MF3_ECDATA := dDtMF3
	MF3->MF3_ECHORA := Time()
	MF3->MF3_LOJA	:= cTienda

	MF3->( MsUnLock() )
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742ErrLog
Gravacao do log de erro da exportacao.

@param lInterm	Se utiliza a tabela intermediaria.
@param cWSName	WebService para a exportacao        
@param cOrdem	Codigo da Ordem de execucao dos metodos  
@param cChave	Chave do alias principal do processo.    
@param cMetodo	Metodo para a exportacao                
@param cJbName	Nome do job que esta executando a rotina 
@param cMsgProc	Mensagem de erro no processo.          
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742ErrLog(	lInterm		, cWSName	, 	cOrdem		, 	cChave		,;
						cMetodo		, cJbName	,	aRecMF3		,	cMsgProc	,;
						cIntegracao, cStrXML 	) 


Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cSeqLog		:= ""				// Cod. sequencial da tabela de Log
Local cKeyLog		:= ""				// Chave para buscar o log de erro
Local lNewReg		:= .T.				// Informa se deve incluir um novo registro
Local nRECMF3		:= MF3->(Recno())	// Armazena o Recno da MF3
Local nFor			:= 0				// Contador do For

Default lInterm		:= .F.
Default cWSName		:= ""
Default cOrdem		:= ""
Default cChave		:= ""
Default cMetodo		:= ""
Default cJbName		:= ""
Default aRecMF3		:= {nRECMF3}
Default cMsgProc	:= ""
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID   
Default cStrXML		:= ""

Begin Sequence
          
	DbSelectArea("MF4")
	MF4->( DbSetOrder(6) ) //MF4_FILIAL+MF4_STFLAG+MF4_ECWS+MF4_ECORD+MF4_ECCHAV

	cKeyLog := FWxFilial("MF4")+cIntegracao+PadR(cWSName,Len(MF4_ECWS))+cOrdem+cChave

	ConOut("LOJA742: ANTES SEEK ORDER 6 LJ742ErrLog - LINHA 1084- Hora: " + Time())	//"DEPOIS REMOVER CONOUT	
	If MF4->( dbSeek(cKeyLog) )
		Conout("...","LOJA742: LJ742ErrLog: " + STR0022,cMsgProc,"...")	//"Log encontrado e não gerado novamente na MF4..."
		lNewReg   := .F.
	EndIf
	ConOut("LOJA742: DEPOIS SEEK ORDER 6 LJ742ErrLog - LINHA 1089- Hora: " + Time())	//"DEPOIS REMOVER CONOUT	
	
	MF4->( DbSetOrder(3) ) //MF4_FILIAL+MF4_ECSEQ

	Conout("...",cMsgProc,"...")
        	       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica utiliza intermediaria e qual a sequencia ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInterm .AND. !Empty(MF3->MF3_ECERRO)
	
		ConOut("LOJA742: ANTES SEEK ORDER 3 LJ742ErrLog - LINHA 1100- Hora: " + Time())	//"DEPOIS REMOVER CONOUT	
		If  MF4->( DbSeek(xFilial("MF4")+MF3->MF3_ECERRO) .And. (MF4_STFLAG != "F") )
			cSeqLog := MF4->MF4_ECSEQ
			lNewReg   := .F.
		EndIf
		ConOut("LOJA742: DEPOIS SEEK ORDER 3 LJ742ErrLog - LINHA 1105- Hora: " + Time())	//"DEPOIS REMOVER CONOUT	
	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o numero sequencial do log ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cSeqLog)	    
		cSeqLog := GetSx8Num("MF4","MF4_ECSEQ")
		ConfirmSX8()
	EndIf	
    
    If AllTrim(cOrdem) <> "24"
    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o registro de log ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("MF4")      
	
		ConOut("LOJA742: ANTES RECLOCK MF4 LJ742ErrLog - LINHA 1125- Hora: " + Time())	//"DEPOIS REMOVER CONOUT			
		RecLock("MF4", lNewReg)
		
		MF4->MF4_STFLAG := cIntegracao
		MF4->MF4_ECFLAG := "1"	// 0=Inativo ; 1=Ativo ; 2=Erro
		MF4->MF4_ECSEQ  := cSeqLog
		MF4->MF4_ECWS   := cWSName
		MF4->MF4_ECORD  := cOrdem
		MF4->MF4_ECCHAV := cChave
		MF4->MF4_ECMETO := cMetodo            
	
		If lInterm
			MF4->MF4_ECREFE := MF3->MF3_ECSEQ
		EndIf	
	
		MF4->MF4_ECMENS := cMsgProc  
		MF4->MF4_ECJOB  := cJbName
		MF4->MF4_ECDATA := Date()
		MF4->MF4_ECHORA := Time()
		
		MF4->( MsUnLock() )

		ConOut("LOJA742: DEPOIS RECLOCK MF4 LJ742ErrLog - LINHA 1147 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT				
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza registro na intermediaria. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInterm
			ConOut("LOJA742: ANTES RECLOCK MF3 LJ742ErrLog - LINHA 1155 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT			 
			RecLock("MF3",.F.)

			If cIntegracao == "A"
				MF3->MF3_STFLAG := "E" //ERRO
			Else
				MF3->MF3_STFLAG := cIntegracao
				MF3->MF3_ECFLAG := "2"  //0=Inativo; 1=Ativo; 2=Erro; 3=Finalizado
			EndIf

			MF3->MF3_ECRET  := cMsgProc  
			MF3->MF3_ECJOB  := cJbName
			MF3->MF3_ECDTE  := Date()
			MF3->MF3_ECHRE  := Time()
			MF3->MF3_ECERRO := cSeqLog
			MF3->MF3_ECXML 	:= AllTrim(cStrXML)
	
			MF3->( MsUnLock())
			ConOut("LOJA742: DEPOIS RECLOCK MF4 LJ742ErrLog - LINHA 1173 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT			
	EndIf	

End Sequence

RestArea(aArea)
        	
Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Int
Leitura da tabela MF3 e envio dos registros para o Bridge

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Int(	lJob	, cEmpJob	, cFilJob	, cJobName , cIntegracao,nTimes )
Local aEmps		:= {}				// Array com as empresas para o processamento
Local aRecMF3	:= {}				// Array com os Recnos da MF3
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local cQry		:= ""				// Query para filtro dos dados na tabela MF3
Local cAls		:= GetNextAlias()	// Alias da query
Local lOk		:= .T.				// Informa se o processamento esta OK
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para o processamento
Local nRecMF3	:= 0				// Informa o recno da tabela MF3
Local cKeyAls	:= ""				// Chave para while do WS Generico
Local nQtdReg	:= 0				// Indica a quantidade de registros
Local aRecAux	:= {}				// Array auxiliar para processamento
Local nCount	:= 0				// Contador do For
Local nFor2		:= 0				// Contador do For
Local lPrdSim	:= .F.				// Informa se eh integracao de prod. similiares - Synthesis
Local lListPrc	:= .F.				// Informa se eh integracao de Lista de Preco - Synthesis
Local lImpPrd	:= .F.				// Informa se eh integracao de Imposto de Produto - Synthesis
Local cOrdUser	:= "14"				// Informa a ordem da integração de usuario
Local cLstAtu	:= ""				// Informa o cod. da lista de preco

Default lJob		:= .F.
Default cEmpJob		:= "99"
Default cFilJob		:= "01"
Default cJobName	:= "JOB01"
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID 
Default nTimes	:=	0

//Aguarda para evitar erro de __CInternet
Sleep(5000)

If Empty(cIntegracao)
	cIntegracao := "A" //Integracao padrao "A" = Ecommerce
EndIf

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais que devem ser processadas.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LJ742Emps("LOJA742"	, cEmpJob , cFilJob, @nEmpProc, @aEmps	, cIntegracao 	)
	lOK := .F.

Else
	ConOut("LOJA742: LJ742Int: " + STR0001 + STR0023 + STR0003 + cJobName + " - Hora: " + Time())		//"Iniciando processamento de Exportacao!"#"Lendo a intermediária e enviando os dados!"#"Job: "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa cada uma das empresas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to nEmpProc

		cEmpNow	:= aEmps[nFor][1]
		cFilNow	:= aEmps[nFor][2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o ambiente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lJob
			
			RpcClearEnv()			
			
			ConOut("LOJA742: LJ742Int: " + STR0004 + cEmpNow + "/" + cFilNow + " - Hora: " + Time())		//"Iniciando Empresa/Filial: "

			RpcSetType( 3 )

			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJ" )

			If !lOk
				ConOut("LOJA742: LJ742Int:" + STR0006 + STR0005)	//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
				Exit
			EndIf 	
		
		ElseIf (nFor > 1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso nao seja Job nao permite processar 	³
			//³ mais de uma vez na mesma empresa e filial.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Exit

		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a integracao Synthesis esta ativa ³
		//³ Parametro MV_LJSYNT 0=Inativo/2=Ativo         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SuperGetMV("MV_LJSYNT",,"1") == "0")  .AND. (cIntegracao $ "A1" )
			ConOut("LOJA742: LJ742Int:" + STR0007 + STR0003 + cJobName) 	//"Execução interrompida pelo parâmetro MV_LJSYNT!"#"Job: "
			Exit                                    
	    EndIf 		
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para filtrar dados da MF3 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry := " SELECT "
		cQry += " 	R_E_C_N_O_ as RECNOMF3 "
		cQry += " FROM " + RetSQLName("MF3") + " MF3 "
		cQry += " WHERE "
		cQry += " 		MF3.MF3_FILIAL = '" + FwXFilial("MF3") +"' "

		If cIntegracao == "A"
			cQry += " 	AND MF3.MF3_STFLAG = " + ValToSQL(DEF_STFLAG) + " "
			cQry += " 	AND MF3.MF3_ECFLAG = 'X' 	"         
			cQry += " 	AND MF3.MF3_LOJA = '" + cFilJob +"'  	"   // Tienda a ser processada  			
		Else
			cQry += " 	AND MF3.MF3_STFLAG = '" + cIntegracao + "'	"
			cQry += " 	AND MF3.MF3_ECFLAG = '1' 	" 	//0=Inativo; 1=Ativo; 2=Erro; 3=Finalizado
		EndIf

		cQry += " 	AND MF3.MF3_ECORD <> '" + cOrdUser + "'	"
		cQry += " 	AND MF3.D_E_L_E_T_ <> '*'  "
		cQry += " ORDER BY MF3.MF3_ECWS, MF3.MF3_ECMETO, MF3.MF3_ECORD, MF3.MF3_ECALIA "
		
		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
		While (cAls)->( !EOF() ) 
			
			nRecMF3 := (cAls)->RECNOMF3
			
			DbSelectArea("MF3")
			MF3->( dbGoTo(nRecMF3) )
			
			cKeyAls := AllTrim(MF3->MF3_ECWS) + AllTrim(MF3->MF3_ECMETO) + AllTrim(MF3->MF3_ECALIA) + AllTrim(MF3->MF3_ECORD)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamentos especificos para integracao de produtos similares - Synthesis ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lPrdSim := AllTrim(MF3->MF3_ECWS) == "WSBRIDGE" .AND. MF3->MF3_ECALIA == "ACV|ACU" .AND. MF3->MF3_ECORD == DEF_PRD_SIM
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamentos especificos para integracao de lista de preco - Synthesis 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lListPrc := AllTrim(MF3->MF3_ECWS) == "WSBRIDGE" .AND. MF3->MF3_ECALIA == "DA1" .AND. MF3->MF3_ECORD == DEF_LT_PRC
	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamentos especificos para integracao de Impostos de Produtos - Synthesis 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lImpPrd := AllTrim(MF3->MF3_ECWS) == "WSBRIDGE" .AND. MF3->MF3_ECALIA == "SB1" .AND. MF3->MF3_ECORD == DEF_IMP_PRD
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa o alias de uma unica vez - WS Generico ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While cKeyAls == ( AllTrim(MF3->MF3_ECWS) + AllTrim(MF3->MF3_ECMETO) + AllTrim(MF3->MF3_ECALIA) + AllTrim(MF3->MF3_ECORD) )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamentos especificos para integracao de lista de preco - Synthesis 	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lListPrc
				
					If !Empty(cLstAtu) .AND. ( cLstAtu <> Lj742GtLst() )
						Exit
					Else
						cLstAtu := Lj742GtLst() 
					EndIf
					
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adiciona no array o recno para processamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aADD(aRecMF3, MF3->( RECNO() ) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no proximo registro da MF3 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				(cAls)->( dbSkip() )
				nRecMF3 := (cAls)->RECNOMF3
				DbSelectArea("MF3")
				MF3->( dbGoTo(nRecMF3) )

			End		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamentos especificos para integracao de produtos similares - Synthesis ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPrdSim 

				nQtdReg := Len(aRecMF3)-1 
				
				For nFor2 := 1 to Len(aRecMF3) 
				    
					If nQtdReg == 0
						nQtdReg++
					EndIf
					
					For nCount := 1 to nQtdReg
						Aadd(aRecAux,aRecMF3[nFor2])
					Next nCount  
					
					nQtdReg--
				
				Next nFor2
				
				aRecMF3 := {}
				aRecMF3 := aClone(aRecAux)
				aRecAux := {}		
			
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamentos especificos para integracao de Impostos de Produtos - Synthesis 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lImpPrd
				aRecAux := aClone(aRecMF3)
				Lj742ImpPrd(@aRecMF3)
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa os registros da tabela intermediaria ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aRecMF3) > 0
				LJ742Exec(cJobName,aRecMF3,cIntegracao,aRecAux,cFilJob,nTimes)
			EndIf	

			aRecMF3 := {}
			aRecAux	:= {}
			cLstAtu	:= ""
		End		
	
	Next nFor

	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA742: LJ742Int:" + STR0008 + "Fim Exportacao dados - Hora: " + Time())	//"Finalizando o processo!"
EndIf

Return lOk

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Exec
Processa o registro da tabela intermediaria

@param cJobName		Nome do Job
@param aRecMF3		Array com os recnos da MF3
@param aRecAux		Array com os recnos originais da MF3
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Exec(cJobName,aRecMF3,cIntegracao,aRecAux,cTienda,nTimes)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local bBkpErr      := {||}				// Realiza Bkp do ErrorBlock 
Local cMsgProc		:= ""				// Mensagem de erro no processamento
Local cCpoSeq		:= ""				// Identifica a sequencia do registro na intermediaria
Local cAlsName		:= ""				// Alias principal do processamento	
Local cKeyProc		:= 0				// Chave do alias principal
Local cWSName		:= ""				// Nome do WebService
Local cOrdem		:= ""				// Ordem de execucao do WS
Local cMetodo		:= ""				// Metodo executado do WebService
Local cVlKey		:= ""				// Valor da chave
Local lAchou		:= .F.				// Informa se encontrou o registro na tabela principal
Local lInterm		:= .T.				// Informa que esta executando na intermediaria
Local nIndice		:= 0				// Indice do alias principal      
Local cStrXML		:= ""
Local lRet			:=	.T.

Default cJobName	:= ""
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID
Default aRecMF3		:= {}
Default aRecAux		:= {} 
Default cTienda		:= cFilAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre tabela de configuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MF1")
MF1->(DbSetOrder(4)) //MF1_FILIAL+MF1_STFLAG+MF1_ECWS+MF1_ECORD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no primeiro registro da MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MF3")
MF3->( dbGoTo(aRecMF3[1]) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem dados do WS ³     	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWSName	:= MF3->MF3_ECWS
cOrdem	:= MF3->MF3_ECORD
cMetodo	:= MF3->MF3_ECMETO
cAlsName  := Alltrim(MF3->MF3_ECALIAS)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o WS esta cadastrado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !MF1->( DbSeek(FWxFilial("MF1") + cIntegracao	 + cWSName + cOrdem ) )
	cMsgProc := "LJ742Send: " + STR0024 + STR0025 + cWSName + " " + STR0026 + cMetodo		//"Configuração do WebService não encontrada no MF1!"#"WebService: "#" Método: "

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Troca campos para gravacao posterior.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCpoSeq	:= StrTran(Alltrim(MF1->MF1_ECDTEX),"DTEX","SEQ")
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o processamento do WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("LOJA742: ANTES CHAMADA LJ742Send L.1501 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT" Line " + ProcLine(0) +
	LJ742Send(	lInterm		, cWSName	, cMetodo	, cJobName		,;
				cAlsName	, cOrdem	,aRecMF3	,@cMsgProc		,;
				cIntegracao	, aRecAux, @cStrXML, cTienda)
	ConOut("LOJA742: DEPOIS CHAMADA LJ742Send L.1505 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
EndIf
	
If !Empty(cMsgProc)
	ConOut("LOJA742: ANTES LJ742ErrLog - LINHA 1509 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	LJ742ErrLog( 	lInterm		, cWSName	, cOrdem	, cAlsName+StrZero((cAlsName)->(Recno()),7) ,;
					cMetodo		, cJobName	, aRecMF3	, cMsgProc ,	cIntegracao, cStrXML	)      
	ConOut("LOJA742: DEPOIS LJ742ErrLog - LINHA 1512 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	If Len(aRecMF3) > 1 
		nTimes++
		If nTimes <=10 
			ConOut("LOJA742: INICIO CHAMADA RECURSIVA LJ742Int "+strzero(nTImes,2)+"- LINHA 1514 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	  		aRecMF3 := {}
			aRecAux	:= {}
			cLstAtu	:= ""
	  		LJ742Int(.F., cEmpAnt, cFilAnt,cJobName,,nTimes)        		
   		Else
			ConOut("LOJA742: RECURSIVidade abortada LJ742Int -  Hora: " + Time())	//"DEPOIS REMOVER CONOUT
   		Endif
   	EndIf					
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Send
Envia registro da intermediaria para o Bridge

@param lInterm	Se utiliza a tabela intermediaria
@param cWSName	WebService para a exportacao       
@param cMetodo	Metodo para a exportacao               
@param cJobName	Nome do job que esta executando a rotina
@param cAlsName	Chave do alias principal do processo.   
@param cOrdem	Codigo da Ordem de execucao dos metodos 
@param cMsgProc	Mensagem de erro no processo. 
@param aRecAux		Array com os recnos originais da MF3        

    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ742Send(	lInterm, cWSName, cMetodo, cJobName,cAlsName, ;
							cOrdem, aRecMF3 ,cMsgProc,cIntegracao,aRecAux, cStrXML, cTienda )

Local aEmps			:= {}		// Empresas para processamento                                  
Local aCfgIni       := {}
Local cArqCfg		:= ""		// Nome do arquivo de configuracao
Local lDelet		:= .T.		// Informa se eh exclusao
Local lIncAut		:= .F.		// Informa se eh alteracao/inclusao
Local lRet			:= .T.		// Retorno da funcao
Local oWS			:= Nil		// Objeto do WebService
Local cStrXML		:= ""
Local cUrl			:= ""
Local nX			:= 0
Local nFor3			:= 0

Default lInterm		:= .F.
Default cWSName		:= ""
Default cMetodo		:= ""
Default cJobName	:= ""
Default cAlsName	:= ""
Default cOrdem		:= ""
Default aRecMF3		:= {}
Default cMsgProc	:= ""
Default cIntegracao := "A"
Default aRecAux		:= {}  
Default cTienda 	:= cFilAnt

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o endereco do WS no arquivo SYNT_BRIDGE.ini ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqCfg := AllTrim(cWSName) + TERMWSDL

	If !LJ742Emps(	"LOJA742"	, cEmpAnt		, cFilAnt	,		, @aEmps	, cIntegracao, @aCfgIni  )	
		cMsgProc := "LOJA742 LJ742Send: " + STR0016		//"Problema na configuração do arquivo SYNT_BRIDGE.ini!"
		Break
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria e configura o objeto do WebSerice ³   
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aCfgIni)
					
		If Empty(aCfgIni[nX])
			Loop
		EndIf
				
	 	If SubStr(aCfgIni[nX],13,2) == cTienda    
   			nFor3 := At("=", aCfgIni[nX])
			cUrl := Alltrim(SubStr(aCfgIni[nX], nFor3+1))
			Exit	
		EndIf
	
	Next nX
	
	oWS := &(AllTrim(cWSName) + "():NEW()")
//  oWS:_Url := AllTrim(aEmps[1][3])  // PROTEGER CODIGO QUANDO INTEGRACAO SYNTHESIS
    oWS:_Url := AllTrim(cUrl)
    
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta parametros da funcao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If !lInterm
	
		If !LJ742MtPar(@oWS,cWSName,cMetodo,aRecMF3,@cMsgProc,cIntegracao)
			ConOut("LOJA742INT: BREAK - LINHA 1612 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT			
			Break
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o metodo do WebService ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Conout("LJ742Send L.1618 - Antes executar de enviar funcao LJ742Mtdo WS Hora:  " + Time() ) 		
		If  !LJ742Mtdo(	lInterm		, cWSName		,cOrdem				,cMetodo		,;
						cJobName	,MF1->MF1_ECCND1,MF1->MF1_ECRET1	,@oWS			,;
						@cMsgProc	,aRecMF3		,cIntegracao		,	aRecAux, cTienda		)
			ConOut("LOJA742INT: BREAK - LINHA 1622 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT	    	
	    	Break
		EndIf
		Conout("LJ742Send L.1625 - Depois executar de enviar funcao LJ742Mtdo WS Hora:  " + Time() ) //DEPOIS REMOVER ESTE CONOUT			
	Else
		For nX := 1 To Len(aRecMF3)
		
			If !LJ742MtPar(	@oWS,cWSName,cMetodo,{aRecMF3[nX]},@cMsgProc,cIntegracao,@cStrXML)
				ConOut("LOJA742INT: BREAK - LINHA 1630 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT				
				Break
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|Executa o metodo do WebService  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Conout("LJ742Send L.1637 - Antes executar de enviar funcao LJ742Mtdo WS Hora:  " + Time() + " RecMF3: "+AllToChar(aRecMF3[nX])) //DEPOIS REMOVER ESTE CONOUT		
			If  !LJ742Mtdo(		lInterm		, cWSName			, cOrdem				,cMetodo			,;
							 	cJobName	, MF1->MF1_ECCND1	, MF1->MF1_ECRET1		,@oWS				,;
							 	@cMsgProc	, {aRecMF3[nX]}		, cIntegracao			,aRecAux, cTienda		) 
				ConOut("LOJA742INT: BREAK - LINHA 1641 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT			    
			    Break
			EndIf        
			Conout("LJ742Send L.1644 - Depois executar de enviar funcao LJ742Mtdo WS Hora:  " + Time() + " RecMF3: "+AllToChar(aRecMF3[nX]) ) //DEPOIS REMOVER ESTE CONOUT		
		Next nX
	EndIf

End Sequence

lRet := Empty(cMsgProc)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742MtPar
Rotina para montagem da string XML e preenchimento dos parametros

@param oWS		Objeto configurado com o webservice/metodo        
@param cWSName 	WebService para a exportacao              
@param cMetodo	Metodo para a exportacao                      
@param aRecMF3	Array com os recnos da tabela MF3
@param cMsgProc	Mensagem de erro no processo.                             

@author Carlos.Gorgulho
@since 22/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742MtPar(oWS,cWSName,cMetodo,aRecMF3,cMsgProc,cIntegracao,cStrXML)

Local aArea	  		:= GetArea()			// Armazena ultima area utilizada
Local aAtrib		:= {}					// Array com os atributos do WS
Local aParam		:= {}					// Array com os parametros do WS
Local aSTRXML		:= {}					// Array com tags e listas que se repetem na String XML
Local bPreench		:= Nil					// CodeBlock para preenchimento
//Local cStrXML		:= ""					// String XML
Local nFor			:= 0					// Contador do For
Local lRet			:= .T.					// Retorno da funcao
Local lPrdSim  		:= .F.					// Informa se eh integracao de prod. similiares - Synthesis
Local cAlsName 		:= ""		 			// Nome do alias do registro de origem
Local cVlKey  		:= ""		  			// Chave para busca do registro de origem
Local nIndice		:= 0		   			// Indice do alias do registro de origem

Private cStrXML		:= ""					// String XML

Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamentos especificos para integracao de produtos similares - Synthesis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPrdSim := AllTrim(MF1->MF1_ECWS) == "WSBRIDGE" .AND. ( "ACV" $ MF1->MF1_ECALIA) .AND. MF1->MF1_ECORD == "13"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no primeiro registro da MF3 e do alias ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aRecMF3)

	dbSelectArea("MF3")
	MF3->( dbGoTo( aRecMF3[1] ) )
	
	cAlsName	:= Alltrim(MF3->MF3_ECALIAS)
	nIndice		:= Val(MF3->MF3_ECIND)
	cVlKey  	:= MF3->MF3_ECVCHV
	
	//Abertura do alias de origem
	dbSelectArea(cAlsName)
	(cAlsName)->( dbSetOrder(nIndice) )
	(cAlsName)->( dbSeek(cVlKey) )

EndIf

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com os parametros do WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LJ742Atrib(cWSName,cMetodo,@aAtrib,@cMsgProc,cIntegracao)
		ConOut("LOJA742INT: BREAK - LINHA 1718 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT		
		Break	
	EndIf
	
	aParam		:= aAtrib[1]
	aSTRXML		:= aAtrib[2]

	If (Len(aSTRXML) > 0) .AND. !LJ742XML(aSTRXML,aRecMF3,@cStrXML,@cMsgProc,lPrdSim)
		ConOut("LOJA742INT: BREAK - LINHA 1726 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT		
		Break	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche os parametros do WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	For nFor := 1 to Len(aParam)
	
		cTag	:= AllTrim(aParam[nFor][3])
		cValTag	:= AllTrim(aParam[nFor][4])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento no conteudo da Tag ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( At("@",cValTag) == 0 )
			cValTag   := If( Empty(cValTag) , cValTag, &(cValTag) )
			cValTag   := If( (cValTag == NIL) .OR. (ValType(cValTag) == "C") .AND. (cValTag == 'NIL'), "NIL", ValToSQL(cValTag))
			cValTag   := If( ValType(cValTag) == "C" .And. (cValTag == 'NIL'), "NIL", cValTag)
			cValTag   := StrTran(StrTran(cValTag,CHR(13),""),CHR(10),"")
			LJDELESP(@cValTag) 
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Informa que deve ser utilizada variavel/funcao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cValTag := SubStr(cValTag,2,Len(cValTag))
			LJDELESP(@cValTag) 	
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta CodeBlock para preenchimento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		bPreenc := &("{|| oWS:" + cTag + " := " + cValTag + "}")
		EVal(bPreenc)
		
	Next nFor
	
End Sequence

lRet := Empty(cMsgProc)

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Atrib
Prepara o objeto do webservice com os atributos de entrada do metodo. 

@param oWS		Objeto que ira processar o webservice/metodo
@param cWSName	WebService para a exportacao            
@param cMetodo	Metodo para a exportacao                    
@param aAtrib	Parametros de entrada do webservice/metodo
@param cMsgProc	Mensagem de erro no processo.             
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Atrib(cWSName,cMetodo,aAtrib,cMsgProc,cIntegracao)

Local aArea	   		:= GetArea()		// Armazena ultima area utilizada
Local aParam		:= {}				// Array com os parametros do WS
Local aVlrStr		:= {}				// Valores da String XML
Local aStrXML		:= {}				// Array com tags da String XML
Local bCondProc		:= {||}				// CodBlock executar a condicao
Local cKeyMF2  		:= ""				// Chave para obter o de/para na MF2
Local cCondProc		:= ""				// Condicao para processamento da tag
Local cMascGrd		:= ""				// Mascara da grade de produtos
Local cZrLin		:= ""				// Codigo zerado no tamanho da linha da grade
Local cZrCol		:= ""				// Codigo zerado no tamanho da coluna da grade
Local cTpStr		:= ""				// Tipo dentro da string XML
Local lRet			:= .T.				// Variavel de retorno da funcao
Local lStrXML		:= .F.				// Informa se pertence a string xml
Local nGrdRaiz		:= 0				// Tamanho do cod. raiz da grade
Local nGrdLin		:= 0				// Tamanho do codigo da Linha da Grade
Local nGrdCol		:= 0				// Tamanho do codigo da Coluna da Grade
Local nGrdLC		:= 0				// Tamanho somado do codigo da Linha e da Coluna da Grade
Local nPosWSM		:= 0				// Posicao do WS+Metodo no array de atributos

Local nFilho		:= 0
Local nNod1         := 0
Local nNod2         := 0
Local nNod3         := 0
Local nNod4         := 0
Local nNod5         := 0
Local nNod6         := 0
Local nNod7         := 0
Local nNod8         := 0
Local nNod9         := 0
Local nNod10        := 0
Local nNod11        := 0
Local cQry	:=	""
Local nPos	:=	0
Default cWSName		:= ""
Default cMetodo		:= ""
Default aAtrib		:= {}
Default cMsgProc	:= ""
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem os valores da grade de produtos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMascGrd	:= GetMv("MV_MASCGRD")
nGrdRaiz	:= Val(Substr(cMascGrd,1,2))
nGrdLin		:= Val(Substr(cMascGrd,4,2))
nGrdCol		:= Val(Substr(cMascGrd,7,2))
nGrdLC   	:= (nGrdLin + nGrdCol)
cZrLin		:= Replicate("0",nGrdLin)
cZrCol		:= Replicate("0",nGrdCol)

nPosWSM		:= Ascan(aAtrib, {|x| (x[1] == Alltrim(cWSName)) .And. (x[2] == Alltrim(cMetodo))})

Begin Sequence

	If nPosWSM <= 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca a relacao de de/para na tabela MF2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("MF2")   
		MF2->( dbSetOrder(2) ) //MF2_FILIAL+MF2_ECWS+MF2_ECMETO+MF2_STFLAG+MF2_ECSEQ
		cQry	:=	"Select R_E_C_N_O_ as RECNO FROM MF2010 WHERE D_E_L_E_T_ =' ' AND MF2_FILIAL = '"+FWxFilial("MF2")+"' "
		cQry	+=	" AND MF2_ECWS = '"+cWSName+"' "
		cQry	+=	" AND MF2_ECMETO = '"+cMETODO+"' "
		cQry	+=	" AND MF2_STFLAG = '"+cIntegracao+"' "
		cQry	+=	" ORDER BY "+SqlOrder(MF2->(INDEXKEY()))
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), 'MF2TMP', .F., .T. )

		While !MF2TMP->(EOF())
			MF2->(DbGoTO(MF2TMP->RECNO))
			//Cachear e depois pesquisar os valores do MF2_ECCOND em um array ordenado
			//A leitura de MEMOS é perto de 4 vezes mais lenta que uma leitura normal.
			If Len(aRecsMF2) == 0
				cCondProc := AllTrim(MF2->MF2_ECCOND)
				aadd(aRecsMF2,{MF2TMP->RECNO, cCondProc})
			ElseIf (nPos	:=	MyAscan(MF2TMP->RECNO) ) == 0
				cCondProc := AllTrim(MF2->MF2_ECCOND)
				aadd(aRecsMF2,{MF2TMP->RECNO, cCondProc})
				If aRecsMF2[Len(aRecsMF2),1] <aRecsMF2[Len(aRecsMF2)-1,1]
					aSort(aRecsMF2,,,{|x,y| x[1]<y[1]}) 
				Endif
			Else
				cCondProc	:=	aRecsMF2[nPos,2]	
			Endif	
    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Substiruicao das variaveis dentro das condicoes na MF2 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cCondProc) .AND. ( ("zGRDTAM" $ cCondProc) .Or. ("zZEROS" $ cCondProc) ) 
		    
		        cCondProc := StrTran(cCondProc, "zGRDTAMRAIZ", ValToSQL(nGrdRaiz)  )
				cCondProc := StrTran(cCondProc, "zGRDTAMLC"  , ValToSQL(nGrdLC)		)
				cCondProc := StrTran(cCondProc, "zGRDTAMLIN" , ValToSQL(nGrdLin) 	)
				cCondProc := StrTran(cCondProc, "zGRDTAMCOL" , ValToSQL(nGrdCol)	)
				cCondProc := StrTran(cCondProc, "zZEROSLIN"  , cZrLin				)
				cCondProc := StrTran(cCondProc, "zZEROSCOL"  , cZrCol				)

			EndIf

    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se atende a condicao de processamento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			bCondProc := &( "{|| " + cCondProc + "}" )
		
			If (MF2->MF2_STFLAG == cIntegracao) .AND. ( Empty(cCondProc).OR.(Eval(bCondProc)) )

				lStrXML	:= ( MF2->MF2_STRXML == "1" )
				cTpStr	:= AllTrim(MF2->MF2_TPSTR)
				
				If !lStrXML

		    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Parametro normal do WS ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aADD( aParam, { lStrXML ,AllTrim(MF2->MF2_TPSTR),AllTrim(MF2->MF2_ECTAG),AllTrim(MF2->MF2_ECVAL),AllTrim(MF2->MF2_ECOBS)} )

				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ String XML  									   	³
					//³ Monta array utilizando o conceito de arvore 	  	³
					//³ [1] - Tipo da TAG 								   	³
					//³ [2] - Nome da TAG 								   	³
					//³ [3] - Conteudo da TAG 							   	³
					//³ [4] - Obs. da TAG 								   	³
					//³ [5] - Array com TAGs filhas 					   	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					aVlrStr := { AllTrim(MF2->MF2_TPSTR),AllTrim(MF2->MF2_ECTAG),AllTrim(MF2->MF2_ECVAL),AllTrim(MF2->MF2_ECOBS),{},MF2->MF2_LPMF3 } 
					
					If cTpStr == "1"	//TAG Normal
					
						If nFilho == 1
							Aadd(aStrXML[nNod1][5],aVlrStr )
						ElseIf nFilho == 2
							Aadd(aStrXML[nNod1][5][nNod2][5],aVlrStr )
						ElseIf nFilho == 3
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5],aVlrStr )
						ElseIf nFilho == 4
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5],aVlrStr )
						ElseIf nFilho == 5
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5],aVlrStr )
						ElseIf nFilho == 6
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5],aVlrStr )
						ElseIf nFilho == 7
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5],aVlrStr )
						ElseIf nFilho == 8
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5],aVlrStr )
						ElseIf nFilho == 9
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5],aVlrStr )
						ElseIf nFilho == 10
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5][nNod10][5],aVlrStr )
						ElseIf nFilho == 11
							Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5][nNod10][5][nNod11][5],aVlrStr )
						EndIf
						
					ElseIf cTpStr == "2"
					
						Aadd(aStrXML,aVlrStr )
						nFilho := 1
						nNod1	:= Len(aStrXML)	

					ElseIf cTpStr == "3"
					
						Aadd(aStrXML[nNod1][5],aVlrStr )
						nFilho := 2
						nNod2	:= Len(aStrXML[nNod1][5])	
					
					ElseIf cTpStr == "4"
					
						Aadd(aStrXML[nNod1][5][nNod2][5],aVlrStr )
						nFilho := 3
						nNod3	:= Len(aStrXML[nNod1][5][nNod2][5])	
					
					ElseIf cTpStr == "5"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5],aVlrStr )
						nFilho := 4
						nNod4	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5])	
					
					ElseIf cTpStr == "6"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5],aVlrStr )
						nFilho := 5
						nNod5	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5])	
					
					ElseIf cTpStr == "7"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5],aVlrStr )
						nFilho := 6
						nNod6	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5])	
					
					ElseIf cTpStr == "8"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5],aVlrStr )
						nFilho := 7
						nNod7	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5])	
					
					ElseIf cTpStr == "9"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5],aVlrStr )
						nFilho := 8
						nNod8	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5])	

					ElseIf cTpStr == "10"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5],aVlrStr )
						nFilho := 9
						nNod9	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5])	
                    
					ElseIf cTpStr == "11"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5],aVlrStr )
						nFilho := 10
						nNod10	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5])	
                    
					ElseIf cTpStr == "12"
					
						Aadd(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5][nNod10][5],aVlrStr )
						nFilho := 11
						nNod11	:= Len(aStrXML[nNod1][5][nNod2][5][nNod3][5][nNod4][5][nNod5][5][nNod6][5][nNod7][5][nNod8][5][nNod9][5][nNod10][5])	
                    
					EndIf

				EndIf
				
			EndIf
			
			MF2TMP->( DbSkip() )
		End	
		
		DbSelectArea('MF2TMP')
		dBcLOSEaREA()
	
	EndIf
	
	If ( Len(aParam) == 0 ) .OR. ( Len(aStrXML) == 0 .AND. cIntegracao == "A")
		cMsgProc := STR0032		//"Entradas do webservice não encontradas!"
		ConOut("LOJA742INT: BREAK - LINHA 2010 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT		
		Break
	Else

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona arrays no array de atributos  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aADD( aAtrib, aClone(aParam) )
		aADD( aAtrib, aClone(aStrXML) )

	EndIf
	            
End Sequence

If !Empty(cMsgProc)
	cMsgProc := STR0033 + CRLF + cMsgProc		//"Problema nas entradas do webservice:"
	lRet := .F.
EndIf

RestArea(aArea)
        	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Fil
Funcao para obter ou nao a filial conforme parametrizacao.

@author Carlos.Gorgulho
@since 14/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Fil()

Local cFilAtu := ""			// Filial utilizada para processamento	

If ( SuperGetMV("MV_LJECOMF",,"1") != "1" )
    cFilAtu := ""
Else
	cFilAtu := Alltrim( FWxFilial(Alias() ) )
EndIf

Return cFilAtu    

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Mtdo
Executa o metodo do webservice. 

@param lInterm 	Se utiliza a tabela intermediaria.      
@param cWSName 	WebService para a exportacao              
@param cOrdem	Codigo da Ordem de execucao dos metodos        
@param cMetodo	Metodo para a exportacao                      
@param cJobName	Nome do job que esta executando a rotina       
@param cMtdCond	Condicao que verifica o retorno do metodo 
@param cMtdRet	Dados do Retorno do metodo.                
@param oWS		Objeto configurado com o webservice/metodo        
@param cMsgProc	Mensagem de erro do processo, ira gerar Log. 
@param aRecMF3		Array com os recnos da MF3
@param aRecAux		Array com os recnos originais da MF3

@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Mtdo(lInterm,cWSName,cOrdem,cMetodo,cJobName,cMtdCond,cMtdRet,oWS,cMsgProc,aRecMF3,cIntegracao,aRecAux,cTienda) //cTienda para tratamento multitienda

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local bMetodo		:= {||}				// ExecBlock do webservice e metodo.
Local bRetCond		:= {||}				// ExecBlock da condicao de retorno do WS
Local bRetorno		:= {||}				// ExecBlock para obter o retorno do WS
Local cRetWS		:= ""				// Retorno do WS
Local lRet			:= .T.				// Retorno da funcao
Local nFor			:= 0				// Contador do For
Local nRECMF3		:= MF3->(Recno())	// Armazena recno da tabela MF3
Local aRecInt		:= {}				// Array com os recnos da intermediaria

Default lInterm		:= .F.
Default cWSName		:= ""
Default cOrdem		:= ""
Default cMetodo		:= ""
Default cJobName	:= ""
Default cMtdCond   := ""
Default cMtdRet    := ""
Default oWS			:= Nil
Default cMsgProc	:= ""
Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID
Default aRecMF3		:= {}
Default aRecAux		:= {} 
Default cTienda		:= ""  // variavel para controle multi-tienda 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta CodeBlock do WS e Metodo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Conout("LJ742Mtdo L.2104 - Ordem: " + cOrdem ) //DEPOIS REMOVER ESTE CONOUT
Conout("LJ742Mtdo L.2105 - Nome JOB: " + cJobName ) //DEPOIS REMOVER ESTE CONOUT
Conout("LJ742Mtdo L.2106 - Tamanho aRecMF3: " + AllToChar(Len(aRecMF3)) ) //DEPOIS REMOVER ESTE CONOUT
Conout("LJ742Mtdo L.2107 - Antes executar Metodo WS Hora:  " + Time() ) //DEPOIS REMOVER ESTE CONOUT
bMetodo := &("{|| oWS:" + AllTrim(cMetodo) + "() }")
Conout("LJ742Mtdo L.2109 - Depois executar Metodo WS Hora:  " + Time() ) //DEPOIS REMOVER ESTE CONOUT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retira os espacos da variavel  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWSName 	:= AllTrim(cWSName)
cMetodo     := AllTrim(cMetodo)
/*
If cIntegracao == "A"
	LJ742SvXML( cWSName , cMetodo , oWs, cOrdem )
EndIf	
*/
Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !Eval(bMetodo) 
		
		If !Empty(GetWSCError())			
			cMsgProc := "LJ742Mtdo: " + STR0039 + " " + cTienda + ". " + STR0040
			Conout("Hora: "+ Time() +" LJ742Mtdo: " +cMsgProc)
		EndIf 

		If !Empty(GetWSCError(3)) 
			If !Empty(cMsgProc)
				cMsgProc += "LJ742Mtdo: " + STR0039 + cTienda + ". " + STR0041		
			Else
				cMsgProc := "LJ742Mtdo: " + STR0039 + cTienda + ". " + STR0041
			EndIf
			cMsgProc += SubStr( GetWSCError(3), At(":", GetWSCError(3) ) + 1 )
            Conout("Hora: "+ Time() +" LJ742Mtdo: " +cMsgProc)
		EndIf

		ConOut("LOJA742INT: BREAK - LINHA 2142 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT		
		Break


	EndIf   
	                                                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a condicao do retorno ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cMtdCond)
	
		Conout("LJ742Mtdo L.2153 - ANTES RETORNO WS: " + Time() ) //DEPOIS REMOVER ESTE CONOUT		
		
		bRetCond := &("{|| " + AllTrim(cMtdCond) + " }")
	                                                                                                            
		Conout("LJ742Mtdo L.2157 - DEPOIS RETORNO WS: " + Time() ) //DEPOIS REMOVER ESTE CONOUT		
			    
		If !Eval(bRetCond)
			
			If Empty(cMsgProc)
				cMsgProc := Eval(& ("{|| oWS:oWS"+cMetodo+"Result:cDescricao }") )   				
				Conout(Eval(& ("{|| oWS:oWS"+cMetodo+"Result:cDescricao }") ) ) //DEPOIS REMOVER ESTE CONOUT		
			EndIf                                                                                   
			
			ConOut("LOJA742INT: BREAK - LINHA 2166 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
			Break

		EndIf

	EndIf     	
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria array e monta retorno do WebService ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetorno := &("{'" + StrTran(StrTran(Alltrim(cMtdRet),chr(10),""),chr(13),"','") + "'}")

	Conout("Hora: "+ Time() +" LJ742Mtdo L.2178 - Tamanho aRetorno: " + AllToChar(Len(aRetorno)) ) //DEPOIS REMOVER ESTE CONOUT
	
	For nFor := 1 to Len(aRetorno)
	
		If Empty(aRetorno[nFor])
			Loop
		EndIf    
	
		bRetorno := &( "{|| " + aRetorno[nFor] + " }" )
	    
		cRetWS += Eval(bRetorno) + CRLF

	Next nFor
	
	If lInterm .AND. !Empty(cMsgProc)
		ConOut("LOJA742INT: BREAK - LINHA 2193 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
		Break
//		lRet := .F.
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza o processo. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(MF1->MF1_ECFUNC)
		bExecutar := &("{|| " + AllTrim(MF1->MF1_ECFUNC) + " }")
		Eval( bExecutar )
	EndIf

	If !Empty(cMsgProc)
		ConOut("LOJA742INT: BREAK - LINHA 2207 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
		Break
//		lRet := .F.
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o registro na intermediaria  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lInterm
    
    	aRecInt := Iif(!Empty(aRecAux),aClone(aRecAux),aClone(aRecMF3))
		 Conout("Hora: "+ Time() +" LJ742Mtdo L.2218 - Tamanho aRecInt: " + AllToChar(Len(aRecInt)) ) //DEPOIS REMOVER ESTE CONOUT
    
    	For nFor := 1 to Len(aRecInt)
    	
    		DbSelectArea("MF3")   
			MF3->( dbGoTo(aRecInt[nFor]) )
			
			RecLock("MF3",.F.)
			 Conout("Hora: "+ Time() +" LJ742Mtdo L.2226 - Atualizando Registro MF3: " + AllToChar(MF3->MF3_ECVCHV) + "ECODR: "+MF3->MF3_ECORD ) //DEPOIS REMOVER ESTE CONOUT
				If cIntegracao == "A" 
					MF3->MF3_STFLAG := 'X' //FINALIZADO
				Else
					MF3->MF3_ECFLAG := '3' //0=Inativo; 1=Ativo; 2=Erro; 3=Finalizado
				EndIf

				MF3->MF3_ECDTE  := Date()
				MF3->MF3_ECHRE  := Time()
				MF3->MF3_ECJOB  := cJobName
				MF3->MF3_ECRET  := cRetWS    
				MF3->MF3_ECXML	:= AllTrim(oWS:cRequest)
	
			MF3->( MsUnLock() )
			
		Next nFor
	
	EndIf	
	
End Sequence
                                                           
If  !Empty(cMsgProc)
	cMsgProc := STR0034 + cWSName + "/" + cMetodo + CRLF + cMsgProc		//"Problema na execução do Webservice/Metodo: "
	lRet := .F.
EndIf

RestArea(aArea)
        	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742DePr
Rotina para realizar o de-para da integracao

@param cTipo	Tipo do De-Para
@param cProth	Cod. do Protheus
@param cOrig	Cod. da Origem

@author Carlos.Gorgulho
@since 28/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742DePr(cTipo,cProth,cOrig)

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local cRet		:= ""				// Variavel de retorno
Local nIndex	:= 0				// Indice de ordenacao

Default cTipo 	:= ""
Default cProth	:= ""
Default cOrig	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define indice conforme parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIndex := Iif( !Empty(cOrig),1,2)

cTipo := Pad(cTipo,TamSX3("MGA_TIPO")[1])

dbSelectArea("MGA")
MGA->( dbSetOrder(nIndex) )			//MGA_FILIAL+MGA_TIPO+MGA_ORIG # MGA_FILIAL+MGA_TIPO+MGA_PROTHE#
If MGA->( dbSeek( FWXFilial("MGA") + cTipo ) )

	While MGA->( !EOF() ) .AND. ( MGA->MGA_FILIAL == FwxFilial("MGA") ) .AND. ( MGA->MGA_TIPO == cTipo )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o de-para com base nos parametros informados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cOrig) .AND. ( cOrig $ MGA->MGA_ORIGEM )
					
  			cRet := AllTrim(MGA->MGA_PROTHE )	    				
  			Exit
		
		ElseIf !Empty(cProth) .AND. ( cProth $ MGA->MGA_PROTHE )
	
			cRet := AllTrim(MGA->MGA_ORIGEM )	    				
			Exit
		
		EndIf

		MGA->( dbSkip() )

	End
		
EndIf

If Empty(cRet) .AND. AllTrim(cTipo) == "ITEMTYPE"
	cRet := "GRAL"
EndIf

If Empty(cRet) .AND. AllTrim(cTipo) == "PAIS"
	cRet := "EX"
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742RetCx
Rotina para retornar o codigo do caixa na tabela 23 do SX5
a partir do nome do usuario

@param cNomeUsr	Nome do Usuario - 

@author Carlos.Gorgulho
@since 25/11/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742RetCx(cNomeUsr)

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local cRet		:= ""				// Variavel de retorno
Local cQuery	:= ""				// Query para buscar os armazens
Local cAlias	:= GetNextAlias()	// Alias da query

Default cNomeUsr := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para buscar o caixa  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT SX5.X5_TABELA, SX5.X5_CHAVE, SX5.X5_DESCRI  "
cQuery += " FROM " + RetSQLName("SX5") + " SX5 "
cQuery += " WHERE "
cQuery += " SX5.X5_DESCRI = '" + UPPER(cNomeUsr) + "' "
cQuery += " AND SX5.X5_TABELA = '23' "
cQuery += " AND SX5.D_E_L_E_T_ = '' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )

While (cAlias)->( !EOF() )

	cRet := AllTrim((cAlias)->X5_CHAVE)
	
	(cAlias)->( dbSkip() )
	
End

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742ENDR
Rotina para montagem do endereco para integracao

@param cAlias	Alias de chamada

@author Carlos.Gorgulho
@since 28/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742ENDR(cAlias)

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local cRet		:= ""				// Variavel de retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o endereco do fornecedor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAlias == "SA2"

	cRet += AllTrim(SA2->A2_END)
	cRet += AllTrim(SA2->A2_ENDCOMP)
	cRet += " - " + AllTrim(SA2->A2_BAIRRO)
	cRet += " - " + AllTrim(SA2->A2_EST)
	cRet += " - " + AllTrim(SA2->A2_CEP)

ElseIf cAlias == "SLJ"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o endereco da loja/filial ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SM0")
	SM0->(dbSetOrder(1))
	IF SM0->( dbSeek( SLJ->LJ_RPCEMP+SLJ->LJ_RPCFIL ) )
		cRet += AllTrim(SM0->M0_ENDCOB)
		cRet += " - " + AllTrim(SM0->M0_CIDCOB)
		cRet += " - " + AllTrim(SM0->M0_ESTCOB)
	EndIf
	
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742XML
Rotina para inclusao da TAG/Lista na String XML

@param aSTRXML		Array de estrutura da string XML
@param aRecMF3		Array de recnos da tabela MF3
@param cStrXML		String XML
@param cMsgProc		Mensagem caso ocorra erro

@author Carlos.Gorgulho
@since 14/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742XML(aSTRXML,aRecMF3,cStrXML,cMsgProc,lPrdSim)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cTpPai		:= ""				// Informa o tipo da string XML (1=Normal;2=Lista;3=No;4=Fechamento;)
Local cValPai		:= ""				// Conteudo da Tag do XML
Local cTagPai		:= ""				// Tag do XML
Local cObsPai		:= ""				// Observacao da Tag
Local cTpFilh		:= ""				// Informa o tipo da string XML (1=Normal;2=Lista;3=No;4=Fechamento;)
Local cValFilh		:= ""				// Conteudo da Tag do XML
Local cTagFilh		:= ""				// Tag do XML
Local cObsFilh		:= ""				// Observacao da Tag
Local cAlsName 		:= ""				// Nome do alias do registro de origem
Local cVlKey  		:= ""				// Chave para busca do registro de origem
Local lAchou		:= .F.				// Informa se encontrou o registro de origem
Local lRet			:= .T.				// Variavel de retorno da funcao
Local lLoopMF3		:= .F.				// Informa se deve fazer loop na MF3
Local nFor			:= 0				// Contador do For principal
Local nFor2			:= 0				// Contador do For secundario
Local nForMF3		:= 0 				// Contador do For dos recnos da MF3
Local nIndice		:= 0				// Indice do alias do registro de origem
Local nQtdLoop		:= 0				// Informa a quantidade de loop

Default lPrdSim		:= .F.

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a string XML de acordo		  ³
	//³ com a estrutura cadastrada na MF2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aSTRXML)
	
		cTpPai	:= aSTRXML[nFor][1]
		cTagPai	:= aSTRXML[nFor][2]
		cValPai	:= aSTRXML[nFor][3]
		cObsPai	:= aSTRXML[nFor][4]
		
		//Abre lista principal
		If !(cTpPai == "1")
			LJ742AdTag(cTpPai,cTagPai,cValPai,cObsPai,@cStrXML)
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa Tag/Lista filhos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nFor2 := 1 to Len(aSTRXML[nFor][5])
		
			cTpFilh		:= aSTRXML[nFor][5][nFor2][1]
			cTagFilh	:= aSTRXML[nFor][5][nFor2][2]
			cValFilh	:= aSTRXML[nFor][5][nFor2][3]
			cObsFilh	:= aSTRXML[nFor][5][nFor2][4]
			lLoopMF3	:= aSTRXML[nFor][5][nFor2][6]
		
			If cTpFilh == "1"
	
				//Adiciona TAG na string XML
				LJ742AdTag(cTpFilh,cTagFilh,cValFilh,cObsFilh,@cStrXML)

			Else
			
				nQtdLoop := Iif(lLoopMF3,Len(aRecMF3),1)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamentos especificos para integracao de produtos similares - Synthesis ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQtdLoop := Iif(lPrdSim,nQtdLoop-1,nQtdLoop)
				
				//Processa cada registro da MF3
				dbSelectArea("MF3")                                             

				For nForMF3 := 1 to nQtdLoop
	            
	            	If lLoopMF3
	            	
						MF3->( dbGoTo( aRecMF3[nForMF3] ) )
		
			   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Abre a tabela e posiciona no registro para envio ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cAlsName	:= Alltrim(MF3->MF3_ECALIAS)
						nIndice		:= Val(MF3->MF3_ECIND)
						cVlKey  	:= RTrim(MF3->MF3_ECVCHV)
						
						//Abertura do alias de origem
						dbSelectArea(cAlsName)
						(cAlsName)->( dbSetOrder(nIndice) )
						lAchou := (cAlsName)->( dbSeek(cVlKey) )
						
						If !lAchou
							cMsgProc := "LJ742Send: " + STR0027 + " " + STR0028 + AllToChar(nIndice) + " " + STR0029 + cAlsName + " " + STR0030 + Alltrim(MF3->MF3_ECIND)+" - "+ STR0031 +cVlKey + "MF3_ECSEQ: "+MF3->MF3_ECSEQ 
							ConOut("Hora: "+ Time() +" LJ742Send: " + STR0027 + " " + STR0028 + AllToChar(nIndice) + " " + STR0029 + cAlsName + " " + STR0030 + Alltrim(MF3->MF3_ECIND)+" - "+ STR0031 +cVlKey + "MF3_ECSEQ: "+MF3->MF3_ECSEQ )
							lRet := .F.
							ConOut("LOJA742INT: BREAK - LINHA 2524 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT							
							Break
						EndIf
					
					EndIf
					
					If cTagFilh == "taxRegistration" .AND. lLoopMF3 .AND. nQtdLoop == 1						
						Lj742XmlImp(cTagFilh, {aSTRXML[nFor][5][nFor2]} , @cStrXML)
						
					//Chama recursivo para processar os filhos
					ElseIf !LJ742XML({aSTRXML[nFor][5][nFor2]},aRecMF3,@cStrXML,@cMsgProc,lPrdSim)
						lRet := .F.
						ConOut("LOJA742INT: BREAK - LINHA 2536 - Hora: " + Time())	//"DEPOIS REMOVER CONOUT						
						Break
					EndIf
								   		
				Next nForMF3 
				
			EndIf	
		
		Next nFor2 
	
		//Fecha lista principal
		If !(cTpPai == "1")
			LJ742AdTag("99",cTagPai,cValPai,cObsPai,@cStrXML)
		EndIf
		
	Next nFor
	
End Sequence 

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742AdTag
Rotina para inclusao da TAG/Lista na String XML

@param cTpTag	Tipo da TAG
@param cTag		TAG
@param cVlrTag	Conteudo da TAG
@param cObsTag	Observacao da TAG
@param cStrXML	String XML

@author Carlos.Gorgulho
@since 14/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742AdTag(cTpTag,cTag,cVlrTag,cObsTag,cStrXML)

Local cValTag		:= ""		//Valor do conteudo da TAG
Local bBloco		:= Nil
Local cTagValType   := ""
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona na string XML conforme tipo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cTpTag == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³Tag Normal³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
	 
	If !Empty(cVlrTag)
		bBloco	  := &( "{|| " +  cVlrTag + "}" )
		cValTag := Eval(bBloco)
	Else
		cValTag := AllTrim(cVlrTag)
	EndIf
	
 	cTagValType := ValType(cValTag)
	
	If ( "date" $ Lower(cTag) )	.OR. (cTagValType == "D" .AND. !Empty(cValTag)) 
		
		cObsTag := " format='dd-MM-yyyy hh:mm:ss'"
		set date format "dd/mm/yyyy"
 
		If !cTagValType == "C" 	//se a variável estiver vazio
		   	cValTag := DtoC(cValTag)
			cValTag := StrTran(cValTag,"/","-") + Space(1) + Time()
		EndIf
		set date format "dd/mm/yyy"
		
		If Empty(Substr(cValTag,1,2))
			cValTag := ""
        EndIf  
        
	EndIf	
	
	If ValType(cValTag) == "N"
	    cValTag	  := AllTrim(Str(cValTag))
	Else
		cValTag   := If( (cValTag == NIL) .OR. (cTagValType == "C") .AND. (cValTag == 'NIL'), "NIL", ValToSQL(cValTag))
	EndIf
	cValTag   := If( ValType(cValTag) == "C" .And. (cValTag == 'NIL'), "NIL", cValTag)
    //LIMPA OS CARACTERES ESPECIAIS
    LJDELESP(@cValTag)  
	cStrXML += "<" + cTag + cObsTag + ">" 
	cStrXML += StrTran(AllTrim(cValTag),"'","")
	cStrXML += "</" + cTag + ">"
		
ElseIf cTpTag == "99"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fechamento de listas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStrXML += "</" + cTag + ">" 

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abertura de listas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cObsTag)
		cObsTag := Space(1) + cObsTag
	EndIf
	
	cStrXML += "<" + cTag + cObsTag + ">"
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742Nvl
Rotina para buscar o nivel de hierarquia da categoria do produto

@param cCodCat	Cod. da categoria
@param nNvl		Nivel inicial da categoria

@author Carlos.Gorgulho
@since 28/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742Nvl(cCodCat,nNvl)

Local aArea		:= GetArea()				// Armazena ultima area utilizada
Local aAreaACU	:= ACU->( GetArea() )		// Armazena ultima area utilizada
Local cNivel	:= 0						// Nivel de hierarquia do produto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a categoria de produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("ACU")
ACU->( dbSetOrder(1) )
If ACU->( dbSeek( FWXFilial("ACU") + cCodCat ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao tenha superior, retorno nivel atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( ACU->ACU_CODPAI )
		cNivel := CValtoChar(nNvl)
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama recursivo passando o nivel superior ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		cNivel := LJ742Nvl(ACU->ACU_CODPAI,nNvl+1)
		cNivel := Posicione("MGD",1,FWXFilial("MGD")+ACU->ACU_NIVEL,"MGD_NIVEL")
	EndIf
EndIf

RestArea(aAreaACU)
RestArea(aArea)

Return cNivel

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742BrdVl
Rotina para verificar o retorno informado pelo Bridge

@param cRetBrd	String XML retornada
@param cMsgProc	Mensagem caso ocorra erro

@author Carlos.Gorgulho
@since 16/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742BrdVl(cRetBrd,cMsgProc)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local lRet			:= .T.				// Variavel de retorno da funcao
Local oRetXML		:= Nil				// Objeto XML
Local cErro	   		:= ""				// Erro no parser do XML
Local cAviso   		:= ""				// Aviso no parser do XML

Default cMsgProc	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Obj XML de retorno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oRetXML := XmlParser(cRetBrd, "_", @cErro, @cAviso)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o retorno nao seja OK ³
//³Preenche a MsgProc		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( ValType(oRetXML) == "U")

	cMsgProc := STR0035		//"Nao foi possivel obter o retorno do WS."
	lRet := .F.

ElseIf ( ValType(oRetXML) <> "U") .AND. ( oRetXML:_BridgeCoreResponse:_ACK:TEXT != "0" )

	cMsgProc := oRetXML:_BridgeCoreResponse:_MESSAGE:TEXT + " (" + cRetBrd + ")"
	lRet := .F.

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742CtPai
Rotina para buscar o produto da categoria pai

@param cCatFilh	Cod. da categoria filha

@author Carlos.Gorgulho
@since 16/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742CtPai(cCatFilh)
Local aArea			:= GetArea()				// Armazena ultima area utilizada
Local aAreaACV		:= ACV->( GetArea() )		// Armazena ultima area utilizada
Local cRet			:= ""						// Variavel de retorno da funcao
Local cCatPai		:= ""						// Cod. da categoria pai

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca categoria pai	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCatPai := Posicione("ACU",1,FWXFilial("ACU")+cCatFilh,"ACU_CODPAI")
	
If !Empty(cCatPai)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca produto pai ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("ACV")
	ACV->( dbSetOrder(1) )
	If ACV->( dbSeek(FWXFilial("ACV") + cCatPai ) )
		cRet := ACV->ACV_CODPRO
	EndIf

EndIf
	
RestArea(aAreaACV)
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742DTExp
Conta quantos metodos gravam na mesma data de exportacao.

@author Carlos.Gorgulho
@since 16/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742DTExp( cIntegracao )
Local aArea		:= GetArea()
Local aAreaMF1	:= MF1->( GetArea() )
Local nPos     := 0   //Posicao encontrada dentro da matriz aDtExp
Local aDtExp   := {}  //Matriz com os campos de exportacao.

Default cIntegracao := "A"  // Qual Integracao esta chamando a funcao. Ex: A|2=Synthesis, 3=RFID

DbSelectArea("MF1")
DbSetOrder(3)  //MF1_FILIAL+MF1_STFLAG+MF1_ECTARF+MF1_ECSEQ	
DbSeek(xFilial("MF1") + cIntegracao)

While !( Eof() ) .And. (MF1_FILIAL+MF1_STFLAG == xFilial("MF1")+cIntegracao)
	  
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Localiza e soma a vez                                                     ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos := Ascan(aDtExp, {|x| x[1] == Alltrim(MF1_ECDTEX) })
	
	If  (nPos <= 0)
	    aadd(aDtExp, {Alltrim(MF1_ECDTEX), 1})
	Else 
		++aDtExp[nPos][2]
	EndIf    
 
	DbSkip()
End

RestArea(aAreaMF1)	
RestArea(aArea)	

Return aDtExp

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742PrdCt
Rotina para buscar o produto da categoria pai

@param cProd	Cod. do produto

@author Carlos.Gorgulho
@since 26/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742PrdCt(cProd)

Local aArea		:= GetArea()
Local cRet 		:= ""
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query para buscar a categoria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT "
cQuery += "		ACV.ACV_CATEGO	"
cQuery += " FROM " + RetSQLName("ACV") + " ACV "

cQuery += " INNER JOIN " + RetSQLName("ACU") + " ACU ON "
cQuery += " (	ACU.ACU_FILIAL = '" + FWXFilial("ACU") + "' "
cQuery += "  AND ACV.ACV_CATEGO = ACU.ACU_COD )	"

cQuery += "	WHERE "	
cQuery += " 	ACV.ACV_FILIAL = '" + FWXFilial("ACV") + "' "
cQuery += " AND ACV.ACV_CODPRO = '" + cProd + "'		"
cQuery += " AND   ACV.ACV_SUVEND = '' "
cQuery += " AND ACV.D_E_L_E_T_ = '' "
cQuery += " AND ACU.D_E_L_E_T_ = '' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )

If (cAlias)->( !EOF() ) .AND. !Empty((cAlias)->ACV_CATEGO)
	cRet := AllTrim((cAlias)->ACV_CATEGO)
EndIf

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742SmPrd
Rotina para retornar o produto similar

@param cStrXML	String XML

@author Carlos.Gorgulho
@since 16/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742SmPrd(cStrXML)

Local aArea		:= GetArea()
Local aAreaACV	:= ACV->( GetArea() )
Local cRet		:= ""
Local cSeek1	:= ""
Local cSeek2	:= ""
Local cKeyACV	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta string para buscar se o relacionamento foi feito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek1 	:= "<itemCode>" + AllTrim(ACV->ACV_CODPRO) + "</itemCode>"

cKeyACV	:= ACV->ACV_FILIAL + ACV->ACV_CATEGO

ACV->( dbSkip() )

While ACV->( !EOF() ) .AND. ( ACV->ACV_FILIAL + ACV->ACV_CATEGO == cKeyACV )

	cSeek2 := "<relatedItemCode>" + AllTrim(ACV->ACV_CODPRO) + "</relatedItemCode>"
	
	If At((cSeek1+cSeek2),cStrXML) == 0
		
		cRet := AllTrim(ACV->ACV_CODPRO)
		Exit
			
	EndIf

	ACV->( dbSkip() )

End

RestArea(aAreaACV)
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742GtLst
Rotina para retornar a lista de preco atual

@param cStrXML	String XML

@author Carlos.Gorgulho
@since 26/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742GtLst()

Local aArea			:= GetArea()
Local cRet			:= ""
Local nIndx			:= Val(MF3->MF3_ECIND)
Local cKeySeek		:= MF3->MF3_ECVCHV
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a lista de preco atual ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("DA1")
DA1->( dbSetOrder(nIndx) )
If DA1->(dbSeek(cKeySeek) )
	cRet := AllTrim(DA1->DA1_CODTAB)
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742ImpCl
Rotina para retornar o conteudo da TAG de imposto segundo as definicoes

@param cTagProc		Tag para o preenchimento

@author Carlos.Gorgulho
@since 26/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742ImpCl(cTagProc)

Local aArea			:= GetArea()				// Armazena ultima area utilizada
Local aAreaSFH		:= SFH->( GetArea() )		// Armazena area SFH
Local cRet			:= ""						// Retorno da funcao
Local lSFH			:= .F.						// Informa se encontrou o registro na SFH
Local cCodCli		:= SA1->A1_COD
Local cLojCli		:= SA1->A1_LOJA
Local cFilSFH		:= FWXFilial("SFH")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na tabela SFH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SFH")  
SFH->( dbSetOrder(3) )
lSFH := SFH->(dbSeek(cFilSFH + cCodCli + cLojCli))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicoes de impostos	                                                           		³
//³	                                                                                   		³
//³ registrationNumber - Priorizar o campo A1_NROIB. Se estiver vazio enviar A1_CGC     	³
//³ registrationName - Nome do cliente/Razao Social                                   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTagProc == "registrationNumber"
	If lSFH
		cRet := Iif(!Empty(SA1->A1_NROIB), AllTrim(SA1->A1_NROIB),AllTrim(SA1->A1_CGC))
	Else
	    cRet := ""
	EndIf

ElseIf cTagProc == "registrationName"

	cRet := IIf(lSFH , AllTrim(SA1->A1_NREDUZ) , "")
EndIf

RestArea(aAreaSFH)
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742ImpPrd
Rotina para manipular o array de recnos da MF3 - Impostos por Prod.

@param aRecMF3		Array com os recnos da MF3

@author Carlos.Gorgulho
@since 26/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742ImpPrd(aRecMF3)

Local aArea		:= GetArea()					// Armazena ultima area utilizada
Local aAreaSB1	:= SB1->( GetArea() )			// Armazena area SB1
Local aAreaMF3	:= MF3->( GetArea() )			// Armazena area MF3
Local aRecAux	:= {}							// Array tratado com os Recnos da MF3
Local nCount	:= 0							// Contador do For
Local nFor		:= 0							// Contador do For
Local nIndx		:= 0							// Indice utilizado da tabela SB1
Local aImpTS	:= {}							// Array com os impostos utilizando a TES

For nCount := 1 to Len(aRecMF3)

	//Posiciona no registro da MF3
	dbSelectArea("MF3")
	MF3->( dbGoTO(aRecMF3[nCount]) )
	
	nIndx 	:= Val(MF3->MF3_ECIND)
	cSeek	:= MF3->MF3_ECVCHV
	
	//Posiciona no Produto
	dbSelectArea("SB1")
	SB1->( dbSetOrder(nIndx) )
	If SB1->( dbSeek(cSeek) )
    	
    	If !Empty(SB1->B1_TS)
    
			dbSelectArea("SFB")
			SFB->(dbSetOrder(1))
					
			//Busca a quantidade de impostos utilizando a TES
			aImpTS := TESIMPINF(SB1->B1_TS)		
			If Len(aImpTS) > 0
				//Adiciona o recno do produto para cada imposto
				For nFor := 1 to Len(aImpTS)		
					
					If SFB->( dbSeek( FWXFilial("SFB") + aImpTS[nFor][1] ) )
						
				 	    If SFB->FB_CLASSIF == "2" .AND. SFB->FB_CLASSE == "I"
				 		
				 			aADD(aRecAux,aRecMF3[nCount])
				    	
				    	EndIf
				     
					EndIf
					
				Next nFor
			
			EndIf            

	    EndIf

	EndIf

Next nCount 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera e preenche o array de recnos da MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecMF3 := {}
aRecMF3 := aRecAux

RestArea(aAreaSB1)
RestArea(aAreaMF3)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LJ742SetAR
Rotina para setar o array aImpPrd
           
@param cProd		Cod. do produto atual
@param nPosImp		Posicao atual no array de impostos

@author Carlos.Gorgulho
@since 28/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ742SetAR(cProd,nPosImp)

Default cProd 		:= ""
Default nPosImp		:= 0 

aImpPrd	:= {cProd,nPosImp}

Return

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742ImpTS
para retornar a aliquota ou cod do imposto utilizando a TES

@param cCpo	Informa qual o campo que foi chamado

@author Carlos.Gorgulho
@since 28/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742ImpTS(cCpo)

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local cRet		:= ""				// Retorno da funcao
Local cTES		:= SB1->B1_TS		// TES do produto atual
Local aImpTES	:= {}				// Array com os impostos utilizando a TES
Local nPosTES	:= 0				// Posicao no array da TES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta o array de tratamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aImpPrd) == "U" .OR. Empty(aImpPrd[1]) .OR. !( aImpPrd[1] == SB1->B1_COD ) 
	LJ742SetAR(SB1->B1_COD,0)
EndIf 

nPosTES := aImpPrd[2] + 1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca impostos utilizando a TES ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aImpTES := TESIMPINF(cTES)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche variavel de retorno de acordo com a chamada (Cod. Imposto ou Aliquota) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nPosTES <= Len(aImpTES)

	dbSelectArea("SFB")
	SFB->(dbSetOrder(1))
	
	If SFB->( dbSeek( FWXFilial("SFB") + aImpTES[nPosTES][1] ) )
	
		
	    If SFB->FB_CLASSIF == "2" .AND. SFB->FB_CLASSE == "I"
	
			If cCpo == "COD_IMP"
				
				cRet := aImpTES[nPosTES][1]
				
			ElseIf cCpo == "ALIQ_IMP"
			
				cRet := aImpTES[nPosTES][9]
			
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Seta o array de tratamento apos a segunda chamada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cCpo == "ALIQ_IMP"
				LJ742SetAR(SB1->B1_COD,nPosTES)
			EndIf
		
	    Else
			
			LJ742SetAR(SB1->B1_COD,nPosTES)
		    Lj742ImpTS(cCpo)
	    
	    EndIf
	    
	EndIf

EndIf	

RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*{Protheus.doc} LJ742SvXML
Salva o XML na raiz do sistema

@param cWSName	nome do WebService
@param cMetodo	nome do Método
@param oWs		objeto do WebService

@author Julio.Nery
@since 16/08/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742SvXML( cWSName , cMetodo , oWs, cOrdem )
Local nHdlArq := 0							//Handle do arquivo gerado
Local cPathXML:= "\XMLS " + cWSName + "\"	//Pasta onde serao gerados os arquivos XML
Local cArqXML := ""							//Conteudo do XML
Local cExtXML := '.xml'						//extensão do arquivo
Local cNomeXML:= 'ORD_' + cOrdem + '_' + cWSName + '_' + cMetodo 	//nome do arquivo

If !ExistDir(cPathXML)
	MakeDir(cPathXML)
Endif

While File(cPathXML + cNomeXML + cExtXML)
	cNomeXML := Soma1(cNomeXML)
EndDo

nHdlArq		:= fCreate(cPathXML + cNomeXML  + cExtXML)
cArqXML		:= oWS:cRequest
fWrite(nHdlArq, cArqXML)
fClose(nHdlArq)

Return 

//-------------------------------------------------------------------
/*{Protheus.doc} Lj742ImpXML()

@param aXML		- XML
@param cStrXML	- String contendo o XML
@param oWs		objeto do WebService

@author Julio.Nery
@since 10/09/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function Lj742XmlImp(cTag,aXML,cStrXML)
Local nX		:= 0
Local nY		:= 0 
Local nZ 		:= 0
Local nW		:= 0
Local nA		:= 0
Local nB		:= 0
Local nC		:= 0
Local cAux		:= ""
Local lRet		:= .T.
Local aRegSFH	:= {}
Local aAreaSFH	:= SFH->(GetArea())
Local aTagCerti := {}
Local aTagTaxTy := {}
Local aTagTaxRe := {}
Local aBAKTy	:= {}
Local aBAKCert  := {}  
Local cDecreto  := ""
Local cCatTpCli := ""


If cTag == "taxRegistration"
	dbSelectArea("SFH")  
	SFH->(dbSetOrder(3))
	SFH->(dbSeek(FWxFilial("SFH") + SA1->A1_COD + SA1->A1_LOJA))

	Set Date format "dd/mm/yyyy"
 	
	While !SFH->(Eof()) .AND.;
		(SFH->FH_FILIAL+SFH->FH_CLIENTE+SFH->FH_LOJA == FWxFilial("SFH") + SA1->A1_COD + SA1->A1_LOJA)
	    
	    nX += 1
	    
		//list do taxRegsitration
		//Condição para que seja gerado qtos taxTypes sejam necessarios independente do "cabecalho" da SFH 
		cAux := Iif(Substr(AllTrim(SFH->FH_IMPOSTO),1,2) == 'IV',"'IVA'","'IB'")					
		
		cDecreto := Iif(cAux == "IVA", AllTrim(SA1->A1_CGC), AllTrim(SA1->A1_NROIB))		
		
		If Empty(cDecreto)
			cDecreto := AllTrim(SA1->A1_CGC)
		EndIf             

		If	!(Ascan( aTagTaxRe , {|x| x[2] == cDecreto } ) > 0) .AND.;
			!(Ascan( aTagTaxRe , {|x| x[4] == cAux} ) > 0)                    

			
//			If SFH->FH_FIMVIGE >= dDataBase   						
				Aadd( aTagTaxRe , {	nX ,;
									cDecreto,;
									"'" + AllTrim(SA1->A1_NREDUZ) + "'",;
									cAux })
//			EndIf			
			
			
		EndIf

		//list do taxTypes
		If	!Empty(AllTrim(SFH->FH_ZONFIS)) .AND. !Empty(SFH->FH_INIVIGE) .AND. !Empty(SFH->FH_FIMVIGE) ;
			.AND. !Empty(AllTrim(SFH->FH_CATCLI))
			
//			If SFH->FH_FIMVIGE >= dDataBase   						
            	If SFH->FH_ALIQ > 0	  // Se aliquota eh zero e o cliente eh isento envio aliquota vazia.
					Aadd( aTagTaxTy , {	nX ,;
										"'" + AllTrim(SFH->FH_ZONFIS) + "'",;
										"'" + StrTran(DtoC(SFH->FH_INIVIGE),"/","-") + Space(1) + Time() + "'",;
										"'" + StrTran(DtoC(SFH->FH_FIMVIGE),"/","-") + Space(1) + Time() + "'",;
										"'" + AllTrim(Str(SFH->FH_ALIQ)) + "'",;
										"'" + AllTrim(SFH->FH_CATCLI) + "'"} )									
	            ElseIf SFH->FH_ISENTO == "S"  	            
					Aadd( aTagTaxTy , {	nX ,;
										"'" + AllTrim(SFH->FH_ZONFIS) + "'",;
										"'" + StrTran(DtoC(SFH->FH_INIVIGE),"/","-") + Space(1) + Time() + "'",;
										"'" + StrTran(DtoC(SFH->FH_FIMVIGE),"/","-") + Space(1) + Time() + "'",;
										"'0'",;
										"'" + AllTrim(SFH->FH_CATCLI) + "'"} )	            
	            Else 	         
					Aadd( aTagTaxTy , {	nX ,;
										"'" + AllTrim(SFH->FH_ZONFIS) + "'",;
										"'" + StrTran(DtoC(SFH->FH_INIVIGE),"/","-") + Space(1) + Time() + "'",;
										"'" + StrTran(DtoC(SFH->FH_FIMVIGE),"/","-") + Space(1) + Time() + "'",;
										"''",;
										"'" + AllTrim(SFH->FH_CATCLI) + "'"} )				
				EndIf						
//			EndIf		
		
		EndIf
		
		//list do certificate
		If	!Empty(SFH->FH_DTINI) .AND. !Empty(SFH->FH_DTFIM) .AND. (SFH->FH_PERCENT > 0) .AND.;
			!Empty(AllTrim(SFH->FH_CODTAX)) .AND. !Empty(AllTrim(SFH->FH_DECRETO)) .AND. !Empty(AllTrim(SFH->FH_IMPOSTO))

//			If SFH->FH_FIMVIGE >= dDataBase   												
				Aadd( aTagCerti , { nX ,;
									"'" + StrTran(DtoC(SFH->FH_DTINI),"/","-") + Space(1) + Time() + "'",;
									"'" + StrTran(DtoC(SFH->FH_DTFIM),"/","-") + Space(1) + Time() + "'",;
									"'" + AllTrim(Str(SFH->FH_PERCENT)) + "'",;
									"'" + AllTrim(SFH->FH_CODTAX) + "'",;
									"'" + AllTrim(SFH->FH_DECRETO) + "'",;
									IIf( Substr(AllTrim(SFH->FH_IMPOSTO),1,2) == 'IB',"'1'","'2'") } )									
//        	EndIf
        	
		EndIf
		
		SFH->(DbSkip())
	EndDo
    
	//Bridge sempre necessita de um taxregistration para reconhecer o cliente como ante IVA para emitir a fatura A
	//I=Resp.Inscripto;N=Resp.No Inscripto;X=Exento;E=Deudores del Exterior;F=Cons.Final;S=No Sujeto;M=Monotributista                 	
	If !Empty(SA1->A1_TIPO) .AND. 	!(Ascan( aTagTaxRe , {|x| x[4] == "IVA"} ) > 0) .AND. ( !Empty(SA1->A1_CGC) .OR. !Empty(SA1->A1_RG) )							

    	If AllTrim(SA1->A1_TIPO) == "I" //Resp.Inscripto		
			cCatTpCli := "'RI'"			                                                   
        ElseIf AllTrim(SA1->A1_TIPO) == "N" //Resp.No Inscripto
			cCatTpCli := "'RNI'"
        ElseIf AllTrim(SA1->A1_TIPO) == "X" //Exento
			cCatTpCli := "'EX'"
		ElseIf AllTrim(SA1->A1_TIPO) == "E" //Deudores del Exterior
			cCatTpCli := "'DE'"		
		ElseIf AllTrim(SA1->A1_TIPO) == "F" //Cons.Final
			cCatTpCli := "'CF'"
		ElseIf AllTrim(SA1->A1_TIPO) == "S" //No Sujeto                     
			cCatTpCli := "'SNC'"		
		ElseIf AllTrim(SA1->A1_TIPO) == "M" //Monotributista
			cCatTpCli := "'MT'"	
        EndIf	
        
		nX += 1
		
		//list do taxRegsitration
		Aadd( aTagTaxRe , {	nX ,;
							"'" + Iif(!Empty(SA1->A1_CGC), AllTrim(SA1->A1_CGC), AllTrim(SA1->A1_RG)) + "'",;
							"'" + AllTrim(SA1->A1_NREDUZ) + "'",;
							"'IVA'" })	

		//list do taxTypes
		Aadd( aTagTaxTy , {	nX ,;
							"'" + AllTrim(SA1->A1_EST) + "'",;
							"' '",;
							"' '",;
							"' '",;
							cCatTpCli } )

	EndIf

	RestArea(aAreaSFH)
	Set Date format "dd/mm/yyy"
	
	For nX:=1 to Len(aTagTaxRe)
		LJ742AdTag(aXML[1][1],aXML[1][2],aXML[1][3],aXML[1][4],@cStrXML)
		
		For nY := 1 to Len(aXML[1][5])
			Do Case
				Case aXML[1][5][nY][2] == "id"
					cAux := ""

				Case aXML[1][5][nY][2] == "registrationNumber"
					cAux := aTagTaxRe[nX][2]

				Case aXML[1][5][nY][2] == "registrationName"
					cAux := aTagTaxRe[nX][3]
			
				Case aXML[1][5][nY][2] == "taxTypeCode"
					cAux := aTagTaxRe[nX][4]
				OtherWise
					cAux := aXML[1][5][nY][3]
			EndCase
			
			LJ742AdTag(aXML[1][5][nY][1],aXML[1][5][nY][2],cAux,aXML[1][5][nY][4],@cStrXML)
			
			If Val(aXML[1][5][nY][1]) > 1
				
                aBAKTy := aXML[1][5][nY][5][1][5]

                For nA := 1 to Len(aTagTaxTy)
	                If	Substr(AllTrim(aTagTaxRe[nX][4]),2,2) == Substr(AllTrim(aTagTaxTy[nA][6]),2,2) .OR.; //Associa pelas classes de Imposto
	                	aTagTaxRe[nX][1] == aTagTaxTy[nA][1]

						LJ742AdTag(aXML[1][5][nY][5][1][1],aXML[1][5][nY][5][1][2],;
									aXML[1][5][nY][5][1][3],aXML[1][5][nY][5][1][4],@cStrXML)	                

						For nZ := 1 to Len(aBAKTy)
							Do Case
								Case aBAKTy[nZ][2] == "jurisdictionCode"
									cAux := aTagTaxTy[nA][2]
		
								Case aBAKTy[nZ][2] == "inscEffectiveDate"
									cAux := aTagTaxTy[nA][3]
			
								Case aBAKTy[nZ][2] == "inscExpirationDate"
									cAux := aTagTaxTy[nA][4]
			
								Case aBAKTy[nZ][2] == "unifiedFactor"
									cAux := ""
			                                                        
								Case aBAKTy[nZ][2] == "aliqEffectiveDate"
									cAux := aTagTaxTy[nA][3]
			
								Case aBAKTy[nZ][2] == "aliqExpirationDate"
									cAux := aTagTaxTy[nA][4]
			
								Case aBAKTy[nZ][2] == "aliquot"     
									cAux := aTagTaxTy[nA][5]
						
								Case aBAKTy[nZ][2] == "categoryCode"
									cAux := aTagTaxTy[nA][6]

								OtherWise
								    cAux := aBAKTy[nZ][3]
							EndCase
							
							LJ742AdTag(aBAKTy[nZ][1],aBAKTy[nZ][2],cAux,aBAKTy[nZ][4],@cStrXML)
						
							If Val(aBAKTy[nZ][1]) > 1
								
								aBAKCert := aBAKTy[nZ][5][1][5]
							    
								For nB := 1 to Len(aTagCerti)
									If aTagTaxTy[nA][1] == aTagCerti[nB][1]
										
										LJ742AdTag(aBAKTy[nZ][5][1][1],aBAKTy[nZ][5][1][2],aBAKTy[nZ][5][1][3],aBAKTy[nZ][5][1][4],@cStrXML)
										
										For nW:= 1 to Len(aBAKCert)										
											Do Case
												Case aBAKCert[nW][2] == "sequenceNumber"
													cAux := "'" + AllTrim(Str(nB)) + "'"
							
								            	Case aBAKCert[nW][2] == "certificateIssueDate"
													cAux := aTagCerti[nB][2]
							
												Case aBAKCert[nW][2] == "certificateExpirationDate"
													cAux := aTagCerti[nB][3]
							
												Case aBAKCert[nW][2] == "percentage"
													cAux := aTagCerti[nB][4]
							
												Case aBAKCert[nW][2] == "taxRateClassCode"
													cAux := aTagCerti[nB][5]
							
												Case aBAKCert[nW][2] == "Id_certificate"
													cAux := aTagCerti[nB][6]
							
												Case aXML[1][5][nX][2] == "taxId"
													cAux := aTagCerti[nB][7]
												OtherWise
		          									cAux := aBAKCert[nW][3]
											EndCase
										
											LJ742AdTag(aBAKCert[nW][1],aBAKCert[nW][2],cAux,aBAKCert[nW][4],@cStrXML)
										Next nW
			
										LJ742AdTag("99",aBAKTy[nZ][5][1][2],aBAKTy[nZ][5][1][3],aBAKTy[nZ][5][1][4],@cStrXML)
									EndIf
				                Next nB
								LJ742AdTag("99",aBAKTy[nZ][2],aBAKTy[nZ][3],aBAKTy[nZ][4],@cStrXML)
							EndIf
						Next nZ
						LJ742AdTag("99",aXML[1][5][nY][5][1][2],aXML[1][5][nY][5][1][3],aXML[1][5][nY][5][1][4],@cStrXML)
				    EndIf				
				Next nA
				LJ742AdTag("99",aXML[1][5][nY][2],aXML[1][5][nY][3],aXML[1][5][nY][4],@cStrXML)
			EndIf
		Next nY
		LJ742AdTag("99",aXML[1][2],aXML[1][3],aXML[1][4],@cStrXML)
	Next nX
EndIf

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc} LJ742ESTQ
Retorna o saldo real e atualiza o campo de saldo de estoque da
integracao com o mesmo calculo utilizado na Query da MF1. 

@param cProduto - Codigo do produto para retornar o saldo de estoque.
@param lGravar - Se ira gravar o saldo do estoque no campo de controle.
@param cLocal - Local, armazem do produto
@author Carlos.Gorgulho
@since 26/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ742ESTQ( cProduto , lGravar , cLocalProd )

Local aArea    		:= GetArea()				//Guarda Area
Local aAreaSB2 		:= SB2->( GetArea() )	//Guarda Area	
Local nEstoque 		:= 0    					//saldo em estoque
        
Default cProduto 		:= ""
Default lGravar  		:= .F.
Default cLocalProd	:= "" 

DbSelectArea("SB2")
SB2->( DbSetOrder(1) ) //B2_FILIAL+B2_COD+B2_LOCAL

If  SB2->( DbSeek(xFilial("SB2") + PadR(cProduto,Len(SB2->B2_COD)) + cLocalProd ) ) .AND. !SB2->(Deleted())

	nEstoque := SaldoSB2() //Saldo atual em estoque
    
	If  lGravar
	
		If 	SB2->( SoftLock("SB2") )  //Se nao conseguir travar ira provavelmente ser enviado novamente no proximo processamento.
			SB2->B2_ECSALDO := SB2->(B2_QATU-B2_RESERVA-B2_QEMPN) //Grava com o mesmo calculo usado na Query da MF1.
			SB2->( MsUnLock() )
		Else
			ConOut("...")
			ConOut("LJ742ESTQ: LJ742ESTQ: " + STR0036 + SB2->B2_COD + STR0037 + SB2->B2_LOCAL + STR0038 + SB2->B2_FILIAL)	//"Nao foi possiel travar o registro de estoque do produto: "##" Armazem: "##" Filial: "
			ConOut("...")
		EndIf
		
	EndIf
	
EndIf

RestArea(aAreaSB2)
RestArea(aArea)

Return nEstoque


//-------------------------------------------------------------------
/*{Protheus.doc} LJDELESP
Remove caracteres especiais para enviar ao Bridge sem caracteres
especiais porque Bridge nao aceita

@param cValTag - String para remover os caracteres especiais.
armazem do produto
@author Carlos.Gorgulho
@since 10/06/2015
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJDELESP(cValTag) 

Default cValTag := ""

If ValType(cValTag) == "C"

	cValTag := StrTran(cValTag,"´"," ") 
	cValTag := StrTran(cValTag,"("," ") 
	cValTag := StrTran(cValTag,")"," ") 
	cValTag := StrTran(cValTag,"/"," ") 
	cValTag := StrTran(cValTag,"\"," ") 
	cValTag := StrTran(cValTag,"^"," ")
	cValTag := StrTran(cValTag,"*"," ")
	cValTag := StrTran(cValTag,"#"," ")
	cValTag := StrTran(cValTag,"!"," ") 
	cValTag := StrTran(cValTag,"["," ")
	cValTag := StrTran(cValTag,"]"," ")
	cValTag := StrTran(cValTag,"?"," ")
	cValTag := StrTran(cValTag,";"," ")
	cValTag := StrTran(cValTag,"ç","c")
	cValTag := StrTran(cValTag,"`"," ")
	cValTag := StrTran(cValTag,"á","a")
	cValTag := StrTran(cValTag,"ã","a")                                     
	cValTag := StrTran(cValTag,"à","a")
	cValTag := StrTran(cValTag,"â","a")
	cValTag := StrTran(cValTag,"é","e")
	cValTag := StrTran(cValTag,"è","e")
	cValTag := StrTran(cValTag,"ê","e")
	cValTag := StrTran(cValTag,"í","i")
	cValTag := StrTran(cValTag,"ì","i")
	cValTag := StrTran(cValTag,"ó","o")
	cValTag := StrTran(cValTag,"ò","o")
	cValTag := StrTran(cValTag,"õ","o")
	cValTag := StrTran(cValTag,"ô","o")
	cValTag := StrTran(cValTag,"ú","u")
	cValTag := StrTran(cValTag,"ù","u")
	cValTag := StrTran(cValTag,"Á","A")
	cValTag := StrTran(cValTag,"À","A")
	cValTag := StrTran(cValTag,"Â","A")
	cValTag := StrTran(cValTag,"Ã","A")
	cValTag := StrTran(cValTag,"É","E")
	cValTag := StrTran(cValTag,"È","E")
	cValTag := StrTran(cValTag,"Ê","E")
	cValTag := StrTran(cValTag,"Í","I")
	cValTag := StrTran(cValTag,"Ì","I")
	cValTag := StrTran(cValTag,"Ó","O")
	cValTag := StrTran(cValTag,"Ò","O")
	cValTag := StrTran(cValTag,"Õ","O")
	cValTag := StrTran(cValTag,"Ô","O")
	cValTag := StrTran(cValTag,"Ú","U")
	cValTag := StrTran(cValTag,"Ç","C")
	cValTag := StrTran(cValTag,"%"," ")
	cValTag := StrTran(cValTag,"~"," ")
	cValTag := StrTran(cValTag,"¨"," ")
	cValTag := StrTran(cValTag,"{"," ")
	cValTag := StrTran(cValTag,"}"," ")
	cValTag := StrTran(cValTag,"+"," ")
	cValTag := StrTran(cValTag,"="," ")
	cValTag := StrTran(cValTag,"_"," ")
	cValTag := StrTran(cValTag,"&"," ")
	cValTag := StrTran(cValTag,"|"," ")
	cValTag := StrTran(cValTag,"["," ")
	cValTag := StrTran(cValTag,"]"," ")      
	cValTag := StrTran(cValTag,"‹"," ")	
	cValTag := StrTran(cValTag,Chr(10),"")
	cValTag := StrTran(cValTag,Chr(13),"")
	cValTag := StrTran(cValTag,Chr(166)," ")
	cValTag := StrTran(cValTag,Chr(167)," ") 
	
EndIf
                       
Return(cValTag)

Static Function MyAscan(nChave,nPosIni,nPosFim)
Local nSeek
Default nPosIni	:=	1
Default nPosFim	:=	Len(aRecsMF2)
nSeek	:=	Int((nPosFim+nPosIni)/2)
If nPosIni <= nPosFim
	If aRecsMF2[nSeek,1] > nChave
		Return MyAscan(nChave,nPosIni,nSeek-1)
	ElseIf aRecsMF2[nSeek,1] < nChave
		Return MyAscan(nChave,nSeek+1,nPosFim)
	Else
		Return nSeek
	Endif
Endif
Return 0

