#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJA744.CH" 

#Define TERMWSDL ".apw"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA744
Rotina para integracao do cadastro de usuarios

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA744(lJob, cEmpJob, cFilJob, cJobName)

Local aEmps		:= {}				// Array com as empresas para o processamento
Local aRecMF3	:= {}				// Array com os Recnos da MF3
Local cEmpNow	:= ""				// Empresa atual do processamento
Local cFilNow	:= ""				// Filial atual do processamento
Local cQry		:= ""				// Query para filtro dos dados na tabela MF3
Local cAls		:= GetNextAlias()	// Alias da query
Local lOk		:= .T.				// Informa se o processamento esta OK
Local nFor		:= 0				// Contador do For
Local nEmpProc	:= 0				// Quantidade de empresas para o processamento
Local cOrdUser	:= "14"				// Ordem da integracao de usuários

Default lJob		:= .F.
Default cEmpJob		:= "99"
Default cFilJob		:= "01"
Default cJobName	:= "JOBUSR"

cJobName := cJobName+"-"+cFilJob

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais que devem ser processadas.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LJ742Emps("LOJA744", cEmpJob, cFilJob, @nEmpProc, @aEmps)
	lOK := .F.

Else
	ConOut("LOJA744: LJ744Int: " + STR0001 + STR0023 + STR0003 + cJobName + " - " + Time())		//"Iniciando processamento de Exportacao!"#"Lendo a intermediária e enviando os dados!"#"Job: "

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
			
			ConOut("LOJA744: LJ744Int: " + STR0004 + cEmpNow + "/" + cFilNow + " - " + Time())		//"Iniciando Empresa/Filial: "

			RpcSetType( 3 )

			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJ" )

			If !lOk
				ConOut("LOJA744: LJ744Int:" + STR0006 + STR0005)	//"Parametros de Empresa e Filial incorretos!"#"Cancelando Execução!")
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
			ConOut("LOJA744: LJ744Int:" + STR0007 + STR0003 + cJobName) 	//"Execução interrompida pelo parâmetro MV_LJSYNT!"#"Job: "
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
		cQry += " 	AND MF3.MF3_STFLAG = 'A' 	"
		cQry += " 	AND MF3.MF3_ECFLAG = 'X' 	"   
		cQry += " 	AND MF3.MF3_LOJA   = '" + cFilJob +"'  	"   // Tienda a ser processada  					
		cQry += " 	AND MF3.MF3_ECORD  = '" + cOrdUser + "'	"
		cQry += " 	AND MF3.D_E_L_E_T_ <> '*'  "
		cQry += " ORDER BY MF3.MF3_ECWS, MF3.MF3_ECMETO, MF3.MF3_ECALIA "  
		
		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
		
		While (cAls)->( !EOF() ) 
		
			DbSelectArea("MF3")
			MF3->( dbGoTo((cAls)->RECNOMF3) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona no array o recno para processamento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aADD(aRecMF3, MF3->( RECNO() ) )

			(cAls)->( dbSkip() ) 

		End		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa os registros da tabela intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aRecMF3) > 0
  			LJ744Usr(cJobName,aRecMF3,cFilJob) 	
		EndIf
				
		aRecMF3 := {}
	
	Next nFor
		
	If lJob
		RpcClearEnv()
	EndIf
	
	ConOut("LOJA744: LJ744Int:" + STR0008 + " - " + Time())	//"Finalizando o processo!"

EndIf

Return lOk

//-------------------------------------------------------------------
/*{Protheus.doc} LJ744Usr
Processa o registro da tabela intermediaria

@param cJobName	Nome do Job que esta executando a rotina.        
    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ744Usr(cJobName,aRecMF3,cTienda) 

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local bBkpErr       := {||}				// Realiza Bkp do ErrorBlock 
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

Default aRecMF3		:= {}
Default cJobName	:= ""                             
Default cTienda		:= cFilAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ErrorBlock ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
//bBkpErr	:= ErrorBlock( {|x| LJ744VErro(x, @cMsgProc) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre tabela de configuracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MF1")
DbSetOrder(4) //MF1_FILIAL+MF1_STFLAG+MF1_ECWS+MF1_ECORD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no primeiro registro da MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aRecMF3) >= 1
	DbSelectArea("MF3")
	MF3->( dbGoTo(aRecMF3[1]) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem dados do WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWSName	  := MF3->MF3_ECWS
	cOrdem	  := MF3->MF3_ECORD
	cMetodo	  := MF3->MF3_ECMETO
	cAlsName  := Alltrim(MF3->MF3_ECALIA)
Else
	cWSName	 := "WSBRIDGE"
	cOrdem	 := "14"
	cMetodo	 := "EXECUTE"
	cAlsName := ""
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o WS esta cadastrado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !MF1->( DbSeek(FWxFilial("MF1") + "A" + cWSName + cOrdem ) )
	cMsgProc := "LJ744Send: " + STR0024 + STR0025 + cWSName + " " + STR0026 + cMetodo		//"Configuração do WebService não encontrada no MF1!"#"WebService: "#" Método: "
	Break
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o processamento do WS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJ744Proc(lInterm,cWSName,cMetodo,cJobName,cAlsName,cOrdem,aRecMF3,@cMsgProc,cTienda) 

If !Empty(cMsgProc)
	LJ742ErrLog(lInterm, cWSName, cOrdem, "",cMetodo, cJobName, aRecMF3,cMsgProc)
EndIf                  

ErrorBlock( bBkpErr )

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LJ744Proc
Envia registro da intermediaria para o Bridge

@param lInterm	Se utiliza a tabela intermediaria
@param cWSName	WebService para a exportacao       
@param cMetodo	Metodo para a exportacao               
@param cJobName	Nome do job que esta executando a rotina
@param cAlsName	Chave do alias principal do processo.   
@param cOrdem	Codigo da Ordem de execucao dos metodos 
@param cMsgProc	Mensagem de erro no processo.         

    
@author Carlos.Gorgulho
@since 13/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ744Proc(lInterm, cWSName, cMetodo, cJobName,cAlsName, cOrdem, aRecMF3 ,cMsgProc, cTienda) 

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
Default cAlsName	:= ""
Default cOrdem		:= ""
Default aRecMF3		:= {}
Default cMsgProc	:= "" 
Default cTienda		:= cFilAnt 

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o endereco do WS no arquivo SYNT_BRIDGE.ini ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqCfg := AllTrim(cWSName) + TERMWSDL
	If !LJ742Emps("LOJA744",cEmpAnt,cFilAnt	,,@aEmps,"A",@aCfgIni) 
		cMsgProc := "LOJA744 LJ744Send: " + STR0016		//"Problema na configuração do arquivo SYNT_BRIDGE.ini!"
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
	If !LJ744MtPar(@oWS,cWSName,cMetodo,aRecMF3,@cMsgProc)
		Break
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o metodo do WebService ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !LJ742Mtdo(lInterm, cWSName, cOrdem,MF1->MF1_ECMET1, cJobName, MF1->MF1_ECCND1, MF1->MF1_ECRET1,@oWS, @cMsgProc,aRecMF3)
	    Break
	EndIf        

End Sequence

lRet := Empty(cMsgProc)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ744MtPar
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
Function LJ744MtPar(oWS,cWSName,cMetodo,aRecMF3,cMsgProc)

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

	If !LJ744XML(aSTRXML,aRecMF3,@cStrXML,@cMsgProc)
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
/*{Protheus.doc} LJ744XML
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
Static Function LJ744XML(aSTRXML,aRecMF3,cStrXML,cMsgProc,aUsers)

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
Local nQtdLoop		:= 0				// Informa a quantidade de loop

Default aUsers		:= {}				// Array com as informacoes do usuario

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
			LJ744AdTag(cTpPai,cTagPai,cValPai,cObsPai,@cStrXML,aUsers)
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
				LJ744AdTag(cTpFilh,cTagFilh,cValFilh,cObsFilh,@cStrXML,aUsers)

			ElseIf cTpFilh == "3"
			
				nQtdLoop := Iif(lLoopMF3,Len(aRecMF3),1)

				//Processa cada registro da MF3
				dbSelectArea("MF3")

				For nForMF3 := 1 to nQtdLoop
	            
					MF3->( dbGoTo( aRecMF3[nForMF3] ) )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busca informacoes do usuario ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVlKey  	:= AllTrim(MF3->MF3_ECVCHV)
					
					PswOrder(2)
					lAchou := PswSeek(cVlKey,.T.)  

					If !lAchou
						cMsgProc := "LJ742Send: " + STR0027 + STR0025 +  Alltrim(MF3_ECWS) + " " + STR0028 +  Alltrim(MF3_ECORD) + " " + STR0026 +  Alltrim(MF3_ECMETO) + " " + STR0029 +  Alltrim(MF3_ECALIA) + " " + STR0030 + Alltrim(MF3_ECIND) + " " + STR0031 +  Alltrim(MF3_ECVCHV)		//"Origem dos dados não encontrado!"#"WebService: "#"Ordem: "#" Método: "#" Alias: "#" Indice: "#" Chave: "
						lRet := .F.
						Break
					EndIf
					
					// Retorna vetor com informacoes do usuário
					aUsers	:= PswRet()
					
					//Chama recursivo para processar os filhos
			   		LJ744XML(aSTRXML[nFor][5],aRecMF3,@cStrXML,@cMsgProc,aUsers)
			   		
				Next nForMF3 
				
			Else
			
				//Chama recursivo para processar os filhos
				If !LJ744XML({aSTRXML[nFor][5][nFor2]},aRecMF3,@cStrXML,@cMsgProc,aUsers)
					lRet := .F.
					Break
				EndIf
			
			EndIf	
		
		Next nFor2 
	
		//Fecha lista principal
		If cTpPai != "1"
			LJ744AdTag("99",cTagPai,cValPai,cObsPai,@cStrXML,aUsers)
		EndIf
		
	Next nFor       
	
End Sequence 

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ744AdTag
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
Static Function LJ744AdTag(cTpTag,cTag,cVlrTag,cObsTag,cStrXML,aUsers)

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
	cValTag   := StrTran(StrTran(cValTag,CHR(13),""),CHR(10),"")
    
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
