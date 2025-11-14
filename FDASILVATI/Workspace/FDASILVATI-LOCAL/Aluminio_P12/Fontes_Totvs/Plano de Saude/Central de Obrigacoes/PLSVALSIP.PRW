#include 'totvs.ch'
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF
#DEFINE ARQUIVO_LOG "job_valida_sip.log"
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSVALSIP

Funcao criada para carregar os jobs de sentetizacao referente ao SIP para a central de obrigacoes (B3L)

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALSIP()
Local aSay     := {}
Local aButton  := {}
Local nOpc     := 0
Local Titulo	:= 'Validaçoes Central de Obrigações'
Local cDesc1	:= 'Esta rotina fará as validações para o '
Local cDesc2	:= 'núcleo de informações e obrigações.'
Local cDesc3	:= ""
Local lOk		:= .T.
Local cDataRef	:= "" //Data informada pelo usuaio
Local cRegANS	:= "" //Codigo de registro da operadora
Local cTipProc	:= "" //Tipo de processamento 1=Beneficiarios; 2=Eventos x Despesa 

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

aAdd( aButton, { 5, .T., { || nOpc := 1, Pergunte('PLSVALSIP',.T.,Titulo,.F.) } } )
aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
aAdd( aButton, { 2, .T., { || FechaBatch() } } )

FormBatch( Titulo, aSay, aButton, , 200, 450 )

If nOpc == 2

	cDataRef	:= Iif(!Empty(mv_par01),DTOS(mv_par01),"")
	cTipDat		:= AllTrim(mv_par02)
	cRegANS		:= mv_par03
	cTipProc	:= AllTrim(mv_par04)
	
	If !Empty(cDataRef) .Or. !Empty(cRegANS) .Or. !Empty(cTipProc)
		Processa( { || lOk := PLSSIPVAL(cDataRef,cRegANS,cTipProc) },'Aguarde','Processando...',.F.)
	Else
		MsgInfo("Para confirmar o processamento informe todos os parâmetros.","TOTVS")
		Pergunte('PLSVALSIP',.T.,Titulo,.F.)
	EndIf
	
EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaPergunta

Funcao criada para verificar se todas perguntas foram respondidas

@return lRet	Verdadeiro (.T.) se todas as perguntas foram respondidas, senao Falso (.F.)

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaPergunta()
Local lRet	:= .T.
Local cMsg	:= ""

If Empty(mv_par01)
	lRet := .F.
	cMsg += "Qual a data de referencia ?" + CRLF
EndIf

If Empty(mv_par02)
	lRet := .F.
	cMsg += "Qual a operadora padrao ?" + CRLF
EndIf

If Empty(mv_par03)
	lRet := .F.
	cMsg += "Tipo de processamento ?" + CRLF
EndIf

If !lRet
	MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSIPVAL

Funcao de importacao de eventos x despesas do PLS para o NIO - B3L

@param cDataRef		Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param cTipProd		1-Produtos, 2-Beneficiario, 3-Despesas

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSIPVAL(cDataRef,cRegANS,cTipProc,nRecno)
Local nArquivo		:= 0 //handle do arquivo/semaforo
Local nFor			:= 0
Local lContinua		:= .T. //Indica se deve .T. ou nao .F. continuar
Local aThreads		:= {}
Local aTipProc		:= {}
Local aEmpresas		:= {}
Default cDataRef	:= DTOS(dDataBase)
Default cRegANS	:= '000000'
Default cTipProc	:= '1,2,3'
Default nRecno		:= 0

aTipProc := StrTokArr(cTipProc,',')
For nFor := 1 TO Len(aTipProc)
	AdicionaThreads(aThreads,Val(aTipProc[nFor]))
Next nFor

//abrir semaforo
nArquivo := Semaforo('A',0)

//Se abriu o semaforo e carregou os beneficiarios do PLS
If nArquivo <= 0
	lContinua := .F.
EndIf

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSSIPVAL",ARQUIVO_LOG)

//Validacao dos produtos
If lContinua .And. '1' $ cTipProc
	StartJob("PLSIPVLPR",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS)
EndIf

//Validacao dos beneficiarios
If lContinua .And. '2' $ cTipProc
	
	If nRecno = 0
		aEmpresas := ListaEmpresa(cRegANS)
		For nFor := 1 TO Len(aEmpresas)
			StartJob("PLSIPVLBN",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,aEmpresas[nFor])
		Next nFor
	Else
		PLSIPVLBN(cEmpAnt,cFilAnt,nil,DTOS(dDataBase),cRegANS,"",nRecno)
	EndIf

EndIf

//Validacao dos eventos x despesa
If lContinua .And. '3' $ cTipProc

	aRecnos := ListaRecnos(cRegANS)
	If (ValType(aRecnos[1,1]) == "N" .And. aRecnos[1,1] > 0) .And. (ValType(aRecnos[1,2]) == "N" .And. aRecnos[1,2] > 0)
		StartJob("PLSIPVLED",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,aRecnos[1,1],aRecnos[1,2],"1")
		Sleep(2000)
	EndIf
	If (ValType(aRecnos[1,3]) == "N" .And. aRecnos[1,3] > 0) .And. (ValType(aRecnos[1,4]) == "N" .And. aRecnos[1,4] > 0)
		StartJob("PLSIPVLED",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,aRecnos[1,3],aRecnos[1,4],"2")
		Sleep(2000)
	EndIf
	If (ValType(aRecnos[1,5]) == "N" .And. aRecnos[1,5] > 0) .And. (ValType(aRecnos[1,6]) == "N" .And. aRecnos[1,6] > 0)
		StartJob("PLSIPVLED",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,aRecnos[1,5],aRecnos[1,6],"3")
		Sleep(2000)
	EndIf
	If (ValType(aRecnos[1,7]) == "N" .And. aRecnos[1,7] > 0) .And. (ValType(aRecnos[1,8]) == "N" .And. aRecnos[1,8] > 0)
		StartJob("PLSIPVLED",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,aRecnos[1,7],aRecnos[1,8],"4")
	EndIf
	//Thread de debug
	//StartJob("PLSIPVLED",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,0,0,"1")
	//Sleep(2000)
EndIf

//Fecha semaforo
nArquivo := Semaforo('F',nArquivo)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AdicionaThreads

Funcao criada para alimentar de forma padronizada a matriz de threads

@param aThreads		Matriz com as informacoes referente as threads
@param nTipProc		Tipo de processamento a ser realizado 

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AdicionaThreads(aThreads,nTipProc)
Default aThreads	:= {}
Default nTipProc	:= 0
 
aAdd(aThreads,{;
		{2},;								//01-
		"JobSIP"+StrZero(nTipProc,2),;		//02-
		"Nao",;								//03-
		nTipProc,;							//04-
		0,;									//05-
		Time(),;							//06-
		"",;								//07-
		"",;								//08-
		"JobSIPSta"+StrZero(nTipProc,2),;	//09-
		"BR_VERDE",;						//10-
		"JobSIPPerc"+StrZero(nTipProc,2),;	//11-
		Nil,;								//12-
		"JobSIPProc"+StrZero(nTipProc,2),;	//13-
		"JobSIPEvPr"+StrZero(nTipProc,2),;	//14-
		0,;									//15-
		"JobSIPEvDs"+StrZero(nTipProc,2),;	//16-
		0,;									//17-
		"Normal",;							//18-
		0,;									//19-
		0,;									//20-
		.F.,;								//21-
		{},;								//22-
})

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPVLPR

Funcao criada para validar os registros de produtos da Central de Obrigacoes

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads		Matriz de informacoes da thread
@param cDataRef		Data de referencia
@param cTipData		1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS

@return lRetorno	Retorna .T. para processamento ok e .F. para problema

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPVLPR(cEmp,cFil,aThreads,cDataRef,cRegANS)
Local lRetorno		:= .T.
Local cCodObri		:= ""
Local cAnoComp		:= ""
Local cSazComp		:= ""
Local cCodComp		:= ""
Local cAlias	 	:= "TRBPRO"
Local aCritProd		:= {}
Local aDescSolu		:= {}
Default cEmp 		:= ""
Default cFil		:= ""
Default aThreads	:= {}
Default cDataRef	:= DTOS(dDataBase)
Default cRegANS	:= ""

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPVLPR",ARQUIVO_LOG)

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')

PtInternal(1,AllTrim("PLSIPVLPR: " + " validando produtos"))

aAdd(aDescSolu,{"Segmentacao do produto nao informada"					,"Informe a segmentacao do produto"				})
aAdd(aDescSolu,{"Segmentacao do produto informada e invalida"			,"Altere a segmentacao informada no produto"	})
aAdd(aDescSolu,{"Forma de contratacao do produto nao informada"			,"Informe a forma de contratacao do produto"	})
aAdd(aDescSolu,{"Forma de contratacao do produto informada e invalida"	,"Altere a forma de contratacao do produto"		})

aAdd(aCritProd,{"P001","","PSegVazia",aDescSolu[1,1],aDescSolu[1,2]})
aAdd(aCritProd,{"P002","","PSegValid",aDescSolu[2,1],aDescSolu[2,2]})
aAdd(aCritProd,{"P003","","PForVazia",aDescSolu[3,1],aDescSolu[3,2]})
aAdd(aCritProd,{"P004","","PForValid",aDescSolu[4,1],aDescSolu[4,2]})

If CarregaDados(cAlias,cDataRef,cRegANS)

	If LocalizaCompromisso(cDataRef,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)

		While !(cAlias)->(Eof())

			B3J->(dbGoTo((cAlias)->R_E_C_N_O_))
			PLOBVLDCRI(cRegANS,cCodObri,cAnoComp,cCodComp,aCritProd,"B3J",(cAlias)->R_E_C_N_O_,{},nil,"1",{},B3J->B3J_CODIGO,B3J->B3J_DESCRI)
	
		(cAlias)->(dbSkip())
		
		B3J->(dbCloseArea())

		EndDo //!(cAlias)->(Eof())

	EndIf

EndIf //CarregaDados()

(cAlias)->(dbCloseArea())

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSIPVLPR",ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPVLBN

Funcao criada para validar os registros de beneficiarios da Central de Obrigacoes

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads		Matriz de informacoes da thread
@param cDataRef		Data de referencia
@param cTipData		1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS		Numero de registro da operadora na ANS
@param cEmpresa		Codigo do grupo empresa

@return lRetorno	Retorna .T. para processamento ok e .F. para problema

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPVLBN(cEmp,cFil,aThreads,cDataRef,cRegANS,;
					cEmpresa,nRecno)
Local lRetorno		:= .T.
Local cCodObri		:= ""
Local cAnoComp		:= ""
Local cSazComp		:= ""
Local cCodComp		:= ""
Local cAlias	 	:= "TRBBEN"
Local aCritBen		:= {}
Local aDescSolu		:= {}
Local aAtuCob		:= {}
Local nContador		:= 0
Default cEmp 		:= ""
Default cFil		:= ""
Default aThreads	:= {}
Default cDataRef	:= DTOS(dDataBase)
Default cRegANS		:= ""
Default cEmpresa	:= ""
Default nRecno		:= 0

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPVLBN" + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]",""),ARQUIVO_LOG)

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')

PtInternal(1,AllTrim("PLSIPVLBN " + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]","") + ": " + " validando beneficiarios"))

aAdd(aDescSolu,{"Data de nascimento do beneficiario nao informada"			,"Informe a data de nascimento do beneficiario"	})
aAdd(aDescSolu,{"Data de inclusao / adesão do beneficiario não informada"	,"Informe a data de inclusão / adesao do beneficiario"	})
aAdd(aDescSolu,{"UF do beneficiario não informada"							,"Informe uma UF válida para o beneficiario (NC, AC, AL, AM, AP, BA, CE, DF, ES, GO, MA, MG, MS, PA, PB, PE, PI, PR, RJ, RN, RO, RR, RS, SC, SE, SP ou TO)"})
aAdd(aDescSolu,{"UF informado é invalida."									,"Informe uma UF válida para o beneficiario (NC, AC, AL, AM, AP, BA, CE, DF, ES, GO, MA, MG, MS, PA, PB, PE, PI, PR, RJ, RN, RO, RR, RS, SC, SE, SP ou TO)"})
aAdd(aDescSolu,{"Produto do beneficiario nao informado"						,"Informe um produto para o beneficiario"	})
aAdd(aDescSolu,{"Produto do beneficiario informado e invalido."				,"Atualize o cadastro do Produto/Plano"	})

aAdd(aCritBen,{"B001","","BDtNscVazia"	,aDescSolu[1,1],aDescSolu[1,2]})
aAdd(aCritBen,{"B002","","BDtIncVazia"	,aDescSolu[2,1],aDescSolu[2,2]})
aAdd(aCritBen,{"B003","","BUFVazia"		,aDescSolu[3,1],aDescSolu[3,2]})
aAdd(aCritBen,{"B004","","BUFValid"		,aDescSolu[4,1],aDescSolu[4,2]})
aAdd(aCritBen,{"B005","","BProVazia"		,aDescSolu[5,1],aDescSolu[5,2]})
aAdd(aCritBen,{"B006","","BProValid"		,aDescSolu[6,1],aDescSolu[6,2]})

If CarregaDados(cAlias,cDataRef,cRegANS,cEmpresa,nRecno,0)

	If LocalizaCompromisso(cDataRef,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)

		While !(cAlias)->(Eof())

			nContador++
			B3K->(dbGoTo((cAlias)->R_E_C_N_O_))
			PLOBVLDCRI(cRegANS,cCodObri,cAnoComp,cCodComp,aCritBen,;
						"B3K",(cAlias)->R_E_C_N_O_,@aAtuCob,nil,"1",;
						{},B3K->B3K_MATRIC,B3K->B3K_NOMBEN)
			
			(cAlias)->(dbSkip())
			
			If nContador % 100 == 0 .Or. nContador == 1
				PtInternal(1,AllTrim("PLSIPVLBN " + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "] "," ") + AllTrim(Str(nContador)) + " registros validados"))
			EndIf
		
			B3K->(dbCloseArea())

		EndDo //!(cAlias)->(Eof())

	EndIf
	//Se houve alguma atualização de cobertura, marco para resintetizar os beneficiários dos compromissos
	If Len(aAtuCob) > 0
		AtuCompBen(cRegANS,cCodObri,aAtuCob[1][1],aAtuCob[1][2])
	EndIf
	
EndIf //CarregaDados()

(cAlias)->(dbCloseArea())

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSIPVLBN" + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]",""),ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuCompBen

Marca para resintetizar os beneficiários dos compromissos

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cTriInc		Trimestre de inclusao
@param cTriBlo		Trimestre de bloqueio

@return lRet		retorno logico indicando se a operação ocorreu com sucesso

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtuCompBen(cCodOpe,cCodObr,cTriInc,cTriBlo)
Local lRet	:= .T.
Local cSql	:= ""
Local nRet := 0
Local cAnoInc := Left(cTriInc,4)
Local cObrInc := "0" + Rigth(cTriInc,2)
Local cAnoBlo := Left(cTriBlo,4)
Local cObrBlo := "0" + Rigth(cTriBlo,2)

cSql := " UPDATE " + RetSqlName('B3D') + " SET B3D_SNTBEN='1' "
cSql += " WHERE "
cSql += "	B3D_FILIAL = '" + xFilial('B3D') + "' "
cSql += "	AND B3D_CODOPE = '" + cCodOpe + "' "
cSql += "	AND B3D_CDOBRI = '" + TRBCOM->B3D_CDOBRI + "' "
cSql += "	AND B3D_ANO  BETWEEN '" + cAnoInc + "' AND '" + cAnoBlo + "' "
cSql += "	AND B3D_CODIGO  BETWEEN '" + cObrInc + "' AND '" + cObrBlo + "' "
cSql += "	AND B3D_STATUS <= '3' "

nRet := TCSQLEXEC(cSql)
If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
	nRet := TCSQLEXEC("COMMIT")
Endif

lRet := nRet >= 0

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSIPVLED

Funcao criada para validar os registros de beneficiarios da Central de Obrigacoes

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads		Matriz de informacoes da thread
@param cDataRef		Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param nRecIni		Limite inferior do range de recnos
@param nRecFim		Limite superior do range de recnos
@param cThread		Numero da thread em execucao

@return lRetorno	Retorna .T. para processamento ok e .F. para problema

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSIPVLED(cEmp,cFil,aThreads,cDataRef,cRegANS,;
					nRecIni,nRecFim,cThread)
Local lRetorno		:= .T.
Local cCodObri		:= ""
Local cAnoComp		:= ""
Local cSazComp		:= ""
Local cCodComp		:= ""
Local cAlias	 	:= "TRBDES"
Local aCritBen		:= {}
Local aCritTot		:= {}
Local aDescSolu		:= {}
Local nContador		:= 0
Local lValido		:= .T.

Private __cError	:= ""
Private __cCallStk	:= ""

Default cEmp 		:= ""
Default cFil		:= ""
Default aThreads	:= {}
Default cDataRef	:= DTOS(dDataBase)
Default cRegANS		:= ""
Default nRecIni		:= 0
Default nRecFim		:= 0
Default cThread		:= "1"

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSIPVLED(" + cThread + ")",ARQUIVO_LOG)

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')
PtInternal(1,AllTrim("PLSIPVLED(" + AllTrim(cThread) + "): " + " validando beneficiarios"))
/* 100 posicoes
aAdd(aDescSolu,{"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"})
*/

bBlock := ErrorBlock( { |e| ChecErro(e) } )
BEGIN SEQUENCE

aAdd(aDescSolu,/*001*/{"Trimestre de reconhecimento do evento x despesa nao informado"											,"Informe o trimestre de reconhecimento do evento x despesa"})
aAdd(aDescSolu,/*002*/{"Trimestre de ocorrencia do evento x despesa nao informado"												,"Informe o trimestre de ocorrencia do evento x despesa"})
aAdd(aDescSolu,/*003*/{"Matricula do beneficiario nao informada"																,"Informe a matricula do beneficiario para o evento x despesa"})
aAdd(aDescSolu,/*004*/{"Chave de origem da despesa nao informada"																,"Informe a chave de origem do evento x despesa"})
aAdd(aDescSolu,/*005*/{"Tipo de tabela para evento x despesa nao informado"														,"Informe o tipo de tabela do evento x despesa"})
aAdd(aDescSolu,/*006*/{"Codigo de procedimento para evento x despesa nao informado"												,"Informe o codigo de procedimento do evento x despesa"})
aAdd(aDescSolu,/*007*/{"Data de realizacao do evento x despesa nao informado"													,"Informe a data de realizacao do evento x despesa"})
aAdd(aDescSolu,/*008*/{"Quantidade realizada do evento x despesa nao informado"													,"Informe a quantidade realizada do evento x despesa"})
aAdd(aDescSolu,/*009*/{"Valor de pagamento do evento x despesa nao informado ou informado como zero"							,"Informe um valor de pagamento maior que zero para o evento x despesa"})
aAdd(aDescSolu,/*010*/{"Classificacao ambulatorial do evento x despesa nao informado"											,"Informe uma classificacao ambulatorial ou de internacao para o evento x despesa"})
aAdd(aDescSolu,/*011*/{"Classificacao de internacao do evento x despesa nao informado"											,"Informe uma classificacao ambulatorial ou de internacao para o evento x despesa"})
aAdd(aDescSolu,/*012*/{"Grupo de internacao do evento x despesa nao informado ou invalido"										,"Informe um grupo de internacao para o evento x despesa de internacao"})
aAdd(aDescSolu,/*013*/{"Regime de internacao do evento x despesa nao informado ou invalido"										,"Informe um regime de atendimento para o evento x despesa de internacao"})
aAdd(aDescSolu,/*014*/{"Beneficiario informado invalido no cadastro de beneficiario"											,"Atualize o cadastro do beneficiário informado no evento x despesa para que fique com status Valido "})
aAdd(aDescSolu,/*015*/{"Beneficiario informado nao encontrado na tabela de beneficiario"										,"Informe um beneficiario existente e valido no cadastro de beneficiario para o evento x despesa"})
aAdd(aDescSolu,/*016*/{"Produto informado invalido no cadastro de produto"														,"O codigo do produto / plano informado no evento x despesa nao esta valido no cadastro de produto / plano"})
aAdd(aDescSolu,/*017*/{"Produto informado nao encontrado no cadastro de produto"												,"Informe um produto / plano existente e valido no cadastro de beneficiario para o evento x despesa"})
aAdd(aDescSolu,/*018*/{"O somatorio dos itens 1-Cons. Amb. e 2-Cons. PS nao correspondem ao total do item A-Cons. Med."			,"Verifique os itens 1-Cons. Amb. e 2-Cons. PS para encontrar a diferenca em relacao ao item A-Cons. Med."})
aAdd(aDescSolu,/*019*/{"Vlr. item B-Out. Aten. Amb. nao deve se restringir a soma dos itens 1 a 5 considere outros itens B"		,"O valor do item B-Out. Aten. Amb. deve ser maior que a soma dos itens de 1 a 5. Verifique outros itens B"})
aAdd(aDescSolu,/*020*/{"Total de despesa liq. (item IV) do grupo E-Int. deve corresponder a soma dos itens E11 a E15"			,"Verifique os itens E11 a E15 que devem corresponder ao item E-Internacoes"})
aAdd(aDescSolu,/*021*/{"Beneficiario informado p/ internacao do grupo 3-Obstetrica deve ser do sexo feminino"					,"Informe um beneficiario do sexo feminino para o evento x despesa"})
aAdd(aDescSolu,/*022*/{"Guia com procedimento de parto (normal / cesario) nao classificada no grupo 3-Obstetrica"				,"Classifique a guia com procedimento de parto no grupo 3-Obstetrica"})
aAdd(aDescSolu,/*023*/{"Beneficiario informado para evento x despesa do grupo C50, C53, D05 e D06 deve ser do sexo feminino"	,"Informe um beneficiario do sexo feminino para o evento x despesa"})
aAdd(aDescSolu,/*024*/{"Beneficiario informado para evento x despesa do grupo C61 deve ser do sexo masculino"					,"Informe um beneficiario do sexo masculino para o evento x despesa"})
aAdd(aDescSolu,/*025*/{"Dente ou regiao nao encontrado para o evento x despesa odontologico"									,"Informe um dente x regiao para o evento x despesa odontologico"})
aAdd(aDescSolu,/*026*/{"O somatorio dos itens E1..E3 devem corresponder ao total do item E-Internacoes"							,"Verifique o que compoe os itens E1, E2 e E3 que devem corresponder ao total do item E-Internacoes"})

aAdd(aCritBen,{"E001","","ETriRecVaz"	,aDescSolu[01,1],aDescSolu[01,2],.F.})
aAdd(aCritBen,{"E002","","ETriOcoVaz"	,aDescSolu[02,1],aDescSolu[02,2],.F.})
aAdd(aCritBen,{"E003","","EMatriVaz"	,aDescSolu[03,1],aDescSolu[03,2],.F.})
aAdd(aCritBen,{"E004","","EChavVazia"	,aDescSolu[04,1],aDescSolu[04,2],.F.})
aAdd(aCritBen,{"E005","","ETipTabVaz"	,aDescSolu[05,1],aDescSolu[05,2],.F.})
aAdd(aCritBen,{"E006","","ECodProVaz"	,aDescSolu[06,1],aDescSolu[06,2],.F.})
aAdd(aCritBen,{"E007","","EDatRelVaz"	,aDescSolu[07,1],aDescSolu[07,2],.F.})
aAdd(aCritBen,{"E008","","EQtdRelVaz"	,aDescSolu[08,1],aDescSolu[08,2],.F.})
aAdd(aCritBen,{"E009","","EVlrPagVaz"	,aDescSolu[09,1],aDescSolu[09,2],.F.})
aAdd(aCritBen,{"E010","","EClasVazia"	,aDescSolu[10,1],aDescSolu[10,2],.F.})
aAdd(aCritBen,{"E011","","EClasVazia"	,aDescSolu[11,1],aDescSolu[11,2],.F.})
aAdd(aCritBen,{"E012","","EGrpIntVaz"	,aDescSolu[12,1],aDescSolu[12,2],.F.})
aAdd(aCritBen,{"E013","","ERegAteVaz"	,aDescSolu[13,1],aDescSolu[13,2],.F.})
aAdd(aCritBen,{"E014","","EBenValido"	,aDescSolu[14,1],aDescSolu[14,2],.F.})
aAdd(aCritBen,{"E015","","EBenExiste"	,aDescSolu[15,1],aDescSolu[15,2],.F.})
aAdd(aCritBen,{"E016","","EProValido"	,aDescSolu[16,1],aDescSolu[16,2],.F.})
aAdd(aCritBen,{"E017","","EProExiste"	,aDescSolu[17,1],aDescSolu[17,2],.F.})
aAdd(aCritBen,{"E021","","EBenefFemi"	,aDescSolu[21,1],aDescSolu[21,2],.F.})
aAdd(aCritBen,{"E022","","EGuiParObs"	,aDescSolu[22,1],aDescSolu[22,2],.F.})
aAdd(aCritBen,{"E023","","EBenefFemi"	,aDescSolu[23,1],aDescSolu[23,2],.F.})
aAdd(aCritBen,{"E024","","EBenefMasc"	,aDescSolu[24,1],aDescSolu[24,2],.F.})
aAdd(aCritBen,{"E025","","EDenRegVaz"	,aDescSolu[25,1],aDescSolu[25,2],.F.})
//Criticas totalizadoras
aAdd(aCritTot,{"E018","","ESomaItem1"	,aDescSolu[18,1],aDescSolu[18,2],.T.})
aAdd(aCritTot,{"E019","","ESomaItemB"	,aDescSolu[19,1],aDescSolu[19,2],.T.})
aAdd(aCritTot,{"E020","","ETotalIteE"	,aDescSolu[20,1],aDescSolu[20,2],.T.})
aAdd(aCritTot,{"E026","","ESomIteEX"	,aDescSolu[26,1],aDescSolu[26,2],.T.})
aAdd(aCritTot,{"E000","","AllwaysTrue"	,aDescSolu[26,1],aDescSolu[26,2],.T.})

//Criticas por aquivo
//aAdd(aCritTot,{"E026","referencia origem 00"	,aDescSolu[20,1],aDescSolu[20,2],.T.})
If LocalizaCompromisso(cDataRef,@cCodObri,@cAnoComp,@cSazComp,@cCodComp,cRegANS)
	
	If CarregaDados(cAlias,cDataRef,cRegANS,"",nRecIni,nRecFim)
		nContador:= 0 
	
		While !(cAlias)->(Eof())

			nContador++
			B3L->(dbGoTo((cAlias)->R_E_C_N_O_))
			lValido := PLOBVLDCRI(cRegANS,cCodObri,cAnoComp,cCodComp,aCritBen,"B3L",(cAlias)->R_E_C_N_O_,{},nil,"1",{},B3L->B3L_EVEDES,"")
	
			(cAlias)->(dbSkip())
			
			If nContador % 100 == 0 .Or. nContador == 1
				PtInternal(1,AllTrim("PLSIPVLED(" + cThread + "): " + AllTrim(Str(nContador)) + " registros detalhes validados"))
			EndIf

		EndDo //!(cAlias)->(Eof())

		B3L->(dbCloseArea())
		(cAlias)->(dbCloseArea())
		
	EndIf //CarregaDados()

	ValidaTotais(cDataRef,cRegANS,cCodObri,cAnoComp,cCodComp,nRecIni,nRecFim,cSazComp,aCritTot,cThread)

EndIf //LocalizaCompromisso



END SEQUENCE
ErrorBlock(bBlock)

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLSIPVLED(" + cThread + ")",ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar um erro que ocorreu durante o processo

@param e	Referencia ao erro encontrado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ChecErro(e)

__cError := e:Description
__cCallStk := e:ErrorStack

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Erro durante a validação. Erro: " + __cError + " CallStack: " + __cCallStk ,ARQUIVO_LOG)
BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LocalizaCompromisso

Funcao criada para alimetar as variaveis referente a chave do compromisso se este for encontrado

@param cDataReal	Data de realizacao ou database
@param cCodObri		Chave do obrigacao
@param cAnoComp		Ano do compromisso
@param cSazComp		Chave da sazonalidade
@param cCodComp		Codigo do compromisso
@param cRegANS		Numero de registro da operadora na ANS

@return lRetorno	Retorna Verdadeiro (.T.) se localizou ou Falso (.F.) caso nao encontre

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function LocalizaCompromisso(cDataRef,cCodObri,cAnoComp,cSazComp,cCodComp,cRegANS)
Local lRetorno	:= .T.
Local cDataReal 	:= ""
Default cDataRef	:= DTOS(dDataBase)
Default cCodObri	:= ""
Default cAnoComp	:= ""
Default cSazComp	:= ""
Default cCodComp	:= ""
Default cRegANS	:= '000000'

cDataReal := DataTrimestre(cDataRef)

B3A->(dbSetOrder(2))//B3A_FILIAL + B3A_CODOPE + B3A_TIPO
If B3A->(dbSeek(xFilial("B3A")+cRegANS)) .And. B3A->B3A_ATIVO = '1'
	cCodObri := B3A->B3A_CODIGO
	cSazComp := B3A->B3A_SZNLDD
Else
	lRetorno := .F.
EndIf

B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO
If lRetorno .And. B3D->(dbSeek(xFilial('B3D')+cRegANS+cCodObri+Left(cDataReal,4)+"0"+Right(cDataReal,2)))
	cAnoComp := B3D->B3D_ANO
	cCodComp := B3D->B3D_CODIGO
Else
	lRetorno := .F.
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Semaforo

Funcao criada para abrir e fechar semaforo em arquivo

@param cOpcao		A-abrir; F-Fechar
@param nArquivo		Handle do arquivo no disco

@return nArquivo	Handle do arquivo criado o zero quando fechar

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function Semaforo(cOpcao,nArquivo)
Local cArquivo		:= 'job_eventodespesa.smf'
Default nArquivo	:= 0
Default cOpcao		:= 'A'

Do Case

Case cOpcao == 'A' //Vou criar/abrir o semaforo/arquivo

	nArquivo := FCreate(cArquivo)

Case cOpcao == 'F' //Vou apagar/fechar o semaforo/arquivo

	If FClose(nArquivo)
		nArquivo := 0
	EndIf

EndCase

Return nArquivo
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaDados

Funcao cria a area de trabalho TRBXXX com as informacoes de produtos, beneficiarios ou despesas a validarem

@param cAlias		Area de trabalho corrente
@param cDataRef		Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param cEmpresa		Codigo do grupo empresa
@param nRecIni		Limite inferior do range de recnos
@param nRecFim		Limite superior do range de recnos

@return lRetorno	retorno logico indicando se foi .T. ou nao .F. encontrado registros

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaDados(cAlias,cDataRef,cRegANS,cEmpresa,nRecIni,nRecFim)
Local cSql			:= ""
Local lRetorno		:= .F.
Default cAlias		:= ""
Default cDataRef	:= DTOS(dDataBase)
Default cRegANS		:= '000000'
Default cEmpresa	:= ""
Default nRecIni		:= 0
Default nRecFim		:= 0

If cAlias == "TRBPRO"

	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B3J") + " WHERE B3J_FILIAL = '" + xFilial("B3J") + "' "
	cSql += "AND B3J_CODOPE = '" + cRegANS + "' AND B3J_STATUS <> '2' AND D_E_L_E_T_ = ' '"

ElseIf cAlias == "TRBBEN"

	cSql := " SELECT R_E_C_N_O_ FROM " + RetSqlName("B3K") + " " 
	If nRecIni > 0
		cSql += "WHERE R_E_C_N_O_ = " + AllTrim(Str(nRecIni)) + " "
	Else
		cSql += " WHERE B3K_FILIAL = '" + xFilial("B3K") + "' AND B3K_CODOPE = '" + cRegANS + "' "
		If !Empty(cEmpresa)
			cSql += "AND SUBSTRING(B3K_MATRIC,1,8) = '" + AllTrim(cEmpresa) + "' "
		EndIf
		cSql += "AND B3K_STATUS <> '2' AND D_E_L_E_T_ = ' '"
	EndIf 

ElseIf cAlias == "TRBDES"

	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' "
	cSql += "AND B3L_CODOPE = '" + cRegANS + "' AND B3L_STATUS = '1' AND B3L_EVEDES <> B3L_MATRIC AND D_E_L_E_T_ = ' '"
	If nRecIni > 0
		cSql += "AND R_E_C_N_O_ BETWEEN " + AllTrim(Str(nRecIni)) + " AND " + AllTrim(Str(nRecFim)) + " "
	EndIf

ElseIf cAlias == "TRBTOT"

	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B3L") + " WHERE B3L_FILIAL = '" + xFilial("B3L") + "' "
	cSql += "AND B3L_CODOPE = '" + cRegANS + "' AND B3L_STATUS = '1' AND B3L_EVEDES = B3L_MATRIC AND D_E_L_E_T_ = ' '"
	If nRecIni > 0
		cSql += "AND R_E_C_N_O_ BETWEEN " + AllTrim(Str(nRecIni)) + " AND " + AllTrim(Str(nRecFim)) + " "
	EndIf

EndIf

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias,.F.,.T.)

If Empty(cAlias) .Or. (cAlias)->(Eof())
	lRetorno := .F.
Else
	lRetorno := .T.
EndIf

If cAlias == "TRBBEN"
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + "(" + AllTrim(cEmpresa) + "): " + cSql,ARQUIVO_LOG)
ElseIf cAlias == "TRBDES"
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + "(" + AllTrim(Str(nRecIni)) + "/" + AllTrim(Str(nRecFim)) + "): " + cSql,ARQUIVO_LOG)
ElseIf cAlias == "TRBPRO"
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + "(" + cRegANS + "): " + cSql,ARQUIVO_LOG)
EndIf

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSIPRTV

Funcao criada para retornar a lista de rotinas / jobs de validacao

@param cDado		Variavel passada por referencia para receber a lista de opcoes selecionada do F3
@description
	Lista de opcoes
	1 - Produtos / Plano
	2 - Beneficiarios
	3 - Eventos X Despesas 

@return cDados		Lista de opcoes selecionadas no F3 separadas por virgula

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSSIPRTV(cDado)
Local oDlg		:= Nil
Local aConjunto	:= {}
Local nFor		:= 0
Local nOpc		:= 0
Local bOK		:= { || nOpc := 1, oDlg:End() }
Local bCancel	:= { || oDlg:End() }
Default cDado	:= ''

aAdd(aConjunto,{'1','Produtos / Planos'	,.F.})
aAdd(aConjunto,{'2','Beneficiarios'		,.F.})
aAdd(aConjunto,{'3','Eventos x Despesas',.F.})

DEFINE MSDIALOG oDlg TITLE 'Conjuntos a processar' FROM 008.0,010.3 TO 036.4,100.3 OF GetWndDefault()
@ 020,012 SAY oSay PROMPT 'Selecione o(s) conjunto(s) a serem processados' SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE
oConjunto := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
oConjunto:AddColumn(TcColumn():New(" "			,{ || IF(aConjunto[oConjunto:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) }	,"@!",Nil,Nil,Nil,015,.T.,.T.,Nil,Nil,Nil,.T.,Nil))     
oConjunto:AddColumn(TcColumn():New('Codigo'		,{ || OemToAnsi(aConjunto[oConjunto:nAt,1]) }																		,"@!",Nil,Nil,Nil,020,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:AddColumn(TcColumn():New('Descricao'	,{ || OemToAnsi(aConjunto[oConjunto:nAt,2]) }																		,"@!",Nil,Nil,Nil,200,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:SetArray(aConjunto)         
oConjunto:bLDblClick := { || aConjunto[oConjunto:nAt,3] := Eval( { || nIteMar := 0, aEval(aConjunto, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 12 .Or. aConjunto[oConjunto:nAt, 3],IF(aConjunto[oConjunto:nAt,3],.F.,.T.),.F.) })}
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpc == 1
                  
   cDado := ""
   For nFor := 1 To Len(aConjunto)
       If aConjunto[nFor,3]
          cDado += aConjunto[nFor,1]+","
       Endif 
   Next

Endif
                                  
//Tira a virgula do final
If Subs(cDado,Len(cDado),1) == ","
	cDado := Subs(cDado,1,Len(cDado)-1)
EndIf 

Return nOpc == 1
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ListaEmpresas

Funcao criada para retornar a lista de empresas encontradas na tabela de beneficiarios

@param cRegANS		Numero de registro da operadora na ANS

@return aEmpresas	Matriz com o codigo das empresas encontradas 

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ListaEmpresas(cRegANS)
Local aEmpresas := {}
Local cSql		:= ""
Default cRegANS	:= ""

cSql := "SELECT DISTINCT SUBSTRING(B3K_MATRIC,1,8) B3K_MATRIC  FROM " + RetSqlName("B3K") + " WHERE B3K_FILIAL = '" + xFilial("B3K") + "' "
cSql += "AND B3K_CODOPE = '" + cRegANS + "' AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TEMP",.F.,.T.)

If !TEMP->(Eof())

	While !TEMP->(Eof())
	
		aAdd(aEmpresas,TEMP->B3K_MATRIC)
		TEMP->(dbSkip())
	
	EndDo

EndIf

TEMP->(dbCloseArea())

Return aEmpresas
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ListaRecnos

Funcao criada para retornar quatro range de recnos dos registros nao validados da tabela de despesa

@param cRegANS		Numero de registro da operadora na ANS

@return aRecnos	Matriz com os ranges de recnos encontrados

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ListaRecnos(cRegANS)
Local aRecnos	:= {}
Local cSql		:= ""

cSql := "SELECT MIN(R_E_C_N_O_) INI1, MAX(R_E_C_N_O_)/4 FIM1, MAX(R_E_C_N_O_)/4 INI2, MAX(R_E_C_N_O_)/2 FIM2, MAX(R_E_C_N_O_)/2 INI3, MAX(R_E_C_N_O_) - (MAX(R_E_C_N_O_)/4) FIM3, MAX(R_E_C_N_O_) - (MAX(R_E_C_N_O_)/4) INI4, MAX(R_E_C_N_O_) FIM4 "
cSql += "FROM " + RetSqlName("B3L") + " "
cSql += "WHERE B3L_FILIAL = '" + xFilial("B3L") + "' AND B3L_CODOPE = '" + cRegANS + "' AND B3L_STATUS <> '2' AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TEMP",.F.,.T.)

If !TEMP->(Eof())

	While !TEMP->(Eof())
	
		aAdd(aRecnos,{TEMP->INI1,TEMP->FIM1,TEMP->INI2,TEMP->FIM2,TEMP->INI3,TEMP->FIM3,TEMP->INI4,TEMP->FIM4})
		TEMP->(dbSkip())
	
	EndDo

EndIf

TEMP->(dbCloseArea())

Return aRecnos
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidaTotais

Funcao criada para validar os registros totalizadores de despesa

@param cDataRef		Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param cCodObri		Chave da obrigacao
@param cAnoComp		Ano do compromisso
@param cCodComp		Chave do compromisso
@param nRecIni		Limite inferior do range de recnos
@param nRecFim		Limite superior do range de recnos
@param cSazComp		Sazonalidade do compromisso
@param aCritTot		Matriz de criticas totalizadoras
@param cThread		Numero da thread em execucao

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ValidaTotais(cDataRef,cRegANS,cCodObri,cAnoComp,cCodComp,nRecIni,nRecFim,cSazComp,aCritTot,cThread)
Local nContador		:= 0
Local cItem			:= ""
Local cAlias		:= "TRBTOT"
Local aCriAux		:= {}
Local lValido	:= .F.
Default cDataRef	:= ""
Default cRegANS	:= ""
Default cCodObri	:= ""
Default cAnoComp	:= ""
Default cCodComp	:= ""
Default nRecIni	:= 0
Default nRecFim	:= 0
Default cSazComp	:= ""
Default aCritTot	:= {}
Default cThread	:= "0"

If CarregaDados(cAlias,cDataRef,cRegANS,"",nRecIni,nRecFim)

	While !(cAlias)->(Eof())

		nContador++
		B3L->(dbGoTo((cAlias)->R_E_C_N_O_))
		cItem := AllTrim(B3L->B3L_CLAAMB)

		If cItem == "A"//Validar o item A - critica E018
			aCriAux := {aCritTot[1]}
		ElseIf cItem == "B"//Validar o item B - critica E019
			aCriAux := {aCritTot[2]}
		ElseIf cItem $ "E11,E12,E13,E14,E15"//Validar o itens E11..E15 - critica E020
			aCriAux := {aCritTot[3]}
		ElseIf cItem $ "E1,E2,E3"//Validar os itens E1,E2 e E3 - critica E026
			aCriAux := {aCritTot[4]}
		Else
			aCriAux := {aCritTot[5]}
		EndIf
		
		If Len(aCriAux) > 0
			lValido := PLOBVLDCRI(cRegANS,cCodObri,cAnoComp,cCodComp,aCriAux,;
										"B3L",B3L->(Recno()),{},nil,"1",;
									{},B3L->B3L_EVEDES,"")
		EndIf
		
		If nContador % 100 == 0 .Or. nContador == 1
			PtInternal(1,AllTrim("PLSIPVLED(" + cThread + "): " + AllTrim(Str(nContador)) + " registros totalizadores validados"))
		EndIf
		
		(cAlias)->(dbSkip())

	EndDo
	
	(cAlias)->(dbCloseArea())

EndIf

Return 

/*
Funcao criada para definir o pergunte do schedule 
*/
Static Function SchedDef()
Local aOrdem := {}
Local aParam := {}

aParam := { "P",;
			"PLSVALSIP",;
			,;
			aOrdem,;
			""}


Return aParam

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataTrimestre

Funcao criada para transformar a data em trimestre valido para o SIP

@param cData	Data (AAAAMMDD) que sera transformata em trimestre (AAAAMM) ou AAAAMMDD inicial ou final do trimestre
@param nOpc		Tipo de retorno	
	1 - monto o retorno da data AAAAMMDD inicial
	2 - monto o retorno da data AAAAMMDD final
	3 - default - monto o retorno do trimestre AAAAMM

@return cTrimestre	Retorno o trimestre identificado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function DataTrimestre(cData,cOpc)
Local nTrimestre	:= 1
Local nAscan		:= 0
Local cTrimestre	:= ""
Local aPeriodos		:= {}
Default cData		:= DTOS(dDataBase)
Default cOpc		:= ""// "" - AAAADD, "1" - AAAAMMDD inicial, "2" - AAAAMMDD final

aAdd(aPeriodos,{"01","02","03"})
aAdd(aPeriodos,{"04","05","06"})
aAdd(aPeriodos,{"07","08","09"})
aAdd(aPeriodos,{"10","11","12"})

//Identifico o trimestre que pertence a data
nAscan := Ascan( aPeriodos,{|x| x[1] == Substr(cData,5,2) .Or. x[2] == Substr(cData,5,2) .Or. x[3] == Substr(cData,5,2)})
If nAscan > 0//Devo proteger nTrimestre de receber zero
	nTrimestre := nAscan
EndIf

If cOpc == "1"//monto o retorno da data AAAAMMDD inicial

	cTrimestre := SubStr(cData,1,4)
	cTrimestre += aPeriodos[nTrimestre,1]
	cTrimestre += "01"

ElseIf cOpc == "2"//monto o retorno da data AAAAMMDD final

	cTrimestre := SubStr(cData,1,4)
	cTrimestre += aPeriodos[nTrimestre,3]
	If nTrimestre == 1
		If SubStr(cTrimestre,5,2) == "02"
			If Val(SubStr(cTrimestre,1,4)) % 4 == 0
				cTrimestre += "29"
			Else
				cTrimestre += "28"
			EndIf
		Else
			cTrimestre += "31"
		EndIf
	Else 
		If SubStr(cTrimestre,5,2) $ "04,06,09,10"
			cTrimestre += "30"
		Else
			cTrimestre += "31"
		EndIf
	EndIf

Else//monto o retorno do trimestre AAAAMM
	cTrimestre := Substr(cData,1,4)+PADL(Alltrim(Str(nTrimestre)),2,"0")
EndIf

Return cTrimestre

//Chamadas de funcoes para retirar os warnings de compilacao
SchedDef()