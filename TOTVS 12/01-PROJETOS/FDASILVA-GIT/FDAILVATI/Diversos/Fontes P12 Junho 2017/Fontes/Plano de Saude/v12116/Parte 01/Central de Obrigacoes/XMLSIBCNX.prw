#Include 'protheus.ch'
#Include 'fileio.ch'
#Define lLinux IsSrvUnix()
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
	#define barra "\"
#ELSE
	#define CRLF Chr(10)
	#define barra "/"
#ENDIF

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSIBCNX

Rotina para leitura e importação do arquivo CNX.

@author TOTVS PLS Team
@since 08/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSIBCNX(cTipo)

Local aSay		:= {}
Local aButton	:= {}
Local nOpc		:= 0
Local Titulo	:= 'Importacao de Beneficiarios ANS'
Local cDesc1	:= 'Processamento do arquivo de Conferência do SIB (.CNX) '
Local cDesc2	:= ''
Local cDesc3	:= ''
Local lOk		:= .T.
Local cRegANS	:= "" //Codigo de registro da operadora
Local cDatBloq	:= "" //Data limite de bloqueio dos beneficiarios a serem importados
Local lGerRepas	:= .F. //Indica se gera T. ou nao .F. para beneficiario de repasse
Local lCriticado:= .F. //Indica se importara .T. ou nao .F. registros criticados

Private cCadastro	:= "Processamento do arquivo de conferência do SIB XML"
Private cDirPrcSib	:= GetNewPar("MV_SIBDIRP","SIB")
Private aDtReativ	:={}

DEFAULT cTipo := ""

If cTipo == "2" //Sib
	
	AjustaSX1()
	
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
	
	aAdd( aButton, { 5, .T., { || nOpc := 5, Pergunte('PLSSIBCNX',.T.,Titulo,.F.) } } )
	aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
	aAdd( aButton, { 2, .T., { || FechaBatch()            } } )
	
	FormBatch( Titulo, aSay, aButton )
	
	If nOpc == 2
		
		cArqCNX	:= AllTrim(mv_par01)
		
		If !Empty(cArqCNX)
			Processa( { || lOk := PLSIBCNXPRO(cArqCNX) },'Aguarde','Processando...',.F.)
		Else
			MsgInfo("Para confirmar o processamento selecione um arquivo.","TOTVS")
		EndIf
		
	EndIf
Else
	
	Alert("Operação não disponível para este tipo de obrigação.")
	
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaPergunta

Funcao criada para verificar se as perguntas obrigatorias foram respondidas

@return lRet	Verdadeiro (.T.) se as perguntas foram respondidas, senao Falso (.F.)

@author timoteo.bega
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaPergunta()
Local lRet	:= .T.
Local cMsg	:= ""

If Empty(mv_par01)
	lRet := .F.
	cMsg += "Qual arquivo deve ser importado ?" + CRLF
EndIf

If !lRet
	MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIBCNXPRO

Rotina criada para processar o arquivo CNX

@param cArqCNX Arquivo CNX que será importado

@return lRet	Verdadeiro (.T.) se processou até o final. Falso (.F.) se encontrou algum erro.

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLSIBCNXPRO(cArqCNX)
Local cError	:= "" //Erros encontrados ao ler o xml
Local cWarning	:= "" //Avisos encontrados ao ler o xml
Local cPathTag	:= "" //Caminho do node ou child a ser procurado no xml
Local aTmp		:= {} //Matriz para uso temporario durante o processamento
Local aBen		:= {} //Matriz para uso temporario durante o processamento
Local oXml		:= tXmlManager():NEW() //Instancia da classe tXmlManager
Local cArqLog	:= "PLSCNX_" + Dtos(dDataBase) + "_" + Replace(Time(),":","") + ".LOG" //Nome do arquivo de log a ser gerado durante o processamento
Local nFor		:= 0 //Variavel para implementar FOR .. NEXT
Local cNomeArq	:= cArqCNX
Local i			:= 0
Local nRegua	:= 1
Local bRegPro	:= {|| IIf( NoRound(nRegua / 100,0) == 0,.T.,.F.)}
Local cDrive, cDir, cNome, cExt  
Local cDirSIB		:= barra + "sib" + barra

DEFAULT cArqCNX	:= AllTrim(mv_par01) //Arquico de conferencia no formato CNX que sera processado

If !File(cArqCNX)
	MsgInfo("Arquivo não encontrado: ","Aviso")
	Return Nil
EndIf

SplitPath(cArqCNX, @cDrive, @cDir, @cNome, @cExt )

PlsLogFil(DtTime() + "Inicio do processamento do arquivo " +  cArqCNX,cArqLog)

If !File(cArqCNX)
	MsgInfo("Arquivo não encontrado: " + cArqCNX,"Aviso")
	Return Nil
EndIf

For i:=1 to Len(Alltrim(cArqCNX))
	If (nPos := RAT(If(GETREMOTETYPE()==2,"/","\"), cArqCNX)) != 0
		nPosDirPt:=nPos
	Endif
Next i

If nPosDirPt > 0
	cNomeArq := Substr(cArqCNX,(nPosDirPt+1),(Len(Alltrim(cArqCNX))-nPosDirPt))
Endif

aDir := DIRECTORY(barra + cDirPrcSib,"D")
IF LEN(aDir)=0
	nResult := MAKEDIR(GetPvProfString(GetEnvServer(), "RootPath", "", GetADV97())+ barra +cDirPrcSib) // Cria um diretório na estacao
ENDIF

If File(cArqCNX) .And. !Empty(AllTrim(cDirPrcSib))
	If Empty (cDrive)
		lCopied := CpyT2S(GetPvProfString(GetEnvServer(), "RootPath", "", GetADV97())+barra+cDirPrcSib + alltrim(cArqCNX), barra + cDirPrcSib,.F.)
    Else
		lCopied := CpyT2S(alltrim(cArqCNX), barra +cDirPrcSib,.F.)
    EndIf 	    	
EndIf
cFormacArq := barra+cDirPrcSib+barra+cNomeArq


If !Empty(AllTrim(cDirPrcSib+"\"+cNomeArq))
	cNomeArq := cDirPrcSib+"\"+cNomeArq
EndIf

// Este metodo realiza o parser XML, atraves do parametro recebido contendo o xml e constroi o tree 
// Em arquivos muito grandes pode demorar para concluir o comando ReadFile.
// Testei num arquivo de 235 mb, demorou +/- 40 minutos.
If oXml:ReadFile(IIf (Empty(cDrive),alltrim(cArqCNX),alltrim(cNomeArq)),,oXml:Parse_noblanks)
	PlsLogFil(DtTime() + "ReadFile realizado com sucesso",cArqLog)
Else
	cError := oXml:Error()
	cWarning := oXml:Warning()
	If !Empty(cWarning) .Or. !Empty(cError)
		MsgInfo("Nao foi possivel realizar a leitura do arquivo de conferência." + CRLF + "Aviso: " + AllTrim(cWarning) + CRLF + "Erro: " + AllTrim(cError),"Encerramento")
	Else
		MsgInfo("Nao foi possivel realizar a leitura do arquivo de conferência.","Encerramento")
	Endif
	PlsLogFil(DtTime() + "Aviso: " + cWarning,cArqLog)
	PlsLogFil(DtTime() + "Erros: " + cError,cArqLog)
	Return Nil
EndIf

cPathTag := "//mensagemSIB/cabecalho/destino"
If oXml:XPathHasNode(cPathTag)
	aTmp := oXml:XPathGetChildArray(cPathTag)
	cRegANS := aTmp[1][3] //registroANS
EndIf

aTmp := {}
/* Informacoes da mensagem */
cPathTag := "//mensagemSIB/mensagem/ansParaOperadora/conferencia"
If oXml:XPathHasNode(cPathTag)
	aTmp := oXml:XPathGetChildArray(cPathTag)

	nRegua := Len(aTmp)
	ProcRegua(nRegua)

	If nRegua > 0

		PlsLogFil(DtTime() + "Mensagem do arquivo encontrado em: " + cPathTag,cArqLog)
		B3W->(DbSetOrder(1))
		For nFor := 1 To nRegua
			aBen := PLBENCNX(oXml,aTmp[nFor],cArqLog)
			PLSINCTRAB(aBen,Eval(bRegPro),cArqLog,cRegANS)
		Next nFor

		PlsLogFil(DtTime() + AllTrim(Str(nFor)) + " registros lidos no arquivo CNX. ",cArqLog)

	Else
		aTmp := {}
	EndIf
Else
	MsgInfo("Mensagem do arquivo nao encontrada!","Encerramento")
	PlsLogFil(DtTime() + "Nao foi possivel encontrar a mensagem do arquivo em: " + cPathTag,cArqlog)
	Return Nil
EndIf

PlsLogFil(DtTime() + "Término do processamento do arquivo. " + cArqCNX,cArqLog)

MsgInfo("Término do processamento do arquivo CNX!","Aviso")

Return .T.

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLBENCNX

Rotina criada retornar os dados de um beneficiário de forma estruturada

@param oXml Objeto do arquivo CNX que está sendo importado
@param aTmp Array com os dados de um beneficiário no formato do XML
@param cArqLog Nome do arquivo de log

@return aRet Array formatado com os dados do beneficiário

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLBENCNX(oXml,aTmp,cArqLog)
Local aBen := {} //dados temporario do usuario no arquivo
Local aRet := {} //registro completo do usuario no arquivo
Local nBen := 0  //contador para FOR...NEXT
Local cStr := ""

/* Get dos atributos cco, situacao e dataatualizacao */
If oXml:XPathChildCount(aTmp[2]) > 0

	aBen := oXml:XPathGetAttArray(aTmp[2])

	For nBen := 1 To Len(aBen)
		If	aBen[nBen,1]<>"dataAtualizacao"
			aAdd(aRet,aBen[nBen])
		Endif
	Next nBen

Else
	nBen := 0
	aBen := {}
	PlsLogFil(DtTime() + "Nao foi possivel identificar cco, situacao e data de atualizacao" + aTmp[2],cArqLog)
EndIf

/* Identificacao do beneficiario  */
cStr := "/identificacao"
If oXml:XPathChildCount(aTmp[2]+cStr) > 0

	aBen := oXml:XPathGetChildArray(aTmp[2]+cStr)

	For nBen := 1 To Len(aBen)
		aAdd(aRet,{aBen[nBen,1],aBen[nBen,3]})
	Next nBen

Else
	nBen := 0
	aBen := {}
	PlsLogFil(DtTime() + "Nao foi possivel identificar o beneficiario" + aTmp[2] + cStr,cArqLog)
EndIf

cStr := "/endereco"
If oXml:XPathChildCount(aTmp[2]+cStr) > 0

	aBen := oXml:XPathGetChildArray(aTmp[2]+cStr)

	For nBen := 1 To Len(aBen)
		aAdd(aRet,{aBen[nBen,1],aBen[nBen,3]})
	Next nBen

Else
	nBen := 0
	aBen := {}
	PlsLogFil(DtTime() + "Nao foi possivel identificar o endereco do beneficiario" + aTmp[2] + cStr,cArqLog)
EndIf

cStr := "/vinculo"
If oXml:XPathChildCount(aTmp[2]+cStr) > 0

	aBen := oXml:XPathGetChildArray(aTmp[2]+cStr)

	For nBen := 1 To Len(aBen)
		aAdd(aRet,{aBen[nBen,1],aBen[nBen,3]})
	Next nBen

Else
	nBen := 0
	aBen := {}
	PlsLogFil(DtTime() + "Nao foi possivel identificar o vinculo do beneficiario" + aTmp[2] + cStr,cArqLog)
EndIf

Return aRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLBENCNX

Função criada para formatar data. Custuma ser utilizada para padronizar a informação que será
escrita no log.

@return aRet Array formatado com os dados do beneficiário

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DtTime()
Return(Dtos(dDataBase) + "_" + Time() + ": ")


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSINCTRAB

Função criada fazer o commit dos dados do CNX na central de obrigações.

@param aBen Array com os dados do beneficiário
@param lAtuReg Informa se a regua de processamento deve ser atualizada
@param cArqLog Nome do arquivo de LOG
@param cRegANS Registro da operadora na ANS

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLSINCTRAB(aBen,lAtuReg,cArqLog,cRegANS)

Local cCCO := GetValor("cco",aBen)

Local lInclui := !B3W->(MsSeek(xFilial("B3W")+cRegANS+cCCO)) 

B3W->(RecLock("B3W",lInclui))

	/* DADOS DO XML */
	
	/* Atributos */
	B3W->B3W_FILIAL := xFilial("B3W")
	B3W->B3W_CODOPE := cRegANS
	B3W->B3W_CODCCO := cCCO
	B3W->B3W_SITANS := GetValor("situacao",aBen)
	
	/* Identificacao */
	B3W->B3W_CPF 		:= GetValor("cpf",aBen)
	B3W->B3W_DN 		:= GetValor("dn",aBen)
	B3W->B3W_PISPAS 	:= GetValor("pisPasep",aBen)
	B3W->B3W_CNS 		:= GetValor("cns",aBen)
	B3W->B3W_NOMBEN 	:= GetValor("nome",aBen)
	B3W->B3W_SEXO   	:= GetValor("sexo",aBen)
	B3W->B3W_DATNAS 	:= GetValor("dataNascimento",aBen,'D')
	B3W->B3W_NOMMAE	:= GetValor("nomeMae",aBen)
	
	/* Endereco */
	B3W->B3W_ENDERE := GetValor("logradouro",aBen)
	B3W->B3W_NR_END := GetValor("numero",aBen)
	B3W->B3W_COMEND := GetValor("complemento",aBen)
	B3W->B3W_BAIRRO := GetValor("bairro",aBen)
	B3W->B3W_CODMUN := GetValor("codigoMunicipio",aBen)
	B3W->B3W_MUNICI := GetValor("codigoMunicipioResidencia",aBen)
	B3W->B3W_CEPUSR := GetValor("cep",aBen)
	B3W->B3W_TIPEND := GetValor("tipoEndereco",aBen)
	B3W->B3W_RESEXT := GetValor("resideExterior",aBen)
	
	/* Vinculo */
	B3W->B3W_MATRIC := GetValor("codigoBeneficiario",aBen)
	B3W->B3W_TIPDEP := GetValor("relacaoDependencia",aBen)
	B3W->B3W_CODTIT := GetValor("ccoBeneficiarioTitular",aBen)
	B3W->B3W_DATINC := GetValor("dataContratacao",aBen,'D')
	B3W->B3W_DATREA := GetValor("dataReativacao",aBen,'D')
	B3W->B3W_DATBLO := GetValor("dataCancelamento",aBen,'D')
	B3W->B3W_MOTBLO := GetValor("motivoCancelamento",aBen)
	B3W->B3W_SUSEP  := GetValor("numeroPlanoANS",aBen)
	B3W->B3W_PLAORI := GetValor("numeroPlanoPortabilidade",aBen)
	B3W->B3W_SCPA   := GetValor("numeroPlanoOperadora",aBen)
	B3W->B3W_COBPAR := GetValor("coberturaParcialTemporaria",aBen)
	B3W->B3W_ITEEXC := GetValor("itensExcluidosCobertura",aBen)
	B3W->B3W_CNPJCO := GetValor("cnpjEmpresaContratante",aBen)
	B3W->B3W_CEICON := GetValor("ceiEmpresaContratante",aBen)

B3W->(MsUnlock())

If lAtuReg
	IncProc("CCO / Usuário: " + AllTrim(B3W->B3W_CODCCO) + " / " + AllTrim(B3W->B3W_NOMBEN))
EndIf

Return Nil

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetValor

Retorna o valor de uma matriz pelo nome do campo

@param cCampo Array com os dados do beneficiário
@param aDados Array com a estrutura 'aAdd(aMatriz,"num",1)'
@param cTipo Tido do dado. Utilizado para formatar um tipo de dado específico.

@return cValor Valor recuperado

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function GetValor(cCampo,aDados,cTipo)
Local cValor  := ""
Local nPos    := 0
Default cTipo := ""

nPos := aScan(aDados, {|x| Upper(x[1]) == Upper(cCampo)})

If nPos > 0
	cValor := aDados[nPos,2]
EndIf

Do Case
	Case cTipo == 'D'
		cValor := STOD(StrTran(cValor,"-",""))
EndCase

Return cValor

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetValor

Ajusta o arquivo de perguntas SX1

@return .T.

@author PLS Team
@since 03/06/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AjustaSX1()
Local cPerg := "PLSSIBCNX"
Local aRegs := {}

aAdd(aRegs,{cPerg,"01","Selecione o arquivo CNX       ","","","mv_ch1","C",99,0,0,"G","","mv_par01",""        ,"","","","",""        ,"","","","",""          				,"","","","",""       ,"","","","","","","","","SIPDIR",""})
PlsVldPerg(aRegs)

Return .T.
