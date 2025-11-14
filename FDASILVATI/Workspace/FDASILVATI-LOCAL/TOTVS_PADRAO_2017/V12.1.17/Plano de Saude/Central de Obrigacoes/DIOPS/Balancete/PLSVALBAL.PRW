//TODO criar validação de codigo municipio IBGE
#include 'totvs.ch'
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF
#DEFINE ARQUIVO_LOG "job_valida_balancete.log"
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSBALVAL

Funcao criada para carregar os jobs de sentetizacao referente ao Diops para a central de obrigacoes (B3L)

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSBALVAL()
	Local aSay     := {}
	Local aButton  := {}
	Local nOpc     := 0
	Local Titulo	:= 'Validaçoes - SIB'
	Local cDesc1	:= 'Esta rotina fará as validações referente ao Balancete para o '
	Local cDesc2	:= 'DIOPS no núcleo de informações e obrigações.'
	Local cDesc3	:= ""
	Local lOk		:= .T.
	Local cDataRef	:= "" //Data informada pelo usuaio
	Local cRegANS	:= "" //Codigo de registro da operadora
	Local cTipProc	:= "" //Tipo de processamento 1=Beneficiarios; 2=Eventos x Despesa

	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )

	aAdd( aButton, { 5, .T., { || nOpc := 1, Pergunte('PLSVALBLC',.T.,Titulo,.F.) } } )
	aAdd( aButton, { 1, .T., { || nOpc := 2, Iif( ValidaPergunta(), FechaBatch(), nOpc := 0 ) } } )
	aAdd( aButton, { 2, .T., { || FechaBatch() } } )

	FormBatch( Titulo, aSay, aButton, , 200, 450 )

	If nOpc == 2

		cRegANS	:= mv_par01
	
		If !Empty(cRegANS)
			PLSVALBLC(cRegANS)
		Else
			MsgInfo("Para confirmar o processamento informe todos os parâmetros.","TOTVS")
			Pergunte('PLSVALBLC',.T.,Titulo,.F.)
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
		cMsg += "Qual a operadora padrao ?" + CRLF
	EndIf

	If !lRet
		MsgInfo("Os seguintes parametros nao foram respondidos: " + CRLF + CRLF + cMsg ,"TOTVS")
	EndIf

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSVALBLC

Funcao de importacao de eventos x despesas do PLS para o NIO - B3L

@param cDataRef		Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param cTipProd		1-Produtos, 2-Beneficiario, 3-Despesas

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALBLC(cRegANS,nRecno)
	Local nArquivo		:= 0 //handle do arquivo/semaforo
	Local nFor			:= 0
	Local lContinua	:= .T. //Indica se deve .T. ou nao .F. continuar
	Local aThreads	:= {}
	Local aTipProc	:= {}
	Local aEmpresas	:= {}
	Local cTipProc	:= '2'
	Local cDataRef	:= DTOS(dDataBase)
	DEFAULT cRegANS	:= mv_par01
	DEFAULT nRecno 	:= 0

	bBlock := ErrorBlock( { |e| ChecErro(e) } )
	BEGIN SEQUENCE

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

		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLSVALBLC",ARQUIVO_LOG)

		//Validacao dos beneficiarios
		StartJob("PLDIOVLBLC",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cRegANS,cEmpAnt,Nil,"1",{},nRecno,.T.)

		//Fecha semaforo
		nArquivo := Semaforo('F',nArquivo)

	Recover
		//disarmTransaction()	
		PObrInErro()
			
	END SEQUENCE

	ErrorBlock(bBlock)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChecErro

Funcao criada para capturar o erro e pilha de chamado atulizando as variaveis __cError e __cCallStk
As variaveis devem ser definidas como private nas rotinas que irao ter o controle SEQUENCE implementado

@param e objeto erro

@author TOTVS PLS Team
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
STATIC FUNCTION ChecErro(e)
	__cError := e:Description
	__cCallStk := e:ErrorStack
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Erro: " + __cError + " CallStack: " + __cCallStk,ARQUIVO_LOG)
	BREAK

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
	"JobSIB"+StrZero(nTipProc,2),;		//02-
	"Nao",;								//03-
	nTipProc,;							//04-
	0,;									//05-
	Time(),;							//06-
	"",;								//07-
	"",;								//08-
	"JobSIBSta"+StrZero(nTipProc,2),;	//09-
	"BR_VERDE",;						//10-
	"JobSIBPerc"+StrZero(nTipProc,2),;	//11-
	Nil,;								//12-
	"JobSIBProc"+StrZero(nTipProc,2),;	//13-
	"JobSIBEvPr"+StrZero(nTipProc,2),;	//14-
	0,;									//15-
	"JobSIBEvDs"+StrZero(nTipProc,2),;	//16-
	0,;									//17-
	"Normal",;							//18-
	0,;									//19-
	0,;									//20-
	.F.,;								//21-
	{},;								//22-
	})

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLDIOVLBLC

Funcao criada para validar os registros de beneficiarios da Central de Obrigacoes

@param cEmp			Empresa do sistema
@param cFil			Filial do sistema
@param aThreads		Matriz de informacoes da thread
@param cDataRef		Data de referencia
@param cTipData		1-Digitacao,2-Pagamento,3-Procedimento
@param cRegANS			Numero de registro da operadora na ANS
@param cEmpresa		Codigo do grupo empresa
@param cTipo			1=Job Validação;2=Comparação espelhos;3=Arq. Retorno

@return lRetorno	Retorna .T. para processamento ok e .F. para problema

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLDIOVLBLC(cEmp,cFil,aThreads,cDataRef,cRegANS,cEmpresa,oModel,cTipo,aCrit,nRecno,lJob)
	Local lRet			:= .T.
	Local cCodObri		:= ""
	Local cAnoComp		:= ""
	Local cSazComp		:= ""
	Local cCodComp		:= ""
	Local cAlias	 	:= "TRBBAL"
	Local aRegras		:= {}
	Local aRet			:= {}
	Local aAreaB8A		:= {}
	Local nContador	:= 0
	Default cEmp 		:= ""
	Default cFil		:= ""
	Default cDataRef	:= DTOS(dDataBase)
	Default cRegANS	:= ""
	Default cEmpresa	:= ""
	Default cTipo		:= "1" //cTipoVld		1=Job Validação;2=Comparação espelhos;3=Arq. Retorno
	Default nRecno	:= 0
	Private __cError	:= ""
	Private __cCallStk 	:= ""
	Default oModel		:= nil
	Default aThreads		:= {}
	Default aCrit			:= {}
	Default lJob			:= .F.

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLDIOVLBLC" + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]",""),ARQUIVO_LOG)
	If lJob
		RpcSetType(3)
		RpcSetEnv(cEmp,cFil,,,'PLS')
	EndIf
	PtInternal(1,AllTrim("PLDIOVLBLC " + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]","") + ": " + " validando contas do balancete"))

	aAreaB8A		:= B8A->(GetArea())

	If oModel == Nil
		//Carrego os dados nunca validados
		If SelecContas(cAlias,cRegANS,cEmpresa,nRecno)
		
			While !(cAlias)->(Eof())
					
				aRegras := {}
				aRegras := getRegBal()
				nContador++
				B8A->(dbGoTo((cAlias)->R_E_C_N_O_))
				lRet := PLOBVLDCRI(B8A->B8A_CODOPE,B8A->B8A_CODOBR,B8A->B8A_ANOCMP,B8A->B8A_CDCOMP,aRegras,;
					"B8A",(cAlias)->R_E_C_N_O_,Nil,Nil,cTipo,;
					aCrit,B8A->(B8A_FILIAL+B8A_CODOPE+B8A_CODOBR+B8A_ANOCMP+B8A_CDCOMP+B8A_CONTA),"")
					
				(cAlias)->(dbSkip())
					
				If nContador % 100 == 0 .Or. nContador == 1
					PtInternal(1,AllTrim("PLDIOVLBLC " + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "] "," ") + AllTrim(Str(nContador)) + " registros validados"))
				EndIf
				
				B8A->(dbCloseArea())
		
			EndDo //!(cAlias)->(Eof())
			
		EndIf //SelecContas()
	
		(cAlias)->(dbCloseArea())
	
	Else
		MontaCriticas(aRegras)
		lRet := PLOBVLDCRI(B8A->B8A_CODOPE,B8A->B8A_CODOBR,B8A->B8A_ANOCMP,B8A->B8A_CDCOMP,aRegras,;
			"B8A",,,oModel,cTipo,;
			aCrit,B8A->(B8A_FILIAL+B8A_CODOPE+B8A_CODOBR+B8A_ANOCMP+B8A_CDCOMP+B8A_CONTA),"")
	EndIf //oModel == Nil

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Termino PLDIOVLBLC" + Iif(!Empty(cEmpresa),"[" + AllTrim(cEmpresa) + "]. Total Reg. Proc.: " + Alltrim(str(nContador)),""),ARQUIVO_LOG)

	B8A->(RestArea(aAreaB8A))

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaCriticas

Funcao criada para alimetar as variaveis referente a chave do compromisso se este for encontrado

@param aRegras		Array de críticas. Estrututa:	[1]Código da crítica,
														[2]Código da crítica na ANS,
														[3]Função de validação,
														[4]Descrição da crítica,
														[5]Solução,
														[6]Indicação de crítica totalizadora (SIP),
														[7]Campo afetado pela crítica

@return lRetorno	Retorna Verdadeiro (.T.) se localizou ou Falso (.F.) caso nao encontre

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MontaCriticas(aRegras)
	                      
//aAdd(aRegras,{"D001","    ","DIOVLDD001"	,"Conta não existe no plano de contas da ANS"																,"Preencher o código da conta conforme RN 418 e posteriores"	,.F.,"B8A_CONTA"})
	aAdd(aRegras,{"D002","    ","DIOVLDD002"	,"Valor da conta é diferente do valor da soma de seus subitens"										,"Verifique o valor dos itens e ajuste a diferença"	,.F.,"B8A_CONTA"})
	aAdd(aRegras,{"D003","    ","DIOVLDD003"	,"Para esta conta o do saldo final deve ser menor ou igual a zero"										,"Forceça um valor menor ou igual a zero "	,.F.,"B8A_SALFIN"})
	aAdd(aRegras,{"D004","    ","DIOVLDD004"	,"Conta não existe no Plano de Contas da ANS"										,"Exclua este item e envio novamente com o código correto."	,.F.,"B8A_CONTA"})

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
	Local lRetorno		:= .T.
	Default cDataRef	:= DTOS(dDataBase)
	Default cCodObri	:= ""
	Default cAnoComp	:= ""
	Default cSazComp	:= ""
	Default cCodComp	:= ""
	Default cRegANS	:= '000000'

	B3A->(dbSetOrder(2))//B3A_FILIAL + B3A_CODOPE + B3A_TIPO
	If B3A->(dbSeek(xFilial("B3A")+cRegANS+'2'+'1'))
		cCodObri := B3A->B3A_CODIGO
		cSazComp := B3A->B3A_SZNLDD
	Else
		lRetorno := .F.
	EndIf

	B3D->(dbSetOrder(3)) //B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_TIPOBR+B3D_STATUS
	If lRetorno  .AND. B3D->(dbSeek(xFilial('B3D')+cRegANS+cCodObri+Left(cDataRef,4)+"2"))
	
		Do While !B3D->(Eof()) .AND. xFilial('B3D')+cRegANS+cCodObri+Left(cDataRef,4)+"2" ==;
				B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_TIPOBR)
			If !(B3D->B3D_STATUS  == "6")
				cAnoComp := B3D->B3D_ANO
				cCodComp := B3D->B3D_CODIGO
				lRetorno := .T.
				Exit
			Else
				lRetorno := .F.
			EndIf
					
			B3D->(DbSkip())
		EndDo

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
/*/{Protheus.doc} SelecContas

Funcao cria a area de trabalho TRBBAL com as informacoes de beneficiarios a validarem

@param cAlias		Area de trabalho corrente
@param cDataRef	Data de referencia
@param cRegANS		Numero de registro da operadora na ANS
@param cEmpresa	Codigo do grupo empresa
@param nRecIni		Limite inferior do range de recnos
@param nRecFim		Limite superior do range de recnos

@return lRetorno	retorno logico indicando se foi .T. ou nao .F. encontrado registros

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function SelecContas(cAlias,cRegANS,cEmpresa,nRecno)
	Local cSql			:= ""
	Local lRetorno		:= .F.
	Default cAlias		:= ""
	Default cRegANS		:= '000000'
	Default cEmpresa	:= ""
	Default nRecno		:= 0

	If cAlias == "TRBBAL"

		cSql := " SELECT DISTINCT B8A.R_E_C_N_O_ "
		cSql += " FROM " + RetSqlName("B8A") + " B8A "
		cSql += " WHERE B8A_FILIAL = '" + xFilial("B8A") + "' "
		If nRecno = 0 //Pego todos as contas com valid. pdte
			cSql += " AND B8A_CODOPE = '" + cRegANS + "' "
			cSql += " AND B8A_STATUS = '1' "
			cSql += " AND B8A.D_E_L_E_T_ = ' ' "
		Else //Pego a conta selecionado
			cSql += " AND B8A.R_E_C_N_O_ = " + Alltrim(str(nRecno)) + " "
		EndIf

	EndIf

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias,.F.,.T.)

	If Empty(cAlias) .Or. (cAlias)->(Eof())
		lRetorno := .F.
	Else
		lRetorno := .T.
	EndIf

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] " + cAlias + "(" + AllTrim(cEmpresa) + "): " + cSql,ARQUIVO_LOG)

Return lRetorno
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSSIBRTV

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
Function PLSDIORTV(cDado)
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
	@ 020,012 SAY oSay PROMPT 'Selecione o(s) conjunto(s) a serem procesados' SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE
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

Return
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

/*
Funcao criada para definir o pergunte do schedule 
*/
Static Function SchedDef()
	Local aOrdem := {}
	Local aParam := {}

	aParam := { "P",;
		"PLSVALBLC",;
		,;
		aOrdem,;
		""}

Return aParam

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSEXIBAL

Funcao criada para verificar se existe balancete para determinado compromisso.
Sera chamada na importacao de todos os quadros como pre-requisito para continuidade do processo

@param	cCodOpe	Numero de registro da operadora
@param	cCodObr	Codigo da obrigacao
@param	cAnoCmp	Ano do compromisso
@param	cCdComp	Codigo do compromisso

PLSEXIBAL(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSEXIBAL(oModel,cFStruct,cFCodOpe,cFAno,cFObri)//B8A_FILIAL+B8A_CODOPE+B8A_CODOBR+B8A_ANOCMP+B8A_CDCOMP+B8A_CONTA+B8A_STATUS
	Local lRetorno		:= .T.
	Local cSql			:= ""
	Local cCodOpe		:= ""
	Local cCodObr		:= ""
	Local cAnoCmp		:= ""
	Local cCdComp		:= ""
	Local cRefere		:= ""
	Default cFStruct	:= ""
	Default cFCodOpe	:= ""
	Default cFAno		:= ""
	Default cFObri	:= ""

	cCodOpe := oModel:GetValue(cFStruct,cFCodOpe)
	cAnoCmp := oModel:GetValue(cFStruct,cFAno)
	cCodObr := oModel:GetValue(cFStruct,cFObri)

	cSql := "SELECT B8A_CONTA FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL = '" + xFilial("B8A") + "' AND B8A_CODOPE = '" + cCodOpe + "' AND B8A_CODOBR = '" + cCodObr + "'AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += "AND B8A_CDCOMP = '" + cCdComp + "' AND D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBB",.F.,.T.)
	
	If TRBB->(Eof())
		lRetorno := .F.
		cMsgErro := "'Quadro referente ao Balancete do trimestre não importado! Efetuar a importação do Balancete do trimestre que está sendo gerado."
		Help( ,, 'HELP',,  cMsgErro, 1, 0)
	EndIf
	
	TRBB->(dbCloseArea())

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD002

Funcao criada para validar Critica D002
Valor da conta é diferente do valor da soma de seus subitens

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD001(oModel)
	Local lRet := .T.

	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCodComp:= ""	
	Local cConta 	:= ""	

	Default oModel := Nil	

	If oModel == Nil
		cCodOpe  	:= AllTrim(B8A->B8A_CODOPE)
		cCodObr  	:= AllTrim(B8A->B8A_CODOBR)
		cAnoCmp  	:= AllTrim(B8A->B8A_ANOCMP)
		cCodComp 	:= AllTrim(B8A->B8A_CDCOMP)	
		cConta 	:= AllTrim(B8A->B8A_CONTA)	
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOPE' )) 
		cCodObr	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOBR' )) 
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_ANOCMP' )) 
		cCodComp:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CDCOMP' ))
		cConta 	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CONTA' ))
	EndIf

	//SELECT B8A_CONTA, B8A_SALFIN FROM B8AT10 WHERE B8A_CONTA LIKE '2%' AND LEN(B8A_CONTA) = 2 AND B8A_CONTA <> '29' OR B8A_CONTA = '2' 
	cSql := " SELECT B8A_SALFIN , ( " 
	cSql += " 		SELECT Sum(B8A_SALFIN) "
	cSql += "		FROM " + RetSqlName("B8A") 
	cSql += " 		WHERE B8A_FILIAL = '" + xFilial("B8A") + "' " 
	cSql += " 				AND B8A_CODOPE = '" + cCodOpe + "' "
	cSql += " 				AND B8A_CODOBR = '" + cCodObr + "' "
	cSql += " 				AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += " 				AND B8A_CDCOMP = '" + cCodComp + "' "
	cSql += " 				AND ( B8A_CONTA like '" + cConta + "%' "
	If cConta == "4"
		cSql += " 				OR B8A_CONTA = '61' )"
	Else
		cSql += " ) "
	EndIf
	If cConta == "1"
		cSql += " 			AND B8A_CONTA <> '19' "
	ElseIf cConta == "2"
		cSql += " 			AND B8A_CONTA <> '29' "
	EndIf
	cSql += " 				AND LEN(B8A_CONTA) = " + AllTrim(Str(Len(cConta)+1)) + " " 
	cSql += " 				AND D_E_L_E_T_ = ' ' "
	cSql += "		) SUMFILHOS "
	cSql += "	FROM " + RetSqlName("B8A") 
	cSql += "	WHERE B8A_FILIAL = '" + xFilial("B8A") + "' " 
	cSql += "			AND B8A_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8A_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8A_CDCOMP = '" + cCodComp + "' "
	cSql += "			AND B8A_CONTA = '" + cConta + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())
		
		lRet := TRBCON->SUMFILHOS == 0 .OR. TRBCON->B8A_SALFIN - TRBCON->SUMFILHOS == 0
			
	EndIf

	TRBCON->(dbCloseArea())
	
Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD003

Funcao criada para validar Critica D003
Para esta conta o do saldo final deve ser menor ou igual a zero

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD002(oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local aNegativo := {"12211909","122119099","12212909","122129099","12213909",;
						"122139099","12218909","122189099","12221909","122219099",;
						"12222909","122229099","12223909","122239099","12228909",;
						"122289099","12311109","12311209","12312109","12312209",;
						"123219019","123219029","123229019","123229029","123311019",;
						"123312019","123321019","123322019","12341109","123411091",;
						"12341209","123412091","12342109","123421091","12342209",;
						"123422091","123911019","123911089","123912089","123921019",;
						"123921089","123922089","124119019","124119029","124119089",;
						"124129019","124129029","124129089","127619019","127719019",;
						"127729019","127819019","13111909","131119099","13112909",;
						"131129099","13113909","131139099","13118909","131189099",;
						"13121909","131219099","13122909","131229099","13123909",;
						"131239099","13128909","131289099","131419012","131419019",;
						"131419022","131419029","131429012","131429019","131429082",;
						"131429089","131439012","131439022","131489012","131489019",;
						"131819012","131819019","132119019","132119029","132129019",;
						"132129029","132139019","132139029","132149019","132149029",;
						"132159019","132159029","132319019","13241902","132419021",;
						"132419022","13241903","13281909","132819091","132819098",;
						"13311902","13311903","13312902","13312903","13321902",;
						"13321903","13322902","13322903","13331902","13332902",;
						"13341902","13341903","13342902","13342903","13411902",;
						"134119021","134119022","134119023","134119024","134119029",;
						"13411903","134119031","134119032","134119033","134119034",;
						"134119039","13412902","134129021","134129022","134129029",;
						"13412903","134129031","134129032","134129039",;
						"216119012","216119022","217119019","217219019","237719019",;
						"237729019","238829019","238839019","238889089","2512",;
						"25121","251219","25121901","251219011","251219012",;
						"25325","253259","25325901","253259011","253259012",;
						"255","2551","25511","255119","25511901",;
						"255119011"}

		Default oModel := Nil	

	If oModel == Nil
		cConta 	:= AllTrim(B8A->B8A_CONTA)	
		nSldFin	:= B8A->B8A_SALFIN
	Else
		cConta 	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CONTA' ))
		nSldFin 	:= oModel:GetValue( 'B8AMASTER', 'B8A_SALFIN' )
	EndIf

	nPos := Ascan( aNegativo,{|x| x == cConta })

	lRet := nPos == 0 .OR. nSldFin <= 0	
	
Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD003

Funcao criada para validar Critica D004
Conta não existe no Plano de Contas da ANS

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author everton.mateus
@since 19/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD003(oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local aPerIni := {}
	Local aPerFim := {}
	Default oModel := Nil	

	aAdd(aPerIni,{"01","04","07","10"})
	aAdd(aPerFim,{"03","06","09","12"})

	If oModel == Nil
		cAnoCmp  	:= AllTrim(B8A->B8A_ANOCMP)
		cCodComp 	:= AllTrim(B8A->B8A_CDCOMP)	
		cConta 	:= AllTrim(B8A->B8A_CONTA)	
	Else
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_ANOCMP' )) 
		cCodComp	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CDCOMP' ))
		cConta 	:= AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CONTA' ))
	EndIf

	cDataFim := cAnoCmp + aPerFim[1,val(cCodComp)] + "99"
	cDataIni := cAnoCmp + aPerIni[1,val(cCodComp)] + "01"

	cSql := " SELECT B8B_CONTA FROM " + RetSqlName("B8B") 
	cSql += " WHERE B8B_FILIAL = '" + xFilial("B8B") + "' " 
	cSql += " AND B8B_CONTA = '" + subStr(cConta,1,9) + "' "
	cSql += " AND B8B_VIGINI <= '" + cDataFim + "' "
	cSql += " AND (B8B_VIGFIN >= '" + cDataIni + "' or B8B_VIGFIN='') "
	cSql += " AND D_E_L_E_T_ = ' '" 	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBB8B",.F.,.T.)

	lRet := !TRBB8B->(Eof())

	TRBB8B->(dbCloseArea())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD004

Funcao criada para validar Critica D005 - Verifica se foi importado todos os grupos 1-Ativo, 2-Passivo, 3-Receitas e 4-Despesas

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 04/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD004(oModel)
	Local lRet		:= .T.
	Local cSql		:= ""
	Local aGrupos	:= {{'1',.F.},{'2',.F.},{'3',.F.},{'4',.F.}}
	Local cCodOpe	:= ""
	Local cCodObr	:= ""
	Local cAnoCmp	:= ""
	Local cCdComp	:= ""
	Local cNAlias	:= GetNextAlias()

	If oModel == Nil
		cCodOpe := AllTrim(B8A->B8A_CODOPE)
		cCodObr := AllTrim(B8A->B8A_CODOBR)
		cAnoCmp := AllTrim(B8A->B8A_ANOCMP)
		cCdComp := AllTrim(B8A->B8A_CDCOMP)
	Else
		cCodOpe := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOPE' ))
		cCodObr := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOBR' ))
		cAnoCmp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CDCOMP' ))
	EndIf
	
	cSql := "SELECT B8A_CONTA FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL='"+xFilial("B8A")+"' AND B8A_CODOPE='"+cCodOpe+"' AND B8A_CODOBR='"+cCodObr+"' AND B8A_ANOCMP='"+cAnoCmp+"' AND B8A_CDCOMP='"+cCdComp+"' AND B8A_CONTA IN ('1','2','3','4') AND D_E_L_E_T_=' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	While !(cNAlias)->(Eof())

		nPos := aScan(aGrupos,{|x| x[1] == AllTrim((cNAlias)->B8A_CONTA) })
		//Para cada grupo encontrado eu tiro a critica
		If nPos > 0
			aGrupos[nPos,2] := .T.
		EndIf
		(cNAlias)->(dbSkip())

	EndDo

	(cNAlias)->(dbCloseArea())
	
	//Se encontrou algum grupo .F. retorna critica
	If aScan(aGrupos,{|x| x[2] == .F. }) > 0
		lRet := .F.
	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD005

Funcao criada para validar Critica D006 - Verifica se a conta 1-Ativo bate com a soma das contas 12 e 13

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 04/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD005(oModel)
	Local lRet		:= .T.
	Local cSql		:= ""
	Local aContas	:= {"'1'","'12','13'"}//Ativo
	Local cCodOpe	:= ""
	Local cCodObr	:= ""
	Local cAnoCmp	:= ""
	Local cCdComp	:= ""
	Local cNAlias	:= GetNextAlias()
	Local nSoma		:= 0//Indice 1
	Local nTotal	:=	0//Indice 2
	Local nFor		:= 0

	If oModel == Nil
		cCodOpe := AllTrim(B8A->B8A_CODOPE)
		cCodObr := AllTrim(B8A->B8A_CODOBR)
		cAnoCmp := AllTrim(B8A->B8A_ANOCMP)
		cCdComp := AllTrim(B8A->B8A_CDCOMP)
	Else
		cCodOpe := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOPE' ))
		cCodObr := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOBR' ))
		cAnoCmp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CDCOMP' ))
	EndIf
	
	For nFor := 1 TO 2
	
		cSql := "SELECT SUM(B8A_SALFIN) B8A_SALFIN FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL='"+xFilial("B8A")+"' AND B8A_CODOPE='"+cCodOpe+"' AND B8A_CODOBR='"+cCodObr+"' AND B8A_ANOCMP='"+cAnoCmp+"' AND B8A_CDCOMP='"+cCdComp+"' AND B8A_CONTA IN (" + aContas[nFor] + ") AND D_E_L_E_T_=' '"
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
		If !(cNAlias)->(Eof())

			If nFor == 1
				nTotal := (cNAlias)->B8A_SALFIN
			Else
				nSoma := (cNAlias)->B8A_SALFIN
			EndIf

		EndIf

		(cNAlias)->(dbCloseArea())
	
	Next nFor
	
	//Se encontrou algum grupo .F. retorna critica
	If nSoma != nTotal
		lRet := .F.
	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD006

Funcao criada para validar Critica D007 - Verifica se a conta 2-Passivo bate com a soma das contas 21, 23 e 25

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 04/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD006(oModel)
	Local lRet		:= .T.
	Local cSql		:= ""
	Local aContas	:= {"'2'","'21','23','25'"}//Passivo
	Local cCodOpe	:= ""
	Local cCodObr	:= ""
	Local cAnoCmp	:= ""
	Local cCdComp	:= ""
	Local cNAlias	:= GetNextAlias()
	Local nSoma		:= 0//Indice 1
	Local nTotal	:=	0//Indice 2
	Local nFor		:= 0
	
	If oModel == Nil
		cCodOpe := AllTrim(B8A->B8A_CODOPE)
		cCodObr := AllTrim(B8A->B8A_CODOBR)
		cAnoCmp := AllTrim(B8A->B8A_ANOCMP)
		cCdComp := AllTrim(B8A->B8A_CDCOMP)
	Else
		cCodOpe := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOPE' ))
		cCodObr := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CODOBR' ))
		cAnoCmp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B8AMASTER', 'B8A_CDCOMP' ))
	EndIf
	
	For nFor := 1 TO 2
	
		cSql := "SELECT SUM(B8A_SALFIN) B8A_SALFIN FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL='"+xFilial("B8A")+"' AND B8A_CODOPE='"+cCodOpe+"' AND B8A_CODOBR='"+cCodObr+"' AND B8A_ANOCMP='"+cAnoCmp+"' AND B8A_CDCOMP='"+cCdComp+"' AND B8A_CONTA IN (" + aContas[nFor] + ") AND D_E_L_E_T_=' '"
		cSql := ChangeQuery(cSql)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
		If !(cNAlias)->(Eof())

			If nFor == 1
				nTotal := (cNAlias)->B8A_SALFIN
			Else
				nSoma := (cNAlias)->B8A_SALFIN
			EndIf

		EndIf

		(cNAlias)->(dbCloseArea())
	
	Next nFor
	
	//Se encontrou algum grupo .F. retorna critica
	If nSoma != nTotal
		lRet := .F.
	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD007

Funcao criada para validar Critica D007 - Verifica a regra (Sld. Anterior + Débitos - Créditos) diferente do Saldo Final - Ativo

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 04/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD007()
	Local lRet		:= .T.
	Local cConta	:= AllTrim(SubStr(B8A->B8A_CONTA,1,1))
	Local nTamCmp	:= TamSX3("B8A_SALFIN")[1]
	Local cValFin	:= Str(B8A->B8A_SALFIN,nTamCmp,2)
	Local nValCal	:= B8A->B8A_SALANT + B8A->B8A_DEBITO - B8A->B8A_CREDIT
	Local cValCal := Str(nValCal,nTamCmp,2)
	
	If cConta $ '1/4/6/7' .And. cValFin != cValCal
		lRet := .F.
	EndIf

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOVLDD008

Funcao criada para validar Critica D007 - Verifica a regra (Sld. Anterior + Débitos - Créditos) diferente do Saldo Final - Passivo

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author timoteo.bega
@since 04/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function DIOVLDD008()
	Local lRet		:= .T.
	Local cConta	:= AllTrim(SubStr(B8A->B8A_CONTA,1,1))
	Local nTamCmp	:= TamSX3("B8A_SALFIN")[1]
	Local cValFin	:= Str(B8A->B8A_SALFIN,nTamCmp,2)
	Local nValCal	:= B8A->B8A_SALANT - B8A->B8A_DEBITO + B8A->B8A_CREDIT
	Local cValCal := Str(nValCal,nTamCmp,2)
	
	If cConta $ '2/3' .And. cValFin != cValCal
		lRet := .F.
	EndIf

Return lRet