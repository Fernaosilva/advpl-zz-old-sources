#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJA773.CH" 

#Define TERMWSDL ".apw"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA773
Rotina para integracao do envio do estoque

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA773(lJob, cEmpJob, cFilJob, cJobName)

Local aEmps		:= {}				// Array com as empresas para o processamento
Local aRecSB2	:= {}				// Array com os Recnos da MF3
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local cQry		:= ""				// Query para filtro dos dados na tabela MF3
Local cAls		:= GetNextAlias()	// Alias da query
Local lOk		:= .T.				// Informa se o processamento esta OK
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para o processamento

Default lJob		:= .F.
Default cEmpJob		:= "99"
Default cFilJob		:= "01"
Default cJobName	:= "JOBEST"

cJobName := cJobName+"-"+cFilJob

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais que devem ser processadas.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LJ742Emps("LOJA773", cEmpJob, cFilJob, @nEmpProc, @aEmps)
	lOK := .F.
Else
	ConOut("LOJA773 - "+ STR0036+ ": LJ773Int: " + STR0001 + STR0023 + STR0003 + cJobName + " - " + Time())		//"Iniciando processamento de Exportacao!"#"Lendo a intermediária e enviando os dados!"#"Job: "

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
			
			ConOut("LOJA773 - "+ STR0036+ ": LJ773Int: " + STR0004 + cEmpNow + "/" + cFilNow + " - " + Time())		//"Iniciando Empresa/Filial: "

			RpcSetType( 3 )

			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJ" )

			If !lOk
				ConOut("LOJA773 - "+ STR0036+ ": LJ773Int:" + STR0006 + STR0005)	//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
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
		If (SuperGetMV("MV_LJSYNT",,"1") == "0")
			ConOut("LOJA773 - "+ STR0036+ ": LJ773Int:" + STR0007 + STR0003 + cJobName) 	//"Execução interrompida pelo parâmetro MV_LJSYNT!"#"Job: "
			Exit
	    EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para filtrar dados da SB2/SB0 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQry += " SELECT SB2.R_E_C_N_O_ as SB2RECNO "
		cQry += " FROM " + RetSQLName("SB2") + " SB2 "

		cQry += " INNER JOIN " + RetSQLName("SB0") + " SB0 ON "
		cQry += " ( SB0.B0_COD = SB2.B2_COD ) "

		cQry += " WHERE SB0.B0_POSFLAG  = '1' "
		cQry += " AND   SB0.D_E_L_E_T_ = '' "
		cQry += " AND   SB2.D_E_L_E_T_ = '' "
		
		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
		While (cAls)->( !EOF() ) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona no array o recno para processamento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aADD(aRecSB2, (cAls)->SB2RECNO )
            
			If Len(aRecSB2) > 0
				LJ773SLd(cJobName,aRecSB2,cFilJob)
			EndIf
			
			aRecSB2 := {}


			(cAls)->( dbSkip() ) 

		End		
		
		(cAls)->( dbCloseArea() )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa os registros da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Next nFor
		
	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA773 - "+ STR0036+ ": LJ773Int:" + STR0008 + " - " + Time())	//"Finalizando o processo!"

EndIf

Return lOk

//-------------------------------------------------------------------
/*{Protheus.doc} LJ773Sld
Processa o registro da tabela intermediaria

@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ773Sld(cJobName,aRecSB2,cTienda)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cMsgProc		:= ""				// Mensagem de erro no processamento
Local cAlsName		:= ""				// Alias principal do processamento	
Local cWSName		:= ""				// Nome do WebService
Local cOrdem		:= ""				// Ordem de execucao do WS
Local cMetodo		:= ""				// Metodo executado do WebService
Local lInterm		:= .F.				// Informa que esta executando na intermediaria
Local lOK			:= .T.				// Informa se o processamento esta OK

Default cJobName	:= ""                 
Default cTienda		:= cFilAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre tabela de configuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MF1")
MF1->(DbSetOrder(4)) //MF1_FILIAL+MF1_STFLAG+MF1_ECWS+MF1_ECORD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no primeiro registro da MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SB2")
SB2->( dbGoTo(aRecSB2[1]) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem dados do WS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWSName	:= Pad("WSBRIDGE", TamSX3( "MF1_ECWS")[1] )
cOrdem	:= Pad("24", TamSX3( "MF1_ECORD")[1] )
cMetodo	:= Pad("EXECUTE", TamSX3( "MF1_ECMET1")[1] )
cAlsName := "SB2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o WS esta cadastrado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !MF1->( DbSeek(FWxFilial("MF1") + "A" + cWSName + cOrdem ) )
	cMsgProc := "LJ773Send: " + STR0024 + STR0025 + cWSName + " " + STR0026 + cMetodo		//"Configuração do WebService não encontrada no MF1!"#"WebService: "#" Método: "
	lOK := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o processamento do WS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOK := LJ773Proc(lInterm, cWSName, cMetodo, cJobName,cOrdem,aRecSB2,@cMsgProc,cTienda)

If !lOK
	ConOut("LOJA773: ANTES LJ742ErrLog - Hora: " + Time())	//"DEPOIS REMOVER CONOUT
	LJ742ErrLog(lInterm, cWSName, cOrdem, cAlsName+StrZero((cAlsName)->(Recno()),7),cMetodo, cJobName, aRecSB2,cMsgProc)
	ConOut("LOJA773: DEPOIS LJ742ErrLog - Hora: " + Time())	//"DEPOIS REMOVER CONOUT	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LJ773Send
Envia registro da intermediaria para o Bridge

@param lInterm	Se utiliza a tabela intermediaria
@param cWSName	WebService para a exportacao       
@param cMetodo	Metodo para a exportacao               
@param cJobName	Nome do job que esta executando a rotina
@param cOrdem	Codigo da Ordem de execucao dos metodos 
@param cMsgProc	Mensagem de erro no processo.         

    
@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ773Proc(lInterm, cWSName, cMetodo, cJobName, cOrdem, aRecSB2 ,cMsgProc, cTienda)

Local aEmps			:= {}		// Empresas para processamento
Local aCfgIni       := {}
Local cArqCfg		:= ""		// Nome do arquivo de configuracao
Local lDelet		:= .T.		// Informa se eh exclusao
Local lIncAut		:= .F.		// Informa se eh alteracao/inclusao
Local lRet			:= .T.		// Retorno da funcao
Local oWS			:= Nil		// Objeto do WebService
Local nX			:= 0 	
Local nFor3			:= 0		

Default lInterm		:= .F.
Default cWSName		:= ""
Default cMetodo		:= ""
Default cJobName	:= ""
Default cOrdem		:= ""
Default aRecSB2		:= {}
Default cMsgProc	:= ""
Default cTienda		:= cFilAnt                                                                                           

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o endereco do WS no arquivo SYNT_BRIDGE.ini ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqCfg := AllTrim(cWSName) + TERMWSDL

	If !LJ742Emps("LOJA773",cEmpAnt,cFilAnt,,@aEmps,"A",@aCfgIni) 
		cMsgProc := "LOJA773 LJ773Send: " + STR0016		//"Problema na configuração do arquivo SYNT_BRIDGE.ini!"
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
    oWS:_Url := AllTrim(cUrl)                      
    
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta parametros da funcao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LJ773MtPar(@oWS,cWSName,cMetodo,aRecSB2,@cMsgProc)
		Break
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o metodo do WebService ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ742Mtdo(lInterm, cWSName, cOrdem,MF1->MF1_ECMET1, cJobName, MF1->MF1_ECCND1, MF1->MF1_ECRET1,@oWS, @cMsgProc,aRecSB2)

End Sequence

lRet := Empty(cMsgProc)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ773MtPar
Rotina para montagem da string XML e preenchimento dos parametros

@param oWS		Objeto configurado com o webservice/metodo        
@param cWSName 	WebService para a exportacao              
@param cMetodo	Metodo para a exportacao                      
@param aRecSB2	Array com os recnos da tabela MF3
@param cMsgProc	Mensagem de erro no processo.                             

@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ773MtPar(oWS,cWSName,cMetodo,aRecSB2,cMsgProc)

Local aArea	  		:= GetArea()			// Armazena ultima area utilizada
Local aAtrib		:= {}					// Array com os atributos do WS
Local aParam		:= {}					// Array com os parametros do WS
Local aSTRXML		:= {}					// Array com tags e listas que se repetem na String XML
Local bPreench		:= Nil					// CodeBlock para preenchimento
Local cStrXML		:= ""					// String XML
Local nFor			:= 0					// Contador do For
Local lRet			:= .T.					// Retorno da funcao
Local lPrdSim  		:= .F.					// Informa se eh integracao de prod. similiares - Synthesis

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com os parametros do WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LJ742Atrib(cWSName,cMetodo,@aAtrib,@cMsgProc)
		Break	
	EndIf
	
	aParam		:= aAtrib[1]
	aSTRXML		:= aAtrib[2]

	If !LJ773XML(aSTRXML,aRecSB2,@cStrXML,@cMsgProc)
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
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Informa que deve ser utilizada variavel/funcao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cValTag := SubStr(cValTag,2,Len(cValTag))
		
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
/*{Protheus.doc} LJ773XML
Rotina para inclusao da TAG/Lista na String XML

@param aSTRXML		Array de estrutura da string XML
@param aRecSB2		Array de recnos da tabela MF3
@param cStrXML		String XML
@param cMsgProc		Mensagem caso ocorra erro

@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ773XML(aSTRXML,aRecSB2,cStrXML,cMsgProc)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cTpPai		:= ""				// Informa o tipo da string XML (1=Normal;2=Lista;3=No;4=Fechamento;)
Local cValPai		:= ""				// Conteudo da Tag do XML
Local cTagPai		:= ""				// Tag do XML
Local cObsPai		:= ""				// Observacao da Tag
Local cTpFilh		:= ""				// Informa o tipo da string XML (1=Normal;2=Lista;3=No;4=Fechamento;)
Local cValFilh		:= ""				// Conteudo da Tag do XML
Local cTagFilh		:= ""				// Tag do XML
Local cObsFilh		:= ""				// Observacao da Tag
Local lRet			:= .T.				// Variavel de retorno da funcao
Local lLoopSB2		:= .F.				// Informa se deve fazer loop na MF3
Local nFor			:= 0				// Contador do For principal
Local nFor2			:= 0				// Contador do For secundario
Local nForSB2		:= 0 				// Contador do For dos recnos da MF3
Local nQtdLoop		:= 0				// Informa a quantidade de loop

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
		If cTpPai != "1"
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
			lLoopSB2	:= aSTRXML[nFor][5][nFor2][6]
		
			If cTpFilh == "1"

				//Adiciona TAG na string XML
				LJ742AdTag(cTpFilh,cTagFilh,cValFilh,cObsFilh,@cStrXML)

			Else
			
				nQtdLoop := Iif(lLoopSB2,Len(aRecSB2),1)

				//Processa cada registro da SB2
				dbSelectArea("SB2")

				For nForSB2 := 1 to nQtdLoop
	            
					SB2->( dbGoTo( aRecSB2[nForSB2] ) )
					
					//Chama recursivo para processar os filhos
					If !LJ773XML({aSTRXML[nFor][5][nFor2]},aRecSB2,@cStrXML,@cMsgProc)
						lRet := .F.
						Break
					EndIf

				Next nForSB2 
				
			EndIf	
		
		Next nFor2 
	
		//Fecha lista principal
		If cTpPai != "1"
			LJ742AdTag("99",cTagPai,cValPai,cObsPai,@cStrXML)
		EndIf
		
	Next nFor
	
End Sequence 

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ773GtSl
Rotina para obter o saldo do prod. em todas as filiais e armazens

@param cCodProd	Cod. do Produto
    
@author Carlos.Gorgulho
@since 23/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ773GtSl(cCodProd,cFilB2, cLocB2)

Local aArea		:= GetArea()				// Armazena ultima area utilizada			
Local aAreaSB2	:= SB2->( GetArea() )		// Armazena area SB2
Local nSaldo	:= 0						// Saldo total do produto
Local cQry		:= ""						// Query para buscar filial/armazem do produto
Local cAls		:= GetNextAlias()			// Alias da Query
Local lFilDif	:= .F.						// Informa se a filial eh diferente da filial logada
Local cFilBkp	:= ""						// Realiza o backup da filial logada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca as filiais e armazens na SB2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQry += " SELECT SB2.R_E_C_N_O_ as SB2RECNO "
cQry += " FROM " + RetSQLName("SB2") + " SB2 "
cQry += " WHERE SB2.B2_COD  = '" + cCodProd + "' "
cQry += " AND   SB2.B2_FILIAL  = '" + cFilB2 + "' "
cQry += " AND   SB2.B2_LOCAL  = '" + cLocB2 + "' "
cQry += " AND   SB2.D_E_L_E_T_ = '' "

cQry := ChangeQuery( cQry )

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )

While (cAls)->( !EOF() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no registro e utiliza rotina SaldoSB2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB2")
	SB2->( dbGoTo((cAls)->SB2RECNO) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para outra filial														³
	//³Deve ser realizado a troca da cFilAnt para utilizacao correta da funcao SaldoSB2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lFilDif := SB2->B2_FILIAL <> FWXFilial("SB2")
	
	If lFilDif
		cFilBkp := cFilAnt
		cFilAnt := SB2->B2_FILIAL
	EndIf
	
	nSaldo += SaldoSB2()
	
	If nSaldo < 0  //Tratamento para nao enviar estoque negativo conforme solicitado
		nSaldo := 0     	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna para filial logada   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFilDif
		cFilAnt := cFilBkp
	EndIf
	
	(cAls)->( dbSkip() )

End

(cAls)->( dbCloseArea() )

RestArea(aAreaSB2)
RestArea(aArea)

Return nSaldo
