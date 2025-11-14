#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA741.CH"                                 

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA741
JOB para processamento dos dados integrados com o Bridge

@param lJob		Se esta executando via Job ou pelo Protheus.       
@param cEmpJob 	Codigo da Empresa para a preparacao do ambiente
@param cFilJob 	Codigo da Filial para a preparacao do ambiente
@param cJobName Nome do Job que esta executando a rotina.        

@author Carlos.Gorgulho
@since 10/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA741(lJob, cEmpJob, cFilJob,cJobName)
              
Local aEmps      	:= {}		// Empresas que serao processadas
Local cEmpNow		:= ""		// Empresa atual do processamento
Local cFilNow		:= ""		// Filial atual do processamento
Local lOk			:= .T.		// Informa se o processamento esta OK 
Local nProc			:= 0		// Contador para processamento do JOB
Local nEmpProc  	:= 0		// Quantidade de empresas para processamento

Default lJob     	:= .F.
Default cEmpJob 	:= "99"
Default cFilJob  	:= "01"
Default cJobName   	:= "JOB01"

If ValType(lJob) == "C"
	lJob := lJob == ".T."
EndIf            


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a quantidade de empresas/filiais para processamento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !( LJ742Emps("LOJA741", cEmpJob, cFilJob, @nEmpProc, @aEmps) )
    lOk := .F.

Else

	ConOut("LOJA741: " + STR0001 + STR0002 + cJobName + " - " + Time())	//"Iniciando processamento de Importação!"#"Job: "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa cada uma das empresas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nProc := 1 to nEmpProc
	
		cEmpNow := aEmps[nProc][1]
		cFilNow  := aEmps[nProc][2]
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o ambiente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lJob
	
			RpcClearEnv()
			
			ConOut("LOJA741: " + STR0003 + cEmpNow + "/" + cFilNow + " - " + Time())	//"Iniciando Empresa/Filial: "
	
			RpcSetType( 3 )
	        
			lOk := RpcSetEnv( cEmpJob, cFilJob,,,"LOJA" )
			
			If !lOk
				ConOut("LOJA741: " + STR0004 )		//"Parametros de Empresa e Filial incorretos! Cancelando Execução!"
				lOk := .F.
				Exit
			EndIf 	
	
		ElseIf (nProc > 1)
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
	        ConOut("LOJA741: " + STR0005 + STR0002 + cJobName) //"Execução interrompida pelo parâmetro MV_LJSYNT!"#" Job: "
	        Exit
	    EndIf    
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa a integracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LJ741Proc(cJobName,cFilJob)
		
	Next nProc
	   
	If  lJob
		RpcClearEnv()
	EndIf                  
	
	ConOut("LOJA741: " + STR0006 + " - " + Time())	//"Finalizando o processo!"

EndIf

Return lOk


//-------------------------------------------------------------------
/*{Protheus.doc} LJ741Proc
Rotina para leitura da tabela intermediaria MEY

@param cJobName	Nome do Job que esta executando a rotina.        

@author Carlos.Gorgulho
@since 10/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ741Proc(cJobName,cTienda)

Local lOk			:= .T.     			// Informa se o processamento esta OK 
Local lEmpLock		:= .T.	   			// Informa trava por empresa no LockbyName
Local lFilLock		:= .T.	   			// Informa trava por filial no LockbyName
Local lDisk			:= .T.				// Informa trava utilizando disco no LockbyName
Local cQry			:= ""				// Query para filtro dos dados na tabela MEY
Local cAls			:= GetNextAlias()	// Alias da query
Local nRecMEY		:= 0				// Informa o recno da tabela MEY
                                   
Default cTienda		:= ""         
Default cJobName   	:= "JOBSRV01-"+cTienda
                
ConOut("LOJA741: LJ741Proc: " + STR0007 + STR0002 + cJobName + " - " + Time())	//"Iniciando processamento lendo intermediária e enviando os dados!"#" Job: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query para filtrar dados MEY ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQry := " SELECT "
cQry += " 	R_E_C_N_O_ as RECNOMEY "
cQry += " FROM " + RetSQLName("MEY") + " MEY "
cQry += " WHERE "
cQry += " 		MEY.MEY_FILIAL = '" + FwXFilial("MEY") +"' "
cQry += " 	AND MEY.MEY_STFLAG IN ('A','Z')	"
cQry += " 	AND MEY.MEY_ECFLAG = 'X' 	"
cQry += " 	AND MEY.MEY_LOJA = '" + cTienda +"'  "
cQry += " 	AND MEY.D_E_L_E_T_ <> '*' "

cQry := ChangeQuery( cQry )

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )

While (cAls)->( !EOF() ) 
	
	nRecMEY := (cAls)->RECNOMEY
	
	DbSelectArea("MEY")
	MEY->( dbGoTo(nRecMEY) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava o registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	cNomeLock := "MEY" + MEY->MEY_ECSEQ
 	
	If  !( LockByName(cNomeLock, lEmpLock, lFilLock, lDisk) ) 
		(cAls)->( DbSkip() )
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa o registro da tabela intermediaria ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741Imp(cJobName)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Libera o registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	UnLockByName(cNomeLock, lEmpLock, lFilLock, lDisk)
	MSUnLockAll()

	(cAls)->( dbSkip() )
	
End

(cAls)->( dbCloseArea() )

ConOut("LOJA741: LJ741Proc: " + STR0006 + " - " + Time())		//"Finalizando o processo!"

Return lOk

//-------------------------------------------------------------------
/*{Protheus.doc} LJ741Imp
Processamento do registro da tabela intermediaria (MEY posicionada)

@param cJobName	Nome do Job que esta executando a rotina.        

@author Carlos.Gorgulho
@since 10/02/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LJ741Imp(cJobName)

Local aArea			:= GetArea()	// Armazena area atual
Local aCabProc		:= {}  		 	// Array com os campos da tabela princial
Local aItemProc    := {}  		 	// Array com os campos da tabela segundaria (itens)
Local aIndProc     := {}   		// Array com os indices dos registros
Local aMatriz      := {}   		// Array contendo os campos e de/para para o processamento
Local aCpoProc		:= {}			// Array contendo os campos e de/para do processamento
Local lRet			:= .T.			// Retorno da funcao
Local cAlsProc		:= ""			// Nome do alias para processamento
Local nIndice		:= 0			// Indice utilizado no processamento
Local cWSName		:= ""           // WebService que gravou a intermediaria
Local cMetodo		:= ""			// Metodo chamado para gravar a intermediaria
Local cXML			:= ""			// String da mensagem XML para processamento
Local oXML			:= Nil         // Objeto apos parser do XML
Local cErro			:= ""			// Mensagem de erro no processamento do XML
Local cAviso		:= ""			// Mensagem de aviso no processamento do XML
Local cMsgProc		:= ""			// Mensagem de erro no processo de importacao, irá gerar o log de erro.
Local cVChave		:= ""			// Chave para processamento do registro
Local bCondicao		:= {||}			// Bloco para condicao de processamento
Local lInterm		:= .T.			// Informa a utilizacao de tabela intermediaria
Local bOldError		:= {||}			// Bloco para controle de erros
Local cError		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de erro na execucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Local oError := ErrorBlock({|e|     Conout("LOJA741 - ERRORBLOCK: " +chr(10)+ e:Description +chr(10)+ e:ERRORSTACK)})    
Local oError := ErrorBlock( {|x| SyntVerErro(x) } ) // muda code-block de erro


Default cJobName    := ""

DbSelectArea("MDY")
MDY->(DbSetOrder(3)) //MDY_FILIAL+MDY_STFLAG+MDY_ECWS+MDY_ECMET1

DbSelectArea("MEY")
		
Begin Sequence

 	cWSName 	:= MEY->MEY_ECWS
 	cMetodo     := MEY->MEY_ECMETO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o WS esta cadastrado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  !( MDY->( DbSeek(xFilial("MDY")+"A"+cWSName+cMetodo) ) )

       	cMsgProc := "LOJA741: LJ741Imp: " + STR0008 + STR0011 + Alltrim(cWSName) + STR0009 + Alltrim(cMetodo)		//"Configuração do WebService não encontrada na MDY!"#"WebService: "#" Método: "
		lRet := .F.
	    Break

    EndIf
        
 	cXML 		:= Alltrim(MEY->MEY_ECXML)
	cAlsProc  	:= Alltrim(MEY->MEY_ECALIAS)
	nIndice 	:= Val(MEY->MEY_ECIND)
		
 	DbSelectArea(cAlsProc)
	DbSetOrder(nIndice)

	DbSelectArea("MEY")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o parser do XML ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oXML := XmlParser(cXml, "_", @cErro, @cAviso)
                                                                                                      	
    If !Empty(cErro)
		cMsgProc := "LOJA741: LJ741Imp:  " + STR0010 + CRLF + STR0011 + Alltrim(cWSName) + STR0009 + Alltrim(cMetodo) + CRLF + STR0012 + cErro		//"Problema ao gerar o objeto do XML!"#" WebService: "#"Metodo: "#"Erro: "
        lRet := .F.
		Break
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a condicao para processar o XML.		   ³
	//³ Exemplo: O Pedido precisa ter o cliente cadastrado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
	If !Empty(MDY->MDY_ECCNDP)
		
		bCondicao := &("{|xx| " + Alltrim(MDY->MDY_ECCNDP) + " }")
    	
	   	If	!Eval(bCondicao, oXML)

            //Informa que nao pode realizar o processamento
			RecLock("MEY",.F.)

			MEY->MEY_NPROCE := (MEY->MEY_NPROCE + 1)

			MEY->( MsUnLock() )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera Log apos 5 tentativas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	    If  (MEY->MEY_NPROCE > 05)
       	        cMsgProc := "LOJA741: LJ741Imp: " + STR0013 + CRLF + STR0011 + Alltrim(cWSName) + STR0009 + Alltrim(cMetodo) + CRLF + STR0012 + STR0014		//"Problema na condição de processamento (MDY_ECCNDP)!"#"WebService: "#" Método: "#"Erro: "#"Excedeu número de tentativas de processamento!"
    	    EndIf
    	
		    lRet := .F.

    	    Break

    	EndIf

    EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Relaciona os campos do Protheus utilizando o de-para (MEL) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
	aCpoProc  := {}

 	If MDY->MDY_DEPARA .AND. !LJ741CPO(@oXML, @aCabProc, @aItemProc, @aIndProc, @aMatriz, @aCpoProc, @cMsgProc)
		lRet := .F.
 	    Break
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a funcao ou execauto para a gravacao dos campos.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	If  !( LJ741Grv(cWSName, cMetodo, cAlsProc, oXML, aCabProc, aItemProc, aIndProc,aMatriz,cXML, @cVChave, @cMsgProc) )
		lRet := .F.
 	    Break
 	EndIf

	Recover 
		lRet 		:= .F. 
		cError      :=  "ERROR - EXECAUTO - " + cWSName + " - " + cMetodo
		Conout("*************************LOJA741******************************")	
		Conout(cError)
		Conout("**************************************************************")		
		
		If Empty(cMsgProc)
			cMsgProc	:= cError       	
        EndIf

End Sequence

ErrorBlock(oError) 
        
If  lRet
 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Encerra a Intermediaria.                                                  ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("MEY",.F.)
	             
	MEY->MEY_STFLAG := 'X'
	MEY->MEY_ECVCHV := cVChave 
	MEY->MEY_ECJOB  := cJobName
	MEY->MEY_ECDTE  := Date()
	MEY->MEY_ECHRE  := Time()
	
	MEY->( MsUnLock() )
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de erro de execucao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgProc)
	LJ741LgEr(lInterm, cWSName, cMetodo, cJobName, cMsgProc)
EndIf

RestArea(aArea)


Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ741CPO
Relaciona os campos com o de/para (MEL) para processamento.

@param oXML 		Objeto que contem os dados do XML da importacao
@param aCabProc 	Array com os dados do cabecalho
@param aItemProc 	Array com os dados dos Itens (caso tenha)
@param aIndProc 	Array com os campos do indice para pesquisa
@param aMatriz 		Array com os dados do XML para funcoes especificas
@param aCpoProc 	Detalhes dos campos Protheus relacionados ao XML
@param cMsgProc		Mensagem de erro no processo.

@author Carlos.Gorgulho
@since 10/02/2014
@version P11.80
*/
//-------------------------------------------------------------------		

Static Function LJ741CPO(oXML,aCabProc, aItemProc, aIndProc, aMatriz, aCpoProc, cMsgProc )
                             
Local aArea			:= GetArea()	// Armazena ultima area utilizada
Local aEstrutura	:= ""			// Matriz com as estruturas de matriz dentro do XML.
Local aAlsEstru		:= {}			// Array com os alias que foram processados
Local bBloco		:= Nil			// CodBlock para obter o valor da TAG do XML.
Local bCondicao		:= Nil			// Condicao para obter o valor da TAG do XML.             
Local bEstrutura	:= Nil			// CobBlock para gerar a estrutura de matriz em objeto XML. 
Local cEstrutura	:= ""			// Estrutura de matriz dentro do XML. Ex.: Enderecos, telefones e etc.
Local cChave		:= ""			// Chava para busca na tabela intermediaria
Local cAlias		:= ""			// Alias da tabela princila
Local cCampo		:= ""			// Campo do Protheus
Local nFor1			:= 0	 		// Contador do comando For
Local nFor2			:= 0	 		// Contador do comando For
Local nFor3			:= 0	 		// Contador do comando For
Local nForPrc		:= 0			// Contador do comando For
Local nLenDep		:= 0 			// Tamanho das estruturas dependentes		
Local nProc			:= 0			// Tamanho da estrutura de dependentes
Local nPosAls		:= 0			// Informa a posicao do alias no array aAlsEstru 
Local lDepende		:= .F.			// Informa se depende de outra estrutura
Local lRet			:= .T.			// Retorno da funcao
Local oEstrut01		:= Nil			// Objeto XML 1 para as estruturas de matriz.
Local oEstrut02		:= Nil			// Objeto XML 2 para as estruturas de matriz.
Local nDepend		:= 3			// Numero da estrutura
Local cEstAtu		:= ""			// Estrutura dependente atual
Local cAux			:= ""
Local oAux			:= Nil

Default oXML			:= Nil
Default aCabProc 		:= {}
Default aItemProc      := {}
Default aIndProc		:= {}
Default aMatriz			:= {}
Default aCpoProc		:= {}
Default cMsgProc		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa os arrays³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCabProc	:= {}
aItemProc	:= {}
aIndProc	:= {}
aMatriz		:= {}

DbSelectArea("MEL")
MEL->(DbSetOrder(2)) //MEL_FILIAL+MEL_ECWS+MEL_ECMETO+MEL_STFLAG+MEL_ECSEQ

Begin Sequence
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave para buscar na tabela de de/para³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := xFilial("MEL") + MEY->MEY_ECWS + MEY->MEY_ECMETO + "A"

	If MEL->( DbSeek(cChave) )
		aadd(aMatriz, {Alltrim(MEL->MEL_ECALIA), 1, {}/*Campos*/, {}/*Informacoes Extras*/})  
	EndIf	
	
	While MEL->( !EOF() ) .AND. (MEL->MEL_FILIAL+MEL->MEL_ECWS+MEL->MEL_ECMETO+MEL->MEL_STFLAG == cChave)
	
		cAlias := Alltrim(MEL->MEL_ECALIA)
		cCampo := Alltrim(MEL->MEL_ECCAMP)
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta bloco de condicao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    bCondicao := &( "{|xx| " + Alltrim(MEL->MEL_ECCOND) + " }" )
	        
	    If  !Empty(MEL->MEL_ECESTR)
	    
	        aadd(aCpoProc,	{ MEL->MEL_ECESTR			,;
	        				  MEL->MEL_ECSEQ			,;
	        				  MEL->MEL_ECTIPO			,;
	        				  Alltrim(MEL->MEL_ECCAMP)	,;
	        				  Alltrim(MEL->MEL_ECTAG)	,;
	        				  Alltrim(MEL->MEL_ECCOND)	,;
	        				  MEL->MEL_ECOBRI			})
	    
		ElseIf Empty(MEL->MEL_ECCOND) .OR. Eval(bCondicao, oXML)

	        bBloco := &('{|xx, xMens| ' + Alltrim(MEL->MEL_ECTAG) + ' }')
	        xValor := Eval(bBloco, oXML, @cMsgProc)
	    
			If  !( Empty(cMsgProc) )
				Break
			EndIf	
	
			If  (MEL->MEL_ECTIPO == 'P')     //Principal ou Cabecalho do cadastro.
				aadd(aCabProc, {Alltrim(MEL->MEL_ECCAMP), xValor, nil, bBloco, MEL->MEL_ECOBRI})
			ElseIf  (MEL->MEL_ECTIPO == 'S') //Secundario ou Itens do cadastro
			    aadd(aItemProc, {Alltrim(MEL->MEL_ECCAMP), xValor, nil, bBloco, MEL->MEL_ECOBRI})
			ElseIf  (MEL->MEL_ECTIPO == 'I') //Indice //Obtem a informacao com brancos no final complementando o tamanho para poder ser usado na chave de pesquisa.
		    	aadd(aIndProc, {Alltrim(MEL->MEL_ECCAMP), PadR(Alltrim(xValor),Len((cAlias)->(FieldGet(FieldPos(cCampo))))), nil, bBloco}) 
			ElseIf  (MEL->MEL_ECTIPO == 'M')     //Matriz dos Campos para ser utilizada em funcao especifica para processar cadastros complexos.
				aadd(aMatriz[1][3], {Alltrim(MEL->MEL_ECCAMP), xValor, bBloco, MEL->MEL_ECOBRI})
			ElseIf  (MEL->MEL_ECTIPO == 'X')     //Matriz das Informacoes Extras para ser utilizada em funcao especifica para processar cadastros complexos.
				aadd(aMatriz[1][4], {Alltrim(MEL->MEL_ECCAMP), xValor, bBloco, MEL->MEL_ECOBRI})
		    EndIf	

		EndIf
	     
		MEL->( DbSkip() )
		
	End

	If !Empty(cMsgProc)
		Break
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define a estrutura da Matriz aCpoProc para facilitar a programacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#Define drCmpECSTR  aCpoProc[nFor3][1]
	#Define drCmpECSEQ  aCpoProc[nFor3][2]
	#Define drCmpECTIPO aCpoProc[nFor3][3]
	#Define drCmpECCAMP aCpoProc[nFor3][4]
	#Define drCmpECTAG  aCpoProc[nFor3][5]
	#Define drCmpECCOND aCpoProc[nFor3][6]
	#Define drCmpECOBRI aCpoProc[nFor3][7]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem as estruturas matrizes do XML. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cEstrutura := MDY->MDY_ECESTR
	
	If  !Empty(cEstrutura)
	
		aEstrutura := &("{'" + StrTran(StrTran(Alltrim(cEstrutura),chr(10),""),chr(13),"','") + "'}")
		
		For nFor1 := 1 to Len(aEstrutura)
		    aEstrutura[nFor1] := &("{'" + StrTran(aEstrutura[nFor1], "|", "','") + "'}")
		Next nFor1
		
		For nFor1 := 1 to Len(aEstrutura)
		
		    cEstrutura := aEstrutura[nFor1][1]
		    cAlias     := aEstrutura[nFor1][2]		    
		    bEstrutura    := &( "{|xx| " + Alltrim(aEstrutura[nFor1][3]) + " }" )
		    oEstrut01     := Eval(bEstrutura, oXML)
		    nLenEstrutura := 1
                                                                       
			If  (ValType(oEstrut01) == "A")
				nLenEstrutura := Len(oEstrut01)
		    EndIf	
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Uma estrutura pode ser um objeto ou matriz de objetos. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    For nFor2 := 1 to nLenEstrutura
		    
				If  (ValType(oEstrut01) == "A")
			    	oEstrut02 := oEstrut01[nFor2]   //Pega o objeto da Matriz
			    Else	
			    	oEstrut02 := oEstrut01
			    EndIf
			    
			    If  (aCpoProc[1][3] $ 'MX')	  //Se o primeiro for M ou X todos os demais serao tb.
			    	aadd(aMatriz, {cAlias, nFor2, {}/*Campos*/, {}/*Informacoes Extras*/, cEstrutura, bEstrutura })
			    	nX := Len(aMatriz)
			    EndIf

			    For nFor3 := 1 to Len(aCpoProc)
			        
					If SubStr(drCmpECSTR,2,1) != SubStr(cEstrutura,2,1)
						Loop
			        EndIf
	        
	      			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento de estrutura dependente ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        If SubStr(drCmpECSTR,1,1) != "E"
			        	
		      			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Controle da sequencia da estrutura dependente ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        	If Empty(cEstAtu) .OR. ( cEstAtu != SubStr(drCmpECSTR,1,1)  )
			        		cEstAtu := SubStr(drCmpECSTR,1,1)
			        		aadd(aMatriz[nX],{})
			        		nDepend++
			        	EndIf
			        	
			        	LJ741Dep(aEstrutura[nFor1],aCpoProc[nFor3],@aMatriz,nX,nDepend,oEstrut02,oXML)
			        	Loop
			        
			        EndIf
			        
			   		bCondicao := &( "{|yy,xx,zz| " + Alltrim(drCmpECCOND) + " }" )
			        
			        If  Empty(drCmpECCOND) .Or. Eval(bCondicao, oEstrut02, oXML)
			        	
				        bBloco := &('{|yy,xx,xItem| ' + Alltrim(drCmpECTAG) + ' }')
				        xValor := Eval(bBloco, oEstrut02, oXML, nFor2)
				    
						If  (drCmpECTIPO == 'P')     //Principal ou Cabecalho do cadastro.
							aadd(aCabProc, {Alltrim(drCmpECCAMP), xValor, nil, bBloco, drCmpECOBRI})
						ElseIf  (drCmpECTIPO == 'S') //Secundario ou Itens do cadastro
						    aadd(aItemProc, {Alltrim(drCmpECCAMP), xValor, nil, bBloco, drCmpECOBRI})
						ElseIf  (drCmpECTIPO == 'I') //Indice //Obtem a informacao com brancos no final complementando o tamanho para poder ser usado na chave de pesquisa.
					    	aadd(aIndProc, {Alltrim(drCmpECCAMP), PadR(Alltrim(xValor),TamSX3(drCmpECCAMP)[1]), nil, bBloco}) 
						ElseIf  (drCmpECTIPO == 'M')     //Matriz dos Campos para ser utilizada em funcao especifica para processar cadastros complexos.
							aadd(aMatriz[nX][3], {Alltrim(drCmpECCAMP), xValor, bBloco, drCmpECOBRI})
						ElseIf  (drCmpECTIPO == 'X')     //Matriz das Informacoes Extras para ser utilizada em funcao especifica para processar cadastros complexos.
							aadd(aMatriz[nX][4], {Alltrim(drCmpECCAMP), xValor, bBloco, drCmpECOBRI})
					    EndIf
					
					EndIf 
	                    
     			Next nFor3
     			
     			//Zera variaveis de controle de dependentes
     			cEstAtu := ""
				nDepend := 3

			Next nFor2   
			
			If  !( Empty(cMsgProc) )
				Break
			EndIf	
	
		Next nFor1
		
	EndIf	


End Sequence

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de erro de execucao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  Empty(cMsgProc) .And. (Len(aCabProc) <= 0) .And. (Len(aMatriz) <= 0)
	cMsgProc := STR0015		//"Nenhum campo foi encontrado no relacionamento de campos!"
EndIf

If !Empty(cMsgProc)
	cMsgProc := STR0016 + CRLF + STR0011 + Alltrim(MEY->MEY_ECWS) + STR0009 + Alltrim(MEY->MEY_ECMETO) + CRLF + cMsgProc		//"Problema no relacionamento dos campos! "#" WebService: "#" Método: "
EndIf

RestArea(aArea)

lRet := Empty(cMsgProc)
        	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJ741Grv
Processa o registro de integracao

@param cWSName		WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cAlsProc 	Alias principal da importacao                     
@param oXML  		Objeto que contem os dados do XML da importacao    
@param aCabProc 	Array com os dados do cabecalho              
@param aItemProc 	Array com os dados dos Itens (caso tenha)         
@param aIndProc 	Array com os campos do indice para pesquisa     
@param aMatriz	 	Array com os dados do XML para funcao especifica
@param cXML 		XML que ira gerar o cadastro
@param cVChave 		Chave da tabela principal
@param cMsgProc 	Mensagem de erro no processo.                  

@author Carlos.Gorgulho
@since 11/02/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Static Function LJ741Grv(cWSName, cMetodo, cAlsProc, oXML, aCabProc, aItemProc, aIndProc, aMatriz,cXML, cVChave, cMsgProc)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local nFor			:= 0				// Contador do For
Local bExecAuto		:= Nil				// Bloco para execucao da rotina de processamento
Local cChave		:= ""				// Chave para verificacao da existencia do registro
Local lAlterac		:= .F.				// Informa se eh alteracao
Local nLenInd		:= Len(aIndProc)	// Tamanho de do array aIndProc
Local nOpcProc    	:= 0				// Informa o tipo da operacao
Local nRecMEY		:= MEY->(Recno())	// Armazena recno da MEY
Local lRet			:= .T.				// Variavel de retorno da funcao

Private lMsErroAuto	:= .F.       		//variavel de controle do execauto

Default cWSName		:= ""
Default cMetodo		:= ""
Default cAlsProc	:= ""
Default oXML		:= Nil
Default aCabProc	:= {}
Default aItemProc	:= {}  
Default aIndProc	:= {} 
Default aMatriz		:= {}
Default cXML		:= ""
Default cVChave		:= ""
Default cMsgProc	:= ""

Begin Sequence

	DbSelectArea(cAlsProc)

	If  (nLenInd > 0)	    

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem a chave para posicionamento na tabela. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := FWxFilial(cAlsProc)
		
		For nFor := 1 to nLenInd
		    cChave += aIndProc[nFor][2]
		Next nFor
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava chave na intermediaria. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("MEY")
		MEY->( dbGoTo(nRecMEY) )

		RecLock("MEY",.F.)
		MEY->MEY_ECVCHV := cChave
		MEY->( MsUnLock() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a existencia do arquivo para alteracao ou inclusao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAlsProc)
		lAlterac := (cAlsProc)->( DbSeek(cChave) )

	EndIf
	
	If lAlterac 
		nOpcProc := 4
	Else
		nOpcProc := 3
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa o registro de integracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If Len(aMatriz) > 0 .OR. !MDY->MDY_DEPARA
    
		bExecAuto := &('{|u, v, w, x, y, z| ' + Alltrim(MDY->MDY_ECEXEC) + '(u, v, w, x, y, @z)}')

    	Eval(bExecAuto, cWSName, cMetodo, oXML, aMatriz, cXML, @cMsgProc)
/*    	
    	If  !Empty(cMsgProc)
    		Break
    	EndIf
*/    
    Else
		
		bExecAuto := &('{|x,y,z| ' + Alltrim(MDY->MDY_ECEXEC) + '(x,y,z)}')
		
	    If Len(aItemProc) > 0
			MSExecAuto( bExecAuto, aCabProc, aItemProc, nOpcProc )
		Else	
			MSExecAuto( bExecAuto, aCabProc, nOpcProc )
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza o tratamento do erro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMsErroAuto
			
			If  __lSX8
				RollBackSX8()
			EndIf           
			
			aErro := GetAutoGRLog()
			
			cErro := ""
		    
		    For nFor := 1 To Len(aErro)
		    	cErro += aErro[nFor] + CRLF
		    Next nFor

			cMsgProc := STR0011 + Alltrim(MEY->MEY_ECWS) + STR0009 + Alltrim(MEY->MEY_ECMETO) + CRLF + STR0012 + cErro		//" WebService: "#" Método: "#"Erro: "
			Break
	
		EndIf
	
		If __lSX8
			ConfirmSX8()
		EndIf
		
	EndIf
	
End Sequence

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de erro de execucao.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !Empty(cMsgProc)
	cMsgProc := STR0017 + CRLF + cMsgProc		//"Problema na gravação dos dados!"
EndIf

RestArea(aArea)

lRet := Empty(cMsgProc)
        	
Return lRet 

//-------------------------------------------------------------------
/*{Protheus.doc} LJ741LgEr
Gravacao do log de erro da importacao.

@param lInterm	Se utiliza a tabela intermediaria.      
@param cWSName	WebService para a importacao           
@param cMetodo	Codigo da Ordem de execucao dos metodos
@param cJobName	Nome do job que esta executando a rotina
@param cMsgProc	Mensagem de erro no processo.          

@author Carlos.Gorgulho
@since 11/02/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LJ741LgEr(lInterm, cWSName, cMetodo, cJobName, cMsgProc)

Local aArea			:= GetArea()    	//Salva a area atual
Local cSeqLog		:= ""				//Codigo Sequencial do registro de log de erro.
Local lNewReg		:= .T.          	//Se cria registro novo ou trava um existente.
Local nRecMEY		:= MEY->(Recno()) // Armazena recno MEY
    
Default lInterm		:= .F.
Default cWSName		:= ""
Default cMetodo		:= ""
Default cJobName	:= ""
Default cMsgProc	:= ""

DbSelectArea("MEZ")
MEZ->(DbSetOrder(3)) //MF4_FILIAL+MF4_ECSEQ

Begin Sequence
          
	If lInterm .AND. !Empty(MEY->MEY_ECERRO)

	    If MEZ->( DbSeek(xFilial("MEZ")+MEY->MEY_ECERRO) .AND. (MEZ_STFLAG != "F") )
	    	cSeqLog := MEZ->MEZ_ECSEQ
	    	lNewReg   := .F.
	    EndIf

	EndIf

	If Empty(cSeqLog)	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem o numero sequencial do log ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSeqLog := GetSx8Num("MEZ","MEZ_ECSEQ")
		ConfirmSX8()
	EndIf	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o registro de log ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("MEZ")      
	
	RecLock("MEZ", lNewReg)
	
	MEZ->MEZ_STFLAG := "A"
	MEZ->MEZ_ECSEQ  := cSeqLog
	MEZ->MEZ_ECWS   := cWSName
	MEZ->MEZ_ECMETO := cMetodo
	MEZ->MEZ_ECREFE := Iif(lInterm,MEY->MEY_ECSEQ,"")
	MEZ->MEZ_ECMENS := cMsgProc
	MEZ->MEZ_ECJOB  := cJobName
	MEZ->MEZ_ECDATA := Date()
	MEZ->MEZ_ECHORA := Time()
	
	MEZ->( MsUnLock() )
                             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza registro na intermediaria. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lInterm

		DbSelectArea("MEY")
		MEY->( dbGoTo(nRecMEY) )
		
		RecLock("MEY",.F.)
		                                      
		MEY->MEY_STFLAG := 'E'
		MEY->MEY_ECRET  := cMsgProc  
		MEY->MEY_ECJOB  := cJobName
		MEY->MEY_ECDTE  := Date()
		MEY->MEY_ECHRE  := Time()
		
		MEY->MEY_ECERRO := cSeqLog
		
		MEY->( MsUnLock())

	EndIf	

End Sequence

RestArea(aArea)
        	
Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LJ741Inter
Gravacao da Tabela Intermediaria MEY

@param cWSName	WebService para a importacao                 
@param cMetodo 	Metodo para a importacao                         
@param cXML 	XML que ira gerar o cadastro
@param cMsgProc	Mensagem de erro no processo.                  
@param cChvWS	Chave MEY    
@param cTienda	Loja

@author Carlos.Gorgulho
@since 11/02/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LJ741Inter(cWSName,cMetodo,cXML,cMsgProc,cChvWS,cTienda)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local lRet			:= .T.				// Retorno da funcao
Local cSequencia	:= ""				// Informa a sequencia da tab. MEY	
Local bChave		:= Nil 	 			// Bloco para verificar a chave do XML
Local cChave		:= ""				// Chave do XML para gravacao
Local cKey1MEY		:= ""				// Monta chave de registro em aberto da MEY
Local cKey2MEY		:= ""				// Monta chave de registro erro da MEY

Default cChvWS		:= ""                                                    
Default cTienda		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o WS esta cadastrado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MDY")
MDY->(DbSetOrder(3)) //MDY_FILIAL+MDY_STFLAG+MDY_ECWS+MDY_ECMET1

If !( MDY->( DbSeek(xFilial("MDY")+"A"+cWSName+cMetodo) ) )

	cMsgProc := "LOJA741: LJ741Inter: " + STR0008 + STR0011 + Alltrim(cWSName) + STR0009 + Alltrim(cMetodo)		//"Configuração do WebService não encontrada na MDY!"#"WebService: "#" Método: "
	lRet := .F.

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o numero sequencial. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSequencia := GetSx8Num("MEY","MEY_ECSEQ")
	ConfirmSX8()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Assume chave informada pelo WS ou 			  ³
	//³Obtem a chave do XML e verifica se foi gravado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cChvWS)
		bChave := &("{|| " + Alltrim(MDY->MDY_ECCHAV) + " }")
		cChave := Alltrim(Eval(bChave))
	Else
		cChave := cChvWS
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave para verificar se contem registro aberto/erro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cKey1MEY	:= FWxFilial("MEY") + "A" + PadR(cWSName,Len(MEY->MEY_ECWS)) + PadR(cMetodo,Len(MEY->MEY_ECMETO)) + PadR(cChave,TamSX3("MEY_ECCCHV")[1]) + cTienda
	cKey2MEY	:= FWxFilial("MEY") + "E" + PadR(cWSName,Len(MEY->MEY_ECWS)) + PadR(cMetodo,Len(MEY->MEY_ECMETO)) + PadR(cChave,TamSX3("MEY_ECCCHV")[1]) + cTienda
                                                                                                                                   
       
	//Para os clientes caso encontre o registro com erro na intermediaria permitir incluir novamente para processar novo.
    If AllTrim(cWSName) == "WSCONSUMER"    
	    cKey2MEY := "987654321"    
    EndIf
    	    
	dbSelectArea("MEY")
	MEY->( DbSetOrder(6) )  //MEY_FILIAL+MEY_STFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECCCHV+MEY_LOJA'

	If !( MEY->( DbSeek(cKey1MEY) ) .OR. MEY->( DbSeek(cKey2MEY) )  )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava tabela Intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MEY->( RecLock("MEY", .T.) )
		                                                                       
		MEY->MEY_FILIAL := FWxFilial("MEY")
		MEY->MEY_ECFLAG := "X" 
		MEY->MEY_STFLAG := "A" 
		MEY->MEY_ECNVL  := MDY->MDY_ECNVL		
		MEY->MEY_ECSEQ  := cSequencia
		MEY->MEY_ECWS   := cWSName
		MEY->MEY_ECMETO := cMetodo
		MEY->MEY_ECALIA := Alltrim(MDY->MDY_ECALIA)
		MEY->MEY_ECIND  := MDY->MDY_ECIND
		MEY->MEY_ECCCHV := cChave
		MEY->MEY_ECVCHV := ""
		MEY->MEY_ECDATA := Date()
		MEY->MEY_ECHORA := Time()
		MEY->MEY_ECXML  := cXML
		MEY->MEY_LOJA	:= cTienda
	
		MEY->( MsUnLock() )
	
	Else
		cMsgProc := "LOJA741: LJ741Inter: DoubleKey - Key1: " + cKey1MEY + "Key2: "  +cKey2MEY + Alltrim(cWSName) + STR0009 + Alltrim(cMetodo)		//"Configuração do WebService não encontrada na MDY!"#"WebService: "#" Método: "
		lRet := .F.	
		Conout("LOJA741- L970 - " + 	cKey1MEY + "-" + cKey2MEY + "-" + MDY->MDY_ECIND + "-" + MDY->MDY_ECNVL )		
	EndIf
EndIf

RestArea(aArea)

Return lRet	
 
//-------------------------------------------------------------------
/*{Protheus.doc} LJ741Dep
Gravacao da Tabela Intermediaria MEY

@param cWSName	WebService para a importacao                 
@param cMetodo 	Metodo para a importacao                         
@param cXML 	XML que ira gerar o cadastro
@param cMsgProc	Mensagem de erro no processo.                  

@author Carlos.Gorgulho
@since 11/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ741Dep(aEstrutura,aCpoProc,aMatriz,nLenMat,nDepend,oEstrPai,oXML)

Local aArea			:= GetArea()	// Armazena ultima area utilizada
Local bEstrutura	:= Nil
Local oEstrDep     	:= Nil
Local nLenEstr     	:= 0
Local nFor      	:= 0
Local oEstrNow     	:= Nil
Local bCondicao    	:= Nil
Local bBloco       	:= Nil
Local xValor       	:= Nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta bloco para preencher a estrutura ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bEstrutura	:= &( "{|xx| " + Alltrim(aEstrutura[nDepend]) + " }" )
oEstrDep	:= Eval(bEstrutura, oEstrPai)

nLenEstr	:= 1

nLenDep	 	:= Len(aMatriz[nLenMat])

If  (ValType(oEstrDep) == "A")
	nLenEstr := Len(oEstrDep)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona no array as estrutura dependente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aMatriz[nLenMat][nLenDep]) != nLenEstr
	
	For nFor := 1 to nLenEstr
		aADD(aMatriz[nLenMat][nLenDep],{})
	Next nFor   

EndIf
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Uma estrutura pode ser um objeto ou matriz de objetos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to nLenEstr

	If (ValType(oEstrDep) == "A")
    	oEstrNow := oEstrDep[nFor]
    Else	
    	oEstrNow := oEstrDep
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona no array aMatriz a posicao do dependente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			    
	bCondicao := &( "{|yy,xx,zz| " + Alltrim(aCpoProc[6]) + " }" )

	If Empty(aCpoProc[6]) .OR. Eval(bCondicao,oEstrPai,oXML,oEstrNow)
			        	
		bBloco := &('{|yy,xx,zz| ' + Alltrim(aCpoProc[5]) + ' }')
		xValor := Eval(bBloco, oEstrPai,oXML,oEstrNow)
				    
		Aadd(aMatriz[nLenMat][nLenDep][nFor], { Alltrim(aCpoProc[4]), xValor, bBloco, aCpoProc[7]})

	EndIf 
	                    
Next nFor
			    
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SyntVerErro ³ Autor ³ Vendas Clientes       ³ Data ³ 18/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Varejo	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SyntVerErro(e)

Local lRet 		 := .F. 
Local cTextoErro := ""

If e:gencode > 0  
    
//	LjGravaLog( .T., "INTSYNT", Replicate("*", 40))
//	LjGravaLog( .T., "INTSYNT", "DESCRIPTION:" + e:DESCRIPTION)				
//	LjGravaLog( .T., "INTSYNT", "ERRORSTACK:" + e:ERRORSTACK)				
//	LjGravaLog( .T., "INTSYNT", Replicate("*", 40))
    
    cTextoErro := "DESCRIPTION: " + e:DESCRIPTION + Chr(10)+Chr(13)
    cTextoErro += "ERRORSTACK:" + Chr(10)+Chr(13)  
    cTextoErro += e:ERRORSTACK
    
	Conout("LOJA741 - ERRORAUTO: " +chr(10)+ AllToChar(cTextoErro))	
	
	lRet:=.T.
	
EndIf

Return lRet
