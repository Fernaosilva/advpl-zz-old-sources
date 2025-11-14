#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

MAIN Function fTESTE02()

	SmUMov020()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmUMov020 บ Autor ณ Antonio C Ferreira บ Data ณ  30/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento de job para gerar intermediaria de Exportacaoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณlSMJob - Se esta executando via Job ou pelo Protheus.       บฑฑ
ฑฑบ          ณcSMEmpresa - Codigo da Empresa para a preparacao do ambienteบฑฑ
ฑฑบ          ณcSMFilial - Codigo da Filial para a preparacao do ambiente  บฑฑ
ฑฑบ          ณcSMTarefa - Grupo de tarefa de execucao dos webservices.    บฑฑ
ฑฑบ          ณcSMJob - Nome do Job que esta executando a rotina.          บฑฑ
ฑฑบ          ณcSMIntervalo - Intervalo para a execucao da rotina.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SmUMov020(lSMJob, cSMEmpresa, cSMFilial, cSMJob, cSMIntervalo, nRecno)
	Local lOk        := .T.      //Retorna falso caso ocorra algum erro na execucao.
	Local cArq       := ""       //Nome do arquivo que ira gerar no diretorio system do Protheus para o controle do tempo de execucao

	Local lDepurar   := (Type("cFilAnt") == "U")   //Se esta sendo depurado pelo DevStudio ou esta executando pelo Protheus.

	DEFAULT lSMJob     	:= "F"
	DEFAULT cSMEmpresa 	:= "01"
	DEFAULT cSMFilial  	:= "01"
	DEFAULT cSMJob     	:= "JOB02"
	DEFAULT cSMIntervalo:= "02:00"
                
	cArq   := cSMJob+".tmp"

	lSMJob := (lSMJob == "T")  //Passa para valor logico.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o intervalo venceu para poder executar o job.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  lSMJob .And. !( Sm010UExec(cArq, cSMIntervalo) )
		Return .T.  //Cancela a execucao antes de preparar o ambiente.
	EndIf

	ConOut("SmUMov020: " + "Iniciando processamento de Exportacao")
	ConOut("SmUMov020: " + "Transmicao para o uMov-me"  + " - " +  "Job: " + cSMJob + " - " + Time())

	Begin Sequence
	
	//Prepara o ambiente para o JOB
		If  lSMJob .Or. lDepurar
			SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)

			ConOut("SmUMov020: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
        
			If  (Select("XX1") < 0)
				ConOut("SmUMov020: " + "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial)
				Break
			EndIf
		EndIf
	
		Sm020Expor(nRecno)	//Inicia o processo de exporta็ใo

	End Sequence

	If  lSMJob .Or. lDepurar
	//RpcClearEnv()
          
		If  lSMJob .And. lOk
			SmSysSet(cArq,DtoS(Date())+','+Time())
		EndIf
	EndIf

	ConOut("SmUMov020: " + "Finalizando o processo de exportacao para uMov-me" + " - " + Time())  //

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020Expor บ Autor ณ Antonio C Ferreira บ Data ณ  30/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao responsavel pela geracao da tabela intermediaria de บฑฑ
ฑฑบ          ณ Exportacao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function Sm020Expor(nRecno, cMensagem)

	Local nA             := 0   //Variaval contadora do For/Next
	Local nP             := 0   //Posicao na matriz de estutura de exportacao.
	Local nTam           := 0   //Tamanho da matriz de estrutura
	Local cEntidade      := ""  //Codigo da configuracao/Entidade.
	Local cVersao        := ""  //Caso a entidade se repita, o registro sera diferenciado pela versao.
	Local cAlias         := ""  //Tabela que esta sendo exportada.
	Local nIndice        := 0   //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	Local cSeek          := ""  //Chave para posicionar no registro do cadastro a ser exportado
	Local cIntermediaria := ""  //Codigo da intermediaria
	Local aStru          := {}  //Estrutura com os campos para exportacao. Ex. {{"001"/*Entidade*/,"34"/*Incluir/Alterar*/,{{"alternativeidentifier"/*Tag uMov-me*/,"A1_PESSOA"/*Campo First*/,""/*Expressao ou XML*/},{"description",...}}},{"001","5"/*Exclusao*/,{...}}}
	Local cManutencao    := ""  //Se ira realizar uma inclusao, alteracao ou exclusao na exportacao.
	Local cXML           := ""  //XML para envio.
	Local cMetodo        := ""  //Metodo utilizado para exportar para o uMov-me
	Local lOk            := .T. //Se o token esta ok, irแ processar a exporta็ใo.
	Local cToken         := ""  //Token para integracao com o ambiente do cliente no uMov-me.
	Local oJSON          := nil //Objeto JSON
	Local lEnviou        := .F. //Confirma se os dados foram exportados
	Local cUMOVID        := ""  //ID retornado pelo uMov-me apos a exportacao dos dados
	Local cCmpID         := ""  //Campo da Entidade para gravacao do ID do uMov-me correspondente.
	Local cCmpEXP        := ""  //Campo da Entidade que indica se o registro foi exportado.
	Local cFuncao        := ""  //Existencia de uma funcao para processar apos o envio da exportacao para o uMov-me.
	Local bFuncao        := nil //Execucao da funcao para processar apos o envio da exportacao para o uMov-me.
	Local aFunArea       := nil //Salva a area antes de chamar a funcao
	Local lAborta        := .F. //Abortar o processo se perder a conexao com a internet
	Local cUrl           := ""  //Url para testar a conexao com o uMov-me
	Local oRet           := nil //Retorno da conexao com o uMov-me.
	Local aError         := {}  //Matriz do retorno de erro com a conexao do uMov-me.
	Local oRestClient    := SmRestClient():New("http://api.umov.me/CenterWeb/api")
	Local bOldError      := ErrorBlock( {|x| Sm020VErro(x, @cMensagem) } ) // controla o erro de execucao.

	cMensagem      := ""  //Os retornos logicos das funcoes serao baseadas nesta variavel.

//--------------------------- Obter o TOKEN do ambiente do cliente ----------------------------

	If  !( Sm020UToken(@oJSON, @cToken, @cMensagem) )
		Sm020Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cSeek, ""/*XML*/, cMensagem)
		Return .F.
	EndIf

//---------- Verifica a conexao com o uMov-me -------------------------------------------------
    
	cUrl := cToken+"/subGroup.xml"

	If  Empty(oRet := oRestClient:Get(cUrl,, @aError))
		ConOut("SmUMov020: Sm020Expor: Problema com a conexao com o uMov-me: Codigo: " + Alltrim(aError[1]) + " Mensagem: " + Alltrim(aError[2]))
		Return .F.
	EndIf
    
//--------------------------- Exportacao -----------------------------------------------------

	ChkFile("SZH")

	DbSelectArea("SZH")
	DbSetOrder(2) //ZH_FILIAL+ZH_STATUS+ZH_CODIGO

	If Empty(nRecno)
		DbGoTop()
	Else
		DbGoto(nRecno)
	//Se o recno estava definido, foi um tentativa manual. Neste caso, se o registro tem erro ele ้ marcado para corre็ใo
	//para ser executado novamente
		If SZH->ZH_STATUS == "9" .And. SoftLock("SZH")
			SZH->ZH_STATUS := "1"
			SZH->(MsUnlock())
		Endif
	EndIf

//Nivel dos cadastros
	Do  While !( lAborta ) .And. !( Eof() ) .And. (ZH_FILIAL+ZH_STATUS == xFilial("SZH")+"1")

	lEnviou        := .F.                //Confirma se os dados foram exportados
	cMensagem      := ""                 //Zera para o novo processo de exportacao.

	cIntermediaria := ZH_CODIGO          //Codigo da intermediaria.
	cEntidade      := ZH_ENTIDAD         //Codigo da configuracao/Entidade.
	cVersao        := ZH_VERSAO          //Caso a entidade se repita, o registro sera diferenciado pela versao.
	cAlias         := ZH_TABELA          //Tabela a ser exportada
	nIndice        := ZH_INDICE          //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	cSeek          := Alltrim(ZH_VCHAVE) //Chave para posicionar no registro do cadastro a ser exportado.
	cManutencao    := ZH_MANUTEN         //Opcao de manutencao referente ao uMov-me (3-Inclusao, 4-Alteracao, 5-Exclusao)
	cMetodo        := ""                 //Metodo utilizado para exportar para o uMov-me
	cXML           := ""                 //Dados da exportacao
	cMetCustom     := ""                 //Metodo utilizado para exportar os dados dos campos customizados no uMov-me.
	cXMLCustom     := ""                 //Dados dos campos customizados da exportacao
	cUMOVID        := ""                 //ID retornado pelo uMov-me apos a exportacao dos dados
	cCmpID         := ""                 //Campo da Entidade para gravacao do ID do uMov-me correspondente.
	cCmpEXP        := ""                 //Campo da Entidade que indica se o registro foi exportado.
	cFuncao        := ""                 //Existencia de uma funcao para processar apos o envio da exportacao para o uMov-me.
	bFuncao        := nil                //Execucao da funcao para processar apos o envio da exportacao para o uMov-me.

	Begin Sequence
    
		If  !( SoftLock("SZH") )
			Break  //Se nao conseguir travar o registro, passa para o proximo
		EndIf

       //Verifica se a matriz ja contem a entidade.
		nP := Ascan(aStru, {|x| (x[1] == cEntidade) .And. (cManutencao $ x[2]) })
    
       //Monta a estrutura generica para montar os XMLs uma unica vez para a Entidade.
		If  (nP <= 0) .And. !( Sm020Stru(cEntidade, cVersao, cToken, @aStru, @cMensagem) )
			Break
		Else
    	
			nP := Ascan(aStru, {|x| (x[1] == cEntidade) .And. (cManutencao $ x[2]) })
    	
			nTam := Len(aStru[nP][4])
        
           //Verifica se existe uma funcao.
			For nA := 1 to nTam
        
				If  (Upper(aStru[nP][4][nA][1]) == "FUNCAO")
					cFuncao := aStru[nP][4][nA][2]
					Exit
				EndIf
            
			Next nA
    	    
		EndIf
    	
    	//Monta o XML de cada registro da Entidade.
		If  !( Sm020XML(oRestClient, cToken, cEntidade, cAlias, nIndice, cSeek, cIntermediaria, cManutencao, aStru, oJSON, @cCmpID, @cCmpEXP, @cMetodo, @cXML, @cMetCustom, @cXMLCustom, @cMensagem) ) .Or.;
				Empty(cXML) //Se nao conseguiu travar a entidade, passa para o proximo.
			Break
		EndIf
    	
       //Envia para o uMov-me.        
		lEnviou := Sm020Enviar(oRestClient, cToken, cMetodo, cXML, cMetCustom, cXMLCustom, @cUMOVID, @cMensagem)
       
		If  !( lEnviou ) .And. (cMensagem == "503")
			cMensagem := ""
			lAborta   := .T.  //Abortar o processo
			Break
		EndIf
       
	End Sequence
    
	DbSelectArea("SZH")
    
	If  !( Empty(cMensagem) )
        //Gera o log de erro da integracao.
		Sm020Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cSeek, cXML, cMensagem)
		If Empty(nRecno)
			DbGoTop()  //Se gerou log ira para o fim do arquivo do indice, reposiciona no primeiro pendente.
			Loop
		Else
			Exit
		EndIf
	EndIf
    
    //Se exportou, retrava os registros para garantir a gravacao do encerramento.
	If  lEnviou .And. SoftLock("SZH") .And. (cAlias)->( SoftLock(cAlias) )
    
		SZH->ZH_UMOVID  := cUMOVID
		SZH->ZH_DPROCES := Date()
		SZH->ZH_HPROCES := Time()
		SZH->ZH_XML     := cXML
		SZH->ZH_STATUS  := "2"  //Exportado
		MsUnLock()

        //Execucao da Funcao apos o envio da exportacao. Permitido apenas uma funcao por entidade/versao.
		If  !( Empty(cFuncao) )
			bFuncao := &("{|| " + cFuncao + "(cEntidade, cAlias, cIntermediaria, cToken, cUMOVID, aStru, cManutencao, @cMensagem) }")
           
			aFunArea := (cAlias)->( GetArea() )
			Eval(bFuncao)
			RestArea(aFunArea)
		EndIf
        
		DbGoTop()  //Primeiro registro pendente ja que o registro atual foi para o fim do arquivo com a mudanca de Status.
	Else
		If  (cAlias)->( Empty(FieldGet(cCmpEXP)) .And. SoftLock(cAlias) )
			(cAlias)->( FieldPut(FieldPos(cCmpEXP), DtoS(Date())) )
			(cAlias)->( MsUnLock() )
		EndIf
            
		MsUnLock()  //Libera a trava do inicio do begin sequence
    
		DbSkip()  //Proxima intermediaria.
	EndIf

	If !Empty(nRecno)
		Exit
	EndIf
EndDo

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020UTokenบ Autor ณ Antonio C Ferreira บ Data ณ  30/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obter o token para integracao com o uMov-me e alguns dados บฑฑ
ฑฑบ          ณ extras referente ao ambiente do cliente.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function Sm020UToken(oJSON, cToken, cMensagem)
	Local cAux           := ""  //variavel auxiliar
	Local cError         := ""  //Mensagem de erro

	cAux := SmSysGet("\system\libControl\tokenkey.dat", .T.)
	If  cAux == nil
		cMensagem := "Arquivo de criptografia do token nao encontrado!"
	Else
		If  !( SmJSON2Obj(cAux, @oJSON, @cError) )
			cMensagem := "Arquivo de criptografia do token invalido! " + cError
		Else
			cToken  := oJSON[#"token"]  //Os demais valores serao obtidos no De/Para da integracao, tipo JSON.
        
			If  Empty(cToken)
				cMensagem := "Token obtido do arquivo de criptografia invalido!"
			EndIf
		EndIf
	EndIf

Return Empty(cMensagem)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm020Stru บ Autor ณ Antonio C Ferreira บ Data ณ  30/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Prepara uma matriz com a estrutura dos campos da integracaoบฑฑ
ฑฑบ          ณ para todos os registros da entidade.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020Stru(cEntidade, cVersao, cToken, aStru, cMensagem)

	Local aArea       := GetArea()
	Local nP1         := 0   //Posicao nivel de Entidade na matriz de integracao.
	Local nP2         := 0   //Posicao do pipe (|) dentro do XML do campo customizado.
	Local cManutencao := ""  //Op็ใo de manuten็ใo (3-Incluir, 4-Alterar ou 5-Excluir).
	Local aCampos     := {}
	Local bExpressao  := nil
	Local cWebService := ""
	Local cMetodo     := ""
	Local cXML        := ""
	Local cUMovID     := ""  //ID da entidade no uMov-me.
	Local cUVerID     := ""  //Metodo para obter o ID da entidade do uMov-me.
	Local cMetInclui  := ""  //Metodo de inclusao no uMov-me.
	Local cMetAltera  := ""  //Metodo de alteracao e exclusใo (desativar) no uMov-me.
	Local cUrl        := ""  //URL para exportacao para uMov-me.
	Local oRestClient := SmRestClient():New("http://api.umov.me/CenterWeb/api")
	Local aError      := {}  //Erro na geracao do objeto JSON
	Local oRet        := nil
	Local aCondicoes  := {}  //Condicoes da tag
	Local cTAG        := ""  //TAG do uMov-me em maiusculo para localizar na SZL-Condicoes da TAG

	cFuncao := ""

	ChkFile("SZD")

	DbSelectArea("SZD")  //Configuracoes das Entidades de exportacao
	DbSetOrder(2) //ZD_FILIAL+ZD_CODIGO+ZD_VERSAO

	ChkFile("SZE")

	DbSelectArea("SZE")  //Campos da integracao da exportacao
	DbSetOrder(1) //ZE_FILIAL+ZE_ENTIDAD+ZE_ORDEM

	DbSeek(xFilial("SZE")+cEntidade)

//Nivel dos cadastros
	Do  While !( Eof() ) .And. (ZE_FILIAL+ZE_ENTIDAD == xFilial("SZE")+cEntidade)

	If  (ZE_STATUS != "1")
		DbSkip()  //Proximo registro caso o atual nao esteja ativo.
		Loop
	EndIf
    
	cManutencao := Alltrim(ZE_OPMANUT)  //Obtem as op็๕es de manuten็ใo
    
	cManutencao := If(cManutencao $ "34", "34", cManutencao)  //Inclusao e alteracao sempre serao linkados.

    //Verifica se a matriz ja contem a entidade na opcao de manutencao (inclusao, alteracao ou exclusao)
	nP1 := Ascan(aStru, {|x| (x[1] == cEntidade) .And. (cManutencao $ x[2])})

	If  (nP1 <= 0)
		cWebService := Alltrim(Posicione("SZD",2,cEntidade+cVersao,"ZD_WEBSERV"))
		//cUMovID     := Alltrim(SZD->ZD_UMOVID)
		cUVerID     := Alltrim(SZD->ZD_UVERID)
		cMetInclui  := Alltrim(SZD->ZD_UINCLUI)
		cMetAltera  := Alltrim(SZD->ZD_UALTERA)
        
		If  (SZD->ZD_TIPO == "2") //Tabela Customizada
			If  Empty(cUVerID)
				cMensagem := "Metodo para obter ID da entidade uMov-me nao cadastrado!"
				Exit
			EndIf
                
			cUrl   := cToken + "/" + cUVerID
			aError := {} //Limpa aError
        
			If  Empty(oRet := oRestClient:Get(cUrl, "", @aError))
				cMensagem := "Problema para obter ID da entidade uMov-me: " + aError[2]
				Exit
			EndIf
                
			cUMovID := oRet:_result:_entries:_entry:_id:TEXT
                
			//ZD_UMOVID ้ sempre atualizado, portanto esse campo se tornou desnecessแrio
			/*If  SZD->( SoftLock("SZD") )
				SZD->ZD_UMOVID := cUMovID
				SZD->( MsUnLock() )
			EndIf*/
            
            //Ajusta os m้todos com o ID da entidade <idE>
			cMetInclui := StrTran(cMetInclui, "<idE>", cUMovID)
			cMetAltera := StrTran(cMetAltera, "<idE>", cUMovID)
		EndIf
        
		aadd(aStru, {cEntidade, cManutencao, {cWebService, cMetInclui, cMetAltera,""/*Metodo Campo Customizado*/}, {}/*Campos Padrao*/, {}/*Campos Customizados*/})
		nP1 := Len(aStru)
	EndIf
    
	aCondicoes  := {}  //Condicoes da tag
    
	Sm020CndTAG(cEntidade, ZE_UTAG, @aCondicoes, @cMensagem)
    
    //Trabalha com a matriz de campos desta entidade X manutencao.
	aCampos := If(ZE_TPUMOV == "2", aStru[nP1][5], aStru[nP1][4])
    
	If  (ZE_TPCAMPO == "1")  //Campo do First
		aadd(aCampos, {Alltrim(ZE_UTAG), Alltrim(ZE_FCAMPO), nil, Alltrim(ZE_OPMANUT), aCondicoes})

	ElseIf  (ZE_TPCAMPO == "2")  //Expressao
		bExpressao := &("{|| " + Alltrim(ZE_EXPRESS) + " }")
		aadd(aCampos, {Alltrim(ZE_UTAG), "EXPRESSAO", bExpressao, Alltrim(ZE_OPMANUT), aCondicoes})

	ElseIf  (ZE_TPCAMPO == "3")  //XML
		//TODO - Para nใo ter que tratar o %25 depois, ้ necessแrio criar, na verdade, um hashmap abaixo, nใo uma string (sem tratar EscapeGet)
		aadd(aCampos, {"XML", "XML", "data="+EscapeGet(Alltrim(ZE_XML)), Alltrim(ZE_OPMANUT), aCondicoes})

	ElseIf  (ZE_TPCAMPO == "4")  //JSON
		aadd(aCampos, {Alltrim(ZE_UTAG), "JSON", Alltrim(ZE_EXPRESS), Alltrim(ZE_OPMANUT), aCondicoes})

	ElseIf  (ZE_TPCAMPO == "5")  //CUSTOMIZADO
		//TODO - Para campos customizados, o xml cadastrado no layout de integra็ใo precisa ser todo convertido para hashmap para nใo tratar %25
		cXML    := Alltrim(ZE_XML)
		nP2     := At("|",cXML)
		cMetodo := Left(cXML,nP2-1)
		//cXML    := StrTran(StrTran(StrTran(SubStr(cXML,nP2+1)," ",""),chr(13)),chr(10)) //Tira os espa็os e os ENTERs do XML
		cXML    := EscapeGet(cXML)  //Converte em Hexa os caracteres de abertura e fechamento de TAGs ("</>") para evitar problema mais pra frente.
        
		aStru[nP1][3][4] := cMetodo  //Salva o link/metodo dos campos customizados que nao se utiliza do <idR> dos campos para envio dos dados.
        
        //Salva o XML para os campos customizados
		aadd(aCampos, {"CUSTOMIZADO", Alltrim(ZE_FCAMPO), Alltrim(cXML), Alltrim(ZE_OPMANUT), aCondicoes})

	ElseIf  (ZE_TPCAMPO == "9")  //FUNCAO
    
		If  !( Empty(cFuncao) )  //Permitido apenas uma funcao por entidade/versao
			cMensagem := "Problema na estrutura: Permitido apenas uma funcao por Entidade! "
			Exit
		EndIf

        //Tira os espa็os e os ENTERs do XML
		cXML    := StrTran(StrTran(StrTran(Alltrim(ZE_XML)," ",""),chr(13)),chr(10))

        //Grava a funcao e o XML que ela possa vir a utilizar
		aadd(aCampos, {"FUNCAO", Alltrim(ZE_EXPRESS), Alltrim(cXML), Alltrim(ZE_OPMANUT), aCondicoes})
        
	EndIf
    
	DbSkip()
EndDo

RestArea(aArea)

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020CndTAGบ Autor ณ Antonio C Ferreira บ Data ณ  03/07/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica as condicoes das TAGs do uMov-me para a Estrutura.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020CndTAG(cEntidade, cUTag, aCondicoes, cMensagem)

	Local aArea       := GetArea()

	aCondicoes := {}
	cUTAG      := Upper(Alltrim(cUTAG))  //Maiuscula para localizar na SZL pois a tag aqui faz parte da chave do indice.

	DbSelectArea("SZL")
	DbSetOrder(1)  //ZL_FILIAL+ZL_ENTIDAD+ZL_UTAG+ZL_ORDEM

	Begin Sequence

      //Caso nao exista condicoes, volta de maos vazias.
		If  !( DbSeek(xFilial("SZL")+cEntidade+cUTag) )
			Break
		EndIf

		Do  While !( Eof() ) .And. (ZL_FILIAL == xFilial("SZL")) .And. (ZL_ENTIDAD == cEntidade) .And. (Upper(Alltrim(ZL_UTAG)) == cUTAG)
          
		If  (ZL_STATUS != "1")    /*Se estiver inativo passa para o proximo!*/
			DbSkip()
			Loop
		EndIf

		If  Empty(ZL_CONDIC)    /*Se nao conter uma condicao passa para o proximo */
			cMensagem := "Condicao da entidade: " + cEntidade + " e Tag: " + cUTAG + " em branco!"
			Break
		EndIf
          
		If   (ZL_TIPO == "1") .And. Empty(ZL_MENSAG) /*Se nao conter a mensagem de erro para condi็ใo obrigatoria */
			cMensagem := "Condicao da entidade: " + cEntidade + " e Tag: " + cUTAG + " com mensagem de log em branco!"
			Break
		EndIf
          
		aadd(aCondicoes, {Alltrim(ZL_OPMANUT), ZL_TIPO, Alltrim(ZL_CONDIC), Alltrim(ZL_MENSAG)})
      
		DbSkip()
	EndDo
    
End Sequence

RestArea(aArea)

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm020XML  บ Autor ณ Antonio C Ferreira บ Data ณ  02/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Enviar as informa็๕es para o uMov-me.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020XML(oRestClient, cToken, cEntidade, cAlias, nIndice, cSeek, cIntermediaria, cManutencao, aStru, oJSON, cCmpID, cCmpEXP, cMetodo, cXML, cMetCustom, cXMLCustom, cMensagem)

	Local aArea       := GetArea()
	Local nA          := 0          //Contador da matriz de aStru
	Local nB          := 0          //Contador da matriz de campos de aStru
	Local nTam1       := Len(aStru) //Tamanho da matriz aStru
	Local nTam2       := 0          //Tamanho da matriz de campos de aStru
	Local aParams     := Array(#)   //Parโmetros Post
	Local aXML        := nil        //Matriz para tratamento dos itens do XML
	Local aZParams    := Array(#)   //Parโmetros Post dos campos customizados
	Local aZXML       := nil        //Matriz para tratamento dos campos customizados dos itens do XML
	Local aZXML2      := nil        //Matriz auxiliar para tratamento dos campos customizados dos itens do XML
	Local cZValor     := ""         //Valor do Campo chave para o metodo dos campos customizados (alternativeIdentifier).
	Local cWebService := ""         //WebService de exportacao
	Local cXAlias     := Right(Alltrim(cAlias),2)
	Local cUmovId
	Local aError
	Local aArrAux
	Local nI

	cCmpID  := cXAlias+'_UMOVID'
	cCmpEXP := cXAlias+'_MSEXP'

	cXML       := ''
	cXMLCustom := ''

	ChkFile(cAlias)
    
	DbSelectArea(cAlias)
	DbSetOrder(nIndice)

	Begin Sequence

		If  !( DbSeek(cSeek) )
			//Desativa o filtro de registros excluํdos, para processar os excluidos
			//Cuidado quando for buscar informacao de outras tabelas pois pode posicionar em registro excluido tambem. 
			SET DELETED OFF
	
			If  !( DbSeek(cSeek) )
				cMensagem := "Registro nao encontrado da Intermediaria: " + cIntermediaria + " da tabela : " + cAlias + " - chave: " + cSeek
				SET DELETED ON
				Break
			EndIf
	
			SET DELETED ON
		EndIf
    
		If  (FieldPos(cCmpID) <= 0)
			cCmpID  := Alltrim(cAlias)+'_UMOVID'  //Campo referente ao ID do uMov-me no registro da tabela a ser exportada.
			cCmpEXP := Alltrim(cAlias)+'_MSEXP'
    
			If  (FieldPos(cCmpID) <= 0)
				cCmpID    := cXAlias+'_UMOVID'
				cMensagem := "Campo " + cCmpID + " nao existente na tabela: " + cAlias
				Break
			EndIf
        
			cXAlias   := Alltrim(cAlias)  //Assum pelo alias completo a raiz dos campos
		EndIf

    //Trava o registro da entidade, caso nao consiga ira ignorar este e processar outra intermediaria.
		If  !( SoftLock(cAlias) )
			Break
		EndIf

		cUmovId := Array(#)
		For nA := 1 to nTam1
			If  (aStru[nA][1] != cEntidade) .Or. !("3" $ aStru[nA][2])
				Loop
			EndIf
			nTam2 := Len(aStru[nA][4])
			For nB := 1 to nTam2
        
				If  !("3" $ aStru[nA][4][nB][4]) .Or.; //Caso nao seja pra esta manutencao...
					(Upper(aStru[nA][4][nB][1]) == "FUNCAO")  //... ou seja uma funcao, passa para o proximo!
					Loop
				ElseIf  (Upper(aStru[nA][4][nB][1]) == "XML")
					Loop
				EndIf
            
            	If Upper(aStru[nA][4][nB][1]) == "ALTERNATIVEIDENTIFIER"
            		cUmovId[#"alternativeIdentifier"] := Alltrim((cAlias)->(&(aStru[nA][4][nB][2])))
    				cUmovId := oRestClient:Get(cToken + "/" + aStru[nA][3][2], cUmovId, @aError)
    				If Empty(aError)
    					aArrAux := GetXmlArr(cUmovId:_result:_entries)
    					For nI := 1 To Len(aArrAux)
		    				If !Empty(XmlChildEx(aArrAux[nI], "_ENTRY"))
		    					cUmovId := GetXmlArr(aArrAux[nI]:_ENTRY)
		    					cUmovId := cUmovId[1]:_ID:TEXT
		    					cManutencao := "4"
		    					Exit
		    				EndIf
		    			Next
		    			If nI > Len(aArrAux)
	    					cUmovId := ""
	    					cManutencao := "3"
	    				EndIf
	    			EndIf
            		Exit
            	EndIf
            
			Next nB

			Exit
		Next

		If ValType(cUmovId) != "C"
			If  (cManutencao == "3"/*Inclusao*/) .And. !( Empty(FieldGet(FieldPos(cCmpID))) )
				cManutencao := "4"  //passa para alteracao ja que ja tem o ID do uMov-me.
			ElseIf  (cManutencao == "4"/*Alteracao*/) .And. Empty(FieldGet(FieldPos(cCmpID)))
				cManutencao := "3"  //passa para inclusao ja que nao tem o ID do uMov-me.
			EndIf
			cUmovId := (cAlias)->(Alltrim(FieldGet(FieldPos(cCmpID))))
		EndIf
    
		aParams[#"data"] := Array(#)
		aXml             := aParams[#"data"]

		aZParams[#"data"] := Array(#)
		aZXml             := aZParams[#"data"]

		For nA := 1 to nTam1
    
			If  (aStru[nA][1] != cEntidade) .Or. !(cManutencao $ aStru[nA][2])
				Loop
			EndIf
    
			cWebService := aStru[nA][3][1]
			cMetodo     := If(cManutencao == "3"/*Inclusao*/, aStru[nA][3][2], aStru[nA][3][3])
        //Substitui pelo id de registro <idR>.
			cMetodo     := Alltrim(StrTran(cMetodo, "<idR>", cUmovId))
    
			aXml[#cWebService]     := Array(#) //Tag do WebService

//----------------------- Campos do padrใo uMov-me ---------------------------------------------------------
        
			nTam2 := Len(aStru[nA][4])
        
        //Obtem as tags dos campos/propriedades padroes.
			For nB := 1 to nTam2
        
				If  !(cManutencao $ aStru[nA][4][nB][4]) .Or.; //Caso nao seja pra esta manutencao...
					(Upper(aStru[nA][4][nB][1]) == "FUNCAO")  //... ou seja uma funcao, passa para o proximo!
					Loop
				ElseIf  (Upper(aStru[nA][4][nB][1]) == "XML")
					cXML := aStru[nA][4][nB][3]  //Obtem o XML e sai do loop.
					Exit
				EndIf
            
				Sm020TAG(cAlias, cWebService, cManutencao, oJSON, aStru[nA][4][nB], @cZValor, @aXml, @cMensagem)
            
			Next nB

//----------------------- Campos customizados do uMov-me --------------------------------------------------        

			If  Empty(cZValor) //Caso nao tenha o campo chave, nao processa campos customizados
				Exit
			EndIf
            
			cMetCustom  := aStru[nA][3][4] /*Metodo do campo customizado*/
			cMetCustom  := SmXmlTran(cMetCustom, "XCODIGOX", EscapeGet(cZValor))
        
			aZXml[#"customFields"] := {}  //Tag do WebService de campos customizados
        
			nTam2 := Len(aStru[nA][5])
        
        //Obtem as tags dos campos/propriedades padroes.
			For nB := 1 to nTam2
        
				If  !(cManutencao $ aStru[nA][5][nB][4]) .Or.; //Caso nao seja pra esta manutencao...
					(Upper(aStru[nA][5][nB][1]) == "FUNCAO")  //... ou seja uma funcao, passa para o proximo!
					Loop
				ElseIf  (aStru[nA][5][nB][1] == "XML")
					cXMLCustom := aStru[nA][5][nB][3]  //Obtem o XML e sai do loop.
					Exit
				EndIf
            
				aZXML2 := Array(#)
            
				Sm020TAG(cAlias, "customField", cManutencao, oJSON, aStru[nA][5][nB], "", @aZXml2, @cMensagem)
            
				aadd(aZXml[#"customFields"], aZXML2)
            
			Next nB
        
//----------------------------------------------------------------------------------------------- 
        
			Exit  //Com os campos na mao, nao precisa passar pelos demais.
        
		Next nA
    
    /*
    cXML := SmObj2Xml(aParams)
    
    ConOut(".")
    ConOut("..")
    ConOut("...")
    ConOut("SmUMov020: Sm020XML: " + cXML)
    ConOut("...")
    ConOut("..")
    ConOut(".")
    */
    
    	//TODO - Se uValor for uma String XML (geralmente quando for customizado), ้ necessแrio transformar em um hashmap para nใo ter que usar o workaround abaixo
		If  Empty(cXML)
			cXML       := StrTran(SmHM2Http(aParams) ,"%25","%")
		EndIf
        
		If  !( Empty(cMetCustom) ) .And. Empty(cXMLCustom)
			cXMLCustom := StrTran(SmHM2Http(aZParams),"%25","%")
		EndIf

	End Sequence

	RestArea(aArea)

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm020TAG  บ Autor ณ Antonio C Ferreira บ Data ณ  02/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obtem o nivel de TAGs separados por ponto (.).             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020TAG(cAlias, cWSAnterior, cManutencao, oJSON, aStru4, cZValor, aXmlAnt, cMensagem)

	Local nA          := 0
	Local aArea       := GetArea()
	Local aTags       := {}
	Local uValor      := nil
	Local cWebService := cWSAnterior
	Local aXml        := aXmlAnt
	Local cTag        := aStru4[1] /*Tag*/
	Local cCampo      := aStru4[2] /*Campo*/
	Local uExpressao  := aStru4[3] /*Expressao*/
	Local nPos        := At(".", cTag)
	Local aCondicoes  := aStru4[5] /*Condicoes da Tag*/
	Local bCondicao   := nil

	Begin Sequence

		If  (nPos > 0)
			aTags := &("{'" + StrTran(cTag,".","','") + "'}")
			cTag  := Alltrim(SubStr(cTag, nPos+1))
        
			aXml               := aXmlAnt[#cWSAnterior]
        
			cWebService        := aTags[1]
        
        //ConOut("ValType(aXml[#cWebService]): " + ValType(aXml[#cWebService]))
        
		EndIf
    
		If  (Len(aTags) > 2)
        //    
        //Enquanto tiver tags separadas por ponto, chama recursivamente ate a tag final.
        //Exemplo: Tag: alternativeIdentifier
        //         Tag: teste.description.id
        //         Tag: teste.street.id
        //Resultado: <alternativeIdentifier>C00001</alternativeIdentifier><teste><description><id>TESTE DE CLIENTE XX</id></description><street><id>RUA TESTE, 234</id></street></teste>
        //        

			If  (ValType(aXml[#cWebService]) == 'U')  //Se contem um Ponto (.) na TAG, cria a matriz
				aXml[#cWebService] := Array(#) //nivel da nova tag
			EndIf

			Sm020TAG(cAlias, cWebService, oJSON, aStru4, @cZValor, @aXml, @cMensagem)
			Break
		EndIf

//------------------------- Obtem o Valor da TAG ----------------------------------------------
		If  (cCampo == "JSON")
    
			uValor := oJSON[#uExpressao]
			If  (uValor == Nil)
				cMensagem := "Valor JSON da Tag: " + cTag + " invalido!"
				Break
			EndIf
        
		ElseIf  (cCampo == "EXPRESSAO")
    
			uValor := (cAlias)->( Eval(uExpressao) )
        
			uValor := If(Valtype(uValor)=="C", Alltrim(uValor), uValor)
    
		ElseIf  (cTag == "CUSTOMIZADO")
    
			uValor := (cAlias)->(FieldGet(FieldPos(cCampo)))
        
			If  (ValType(uValor)=="N")
				uValor := Alltrim(StrTran(Transform(uValor, "999999999.99"),",","."))
			ElseIf  (ValType(uValor)=="D")
				uValor := DtoC("99/99/99")
			Else
				uValor := Alltrim(uValor)
				While Len(uValor) > 0 .And. Right(uValor, 1) $ CRLF
					uValor := Left(uValor, Len(uValor) - 1)
				End
			EndIf

		Else
    
			uValor := Alltrim( (cAlias)->(FieldGet(FieldPos(cCampo))) )
			uValor := If(ValType(uValor)=="C", Alltrim(uValor), uValor) //Se caractere retira os espa็os.
                
		EndIf

//------------------------- Verifica se o Valor da TAG atende as condicoes da TAG ----------------------------------------
    
    //Estrutura do aCondicoes => {Alltrim(ZL_OPMANUT), ZL_TIPO, Alltrim(ZL_CONDIC), Alltrim(ZL_MENSAG)}
    
		For nA := 1 to Len(aCondicoes)
        
			If  !(cManutencao $ aCondicoes[nA][1])  //Se nao for pra esta manutencao, passa para o proximo!
				Loop
			EndIf
        
			bCondicao := &("{|XVALORX| " + aCondicoes[nA][3] + "}") //Cria o codblock da condicao
        
			If   (Empty(uValor) .And. cTag == "CUSTOMIZADO") .Or. !( Eval(bCondicao, uValor) )
            
				If  (aCondicoes[nA][2] == "1") //Se for obrigatorio e retornou falso...
					cMensagem := aCondicoes[nA][4] //...gera log de erro!
				EndIf
            
				Break  //Nใo adiciona esta TAG
            
			EndIf
             
		Next nA
    
//------------------------- Adicona a TAG e seu Valor ----------------------------------------
    
		If  (nPos > 0)  //Se contem um Ponto (.) na TAG, cria a matriz
			If  (ValType(aXml[#cWebService]) == 'U')
				aXml[#cWebService] := Array(#) //nivel da nova tag
			EndIf
		EndIf
        
		//TODO - Se uValor for uma String XML (geralmente quando for customizado), ้ necessแrio transformar em um hashmap para nใo ter que usar o workaround abaixo
		uValor := IIF(ValType(uValor) == "C", StrTran(uValor, "%", "%25"), uValor)
		If  (cTag == "CUSTOMIZADO")
			aXml[#cWebService] := SmXmlTran(uExpressao        ,"XCAMPOX",cCampo)
			aXml[#cWebService] := SmXmlTran(aXml[#cWebService],"XVALORX",uValor)
		Else
			aXml[#cWebService, cTag] := uValor
		EndIf
    
//------------------------- Campo chave -------------------------------------------------------
    
		If  (Upper(cTag) == "ALTERNATIVEIDENTIFIER")
			cZValor := uValor //Obtem o campo chave para o metodo dos campos customizados
		EndIf

	End Sequence

	RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020Enviarบ Autor ณ Antonio C Ferreira บ Data ณ  10/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Enviar as informa็๕es para o uMov-me.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020Enviar(oRestClient, cToken, cMetodo, cXML, cMetCustom, cXMLCustom, cUMOVID, cMensagem)

	Local aArea       := GetArea()
	Local cUrl        := ""
	Local aError      := {}  //Erro na geracao do objeto JSON
	Local oRet        := nil

	Begin Sequence

		cUrl := cToken + "/" + cMetodo

		aError := {} //Limpa aError
        cXML := EncodeUTF8(cXML)
		If  Empty(oRet := oRestClient:Post(cUrl,, cXML, @aError))
			If  (aError[1] == "503")  //Nao conseguiu conectar com a internet
				cMensagem := "503"
			Else
				cMensagem := "Problema para exportar os dados: " + aError[2]
			EndIf
            
			Break
		EndIf
    
		cUMOVID := oRet:_result:_resourceid:TEXT

    //Campos Customizados
		If  !( Empty(cMetCustom) ) .And. !( Empty(cXMLCustom) )

			cUrl := cToken + "/" + cMetCustom
			cXMLCustom := EncodeUTF8(cXMLCustom)
			If  Empty(oRet := oRestClient:Post(cUrl,, cXMLCustom, @aError))
				cMensagem := "Problema para exportar os dados dos campos customizados: " + aError[2]
				Break
			EndIf
		EndIf
    
	End Sequence

	RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณsCancelaTarefaบ Autor ณ GILSON GLEDESบ Data ณ  13/03/15  บ   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se existe o id do vendedor, se nใo cancela a tarefบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function sCancelaTarefa(cUMOVID,cToken)
local cUMOVID2 := cUMOVID
local lret :=.F.

	If  Empty(cUMOVID2)
			//TODO - Se nใo obteve id do vendedor, apagar a tarefa
			//Verifica se ja existe uma tarefa do cliente para alterar, caso contrario, devera criar uma nova!
			cUrl   := cToken + "/schedule.xml?serviceLocal=" + cUMOVID + "&active=true&origin=3"
			aError := {} //Limpa aError
			If  !( Empty(oRet := oRestClient:Get(cUrl, "", @aError)) ) .And. (Type("oRet:_result:_entries:_entry") != "U")
				cUrl := cToken + "/schedule/" + aTail(GetXmlArr(oRet:_result:_entries:_entry)):_id:TEXT + ".xml"
				aError :={}
				cXml := "data=<schedule><active>false</active></schedule>"
				oRestClient:Post(cUrl, "", cXml, @aError)
				lret := .T.
	EndIf
		EndIf
	
Return lret



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetUmovId		  Autor ณ GILSON GLEDESบ Data ณ  13/03/15  บ   ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pega o ID do cliente no UMOVmeบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/


Static Function GetUmovId(oRestClient, cToken, cEntity, cCode, cUmovid, aError)
Local cRet
Local aArrAux
Local nI


//Posiciona no vendedor no SA1 para obter o ID do uMov-me
cRet := Array(#)
cRet[#"alternativeIdentifier"] := cCode
cRet := oRestClient:Get(cToken + "/" + cEntity + ".xml", cUmovId, @aError)
If Empty(aError)
	aArrAux := GetXmlArr(cRet:_result:_entries)
	For nI := 1 To Len(aArrAux)
		If !Empty(XmlChildEx(aArrAux[nI], "_ENTRY"))
			cRet := GetXmlArr(aArrAux[nI]:_ENTRY)
			cRet := cRet[1]:_ID:TEXT
			Exit
		EndIf
	Next
	If nI > Len(aArrAux)
		cRet := ""
	EndIf
EndIf

Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020VErroบ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para processar o erro de execucao das rotinas.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oErro - Objeto com a mensagem de erro de execucao          บฑฑ
ฑฑบ          ณ cMensagem - Mensagem de erro do processo, ira gerar Log.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function Sm020VErro(oErro, cMensagem)
Local lRet       := .F.
Default oErro     := nil
Default cMensagem := ""

If SmErrChkFile(oErro)
	lRet := .T.
Else
	If  (ValType(oErro) != "O") .Or. (oErro:gencode <= 0)
		cMensagem := "Processo de geracao da intermediaria de exportacao interrompido por erro desconhecido!"
	Else
		cMensagem += "CODIGO DO ERRO:" + oErro:ERRORSTACK + CRLF        //
		cMensagem += "DESCRICAO DO ERRO:" + oErro:DESCRIPTION              //
	EndIf
	Break
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm020Log  บ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Log de erro da integracao                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cXML, cMensagem)

	Local aArea     := GetArea()
	Local cLogErro  := ""

	ConOut("SmUMov020: Sm020Log: Mensagem: " + cMensagem)

	ChkFile("SZI")

	Begin Sequence
          
		DbSelectArea("SZI")
		DbSetOrder(2) //ZI_FILIAL+ZI_STATUS+ZI_TABELA+ZI_VCHAVE
	
		If  DbSeek(xFilial("SZI")+"1"+cAlias+cVChave)
			Conout("...")
			Conout("SmUMov020: Sm020Log: " + "Log encontrado e nใo gerado novamente na SZI...")     //
			ConOut(cMensagem)
			Conout("...")
			Break
		EndIf

		DbSetOrder(1) //ZI_FILIAL+ZI_CODIGO

		Conout("...")
		ConOut(cMensagem)
		Conout("...")
        	       
		cLogErro  := GetSX8Num("SZI","ZI_CODIGO")
		ConfirmSX8()
      
		SZI->( RecLock("SZI", .T.) )    //Gera a intermediaria de exportacao.
		SZI->ZI_FILIAL  := xFilial("SZI")
		SZI->ZI_STATUS  := "1"  //Pendente
		SZI->ZI_CODIGO  := cLogErro
		SZI->ZI_INTERME := cIntermediaria
		SZI->ZI_DATA    := Date()
		SZI->ZI_HORA    := Time()
		SZI->ZI_ENTIDAD := cEntidade
		SZI->ZI_VERSAO  := cVersao
		SZI->ZI_TABELA  := cAlias
		SZI->ZI_INDICE  := nIndice
		SZI->ZI_VCHAVE  := &(IndexKey(nIndice))
		SZI->ZI_MENSAG  := cMensagem
		SZI->( MsUnLock() )
    
		If  !( Empty(cIntermediaria) )
			SZH->ZH_STATUS  := "9"       //Erro
			SZH->ZH_LOGERRO := cLogErro  //Relaciona o log de erro na intermediaria.
			SZH->ZH_DPROCES := Date()
			SZH->ZH_HPROCES := Time()
			SZH->ZH_XML     := cXML
			SZH->( MsUnLock() )
		EndIf

	End Sequence

	RestArea(aArea)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm020Tarefaบ Autor ณ Antonio C Ferreira บ Data ณ  24/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para gerar a tarefa para o agente apos a exportacao บฑฑ
ฑฑบ          ณ do cliente.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm020Tarefa(cEntidade, cAlias, cIntermediaria, cToken, cUMOVID, aStru, cManutencao, cMensagem)

	Local aArea       := GetArea()
	Local aAreaSA1    := SA1->(GetArea())
	Local cXml
	Local nA          := 0
	Local nP          := 0
	Local nTam        := 0
	Local cXML        := ""
	Local cUMOVID2    := ""
	Local oRestClient := SmRestClient():New("http://api.umov.me/CenterWeb/api")
	Local aError      := {}  //Erro na geracao do objeto JSON
	Local aArrAux
	Local cVend
	Local nI
	Local lCancelaTarefa :=.F.
	Private oRet      := nil  //Private para pode testar na funcao Type()

	Begin Sequence

    //Posiciona no vendedor no SA1 para obter o ID do uMov-me
		cVend := SA1->A1_VENDE1
    
		If Empty(cVend)
			id = 0			
			//TODO - C๓digo para apagar a tarefa
			lCancelaTarefa := sCancelaTarefa(cUMOVID, cToken)
			
			
			Break
		EndIf
    
		cUmovId2 := GetUmovId(oRestClient, cToken, "agent", Alltrim(Posicione("SA1",1, cVend,"A1_PESSOA")))
		RestArea(aAreaSA1) //Volta ao cliente no SA1
    
		If  Empty(cUMOVID2)
			//TODO - Se nใo obteve id do vendedor, apagar a tarefa
			//Verifica se ja existe uma tarefa do cliente para alterar, caso contrario, devera criar uma nova!
			cUrl   := cToken + "/schedule.xml?serviceLocal=" + cUMOVID + "&active=true&origin=3"
			aError := {} //Limpa aError
			If  !( Empty(oRet := oRestClient:Get(cUrl, "", @aError)) ) .And. (Type("oRet:_result:_entries:_entry") != "U")
				cUrl := cToken + "/schedule/" + aTail(GetXmlArr(oRet:_result:_entries:_entry)):_id:TEXT + ".xml"
				aError :={}
				cXml := "data=<schedule><active>false</active></schedule>"
				oRestClient:Post(cUrl, "", cXml, @aError)
			EndIf



			Conout("SmUMov020: Sm020Tarefa: Sem o ID do vendedor cadastrado nao gera a tarefa! Cancelado o processamento desta funcao!")
			Break  //Sem o ID do Vendedor nao gera a tarefa
		EndIf
    
		nP := Ascan(aStru, {|x| (x[1] == cEntidade) .And. (cManutencao $ x[2]) })
    	
		nTam := Len(aStru[nP][4])
        
    //Verifica se existe uma funcao.
		For nA := 1 to nTam
        
			If  (Upper(aStru[nP][4][nA][1]) == "FUNCAO")
				cXML := aStru[nP][4][nA][3]
				Exit
			EndIf
            
		Next nA
    
		If  Empty(cXML)
			Conout("SmUMov020: Sm020Tarefa: Sem o XML cadastrado nao gera a tarefa! Cancelado o processamento desta funcao!")
			Break
		EndIf
    
		cXML := SmXmlTran(cXML,"XIDVENDEDORX",cUMOVID2)
		cXML := SmXmlTran(cXML,"XIDCLIENTEX" ,cUMOVID )
		cXML := SmXmlTran(cXML,"XDATAX"      ,Transform(DtoS(Date()),"@R 9999-99-99") )
		cXML := SmXmlTran(cXML,"XHORAX"      ,Left(Time(),5) )
    
		cXML := "data=" + EscapeGet(cXML)
    
    //Verifica se ja existe uma tarefa do cliente para alterar, caso contrario, devera criar uma nova!
		cUrl   := cToken + "/schedule.xml?serviceLocal=" + cUMOVID + "&active=true&origin=3"
		aError := {} //Limpa aError
       
		If  !( Empty(oRet := oRestClient:Get(cUrl, "", @aError)) ) .And. (Type("oRet:_result:_entries:_entry") != "U")
			cUrl := cToken + "/schedule/" + aTail(GetXmlArr(oRet:_result:_entries:_entry)):_id:TEXT + ".xml"
		Else
			cUrl := cToken + "/schedule.xml"
		EndIf

		aError := {} //Limpa aError
        cXML := EncodeUTF8(cXML)
		If  Empty(oRet := oRestClient:Post(cUrl,, cXML, @aError))
			ConOut("SmUMov020: Sm020Tarefa: Problema para criar a tarefa: " + aError[2])
			Break
		EndIf
    
		If  !( Empty(oRet:_result:_resourceid:TEXT) )
			ConOut("SmUMov020: Sm020Tarefa: Tarefa criada com sucesso ID uMov-me: " + oRet:_result:_resourceid:TEXT)
		EndIf
    
	End Sequence

	RestArea(aAreaSA1)
	RestArea(aArea)

Return Empty(cMensagem)

Function Sm020Foto(cEntidade, cAlias, cIntermediaria, cToken, cUMOVID, aStru, cManutencao, cMensagem)
Local oLicense   := SmGetLicense()
Local cUrl       := Alltrim(GetMV("MV_URLSAAS"))
Local cIntermed
Local lRet
Local cCont
Local cErro
Local cCodEnt
Local cTimeStamp
Local cNTimeStamp
Local aArqs
Local cFoto
Local oWS

Begin Sequence

If cAlias == "SB1"
	cFoto := SB1->B1_BITMAP
	cTimeStamp := SB1->B1_IMGDTHR
	cCodEnt := SB1->B1_CODPROD
Else
	Break
EndIf

If Empty(cFoto) //Nใo tem foto
	Break
EndIf

If !SmSysFind(cFoto) //O arquivo apontado nใo existe
	Break
EndIf

cNTimeStamp := SmSysDate(cFoto)
If cTimeStamp >= cNTimeStamp
	Break
EndIf

cExt := JustExt(cFoto)
cFoto := SmSysGet(cFoto)

oWS := WSSAAS():New()
oWS:owsuMovImage:cCNPJ     := oLicense:GetCNPJ()
If cAlias == "SB1"
	oWS:owsuMovImage:cEntidade := "item"
EndIf
oWS:owsuMovImage:cCodigo := cCodEnt
oWS:owsuMovImage:cImage := cFoto
oWS:owsuMovImage:cExt := cExt
If !Empty(cUrl)
	If Right(cUrl, 1) != "/"
		cUrl += "/"
	EndIf
	oWS:_URL := cURL + "ws/SAAS.apw"
EndIf

If Empty(oWS:SenduMovImage())
	cMensagem := "Problemas ao enviar a imagem:" + CRLF
	If  !( Empty(cErro := GetWSCError(3)) ) .Or. !( Empty(cErro := GetWSCError(1)) )
		cMensagem += SubStr( cErro, At(":", cErro) + 1)
	Else
		cMensagem += "Servi็o indisponํvel no momento. Por favor, tente mais tarde."
	EndIf
ElseIf (cCont := oWS:cSenduMovImageResult) != "ok!"
	oWS:oWSuMovImgChk:cCNPJ := oLicense:GetCNPJ()
	oWS:oWSuMovImgChk:cCodigo := cCont
	If cAlias == "SB1"
		oWS:oWSuMovImgChk:cEntidade := "item"
	EndIf
	While !Empty(lRet := oWS:ChkuMovImage()) .And. oWS:cChkuMovImageResult == "Processando..."
		Sleep(100)
	End
	If Empty(lRet)
		cMensagem := "Problemas ao enviar a imagem:" + CRLF
		If  !( Empty(cErro := GetWSCError(3)) ) .Or. !( Empty(cErro := GetWSCError(1)) )
			cMensagem += SubStr( cErro, At(":", cErro) + 1)
		Else
			cMensagem += "Servi็o indisponํvel no momento. Por favor, tente mais tarde."
		EndIf
	EndIf
EndIf

End Sequence

If Empty(cMensagem) .And. cAlias == "SB1"
	cIntermed := SB1->B1_MSEXP
	RecLock(cAlias)
	SB1->B1_MSEXP := cIntermed
	SB1->B1_IMGDTHR := cNTimeStamp
	MSUnlock()
EndIf

Return Empty(cMensagem)



