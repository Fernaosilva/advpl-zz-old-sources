#Include 'Protheus.ch'

MAIN Function fTESTE04()

SmUMov040()

Return .T.

Function Sm040Integra(lRPC, lShowMsg)
Local oLicense   := SmGetLicense()
Local cAlias := Alias()
Local aRecno
Local cMsg       := ""
Local oActions
Local aRet
Default lRPC     := .F.
Default lShowMsg := .T.

If oLicense:GetMaxMobi() > 0 .And. !Empty(smSysGet("\system\libControl\tokenkey.dat", .T.))
	If lRPC		
		aRecno := { (cAlias)->(Recno()) }
		StartJob("SmuMovImpTr", GetEnvServer(), .F., Left(cFilAnt, 2), SubStr(cFilAnt, 3, 2))
	Else
		FwMSGRun(, {|| cMsg := SmuMovImpTr(,, @aRet) }, "Integrando com servi็o de mobilidade. Por favor aguarde...")
		IF lShowMsg
			If Len(aRet) > 0
				MsgInfo("Os seguintes registros foram importados com sucesso:"+CRLF+Join(aRet, ", "))
			EndIf
			If !Empty(cMsg)
				oActions   := SmActions():New() 
				//Abaixo insira em aActions a็๕es sugeridas, de acordo com o contexto
				If cMsg == "xxxmsgxxx"
					cMsg := "Ocorreu uma falha de conexใo. Isso pode ter ocorrido por um problema com sua Internet ou o servi็o estแ temporariamente indisponํvel. Verifique sua conexใo ou for็ar a importa็ใo mais tarde."
				ElseIf !IsInCallStack("SmUMov060I")
					//TODO - Tratar para que a op็ใo seja exibida apenas se o usuแrio tiver permissใo para acessar a tela de Log de Exporta็ใo 
					oActions:addAction("Acessar Mobilidade - Log de importa็ใo", {|| SmUMov060I() })
				EndIf
				oActions:Execute("INTEGRAวรO COM MOBILIDADE"+CRLF+"Houve problemas na importa็ใo dos registros capturados pelo servi็o de mobilidade. " ;
					+ "Talvez seja necessแrio uma intera็ใo manual para concluir a importa็ใo" ;
					+ CRLF + "Confira abaixo os problemas detectados:" + CRLF + cMsg)
			EndIf
		EndIf 
	EndIf
EndIf

Return cMsg

Function SmuMovImpTr(cSmEmpresa, cSMFilial, aRet)
Local oLogger    := Logger():New("Problemas na importa็ใo de mobilidade")
Local lConnection := .F.
Local cMensagem
Local lSomeOk
Default aRet := {}

If !Empty(cSMEmpresa)
	SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)
	
	ConOut("SmUMov040: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
	
	If  (Select("XX1") < 0)
	    ConOut("SmUMov040: " + "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial)
	    Return "Nใo foi possํvel inicializar o ambiente"
	EndIf
EndIf

If !Sm040Inter(@cMensagem, @lSomeOk)
	lConnection := Empty(cMensagem)
	oLogger:Put("Problemas na comunica็ใo com o servi็o de mobilidade", IIF(lConnection ;
		,	"Ocorreu uma falha de conexใo. Isso pode ter ocorrido por um problema com sua Internet ou o servi็o estแ temporariamente indisponํvel. Verifique sua conexใo ou for็ar a importa็ใo mais tarde." ;
		,	cMensagem))
EndIf

If lSomeOk .And. !Sm050Import(@cMensagem, aRet)
	oLogger:Put("Problemas na importa็ใo dos dados de mobilidade", IIF(Empty(cMensagem) ;
		,	"Ocorreu uma falha de conexใo. Isso pode ter ocorrido por um problema com sua Internet ou o servi็o estแ temporariamente indisponํvel. Verifique sua conexใo ou force o envio de itens pendentes mais tarde." ;
		,	cMensagem))
EndIf

If !lSomeOk .And. lConnection
	cMensagem := "xxxconnxxx"
Else
	cMensagem := oLogger:ToString()
EndIf

Return cMensagem

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmUMov040 บ Autor ณ Antonio C Ferreira บ Data ณ  18/06/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento de job para gerar intermediaria de Importacaoบฑฑ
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
Function SmUMov040(lSMJob, cSMEmpresa, cSMFilial, cSMJob, cSMIntervalo)

Local lOk        := .T.      //Retorna falso caso ocorra algum erro na execucao. 
Local cArq       := ""       //Nome do arquivo que ira gerar no diretorio system do Protheus para o controle do tempo de execucao           

Local lDepurar   := (Type("cFilAnt") == "U")   //Se esta sendo depurado pelo DevStudio ou esta executando pelo Protheus.

DEFAULT lSMJob     	:= "F"
DEFAULT cSMEmpresa 	:= "01"
DEFAULT cSMFilial  	:= "01"
DEFAULT cSMJob     	:= "JOB04"
DEFAULT cSMIntervalo:= "02:00"
                
cArq   := cSMJob+".tmp"

lSMJob := (lSMJob == "T")  //Passa para valor logico.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o intervalo venceu para poder executar o job.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  lSMJob .And. !( SM010UExec(cArq, cSMIntervalo) )
	    Return .T.  //Cancela a execucao antes de preparar o ambiente.
	EndIf    

ConOut("SmUMov040: " + "Iniciando processamento de Importacao ")
ConOut("SmUMov040: " + "Gerando a intermediaria!" + " Job: " + cSMJob + " - " + Time())    //##

Begin Sequence
	
	If  lSMJob .Or. lDepurar
        SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)

        ConOut("SmUMov040: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
        
        If  (Select("XX1") < 0)
            ConOut("SmUMov040: " + "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial)
            Break
        EndIf
/*
		RpcClearEnv()   //Caso tenha algum ambiente em aberto, fechar!
			
		ConOut("SmUMov040: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())  //
		RpcSetType( 3 )  //Nao consome licensas
		If  !( RpcSetEnv( cSMEmpresa, cSMFilial,,,"FIRST","",{"SZF","SZG","SZJ","SZK"} ) )
			ConOut("SmUMov040: " + "Parametros de Empresa e Filial incorretos! Cancelando Execu็ใo!")   //
			lOk := .F.
			Break
		EndIf 
*/			
	EndIf
	
	Sm040Inter()

End Sequence	

If  lSMJob .Or. lDepurar
	//RpcClearEnv()
          
	If  lSMJob .And. lOk
		MemoWrit(cArq,DtoS(Date())+','+Time())
	EndIf	
EndIf

ConOut("SmUMov040: " + "Finalizando o processo da intermediaria de Importacao " + " - " + Time())  //

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm040Inter บ Autor ณ Antonio C Ferreira บ Data ณ  18/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao responsavel pela geracao da tabela intermediaria de บฑฑ
ฑฑบ          ณ Importacao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                                  

STATIC Function Sm040Inter(cMensagem, lSomeOk)

Local cEntidade      := ""  //Codigo da configuracao/Entidade.
Local cAlias         := ""  //Tabela que esta sendo exportada.
Local nIndice        := 0   //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
Local cULista        := ""  //Lista dos registros do uMov-me a serem importados
Local cUDetalhe      := ""  //Detalhe do registro que esta sendo importado do uMov-me.
Local cUConfirma     := ""  //Confirmar para o uMov-me que o registro foi importado.
Local cMensagem      := ""  //Os retornos logicos das funcoes serao baseadas nesta variavel.
Local cToken         := ""  //Token para integracao com o ambiente do cliente no uMov-me.
Local oJSON          := nil //Objeto JSON.
Local cUrl           := ""  //Url para testar a conexao com o uMov-me
Local oRet           := nil //Retorno da conexao com o uMov-me.
Local aError         := {}  //Matriz do retorno de erro com a conexao do uMov-me. 
Local oRestClient    := SmRestClient():New("http://api.umov.me/CenterWeb/api")
Local lRet           := .T.
Local cMsg
Local lOk

lSomeOk := .F.
cMensagem := ""

//--------------------------- Obter o TOKEN do ambiente do cliente ----------------------------

If  !( Sm020UToken(@oJSON, @cToken, @cMensagem) )
	//Nใo tem token nใo faz nada
    Return .F.
EndIf

//---------- Verifica a conexao com o uMov-me -------------------------------------------------
    
    cUrl := cToken+"/subGroup.xml"

    If  Empty(oRet := oRestClient:Get(cUrl,, @aError))
        ConOut("SmUMov040: Sm040Inter: Problema com a conexao com o uMov-me: Codigo: " + Alltrim(aError[1]) + " Mensagem: " + Alltrim(aError[2]))
        Return .F.
    EndIf
    
//--------------------------- Importacao ------------------------------------------------------

ChkFile("SZG")

DbSelectArea("SZG")
DbSetOrder(2) //ZG_FILIAL+ZG_ENTIDAD+ZG_ATRIBUT

ChkFile("SZF")

DbSelectArea("SZF")
DbSetOrder(1) //ZF_FILIAL+ZF_ORDEM+ZF_CODIGO

DbGoTop()

//Nivel dos cadastros
Do  While !( Eof() )

    If  (ZF_STATUS != "1")
        DbSkip()  //Proximo registro caso o atual nao esteja ativo.
        Loop
    EndIf
    
    cEntidade  := ZF_CODIGO            //Codigo da configuracao/Entidade.
    cAlias     := ZF_TABELA            //Tabela a ser exportada
    nIndice    := ZF_INDICE            //Indice para ser gravado na intermediaria para localiza็ใo do registro importado.
    cWSMetodo  := ZF_WEBSERV           //Metodo WS de importacao do uMov-me.
    cULista    := Alltrim(ZF_LISTA)    //Lista dos registros do uMov-me a serem importados
    cUDetalhe  := Alltrim(ZF_DETALHE)  //Detalhe do registro do uMov-me que esta sendo importado.
    cUConfirma := Alltrim(ZF_CONFIRM)  //Confirmar para o uMov-me que o registro foi importado.

    lOk := Sm040Varrer(cEntidade, cAlias, nIndice, cToken, cWSMetodo, cULista, cUDetalhe, cUConfirma, @cMsg)
    If !lOk .And. !Empty(cMsg)
    	If !Empty(cMensagem)
    		cMensagem += CRLF
    	EndIf
    	cMensagem += cMsg
    EndIf
    lSomeOk := lOk .Or. lSomeOk
    lRet := lOk .And. lRet
        
    DbSkip()  //Proximo cadastro.

EndDo

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm040Varrerบ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Varrer o uMov-me para obter os dados e gerar a tabela      บฑฑ
ฑฑบ          ณ intermediaria de Importacao.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                                  

STATIC Function Sm040Varrer(cEntidade, cAlias, nIndice, cToken, cWSMetodo, cULista, cUDetalhe, cUConfirma, cMensagem)

Local nA             := 0
Local nCont          := 0        //Registros encontrados para processamento
Local nGrav          := 0        //Registros efetivamente gravados
Local aArea          := GetArea()
Local cXAlias        := Right(Alltrim(cAlias),2)
Local oRet           := nil      //Objeto com o retorno do metodo uMov-me.
Local oObj           := nil      //Objeto auxiliar
Local cUrl           := ""       //URL do metodo uMov-me.
Local aError         := {}       //Mensagem de erro ao tentar processar o metodo uMov-me.
Local cUMovID        := ""       //Codigo identificador do registro no uMov-me.
Local cIntermediaria := ""       //Codigo obtido na inclusao de registro na tabela intermediaria
Local oRestClient    := SmRestClient():New("http://api.umov.me/CenterWeb/api")
Local cXMLConf       := ""       //XML para confirmacao da importacao no uMov-me.
Local bOldError      := ErrorBlock( {|x| SM040VErro(x, @cMensagem) } ) // controla o erro de execucao.
cMensagem      := ""

ConOut("SmUMov040: Sm040Varrer: Processando a tabela: " + cAlias)

Begin Sequence

    cUrl   := cToken + "/" + cULista
    aError := {} //Limpa aError
        
    If  Empty(oRet := oRestClient:Get(cUrl, "", @aError))
        cMensagem := "Problema para obter a lista do uMov-me: " + aError[2]
        Break
    EndIf
    
    nCont := Val(oRet:_result:_size:TEXT)
    
    If  (nCont <= 0)
        Break
    EndIf
    
    //Obtem o XML para a confirmacao da importacao no uMov-me.
    cXMLConf := Posicione("SZG",2,cEntidade+"3","ZG_XML")
    
    If  Empty(cXMLConf)
        cMensagem := "XML de confirmacao de importacao no Campo ZG_XML em branco ou nao cadastrado!"
        Break
    EndIf
    
    //Tira os espa็os e os ENTERs do XML
    cXMLConf := StrTran(StrTran(StrTran(cXMLConf," ",""),chr(13)),chr(10))
    cXMLConf := "data="+EscapeGet(cXMLConf)  //Converte em Hexa os caracteres de abertura e fechamento de TAGs ("</>") para evitar problema mais pra frente.
    
    For nA := 1 to nCont
        oObj := If(nCont==1, oRet:_result:_entries:_entry, oRet:_result:_entries:_entry[nA])
        
        cUMovID := oObj:_id:TEXT 
        
        If  !( Sm040Gravar(oRestClient, cToken, cEntidade, cAlias, nIndice, cUMovID, cWSMetodo, cUDetalhe, cUConfirma, cXMLConf, @cIntermediaria, @cMensagem) )
            Sm040Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)
            cMensagem := ""
            Loop
        EndIf
        
        ++nGrav
    Next nA
                
End Sequence

If  !( Empty(cMensagem) )
    Sm040Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)
EndIf

ConOut("SmUMov040: Sm040Varrer: Total de registros processados: " + Alltrim(Str(nCont)) + " gravados: " + Alltrim(Str(nGrav)))

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm040Gravarบ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para gravar a intermediaria de importacao.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ cMensagem - Mensagem de erro do processo, ira gerar Log.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function Sm040Gravar(oRestClient, cToken, cEntidade, cAlias, nIndice, cUMovID, cWSMetodo, cUDetalhe, cUConfirma, cXMLConf, cIntermediaria, cMensagem)

Local aArea      := GetArea()
Local nReg       := 0         //Variavel para verificar se o ID nao foi gravado pela concorrencia.
Local lCancelar  := .F.       //Caso encontre o registro do concorrente com recno menor, cancela esta importacao.
Local cXML       := ""        //XML com os dados a serem importados.
Local cExpStatus := ""

ChkFile("SZJ")

DbSelectArea("SZJ")
DbSetOrder(3)  //ZJ_FILIAL+ZJ_UMOVID+ZJ_CODIGO

Begin Sequence

    //Se ja existe intermediaria do ID do uMov-me ...
    If  DbSeek(xFilial("SZJ")+cUMovID)
        Break  //... passa para o pr๓ximo.
    EndIf    
    
    cIntermediaria := SmGetSX8("SZJ","ZJ_CODIGO")
    ConfirmSX8()
        
    SZJ->( RecLock("SZJ", .T.) )   //Gera a intermediaria de exportacao.
    SZJ->ZJ_FILIAL  := xFilial("SZH")
    SZJ->ZJ_CODIGO  := cIntermediaria
    SZJ->ZJ_STATUS  := "6"         //Grava com status 6=Gravando para poder verificar se nao houve concorrencia com outro JOB.
    SZJ->ZJ_DATA    := Date()
    SZJ->ZJ_HORA    := Time()
    SZJ->ZJ_ENTIDAD := cEntidade
    SZJ->ZJ_TABELA  := cAlias
    SZJ->ZJ_INDICE  := nIndice
    SZJ->ZJ_UMOVID  := cUMovID    //Falta gravar o XML, primeiro sera verificado se o ID nao foi gravado tambem por outro JOB.
    SZJ->( MsUnLock() )           //Destrava o registro para a concorrencia poder visualiza-lo.
    
    SZJ->( SoftLock("SZJ") )      //Trava o registro novamente para continuar o processo.
    
    nReg := SZJ->( recno() )
    
    //Verificando a concorrencia, que pode ser o mesmo JOB rodando em outra instancia.
    DbSeek(xFilial("SZJ")+cUMovID)
    
    Do  While !( Eof() ) .And. (ZJ_FILIAL == xFilial("SZJ")) .And. (Alltrim(ZJ_UMOVID) == cUMovID)
        
        If  (ZJ_STATUS $ "1269") .And. (nReg > Recno())
            lCancelar := .T.     //Encontrou o registro da concorrencia que tem o recno menor, portanto cancela o registro gerado aqui.
            Exit
        EndIf    
    
        DbSkip()
    EndDo
    
    SZJ->( DbGoto(nReg) )  //Volta o registro
    
    If  lCancelar
        SZJ->ZJ_STATUS  := "7"  //Cancela a intermediaria gerada.
        Break
    EndIf
    
    //Obtendo o XML detalhe atraves do ID do uMov-me.
    cUrl   := cToken + "/" + StrTran(cUDetalhe, "<id>", cUMovID)
    aError := {} //Limpa aError
        
    If  Empty(oRet := oRestClient:Get(cUrl, "", @aError, @cXML)) .Or. Empty(cXML)
        cMensagem := "Problema para obter os detalhes do pedido do ID: " + cUMovID + " do uMov-me: " + aError[2]
        Break
    EndIf
    
    cExpStatus := &( StrTran("oRet:_XXXX:_exportStatus:TEXT","XXXX",cWSMetodo) )

    If  (cExpStatus != "0")
        SZJ->ZJ_STATUS  := "7"  //Cancela a intermediaria gerada pois o ID ja foi importado.
        Break
    EndIf

    //Configurar no uMov-me como importado
    cUrl := cToken + "/" + StrTran(cUConfirma, "<id>", cUMovID)

    aError := {} //Limpa aError
        
    If  Empty(oRet := oRestClient:Post(cUrl,, cXMLConf, @aError))
        cMensagem := "Problema para confirmar a importacao no uMov-me: " + aError[2]
        Break
    EndIf
    
    SZJ->ZJ_XML    := cXML  //Grava o XML com os dados a serem importados
    SZJ->ZJ_STATUS := "1"   //Grava como pendente para processar a geracao do cadastro.

End Sequence

If  Empty(cMensagem)
    SZJ->( MsUnLock() )  //Destrava o registro
EndIf    

RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm040VErroบ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14   บฑฑ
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

Static Function Sm040VErro(oErro, cMensagem)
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
ฑฑบPrograma  ณ Sm040Log  บ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14  บฑฑ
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

STATIC Function Sm040Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)

Local aArea     := GetArea()
Local cLogErro  := ""
Local cVChave   := (cAlias)->(&(IndexKey(nIndice)))

ConOut("SmUMov040: Sm040Log: Mensagem: " + cMensagem)

ChkFile("SZK")

Begin Sequence
          
	DbSelectArea("SZK")
	DbSetOrder(2) //ZK_FILIAL+ZK_STATUS+ZK_TABELA+ZK_VCHAVE
	
	If  DbSeek(xFilial("SZK")+"1"+cAlias+cVChave)
		Conout("...")
		Conout("SmUMov040: Sm040Log: " + "Log encontrado e nใo gerado novamente na SZK...")     //
		ConOut(cMensagem)
		Conout("...")
		Break
	EndIf

	DbSetOrder(1) //ZK_FILIAL+ZK_CODIGO

	Conout("...")
	ConOut(cMensagem)
	Conout("...")
        	       
    cLogErro  := GetSX8Num("SZK","ZK_CODIGO")
    ConfirmSX8()
      
    SZK->( RecLock("SZK", .T.) )    //Gera o log de erro da exportacao.
    SZK->ZK_FILIAL  := xFilial("SZK")
    SZK->ZK_STATUS  := "1"  //Pendente
    SZK->ZK_CODIGO  := cLogErro
    SZK->ZK_INTERME := cIntermediaria
    SZK->ZK_DATA    := Date()
    SZK->ZK_HORA    := Time()
    SZK->ZK_ENTIDAD := cEntidade
    SZK->ZK_VERSAO  := cVersao
    SZK->ZK_TABELA  := cAlias
    SZK->ZK_INDICE  := nIndice
    SZK->ZK_VCHAVE  := cVChave
    SZK->ZK_MENSAG  := cMensagem
    SZK->( MsUnLock() )
    
    If  !( Empty(cIntermediaria) )
        SZJ->( SoftLock("SZJ") )     //Trava o registro novamente para gravar log de erro 
        SZJ->ZJ_STATUS  := "9"       //Erro
        SZJ->ZJ_LOGERRO := cLogErro  //Relaciona o log de erro na intermediaria.
        SZJ->ZJ_DPROCES := Date()
        SZJ->ZJ_HPROCES := Time()
        SZJ->( MsUnLock() )
    EndIf

End Sequence

RestArea(aArea)

Return .T.