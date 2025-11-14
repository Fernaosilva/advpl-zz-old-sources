#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"

MAIN Function fTESTE05()

	SmUMov050()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmUMov050 บ Autor ณ Antonio C Ferreira บ Data ณ  25/06/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento de job para gravar os dados de Importacao    บฑฑ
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
Function SmUMov050(lSMJob, cSMEmpresa, cSMFilial, cSMJob, cSMIntervalo)

	Local lOk        := .T.      //Retorna falso caso ocorra algum erro na execucao.
	Local cArq       := ""       //Nome do arquivo que ira gerar no diretorio system do Protheus para o controle do tempo de execucao
	Local lDepurar   := (Type("cFilAnt") == "U")   //Se esta sendo depurado pelo DevStudio ou esta executando pelo Protheus.
	Local aTabs
	Local nI

	DEFAULT lSMJob     	:= "F"
	DEFAULT cSMEmpresa 	:= "01"
	DEFAULT cSMFilial  	:= "01"
	DEFAULT cSMJob     	:= "JOB05"
	DEFAULT cSMIntervalo:= "02:00"
                
	cArq   := cSMJob+".tmp"

	lSMJob := (lSMJob == "T")  //Passa para valor logico.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o intervalo venceu para poder executar o job.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  lSMJob .And. !( SM010UExec(cArq, cSMIntervalo) )
		Return .T.  //Cancela a execucao antes de preparar o ambiente.
	EndIf

	ConOut("SmUMov050: " + "Iniciando processamento de Importacao ")
	ConOut("SmUMov050: " + "Lendo a intermediaria para gravacao dos dados!" + " Job: " + cSMJob + " - " + Time())    //##

	Begin Sequence
	
		If  lSMJob .Or. lDepurar
	
			SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)

			ConOut("SmUMov050: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
        
			If  (Select("XX1") < 0)
				ConOut("SmUMov050: " + "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial)
				Break
			EndIf
        
		EndIf
	
		Sm050Import()

	End Sequence

	If  lSMJob .Or. lDepurar
		If  lSMJob .And. lOk
			MemoWrit(cArq,DtoS(Date())+','+Time())
		EndIf
	EndIf

	ConOut("SmUMov050: " + "Finalizando o processo da gravacao dos dados da Importacao " + " - " + Time())

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm050Inter บ Autor ณ Antonio C Ferreira บ Data ณ  18/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao responsavel pela leitura da tabela intermediaria de บฑฑ
ฑฑบ          ณ Importacao e gravacao dos dados no FIRST.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function Sm050Import(cMsgRet, aRet)

	Local nA             := 0   //Variaval contadora do For/Next
	Local nP             := 0   //Posicao na matriz de estutura de importacao.
	Local nTam           := 0   //Tamanho da matriz de estrutura
	Local cEntidade      := ""  //Codigo da configuracao/Entidade.
	Local cVersao        := ""  //Caso a entidade se repita, o registro sera diferenciado pela versao.
	Local cAlias         := ""  //Tabela que esta sendo importada.
	Local nIndice        := 0   //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser importado.
	Local cSeek          := ""  //Chave para posicionar no registro do cadastro a ser importado
	Local cIntermediaria := ""  //Codigo da intermediaria
	Local cMensagem      := ""  //Os retornos logicos das funcoes serao baseadas nesta variavel.
	Local aStru          := {}  //Estrutura com os campos para importacao. Ex. {{"001"/*Entidade*/,"34"/*Incluir/Alterar*/,{{"alternativeidentifier"/*Tag uMov-me*/,"A1_PESSOA"/*Campo First*/,""/*Expressao ou XML*/},{"description",...}}},{"001","5"/*Exclusao*/,{...}}}
	Local cXML           := ""  //XML para envio.
	Local cMetodo        := ""  //Metodo utilizado para importar para o uMov-me
	Local lOk            := .T. //Se o token esta ok, irแ processar a importa็ใo.
	Local cToken         := ""  //Token para integracao com o ambiente do cliente no uMov-me.
	Local oJSON          := nil //Objeto JSON
	Local cUMOVID        := ""  //ID retornado pelo uMov-me apos a importacao dos dados
	Local cCmpID         := ""  //Campo da Entidade para gravacao do ID do uMov-me correspondente.
	Local cCmpEXP        := ""  //Campo da Entidade que indica se o registro foi importado.
	Local cFuncao        := ""  //Existencia de uma funcao para processar apos o envio da importacao para o uMov-me.
	Local bFuncao        := nil //Execucao da funcao para processar apos o envio da importacao para o uMov-me.
	Local aFunArea       := nil //Salva a area antes de chamar a funcao
	Local bOldError      := ErrorBlock( {|x| Sm050VErro(x, @cMensagem) } ) // controla o erro de execucao.

	cMsgRet := ""

//--------------------------- Importacao -----------------------------------------------------

	ChkFile("SZJ")

	DbSelectArea("SZJ")
	DbSetOrder(2) //ZJ_FILIAL+ZJ_STATUS+ZJ_CODIGO

	DbGoTop()

//Nivel dos cadastros
	Do  While !( Eof() ) .And. (ZJ_FILIAL+ZJ_STATUS == xFilial("SZJ")+"1")

	cMensagem      := ""                 //Zera para o novo processo de importacao.

	cIntermediaria := ZJ_CODIGO          //Codigo da intermediaria.
	cEntidade      := ZJ_ENTIDAD         //Codigo da configuracao/Entidade.
	cAlias         := ZJ_TABELA          //Tabela a ser importada
	nIndice        := ZJ_INDICE          //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser importado.
	cSeek          := ""                 //Chave para posicionar no registro do cadastro a ser importado.
	cXML           := ZJ_XML             //Dados da importacao
	cUMOVID        := Alltrim(ZJ_UMOVID) //ID retornado pelo uMov-me apos a importacao dos dados
	cCmpID         := ""                 //Campo da Entidade para gravacao do ID do uMov-me correspondente.
	cCmpEXP        := ""                 //Campo da Entidade que indica se o registro foi importado.
	cFuncao        := ""                 //Existencia de uma funcao para processar apos o envio da importacao para o uMov-me.
	bFuncao        := nil                //Execucao da funcao para processar apos o envio da importacao para o uMov-me.

	Begin Sequence
    
		If  !( SoftLock("SZJ") )
			Break  //Se nao conseguir travar o registro, passa para o proximo
		EndIf

       //Verifica se a matriz ja contem a entidade.
		//nP := Ascan(aStru, {|x| (x[1] == cEntidade) })
		aStru := {}
    
       //Monta a estrutura generica para ler os XMLs uma unica vez para a Entidade.
		If  nP <= 0 .And. !( Sm050Stru(cEntidade, @cFuncao, @aStru, @cMensagem) )
			Break
		EndIf
 
		If  Empty(cFuncao)
			cMensagem := "Entidade: " + cEntidade + " sem a funcao configurada na tabela SZG (de/para)!"
			Break
		EndIf
       
		bFuncao := &("{|aRet0| " + cFuncao + "(cEntidade, cAlias, cIntermediaria, cUMOVID, aStru, cXML, @cMensagem, aRet0) }")
           
		aFunArea := SZJ->( GetArea() )
		If  !( Eval(bFuncao, aRet) ) .Or. !( Empty(cMensagem) )
			RestArea(aFunArea)
			Break
		EndIf
		RestArea(aFunArea)
       
       
	End Sequence
    
	DbSelectArea("SZJ")
    
	If  !( Empty(cMensagem) )
        //Gera o log de erro da integracao.
		Sm050Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)
        If !Empty(cMsgRet)
				cMsgRet += CRLF
			EndIf
			cMsgRet += cMensagem
		DbGoTop()  //Se gerou log ira para o fim do arquivo do indice, reposiciona no primeiro pendente.
		Loop
	EndIf
    
    //Se importou, retrava os registros para garantir a gravacao do encerramento.
	If  SoftLock("SZJ")
        
		SZJ->ZJ_UMOVID  := cUMOVID
		SZJ->ZJ_DPROCES := Date()
		SZJ->ZJ_HPROCES := Time()
		SZJ->ZJ_XML     := cXML
		SZJ->ZJ_STATUS  := "2"  //Importado
		SZJ->ZJ_CCHAVE  := (cAlias)->( IndexKey(nIndice) )       //Campos da chave de indice
		SZJ->ZJ_VCHAVE  := (cAlias)->( &( IndexKey(nIndice) ) )  //Valores da chave de indice
		MsUnLock()
        
		DbGoTop()  //Primeiro registro pendente ja que o registro atual foi para o fim do arquivo com a mudanca de Status.
	Else

		MsUnLock()  //Libera a trava do inicio do begin sequence
    
		DbSkip()  //Proxima intermediaria.
	EndIf

EndDo

Return Empty(cMsgRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm050Stru บ Autor ณ Antonio C Ferreira บ Data ณ  25/06/14  บฑฑ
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

STATIC Function Sm050Stru(cEntidade, cFuncao, aStru, cMensagem)

	Local aArea       := GetArea()
	Local nP1         := 0   //Posicao nivel de Entidade na matriz de integracao.
	Local nP2         := 0   //Posicao do pipe (|) dentro do XML do campo customizado.
	Local cManutencao := ""  //Op็ใo de manuten็ใo (3-Incluir, 4-Alterar ou 5-Excluir).
	Local aCampos     := {}
	Local bExpressao  := nil
	Local cWebService := ""
	Local cMetodo     := ""
	Local cXML        := ""
	Local cAtributo   := ""
	Local cTpCampo    := ""

	cFuncao := ""

	ChkFile("SZF")

	DbSelectArea("SZF")  //Configuracoes das Entidades de importacao
	DbSetOrder(2) //ZF_FILIAL+ZF_CODIGO

	ChkFile("SZG")

	DbSelectArea("SZG")  //Campos da integracao da importacao
	DbSetOrder(1) //ZG_FILIAL+ZG_ENTIDAD+ZG_SUBENTI+ZG_ORDEM

	DbSeek(xFilial("SZG")+cEntidade)

//Nivel dos cadastros
	Do  While !( Eof() ) .And. (ZG_FILIAL+ZG_ENTIDAD == xFilial("SZG")+cEntidade)

	If  (ZG_STATUS != "1")
		DbSkip()  //Proximo registro caso o atual nao esteja ativo.
		Loop
	EndIf

	If  (ZG_TPCAMPO == "7")  //Funcao
		cFuncao := Alltrim(ZG_UTAG)
		DbSkip()  //Proximo registro caso seja a funcao da entidade.
		Loop
	EndIf
            
	cSubEntidade := ZG_SUBENTI
    
    //Verifica se a matriz ja contem a Entidade
	nP1 := Ascan(aStru, {|x| (x[1] == cEntidade) })

	If  (nP1 <= 0)
		aadd(aStru, {cEntidade, {}/*Niveis SubEntidades*/})
		nP1 := Len(aStru)
	EndIf
    
	aNiveis := aStru[nP1][2]

    //Verifica se a matriz ja contem a SubEntidade
	nP2 := Ascan(aNiveis, {|x| (x[1] == cSubEntidade) })

	If  (nP2 <= 0)
		aadd(aNiveis, {cSubEntidade, ""/*Descricao*/, ""/*Alias*/, ""/*XML*/, {}/*Niveis dos campos*/})
		nP2 := Len(aNiveis)
	EndIf
    
    //Trabalha com a matriz de campos da SubEntidade.
	aCampos := aNiveis[nP2][5]
    
	cAtributo := ZG_ATRIBUT
	cTpCampo  := ZG_TPCAMPO
    
	If  (cAtributo == "1"/*Definicao*/)
    
		If  (cTpCampo == "9")  //Tabela
			aNiveis[nP2][2] := Alltrim(ZG_NOME)
			aNiveis[nP2][3] := Alltrim(ZG_FCAMPO)
		EndIf

	ElseIf  (cAtributo == "2"/*Detalhe*/)
    
		If  (cTpCampo $ "1")  //Tag ou Matriz de Tags
			aadd(aCampos, {cTpCampo, Alltrim(ZG_FCAMPO), Alltrim(ZG_UTAG)})

		ElseIf  (cTpCampo == "2")  //Expressao
			bExpressao := &("{|| " + Alltrim(ZG_UTAG) + " }")
			aadd(aCampos, {cTpCampo, Alltrim(ZG_FCAMPO), bExpressao})
            
		ElseIf  (cTpCampo == "4")  //Matriz
			aadd(aCampos, {cTpCampo, Sm050Matriz(ZG_FILIAL+ZG_ENTIDAD+ZG_SUBENTI), ""})
			Loop //Ja deu dbskip na funcao.
		EndIf
        
	ElseIf  (cAtributo == "3"/*Confirmacao*/)
        
		If  (cTpCampo == "3")  //XML de confirmacao
			cXML    := Alltrim(ZG_XML)
			cXML    := StrTran(StrTran(StrTran(cXML," ",""),chr(13)),chr(10)) //Tira os espa็os e os ENTERs do XML
			cXML    := EscapeGet(cXML)  //Converte em Hexa os caracteres de abertura e fechamento de TAGs ("</>") para evitar problema mais pra frente.
            
			aNiveis[nP2][2] := "CONFIRMACAO"
			aNiveis[nP2][4] := Alltrim(cXML)
		EndIf
                
	EndIf
    
	DbSkip()
EndDo

RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm050Matriz บ Autor ณ Antonio C Ferreira บ Data ณ  26/06/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Agrupar os valores da matriz de subentidade.               บฑฑ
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

STATIC Function Sm050Matriz(cChave)

	Local aMatriz := {}

	Do  While !( Eof() ) .And. (ZG_FILIAL+ZG_ENTIDAD+ZG_SUBENTI == cChave)

	aadd(aMatriz, {ZG_TPCAMPO, ZG_FCAMPO, ZG_UTAG})

	DbSkip()
EndDo


Return aMatriz


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm050Orcamtoบ Autor ณ Antonio C Ferreira บ Data ณ  26/06/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava o orcamento com os dados do XML da importacao.       บฑฑ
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

STATIC Function Sm050Orcamto(cEntidade, cAlias, cIntermediaria, cUMOVID, aStru, cXML, cMensagem, aPeds)

	Local aArea      := GetArea()
	Local nA         := 0
	Local nB         := 0
	Local cErro      := ""
	Local cAviso     := ""
	Local oXML       := nil
	Local aDados     := {}
	Local nD1        := 0
	Local nP         := Ascan(aStru, {|x| (x[1] == cEntidade) })
	Local aNiveis    := aStru[nP][2]
	Local nT1        := Len(aNiveis)
	Local nT2        := 0
	Local aCampos    := {}

	Begin Sequence

		oXML := XMLParser(cXML,"_", @cErro, @cAviso)
		If  !( Empty(cErro) ) .Or. !( Empty(cAviso) )
			cMensagem := "Problema na estrutura do XML: Erro: " + cErro + " / Aviso: " + cAviso
			Break
		EndIf
    
    //Niveis
		For nA := 1 to nT1
    
			If  (aNiveis[nA][2] == "CONFIRMACAO")
				Loop
			EndIf
    
			aCampos := aNiveis[nA][5]
			nT2     := Len(aCampos)
        
			cAlias  := aNiveis[nA][3]
        
			ChkFile(cAlias)
			RestArea(aArea)
        
			aadd(aDados, {})
			nD1 := Len(aDados)
        
			cObj := "oXML:"
        
			For nB := 1 to nT2
				If  (aCampos[nB][1] == "2") //EXPRESSAO
					aadd(aDados[nD1], {aCampos[nB][2], Eval(aCampos[nB][3])})
                
				ElseIf (aCampos[nB][1] == "1") //TAG
					bObj := &("{|| " + CompleteTag(cObj, aCampos[nB][3]) + "}")
					aadd(aDados[nD1], {aCampos[nB][2], EVal(bObj)})
                
				ElseIf (aCampos[nB][1] == "4") //MATRIZ
					aadd(aDados[nD1], Sm050XML01(oXML, cObj, cAlias, aCampos[nB][2]) )
                
				EndIf
			Next nB
    
		Next nA
    
		/* Arquivos necessarios para que nao ocorra erro na inclusao do Orcamento */
    
		ChkFile("SX6")
		ChkFile("XX2")
    
		ChkFile("SZ1")
		ChkFile("SA7")
		ChkFile("SAG")
		ChkFile("SAH")
		ChkFile("SE6")
		ChkFile("SEA")
		ChkFile("SF4")
		ChkFile("SA1")
		ChkFile("SB1")
		ChkFile("SB2")
		ChkFile("SB4")
		ChkFile("DA0")
		ChkFile("DA1")
		ChkFile("SF2")
		ChkFile("SF7")
		ChkFile("SFZ")
		ChkFile("SD1")
		ChkFile("SD2")
		ChkFile("SDE")
		ChkFile("SE1")
		ChkFile("SC6")
		ChkFile("SC5")
    
    
    //Grava o Orcamento no First
		Sm050GrvOrc(cIntermediaria, cUMOVID, aDados, @cMensagem, aPeds)

	End Sequence

	RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm050XML01 บ Autor ณ Antonio C Ferreira บ Data ณ  26/06/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obter os dados do XML de importacao gerado pelo uMov-me.   บฑฑ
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

STATIC Function Sm050XML01(oXML, cObj, cAlias, aCampos)

	Local nP1     := 1   //Posicao de aCampos
	Local aMatriz := {}  //Matriz com os dados obtidos do XML
	Local nP2     := 0   //Posicao de aMatriz

	Sm050XML02(oXML, cObj, cAlias, aCampos, @nP1, @aMatriz, @nP2, .T./*Nova Matriz*/)

Return aMatriz


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm050XML02 บ Autor ณ Antonio C Ferreira บ Data ณ  26/06/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obter os dados do XML de importacao gerado pelo uMov-me.   บฑฑ
ฑฑบ          ณ Processo recursivo.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm050XML02(oXML, cObj, cAlias, aCampos, nP1, aMatriz, nP2, lMatriz)

	Local nA      := 0
	Local nTam    := 0
	Local cObj2   := ""
	Local oObj    := nil
	Local bObj    := nil
	Local uValor1 := nil
	Local uValor2 := nil
	Local nPX     := 0
	Local cTipo   := ""

	If  (aCampos[nP1][1] == "4") //MATRIZ
		cObj := CompleteTag(cObj, aCampos[nP1][3])  //TAG Matriz
		cObj := "GetXmlArr(" + cObj + ")"
		oObj := Eval(&("{|| " + cObj + "}"))
		oObj := GetXmlArr(oObj)
    
		nTam := Len(oObj)
    
		++nP1  //Proximo aCampos
    
		nPX := nP1  //Salva a posicao de processo pra ser utilizada para todas as estruturas da Matriz.
    
    //Varre a Matriz de Tags
		For nA := 1 to nTam
        
			cObj2 := cObj + "[" + Alltrim(Str(nA)) + "]:"
			nP1 := nPX //Volta a posicao original ao sair da funcao e do looping tera a posicao final.
        
			If  lMatriz
				aadd(aMatriz, {})  //Grava os itens separados na Matriz
				nP2 := Len(aMatriz)
            
				Sm050XML02(oXML, cObj2, cAlias, aCampos, @nP1, @aMatriz[nP2], 1, .F./*Nova Matriz*/)
			Else
        
				Sm050XML02(oXML, cObj2, cAlias, aCampos, @nP1, @aMatriz, @nP2, .F./*Nova Matriz*/)
            
			EndIf
        
		Next nA

		aMatriz := ASort(aMatriz,,, {|x, y| x[3] < y[3]})
            
	ElseIf  (aCampos[nP1][1] == "1") //TAG
		bObj    := &("{|| " + CompleteTag(cObj, aCampos[nP1][3]) + "}")  //TAG Matriz
		uValor1 := Eval(bObj)
    
		aadd(aMatriz, {aCampos[nP1][2], uValor1, 0})  //Adiciona o valor obtido
		nP2 := Len(aMatriz)
    
		++nP1  //Proximo aCampos

	ElseIf  (aCampos[nP1][1] == "5") //XCAMPOX e XVALORX

		For nA := 1 to 3
			bObj    := &("{|| " + CompleteTag(cObj, aCampos[nP1][3]) + "}")  //TAG Matriz
			If  (Alltrim(aCampos[nP1][2]) == "XCAMPOX")
				uValor1 := Eval(bObj)
			ElseIf  (Alltrim(aCampos[nP1][2]) == "XVALORX")
				uValor2 := Eval(bObj)
			ElseIf  (Alltrim(aCampos[nP1][2]) == "XORDEMX")
				uValor3 := Eval(bObj)
			EndIf
        
			++nP1  //Proximo aCampos
		Next nA
    
		If  !( Empty(uValor1) )
    
			cTipo := ValType( (cAlias)->(FieldGet(FieldPos(uValor1))) )
    
			If  (cTipo == "N")
				uValor2 := Val(uValor2)
			EndIf
    
			uValor3 := Val(uValor3)+1  //Ordem com +1 para diferenciar do codigo do produto, por exemplo, para SC6.
    
			aadd(aMatriz, {uValor1, uValor2, uValor3})  //Obtido o nome do campo e o valor do XML.
			nP2 := Len(aMatriz)
		EndIf

	EndIf

	If  (nP1 <= Len(aCampos))
		Sm050XML02(oXML, cObj, cAlias, aCampos, @nP1, @aMatriz, @nP2, .F./*Nova Matriz*/)
	EndIf

Return aMatriz


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm050GrvOrc บ Autor ณ Antonio C Ferreira บ Data ณ  26/06/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava o orcamento com os dados do XML da importacao.       บฑฑ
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

STATIC Function Sm050GrvOrc(cIntermediaria, cUMOVID, aDados, cMensagem, aPeds)

	Local nA        := 0
	Local nB        := 0
	Local nValDesc  := 0
	Local cItem     := "00"
	Local oModel    := FWLoadModel( 'SM4M010' )
	Local oModelSC5 := oModel:GetModel( 'SC5MASTER' )
	Local oModelSC6 := oModel:GetModel( 'SC6DETAIL' )
	Local oModelDES := oModel:GetModel( 'SC5DESCON' )
	Local oModelFIN := oModel:GetModel( 'SC5FINANC' )

	Private dDataBase := Date()

//Variaveis do FIRST para o MVC
	Private aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
	Private aNfvRetIr  := {}//Variแvel  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
	Private aNFBasRet  := {}//Variแvel  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
	Private bDoRefresh := {|| }
	Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
	Private lSMOS      := .T.
	Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	Private aColsSDE   := {}
	Private cRotina    := ""

	DbSelectArea("SC5")
	DbSetOrder(13) //C5_FILIAL+C5_UMOVID
	
	If !DbSeek(xFilial("SC5")+cUMOVID)
	
		oModel:SetOperation( MODEL_OPERATION_INSERT )
	
		oModel:Activate()
		oModelSC5:Activate()
		oModelSC6:Activate()
		oModelDES:Activate()
		oModelFIN:Activate()
	
		cMensagem := ""
	
	//Baixa os itens em um nivel da Matriz
		For nA := 2 to Len(aDados)
			aDados[nA] := aDados[nA][1]
		Next nA
	
		Begin Sequence
	
		   //Cabe็alho primeiro
			oModelSC5:SetValue("C5_STATUS" , "7")         	//Status Or็amento
			For  nA := 1 to Len(aDados[1])
				If  !(Alltrim(aDados[1][nA][1]) $ "C5_VALDESC|C5_COND")
					If !oModelSC5:SetValue(aDados[1][nA][1], aDados[1][nA][2])
						cMensagem := SMErrorMVC(oModel)
						Break
					EndIf
				EndIf
			Next nA
	    
			oModelSC5:SetValue("C5_UMOVME" , "1")             //Origem uMov-me
			oModelSC5:SetValue("C5_UMOVINT", cIntermediaria)  //Codigo da Intermediaria
			oModelSC5:SetValue("C5_UMOVID" , cUMOVID)         //ID do uMov-me
	    
			MaFisIni(oModelSC5:GetValue("C5_PESSOA"),"C","N"/*cTipo*/,oModelSC5:GetValue("C5_TIPOCLI"),aRelImp,,.T.)
	
	    //Itens
			For nA := 1 to Len(aDados[2])
	    
				oModelSC6:AddLine()
	        
				cItem := Soma1(cItem,2)
	        
				oModelSC6:SetValue("C6_ITEM", cItem)
	    
				For nB := 1 to Len(aDados[2][nA])
					ConOut(aDados[2][nA][nB][1])
					If !oModelSC6:SetValue(aDados[2][nA][nB][1], aDados[2][nA][nB][2])
						cMensagem := SMErrorMVC(oModel)
						Break
					EndIf
					If  (aDados[2][nA][nB][1] == "C6_VALDESC")
						nValDesc += aDados[2][nA][nB][2]
					EndIf
				Next nB
	
				If  !( oModelSC6:VldLineData() )
					cMensagem := SMErrorMVC(oModel)
					Break
				EndIf
			Next nA
	    
			A010Refresh()  //Preenche TOT_VALMER
	    
	    //Desconto e Condicao por ultimo
			For  nA := 1 to Len(aDados[1])
				If  (aDados[1][nA][1] == "C5_VALDESC")
					Default aDados[1][nA][2] := "0"
					oModelDES:SetValue("DES_VALDES", (Val(aDados[1][nA][2])+nValDesc))  //Desconto no Total
				ElseIf  (aDados[1][nA][1] == "C5_COND")
					oModelFIN:SetValue("FIN_COND", aDados[1][nA][2])               //Condicao financeira
				EndIf
			Next nA
	
			A010Refresh()  //Ajusta TOT_VALMER conforme o desconto do cabecalho e o descontos dos itens do Orcamento.
	
			If  Empty(cMensagem) .And. ( !(oModel:VldData()) .Or. !(oModel:CommitData()) )
	
	       /*    
	        aErrorMessage :	
	          Tipo: ARRAY
	                Array com a estrutura a seguinte estrutura para tratamento de erro	
	 	 	    [1] Id do formulแrio de origem	
	 	 	    [2] Id do campo de origem	
	 	 	    [3] Id do formulแrio de erro	
	 	 	    [4] Id do campo de erro	
	 	 	    [5] Id do erro	
	 	 	    [6] mensagem do erro	
	 	 	    [7] mensagem da solu็ใo	
	 	 	    [8] Valor atribuido	
	 	 	    [9] Valor anterior	
	       */   
	    
				cMensagem := SMErrorMVC(oModel)
				Break
	        Else
	        	aAdd(aPeds, oModelSC5:GetValue("C5_NUM"))
			EndIf
	
		End Sequence
	
		ConOut("cMensagem: " + cMensagem)
	EndIf

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm050VErroบ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14   บฑฑ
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

Static Function Sm050VErro(oErro, cMensagem)
Local lRet       := .F.
Default oErro     := nil
Default cMensagem := ""

If SmErrChkFile(oErro)
	lRet := .T.
Else
	If  (ValType(oErro) != "O") .Or. (oErro:gencode <= 0)
		cMensagem := "Processo de geracao da intermediaria de importacao interrompido por erro desconhecido!"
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
ฑฑบPrograma  ณ Sm050Log  บ Autor ณ Antonio C Ferreira บ Data ณ  20/06/14  บฑฑ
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

STATIC Function Sm050Log(cIntermediaria, cEntidade, cAlias, nIndice, cMensagem)

	Local aArea     := GetArea()
	Local cLogErro  := ""

	ConOut("SmUMov050: Sm050Log: Mensagem: " + cMensagem)

	ChkFile("SZK")

	Begin Sequence
          
		DbSelectArea("SZK")
		DbSetOrder(2) //ZK_FILIAL+ZK_STATUS+ZK_TABELA+ZK_VCHAVE
	
		/*If  DbSeek(xFilial("SZK")+"1"+cAlias+cVChave)
			Conout("...")
			Conout("SmUMov050: Sm050Log: " + "Log encontrado e nใo gerado novamente na SZK...")     //
			ConOut(cMensagem)
			Conout("...")
			Break
		EndIf*/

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
		SZK->ZK_TABELA  := cAlias
		SZK->ZK_INDICE  := nIndice
		SZK->ZK_VCHAVE  := &(IndexKey(nIndice))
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

Function SMErrorMVC(oModel, cErro)
	Local aError := oModel:GetErrorMessage()
	Local cMensagem
	Default cErro := "Problema na criacao do Orcamento!"

	cMensagem := 	cErro + CRLF ;
		+	"--Campo: " + aError[4] + CRLF ;
		+	"--Motivo: " + aError[6] + CRLF ;
		+	"--Solu็ใo: " + aError[7] + CRLF ;
		+	"--Valor atribuํdo: " + Any2Str(aError[9]) + CRLF ;
		+	"--Valor anterior: " + Any2Str(aError[8]) + CRLF
Return cMensagem

/*/{Protheus.doc} GetXmlArr
Retorna um array contendo o N๓ passado por parโmetro. Caso o n๓ jแ seja um array, retorna ele mesmo

@param xNode n๓ a analisar

@return Um array com n๓s de xml
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
Function GetXMLArr(xNode)
Return Iif(VALTYPE(xNode) == "A",	xNode, { xNode })

Static Function CompleteTag(cObj, cAux)
Local nAux, nA

cAux := Alltrim(cAux)
nA := At(":", cAux)
nAux := At("(", cAux)
If nAux > 0 .And. (nA == 0 .Or. nAux < nA)
	cPref := Left(cAux, nAux)
	cAux := SubStr(cAux, nAux+1)
	cObj := CompleteTag(cObj, cAux)
Else
	nAux := 0
	cObj += cAux  //TAG Matriz
EndIf
If nAux > 0
	cObj := cPref + cObj
EndIf

Return cObj