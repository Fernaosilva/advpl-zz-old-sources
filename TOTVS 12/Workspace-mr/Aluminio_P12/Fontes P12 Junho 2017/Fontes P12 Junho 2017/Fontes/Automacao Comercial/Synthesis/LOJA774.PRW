#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJA774.CH" 

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA774
Job para gravacao na tabela intermediaria (MF3) a atualizacao de moedas

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Leandro.Moura
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA774(lJob, cEmpJob, cFilJob,cJobName)

Local aEmps		:= {}				// Array com as empresas para o processamento
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para o processamento

Default lJob		:= .F.
Default cEmpJob		:= "99"
Default cFilJob		:= "01"
Default cJobName	:= "JOB01-"+cFilJob

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais que devem ser processadas.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LJ742Emps("LOJA774", cEmpJob, cFilJob, @nEmpProc, @aEmps)

	ConOut("LOJA774: LJ774Int: " + STR0001 + STR0023 + STR0003 + cJobName + " - " + Time())		//"Iniciando processamento de Exportacao!"#"Lendo a intermediária e enviando os dados!"#"Job: "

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
			
			ConOut("LOJA774: LJ774Int: " + STR0004 + cEmpJob + "/" + cFilJob + " - " + Time())		//"Iniciando Empresa/Filial: "

			RpcSetType( 3 )

			If !RpcSetEnv( cEmpJob, cFilJob,,,"LOJ" )
				ConOut("LOJA774: LJ774Int:" + STR0006 + STR0005)	//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
				Exit
			EndIf 	
		
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a integracao Synthesis esta ativa ³
		//³ Parametro MV_LJSYNT 0=Inativo/2=Ativo         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SuperGetMV("MV_LJSYNT",,"1") == "0")
			ConOut("LOJA774: LJ774Int:" + STR0007 + STR0003 + cJobName) 	//"Execução interrompida pelo parâmetro MV_LJSYNT!"#"Job: "
			Exit
	    EndIf
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Realiza a atualizacao da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LJ774Grv() 
		
	Next nFor
		
	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA774: LJ774Int:" + STR0008 + " - " + Time())	//"Finalizando o processo!"
	
EndIf

Return
//-------------------------------------------------------------------
/*{Protheus.doc} LJ774Grv
Rotina para gravacao da tabela intermediaria apos atualizacao das moedas
    
@author Leandro.Moura
@since 24/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ774Grv() 

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local cQry		:= ""					// Query para verificar as filiais para gravacao
Local aQtdLoj	:= {}  
Local aEmps     := {}
Local aCfgIni   := {}					// Array com as filiais/lojas para gravacao
Local cAlias	:= GetNextAlias()		// Alias da Query
Local cWSName	:= "WSBRIDGE"			// Nome do WS
Local cOrdem	:= "15"					// Ordem de execucao
Local cMetodo	:= "EXECUTE"			// Metodo do WS
Local cAlsPai	:= "MGE"				// Alias principal
Local cIndice	:= "01"					// Indice utilizado
Local cMsgProc	:= ""					// Mensagem de processamento
Local cTienda	:= ""
Local nX		:= 0
Local nEmpProc	:= 0
Local nCount	:= 0					// Contador do For

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Query para buscar as moedas para atualizacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQry += " SELECT SM2.M2_DATA "
cQry += " FROM " + RetSQLName("SM2") + " SM2"

cQry += " WHERE SM2.M2_DATA NOT IN "

cQry += " 				( SELECT SM2.M2_DATA "
cQry += " 				FROM " + RetSQLName("SM2") + " SM2A "
cQry += " 				INNER JOIN " + RetSQLName("MF3") + " MF3 ON "
cQry += " 				(		MF3.MF3_FILIAL = '" + FWXFilial("MF3") + "' "
cQry += " 					AND MF3.MF3_ECALIA = 'MGE' "	                         
cQry += " 					AND MF3.MF3_ECORD = '15' "
cQry += " 					AND MF3.MF3_ECDATA = SM2.M2_DATA )  "
cQry += " 				WHERE SM2A.D_E_L_E_T_ = ' ' ) "

cQry += " AND SM2.D_E_L_E_T_ = ' '    "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAlias, .F., .T. )    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca quantidade de lojas/filiais para gravacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aQtdLoj := LJ774FilLj()

While (cAlias)->( !EOF() )

	For nCount := 1 to Len(aQtdLoj)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama rotina para gravacao da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		LJ742Emps("LOJA774",cEmpAnt,cFilAnt,@nEmpProc,@aEmps,"A",@aCfgIni)
		
		For nX := 1 to Len(aCfgIni)
			
			If Empty(aCfgIni[nX])
				Loop
			EndIf
			
			cTienda := SubStr(aCfgIni[nX],13,2) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava tabela intermediaria MF3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Lj742GMF3(cWSName,cOrdem,cMetodo,cAlsPai,cIndice,aQtdLoj[nCount],@cMsgProc,"A",StoD((cAlias)->M2_DATA),cTienda)         				
				Aviso(STR0002 , cMsgProc ,{"OK"}) //"Atenção!"   
				Loop
			EndIf                                     
		
		Next nX		
			
	Next nCount
	
	If !Empty(cMsgProc)
		Exit
	EndIf
			
	(cAlias)->( dbSkip() )
	
End

(cAlias)->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava log caso ocorra erro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgProc)
	LJ742ErrLog(.F., cWSName, cOrdem,,cMetodo,,,cMsgProc)
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LJ774FilLj
Rotina para retornar as filiais/loja para gravacao
   
@return aRet	Array com as filiais/lojas para gravacao
    
@author Leandro.Moura
@since 25/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ774FilLj() 

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local aRet		:= {}					// Array de retorno com as filiais/lojas
Local cQry		:= ""					// Query para verificar as filiais para gravacao
Local cAlias	:= GetNextAlias()		// Alias da Query

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Query para buscar as filiais/lojas para gravacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQry += " SELECT MGE_FILIAL,MGE_FPGTO "
cQry += " FROM " + RetSQLName("SLJ") + " SLJ "

cQry += " INNER JOIN " + RetSQLName("MGE") + " MGE ON "
cQry += " ( MGE.MGE_FILIAL = SLJ.LJ_RPCFIL )"

cQry += " WHERE SLJ.LJ_POSFLAG  = '1'   "     
cQry += " AND   SLJ.D_E_L_E_T_ = ''     "
cQry += " AND	MGE.MGE_MOEDA <> ''  "
cQry += " AND   MGE.D_E_L_E_T_ = '' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAlias, .F., .T. )    

While (cAlias)->( !EOF() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona no array o registro para gravacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aADD(aRet,(cAlias)->MGE_FILIAL + (cAlias)->MGE_FPGTO )
	
	(cAlias)->( dbSkip() )
	
End

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ774Moed
Rotina para buscar a cotacao da moeda no dia
    
@author Leandro.Moura
@since 24/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ774Moed(dDtCot,nMoeda)

Local aArea			:= GetArea() 				// Armazena ultima area utilizada
Local aAreaSM2		:= SM2->( GetArea() )		// Armazena area tabela SM2
Local nCotMoed		:= 0						// Cotacao da moeda na data
Local cCpoSM2		:= ""						// Campo da SM2 para macro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a cotacao da moeda na data informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SM2")
SM2->( dbSetOrder(1) )
If SM2->( dbSeek( DtoS(dDtCot) ) )
	cCpoSM2 := "SM2->M2_MOEDA" + CValToChar(nMoeda)
	nCotMoed := &(cCpoSM2)
EndIf

RestArea(aAreaSM2)
RestArea(aArea)

Return nCotMoed