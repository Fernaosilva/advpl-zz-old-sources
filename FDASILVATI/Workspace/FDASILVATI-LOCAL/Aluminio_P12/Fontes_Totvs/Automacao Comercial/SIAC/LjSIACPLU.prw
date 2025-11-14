#INCLUDE "PROTHEUS.CH"
#INCLUDE "LJSIACPLU.CH"

//Para melhor performance, carregaremos os parametros do WS no
//vetor estatico aParaWS, sendo assim, basta preenche-lo uma vez.
//Estrutura aParamWS
//[1][1] - empresa Protheus
//[1][2] - filial Protheus
//[1][3] - codigo da loja SIAC
//[1][4] - IP:porta WS SIAC
//[2][1] - usuario WS SIAC
//[2][2] - senha do usuario WS SIAC
Static aParamWS	:= {}

Static lSBZ		// Verifica se a tabela SBZ existe
Static lB0MsExp	// indica se o campo B0_MSEXP existe

//--------------------------------------------------------
/*/{Protheus.doc} LjSIACPLU
Transfere os produtos do Protheus para o SIAC
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Function LJSIACPLU()

Local lRet		:= .T.								// Variavel de retorno
Local nTamMxLote:= SuperGetMV("MV_SCPRDLT",,100)	// Indica a quantidade maxima de produtos por lote
Local nTamLote	:= 0						   		// Contador de quantidades de produto por lote
Local nRecCount	:= 0								// quantidade media de produtos que serao exportados
Local aLogMBK	:= {}								// Utilizado na funcao GravaLog para gravacao dos itens que estao contidos no lote
Local oWS		:= Nil								// objeto da classe WSProdutoService

//---------------------------------
//Carregamos as variaveis estaticas
//---------------------------------
lSBZ	:= AliasIndic("SBZ")

DbSelectArea("SB0")
lB0MsExp:= FieldPos("B0_MSEXP")	> 0

aParamWS:= LjSCGetPWS()

//---------------------------------------------
//Se a pergunta "Tipo" nao existir, criamos ela
//---------------------------------------------
If Empty(MV_PAR04)
	UpdateSX1()
	MV_PAR04 := 1	//atribuimos 1 a MV_PAR04, pois eh seu valor padrao
EndIf

//---------------------------------------------------
//Se o Tipo for Diferencial, mas o campo B0_MSEXP nao
//existir, avisamos o usuario que ele deve ser criado
//---------------------------------------------------
If MV_PAR04 == 2 .AND. !lB0MsExp
	Alert(STR0059) //"Para utilização do Tipo Diferencial, crie o campo reservado Ident.Exp(B0_MSEXP) na tabela SB0, através do Configurador"
	LjSiacWrite(STR0059)
EndIf


//se for executado via Job
If isBlind()
	//"Rotina executada através de Schedule: "
	//"De: "	#"Até: "	#"Importar: "	#"Tipo: "
	conout( STR0047 + CRLF + ;
			STR0048 + MV_PAR01 + " | " + STR0049 + MV_PAR02 + " | " + STR0050 + cValToChar(MV_PAR03) + " | " + STR0051 + cValToChar(MV_PAR04) )
	
	LjSIACWrite(STR0047 + CRLF + CRLF + ;
				STR0048 + MV_PAR01 + " | " + STR0049 + MV_PAR02 + " | " + STR0050 + cValToChar(MV_PAR03) + " | " + STR0051 + cValToChar(MV_PAR04) )
EndIf


BEGIN SEQUENCE

	//---------------------------
	//Carregamos o array aParaWS
	//--------------------------
	LjSIACWrite(STR0001) //"Preparar para obter o array aDPLoja" ALTERAR STR
	If Empty(aParamWS)
		BREAK
	EndIf 

	//------------------------------------------
	//Cria uma tabela temporaria chamada PLUTEMP
	//------------------------------------------
	LjSIACWrite(STR0006) //Preparar para obter a lista de produtos"
	lRet := SCPluQuery()
	If !lRet
		BREAK
	EndIf
	
	//executamos um DbSkip a cada lote que sera gerado
	While PLUTEMP->( !EoF() )
		nRecCount++
		PLUTEMP->( DbSkip(nTamMxLote) )	
	EndDo
	
	//posicionamos no inicio da tabela temporaria
	PLUTEMP->( DbGoTop() )
	
	//--------------------------------------------------------------
	//multiplicamos a quantidade de lotes por quantidade de produtos 
	//produtos por lotepara obter a media de produtos exportados
	//--------------------------------------------------------------
	nRecCount := nRecCount * nTamMxLote
	
	//determina o tamanho da regua de processamento
	ProcRegua( PLUTEMP->(nRecCount) )

	//----------------------------------------------
	//Instancia o web services e suas sub-estruturas
	//----------------------------------------------
	ScResetVar(.T., @oWS, @nTamLote, @aLogMBK)

	While PLUTEMP->( !EOF() )
	LjSIACWrite(STR0010)	//"Preparar para validar os produtos"

		lRet := SCVldSB1()
		If !lRet
			BREAK
		EndIf
		
		lRet := SCLoadOWS(oWS)
		If !lRet
			BREAK
		EndIf
	
		//------------------------------------------------------------------------------
		//Adiciona o produto ao array aLogMBK para que seja utilizado na gravacao do Log
		//------------------------------------------------------------------------------
		Aadd( aLogMBK[2], PLUTEMP->B0_FILIAL + PLUTEMP->B1_COD )		
	
		//--------------------------------------------------------
		//Incrementa o contador de quantidade de produtos por lote
		//--------------------------------------------------------
		nTamLote++
		
		//incrementamos a regua de processamento
		IncProc( "Lote: " + aLogMBK[1] )

		//-----------------------------------------------------------------
		//Se o tamanho max. do lote for alcancado, invocamos o metodo do WS
		//-----------------------------------------------------------------
		If nTamLote >= nTamMxLote

			LjSIACWrite(STR0034)	//"Preparar para realizar a transmissão"
			lRet := SCExecWS(oWs, @aLogMBK)
			If lRet
				ScResetVar(.T., @oWS, @nTamLote, @aLogMBK)
			Else
				BREAK
			EndIf
		EndIf

		PLUTEMP->( DbSkip() )     
	End

	If nTamLote > 0
		LjSIACWrite(STR0034)	//"Preparar para realizar a transmissão"
		If !SCExecWS(oWs, @aLogMBK)
			BREAK
		EndIF
	EndIf

END SEQUENCE

//destruimos o objeto do WS e apagamos o arquivo de trabalho temporario
ScResetVar(.F., @oWS, @nTamLote, @aLogMBK)

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} SCPluQuery
Monta a query com os produtos que deverao ser exportados para o SIAC.
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. se nao ocorrer nenhum erro na execucao da query
/*/
//--------------------------------------------------------
Static Function SCPluQuery()

Local lRet		:= .T.								// Retorno da funcao
Local cSGBD		:= Upper( AllTrim(TcGetDB()) )		//tipo do SGDB
Local cSBZField := ""	//se a tabela SBZ existir, adicionamos mais campos a query
Local cSBZLJoin	:= ""	//se a tabela SBZ existir, adicionamos mais um relacionamento a query
Local cSBZWhere := ""	//se a tabela SBZ existir, verificamos adicionamos mais uma condicao a query
Local cCondDiff	:= ""	//condicao que sera adicionada a query, quando a exportacao for diferencial


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|Parametros utilizados na Query:			   	|
//| - MV_PAR01 - De Produto                    	|
//| - MV_PAR02 - Ate Produto                   	|
//| - MV_PAR03 - Produto(1)/Tabela de Precos(2)	|
//| - MV_PAR04 - Completo(1)/Diferencial(2)		|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se utiliza os dados da tabela SBZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSBZ
	LjSIACWrite(STR0007)	//"Considera produtos da tabela SBZ - Indicadores de Produtos"

	cSBZField :=	"% SBZ.BZ_TS, "		+;
					"SBZ.BZ_PICM, "		+;
					"SBZ.BZ_ALIQISS, " 	+;
					"SBZ.BZ_PICMRET, " 	+;
					"SBZ.BZ_PICMENT,%"
	
	cSBZLJoin :=	"% LEFT JOIN "							+;
					RetSQLName("SBZ") + " SBZ " 			+;
					"ON SB1.D_E_L_E_T_ = SBZ.D_E_L_E_T_ "	+;
					"AND SB1.B1_COD = SBZ.BZ_COD " 			+;
					"AND SB1.B1_LOCPAD = SBZ.BZ_LOCPAD %"
	
	cSBZWhere := 	"% AND ( SBZ.BZ_FILIAL = '" + xFilial("SBZ") + "' OR SBZ.BZ_FILIAL IS NULL ) %"
Else
	LjSIACWrite(STR0008)	//"Não considera dados da tabela SBZ - Indicadores de Produtos"

	cSBZField := "% %"
	cSBZLJoin := "% %"
	cSBZWhere := "% %"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se a exportacao sera Completa ou Diferencial. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lB0MsExp .AND. MV_PAR04 == 2		//Diferencial - exporta somente os alterados
	Do Case
		Case cSGBD $ "MSSQL|SYBASE"
			cCondDiff := "% AND (LEN(SB0.B0_MSEXP) = 0) %"
		Case cSGBD $ "ORACLE|MYSQL|POSTGRES|INFORMIX"
			cCondDiff := "% AND (LENGTH(SB0.B0_MSEXP) = 0) %"
		Case cSGBD $ "DB2|DB2/400"
			cCondDiff := "% AND (LENGTH(TRIM(SB0.B0_MSEXP)) = 0) %"
		OtherWise
			cCondDiff := "% AND (LEN(SB0.B0_MSEXP) = 0) %"
	EndCase
Else	//Completa
	cCondDiff := "% %"
EndIf


BeginSQL Alias 'PLUTEMP'

	column B0_DATA1 as Date
	column B0_DATA2 as Date
	column B0_DATA3 as Date
	column B0_DATA4 as Date
	column B0_DATA5 as Date
	column B0_DATA6 as Date
	column B0_DATA7 as Date
	column B0_DATA8 as Date
	column B0_DATA9 as Date
	
	SELECT	 
		SB0.B0_FILIAL,
		SB1.B1_COD,
		SB1.B1_SETOR,		// SX5/72
		SB1.B1_DESC,
		SB1.B1_UM,
		SB1.B1_IPPT,
		SB1.B1_PPIS,
		SB1.B1_PCOFINS,
		SB1.B1_ORIGEM,
		SB1.B1_POSIPI,		
		SB1.B1_MSBLQL,
		SB1.B1_CODBAR,
		tmp.U1_ACESSOR,		// PRODUTO ASSOCIADO = ACESSORIO

		SB1.B1_TS,
		SB1.B1_PICM,
		SB1.B1_ALIQISS,
		SB1.B1_PICMRET,
		SB1.B1_PICMENT,

		%exp:cSBZField%

		SB0.B0_DATA1,
		SB0.B0_DATA2,
		SB0.B0_DATA3,
		SB0.B0_DATA4,
		SB0.B0_DATA5,
		SB0.B0_DATA6,
		SB0.B0_DATA7,
		SB0.B0_DATA8,
		SB0.B0_DATA9,
		SB0.B0_PRV1,
		SB0.B0_PRV2,
		SB0.B0_PRV3,
		SB0.B0_PRV4,		
		SB0.B0_PRV5,
		SB0.B0_PRV6,		
		SB0.B0_PRV7,
		SB0.B0_PRV8,
		SB0.B0_PRV9,
		SB0.B0_ALIQRED

	FROM
		%table:SB1% SB1
	INNER JOIN
		%table:SB0% SB0
	ON SB1.D_E_L_E_T_ = SB0.D_E_L_E_T_
		AND SB1.B1_COD = SB0.B0_COD
	
	%exp:cSBZLJoin%
		
	LEFT JOIN
		(select
			UG.UG_PRODUTO, 
			U1.U1_ACESSOR
		from
			%table:SUG% UG
		inner join
			%table:SU1% U1		
		on UG_CODACE = U1_CODACE		
			and UG.D_E_L_E_T_ = U1.D_E_L_E_T_
			and UG.UG_FILIAL = U1.U1_FILIAL
		where UG.%notDel%
			and UG.UG_FILIAL = %xFilial:SUG%
		) tmp
	ON tmp.UG_PRODUTO = SB1.B1_COD

	WHERE SB1.B1_COD BETWEEN %exp:MV_PAR01% AND %exp:MV_PAR02%
		AND SB1.B1_FILIAL = %xFilial:SB1%
		AND SB0.B0_FILIAL = %xFilial:SB0%		
		%exp:cSBZWhere%		
		AND SB1.%notDel%
		%exp:cCondDiff%
EndSQL


DbSelectArea("PLUTEMP")
PLUTEMP->( DbGoTop() )

If PLUTEMP->( Eof() )
	LjSIACWrite(STR0009)	//"A consulta não retornou nenhum registro"
	MsgAlert(STR0009)
	PLUTEMP->( DbCloseArea() )
	lRet := .F.
EndIf

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} ValidNum
Valida se a informacao so contem numeros e se o tamanho dela eh compativel com o SIAC.
@param   cCampo		Conteudo do campo a ser validado
@param   nLimite	Tamanho limite do campo
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. se validado
/*/
//--------------------------------------------------------
Static Function ValidNum(cCampo, nLimite)

Local lRet		:= .T.	// Retorno
Local nLen		:= 0	// Tamanho da informacao do campo
Local nI		:= 1	// Contador
Local cChar		:= ""	// Variavel que sera verifica se eh um digito

Default cCampo	:= ""
Default nLimite	:= 0 

nLen := Len( AllTrim(cCampo) )
If nLen > nLimite .OR. nLen == 0 .OR. nLimite == 0
	lRet := .F.
Else
	For nI := 1 To nLen
		cChar := SubStr(cCampo, nI, 1)
		If !IsDigit(cChar)
			lRet := .F.
		EndIf
	End	
EndIf

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} SCExecWS
Executa a transmissao de produtos para o webservice do SIAC
@param   oWs		Objeto de estrutura do webservice SIAC
@param   aLogMBK	vetor com o conteudo do log (LOTE e Filial + codigo do produto)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. se transmitido com sucesso
/*/
//--------------------------------------------------------
Static Function SCExecWS(oWs, aLogMBK)

Local oRet		:= Nil											// Retorno do metodo execManterProdutos
Local lRet 		:= .T.											// Retorno da funcao
Local cMensagem	:= ""											// Mensagem referente ao status da exportacao
//tratamento de erro do Web Services
Local cSvcError		:= ""
Local cSoapFCode	:= ""
Local cSoapFDesc	:= ""

Default	oWs		:= Nil
Default aLogMBK	:= {}


WSDLSaveXML(.T.)  	// Ativa copia dos XMLs de envio e retorno entre os sistemas

lRet := oWS:EXECMANTERPRODUTOS()

If lRet
	oRet 		:= oWS:OWSRETORNOWSTO
	aLogMBK[3]	:= cValToChar( oRet:nCODRESPOSTA )	
	aLogMBK[4]	:= cValToChar( oRet:nIDPROCESSO )
	cMensagem	:= oRet:cMENSAGEMERRO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se CODRESPOSTA <> 0, significa que o ocorreu um erro e o lote foi descartado pelo SIAC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oRet:nCODRESPOSTA <> 0
		lRet := .F.
		LjSIACWrite(STR0035 + cMensagem)
		Alert(STR0035 + cMensagem)
		//"A rotina de exportação de produtos será abortada devido à ocorrência: "
	EndIf

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento da ocorrencia do Web Services³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSvcError	:= GetWSCError( )	// Resumo do erro
	cSoapFCode 	:= GetWSCError(2)	// Soap Fault Code
	cSoapFDesc	:= GetWSCError(3)	// Soap Fault Description
	
	If !Empty(cSoapFCode)
		// Se FAULT_CODE preenchido, o problema tem relacao com a chamada do servico
		Alert(cSoapFDesc,cSoapFCode)
		LjSIACWrite( cSoapFCode + " - " + cSoapFDesc )
	Else
		// Caso contrario, a falha pode ser local ou interna
		Alert(cSvcError)
		LjSIACWrite(cSvcError)
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravamos o Log de Exportacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjSIACWrite(STR0036)	// "Preparar para gravação do Log de Exportação"
SCGrvLog(aLogMBK)

Return lRet


//-------------------------------------------------
/*/{Protheus.doc} SCGrvLog
Faz a gravacao na tabela de LOGs de pacotes
@param   aLogMBKChave	vetor com o conteudo do log
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//-------------------------------------------------
Static Function SCGrvLog(aLogMBK)

Local nI		:= 0			// contador
Local aArea		:= GetArea()	// armazena a area ativa

Default aLogMBK	:= {}


If !Empty(aLogMBK)
	
	DbSelectArea("MBK")
	For nI := 1 To Len( aLogMBK[2] )
		RecLock("MBK", .T.)	
			Replace MBK_FILIAL	with xFilial("MBK")
			Replace MBK_IDLOTE	with aLogMBK[1]
			Replace MBK_CHAVE	with aLogMBK[2][nI]
			Replace MBK_CODRET	with aLogMBK[3]
			Replace MBK_IDPROC	with aLogMBK[4]
			Replace MBK_LJDEST	with aLOgMBK[5]
		MBK->( MsUnlock() )
	Next	

	//confirma o uso da numeracao do lote
	ConfirmSX8()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a exportacao foi realizada com sucesso, atualizamos|
	//| o campo B0_MSEXP para que seja marcado como exportado|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lB0MsExp .AND. Val( aLogMBK[3] ) == 0
		DbSelectArea("SB0")	
		SB0->( DbSetOrder(1) )	//B0_FILIAL + B0_COD
		For nI := 1 to Len( aLogMBK[2] )
			If SB0->( DbSeek(aLogMBK[2][nI]) )
				RecLock("SB0", .F.)
				Replace SB0->B0_MSEXP with DtoS(dDataBase)
				SB0->( MsUnlock() )
			EndIf
		Next
	EndIf

Else
	LjSIACWrite(STR0045)	//"Não foi possível obter a lista dos produtos exportados"
	RollBackSX8()
EndIf

RestArea(aArea)

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} SCVldSB1
Valida os campos da SB1
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. se validado com sucesso
/*/
//--------------------------------------------------------
Static Function SCVldSB1()

Local aArea		:= {}					// Save da area de trabalho
Local lRet		:= .T.					// Retorno da funcao
Local cMvTesSai := AllTrim( SuperGetMV("MV_TESSAI",,"") )	//TES de saida padrao
Local nTamCodigo:= SuperGetMV("MV_SCTMCOD", .F., 7)		//Qtd de digitos do codigo de produtos

BEGIN SEQUENCE

	LjSIACWrite( STR0027 + AllTrim(PLUTEMP->B1_COD) ) //"Validando o produto: "

	//B1_COD
	If !ValidNum(PLUTEMP->B1_COD, nTamCodigo ) //criar um parametro para tamanho do codigo de produto
		LjSIACWrite( STR0003 + "B1_COD" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
		Alert( STR0003 + "B1_COD" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
		//"O campo" #"do produto" #"possui letras ou seu tamanho é inválido"
		BREAK
	EndIf
	
	//B1_SETOR
	If !ValidNum(PLUTEMP->B1_SETOR, 2)
		LjSIACWrite( STR0003 + "B1_SETOR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(2) )
		Alert( STR0003 + "B1_SETOR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(2) )
		//"O campo" #"do produto" #"possui letras ou é maior que 2"
		BREAK
	EndIf
	
	//B1_ORIGEM
	If !ValidNum(PLUTEMP->B1_ORIGEM, 1)
		LjSIACWrite( STR0003 + "B1_ORIGEM" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(1) )	
		Alert( STR0003 + "B1_ORIGEM" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(1) )
		//"O campo" #"do produto" #"possui letras ou é maior que 1"
		BREAK
	EndIf

	//B1_POSIPI
	If !ValidNum(PLUTEMP->B1_POSIPI, 10)
		LjSIACWrite( STR0003 + "B1_POSIPI" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(10) )
		Alert( STR0003 + "B1_POSIPI" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0025 + cValToChar(10) )
		BREAK
	EndIf
	
	//B0_DATA1 E B0_PRV1 - Tabela de Precos
	If Empty(PLUTEMP->B0_DATA1) .OR. Empty(PLUTEMP->B0_PRV1)
		LjSIACWrite( STR0023 + "B0_DATA1 / B0_PRV1" + STR0004)	//"O par" #"não está preenchido"
		Alert( STR0023 + "B0_DATA1 / B0_PRV1" + STR0004)		//"O par" #"não está preenchido"
		BREAK
	EndIf

	//B1_CODBAR
	If Empty(PLUTEMP->B1_CODBAR)
		LjSIACWrite(STR0026) //"Produto sem Códigos de Barras cadastrado
	ElseIf !ValidNum(PLUTEMP->B1_CODBAR, 13)
		LjSIACWrite( STR0003 + "B1_CODBAR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
		Alert( STR0003 + "B1_CODBAR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
		//"O campo" #"do produto" #"possui letras ou seu tamanho é inválido"
		BREAK
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa um segundo bloco de validacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Begin Sequence

	    If lSBZ .AND. !Empty(PLUTEMP->BZ_TS)
			LjSIACWrite("BZ_TS" + STR0029)	//"BZ_TS preenchido"
		Else
			LjSIACWrite("BZ_TS" + STR0004)	//"BZ_TS não preenchido"
			Break
		EndIf

	Recover

		If !Empty(PLUTEMP->B1_TS)
			LjSIACWrite("B1_TS" + STR0029)	//"B1_TS preenchido"
		ElseIf !Empty(cMvTesSai)
			LjSIACWrite("B1_TS" + STR0004)	//"B1_TS não preenchido"
			aArea := GetArea()

			DbSelectArea("SF4")
			SF4->( DbSetOrder(1) ) //F4_FILIAL + F4_CODIGO
			
			If SF4->( DbSeek(xFilial("SF4") + cMvTesSai) )
				LjSIACWrite("MV_TESSAI" + STR0030)	//"MV_TESSAI validado"
			Else
				lRet := .F.
				//Registro no log o Alias|IndexOrd|Index Key
				LjSiacWrite( STR0037 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SF4") + cMvTesSai) )
				LjSIACWrite(STR0005)	//"Registro Não Localizado"
				LjSIACWrite("MV_TESSAI" + STR0031)	//"MV_TESSAI não validado"
				Alert("MV_TESSAI" + STR0031)		//"MV_TESSAI não validado"
			EndIf

			RestArea(aArea)
		Else
			lRet := .F.
			LjSIACWrite(STR0032 + Chr(10) + Chr(13) + STR0033)
			Alert(STR0032 + Chr(10) + Chr(13) + STR0033)
			//"Nenhum dos TES foi localizado. #Defina um TES através dos campos BZ_TS, B1_TS ou através do parametro MV_TESSAI"
		EndIf

	End Sequence

RECOVER
	lRet := .F.

END SEQUENCE

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} SCStProd
Carrega objeto de estrutura de produto com os dados da tabela temporaria
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oStProduto	Objeto de estrutura de produto preenchido
/*/
//--------------------------------------------------------
Static Function SCStProd()

Local oStProduto := ProdutoService_PluProdutoWsTO():NEW()	// Objeto de webservice de produtos 

oStProduto:nCODINTERNO	   		  		:= Val(PLUTEMP->B1_COD)
oStProduto:nCODELEMENTO	   		  		:= Val(PLUTEMP->B1_SETOR)
oStProduto:cDESCEMBALAGEM   		   	:= SubStr( AllTrim(PLUTEMP->B1_DESC), 1, 11)
oStProduto:cCODUNIDADE	   		   		:= PLUTEMP->B1_UM
oStProduto:cDESCPRODUTO			   		:= SubStr( AllTrim(PLUTEMP->B1_DESC), 1, 40)
oStProduto:cDESCRESUMIDA			   	:= SubStr( AllTrim(PLUTEMP->B1_DESC), 1, 20)
oStProduto:nPERCPIS			   			:= PLUTEMP->B1_PPIS
oStProduto:nPERCCOFINS					:= PLUTEMP->B1_PCOFINS
oStProduto:nCODTIPOPRODUTO  		   	:= 00	//00 - Normal
oStProduto:nCODORIGEMPRODUTO			:= Val(PLUTEMP->B1_ORIGEM)
oStProduto:nCODGRUPO		   			:= 0
oStProduto:nCODSUBGRUPO			   		:= 0
oStProduto:cINDICGERARCODPESOVAR	   	:= "N"
oStProduto:cINDICPESAGEMOBRIGATORIA		:= "N"
oStProduto:cDTFORALINHA					:= ""
oStProduto:cINDICPRODUCAOPROPRIA	   	:= "N"
oStProduto:nNCM							:= Val(PLUTEMP->B1_POSIPI)
oStProduto:cINDICVENDEPORCODIGOINTERNO	:= "S"	//Permite a venda por codigo interno e NCM

If PLUTEMP->B1_IPPT == "P"
	oStProduto:cINDICMARCAPROPRIA		:= "S"
Else
	oStProduto:cINDICMARCAPROPRIA		:= "N"
EndIf

Return oStProduto


//--------------------------------------------------------
/*/{Protheus.doc} LjStCodigo
Valida os codigos de barras do produto informado
@param   oCodigos	Objeto de estrutura de codigos de barras de produtos
@author  Vendas & CRM
@version P11.5
@since   27/06/2012        
@return  lRet	.T. Quando os codigos de barras do produto forem todos validados
/*/
//--------------------------------------------------------
Static Function SCStCodigo(oCodigos)

Local lRet	    := .T.	//Retorno da funcao
Local aAreaPLU	:= PLUTEMP->(GetArea())	//Armazena a area do alias PLUTEMP

Default oCodigos:= ProdutoService_PluCodigosWsTO():NEW() 	//instancia de StCodigosVenda

Aadd( oCodigos:OWSPLUCODIGOWSTO, LoadStCod(PLUTEMP->B1_CODBAR) )
oCodigos:NQUANTIDADE += 1

DbSelectArea("SLK")
SLK->( DbSetOrder(2) ) //LK_FILIAL + LK_CODIGO + LK_CODBAR
SLK->( DbGoTop() )

//Registro no log o Alias|IndexOrd|IndexKey
LjSiacWrite( STR0037 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SLK") + PLUTEMP->B1_COD) )

If SLK->( DbSeek(xFilial("SLK") + PLUTEMP->B1_COD) )
	
	While SLK->(!Eof()) .AND. AllTrim(PLUTEMP->B1_COD) == AllTrim(SLK->LK_CODIGO)
		lRet := ValidNum(SLK->LK_CODBAR, 13)		
		If lRet
			Aadd( oCodigos:OWSPLUCODIGOWSTO, LoadStCod(SLK->LK_CODBAR) )
			oCodigos:NQUANTIDADE += 1
		Else
			LjSIACWrite( STR0003 + "LK_CODBAR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
			Alert( STR0003 + "LK_CODBAR" + STR0014 + AllTrim(PLUTEMP->B1_COD) + STR0024)
			//"O campo" #"do produto" #"possui letras ou seu tamanho é inválido"
			Exit
		EndIf

		SLK->( DbSkip() )
	EndDo
Else
	LjSIACWrite( STR0005 )	//"Registro Não Localizado"
EndIf

RestArea(aAreaPLU)

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LoadStCod
Valida os codigos de barras do produto informado
@param   cAlias	Alias da tabela de codigos de barras
@author  Vendas & CRM
@version P11.5
@since   27/06/2012        
@return  oStCodigo	Objeto de estrutura de codigo de barras
/*/
//--------------------------------------------------------
Static Function LoadStCod(cCodBar)

Local oStCodigo := ProdutoService_PluCodigoWsTO():NEW()	// Instancia de StCodigoVenda
Default cCodBar	:= ""

oStCodigo:cCODVENDA		:= cCodBar
oStCodigo:nCODINTERNO	:= Val(PLUTEMP->B1_COD)
oStCodigo:nCODTIPO		:= 1	//EAN(13 digitos)
oStCodigo:cCODOPERACAO	:= "I"	//Inclusao	

Return oStCodigo


//--------------------------------------------------------
/*/{Protheus.doc} SCStPrecos
Carrega os precos do produto
@param   oPrecosLj	Objeto de estrutura de produtos
@author  Vendas & CRM
@version P11.5
@since   27/06/2012        
/*/
//--------------------------------------------------------
Static Function SCStPrecos(oPrecosLj)

Local nI 		:= 0		//contador para o For
Local nEndPos 	:= 0		//ultima posicao do array

Default oPrecosLj := ProdutoService_PluPrecosLojaWsTO():NEW() //instancia de StPrecos

For nI := 1 To 9	//tamanho de campos referentes a preco e data da tabela SB0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  	//³Somente envia preco e data ao SIAC quando o par estiver cadastrado ³
  	//³Exemplo: B0_DATA1 = 01/01/0001 e B0_PRV1 = 1,00                    ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	
	// Verifica se a data e o preco estao preenchidos
	If Year(&("PLUTEMP->B0_DATA" + cValToChar(nI))) > 0 .AND. (&("PLUTEMP->B0_PRV" + cValToChar(nI)) > 0)	
		Aadd( oPrecosLj:OWSPLUPRECOLOJAWSTO, ProdutoService_PluPrecoLojaWsTO():NEW() )
		nEndPos := Len(oPrecosLj:OWSPLUPRECOLOJAWSTO)

		oPrecosLj:OWSPLUPRECOLOJAWSTO[nEndPos]:nCODINTERNO			:= Val(PLUTEMP->B1_COD)
		oPrecosLj:OWSPLUPRECOLOJAWSTO[nEndPos]:cCODOPERACAO			:= "I"	//Inclusao
		oPrecosLj:OWSPLUPRECOLOJAWSTO[nEndPos]:cDATAINICIOVALIDADE	:= LjFrmtData( &("PLUTEMP->B0_DATA" + cValToChar(nI)) )
		oPrecosLj:OWSPLUPRECOLOJAWSTO[nEndPos]:nVALORPRECOVENDA		:= &( "PLUTEMP->B0_PRV" + cValToChar(nI) )
		oPrecosLj:OWSPLUPRECOLOJAWSTO[nEndPos]:nVALORPRECOCUSTO		:= &( "PLUTEMP->B0_PRV" + cValToChar(nI) )
		
		oPrecosLj:nQUANTIDADE += 1
	Else
		LjSIACWrite(STR0023 + cValToChar(nI) + STR0004) //"O par" #não está preenchido
	EndIf
	
Next nI

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} SCStPLUKit
Carrega objeto de produto associado (kit de produtos)
@param   oPrecosLj	Objeto de estrutura de produtos
@author  Vendas & CRM
@version P11.5
@since   27/06/2012        
@return  oStProdKit	Objeto de estrutura de Kit de produtos
/*/
//--------------------------------------------------------
Static Function SCStPLUKit()

Local oStProdKit := ProdutoService_PluProdutoAssociadoWsTO():NEW()	// Instancia de StProdutoAssociado

oStProdKit:nCODINTERNO			:= Val(PLUTEMP->B1_COD)
oStProdKit:nCODINTERNOASSOCIADO	:= Val(PLUTEMP->U1_ACESSOR)
oStProdKit:cCODOPERACAO			:= "I"	//Inclusao

Return oStProdKit
    

//--------------------------------------------------------
/*/{Protheus.doc} SCStProdLj
Carrega objeto de produto
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oProdutoLj	Objeto de estrutura produtos
/*/
//--------------------------------------------------------
Static Function SCStProdLj()

Local cPrefixo	:= Space(0)										// Prefixo da tabela temporaria (SB1 ou SBZ)
Local oProdutoLj:= ProdutoService_PluProdutoLojaWsTO():NEW()	// Instancia de StProdutoAssociado
Local nAliquota	:= 0											// Valor percentual da aliquota
Local cTES		:= ""											// Codigo da TES do produto

oProdutoLj:nCODINTERNO						:= Val(PLUTEMP->B1_COD)
oProdutoLj:cCODLEGENDA						:= "1"					// WARNING - LEGENDA TRIBUTARIA
oProdutoLj:cCODOPERACAO						:= "I"					// 1-Inclusao
oProdutoLj:cINDICPERMITEDIGITACAODESCONTO 	:= "S"
oProdutoLj:cINDICPERMITEDIGITACAOPRECO		:= "N"
oProdutoLj:nCODDIGITAQTDE					:= 2					// 2-Autorizado

If lSBZ .AND. !Empty(PLUTEMP->BZ_TS)
	cPrefixo := "PLUTEMP->BZ"
Else
	cPrefixo := "PLUTEMP->B1"
EndIf

LjSIACWrite(STR0018 + cPrefixo) //"Prefixo: "

nAliquota	:= SCGetAliq(cPrefixo)[1]
cTES		:= &(cPrefixo + "_TS")

//verifica se e necessario utilizar um TES padrao de saida
If Empty( AllTrim(cTes) )
	cTES := SuperGetMV("MV_TESSAI",,"")
	LjSIACWrite(STR0019 + cTES) //"TES de Saída Padrão (MV_TESSAI): "
EndIf

oProdutoLj:cCODTRIBUTACAOEXTERNA	:= aParamWS[1][3] + "." + cTES
oProdutoLj:nPERCIMPOSTO				:= nAliquota

LjSIACWrite( STR0020 + aParamWS[1][3] + "." + cTES )	//"codTributacaoExterna: "
LjSIACWrite( STR0021 + cValToChar(nAliquota) )			//"Alíquota: "

Return oProdutoLj
   

//--------------------------------------------------------
/*/{Protheus.doc} SCNewOWS
Instancia objetos do Webservice de produtos
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oWS	Objeto de estrutura de webservice de produtos
/*/
//--------------------------------------------------------
Static Function SCNewOWS()

Local oWS := WSProdutoService():New()		// Objeto de Webservice de Produtos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenchemos o cabecalho do objeto³
//ÀÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:_URL 							:= "http://" + aParamWS[1][4] + "/ProtheusEJB/ProdutoWSDL"
oWS:OWSPRODUTOWSTO:CGRUPOEMPRESA	:= aParamWS[1][1]
oWS:OWSPRODUTOWSTO:CEMPRESAFILIAL	:= aParamWS[1][2]
oWS:OWSPRODUTOWSTO:cVERSAO 			:= "1"
oWS:OWSPRODUTOWSTO:cLOJA			:= aParamWS[1][3]
oWS:OWSPRODUTOWSTO:cUSUARIO			:= aParamWS[2][1]
oWS:OWSPRODUTOWSTO:cSENHA			:= aParamWS[2][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia de PLUPRODUTOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSWSTO := ProdutoService_PluProdutosWsTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSWSTO:OWSPLUPRODUTOWSTO	:= {}//PLUSIMULATOR_ARRAYOFPLUPRODUTOWSTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSWSTO:NQUANTIDADE	 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia de PLUCODIGOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:OWSPRODUTOWSTO:OWSPLUCODIGOSWSTO := ProdutoService_PluCodigosWsTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUCODIGOSWSTO:OWSPLUCODIGOWSTO	:= {}//PLUSIMULATOR_ARRAYOFPLUCODIGOWSTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUCODIGOSWSTO:NQUANTIDADE		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia de PLUPRODUTOSASSOCIADO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSASSOCIADOWSTO := ProdutoService_PluProdutosAssociadoWsTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSASSOCIADOWSTO:OWSPLUPRODUTOASSOCIADOWSTO 	:= {}//PLUSIMULATOR_ARRAYOFPLUPRODUTOASSOCIADOWSTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSASSOCIADOWSTO:NQUANTIDADE 					:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia de PLUPRODUTOSLOJA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSLOJAWSTO := ProdutoService_PluProdutosLojaWsTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSLOJAWSTO:OWSPLUPRODUTOLOJAWSTO	:= {}//PLUSIMULATOR_ARRAYOFPLUPRODUTOLOJAWSTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSLOJAWSTO:NQUANTIDADE 			:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instancia de PLUPRECOSLOJA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS:OWSPRODUTOWSTO:OWSPLUPRECOSLOJAWSTO := ProdutoService_PluPrecosLojaWsTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRECOSLOJAWSTO:OWSPLUPRECOLOJAWSTO	:= {}//PLUSIMULATOR_ARRAYOFPLUPRECOLOJAWSTO():NEW()
	oWS:OWSPRODUTOWSTO:OWSPLUPRECOSLOJAWSTO:NQUANTIDADE			:= 0	

Return oWS


//--------------------------------------------------------
/*/{Protheus.doc} SCGetAliq
Instancia objetos do Webservice de produtos
@param   cPrefixo		Prefixo que define a tabela de produtos (SBZ ou SB1)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  Array	[1]nAliquota [2]Tipo
/*/
//--------------------------------------------------------
Static Function SCGetAliq(cPrefixo)

Local nAliquota	:= 0			// Valor da aliquota
Local cLegenda 	:= ""	   		// Tipo de aliquota
Local aArea		:= GetArea()	// Armazena a area do Alias ativo
Local aRet		:= {}

Default cPrefixo 	:= "PLUTEMP->B1"


DbSelectArea("SF4")
SF4->( DbSetOrder(1) )
			
If SF4->( DbSeek(xFilial("SF4") + &(cPrefixo + "_TS")) )
	
	If SF4->F4_ISS == "S"
		//Servico
		LjSIACWrite(STR0038)	// "TES de Serviço"
		nAliquota := &(cPrefixo + "_ALIQISS")
		cLegenda := "S"
	Else
	   
		//Substituicao Tributaria
		If (&(cPrefixo + "_PICMRET") > 0 .OR. SF4->F4_BSICMST <> 100) .AND. ;
			( &(cPrefixo + "_PICMENT") > 0 .AND. AllTrim(SF4->F4_SITTRIB) == "60" )	
			LjSIACWrite(STR0039) 	// "TES de Substituição tributaria"
			nAliquota := 0
			cLegenda := "F"
		
		//Reducao
		ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100
			LjSIACWrite(STR0040)	// "TES de Redução de Base de Calculo"
			nAliquota := PLUTEMP->B0_ALIQRED
			cLegenda := "R"
		
		//Isento
		ElseIf SF4->F4_LFICM == "I"
			LjSIACWrite(STR0041) 	// "TES de Isento"
			nAliquota := 0   
			cLegenda := "I"
		
		//Nao sujeito a ICMS
		ElseIf SF4->F4_LFICM == "N" .OR. SF4->F4_LFICM == "O"
			LjSIACWrite(STR0042) 	// "TES de NÃo Sujeito a ICMS"
			nAliquota := 0
			cLegenda := "N"
		Else
			
			//Integral
			LjSIACWrite(STR0043)	// "TES de ICMS integral"

			If &(cPrefixo + "_PICM") <> 0
				nAliquota := &(cPrefixo + "_PICM")
			Else
				nAliquota := SuperGetMV("MV_ICMPAD",,0) //aliquota padrao para ICMS
			EndIf

			cLegenda := "T"
		Endif
	EndIf
Else
	//Registro no log o Alias|IndexOrd|Index Key
	LjSiacWrite( STR0037 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SF4") + &(cPrefixo + "_TS")) )
	LjSIACWrite( STR0005 ) 	// "Registro não localizado"
EndIf

RestArea(aArea)

Aadd(aRet, nAliquota)
Aadd(aRet, cLegenda )

Return aRet


//--------------------------------------------------------
/*/{Protheus.doc} LjFrmtData
Formata data no padrao SIAC
@param   dData	Data de origem
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  cData	Data formatada yyyy-mm-dd
/*/
//--------------------------------------------------------
Static Function LjFrmtData(dData)

Local cData		:= Space(0)	// Data que deseja converter
Default dData 	:= dDataBase

cData := StrZero(Year(dData), 4) + "-" + StrZero(Month(dData), 2) + "-" + StrZero(Day(dData), 2)

Return cData


//--------------------------------------------------------
/*/{Protheus.doc} SchedDef
Utilizado somente se a rotina for executada via Schedule.
Permite usar o botao Parametros da nova rotina de Schedule 
para definir os parametros(SX1) que serao passados a rotina agendada.
@author  Vendas & CRM
@version P11.5
@since   02/03/2012
@return  aParam
/*/
//--------------------------------------------------------
Static Function Scheddef()
Local aParam				//array de retorno

aParam := { "P"			,;	//Tipo R para relatorio P para processo
			"LJTELASIAC",;	//Nome do grupo de perguntas (SX1)
			Nil			,;	//cAlias (para Relatorio)
			Nil			,;	//aArray (para Relatorio)
			Nil			}	//Titulo (para Relatorio)

Return aParam


//-------------------------------------------------------
/*/{Protheus.doc} AddSX1
Adicionamos as perguntas faltantes no arquivo SX1,caso o 
usuario nao tenha executado a ultima versao do UPDINTSIAC
@author  Vendas & CRM
@version P11.5
@since   04/03/2012
@return  Nil
/*/
//-----------------------------------------------
Static Function UpdateSX1()

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}


LjSIACWrite(STR0054)	//"Incluindo Pergunta no SX1"

//"Completo:"	#"Exporta todos os produtos."	#"Diferencial:"		#"Exporta somente produtos"
//" que sofreram alterações desde a ultima"		#" exportação."

Aadd( aHelpPor, {STR0055, STR0056, STR0057, STR0058} )
Aadd( aHelpEng, {STR0055, STR0056, STR0057, STR0058} )
Aadd( aHelpSpa, {STR0055, STR0056, STR0057, STR0058} )

PutSX1(	"LJTELASIAC", "04"		, STR0051	, STR0051		,;
		STR0051		, "MV_CH3"	, "N"		, 1				,;
		0			, 1			, "C"		, "NaoVazio()"	,;
		Nil			, Nil		, "N"		, "MV_PAR04"	,;
		STR0052		, STR0052	, STR0052	, "1"			,;
		STR0053		, STR0053	, STR0053	, Nil			,;
		Nil			, Nil		, Nil		, Nil			,;
		Nil			, Nil		, Nil		, Nil			,;
		aHelpPor	, aHelpEng	, aHelpSpa	, Nil			)

Return Nil


//------------------------------------
/*/{Protheus.doc} ScLoadOWS
Atribui valores ao objeto oWS (instancia WS)
@author  	Vendas & CRM
@version 	P11.5
@since   	04/03/2012
@parameter	oWS
@return  	lRet
/*/
//------------------------------------
Static Function SCLoadOWS(oWS)
                              
Local lRet := .T.
Default oWS:= SCNewOWS()

BEGIN SEQUENCE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Sincronizacao Completa de Produtos (MV_PAR03 = 1)|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR03 == 1
		LjSIACWrite(STR0011)	//"Executando exportação completa"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//|PLUProdutos|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		LjSIACWrite(STR0012)	// "Carregando PLUProdutos"
		Aadd( oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSWSTO:OWSPLUPRODUTOWSTO, ScStProd() )
		oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSWSTO:NQUANTIDADE += 1
	
		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//|PLUCodigos|
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(PLUTEMP->B1_CODBAR)
			LjSIACWrite(STR0013)	// "Carregando PLUCodigos"
			lRet := SCStCodigo( oWS:OWSPRODUTOWSTO:OWSPLUCODIGOSWSTO )
			If !lRet
				BREAK
			EndIf
		Else
			LjSIACWrite(STR0026)	//"Produto sem Código de Barras cadastrado
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|PLUProdutosAssociados|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(PLUTEMP->U1_ACESSOR)
			LjSIACWrite(STR0015)	// "Verificando PLUProdutosAssociados"
			Aadd( oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSASSOCIADOWSTO:OWSPLUPRODUTOASSOCIADOWSTO, SCStPLUKit() )
			oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSASSOCIADOWSTO:NQUANTIDADE += 1	
		EndIf
	
	Else
		LjSIACWrite(STR0016) // "Executando exportação parcial"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|PLUProdutosLoja|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjSIACWrite(STR0017)	// "Verificando PLUProdutosLoja"
	Aadd( oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSLOJAWSTO:OWSPLUPRODUTOLOJAWSTO, SCStProdLj() )
	oWS:OWSPRODUTOWSTO:OWSPLUPRODUTOSLOJAWSTO:NQUANTIDADE += 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|PLUPrecosLoja|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjSIACWrite(STR0022)	// "Verificando PLUPrecosLoja"
	SCStPrecos(@oWS:OWSPRODUTOWSTO:OWSPLUPRECOSLOJAWSTO)

RECOVER
	lRet := .F.
END SEQUENCE

Return lRet


//--------------------------------------------------
/*/{Protheus.doc} ScReset
Inicia as variavies utilizadas pela funcao LjSIACPLU
@author  Vendas & CRM
@version P11.5
@since   04/03/2012
@return  Nil
/*/
//--------------------------------------------------
Static Function ScResetVar(	lOK, oWS, nTamLote,	aLogMBK)

Default lOk 		:= .T.
Default nTamLote	:= 0
Default aLogMBK		:= {}
Default oWS 		:= Nil

LJSIACWrite( "lOK = " + cValToChar(lOk) )

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³instancia o objeto da classe WsProdutoService³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := ScNewOWS()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³preenche o vetor de log com as informacoes padroes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLogMBK		:= Array(5)
	aLogMBK[1]	:= GetSXENum("MBK","MBK_IDLOTE")
	aLogMBK[2]	:= {}          					//vetor com os produtos contidos no lote
	aLogMBK[3]	:= "999"						//codigo padrao para retorno do WS SIAC
	aLogMBK[4]	:= ""							//ID Processo retornado pelo WS SIAC
	aLogMBK[5]	:= aParamWS[1][3]				//codigo da Loja SIAC

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³reiniciar o contador de produtos por lote³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamLote := 0
Else
	//liberamos o uso do IDLOTE
	RollBackSX8()

	//destruimos a instancia do Web Service	
	If ValType(oWS) == "O"
		FreeObj(oWS)
	EndIf
	
		DbSelectArea("PLUTEMP")
		PLUTEMP->( DbCloseArea() )
		
EndIf

Return Nil
