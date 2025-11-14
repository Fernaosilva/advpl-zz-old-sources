#INCLUDE 'Protheus.ch'
#INCLUDE 'STBCOSTUMERSELECTION.CH'

//-------------------------------------------------------------------
/*{Protheus.doc} STBGetClient
Funcao responsavel pela busca de clientes

@param		cKey FILIAL + CGC
@param		nKeyType Tipo de pesquisa 
@param		aFieldsDetail  Campos para retorno 
@author 	Varejo
@since 	23/01/2015
@version 	11.80

*/
//-------------------------------------------------------------------

Function STBGetClient(cKey , nKeyType , aFieldsDetail)

Local aDadosCli       	:= {} 							// Array de dados do cliente
Local aParam          	:= {} 							// Array de parametros
Local uResult         	:= Nil							// Resultado generico

DEFAULT cKey          	:= ""
DEFAULT nKeyType      	:= 0
DEFAULT aFieldsDetail 	:= {}

// Busca de Clientes via STBRemoteExecute
aParam 	:= {;
					cKey,;
					nKeyType,;
					aFieldsDetail,;
					.T.;
				}
If !STBRemoteExecute("STDSearchCostumer", aParam,,, @uResult)
	// Tratamento do erro de conexao
	STFMessage(ProcName(), "ALERT", STR0001 )  //Por falta de comunicação com o Back-Office, será selecionado o cliente padrão.
	STFShowMessage(ProcName())
Else
	aDadosCli := uResult
EndIf 

Return aDadosCli


//-------------------------------------------------------------------
/*{Protheus.doc} STBFindClient
Funcao responsavel por buscar clientes pelo CGC e cadastrar caso não exista

@param		Chave de busca
@param		Indice de Busca
@param		lValidFields - Valida campos
@param		cSitua - Situa ao incluir cliente    
@author 	Varejo
@since 	23/01/2015
@version 	11.80
@return	aRetClient[1] retorna informções do cliente
			aRecno[2] retorno Recno da busca

*/
//-------------------------------------------------------------------
Function STBFindClient( cKey , nIndiceBusca , lValidFields ,cSitua )

Local aCamposBusca 	:= {}//Campos para resultado da busca
Local aCustomers 		:= {}//Dados do cliente
Local aRecno 			:= {}//array com Recnos do resultado da busca 
Local aRetClient		:= {}//Array com cliente encontrados formatado:  NOME / COD / CGC
Local aRetPE			:= {}//Array com retorno do ponto de entrada 'STSELFIELD'
Local nI				:= 1
Local lA1_CLIFUN		:= SA1->(ColumnPos("A1_CLIFUN")) > 0  //Importante: esta validação deve ser mantida, pois este campo existe no compatibilizador da 11.80 e não existe no dicionário da 12
Local lAI0_CLIFU		:= AI0->(ColumnPos("AI0_CLIFUN")) > 0 //Foi protegido este campo pois este programa vai subir na release 12.1.16 e campo na posterior

Default cKey 				:= ""
Default nIndiceBusca 	:= 3 //FILIAL + CGC
Default lValidFields    	:= .T.
Default cSitua    		:= "00"

aCamposBusca := {	;
					'A1_COD',;
					'A1_LOJA',;
					'A1_NOME',;
					'A1_NREDUZ',;
					'A1_PESSOA',;
					'A1_CGC',;
					'A1_TIPO',;
					'A1_END',;
					'A1_EST',;
					'A1_MUN',;
					'A1_BAIRRO',;
					'A1_DDD',;
					'A1_TEL',;
					'A1_CEP',;
					'A1_COD_MUN',;
					'A1_MSBLQL',;
                    'A1_DTNASC',;
                    'A1_CEP',;                    
					'A1_FILIAL'} // campos para busca do cliente 

//Ponto de entrada para retornar campos adicionais no aCamposBusca
If ExistBlock("STSELFIELD")
	aRetPE := ExecBlock("STSELFIELD",.F.,.F.,{"SA1"})
EndIf

For nI := 1 To Len(aRetPE)
	aAdd(aCamposBusca, aRetPE[nI])
Next nI									

If lAI0_CLIFU
	aAdd(aCamposBusca, "AI0_CLIFUN")
EndIf
					
If lA1_CLIFUN
	aAdd(aCamposBusca, "A1_CLIFUN")
EndIf

aCustomers := STBGetClient(cKey,nIndiceBusca,aCamposBusca) //pega dados do cliente

If Len(aCustomers) > 0
	
	STIConfCus(	aCustomers[1][1]		,aCustomers[1][2]		,aCustomers[1][3]		,aCustomers[1][4]	,;
					aCustomers[1][5]	,aCustomers[1][6]		,aCustomers[1][7]		,aCustomers[1][8]	,;
					aCustomers[1][9]	,aCustomers[1][10]		,.T.			  		,.F.				,;
					aCustomers[1][11]	,aCustomers[1][12]		,aCustomers[1][13]		,aCamposBusca		,;
					aCustomers			,lValidFields , cSitua ) //Cadastra Cliente 

	aAdd(aRecno,STDCliRecCGC(aCustomers[1][6]))
	
	aRetClient := {AllTrim(aCustomers[1][3])+" / "+AllTrim(aCustomers[1][1])+" / "+AllTrim(aCustomers[1][6])}
EndIf
		

Return {aRetClient,aRecno}



//-------------------------------------------------------------------
/*{Protheus.doc} STBCadCli
Cadastra cliente caso não encontre na base local

@param		array com o orçamento importado
@author 	Varejo
@since 	23/01/2015
@version 	11.80
@return	aRetClient[1] retorna informções do cliente
			aRecno[2] retorno Recno da busca

*/
//-------------------------------------------------------------------
Function STBCadCli(aOrcImp) 

Local aCamposBusca 	:= {}	//Campos para resultado da busca
Local nIndiceBusca 	:= 2 	//FILIAL + COD + LOJA
Local aCustomers 	:= {}	//Dados do cliente
Local cKey			:= ""	//chave para busca
Local cCod 			:= "" 
Local cLoja			:= ""
Local aRetPE		:= {}//Array com retorno do ponto de entrada 'STSELFIELD' 
Local nI 			:= 1 //Contador
Local lA1_CLIFUN	:= SA1->(ColumnPos("A1_CLIFUN")) > 0
Local lAI0_CLIFU	:= AI0->(ColumnPos("AI0_CLIFUN")) > 0 //Foi protegido este campo pois este programa vai subir na release 12.1.16 e campo na posterior


Default aOrcImp 	:= {}

If Len(aOrcImp) > 0
	// Pega o orcamento importado os campos chaves de cliente e loja
	cCod 	:= aOrcImp[1][1][aScan(aOrcImp[1][1], { |x| x[1] == "L1_CLIENTE"})][2]
	cLoja 	:= aOrcImp[1][1][aScan(aOrcImp[1][1], { |x| x[1] == "L1_LOJA"})][2]
		
	If ValType(cCod) <> "C" .OR. ValType(cLoja) <> "C"
		cCod 	:= ""
		cLoja	:= ""
	EndIf	
	cKey := cCod + cLoja
	
	//Verifica se o cliente existe na base local
	If !Empty(cKey) .AND. !STDVerfCadCli(cKey)
	
		// campos para busca do cliente
		aCamposBusca := {	;
							'A1_COD',;
							'A1_LOJA',;
							'A1_NOME',;
							'A1_NREDUZ',;
							'A1_PESSOA',;
							'A1_CGC',;
							'A1_TIPO',;
							'A1_END',;
							'A1_EST',;
							'A1_MUN',;
							'A1_BAIRRO',;
							'A1_DDD',;
							'A1_TEL',;
		                    'A1_DTNASC',;
							'A1_CEP',;                    
							'A1_FILIAL'} // campos para busca do cliente

		//Ponto de entrada para retornar campos adicionais no aCamposBusca
		If ExistBlock("STSELFIELD")
			aRetPE := ExecBlock("STSELFIELD",.F.,.F.,{"SA1"})
		EndIf
		
		For nI := 1 To Len(aRetPE)
			aAdd(aCamposBusca, aRetPE[nI])
		Next nI
						   
		If lAI0_CLIFU
			aAdd(aCamposBusca, "AI0_CLIFUN")
		EndIf
							
		If lA1_CLIFUN
			aAdd(aCamposBusca, "A1_CLIFUN")
		EndIf
		
		//pega dados do cliente na retaguarda
		aCustomers := STBGetClient(cKey,nIndiceBusca,aCamposBusca)
		
		If Len(aCustomers) > 0	
			//Cadastra Cliente no PDV
			STIConfCus(	aCustomers[1][1],	aCustomers[1][2],	aCustomers[1][3],	aCustomers[1][4],;
						aCustomers[1][5],	aCustomers[1][6],	aCustomers[1][7],	aCustomers[1][8],;
						aCustomers[1][9],	aCustomers[1][10], .T.			  	, .F.				,;
						aCustomers[1][11], aCustomers[1][12], aCustomers[1][13] ,aCamposBusca	,;
						aCustomers ) //Cadastra Cliente  
		EndIf					
		
	EndIf
EndIf	

Return

//-------------------------------------------------------------------
/*{Protheus.doc} STBGetCust
Funcao responsavel pela busca de clientes no banco de dados da Retaguarda (Base TOP).

@param		cFil 		Filial a ser realizada a busca.
@param		cNome  		Nome do Cliente a ser pesquisado.
@param		nLimitRegs	Quantidade Limite de registros que se deseja pesquisar. 
@author 	Varejo
@since 		07/05/2015
@version 	11.80
*/
//-------------------------------------------------------------------
Function STBGetCust(cFil, cNome, nLimitRegs)
Local uDados	       	:= {}
Local aParam          	:= {}
Local uResult         	:= Nil
Local aFields 			:= {}
Local aTables 			:= {} 
Local cWhere 				:= ""
Local cOrderBy 			:= ""
Local cPesqNoLike			:= "" //Pesquisa nao like

Default cFil := ""
Default cNome := ""
Default nLimitRegs := 20

cNome := AllTrim(cNome)
cPesqNoLike := cNome

If At(cNome,'*') == 0
	cNome := '*' + cNome + '*'
EndIf

cNome := Replace(cNome,"*","%")

//Monta os campos da query
aFields := {"A1_COD", "A1_LOJA", "A1_NOME" ,"A1_MSBLQL"}

//Tabela da Query
aTables := {"SA1"}

//Monta a Cláusula Where da query
cWhere := "A1_FILIAL = '"+cFil+"' AND "
cWhere += "(A1_NOME LIKE '" + cNome + ;
		   "' OR A1_COD LIKE '" + cNome + ; 
		   "' OR A1_CGC = '" + cPesqNoLike + "') AND " 
cWhere += "D_E_L_E_T_ = ' ' AND A1_MSBLQL <> '1'"

//Monta a Cláusula Order By da query
cOrderBy := "A1_NOME"

// Busca de Clientes via STBRemoteExecute
aParam 	:= {	aFields,;
				aTables,;
				cWhere,;
				cOrderBy,;
				nLimitRegs;
			}
			
If !STBRemoteExecute("STDQueryDB", aParam,,, @uResult)
	// Tratamento do erro de conexao
	uDados := .F.
Else
	uDados := uResult
EndIf 

Return uDados

