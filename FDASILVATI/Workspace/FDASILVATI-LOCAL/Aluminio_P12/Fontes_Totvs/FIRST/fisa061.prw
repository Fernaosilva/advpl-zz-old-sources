#INCLUDE "PROTHEUS.CH"
#INCLUDE "FISA061.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.ch"
#INCLUDE "sDic.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA061
 
Funcao de geracao e importacao do arquivo magnetico da FCI

@author Luccas Curcio 
@since 26/03/2013 
@version 1.0

/*/

//-------------------------------------------------------------------
Function FISA061()
Private aRotina     :=	MenuDef()
Private	oObjClass

//Monta perguntas iniciais da rotina
If x061IniRot()

	//Monta browse da rotina
	x061IniBrw()

Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@return aRotina - Opcoes de menu

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

aRotina := { 	{STR0002,	"fisa061Vis"	,0,2,0,Nil},;	//"Visualizar"
				{STR0042,	"x061Apura"		,0,2,0,Nil},;	//"Apuração de conteúdo de importação"
				{STR0003,	"x061GeraTxt"	,0,2,0,NIL},;	//"Gera FCI"
				{STR0004,	"x061LoadTxt"	,0,2,0,NIL},;	//"Importa FCI"
				{STR0063,	"x061Sair"		,0,2,0,NIL};	//"Sair"
			}
				

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} x061GeraTxt

Funcao que verifica o diretorio informado na wizard e chama o processamento
do arquivo magnetico utilizando a regua criada a partir da classe fiscal

@return	Nil

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function x061GeraTxt()
Local	aWizard     := f061Wizard(1)
Local	cDir		:=	""

If Len(aWizard) > 0

	cDir	:=	Alltrim(aWizard[1][3])
	If !(Right(cDir,1)$"/\")
		cDir += "\"
	EndIf
	
	If SmIsHtml()
		cDir := "/system/"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico existencia do diretorio informado	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistDir(cDir)
    		oObjClass := FISProgress():New({|| x061GetTxt(cDir,aWizard)},STR0001)	//"Arquivo FCI"
		oObjClass:Activate()
	Else
		MsgInfo(STR0005)	//"Diretório não encontrado!"
	Endif
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061GetTxt

Funcao de processamento do arquivo magnetico da FCI

@param  cDir		->	Diretorio de processamento da rotina
		aWizard		-> 	Array com conteudo da wizard

@return	Nil

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061GetTxt(cDir,aWizard)
Local	aParam		:=	{}
Local	cDtIni		:=	""
Local	cDtFim		:=	""
Local	cVersao		:=	""
Local	cAlsQry		:=	""
Local	cFile		:=	""
Local	cArq		:=	Nil
Local	cStartPath	:=	Nil
Local	nTotRg5020	:=	0
Local	nTotFLin	:=	0
Local	nCountReg	:=	0
Local	lExit		:=	.F.
Local	cLog        := ""
Local	oWriter

Local aCadFil		:= FWFilManut( cFilAnt )			//Array com dados da filial.
Private cFilCnpj	:= AllTrim(aCadFil[3][1][4])		//CNPJ 
Private cFilIE		:= aCadFil[3][1][11]				//IE 
Private cFilNome	:= aCadFil[3][1][1]					//Nome 
Private cFilEnd		:= FisGetEnd(aCadFil[3][1][3])[1]	//Endereco
Private cFilNum		:= FisGetEnd(aCadFil[3][1][3])[3]	//Numero 
Private cFilCmp		:= FisGetEnd(aCadFil[3][1][3])[4]	//Complemento
Private cFilEst		:= aCadFil[3][1][8]					//Estado
Private cFilCep		:= aCadFil[3][1][10]				//CEP
Private cFilCid 	:= aCadFil[3][1][7]					//Cidade
Private cLogMov     := ""								//Log para registros que tiveram movimento
Private cLogCad     := ""								//Log para registros baseados no cadastro
Private cLogErr     := ""								//Log para registros que não entraram na FCI

cFile	:=	cDir+Alltrim(aWizard[1][4])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do arquivo	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWriter := BufferedWriter():New(IIF(SmIsHtml(), "C:\"+JustFName(cFile), cFile))
cDtIni	:=	aWizard[1][1]
cDtFim	:=	aWizard[1][2]
cVersao	:=	Padr(MV_PAR01, 3)

aParam	:=	{	cDtIni,;	//-> Nota Fiscal Inicial
				cDtFim,;	//-> Nota Fiscal Final
				cVersao}	//-> Versao do Leiaute

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da regua de processamento a partir do objeto criado pela classe fiscal	³
//³e Execucao da query da rotina, procurando por movimentacoes no range de documentos informados	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If x061GetQry(@cAlsQry,aParam,@nCountReg,"EXP")
    //Seta tamanho da regua
	x061LoadObj(1,nCountReg)

	x061Bloco0(oWriter,aParam,@nTotFLin)								//-> Bloco 0: Abertura do Arquivo
	
	If !x061Bloco5(oWriter,cAlsQry,@nTotRg5020,@nTotFLin,nCountReg)	//-> Bloco 5: Dados da Mercadoria
		lExit	:=	.T.	//Cancelamento da rotina
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico cancelamento da rotina	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lExit
		x061Bloco9(oWriter,nTotRg5020,nTotFLin)							//-> Bloco 9: Totalizacao de Registros
		
		//Finalizo regua de processamento
		If !x061LoadObj(3,nCountReg)
			lExit	:=	.T.	//Cancelamento da rotina
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecho a area da query	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select(cAlsQry)<>0
		(cAlsQry)->(DbCloseArea())
		FErase(cAlsQry)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Libero o arquivo para utilizacao / verifico cancelamento da rotina	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lExit
		If oWriter:Close()
		    
			If !Empty(cLogMov)
				cLog +=  STR0058+CRLF; //Registros gerados com valor de venda baseado em documentos de saída
						+STR0061+CRLF; //Produto  	Valor de Venda 	Valor de Imp.  	%
						+STR0062+CRLF; //*********************************************************
						+cLogMov;
						+STR0062+CRLF
			EndIf
			If !Empty(cLogCad)
				cLog +=  STR0059+CRLF; //Registros gerados com valor de venda baseado em documentos de saída
						+STR0061+CRLF; //Produto  	Valor de Venda 	Valor de Imp.  	%
						+STR0062+CRLF; //*********************************************************
						+cLogCad;
						+STR0062+CRLF
			EndIf
			If !Empty(cLogErr)
				cLog +=  STR0060+CRLF; //Registros gerados com valor de venda baseado em documentos de saída
						+STR0061+CRLF; //Produto  	Valor de Venda 	Valor de Imp.  	%
						+STR0062+CRLF; //*********************************************************
						+cLogErr;
						+STR0062+CRLF
			EndIf
			VisLog(STR0006, cLog, FunName()+"ger")
		Else
			Help(2,"ARQUIVO",STR0057,"")
		Endif
	EndIf
Else
	MsgAlert(STR0041)	//"Não foram encontrados registros para os parametros informados!"
	x061LoadObj(3,0)	//Finaliza Objeto de processamento
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061LoadTxt

Funcao que realiza a importacao das informacoes retornadas pelo Fisco
apos transmissao do arquivo da FCI.

@param	cPar1	->	Compatibilidade
		nPar1	->	Compatibilidade
		nPar2	->	Compatibilidade
		lButton	->	Indica se a funcao foi chamada pelo botao da rotina
		aParam	->	Parametros enviados pela funcao de geracao do txt

@return Nil

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function x061LoadTxt(cPar1,nPar1,nPar2,lButton,aParam)
Local	aWizard		:=	{}
Local	lCmpFCI		:=	SD2->(FieldPos("D2_FCICOD")) > 0
Default	lButton		:=	.T.
Default	aParam		:=	{"","",Padr(MV_PAR01, 3)}

If lCmpFCI
	aWizard	:=	f061Wizard(2,lButton)
	
	If Len(aWizard) > 0
	
		Processa({||x061LoadFCI(aWizard,aParam)},STR0009,STR0010)	//"Importação" ### "Preparando ambiente para Importação..."
	
	Endif

Else
	MsgAlert(x061MntMsg(3))	//Alerta campo D2_FCICOD
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061LoadFCI

Funcao que realiza a importacao das informacoes retornadas pelo Fisco
apos transmissao do arquivo da FCI.

@param	cPar1	->	Compatibilidade
		nPar1	->	Compatibilidade
		nPar2	->	Compatibilidade
		lButton	->	Indica se a funcao foi chamada pelo botao da rotina
		aParam	->	Parametros enviados pela funcao de geracao do txt

@return Nil

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061LoadFCI(aWizard,aParam)
Local aReg	     :=	{}
Local cAlsImp    :=	""
Local cFileRet	 :=	""
Local cFilePath  :=	""
Local cStartPath :=	Nil
Local nCountReg  :=  0
Local lNo5020    :=  .T. //Determina que nenhum registro 5020 foi encontrado
Local oLogger
Local oReader

cFileRet := AllTrim(aWizard[1][1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica existencia do arquivo no diretorio informado	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If HtmlFile(cFileRet)
	oLogger := Logger():New(STR0011)
	oReader := BufferedReader():New(cFileRet)

	While !oReader:EndOfStream()
	    
		//Leitura da linha do arquivo
		aReg	:=	 Split(oReader:ReadLine(), "|")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando estiver lendo os registros 5020, faco a importacao dos codigos da FCI	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aReg[1] == "5020"
			lNo5020 := .F.
			If x061ImpCod(@aReg,cAlsImp, nCountReg, oLogger, oReader)
				oLogger:Show()
			Else
				MsgInfo(STR0012)	//"Não foram encontrados códigos para importação!"
			Endif
			
			//Posso abandonar while, pois os registros 5020 sao gerados em sequencia
			Exit
		Endif
	
	End
	oReader:Close()

	If lNo5020
		MsgInfo(STR0012)
	EndIf
	oLogger:Finalize()
Else
	MsgInfo(STR0013,STR0014)	//"Arquivo não encontrado" ### "Erro!"
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} f061Wizard

Funcao que monta wizard para preenchimento das informacoes que serao
utilizadas no processamento do arquivo da FCI

@param	nTipo	-> 	Tipo da operacao para montagem da wizard.
					A opcao 1 cria wizard de geracao do arquivo
					A opcao 2 cria wizard de importacao do arquivo
		lButton	->	Indica que a funcao foi chamada a partir da
 	   				opcao do menu da rotina
 	   
@return	aWizard	->	Array com conteudo preenchido na wizard

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function f061Wizard(nTipo,lButton)
Local	aFirstTxt	:=	{}
Local	aGetParam	:=	{}
Local	aWizard		:=	{}
Local	cNameWiz	:=	"FSA061WI"+Str(nTipo,1,0)
Local	cTxtEvent	:=	Iif(nTipo==1,STR0027,Iif(nTipo==2,STR0028,STR0029))
Default	lButton	:=	.F.

aAdd (aFirstTxt, STR0026) //"Rotina de "+cTxtEvent+" do Arquivo Magnético da FCI."
aAdd (aFirstTxt, "")
If nTipo == 2
	aAdd (aFirstTxt, STR0031) //"Selecione o arquivo de retorno de FCI a ser importado"
Else
	aAdd (aFirstTxt, STR0030) //"Selecione o período que será processado na "+cTxtEvent+" do arquivo."
EndIf
aAdd (aFirstTxt, STR0046) //"Informações necessárias para a "+cTxtEvent+" do Arquivo Magnético da FCI."

aAdd (aGetParam, {})
aAdd (aGetParam[1], STR0047) //"Preencha corretamente as informações solicitadas."
aAdd (aGetParam[1], STR0048) //"Parâmetros para "+cTxtEvent
aAdd (aGetParam[1], {})

If nTipo == 2
	
	aAdd(aGetParam[1][3],	{1,STR0049,,,,,,}) //"Arquivo de retorno:"
	aAdd(aGetParam[1][3],	{2,,Replicate("X",250),1,,,,250,,.T.})
Else
	aAdd (aGetParam[1][3], {1,STR0050,,,,,,}) //"Data Inicial"
	aAdd (aGetParam[1][3], {2,,,3,,,,30,,,,{"xMagGetCon",1}})
	
	aAdd (aGetParam[1][3], {0,"",,,,,,})
	aAdd (aGetParam[1][3], {0,"",,,,,,})
	
	aAdd (aGetParam[1][3], {1,STR0053,,,,,,}) //"Data Final"
	aAdd (aGetParam[1][3], {2,,,3,,,,30,,,,{"xMagGetCon",1}})
	
	If nTipo == 1
		aAdd (aGetParam[1][3], {0,"",,,,,,})
		aAdd (aGetParam[1][3], {0,"",,,,,,})
	
		aAdd (aGetParam[1][3], {1,STR0051,,,,,,}) //"Diretório do Arquivo Destino"
		aAdd (aGetParam[1][3], {2,,Replicate("X",50),1,,,,50})
		
		aAdd (aGetParam[1][3], {0,"",,,,,,})
		aAdd (aGetParam[1][3], {0,"",,,,,,})
		
		aAdd (aGetParam[1][3], {1,STR0052,,,,,,}) //"Nome do Arquivo Destino"
		aAdd (aGetParam[1][3], {2,,Replicate("X",30),1,,,,30})
	EndIf
Endif
	
If xMagWizard (aFirstTxt, aGetParam, cNameWiz)
	xMagLeWiz(cNameWiz,@aWizard,.T.)
Endif

Return aWizard

//-------------------------------------------------------------------
/*/{Protheus.doc} x061GetQry

Funcao que executa query da rotina, conforme necessidade do layout do
Arquivo da FCI.

@param  cAlsQry		-> 	Variavel que retorna alias da query
 	   	aParam		->	Parametros do processamento
 	   	nCountReg	->	Contagem de registros para regua
 	   	cRotina		->	Tipo de processamento que foi selecionado

@return	lRet	->	Query retornou registros

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061GetQry(cAlsQry,aParam,nCountReg,cRotina)
Local	aSelect		:= {}
Local	aFrom		:= getTab(aParam,, IIF(cRotina == "CNT", 3, 4)/* 3 - Contar FCI, 4 - Gerar FCI */)
Local	cWhere		:= ""
Local	bGroup		:= nil	
Local	nOrder		:= 2 //Ordem para percorrer a tabela SD2
Local	lRet		:= .T.
Local   aSubGroup   := {}
Local   bSubGroup   := nil
Local   cSubWhere   := nil
Local   bTreatLine  := nil
Local   bFor        := nil
Local   aTemp       := {}
Local   xRet        := nil

Default	nCountReg	:=	0

//----------------------------------------------------------
//						GROUP BY
//----------------------------------------------------------
//Tabelas: 	SD2 - Itens de Doc. de Saída
//----------------------------------------------------------
//Chave do Grupo: Produto + Lote
//----------------------------------------------------------
bGroup	:=	{|| TRB->TRB_CODPROD }

If cRotina == "CNT"
	//----------------------------------------------------------
	//Count -> Retorna quantidade de registros para montar a regua
	//----------------------------------------------------------
	aAdd(aSelect, { "VALUE", {|| .T. }}) //A contagem será pela
ElseIf cRotina == "EXP"
	//----------------------------------------------------------
	//						SELECT
	//----------------------------------------------------------
	//Tabelas: 	SB1 - Cadastro do Produto
	//			SD2 - Item Documento de Saida
	//			SD1 - Item Documento de Entrada
	//			SB2 - Saldo em Lote
	//----------------------------------------------------------
	aAdd(aTemp, {"CODIGO_MERCADORIA", "C", Len(SD2->D2_CODPROD), 0})
	aAdd(aTemp, {"NOME_MERCADORIA", "C", Len(SB1->B1_DESCRI), 0})
	aAdd(aTemp, {"CODIGO_NCM", "C", Len(SB1->B1_NCM), 0})
	aAdd(aTemp, {"UNIDADE_MERCADORIA", "C", Len(SAH->AH_ABREV), 0})
	aAdd(aTemp, {"VALOR_VENDA_CADASTRO", "N", 15, 6}) //Valor de saída interestadual
	aAdd(aTemp, {"VALOR_SAIDA_MERCADORIA_INTERESTADUAL", "N", 15, 6}) //Valor de saída interestadual
	aAdd(aTemp, {"VALOR2_SAIDA_MERCADORIA_ESTADUAL", "N", 15, 6}) //Valor de saída estadual
	aAdd(aTemp, {"VALOR_PARCELA_IMPORTADA_EXTERIOR", "N", 15, 6})
	aAdd(aTemp, {"MOVIMENTO", "L", 1, 0})

	aAdd(aSelect, { "VALUE", { || TRB->TRB_CODPROD } }) //CÓDIGO DO PRODUTO
	aAdd(aSelect, { "VALUE", { || POSICIONE("SB1",1,TRB->TRB_CODPROD,"B1_DESCRI")	} }) //DESCRIÇÃO DO PRODUTO
	aAdd(aSelect, { "VALUE", { || SB1->B1_NCM } }) //VERIFICAR O QUE É!!
	aAdd(aSelect, { "VALUE", { || IIF(Alltrim(Posicione("SAH",1, SB1->B1_CODUM, "SAH->AH_ABREV")) == "pc",;
										"pç", SAH->AH_ABREV) } }) //UNIDADE DE MEDIDA
	//----------------------------------------------------------
	//	De acordo com o convênio ICMS 64/2013, deve-se usar a média ponderada
	//	das saídas interestaduais do penúltimo período para cálculo do FCI.
	//	Caso não hava vendas interestaduais, assume-se as vendas estaduais do mesmo período.
	//	Por isso, precisamos calcular a média ponderada das saídas estaduais e interestaduais
	//	Separadamente para, mais à frente, decidir qual usar.
	//----------------------------------------------------------
	aAdd(aSelect, { "VALUE", { || SB1->B1_VENAPU } })
	aAdd(aSelect, { "PONDAVG",	 { || IIF(Left(D2_CFOP, 1) == "6" ;
											, IIF(SD2->(Eof()), {1, SB1->B1_VENAPU} ;
												, {D2_QUANT, (D2_TOTAL - D2_VALICM)/D2_QUANT} ;
													), {0, 0} )} })
	aAdd(aSelect, { "PONDAVG",	 { || IIF(Left(D2_CFOP, 1) == "5" ;
											,IIF(SD2->(Eof()), {1, SB1->B1_VENAPU} ;
												, {D2_QUANT, (D2_TOTAL - D2_VALICM)/D2_QUANT} ;
													), {0, 0} )} })
	//----------------------------------------------------------
	aAdd(aSelect, { "VALUE", { || IIF(SD2->(Eof()), SB1->B1_VALIMP, GetVImp(D2_CODPROD, D2_LOTE, D2_CFOP)) } })
	aAdd(aSelect, { "VALUE", { || SD2->(!Eof()) } })
Endif

//----------------------------------------------------------
//Execucao da query
//----------------------------------------------------------
xRet := DbAggr(aFrom, aSelect, bGroup, aTemp, @nCountReg)

If cRotina == "CNT"
	cAlsQry := cWhere //Se for apenas contagem, retorna cláusula SQL para reaproveitamento nai mportação
Else
	cAlsQry := xRet
	(cAlsQry)->(DbGoTop())
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} x061Bloco0

Bloco 0: Identificacao do Contribuinte

@param	oWriter
		aParam		->	Parametros de identificacao da rotina
		nTotFLin	->	Total de registros do arquivo

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061Bloco0(oWriter,aParam,nTotFLin)

x61Reg0000(oWriter,aParam)	//-> Registro 0000: Identificacao do Contribuinte
x61Reg0001(oWriter)			//-> Registro 0001: Identificacao do inicio do Bloco
x61Reg0010(oWriter)			//-> Registro 0010: Informacoes do estabelecimento/Contribuinte informante
x61Reg0990(oWriter)			//-> Registro 0990: Finalizacao do Bloco 0

//Apenas uma ocorrencia por registro neste bloco
nTotFLin	+=	4

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061Bloco5

Bloco 5: Dados da Mercadoria

@param	oWriter
		cAlsQry		->	Alias da query para geracao do registro 5020
		nTotRg5020	->	Total de registros 5020
		nTotFLin	->	Total de registros do arquivo
		nCountReg	->	Contagem de registros para regua

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061Bloco5(oWriter,cAlsQry,nTotRg5020,nTotFLin,nCountReg)
Local	lExit	:=	.F.	//Cancelamento da rotina

x61Reg5001(oWriter)										//-> Registro 5001: Inicio do bloco de produtos e mercadorias

If !x61Reg5020(oWriter,cAlsQry,@nTotRg5020,nCountReg)	//-> Registro 5020: Informacoes dos produtos/Mercadorias
	lExit	:=	.T.
Endif

x61Reg5990(oWriter,nTotRg5020+2)						//-> Registro 5990: Finalizacao do Bloco 5

//Uma ocorrencia para os registros 5001 e 5990 + total de registros 5020
nTotFLin	+=	2+nTotRg5020

Return !lExit

//-------------------------------------------------------------------
/*/{Protheus.doc} x061Bloco9

Bloco 9: Totalizacao de Registros

@param	oWriter
		nTotRg5020	->	Total de registros 5020
		nTotFLin	->	Total de registros do arquivo

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061Bloco9(oWriter,nTotRg5020,nTotFLin)

x61Reg9001(oWriter)				//-> Registro 9001: Identificacao do inicio do Bloco
x61Reg9900(oWriter,nTotRg5020)	//-> Registro 9900: Totalizadores de Registros Anteriores
x61Reg9990(oWriter)				//-> Registro 9990: Encerramento do Bloco 9

//Uma ocorrencia para os registros 9001 e 9990 + 3 ocorrencias do registro 9900 + o registro 9999
nTotFLin	+=	6

x61Reg9999(oWriter,nTotFLin)	//-> Registro 9999: Encerramento do Arquivo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg0000

Registro 0000: Identificacao do Contribuinte

@param	oWriter
		aParam	->	Parametros de identificacao da rotina

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg0000(oWriter,aParam)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "0000")
aAdd (aReg[nPos], xMagConType(xMagChkID(cFilCnpj)))
aAdd (aReg[nPos], cFilNome)
aAdd (aReg[nPos], aParam[3])

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg0001

Registro 0001: Identificacao do inicio do Bloco

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg0001(oWriter)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "0001")
aAdd (aReg[nPos], "Texto em caracteres UTF-8: (dígrafo BR)'ção',(dígrafo espanhol-enhe)'ñ',(trema)'Ü',(ordinais)'ªº',(ligamento s+z alemão)'ß'.")

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg0010

Registro 0010: Informacoes do estabelecimento/Contribuinte informante

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg0010(oWriter)
Local	aReg       :=	{}
Local	nPos       :=	0
Local	cFilEnd2   :=cFilEnd+", "+IIF(Empty(cFilNum), "S/N", Alltrim(cFilNum))+IIF(Empty(cFilCmp), "", " "+cFilCmp)
aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "0010")
aAdd (aReg[nPos], xMagConType(xMagChkID(cFilCnpj)))
aAdd (aReg[nPos], cFilNome)
aAdd (aReg[nPos], xMagConType(xMagChkID(cFilIE,.F.,.F.)))
aAdd (aReg[nPos], xMagConType(cFilEnd2))
aAdd (aReg[nPos], xMagConType(xMagChkID(cFilCep,,.F.)))
aAdd (aReg[nPos], xMagConType(cFilCid))
aAdd (aReg[nPos], cFilEst)

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg0990

Registro 0990: Finalizacao do Bloco 0

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg0990(oWriter)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "0990")
aAdd (aReg[nPos], "4")

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg5001

Registro 5001: Inicio do bloco de produtos e mercadorias

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg5001(oWriter)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "5001")

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg5020

Registro 5020: Informacoes dos produtos/Mercadorias

@param	oWriter
		cAlsQry		->	Alias da query para geracao dos registros 5020
		nTotRg5020	->	Total de registros 5020
		nCountReg	->	Contagem de registros para regua

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg5020(oWriter,cAlsQry,nTotRg5020,nCountReg)
Local	aReg		:=	{}
Local	nPos		:=	0
Local	cCodProd	:=	""
Local	cCodNcm		:=	""
Local	cDescProd	:=	""
Local	cUmProd		:=	""
Local	nValSaiIE	:=	0
Local	nValParIm	:=	0
Local	nContImp	:=	0
Local	lExit		:=	.F. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Laco do resultado da query	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !(cAlsQry)->(Eof())
    
    Sleep(30)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se devo abortar o processamento	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExit
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribuo o codigo do produto para utilizar como chave	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodProd	:=	(cAlsQry)->CODIGO_MERCADORIA
	
	cCodNcm		:=	(cAlsQry)->CODIGO_NCM
	cDescProd	:=	(cAlsQry)->NOME_MERCADORIA
	cUmProd		:=	(cAlsQry)->UNIDADE_MERCADORIA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restauro variaveis de valor	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAlsQry)->VALOR_SAIDA_MERCADORIA_INTERESTADUAL > 0
		nValSaiIE	:=	Round((cAlsQry)->VALOR_SAIDA_MERCADORIA_INTERESTADUAL, 2)
	Else
		nValSaiIE	:=	Round((cAlsQry)->VALOR_VENDA_CADASTRO, 2)
	EndIf
	//De acordo com convênio ICMS 64/2013. A FCI é baseada nas vendas interestaduais.
	//Caso não existam no período de apuração, assume-se as estaduais
	If Empty(nValSaiIE)
		nValSaiIE := Round((cAlsQry)->VALOR2_SAIDA_MERCADORIA_ESTADUAL, 2)
	EndIf
	nValParIm	:=	Round((cAlsQry)->VALOR_PARCELA_IMPORTADA_EXTERIOR, 2)

	nContImp	:=	Round( (nValParIm * 100)/nValSaiIE , 2)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculo do Conteudo de Importacao - Gero o registro se este campo superar 40%	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//If (nContImp	:=	Round( (nValParIm * 100)/nValSaiIE , 2) ) > 40
	//TODO - EM MEU ENTENDIMENTO DA LEI, SÓ NÃO DEVE GERAR REGISTRO SE O PERCENTUAL FOR 0. VERIFICAR SE É ISTO MESMO
	If nContImp > 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Total de registros 5020	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    nTotRg5020	+=	1

		aAdd(aReg, {})
		nPos	:=	Len(aReg)
		aAdd (aReg[nPos], "5020")
		aAdd (aReg[nPos], cDescProd)
		aAdd (aReg[nPos], cCodNcm)
		aAdd (aReg[nPos], cCodProd)
		aAdd (aReg[nPos], Nil /*CODIGO_GTIN*/)
		aAdd (aReg[nPos], cUmProd)
		aAdd (aReg[nPos], nValSaiIE)
		aAdd (aReg[nPos], nValParIm)
		aAdd (aReg[nPos], nContImp)
		
		If (cAlsQry)->MOVIMENTO //Se foi calculado a partir de movimento
			cLogMov += cCodProd+"	"+Str(nValSaiIE, 15, 2)+"	"+Str(nValParIm, 15, 2)+"	"+Str(nContImp, 6, 2)+CRLF
		Else
			cLogCad += cCodProd+"	"+Str(nValSaiIE, 15, 2)+"	"+Str(nValParIm, 15, 2)+"	"+Str(nContImp, 6, 2)+CRLF
		EndIf
	Else
		cLogErr += cCodProd+"	"+Str(nValSaiIE, 15, 2)+"	"+Str(nValParIm, 15, 2)+"	"+Str(nContImp, 6, 2)+CRLF
	Endif
	(cAlsQry)->(dbSkip())
End

If !lExit
	x061GrvReg(aReg,oWriter)
Endif

Return !lExit

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg5990

Registro 5001: Inicio do bloco de produtos e mercadorias

@param	oWriter
		nTotRgBl5	->	Total de registros do blOco 5

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg5990(oWriter,nTotRgBl5)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "5990")
aAdd (aReg[nPos], Alltrim(Str(nTotRgBl5)))

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg9001

Registro 9001: Identificacao do inicio do Bloco

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg9001(oWriter)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "9001")

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg9900

Registro 9900: Totalizadores de Registros Anteriores

@param	oWriter
		nTotRg5020	->	Total de registros 5020

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg9900(oWriter,nTotRg5020)
Local	aReg	:=	{}
Local	aRegs	:=	{"0000","0010","5020"}
Local	nPos	:=	0
Local	nX		:=	0
Local	nTotReg	:=	0

For nX := 1 To 3

	nTotReg	:=	Iif(nX == 3, nTotRg5020, 1)
	
	aAdd(aReg, {})
	nPos	:=	Len(aReg)
	aAdd (aReg[nPos], "9900")
	aAdd (aReg[nPos], aRegs[nX])
	aAdd (aReg[nPos], Alltrim(Str(nTotReg)))
Next nX

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg9990

Registro 9990: Encerramento do Bloco 9

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg9990(oWriter)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "9990")
aAdd (aReg[nPos], "5")

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x61Reg9999

Registro 9999: Encerramento do Arquivo

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x61Reg9999(oWriter,nTotFLin)
Local	aReg	:=	{}
Local	nPos	:=	0

aAdd(aReg, {})
nPos	:=	Len(aReg)
aAdd (aReg[nPos], "9999")
aAdd (aReg[nPos], Alltrim(Str(nTotFLin)))

x061GrvReg(aReg,oWriter)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061GrvReg

Funcao que grava o registro no arquivo de trabalho

@param	aReg	->	Array com os registros que serao gravados
		oWriter

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061GrvReg(aReg,oWriter)
Local	cSepar	:= "|"
Local	cReg	:= ""
Local	nX		:= 0
Local	nY		:= 0
Local	LenaReg := 0

//Composicao da linha inteira do registro
For nX := 1 To Len(aReg)

	cReg	:=	""
	LenaReg := Len(aReg[nX])

	For nY := 1 To LenaReg 
	
		cReg	+=	x061RetCmp(aReg[nX][nY],2) + IIF(nY < LenaReg, cSepar, "") 
		
	Next nY
	
	//Controle de linhas
	cReg	:=	AllTrim(cReg)+Chr(13)+Chr(10)
	
	//Gravo no arquivo
	oWriter:Write(cReg)

Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} x061RetCmp

Funcao que formata string para gravacao

@param	xContent	->	Conteudo que sera formatado
		nDec		->	Decimais
		lSepDate	->	Indica se ira utilizar barra separadora
						do campo tipo data

@return	xStr	Conteudo formatado

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061RetCmp(xContent,nDec,lSepDate)
Local	xStr
Default	lSepDate	:=	.F.

//Para conteudo Nulo, retorno campo em branco
If xContent == Nil
	xStr	:=	""
//Para conteudo numerico, utilizo as casas decimais
Elseif (ValType (xContent)=="N")
	If xContent == 0
		xStr	:=	"0"
	Else
		xStr	:=	AllTrim (StrTran (Str (xContent,,nDec), ".", ","))
	EndIf
//Para conteudo caracter, utilizo apenas Alltrim	
ElseIf (ValType (xContent)=="C")
	xStr	:=	AllTrim (xContent)
//Para conteudo data, converto para o format dd/mm/aaaa ou ddmmaaaa
ElseIf (ValType (xContent)=="D")
	If !lSepDate
		xStr	:=	StrZero (Day(xContent),2)+StrZero(Month(xContent),2)+StrZero(Year(xContent),4)
	Else
		xStr	:=	StrZero (Day(xContent),2)+"/"+StrZero(Month(xContent),2)+"/"+StrZero(Year(xContent),4)
	Endif	
Else
	xStr	:=	""
EndIf

Return(xStr)

//-------------------------------------------------------------------
/*/{Protheus.doc} x061IniRot

Monta as perguntas de inicializacao da rotina

@return	lRet	Inicializa rotina

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061IniRot()
Local	aIniPerg	:=	{}
Local	lRet		:=	.F.
Local	cPergName   :=  FunName()+xFilial("SD2")

//----------------------------------------------------------
//	MONTA O ARRAY COM AS PERGUNTAS INICIAIS DA ROTINA
//----------------------------------------------------------
//Perguntas:	MV_PAR01 - Versao do Leiaute
//----------------------------------------------------------
//Versao do Layout do Arquivo
aAdd(aIniPerg,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0054,;							//-> Descrição: Versão de Leiaute
				Padr("",4),;						//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				4,;									//-> Tamanho do MsGet
				.T.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

atail(aIniPerg)[3] :=	ParamLoad(cPergName,aIniPerg,1,atail(aIniPerg)[3])

aAdd(aIniPerg,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0055,;							//-> Descrição: Produto de
				Padr("",TamSX3("B1_CODPROD")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SB1",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				TamSX3("B1_CODPROD")[1]*4 + 15,;			//-> Tamanho do MsGet
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

atail(aIniPerg)[3] :=	ParamLoad(cPergName,aIniPerg,2,atail(aIniPerg)[3])

aAdd(aIniPerg,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0056,;							//-> Descrição: Produto até
				Padr("",TamSX3("B1_CODPROD")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SB1",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				TamSX3("B1_CODPROD")[1]*4 + 15,;			//-> Tamanho do MsGet
				.T.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

atail(aIniPerg)[3] :=	ParamLoad(cPergName,aIniPerg,3,atail(aIniPerg)[3])

aIniPerg[1][3] :=	PadR(ParamLoad(cPergName,aIniPerg,1,PadR("",3)),3)
//----------------------------------------------------------
//	CHAMADA DA FUNCAO QUE MONTA A TELA DE PERGUNTAS
//----------------------------------------------------------
//Funcao:	ParamBox()
//			Utilizada a funcao Parambox() para criacao da tela de 
//			parametros como alternativa a funcao Pergunte(), 
//			pois nao utiliza a tabela SX1 do dicionario
//----------------------------------------------------------
If ParamBox(	aIniPerg,;			//-> aParametros
				"Arquivo FCI -",;	//-> cTitle
				,;					//-> aRet
				,;					//-> bOk
				,;					//-> aButtons
				,;					//-> lCentered
				,;					//-> nPosX
				,;					//-> nPosy
				,;					//-> oDlgWizard
				cPergName,;			//-> cLoad
				.T.,;				//-> lCanSave
				.T.)				//-> lUserSave

	ParamSave(cPergName,aIniPerg,"1")

	lRet	:=	.T.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} x061IniBrw

Monta o browse da rotina

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061IniBrw()
Local aSize 	:= MsAdvSize()
Local aObjects  := {}
Local cFiltro   := "B1_FILIAL == '"+xFilial("SB1")+"'" ;
						+" .And. B1_CODPROD >= '"+MV_PAR02+"'" ;
						+" .And. B1_CODPROD <= '"+MV_PAR03+"'"

Local aStru 	:= {	{ "TRB_OK"		,"C", 2, 0	} ;
					 	,	GetFldStru("B1_CODPROD", "TRB_CODPRO") ; //"Produto"
					 	,	GetFldStru("B1_DESCRI", "TRB_DESCRI") ; //"Descrição"
					 	,	GetFldStru("B1_VALIMP", "TRB_VALIMP") ; //"Valor Importado"
					 	,	GetFldStru("B1_REVIMP", "TRB_REVIMP") ; //"Valor Importado"
						}
Local aCampos 	:=	{	{ "TRB_OK"		,, " "		, " "	} ;
					 	,	GetDicHead(,"B1_CODPROD", "TRB_CODPRO") ; //"Produto"
					 	,	GetDicHead(,"B1_DESCRI", "TRB_DESCRI") ; //"Descrição"
					 	,	GetDicHead(,"B1_VALIMP", "TRB_VALIMP") ; //"Valor Importado"
					 	,	GetDicHead(,"B1_REVIMP", "TRB_REVIMP") ; //"Valor Importado"
						}

Local oTab := WorkTable():New(aStru, "TRB")
Local oMark

Private oDlgPri
Private cMarca      := GetMark()
oTab:CreateIndex("TRB_CODPRO")
TRB->(dbSetOrder(0))

x061GetPrd(cFiltro, cMarca)

AAdd(aObjects,{100,100,.T.,.T.})//120255

aInfo	   := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj    := MsObjSize(aInfo,aObjects)

//Cria o browse
//MarkBrowse("TRB", "Produtos", aRotina, "TRB_OK",,aCampos,.T.,cMarca,"ISA061Mark()")
DEFINE MSDIALOG oDlgPri FROM 0,0 TO aSize[6],aSize[5] PIXEL TITLE "Produtos"

oMark:= MsSelect():New("TRB","TRB_OK",,aCampos,/*@lInverte*/,@cMarca,aPosObj[1],,,,{|| ISA061Mark(oMark)})

ACTIVATE MSDIALOG oDlgPri CENTERED 

oTab:Close()

Return

Function ISA061Mark(oMark)

Processa({|| ProcRegua(TRB->(RecCount()));
	,	dbUpdate({ "TRB_OK" }, {{|| IncProc(), IIF(TRB_OK == cMarca, "  ", cMarca) }} ;
			, { "TRB" }) ;
	})

oMark:oBrowse:Refresh()

Return

Static Function x061GetPrd(cFiltro, cMarca)
dbSelectArea("TRB")
ZAP

XSELECT #(B1_CODPROD), #(B1_DESCRI), #(B1_VALIMP), #(B1_REVIMP) ;
	FROM (TAB SB1 WHERE &cFiltro ORDER 1) ;
		PROC (x061AddPrd(cMarca, aLine))

Return

Static Function x061AddPrd(cMarca, aLine)

RecLock("TRB", .T.)
TRB->TRB_OK := cMarca
TRB->TRB_CODPRO := aLine[1]
TRB->TRB_DESCRI := aLine[2]
TRB->TRB_VALIMP := aLine[3]
TRB->TRB_REVIMP := aLine[4]
MsUnLock()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} x061MntMsg

Monta as mensagens de apresetacao da rotina

@param	nOpc	->	Opcao que define qual pergunta sera retornada

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061MntMsg(nOpc)
Local	cRet	:=	""

//Mensagem de Importacao
If nOpc == 1
	cRet	:=	STR0023+CRLF+CRLF+;	//"Deseja realizar a importação do arquivo de retorno agora?"
				STR0024+;			//"É aconselhável que realize a importação neste momento, afim de manter a integridade das informações "
				STR0025+CRLF+CRLF	//"geradas anteriormente."

//Campo D2_FCICOD
Elseif nOpc == 3

	cRet	:=	STR0039+CRLF+CRLF+;	//"O campo D2_FCICOD não foi encontrado no Dicionário de Dados"
				STR0040				//"Deverá ser executado o compatibilizador U_UPDSIGAFIS para que o mesmo seja criado!"
				
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} x061LoadObj

Monta as mensagens de apresetacao da rotina no objeto de processamento

@param	nOpc		->	Opcao que define acao sobre o objeto:
						Opcao 1: Set Object (Seta a regua)
						Opcao 2: Inc Object (Incrementa regua)
						Opcao 3: End Object (Finaliza Objeto)
		nCountReg	->	Contagem de registros para regua
		nRegAProc	->	Registros que ainda serao processados
		nRegXTime	->	Registros por segundo
		cDescProd	->	Descricao que sera apresentada no objeto

@return

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061LoadObj(nOpc,nCountReg,nRegAProc,nRegXTime,cDescProd)
Local	lRet		:=	.T.
Local	cTimeReg	:=	""

//----------------------------------------------------------
//Opcao 1: Set Object (Seta a regua)
//----------------------------------------------------------
If nOpc == 1

	oObjClass:Set1Progress(1)
	oObjClass:Set2Progress(nCountReg)

//----------------------------------------------------------
//Opcao 2: Inc Object (Incrementa regua)
//----------------------------------------------------------	
Elseif nOpc == 2


	oObjClass:Inc2Progress(STR0032+cDescProd,StrZero(nRegAProc,6)+"/"+StrZero(nCountReg,6))//"Produto: '###' "

	If cTimeReg<>Time()
		
		oObjClass:SetDetProgress(	STR0033,nCountReg,;									//"Total de registros do periodo solicitado"
									STR0034,nRegXTime,;									//"Total de registros processados por segundo"
									STR0035,nCountReg-nRegAProc,;						//"Total de registros pendentes para processamento"
									STR0036,Round((nCountReg-nRegAProc)/nRegXTime,0))	//"Tempo estimado para termino do processamento (Seg.)"
				
		cTimeReg	:=	Time()
		nRegXTime	:=	1
	Else
		nRegXTime	+=	1
	EndIf
	
	//Controle do cancelamento da rotina
	If oObjClass:Cancel()
		lRet	:=	.F.
	EndIf

//----------------------------------------------------------
//Opcao 3: End Object (Finaliza Objeto)
//----------------------------------------------------------	
Elseif nOpc == 3

	oObjClass:Set1Progress(1)
	oObjClass:Inc1Progress(STR0037,StrZero(nCountReg,6)+"/"+StrZero(nCountReg,6))//"Finalizando Processamento"
	oObjClass:Set2Progress(1)
	oObjClass:Inc2Progress("","")
	oObjClass:SetDetProgress(	STR0033,nCountReg,;	//"Total de registros do periodo solicitado"
								STR0034,0,;			//"Total de registros processados por segundo"
								STR0035,0,;			//"Total de registros pendentes para processamento"
								STR0036,0)			//"Tempo estimado para termino do processamento (Seg.)"
								
	//Controle do cancelamento da rotina
	If oObjClass:Cancel()
		lRet	:=	.F.
	EndIf
	
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} x061ImpCod

Realiza a importacao dos codigos de FCI para a tabela SD2

@param	cReg	->	Registro que sera lido
		cAlsImp	->	Alias da query dos documentos que terao
					codigos importados para tabela SD2

@return	lRecCod	-> Houve registro importado

@author Luccas Curcio
@since 26/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function x061ImpCod(aReg,cWhereSD2, nCount, oLogger, oReader)
Local cCodProd	:=	""
Local cCodFCI		:=	""
Local cDescProd	:=	""
Local nValor		:=  0
Local nPerVal		:=  0
Local lRecCod		:=	.F.
Local cFCIAnt
Local nValImpNew
Local nValImpOld
Local nVenApuAnt
Local cOrigAnt
Local cOrigNew

ProcRegua( nCount )

//-----------------------------------------------------------------------------------------
//									Begin Transaction
//-----------------------------------------------------------------------------------------
//Este comando define que as operacoes seguintes, delimitadas pelo comando END TRANSACTION, 
//devem ser processadas como uma transacao, ou seja, como um bloco unico e indivisivel. 
//Durante uma recuperacao de falha, todas as operacoes de manipulacao de dados realizadas 
//serao integralmente desfeitas, alem de prover isolamento entre acessos concorrentes 
//na mesma massa de dados. 
//-----------------------------------------------------------------------------------------
Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloco de codigo para verificacao do registro 5020	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While (!oReader:EndOfStream()) .And. aReg[1] == "5020"

	If Len(aReg) >= 10 //Significa que há código de FCI a recolher, isto é, provavlmente o arquivo é o gerado pelo próprio sistema
	
		cCodProd  := Padr(aReg[4],TamSX3("D2_CODPROD")[1])
		cCodFCI   := Upper(aReg[10])
		cDescProd := aReg[2]
		nValor    := ConvTXT(aReg[7], "N")
		nValImpNew := ConvTXT(aReg[8], "N")
		nPerVal   := ConvTXT(aReg[9], "N")
	
		IncProc(STR0038+cDescProd)	//"Importando: ###"
	
		cOrigAnt := Posicione("SB1", 1, cCodProd, "B1_ORIGEM")
		If !Empty(cOrigAnt)
			nValImpOld := SB1->B1_VALIMP
			cFCIAnt := SB1->B1_FCICOD
			nVenApuAnt := SB1->B1_VENAPU
			If nValImpNew / nValor > 0.7
				cOrigNew := "8"
			ElseIf nValImpNew / nValor > 0.4
				cOrigNew := "3"
			ElseIf nValImpNew / nValor > 0
				cOrigNew := "5"
			Else
				cOrigNew := "0"
			EndIf

			RecLock("SB1", .F.)
			SB1->B1_FCICOD := cCodFCI
			SB1->B1_VENAPU := nValor
			SB1->B1_VALIMP := nValImpNew
			SB1->B1_ORIGEM := cOrigNew
			MSUnlock()

			oLogger:Put(STR0064, ;
						STR0032+cCodProd+CRLF;
						+MsgAtu("B1_ORIGEM", cOrigAnt, cOrigNew);
						+MsgAtu("B1_VENAPU", nVenApuAnt, nValor);
						+MsgAtu("B1_FCICOD", cFCIAnt, cCodFCI);
						+MsgAtu("B1_VALIMP", nValImpOld, nValImpNew);
					)
						
			lRecCod := .T.
		EndIf
	EndIf
	aReg := Split(oReader:ReadLine(), "|")
End

End Transaction

Return lRecCod


//-------------------------------------------------------------------
/*/{Protheus.doc} GetTab
Retorna o array com a tabela, o where, o for e o order para o select que
busca as notas de saída para cálculo do FCI

@param aParam Parâmetros da pesquisa
@param lWithValImp Determina se só deve retornar registros com ValImp > 0

@return A array para uso na pesquisa
@author thiago.santos
@since 30/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function getTab(aParam, lWithValImp, nType)

Local cWhere     := ""
Local bFor       := nil
Local nOrder     := 2
Local aFrom      := {}

Default lWithValImp := .T.
Default nType := 1 //1 - Contar Analisar, 2 - Analisar, 3 - Contar FCI, 4 - FCI
//----------------------------------------------------------
//						Where
//----------------------------------------------------------
//Tabelas: 	SD2 - Item Documento de Saida
//----------------------------------------------------------

cWhere	+=	"D2_FILIAL == '"+Padr(xFilial("SD2"), TamSX3("D2_FILIAL")[1])+"'"
If nType != 3 //O único que dispensa estas condições é contar FCI
	cWhere  +=	" .And. DTOS(D2_EMISSAO) >= '"+aParam[1]+"'"
	cWhere	+=	" .And. DTOS(D2_EMISSAO) <= '"+aParam[2]+"'"
	cWhere	+=	" .And. Right(D2_CLASFIS, 2)$'"+GetTribut()+"'" //O produto tem que ser tributado para ser avaliado neste caso
	cWhere  +=  " .And. Left(D2_CFOP,1)$'56'"
	cWhere	+=	" .And. Right(Alltrim(D2_CFOP), 3)$'"+GetMV("MV_FCICFOP")+"'" //O CFOP não pode ser de revenda (FCI é só para produção própria)

	If lWithValImp
		bFor := {|| Posicione("SF2",1,SD2->D2_DOC+SD2->D2_SERIE, "F2_STATUS") == "1" .And. GetVImp(D2_CODPROD, D2_LOTE, D2_CFOP) > 0 }
	Else
		bFor := {|| Posicione("SF2",1,SD2->D2_DOC+SD2->D2_SERIE, "F2_STATUS") == "1" }
	EndIf
EndIf

cWhere	+=	" .And. D2_CODPROD == ?TRB->TRB_CODPRO?"

//----------------------------------------------------------
//						FROM
//----------------------------------------------------------
//Tabelas: 	SD2 - Itens do documento de saída (Tabela base da Query)
//----------------------------------------------------------
aAdd(aFrom,	{ "TRB", "TRB_OK == ?Padr(cMarca, Len(TRB->TRB_OK))?", , 1 })
If nType != 3 //O único que dispensa este from é contar FCI
	aAdd(aFrom, { "SD2", cWhere, bFor, nOrder,, IIF(nType >= 3, 1 /*LEFT JOIN*/, nil) })
EndIf
return aFrom

//-------------------------------------------------------------------
/*/{Protheus.doc} x061Apura

Funcao que verifica o diretorio informado na wizard e chama o processamento
do arquivo magnetico utilizando a regua criada a partir da classe fiscal

@return	Nil

@author Thiago Santos
@since 03/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function x061Apura()
Local	aWizard     := f061Wizard(3)
Local	cDir		:=	""
Local	aParam		:= {}

If Len(aWizard) > 0
	
	aParam	:=	{	aWizard[1][1],;	//-> Nota Fiscal Inicial
					aWizard[1][2],;	//-> Nota Fiscal Final
					Padr(MV_PAR01, 3)}	//-> Versao do Leiaute
   	Processa({||Apurar(aParam)},STR0042,"")	//"Importação" ### "Preparando ambiente para Importação..."
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Apurar
Apura valores de conteúdo de importação dentro do intervalo específico

@param aParam Parâmetros para a pesquisa

@return nil
@author thiago.santos
@since 30/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Apurar(aParam)
Local aSelect    := {}
Local aTab       := GetTab(aParam, .F.)
Local bGroup     := nil
Local bSubQuery  := nil
Local nRecCount  := 0
Local cFile      := ""
Local oLog       := Logger():New(STR0043)
Local oFont      := nil
Local oDlg       := nil


aAdd(aSelect, { "VALUE", { || D2_CODPROD } }) //CÓDIGO DO PRODUTO
aAdd(aSelect, { "PONDAVG", { || NoNil(ApuraVImp(D2_CODPROD, D2_LOTE,, D2_EMISSAO), {0,0}) } } )

bGroup := {|| D2_CODPROD }

//OBTER O COUNT COM UMA FUNÇÃO SIMPLES
dbAggr(aTab, { { "VALUE", {|| D2_CODPROD } } },;
		bGroup, {|| .T. }, @nRecCount)

ProcRegua( nRecCount )

oLog:Put(STR0045, STR0016+DTOC(STOD(aParam[1]))+CRLF+;
		STR0017+DTOC(STOD(aParam[2])))

//EXECUTAR A FUNÇÃO COMPLEXA NA RÉGUA
dbAggr(aTab, aSelect, bGroup, {|aLine| oLog:Put(STR0064, GrvApura(aLine))})

oLog:Show()
oLog:Finalize()

Return nRecCount

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvApura
Grava linha a linha da apuração

@param aLine Linha recebida do processamento da ISAMQry

@return Valor para ser concatenado para log
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvApura(aLine)
Local cRet      := ""
Local nAnt
IF !Empty(aLine[2]) //Se apuração resultou em zero, significa que não foram encontradas
					//entradas consistentes para o período da saída. Por isso, o melhor
					//é manter o valor previamente informado, caso exista
	nAnt := Posicione("SB1", 1, aLine[1], "B1_VALIMP")
	RecLock("SB1", .F.)
	SB1->B1_VALIMP := aLine[2]
	MSUnlock()
	IncProc(STR0038+aLine[1])
	cRet := aLine[1]+": "+MsgAtu("B1_VALIMP", nAnt, aLine[2], .T.)
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NoNil
Se o primeiro valor for nulo retorna o segundo

@param xValue Um valor a avalisar se é nulo
@param xDefault o Valor default a retornar, caso o primeiro seja nulo

@return Um dos valores passados
@author thiago.santos
@since 30/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function NoNil(xValue, xDefault)

Return	IIF(Valtype(xValue) == "U", xDefault, xValue)

//-------------------------------------------------------------------
/*/{Protheus.doc} fisa061Vis
 
Funcao para visualizar o documento.

@return aRotina - Opcoes de menu

@author Wilson Jorge Tedokon
@since 30/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function fisa061Vis()
Local oModel := FWLoadModel("SM4M030")

oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:activate()
FWExecView(STR0002,"SM4M030C", MODEL_OPERATION_VIEW, , , , , , , , ,oModel) 

Return

Function x061Sair()

oDlgPri:End()

Return

/*/{Protheus} MsgAtu
 
Monta mensagem de atualização de campo

@param cBaseField, character, campo base da mensagem
@param uOld, undefined, valor antigo
@param uNew, undefined, valor novo
@param lForce, boolean, Verdadeiro se sempre monta a mensagem, falso se apenas quando o valor tiver sido alterado. Padrão false

@return character, mensagem

@author Thiago Oliveira Santos
@since 03/09/2013
@version 1.0
/*/
Static Function MsgAtu(cBaseField, uOld, uNew, lForce)
Local cRet       := ""
Default lForce := .F.

If lForce .Or. uOld != uNew
	cRet += STR0065+TitleSX3(cBaseField)+STR0066
	If ValType(uOld) == "N"
		cRet += Alltrim(ApplyPict(cBaseField,, uOld))
	Else
		cRet += "'"+Alltrim(uOld)+"'"
	EndIf
	cRet += STR0067
	If ValType(uOld) == "N"
		cRet += Alltrim(ApplyPict(cBaseField,, uNew))
	Else
		cRet += "'"+Alltrim(uNew)+"'"
	EndIf
	If !lForce
		cRet += CRLF
	EndIf
EndIf

Return cRet