#INCLUDE "GFEXFUNB.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

//  Identificadores   dos elementos do array aCompCalc, usado em vários pontos da rotina
#DEFINE _CDCOMP 1 // Codigo do  componente
#DEFINE _CATVAL 2 // Categoria do componente
#DEFINE _VALOR  3 // Valor do componente
#DEFINE _QTDE   4 // Quantidade usada para calculo
#DEFINE _TOTFRE 5 // Indica se o componente soma no total do frete
#DEFINE _BASIMP 6 // Indica se o componente soma na base de calculo do ICMS/ISS
#DEFINE _BAPICO 7 // Indica se o componente soma na base de calculo do PIS/COFINS
#DEFINE _FREMIN 8 // Indica se o componente soma no valor usado para comparação com o frete mínimo
#DEFINE _NRCALC 9 // Numero da unidade de calculo

// Constantes usadas na função AddToLog()
#DEFINE _LOG_BEGIN 1
#DEFINE _LOG_END   2

// Função de teste da rotina de calculo
// Pode ser alterada conforme a necessidade apenas para fins de teste da rotina de cálculo
// Na prática não é utilizada pelos programas do Frete Embarcador
Function GFEXFUNB()
	Local cRoman	:= PadR("00000059",TamSx3("GWN_NRROM")[1],"")
	Local cTpDc		:= PadR("011",TamSx3("GW1_CDTPDC")[1]," ")
	Local cEmisDc	:= PadR("01",TamSx3("GW1_EMISDC")[1]," ")
	Local cSerDc	:= PadR("",TamSx3("GW1_SERDC")[1]," ")
	Local cNrDc		:= PadR("123",TamSx3("GW1_NRDC")[1]," ")

	aAgrFrt  := {}
	aDocCarg := {}
	aTrchDoc := {}
	aItDoc   := {} 

	dbSelectArea("GWN")
	If dbSeek(xFilial("GWN")+cRoman)
		aAdd(aAgrFrt,{GWN->GWN_NRROM,; //Numero do Agrupador
		GWN->GWN_CDTRP,;  //Transportador
		GWN->GWN_CDTPVC,; //Tipo de Veiculo
		GWN->GWN_CDCLFR,; //Classificacao de Frete
		GWN->GWN_CDTPOP,; //Tipo de Operacao
		GWN->GWN_DISTAN,; //Distancia Percorrida
		GWN->GWN_NRCIDD,; //Cidade Destino
		GWN->GWN_CEPD})   //CEP Destino

	EndIf

	dbSelectArea("GW1")
	If dbSeek(xFilial("GW1")+cTpDc+cEmisDc+cSerDc+cNrDc)
		aAdd(aDocCarg,{ PADR(ALLTRIM(GW1->GW1_EMISDC),TamSX3("GU3_CDEMIT")[1]),; //Emitente do Documento
						PADR(ALLTRIM(GW1->GW1_SERDC ),TamSX3("GW1_SERDC")[1]),;  //Serie do Documento
						PADR(ALLTRIM(GW1->GW1_NRDC  ),16),;   //Numero do Documento
						PADR(ALLTRIM(GW1->GW1_CDTPDC),05),; //Tipo do Documento
						PADR(ALLTRIM(GW1->GW1_CDREM ),TamSX3("GU3_CDEMIT")[1]),;  //Remetente do Documento
						PADR(ALLTRIM(GW1->GW1_CDDEST),TamSX3("GU3_CDEMIT")[1]),; //Destinatario do Documento
						PADR(ALLTRIM(GW1->GW1_ENTEND),50),; //Endereco de Entrega
						PADR(ALLTRIM(GW1->GW1_ENTBAI),50),; //Bairro de entrega
						PADR(ALLTRIM(GW1->GW1_ENTNRC),50),; //Cidade de Entrega
						PADR(ALLTRIM(GW1->GW1_ENTCEP),08),; //CEP de Entrega
						PADR(ALLTRIM(GW1->GW1_NRREG ),06),;  //Região de destino
						PADR(ALLTRIM(GW1->GW1_TPFRET),01),; //Tipo de Frete
						PADR(ALLTRIM(GW1->GW1_ICMSDC),01),; //ICMS?
						PADR(ALLTRIM(GW1->GW1_USO   ),01),;    //Finalidade da mercadoria
						PADR(ALLTRIM(GW1->GW1_CARREG),12),; //Número do carregamento
						PADR(ALLTRIM(GW1->GW1_NRROM ),10),;    //Numero do Agrupador
						5}) //Quantidade de Unitizadores
		//  	dbSkip()
		//EndDo
	EndIf

	dbSelectArea("GWU")
	//dbGoTop()
	if dbSeek(xFilial("GWU")+cTpDc+cEmisDc+cSerDc+cNrDc)
		While !Eof() .AND. xFilial("GWU")+GWU->GWU_CDTPDC+GWU->GWU_EMISDC+GWU->GWU_SERDC+GWU->GWU_NRDC = xFilial("GW1")+cTpDc+cEmisDc+cSerDc+cNrDc
			aAdd(aTrchDoc,{GWU->GWU_EMISDC,; //Emitente do Documento
			GWU->GWU_SERDC,;  //Serie do Documento
			GWU->GWU_NRDC,;   //Numero do Documento
			GWU->GWU_CDTPDC,; //Tipo do Documento
			GWU->GWU_SEQ,;    //Sequencia do Trecho
			"",;  //Transportador do Trecho
			GWU->GWU_NRCIDD,; //Cidade Destino
			GWU->GWU_CDTPVC,; //Tipo de Veiculo do Trecho
			GWU->GWU_PAGAR})  //Pagar trecho ou nao
			dbSkip()
		EndDo
	EndIf

	dbSelectArea("GW8")
	//dbGoTop()
	if dbSeek(xFilial("GW8")+cTpDc+cEmisDc+cSerDc+cNrDc)
		While !Eof().AND. xFilial("GW8")+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC = xFilial("GW1")+cTpDc+cEmisDc+cSerDc+cNrDc
			aAdd(aItDoc,{GW8->GW8_EMISDC,; //Emitente do Documento
			GW8->GW8_SERDC,;  //Serie do Documento
			GW8->GW8_NRDC,;   //Numero do Documento
			GW8->GW8_CDTPDC,; //Tipo do Documento
			GW8->GW8_ITEM,;   //Item
			GW8->GW8_CDCLFR,; //Classificacao de Frete
			GW8->GW8_TPITEM,; //Classificacao de Frete
			GW8->GW8_QTDE,;   //Quantidade do Item
			GW8->GW8_PESOR,;  //Peso do Item
			GW8->GW8_PESOC,;  //Peso Cubado
			GW8->GW8_VALOR,;  //Valor do Item
			GW8->GW8_VOLUME,;	//Volume ocupado (m3)
			GW8->GW8_TRIBP})  //Tributa PIS?
			dbSkip()
		EndDo
	EndIf

	/*@param  aAgrFrt        Agrupadores de Frete -> Romaneios
	@param  aDocCarg       Documentos de Carga -> NF, etc.
	@param  aTrchDoc       Trechos do Documento de Carga
	@param  aItDoc         Itens do Documento de Carga
	@param  [aTblFrt]      Tabela de Frete
	@param  [lReal]        Calculo Real? (ou simulacao) default = .T.
	@param  [iLogProc]     Apresenta log ao final do processo? 0: Não apresentar, 1: Somente erros, 2: Sempre
	@param  [nTabProv]     Cálculo de Provisão? 0: Não, 1: Sim, utilizando tabela dos parametros, 2: Sim, utilizando tabela do transportador. Default = 0
	@param  [lParCons]     Considerar Tabelas de frete com a situação 'Em negociação'? default = .F.
	@param  [iTpSimul]     Tipo de simulação: 0=simulação geral, 1=simulação específica
	@param  lCalcLote       Recebe ".T." se rotina que chamou a função é GFEA081.

	@sample GFECLCFRT(aAgrFrt,aDocCarg,aTrchDoc,aItDoc,aTblFrt,lReal,iLogProc,nTabProv,lParCons,iTpSim,lCalcLote)
	*/
	GFECLCFRT(aAgrFrt,aDocCarg,aTrchDoc,aItDoc,/*aTblFrt*/,.T./*lReal*/,2/*iLogProc*/,/*nTabProv*/,/*lParCons*/,/*iTpSimul*/,.F./*lCalcLote*/, .F./*lHideProgress*/)
	//GFECLCFRT(aAgrFrt,aDocCarg,aTrchDoc,aItDoc,,,2,.F.,.T.,0)

return nil	// FIM Gfexfunb()


/*----------------------------------------------------------------------------
{Protheus.doc} GFECLCFRT
Calculo de Frete.
Uso Generico.

@param  aAgrFrt        Agrupadores de Frete -> Romaneios
@param  aDocCarg       Documentos de Carga -> NF, etc.
@param  aTrchDoc       Trechos do Documento de Carga
@param  aItDoc         Itens do Documento de Carga
@param  [aTblFrt]      Tabela de Frete
@param  [lReal]        Calculo Real? (ou simulacao) default = .T.
@param  [iLogProc]     Apresenta log ao final do processo? 0: Não apresentar, 1: Somente erros, 2: Sempre
@param  [nTabProv]     Cálculo de Provisão? 0: Não, 1: Sim, utilizando tabela dos parametros, 2: Sim, utilizando tabela do transportador. Default = 0
@param  [lParCons]     Considerar Tabelas de frete com a situação 'Em negociação'? default = .F.
@param  [iTpSimul]     Tipo de simulação: 0=simulação geral, 1=simulação específica
@param  lCalcLote       Recebe ".T." se rotina que chamou a função é GFEA081.
@param	lHideProgress	Esconde a barra de progresso
@param lLog				Indica se deve ou não salvar arquivo de log. Default ".T."
@param lServ         	Indica se o cálculo deve ser de Serviço. Default ".F."
@param pServTpImp		Indica o tipo de imposto que o cálculo de serviço irá usar [1: Conforme regra cidade origem x destino, 2: ISS - Cidade Origem, 3: ISS - Cidade Destino]

@sample GFECLCFRT(aAgrFrt,aDocCarg,aTrchDoc,aItDoc,aTblFrt,lReal,iLogProc,nTabProv,lParCons,iTpSim,lCalcLote,lHideProgress,lLog,lServ)

@Return Vetor contendo dados do cálculo
[1] Sucesso (Sim/Não)
[2] Arquivo de Log Gerado
[3] Texto do processo do cálculo (Texto do arquivo de log)

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Function GFECLCFRT(aAgrFrt1, aDocCarg1, aTrchDoc, aItDoc, aTblFrt, lReal, iLogProc, nTabProv, lParCons, iTpSimul, lCalcLote, lHideProgress, lLog, lServ, pServTpImp, pCalcDataBase)
	Local lerase := lReal
	Local cMV_EMIPRO
	Local cMV_TABPRO
	Local cMV_NEGPRO
	Local aRet		:= {}
	Local aErroDoc:= {}
	Local cAgrFrt := Nil
	Local nX
	Local lLockFunb := .F.
	Local cNrRomLock := ""
	// As três variáveis a seguir são utilizadas pela função SaveLog()
	Private cArqLog
	Private cTxtLog  := ""    	// Variável utilizada em todo o programa para geracao de arquivo de log
	Private lSaveLog 	:= .T. 	// Indica se salva ou não o log (arquivo)

	Private lError   := .F.   // Indica se houve erro durante uma das etapas do processo de calculo
	Private oProcess := nil   // Variável que receberá a regua de processamento
	Private lSimulacao		  // Indica se é simulação ou não
	Private lConsNeg 		  // Recebe o parâmetro lConsNeg
	Private lDelDBF  		  // Indica se os arquivos temporários devem ser eliminados
	Private iTipoSim      	  // Recebe o parâmetro iTpSimul
	Private aTabFrete		  // Recebe os dados de tabela de frete para cálculo.
	Private cInfoLine := If(lReal,"1;","2;") // Linha que será adicionada no início do Log contendo com informações dos DC's
	Private aErroCalc := {} //Recebe o número do cálculo relacionado ao número do erro.
	Private lOrigLote
	Private lHideProcess
	Private lCalcServ
	Private nNumRegSTF // Numero de registros da tabela temporário TRBSTF
	Private cServTpImp
	Private lCalcDataBase := .T.
	Private lErrSelTab    := .F.
	
	/*************************************************************/
	/* VARIAVEIS QUE SERÃO UTILIZADAS DENTRO DO FONTE GFEXFBA.PRW*/
	/*************************************************************/
	Private aAgrFrt := {}
	Private idpGRU := 1 // posição do array de agrupamento cTRBAGRU
	Private idxGRU := 1 // Indice da array de agrupamento cTRBAGRU
	Private _aCmpGRU := {"NRAGRU",;	//Numero do Agrupador
						 "CDTRP" ,;	//Transportador
						 "CDTPVC",;	//Tipo de Veiculo
						 "CDCLFR",;	//Classificacao de Frete
						 "CDTPOP",;	//Tipo de Operacao
						 "DISTAN",;	//Distancia Percorrida
						 "NRCIDD",;	//Cidade Destino
						 "CEPD"  ,;	//CEP Destino
						 "ERRO"  }	//Parametro criado para verificação de erro no momento da montagem do cálculo do romaneio
	
	/*************************************************************/

	Private aDocCarg := {}
	Private aDocCar2
	Private idpDOC := 1 // posição do array de Documentos de carga cTRBDOC
	Private idxDOC := 1 // Indice da array de Documentos de carga cTRBDOC
	Private _aCmpDOC := {"EMISDC",; //Emitente do Documento
						 "SERDC" ,; //Serie do Documento
						 "NRDC"  ,; //Numero do Documento
						 "CDTPDC",; //Tipo do Documento
						 "CDREM" ,; //Remetente do Documento
						 "CDDEST",; //Destinatario do Documento
						 "ENTEND",; //Endereco de Entrega
						 "ENTBAI",; //Bairro de entrega
						 "ENTNRC",; //Cidade de Entrega
						 "ENTCEP",; //CEP de Entrega
						 "NRREG" ,; //Região de destino
						 "TPFRET",; //Tipo de Frete
						 "ICMSDC",; //ICMS?
						 "USO"   ,; //Finalidade da mercadoria
						 "CARREG",; //Número do carregamento
						 "NRAGRU",; //Numero do Agrupador
						 "QTUNIT" }  //Quantidade de Unitizadores

	/*************************************************************/

	Private aTRBSTF1 // Indice 1
	Private aTRBSTF2 // Indice 2
	Private aTRBSTF3 // Indice 3

	Private idpSTF := 1 // posição do array de Documentos de carga cTRBSTF
	Private idxSTF := 1 // Indice da array de Documentos de carga cTRBSTF
	Private _aCmpSTF := {"NRROM"  ,; //Numero do Romaneio
						 "DOCS"   ,; //Documentos de Carga
						 "CDTRP"  ,; //Codigo do Transportador (Base ou Vinculo)
						 "NRTAB"  ,; //Numero da Tabela (Base ou Vinculo)
						 "NRNEG"  ,; //Negociacao (Base ou Vinculo)
						 "NRCALC" ,; //Numero do Calculo
						 "CDCLFR" ,; //Classificacao de Frete
						 "CDTPOP" ,; //Tipo Operacao
						 "CDFXTV" ,; //Seq. Faixa
						 "CDTPVC" ,; //Tipo de Veiculo
						 "NRROTA" ,; //Rota
						 "DESROT" ,; //Descricao da Rota
						 "DTVALI" ,; //Data Vigencia Inicio
						 "DTVALF" ,; //Data Vigencia Fim
						 "VLFRT"  ,; //Valor Frete
						 "PRAZO"  ,; //Prazo Entrega
						 "TPTAB"  ,; //Tipo Tabela (1=Normal; 2=Vinculo)
						 "EMIVIN" ,; //Emitente Vinculo (Original)
						 "TABVIN" ,; //Tabela Vinculo (Original)
						 "NRTAB1" ,; //Não usado. Mantido por compatibilidade.
						 "ATRFAI" ,; //Atributo da Faixa
						 "QTKGM3" ,; //K3/M3 - Fator de Cubagem
						 "UNIFAI" ,; //Unidade da Faixa
						 "TPLOTA" ,; //Tipo Lotacao
						 "TPVCFX" ,; //Grava se foi selecionada uma faixa ou um tipo de veiculo, usado na Simulação do Calculo de frete
						 "DEMCID" ,; //Indica se rota eh demais cidades
						 "QTFAIXA",; //Quantidade usada para determinação da faixa, usada como quantidade para calculo quando a rota eh selecionada
						 "CONTPZ" ,; //Indica a forma de contagem do prazo, dias corridos, uteis ou horas
						 "QTCOTA" ,; //Cota Do tipo de Veículo, para validação
						 "VLALUG" ,; //Valor da locação do tipo Veículo, para validação
						 "FRQKM"  ,;  //Franquia em km, para validação
						 "VLKMEX" ,;  //Valor excedente da franquia, para validação
						 "ERRO"}

	/*************************************************************/

	Private aTRBSIM1 := {} // Indice 1
	Private aTRBSIM2 := {} // Indice 2

	Private idpSIM := 1 // posição do array de Documentos de carga cTRBSIM
	Private idxSIM := 1 // Indice da array de Documentos de carga cTRBSIM

	Private _aCmpSIM :={"NRROM"  ,; //Numero do Romaneio
						"DOCS"   ,;
						"CDTRP"  ,;
						"NRTAB"  ,;
						"NRNEG"  ,;
						"NRCALC" ,;
						"CDCLFR" ,;
						"CDTPOP" ,;
						"CDFXTV" ,;
						"CDTPVC" ,;
						"NRROTA" ,;
						"DESROT" ,;
						"DTVALI" ,;
						"DTVALF" ,;
						"VLFRT"  ,;
						"PRAZO"  ,;
						"TPTAB"  ,;
						"EMIVIN" ,;
						"TABVIN" ,;
						"NRTAB1" ,;
						"ATRFAI" ,;
						"QTKGM3" ,;
						"UNIFAI" ,;
						"TPLOTA" ,;
						"DEMCID" ,;
						"QTFAIXA",;
						"TPVCFX" ,;
						"SELEC"  ,;
						"VALROT" ,;
						"VALFAI" ,;
						"VALTPVC",;
						"VALDATA",;
						"ROTSEL" ,;
						"ERRO"}

	/*************************************************************/
	Private aTRBGRB1 := {} // Indice 1
	Private aTRBGRB3 := {} // Indice 3

	Private idpGRB := 1 // posição do array de Documentos de carga
	Private idxGRB := 1 // Indice da array de Documentos de carga

	Private _aCmpGRB :={"NRGRUP",;
						"EMISDC",;
						"SERDC" ,;
						"NRDC"  ,;
						"CDTPDC",;
						"CDREM" ,;
						"CDDEST",;
						"ENTEND",;
						"ENTBAI",;
						"ENTNRC",;
						"ENTCEP",;
						"NRREG" ,;
						"TPFRET",;
						"USO"   ,;
						"CARREG",;
						"NRAGRU",;
						"QTUNIT"}
	/*************************************************************/
	Private aTRBTCF1 := {} // Indice 1
	Private aTRBTCF2 := {} // Indice 2

	Private idpTCF := 1 // posição do array de Documentos de carga cTRBTCF
	Private idxTCF := 1 // Indice da array de Documentos de carga cTRBTCF

	Private _aCmpTCF := {"NRCALC",; //1
						 "CDCLFR",; //2
						 "CDTPOP",; //3
						 "SEQ"   ,; //4
						 "DTVIGE",; //5
						 "ITEM"  ,; //6
						 "CDTRP" ,; //7
						 "NRTAB" ,; //8
						 "NRNEG" ,; //9
						 "CDFXTV",; //10
						 "CDTPVC",; //11
						 "NRROTA",; //12
						 "QTCALC",; //13
						 "QTDE"  ,; //14
						 "PESOR" ,; //15
						 "PESCUB",; //16
						 "QTDALT",; //17
						 "VALOR" ,; //18
						 "VOLUME",; //19
						 "NRGRUP",; //20
						 "CDEMIT",; //21
						 "PEDROM",; //22
						 "PESPED",; //23
						 "PRAZO" ,;  //24
						 "DELETE"}

	/*************************************************************/
	Private aTRBUNC1 := {} // Indice 1
	Private aTRBUNC2 := {} // Indice 2
	Private aTRBUNC3 := {} // Indice 3
  Private aTRBUNC4 := {} // Indice 4

	Private idpUNC := 1 // posição do array cTRBUNC
	Private idxUNC := 1 // Indice  da array cTRBUNC
	Private _aCmpUNC := {"NRCALC",; // 1
						 "TIPO"  ,; // 2
						 "FINALI",; // 3
						 "DTPREN",; // 4
						 "HRPREN",; // 5
						 "TPTRIB",; // 6
						 "BASICM",; // 7
						 "PCICMS",; // 8
						 "VLICMS",; // 9
						 "ICMRET",; // 10
						 "BASISS",; // 11
						 "PCISS" ,; // 12
						 "VLISS" ,; // 13
						 "BAPICO",; // 14
						 "VLPIS" ,; // 15
						 "VLCOFI",; // 16
						 "PCREIC",; // 17
						 "VALTAB",; // 18
						 "NRAGRU",; // 19
						 "IDFRVI",; // 20
						 "SEQTRE",; // 21
						 "CALBAS",; // 22
						 "ADICIS",; // 23
						 "CHVGWU",; // 24
						 "DELETE",; // 25
             "NRLCENT"} // 26 

	/*************************************************************/
	Private aTRBTRE1 := {} // Indice 1
	Private aTRBTRE2 := {} // Indice 2
	Private aTRBTRE3 := {} // Indice 3
	Private aTRBTRE4 := {} // Indice 4

	Private idpTRE := 1 // posição do array cTRBTRE
	Private idxTRE := 1 // Indice  da array cTRBTRE
	Private _aCmpTRE := {"EMISDC",; // 1
						 "SERDC" ,; // 2
						 "NRDC"  ,; // 3
						 "CDTPDC",; // 4
						 "SEQ"   ,; // 5
						 "CDTRP" ,; // 6
						 "NRCIDD",; // 7
						 "CDTPVC",; // 8
						 "PAGAR" ,; // 9
						 "ORIGEM",; // 10
						 "DESTIN",; // 11
						 "NRGRUP",; // 12
						 "NRCALC",; // 13
						 "DELETE"}  // 14
	/*************************************************************/

	Private aTRBITE1 := {} // Indice 1
	Private aTRBITE2 := {} // Indice 2

	Private idpITE := 1 // posição do array cTRBITE
	Private idxITE := 1 // Indice  da array cTRBITE
	Private _aCmpITE := {"EMISDC",; // 1
						 "SERDC" ,; // 2
						 "NRDC"	,; // 3
						 "CDTPDC",; // 4
						 "ITEM"  ,; // 5
						 "CDCLFR",; // 6
						 "TPITEM",; // 7
						 "QTDE"  ,; // 8
						 "PESOR" ,; // 9
						 "PESOC" ,; // 10
						 "QTDALT",; // 11
						 "VALOR" ,; // 12
						 "VOLUME",; // 13
						 "TRIBP" ,; // 14
						 "NRGRUP"} // 15
	/*************************************************************/

	Private aTRBCCF1 := {} // Indice 1
	Private aTRBCCF2 := {} // Indice 2
	Private aTRBCCF3 := {} // Indice 3

	Private idpCCF := 1 // posição do array cTRBCCF
	Private idxCCF := 1 // Indice  da array cTRBCCF
	Private _aCmpCCF := {	"NRCALC",; // 1
							"CDCLFR",; // 2
							"CDTPOP",; // 3
							"SEQ"   ,; // 4
							"CDCOMP",; // 5
							"CATVAL",; // 6
							"QTDE"  ,; // 7
							"VALOR" ,; // 8
							"TOTFRE",; // 9
							"BASIMP",; // 10
							"BAPICO",; // 11
							"FREMIN",; // 12
							"IDMIN" ,; // 13
							"VLFRMI",; // 14
							"DELETE",; // 15
              "NRLCENT"} // 16
	/*************************************************************/
	Private aTRBPED := {} // Indice 2

	Private idpPED := 1 // posição do array cTRBPED
	Private idxPED := 1 // Indice  da array cTRBPED
	Private _aCmpPED := {	"NRCALC" ,; // 1
							"CDCLFR" ,; // 2
							"CDTPOP" ,; // 3
							"CDTRP"  ,; // 4
							"NRTAB"  ,; // 5
							"NRNEG"  ,; // 6
							"TPLOTA" ,; // 7
							"CDFXTV" ,; // 8
							"CDTPVC" ,; // 9
							"NRROTA" ,; // 10
							"ATRFAI" ,; // 11
							"UNIFAI" ,; // 12
							"UNICAL" ,; // 13
							"QTDE"   ,; // 14
							"PESOR"  ,; // 15
							"PESCUB" ,; // 16
							"QTDALT" ,; // 17
							"VALOR"  ,; // 18
							"VOLUME" ,; // 19
							"VLPED"  ,; // 20
							"QTCALC" ,; // 21
							"CDCOMP"}   // 22
	/*************************************************************/
	Private aTRBENT1 := {} // Indice 1
	Private aTRBENT2 := {} // Indice 2
	Private aTRBENT3 := {} // Indice 3
	
	Private idpENT := 1 // posição do array cTRBTRE
	Private idxENT := 1 // Indice  da array cTRBTRE
	Private _aCmpENT := {"NRLCENT",; // Local Entrega
				"CDTRP" ,; // Transportador
				"SEQTRE",; // Sequencia do Trecho
				"ORIGEM",; // Cidade de Origem
				"DESTIN",; // Cidade de Destino
				"CDREM" ,; // Remetente
				"CDDEST",;// Destinatário
				"ENTNRC",; //Cidade de Entrega
				"ENTEND",; //Endereco de Entrega
				"ENTBAI",; //Bairro de entrega
				"CDCOMP",; // Componente
				"CDCLFR",; // Classificacao de Frete
				"CDTPOP",; // Tipo de Operacao
				"QTDCOMP",;	// Quantidade de Componentes Entrega compartilhado.
				"QTDENTR"}	// Quantidade de UNIDADES Entrega compartilhado.
	/*************************************************************/
	/*************************************************************/


	/*************************************************************/
	/* VARIAVEIS QUE SERÃO UTILIZADAS DENTRO DO FONTE GFEXFBA.PRW*/
	/*************************************************************/
	/*aqui*/
	Private lNovoMod := SuperGetMv("MV_GFEBRF",.F.,"0") == "1"
	Private lTabTemp := .F.
	/*aqui*/

	Default aAgrFrt1  := {}
	Default aTblFrt  := {}
	Default lReal    := .T.
	Default iLogProc := 1	// Somente erros
	Default nTabProv := 0
	Default lParCons := .F.
	Default iTpSimul := 0	// Simulação geral (todas as opções)
	Default lCalcLote:= .F.
	Default lHideProgress := .F.
	Default lLog		:= .T.
	Default lServ		:= .F.
	Default pServTpImp	:= "1"
	Default pCalcDataBase := .T.

	If ValType(nTabProv) != "N"
		nTabProv := 0
	EndIf

	// Transfere os parâmetros recebidos para as variáveis "private"
	aAgrFrt 		:= aAgrFrt1
	aDocCarg		:= aDocCarg1
	lSimulacao 		:= !lReal
	lDelDBF    		:= lReal
	lConsNeg   		:= lParCons
	iTipoSim   		:= iTpSimul
	aTabelaFrt 		:= aTblFrt
	lOrigLote  		:= lCalcLote
	lHideProcess	:= lHideProgress
	lSaveLog		:= lLog
	lCalcServ      	:= lServ
	cServTpImp		:= pServTpImp
	lCalcDataBase	:= pCalcDataBase

	/**/
	//lNovoMod := MSGYESNO( "Utilizar Nova função de busca de tabela de frete?", "Melhorado" )
	//lSaveLog := MSGYESNO( "Salvar LOG????", "Melhorado" )
	//lTabTemp := MSGYESNO( "Quer trabalhar com tabelas temporaria????", "Melhorado" )
	/**/
	/* */
	//lNovoMod := .T. //MSGYESNO( "Utilizar Nova função de busca de tabela de frete?", "Melhorado" )
	//lSaveLog := .F. //MSGYESNO( "Salvar LOG????", "Melhorado" )
	lTabTemp := !lNovoMod 
	/* */

	If !Empty(aAgrFrt[1][1])
		cAgrFrt := AllTrim(aAgrFrt[1][1])
	EndIf

	cArqLog  := NewLogFile(cAgrFrt)
	
	if lSaveLog
		GFETrace(GFETraceCfg(), "[Calculo de Frete] Inicio [" + GFENOW(,, " ",,,.F.) + "]")
		GFETrace(GFETraceCfg(), "[Calculo de Frete] Otimização de performance (Novo Modo): " + cValToChar(lNovoMod))
		GFETrace(GFETraceCfg(), "[Calculo de Frete] Armazenamento em Array: " + cValToChar(!lTabTemp))
		GFETrace(GFETraceCfg(), "[Calculo de Frete] Gravar Log: " + cValToChar(lSaveLog))
	EndIF
	
	AddToLog(STR0001 + DTOC(DATE()) + STR0002 + TIME() + CRLF + CRLF) //"LOG DE CALCULO DE FRETE - Iniciado em "###", as "
	AddToLog(STR0003 + IF(lReal,STR0004,STR0005) + CRLF) //"Gravar cálculos ou apenas simular? "###"GRAVAR"###"SIMULAR"
	AddToLog(IIF(lNovoMod,'TABELA TEMPORARIA: NAO / ARRAY: SIM','TABELA TEMPORARIA: SIM / ARRAY: NAO') + CRLF)
	If !lReal
		AddToLog(STR0499 + IF(iTpSimul==0,STR0500,STR0501) + CRLF) //"Tipo de Simulação: "###"TODAS OPÇÔES"###"OPÇÂO ÚNICA"
	EndIf

	Do Case
		Case iLogProc == 0 // Não mostrar Log em tela
		AddToLog(STR0006 + STR0502 + CRLF) //"Log do processo: " //"NÃO MOSTRAR LOG EM TELA"
		Case iLogProc == 1 // Mostrar Sempre
		AddToLog(STR0006 + STR0007 + CRLF) //"Log do processo: "###"MOSTRAR SEMPRE"
		Case iLogProc == 2 // Somente quando ocorrer Erro
		AddToLog(STR0006 + STR0008 + CRLF) //"Log do processo: "###"SOMENTE QUANDO ERRO"
	EndCase

	AddToLog(STR0009 + IF(nTabProv != 0,STR0010,STR0011) + CRLF) //"Calculando provisão? "###"SIM"###"NÂO"

	If aTabelaFrt != NIL .AND. len(aTabelaFrt) > 0
		AddToLog(STR0503 + aTabelaFrt[1] + STR0067 + aTabelaFrt[2] + CRLF) //"Tabela de frete informada: Transp. "###"; Tabela "
	EndIf

	AddToLog(CRLF)

	// Validação dos parâmetros de provisao
	If nTabProv == 1
		cMV_EMIPRO := GetMv("MV_EMIPRO")
		cMV_TABPRO := GetMv("MV_TABPRO")
		cMV_NEGPRO := GetMv("MV_NEGPRO")
		If (ValType(cMV_EMIPRO) == "L" .AND. !cMv_EMIPRO) .OR. (ValType(cMV_EMIPRO) == "C" .AND. AllTrim(cMV_EMIPRO) == "")
			AddToLog(STR0012 + CRLF ) //"ERRO!!! Parâmetro MV_EMIPRO não foi definido ou não possui valor!!!"
			AddErroCalc("GEN", 1)
			lError := .T.
		EndIf
		If (ValType(cMV_TABPRO) == "L" .AND. !cMv_TABPRO) .OR. (ValType(cMV_TABPRO) == "C" .AND. AllTrim(cMV_TABPRO) == "")
			AddToLog(STR0013 + CRLF ) //"ERRO!!! Parâmetro MV_TABPRO não foi definido ou não possui valor!!!"
			AddErroCalc("GEN", 2)
			lError := .T.
		EndIf
		If (ValType(cMV_NEGPRO) == "L" .AND. !cMv_NEGPRO) .OR. (ValType(cMV_NEGPRO) == "C" .AND. AllTrim(cMV_NEGPRO) == "")
			AddToLog(STR0014 + CRLF ) //"ERRO!!! Parâmetro MV_NEGPRO não foi definido ou não possui valor!!!"
			AddErroCalc("GEN", 3)
			lError := .T.
		EndIf
		If lError	// Quando ocorrer erro aqui, as tabelas temporárias não serão criadas, logo não será necessário apagá-las
			AddToLog(STR0015 + CRLF ) //"Não é possível continuar o cálculo de provisão sem informar o(s) parâmetro(s) acima!"
			lDelDBF := .F.
		EndIf
	EndIf
	
	cNrRomLock := Alltrim(aAgrFrt[1][1])
	
	/*Chamado TUGIDW - Controle por semáforo*/
	If !lSimulacao
		lLockFunb := LockByName("GFEA050" + cNrRomLock ,.T.,.T.)
	EndIf
	
	//************************************
	//  CRIACAO DAS TABELAS TEMPORARIAS
	//************************************
	If !lError

		// Ponto de entrada para permitir a emissão de mensagem na geração
		// automática de romaneio a partir criação de embarque no ERP
		If ExistBlock("GFEXFB06")
			lRet := ExecBlock("GFEXFB06",.F.,.F.,{aAgrFrt[1][2], aAgrFrt[1][5]})
		EndIf

		IF lTabTemp
			cTRBAGRU:= GFECriaTab(GetStrAgr())	//DEFINIR AGRUPADORES DE CARGA
			cTRBDOC	:= GFECriaTab(GetStrDoc()) 	//DOCUMENTOS DE CARGA
			cTRBTCF	:= GFECriaTab(GetStrTCF()) 	//TABELA DO CALCULO DE FRETE
			cTRBUNC	:= GFECriaTab(GetStrUNC())  //UNIDADES DE CALCULO
			cTRBTRE	:= GFECriaTab(GetStrTRE())	//TRECHOS DA CARGA
			cTRBITE	:= GFECriaTab(GetStrITE())	//ITENS DA CARGA
			cTRBCCF	:= GFECriaTab(GetStrCCF()) //COMPONENTE DO CALCULO DE FRETE
			cTRBENT := GFECriaTab(GetStrENT())
		Else
			cTRBAGRU := ''
			cTRBDOC  := ''
			cTRBTCF  := ''
			cTRBUNC  := ''
			cTRBTRE  := ''
			cTRBITE  := ''
			cTRBCCF  := ''
			cTRBENT  := ''
			for nX:= 1 to Len(aDocCarg)
				aDocCarg[nX,01] := PADR(ALLTRIM(aDocCarg[nX,01]),TamSX3("GU3_CDEMIT")[1])
				aDocCarg[nX,02] := PADR(ALLTRIM(aDocCarg[nX,02]),TamSX3("GW1_SERDC")[1]) 
				aDocCarg[nX,03] := PADR(ALLTRIM(aDocCarg[nX,03]),16)
				aDocCarg[nX,04] := PADR(ALLTRIM(aDocCarg[nX,04]),05)
				aDocCarg[nX,05] := PADR(ALLTRIM(aDocCarg[nX,05]),TamSX3("GU3_CDEMIT")[1])
				aDocCarg[nX,06] := PADR(ALLTRIM(aDocCarg[nX,06]),TamSX3("GU3_CDEMIT")[1])
				aDocCarg[nX,07] := PADR(ALLTRIM(aDocCarg[nX,07]),50)
				aDocCarg[nX,08] := PADR(ALLTRIM(aDocCarg[nX,08]),50)
				aDocCarg[nX,09] := PADR(ALLTRIM(aDocCarg[nX,09]),50)
				aDocCarg[nX,10] := PADR(ALLTRIM(aDocCarg[nX,10]),08)
				aDocCarg[nX,11] := PADR(ALLTRIM(aDocCarg[nX,11]),06)
				aDocCarg[nX,12] := PADR(ALLTRIM(aDocCarg[nX,12]),01)
				aDocCarg[nX,13] := PADR(ALLTRIM(aDocCarg[nX,13]),01)
				aDocCarg[nX,14] := PADR(ALLTRIM(aDocCarg[nX,14]),01)
				aDocCarg[nX,15] := PADR(ALLTRIM(aDocCarg[nX,15]),12)
				aDocCarg[nX,16] := PADR(ALLTRIM(aDocCarg[nX,16]),10)
			next

		EndIf
		
		/*Chamado TUGIDW - Controle por semáforo*/
		/*If !LockByName("GFEA050" + aAgrFrt[1][1] ,.T.,.T.) */
		If !lLockFunb .And. !lSimulacao
		   AddToLog("O Documento " + cNrRomLock + " está sendo calculado por outro usuário. Tente mais tarde." + CRLF) 
	       //Help( ,, 'HELP',, "O Documento " + aAgrFrt[1][1] + " está sendo calculado por outro usuário. Tente mais tarde.", 1, 0)
	       lError := .T.
	       aAdd(aErroCalc, {'GEN', 26, cNrRomLock, {'','',''}, .F.})
	       aAdd(aRet, !lError)	// [1] Cálculo Ok/ Cálculo com Erro
	       aAdd(aRet, cArqLog) // [2] Arquivo de log
	       aAdd(aRet, aErroCalc) // [3] Array com os erros dos Cálculos.
	       aAdd(aRet, {'',''})
	       aAdd(aRet, '')
	       aAdd(aRet, '')
	       aAdd(aRet, .F.)
	    EndIf

		If !lError
			If IsBlind() .OR. lHideProcess
				RunProc(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, nTabProv)
			Else
				oProcess := MsNewProcess():New({|| RunProc(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, nTabProv)}, "Calculando frete", "Iniciando processo...")
				oProcess:Activate()
			EndIf
			
		EndIf
		
	EndIf	// !lError

	AddToLog(CRLF + "*** " + STR0565 + DTOC(DATE()) + STR0002 + TIME() + CRLF ) //"Cálculo de frete finalizado em " 

	If lSaveLog
		GFETrace(GFETraceCfg(), "[Calculo de Frete] Fim [" + GFENOW(,, " ",,,.F.)+ "]")
	EndIf

	SaveLog()

	// Início Ponto de Entrada - Usina Fortaleza
	If ExistBlock("GFEXFB07")
		ExecBlock("GFEXFB07",.f.,.f.,{lError})
	EndIf
	// Fim Ponto de Entrada - Usina Fortaleza

	If iLogProc >= 1
		ShowErrLog(cArqLog)
	EndIf
	
	If lLockFunb .And. !lSimulacao
		UnlockByName("GFEA050" + cNrRomLock ,.T.,.T.)
	EndIf

	If (Type("cTRBAGRU") == "C" .And. !Empty(cTRBAGRU)) .OR. lTabTemp
		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt)    //dbSelectArea(cTRBAGRU)
		GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //dbGoTop()
		While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //Eof()
			If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO") == "1" //(cTRBAGRU)->ERRO == "1"
				AADD(aErroDoc,GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) //(cTRBAGRU)->NRAGRU)
			EndIf
			GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
		EndDo
	EndIf

	/* Adiciona valores no vetor aRet para o retorno da função*/
	aAdd(aRet, !lError)	// [1] Cálculo Ok/ Cálculo com Erro
	aAdd(aRet, cArqLog) // [2] Arquivo de log
	aAdd(aRet, aErroCalc) // [3] Array com os erros dos Cálculos.
	aAdd(aRet, aErroDoc)

	//***********************************
	//*EXCLUSAO DAS TABELAS TEMPORARIAS *
	//***********************************
	If (lDelDBF .Or. !lSimulacao /*lSaveLog*/ ) .And. Type("cTRBAGRU") == "C" .And. !Empty(cTRBAGRU) // Verificar se as tabelas foram criadas
		IF lTabTemp
			GFEDelTab(cTRBDOC)
			GFEDelTab(cTRBAGRU)
			GFEDelTab(cTRBTCF)
			GFEDelTab(cTRBUNC)
			GFEDelTab(cTRBTRE)
			GFEDelTab(cTRBITE)
			GFEDelTab(cTRBCCF)
			GFEDelTab(cTRBENT)
		EndIf
		IIF(aTRBGRB3==NIL,,aSize(aTRBGRB3,0))
		IIF(aTRBTCF1==NIL,,aSize(aTRBTCF1,0))
		IIF(aTRBUNC1==NIL,,aSize(aTRBUNC1,0))
		IIF(aTRBTRE1==NIL,,aSize(aTRBTRE1,0))
		IIF(aTRBCCF3==NIL,,aSize(aTRBCCF3,0))
		aTRBGRB3 := Nil
		aTRBTCF1 := Nil
		aTRBUNC1 := Nil
		aTRBTRE1 := Nil
		aTRBCCF3 := Nil
	Else
		aAdd(aRet, aTRBGRB3)	// Array para ser utilizado para listar a simulações
		aAdd(aRet, aTRBTCF1)
		aAdd(aRet, lTabTemp)
		aAdd(aRet, aTRBUNC1)
		aAdd(aRet, aTRBTRE1)
		aAdd(aRet, aTRBCCF3)
		aAdd(aRet, aTRBSIM1)
		IF lTabTemp // nas simulaçoes esta tabela não é utilizada
			GFEDelTab(cTRBENT)
		EndIf
	EndIf

	Iif(aDocCar2==NIL,,aSize(aDocCar2, 0 ) )
	aSize(_aCmpDOC, 0 ) 
	aSize(_aCmpGRU, 0 )
	aSize(_aCmpSIM, 0 )
	aSize(_aCmpGRB, 0 )
	aSize(_aCmpTCF, 0 )
	aSize(_aCmpUNC, 0 )
	aSize(_aCmpTRE, 0 )
	aSize(_aCmpITE, 0 )
	aSize(_aCmpSTF, 0 )
	aSize(_aCmpCCF, 0 )
	IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
	IIF(aTRBSTF2==NIL,,aSize(aTRBSTF2,0))
	IIF(aTRBSTF3==NIL,,aSize(aTRBSTF3,0))
	IIF(aTRBGRB1==NIL,,aSize(aTRBGRB1,0))
	IIF(aTRBTCF2==NIL,,aSize(aTRBTCF2,0))
	IIF(aTRBUNC2==NIL,,aSize(aTRBUNC2,0))
	IIF(aTRBUNC3==NIL,,aSize(aTRBUNC3,0))
	IIF(aTRBTRE2==NIL,,aSize(aTRBTRE2,0))
	IIF(aTRBTRE3==NIL,,aSize(aTRBTRE3,0))
	IIF(aTRBTRE4==NIL,,aSize(aTRBTRE4,0))
	IIF(aTRBITE2==NIL,,aSize(aTRBITE2,0))
	IIF(aTRBCCF1==NIL,,aSize(aTRBCCF1,0))
	IIF(aTRBCCF2==NIL,,aSize(aTRBCCF2,0))
	IIF(aTRBENT1==NIL,,aSize(aTRBENT1,0))
	IIF(aTRBENT2==NIL,,aSize(aTRBENT2,0))
	IIF(aTRBENT3==NIL,,aSize(aTRBENT3,0))
	aDocCar2 := Nil
	_aCmpDOC := Nil
	_aCmpGRU := Nil
	_aCmpSIM := Nil
	_aCmpGRB := Nil
	_aCmpUNC := Nil
	_aCmpTRE := Nil
	_aCmpITE := Nil
	_aCmpCCF := Nil
	_aCmpSTF := Nil
	_aCmpTCF := Nil
	aTRBSTF1 := Nil
	aTRBSTF2 := Nil
	aTRBSTF3 := Nil
	aTRBGRB1 := Nil
	aTRBTCF2 := Nil
	aTRBUNC2 := Nil
	aTRBUNC3 := Nil
	aTRBUNC4 := Nil
	aTRBTRE2 := Nil
	aTRBTRE3 := Nil
	aTRBTRE4 := Nil
	aTRBITE2 := Nil
	aTRBCCF1 := Nil
	aTRBCCF2 := Nil
	aTRBENT1 := Nil
	aTRBENT2 := Nil
	aTRBENT3 := Nil
Return aRet // FIM GFEClcFrt()

/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrAgr()

	Local aDBFAgr := {{"NRAGRU","C",10 ,0},; //Numero do Agrupador
	{"CDTRP" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Transportador
	{"CDTPVC","C",10 ,0},; //Tipo de Veiculo
	{"CDCLFR","C",04 ,0},; //Classificacao de Frete
	{"CDTPOP","C",10 ,0},; //Tipo de Operacao
	{"DISTAN","N",TamSX3("GWN_DISTAN")[1] ,TamSX3("GWN_DISTAN")[2]},; //Distancia Percorrida
	{"NRCIDD","C",TamSx3("GWN_NRCIDD")[1] ,0},; //Cidade Destino
	{"CEPD"  ,"C",08 ,0},;  //CEP Destino
	{"ERRO"  ,"C",1,0}}//Parametro criado para verificação de erro no momento da montagem do cálculo do romaneio

	Local aIndexes := {"NRAGRU"}
	// array ok

Return {aDBFAgr,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrDoc()

	Local aDBFDoc := {{"EMISDC","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente do Documento
	{"SERDC" ,"C",TamSX3("GW1_SERDC")[1] ,0},; //Serie do Documento
	{"NRDC"  ,"C",16 ,0},; //Numero do Documento
	{"CDTPDC","C",05 ,0},; //Tipo do Documento
	{"CDREM" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Remetente do Documento
	{"CDDEST","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Destinatario do Documento
	{"ENTEND","C",50 ,0},; //Endereco de Entrega
	{"ENTBAI","C",50 ,0},; //Bairro de entrega
	{"ENTNRC","C",50 ,0},; //Cidade de Entrega
	{"ENTCEP","C",08 ,0},; //CEP de Entrega
	{"NRREG" ,"C",06 ,0},; //Região de destino
	{"TPFRET","C",01 ,0},; //Tipo de Frete
	{"ICMSDC","C",01 ,0},; //ICMS?
	{"USO"   ,"C",01 ,0},; //Finalidade da mercadoria
	{"CARREG","C",12 ,0},; //Número do carregamento
	{"NRAGRU","C",10 ,0},; //Numero do Agrupador
	{"QTUNIT","N",TamSX3("GW8_QTDE")[1],TamSX3("GW8_QTDE")[2]}}  //Quantidade de Unitizadores

	Local aIndexes := {"NRAGRU","CDTPDC+EMISDC+SERDC+NRDC"}
	// array ok

Return {aDBFDoc,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrGrup()

	Local aDBFGru := {{"NRGRUP","C",06 ,0},; //Numero do grupo subdividido
	{"EMISDC","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente do Documento
	{"SERDC" ,"C",TamSX3("GW1_SERDC")[1] ,0},; //Serie do Documento
	{"NRDC"  ,"C",16 ,0},; //Numero do Documento
	{"CDTPDC","C",05 ,0},; //Tipo do Documento
	{"CDREM" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Remetente do Documento
	{"CDDEST","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Destinatario do Documento
	{"ENTEND","C",50 ,0},; //Endereco de Entrega
	{"ENTBAI","C",50 ,0},; //Bairro de entrega
	{"ENTNRC","C",50 ,0},; //Cidade de Entrega
	{"ENTCEP","C",08 ,0},; //CEP de Entrega
	{"NRREG" ,"C",06 ,0},; //Região de destino
	{"TPFRET","C",01 ,0},; //Tipo de Frete
	{"USO"   ,"C",01 ,0},; //Finalidade da mercadoria
	{"CARREG","C",12 ,0},; //Número do carregamento
	{"NRAGRU","C",10 ,0},; //Numero do Agrupador
	{"QTUNIT","N",TamSX3("GW8_QTDE")[1],TamSX3("GW8_QTDE")[2]}}  //Quantidade de Unitizadores

	Local aIndexes := { "NRAGRU+CDREM+CDDEST+CDTPDC+TPFRET+NRREG+USO+CARREG+ENTNRC+ENTBAI+ENTEND",;
						"CDTPDC+EMISDC+SERDC+NRDC",;
						"NRGRUP",;
						"NRAGRU+CDREM+CDDEST+ENTNRC+ENTBAI+ENTEND"}

Return {aDBFGru,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrUNC()

Local aDBFUnc := {{"NRCALC", "C", 06, 0},; //Numero da Unidade de Calculo
				  				{"NRLCENT","C",06 ,0},; // Local Entrega
                  {"TIPO"  , "C", 01, 0},; //Tipo (1=Normal, 6=Redespacho)
                  {"FINALI", "C", 01, 0},; //Finalidade (1=CTRC, 2=NFS, 3=Contrato)
                  {"DTPREN", "D", 08, 0},; //Data Previsão de Entrega
                  {"HRPREN", "C", 05, 0},; //Hora Previsao de Entrega
                  {"TPTRIB", "C", 01, 0},;
                  {"BASICM", "N", TamSX3("GWF_BASICM")[1], TamSX3("GWF_BASICM")[2]},;
                  {"PCICMS", "N", TamSX3("GWF_PCICMS")[1], TamSX3("GWF_PCICMS")[2]},;
                  {"VLICMS", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
                  {"ICMRET", "N", TamSX3("GWF_ICMRET")[1], TamSX3("GWF_ICMRET")[2]},; // Valor de ICMS retido, quando tributacao presumida
                  {"BASISS", "N", TamSX3("GWF_BASISS")[1], TamSX3("GWF_BASISS")[2]},;
                  {"PCISS" , "N", TamSX3("GWF_PCISS" )[1], TamSX3("GWF_PCISS" )[2]},;
                  {"VLISS" , "N", TamSX3("GWF_VLISS" )[1], TamSX3("GWF_VLISS" )[2]},;
                  {"BAPICO", "N", TamSX3("GWF_BAPICO")[1], TamSX3("GWF_BAPICO")[2]},;
                  {"VLPIS" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWF_VLPIS" )[2]},;
                  {"VLCOFI", "N", TamSX3("GWF_VLCOFI")[1], TamSX3("GWF_VLCOFI")[2]},;
                  {"PCREIC", "N", TamSX3("GWF_PCREIC")[1], TamSX3("GWF_PCREIC")[2]},; // Percentual de redução de ICMS
                  {"VALTAB", "L", 01, 0},; // Tabela esta valida
                  {"NRAGRU", "C", 10, 0},; // Numero do agrupador
                  {"IDFRVI", "C", 01, 0},; // Indica se o calculo foi gerado por frete viagem
                  {"SEQTRE", "C", 02, 0},; // Trecho ao qual o calculo está relacionado
                  {"CALBAS", "C", 06, 0},; // Calculo base (usado na simulacao)
                  {"ADICIS", "C", 01, 0},;
                  {"CHVGWU", "C", 160, 0}}	// Chave da tabela de Trechos (GWU)

Local aIndexes := {"NRCALC","NRAGRU+NRCALC","NRAGRU+SEQTRE+NRCALC","NRLCENT"}

Return {aDBFUnc,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrTCF()

	Local aDBFTCF := {{"NRCALC","C",06 ,0},; //Numero do Calculo
	{"CDCLFR","C",04 ,0},; //Classificacao de Frete
	{"CDTPOP","C",10 ,0},; //Tipo de Operacao
	{"SEQ"   ,"C",04 ,0},; //Sequencia
	{"DTVIGE","D",08 ,0},; //Data de Vigencia
	{"ITEM"  ,"C",16 ,0},; //Item
	{"CDTRP" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Transportador do agrupamento
	{"NRTAB" ,"C",06 ,0},; //Numero da Tabela
	{"NRNEG" ,"C",06 ,0},; //Numero da Negociacao
	{"CDFXTV","C",04 ,0},; //Seq. Faixa
	{"CDTPVC","C",10 ,0},; //Tipo de Veiculo
	{"NRROTA","C",04 ,0},; //Rota
	{"QTCALC","N",TamSX3("GW8_QTDE"  )[1], TamSX3("GW8_QTDE"  )[2]},; //Quantidade para calculo
	{"QTDE"  ,"N",TamSX3("GW8_QTDE"  )[1], TamSX3("GW8_QTDE"  )[2]},; //Quantidade do Item
	{"PESOR" ,"N",TamSX3("GW8_PESOR" )[1], TamSX3("GW8_PESOR" )[2]},; //Peso do Item
	{"PESCUB","N",TamSX3("GW8_PESOC" )[1], TamSX3("GW8_PESOC" )[2]},; //Peso Cubado
	{"QTDALT","N",TamSX3("GW8_QTDALT")[1], TamSX3("GW8_QTDALT")[2]},; //Quantidade/Peso Alternativo
	{"VALOR" ,"N",TamSX3("GW8_VALOR" )[1], TamSX3("GW8_VALOR" )[2]},; //Valor do Item
	{"VOLUME","N",TamSX3("GW8_VOLUME")[1], TamSX3("GW8_VOLUME")[2]},; //Volume ocupado (m3)
	{"NRGRUP","C",06 ,0},; //Numero do grupo subdividido
	{"CDEMIT","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente para calculo dos componentes especificos
	{"PEDROM","C",01 ,0},; //Indica a forma de aplicacao do pedagio
	{"PESPED","C",01 ,0},; //Indica o peso que será usado para calculo do pedagio, quando a aplicacao for por romaneio
	{"PRAZO" ,"N",06 ,0},;  //Prazo para entrega em horas
	{"DELETE","C",01 ,0}} // REGISTRO DELETADO

	Local aIndexes := {"NRCALC+CDCLFR+CDTPOP+SEQ","NRGRUP"}

Return {aDBFTcf,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrTRE()

	Local aDBFTre := {{"EMISDC","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente do Documento
	{"SERDC" ,"C",TamSX3("GW1_SERDC")[1] ,0},; //Serie do Documento
	{"NRDC"  ,"C",16 ,0},; //Numero do Documento
	{"CDTPDC","C",05 ,0},; //Tipo do Documento
	{"SEQ"   ,"C",02 ,0},; //Sequencia do Trecho
	{"CDTRP" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Transportador do Trecho
	{"NRCIDD","C",TamSx3("GWU_NRCIDD")[1] ,0},; //Cidade Destino
	{"CDTPVC","C",10 ,0},; //Tipo de Veiculo do Trecho
	{"PAGAR" ,"C",01 ,0},; //Trecho pago?
	{"ORIGEM","C",TamSx3("GU3_NRCID")[1] ,0},; //Origem [Campo interno] - #interno
	{"DESTIN","C",TamSx3("GU3_NRCID")[1] ,0},; //Destino [Campo interno] - #interno
	{"NRGRUP","C",06 ,0},; //Numero do grupo subdividido  - #interno
	{"NRCALC","C",06 ,0}}  //Numero da Unidade de Calculo  - #interno

	Local aIndexes := {"NRCALC","CDTPDC+EMISDC+SERDC+NRDC+SEQ","NRGRUP+SEQ+ORIGEM+DESTIN","NRGRUP+NRDC+SEQ+ORIGEM+DESTIN"}

Return {aDBFTre,aIndexes}

/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrITE()

	Local aDBFIte := {{"EMISDC","C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente do Documento
	{"SERDC" ,"C",TamSX3("GW1_SERDC")[1] ,0},; //Serie do Documento
	{"NRDC"	 ,"C",16 ,0},; //Numero do Documento
	{"CDTPDC","C",05 ,0},; //Tipo do Documento
	{"ITEM"  ,"C",16 ,0},; //Item
	{"CDCLFR","C",04 ,0},; //Classificacao de Frete
	{"TPITEM","C",04 ,0},; //Tipo de Item
	{"QTDE"  ,"N",13 ,5},; //Quantidade do Item
	{"PESOR" ,"N",TamSX3("GW8_PESOR" )[1], TamSX3("GW8_PESOR" )[2]},; //Peso do Item
	{"PESOC" ,"N",TamSX3("GW8_PESOC" )[1], TamSX3("GW8_PESOC" )[2]},; //Peso Cubado
	{"QTDALT","N",TamSX3("GW8_QTDALT")[1], TamSX3("GW8_QTDALT")[2]},; //Quantidade/Peso Alternativo
	{"VALOR" ,"N",TamSX3("GW8_VALOR" )[1], TamSX3("GW8_VALOR" )[2]},; //Valor do Item
	{"VOLUME","N",TamSX3("GW8_VOLUME")[1], TamSX3("GW8_VOLUME")[2]},; //Volume ocupado (m3)
	{"TRIBP" ,"C",01 ,0},; // Frete tributado PIS/COFINS
	{"NRGRUP","C",06 ,0}}  //Numero do grupo subdividido - #interno

	Local aIndexes := {"CDTPDC+EMISDC+SERDC+NRDC+ITEM","NRGRUP+CDCLFR+ITEM"}

Return {aDBFIte,aIndexes}


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrCCF()

	Local aDBFCCF := {{"NRCALC","C",06 ,0},; // Emitente do Documento
  {"NRLCENT","C",06 ,0},; // Local Entrega, quanto componente for entrega
	{"CDCLFR","C",04 ,0},; // Classificacao de Frete
	{"CDTPOP","C",10 ,0},; // Tipo de Operacao
	{"SEQ"   ,"C",04 ,0},; // Seq
	{"CDCOMP","C",20 ,0},; // Componente
	{"CATVAL","C",01 ,0},; // Categoria
	{"QTDE"  ,"N",TamSX3("GWI_QTCALC")[1], TamSX3("GWI_QTCALC")[2]},; // Quantidade Calculo
	{"VALOR" ,"N",TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},; // Valor Frete
	{"TOTFRE","C",01 ,0},; // Considera total de frete?
	{"BASIMP","C",01, 0},; // Base para calculo de ICMS/ISS?
	{"BAPICO","C",01, 0},; // Base para calculo de PIS/COFINS?
	{"FREMIN","C",01, 0},; // Considera na comparação com o frete mínimo?
	{"IDMIN" ,"C",01, 0},; // Indica se o campo recebeu o valor de frete minimo
	{"VLFRMI","N",TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]}}  // Valor de frete mínimo, que será somado ao valor de frete calculado

	Local aIndexes := {"NRCALC+CDCLFR+CDTPOP+CDCOMP","NRCALC+CDCOMP","NRCALC+CDCLFR+CDTPOP+SEQ"}

Return {aDBFCCF,aIndexes}

/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function GetStrENT()
Local nTamGu3EMT := TamSX3("GU3_CDEMIT")[1]
Local nTamGU3COD := TamSX3("GU3_NRCID")[1]
Local aDBFENT := {;//{"NRAGRU","C",10 ,0},; //Numero do Agrupador
				{"NRLCENT","C",06 ,0},; // Local Entrega
				{"CDTRP" ,"C",nTamGu3EMT ,0},; // Transportador
				{"SEQTRE","C",02 ,0},; // Sequencia do Trecho
				{"ORIGEM","C",nTamGU3COD ,0},; // Cidade de Origem
				{"DESTIN","C",nTamGU3COD ,0},; // Cidade de Destino
				{"CDREM" ,"C",nTamGu3EMT ,0},; // Remetente
				{"CDDEST","C",nTamGu3EMT ,0},;// Destinatário
				{"ENTNRC","C",7 ,0},; //Cidade de Entrega
				{"ENTEND","C",50 ,0},; //Endereco de Entrega
				{"ENTBAI","C",50 ,0},; //Bairro de entrega
				{"CDCOMP","C",20 ,0},; // Componente
				{"CDCLFR","C",04 ,0},; // Classificacao de Frete
				{"CDTPOP","C",10 ,0},; // Tipo de Operacao
				{"QTDCOMP","N",03 ,0},;	// Quantidade de Componentes Entrega compartilhado.
				{"QTDENTR","N",03 ,0}}	// Quantidade de UNIDADES Entrega compartilhado.

Local aIndexes := {"NRLCENT+CDCOMP","CDTRP+SEQTRE+ORIGEM+DESTIN+CDREM+CDDEST","CDTRP+SEQTRE+ORIGEM+DESTIN+CDREM+CDDEST+CDCOMP+CDCLFR+CDTPOP"}

Return {aDBFENT,aIndexes}




/*----------------------------------------------------------------------------
{Protheus.doc} RunProc
Agrupa as rotinas de cálculo em uma única função para uso na régua de processamento

@sample RunProc(aAgrFrt,aDocCarg,aTrchDoc,aItDoc,nTabProv)

@author Luciano de Araujo
@since 19/05/10
@version 1.0
----------------------------------------------------------------------------*/
Static Function RunProc(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, nTabProv)

	Local nX, nY, nZ
	Local aDBFAgr := GetStrAgr()[1]
	Local aDBFDoc := GetStrDoc()[1]
	Local aDBFTre := GetStrTre()[1]
	Local aDBFIte := GetStrIte()[1]
	Local aChave  := {}
	Local lLocalEntrega := IIf(SuperGetMv('MV_TREENTR',.F.,"0") == "1",.T.,.F.) 

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua1(5)
		oProcess:incRegua1(OemToAnsi(STR0016)) //"Processando dados de entrada..."
	EndIf

	// Reordenação dos arrays para corrigir entradas fora da sequencia
	aSort(aAgrFrt ,,,{|x,y| x[1]  < y[1]})
	//aSort(aDocCarg,,,{|x,y| x[1]+x[2]+x[3]+x[4]      < y[1]+y[2]+y[3]+y[4]})
	aSort(aDocCarg,,,{|x,y| x[16]+x[1]+x[2]+x[3]      < y[16]+y[1]+y[2]+y[3]})
	aSort(aTrchDoc,,,{|x,y| x[01]+x[2]+x[3]+x[4]+x[5] < y[01]+y[2]+y[3]+y[4]+y[5]})
	aSort(aItDoc  ,,,{|x,y| x[01]+x[2]+x[3]+x[4]      < y[01]+y[2]+y[3]+y[4]})
	
	

	//***********************************
	// ALIMENTA TABELAS TEMPORARIAS
	//***********************************

	//alimenta as tabelas temporarias com o conteudo dos vetores (parametros)
	AddToLog(STR0566 + CRLF + CRLF) //"1. Gravação dos dados recebidos em arquivos temporários..."

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(len(aAgrFrt))
	EndIf
	AddToLog(STR0567 + CRLF) //"  > Agrupadores"
	IIF(lTabTemp,dbSelectArea(cTRBAGRU),)
	For nX := 1 To Len(aAgrFrt)
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(OemToAnsi("Agrupadores de Carga..."))
		EndIf
		IIF(lTabTemp,RecLock(cTRBAGRU,.T.),)
		For nY := 1 To (Len(aDBFAgr)-1)
			IIF(lTabTemp,&("(cTRBAGRU)->"+(aDBFAgr[nY,1])) := aAgrFrt[nX,nY],)
			If aDBFAgr[nY,1] == "NRAGRU"
				cInfoLine += "A"+AllTrim(cValToChar(aAgrFrt[nX,nY]))+";" //salva os agrupadores na variável que será aplicada na primeira linha.
			EndIf
			AddToLog(IF(nY==1,"  ","") + cValToChar(aAgrFrt[nX,nY]) + If(nY != Len(aDBFAgr), "|", CRLF),,.F.)
		Next nY
		IIF(lTabTemp,&("(cTRBAGRU)->"+(aDBFAgr[9,1])) := "0",) //Preenche o campo ERRO da tabela temporaria
		IIF(lTabTemp,MsUnLock(cTRBAGRU),)
		IIF(!lTabTemp,aAgrFrt[nX,1] := PADR(aAgrFrt[nX,1],10),)  
	Next nX

	AddToLog(CRLF)

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(len(aDocCarg))
	EndIf
	AddToLog(CRLF + STR0569 + CRLF) //"  > Documentos de Carga"
	IIF(lTabTemp,dbSelectArea(cTRBDOC),)
	For nX := 1 To Len(aDocCarg)
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(OemToAnsi("Documentos de Carga..."))
		EndIf
		IIF(lTabTemp,RecLock(cTRBDOC,.T.),)
		For nY := 1 To Len(aDBFDoc)
			IIF(lTabTemp,&("(cTRBDOC)->"+(aDBFDoc[nY,1])) := aDocCarg[nX,nY],)
			If aDBFDoc[nY,1] == "NRDC"
				cInfoLine += "D"+AllTrim(cValToChar(aDocCarg[nX,nY]))+";" //salva os documentos de carga na variável que será aplicada na primeira linha do log.
			EndIf
			AddToLog(IF(nY==1, "  ", "") + cValToChar(aDocCarg[nX,nY]) + If(nY != Len(aDBFDoc), "|", CRLF),,.F.)
		Next nY
		IIF(lTabTemp,MsUnLock(cTRBDOC),)
		IIF(!lTabTemp,aDocCarg[nX,16] := PADR(aDocCarg[nX,16],10),)  
	Next nX
	
	aDocCar2 := aClone(aDocCarg)
	aSort(aDocCar2,,,{|x,y| x[4]+x[1]+x[2]+x[3]      < y[4]+y[1]+y[2]+y[3]})
	
	AddToLog(CRLF)

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(len(aTrchDoc))
	EndIf
	AddToLog(CRLF + STR0571 + CRLF) //"  > Trechos dos Documentos de Carga"
	IIF(lTabTemp,dbSelectArea(cTRBTRE),)
	For nX := 1 To Len(aTrchDoc)
		IIF(lTabTemp,RecLock(cTRBTRE,.T.),)
		For nY := 1 To (Len(aDBFTre)-4)  //Campos "ORIGEM", "DESTIN", "NRGRUP" e "NRCALC" sao internos
			If !IsBlind() .AND. lHideProcess == .F.
				oProcess:incRegua2(OemToAnsi("Trechos dos Documentos de Carga...")	)
			EndIf
			IIF(lTabTemp,&("(cTRBTRE)->"+(aDBFTre[nY,1])) := aTrchDoc[nX,nY],)
			AddToLog(IF(nY==1, "  ", "") + cValToChar(aTrchDoc[nX,nY]) + If(nY != Len(aDBFTre)-4, "|", CRLF),,.F.)
		Next nY
		IIF(lTabTemp,MsUnLock(cTRBTRE),)
		IF !lTabTemp
			AADD(aTRBTRE2,{	aTrchDoc[nX,01],;
							aTrchDoc[nX,02],;
							aTrchDoc[nX,03],;
							aTrchDoc[nX,04],;
							aTrchDoc[nX,05],;
							aTrchDoc[nX,06],;
							aTrchDoc[nX,07],;
							aTrchDoc[nX,08],;
							aTrchDoc[nX,09],;
							Space(TamSx3("GU3_NRCID")[1]),;
							Space(TamSx3("GU3_NRCID")[1]),;
							Space(06),;
							Space(06),;
							"0"})
		EndIf
	Next nX
	
	IF !lTabTemp
		aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
	EndIf

	AddToLog(CRLF)

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(len(aItDoc))
	EndIf
	AddToLog(CRLF + STR0573 + CRLF) //"  > Itens dos Documentos de Carga"
	GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
	For nX := 1 To Len(aItDoc)
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(OemToAnsi("Itens dos Documentos de Carga..."))
		EndIf
		IIF(lTabTemp,RecLock(cTRBITE,.T.),)
		For nY := 1 To (Len(aDBFIte)-1)  //Campo "NRGRUP" eh interno
			IIF(lTabTemp,&("(cTRBITE)->"+(aDBFIte[nY,1])) := aItDoc[nX,nY],)
			AddToLog(IF(nY==1, "  ", "") + cValToChar(aItDoc[nX,nY]) + If(nY != Len(aDBFIte)-1, "|", CRLF),,.F.)
		Next nY
		IF lTabTemp
			MsUnLock(cTRBITE)
		Else
			AADD(aTRBITE1,{	aItDoc[nX,01],;
							aItDoc[nX,02],;
							aItDoc[nX,03],;
							aItDoc[nX,04],;
							aItDoc[nX,05],;
							aItDoc[nX,06],;
							aItDoc[nX,07],;
							aItDoc[nX,08],;
							aItDoc[nX,09],;
							aItDoc[nX,10],;
							aItDoc[nX,11],;
							aItDoc[nX,12],;
							aItDoc[nX,13],;
							aItDoc[nX,14],;
							Space(06)})
		EndIf
	Next nX

	IF !lTabTemp
		//aTRBITE2 := aClone(aTRBITE1)
		aSort(aTRBITE1,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		//aSort(aTRBITE2,,,{|x,y| x[15]+x[06]+x[05]             < y[15]+y[06]+y[05]})
	EndIf

	//Alimenta campos internos "ORIGEM" e "DESTIN"
	AddToLog(CRLF + STR0575 + CRLF + CRLF) //"  # Definição de 'Cidade Origem' e 'Cidade Destino' para os trechos:"
	cDestin := cOrigem := cChave := ""

	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,02,7)
	GFEXFB_2TOP(lTabTemp, cTRBTRE, @aTRBTRE2, 7) //dbGoTop()
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE2, 7) //

		// A origem do 1o trecho sempre é o remetente do documento de carga
		// A partir do 2o trecho, a origem do trecho é o destino do trecho anterior
		if cChave != GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")

			dbSelectArea("GWN")
			dbSetOrder(1)
			If dbSeek(xFilial("GWN")+GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) .AND.  GFEVerCmpo({"GWN_NRCIDO"}) .AND. !Empty(GWN->GWN_NRCIDO)
				cOrigem := GWN->GWN_NRCIDO
			Else
				GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
				GFEXFB_BORDER(lTabTemp,cTRBDOC,2,1) //dbSetOrder(02)
				If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")}) //dbSeek((cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC)
					cOrigem := Posicione("GU3",1,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDREM"),"GU3_NRCID") //GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDREM"),"GU3_NRCID")
				EndIf
			EndIf
		Else
			cOrigem := If(Empty(cDestin) , Posicione("GU3",1,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTRP"),"GU3_NRCID") , cDestin)
		EndIf

		// Na geração de cálculos de serviço para documentos de carga com redespacho,
		// é necessário enviar todos os trechos para buscar corretamente a Origem e Destino
		If lCalcServ .And. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTRP") != GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTRP")

			cChave :=  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")
			aChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")}
			

			GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"PAGAR","2")
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //(cTRBTRE)->(MsUnLock())
			cDestin := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRCIDD")
		Else
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
			cChave :=  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")+ GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")
			aChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")}
			nRecTRE := GFEXFB_GRECNO(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(RecNo())

			cDestin := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRCIDD")

			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
			If !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE2, 7) .And. cChave == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")
				//Se houver destino informado no trecho assume a cidade destino informado, caso contrario assume a cidade do
				//transportador do trecho seguinte, exceto o ultimo trecho, que tem outro tratamento
				if Empty(cDestin)
					cDestin := Posicione("GU3",1,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTRP"),"GU3_NRCID")
				EndIf
			Else
				if !lCalcServ // Ultimo trecho
					cDestin := GFECidDest(aChave)
				EndIf
			EndIf
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
			GFEXFB_HGOTO(lTabTemp, cTRBTRE, 7, nRecTRE) //dbGoTo(nRecTRE)

			GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"ORIGEM",cOrigem)
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"DESTIN",cDestin)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)

			AddToLog("    " + 	STR0576 + " (" + ;
								STR0577 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC") + "; " + ;
								STR0578 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC") + "; " + ;
								STR0579 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")  + "; " + ; //"Trecho" ### "Tp.Doc." ### "Emis." ### "Série"
								STR0580 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")   + "; " + ;
								STR0581 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SEQ")    + ") -> " + ;
								STR0582 + " " + AllTrim(cOrigem) + ", " + ;
								STR0583 + " " + AllTrim(cDestin) + CRLF) //"Nr.Doc." ### "Seq." ### "Origem" ### "Destino"

		Endif
		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
	EndDo

	AddToLog(CRLF + STR0584 + CRLF + CRLF) //"  # Selecionando apenas trechos pagos para calculo..."

	IF !lTabTemp
		aTRBTRE1 := {}
	EndIf
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
	GFEXFB_2TOP(lTabTemp, cTRBTRE, @aTRBTRE2, 7) //dbGotop()
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE2, 7) //Eof()

		AddToLog("    " + 	STR0576 + " (" + ;
							STR0577 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC") + "; " + ;
							STR0578 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC") + "; " + ;
							STR0579 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")  + "; " + ; //"Trecho" ### "Tp.Doc." ### "Emis." ### "Série"
							STR0580 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC")   + "; " + ;
							STR0581 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SEQ") + ")") //"Nr.Doc." ### "Seq."
		If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"PAGAR") == "2"	// Trecho nao é pago
			If !lLocalEntrega
	  			GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
	  			if lTabTemp
	  				dbDelete()
	  			Else
	  				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"DELETE","1")
	  			EndIf
	  			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)
			EndIf
			AddToLog(STR0585 + CRLF) //" NÃO é pago. Retirando do processo de calculo."
		Else
			// Faz a copia do registro 
			IF !lTabTemp
				AADD(aTRBTRE1,{	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SEQ"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTRP"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRCIDD"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPVC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"PAGAR"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"ORIGEM"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"DESTIN"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRGRUP"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRCALC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"DELETE")})
			EndIf
			AddToLog(STR0586 + CRLF)
		EndIf
		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
	EndDo

	IF !lTabTemp
		//aTRBTRE2 := aClone(aTRBTRE1)
		aTRBTRE3 := aClone(aTRBTRE1)
		//aTRBTRE4 := aClone(aTRBTRE1)
		//aSort(aTRBTRE1,,,{|x,y| x[13]                         < y[13]})
		//aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		aSort(aTRBTRE3,,,{|x,y| x[12]+x[05]+x[10]+x[11]       < y[12]+y[05]+y[10]+y[11]})
		//aSort(aTRBTRE4,,,{|x,y| x[12]+x[03]+x[05]+x[10]+x[11] < y[12]+y[03]+y[05]+y[10]+y[11]})
	EndIf

	// Salva o conteudo de cTxtLog no arquivo indicado por cArqLog
	SaveLog()

	//***************************************************************************
	//DEFINIR UNIDADES DE CALCULO
	//***************************************************************************
	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:incRegua1("Definindo unidades de cálculo...")
	EndIf
	DefUnidCalc()
	SaveLog()

	If !lError
		If !IsBlind() .AND. lHideProcess == .F. .And. lLocalEntrega 
			oProcess:incRegua1("Definindo locais de entrega...")
		EndIf
		
		//------------------------------------------------------------------------------
		//Local Entrega                                                            
		//------------------------------------------------------------------------------
		If lLocalEntrega
			AddToLog(CRLF + "  # Parâmetro MV_TREENTR habilitado..." + CRLF + CRLF)
			LocEntrg()
		EndIf
	EndIf

	//***************************************************************************
	//SELECAO DE TABELA DE FRETE
	//***************************************************************************
	If !lError .Or. lOrigLote
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua1("Selecionando tabelas para cálculo...")
		EndIf
		/*AQUI*/
		If lNovoMod
			SELTABFRT(nTabProv) // NOVA FUNÇAO
		Else
			SelTabFrete(nTabProv)
		EndIf
		lErrSelTab := lError
		SaveLog()
	EndIf

	//------------------------------------------------------------------------------
	//CALCULAR FRETE
	//------------------------------------------------------------------------------
	If !lError .Or. lOrigLote
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua1("Calculando valores de frete...")
		EndIf
		CalcFrete()
		SaveLog()
	EndIf

	//------------------------------------------------------------------------------
	//GRAVAR FRETE
	//------------------------------------------------------------------------------
	If !lError .AND. !lSimulacao
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua1("Gravando valores de frete...")
		EndIf
		GravaFrete(nTabProv)
		SaveLog()
	EndIf

	aSize( aChave, 0 )
	aChave := nil

Return .T.	//FIM RunProc()


/*----------------------------------------------------------------------------
Retorna o numero da cidade de destino, baseando-se num dos documentos de carga
da unidade de cálculo.
----------------------------------------------------------------------------*/
Static Function GFECidDest(aChaveDC)

	Local cCidDest := ""
	Local aAreaDOC  := GFEXFB_9GETAREA(lTabTemp, cTRBDOC, 1) //(cTRBDOC)->(getArea())
	Local aAreaAGRU := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->(getArea())
	Local aAreaGU3  := GU3->(getArea())

	GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
	GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(02)
	If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,aChaveDC) //dbSeek(cChaveDC)

		// Verifica se foi informada cidade de destino no agrupador de documentos de carga
		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)

		// Em caso positivo, assume esta cidade como cidade de destino
		//if dbSeek(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU")) .AND. ;
		if GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"NRAGRU")}) .AND. ;
			!Empty(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRCIDD"))
			cCidDest := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRCIDD")
		Else
			If !Empty(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ENTNRC")) .AND. GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ENTNRC") != PADR("0",50)
				// Se a cidade de entrega do documento foi informada, esta sera a cidade de destino
				cCidDest := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ENTNRC")
			Else
				// Senao assume a cidade destino do destinatario do documento
				cCidDest := Posicione("GU3",1,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDDEST"),"GU3_NRCID")
			EndIf
		EndIf
	EndIf

	GFEXFB_ARESTAREA(lTabTemp,aAreaDOC,1) //RestArea(aAreaDOC)
	GFEXFB_ARESTAREA(lTabTemp,aAreaAGRU,0) //RestArea(aAreaAGRU)
	RestArea(aAreaGU3)

Return LEFT(cCidDest,TamSx3("GU3_NRCID")[1])


/*----------------------------------------------------------------------------
{Protheus.doc} DefUnidCalc
Define Unidades de Calculo.
Uso: GFECLCFRT

@sample DefUnidCalc()

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function DefUnidCalc()

	Local nNumGrup := nNumCalc := 1
	Local cNumGrup
	Local nQtdDoc  := 0
	Local nMaxDoc  := 999
	Local cChave   := cDestin := ""
	Local nUnCalc
	Local nCalc
	Local nX	:= 0

	AddToLog(CRLF + STR0017 + CRLF + CRLF) //"2. Definindo unidades de cálculo..."

	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //dbGoTop()

	//Caso nao seja informado um agrupador de carga, sera considerado que todos
	//os documentos de carga informados a rotina pertencem a uma unica carga
	AddToLog(STR0018 + CRLF + CRLF) //"  # Agrupando documentos em entregas..."
	If GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) 						//Eof()

		// Criar um agrupador ficticio
		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_DRECLOCK(lTabTemp,cTRBAGRU,.T.) //RecLock(cTRBAGRU,.T.)
		GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU", "99999999") //(cTRBAGRU)->NRAGRU := "99999999"
		GFEXFB_EMSUNLOCK(lTabTemp,cTRBAGRU) //MsUnLock(cTRBAGRU)

		// atualizar o mesmo nos documentos de carga recebidos
		GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
		GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBDOC, @aDocCarg, 1) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) //Eof()
			GFEXFB_DRECLOCK(cTRBDOC,.F.) //RecLock(cTRBDOC,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU", GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) //(cTRBAGRU)->NRAGRU
			GFEXFB_EMSUNLOCK(cTRBDOC) //MsUnLock(cTRBDOC)
			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
			GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
		EndDo

		// Agrupar em entregas
		GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
		GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBDOC, @aDocCarg, 1) //dbGoTop()
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBDOC, @aDocCarg))
		EndIf
		While !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) //Eof()
			If !IsBlind() .AND. lHideProcess == .F.
				oProcess:incRegua2(OemtoAnsi(STR0019)) //"Agrupando documentos em entregas..."
			EndIf
			AddToLog(STR0020 + StrZero(nNumGrup,06) + CRLF + CRLF) //"    Carga única: "
			AADD(aTRBGRB1,{	StrZero(nNumGrup,06),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDREM"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTEND"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTBAI"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTNRC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTCEP"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRREG"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"TPFRET"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"USO"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CARREG"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"QTUNIT")})

			GFEAtribGrp(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC"),;
						GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC"), ;
						GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"),  ;
						GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC"),;
						StrZero(nNumGrup,06))

			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
			GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
			AddToLog(CRLF)
		EndDo
	Else

		// Cria subgrupos de carga que identificam uma entrega,
		// subdividindo os documentos (cTRBDOC) dos agrupamentos (cTRBAGRU)
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBAGRU, @aAgrFrt)) //(cTRBAGRU)->(RecCount()))
		EndIf
		While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //Eof()
			If !IsBlind() .AND. lHideProcess == .F.
				oProcess:incRegua2(OemtoAnsi(STR0019)) //"Agrupando documentos em entregas..."
			EndIf
			GFEXFB_1AREA(lTabTemp, cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
			GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCarg, 1,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek((cTRBAGRU)->NRAGRU,.T.)

			While !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) .And. GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU") //(cTRBAGRU)->NRAGRU == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU")

				GFEXFB_1AREA(.F.,, @aTRBGRB1)
				GFEXFB_BORDER(.F.,,04,4)
				if GFEXFB_CSEEK(.F.,, @aTRBGRB1, 4,{GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU"),;
																 GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDREM")  ,;
																 GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST") ,;
																 GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTNRC") ,;
																 GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTBAI") ,;
																 GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTEND")})
					cNumGrup := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRGRUP")
				Else
					cNumGrup := StrZero(nNumGrup++,06)
				EndIf
				
				AddToLog(STR0021 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU") + ;
						 STR0022 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC") + ;
						 STR0023 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC") + ;
						 STR0024 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC")  + ;
						 STR0025 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC")   + ;
						 STR0026 + cNumGrup + CRLF + CRLF) //"    Agrupador "###", Doc.Carga (Tp.Doc. "###"; Emis. "###"; Série " "; Nr.Doc. "###") -> Grupo de Entrega "

				AADD(aTRBGRB1,{	cNumGrup,;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDREM"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTEND"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTBAI"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTNRC"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTCEP"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRREG"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"TPFRET"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"USO"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CARREG"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU"),;
								GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"QTUNIT")})

				GFEAtribGrp(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC"),;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC") ,;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC")  ,;
							GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC"), cNumGrup)

				GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
				GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
				AddToLog(CRLF)
			EndDo

			GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
			GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
		EndDo
	EndIf

	If !lTabTemp

		aTRBITE2 := aClone(aTRBITE1)
		aSort(aTRBITE1,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		aSort(aTRBITE2,,,{|x,y| x[15]+x[06]+x[05]             < y[15]+y[06]+y[05]})

		IIF(aTRBTRE1==NIL,,aSize(aTRBTRE1,0))
		aTRBTRE1 := {}
		For nX := 1 to len(aTRBTRE2)
			if aTRBTRE2[nX,14] == "0"
				AADD(aTRBTRE1, {aTRBTRE2[nx,01], aTRBTRE2[nx,02], aTRBTRE2[nx,03], aTRBTRE2[nx,04], aTRBTRE2[nx,05], aTRBTRE2[nx,06], aTRBTRE2[nx,07],; 
								aTRBTRE2[nx,08], aTRBTRE2[nx,09], aTRBTRE2[nx,10], aTRBTRE2[nx,11], aTRBTRE2[nx,12], aTRBTRE2[nx,13], aTRBTRE2[nx,14]})
			EndIf
		Next Nx

		aTRBTRE2 := aClone(aTRBTRE1)
		aTRBTRE3 := aClone(aTRBTRE1)
		aTRBTRE4 := aClone(aTRBTRE1)
		aSort(aTRBTRE1,,,{|x,y| x[13]                         < y[13]})
		aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		aSort(aTRBTRE3,,,{|x,y| x[12]+x[05]+x[10]+x[11]       < y[12]+y[05]+y[10]+y[11]})
		aSort(aTRBTRE4,,,{|x,y| x[12]+x[03]+x[05]+x[10]+x[11] < y[12]+y[03]+y[05]+y[10]+y[11]})
	EndIf

	//Cria unidades de calculo conforme redespacho, baseado nas sub-divisoes dos agrupamentos de documentos (entregas).
	AddToLog(STR0027 + CRLF + CRLF) //"  # Criando unidades de cálculo baseado nos trechos..."

	//Para cada trecho alimenta Unidade de Calculo respectiva.
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE3) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,03,7) //dbSetOrder(03)
	GFEXFB_2TOP(lTabTemp, cTRBTRE, @aTRBTRE3, 7) //dbGoTop()
	
	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(IIF(lTabTemp,GFENumReg(cTRBTRE),Len(aTRBTRE3)))
	EndIf
	
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE3, 7) //
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(Oemtoansi(STR0028)) //"Criando Unidades de Calculo..."
		EndIf
		cChave := 	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRGRUP") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"ORIGEM") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"DESTIN") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP")
    If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"PAGAR") != "2"
    	cNumCalc := StrZero(nNumCalc++,06)
    EndIf
		If !Empty(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP")) .AND. Posicione("GU3",01,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP"),"GU3_MAXDOC") > 0
			nMaxDoc := Posicione("GU3",01,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP"),"GU3_MAXDOC")
		EndIf
		nQtdDoc := 0

		// Início Ponto de Entrada Britania
		If ExistBlock("XGFEAGRU")
			aRotAdic := ExecBlock("XGFEAGRU",.f.,.f.,{nMaxDoc,GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTPDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"EMISDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SERDC"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRDC")})
			nMaxDoc := aRotAdic
		EndIf
		// Fim Ponto de Entrada Britania

		While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE3, 7) .And. ;
				cChave == 	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRGRUP") + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")    + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"ORIGEM") + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"DESTIN") + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP")
      		If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"PAGAR") != "2"

	  			If ++nQtdDoc > nMaxDoc
  					AddToLog(CRLF + STR0029 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP") + " - " + STR(nMaxDoc) + STR0030 + CRLF) //"      [Numero máximo de documentos atingido: Transp. "###" documentos]"
  					nQtdDoc := 1
  					cNumCalc := StrZero(nNumCalc++,06)
	  			EndIf
  
  				AddToLog(	STR0031 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTPDC") + ;
  							STR0023 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"EMISDC") + ;
  							STR0024 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SERDC")  + ;
  							STR0025 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRDC")   + ; //"    Trecho (Tp.Doc. "###"; Emis. "###"; Série "###"; Nr.Doc. "###
  							STR0032 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")    + ;
  							STR0033 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRGRUP") + ;
	  						STR0034 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTRP")  + ;
  							STR0035 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"ORIGEM") + ;
  							STR0036 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"DESTIN")) //"; Seq. "###"), Grupo "###", Transp. "###", Orig. "###"; Dest. "
  
	  			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
  				GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
  				If !GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNumCalc}) //dbSeek(cNumCalc)
  
	  				GFEXFB_1AREA(.F.,, @aTRBGRB1)
  					GFEXFB_BORDER(.F.,,03,4)
  					GFEXFB_CSEEK(.F., , @aTRBGRB1, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRGRUP")}) 
  
  					If lTabTemp
  						RecLock(cTRBUNC,.T.)
  						(cTRBUNC)->NRCALC := cNumCalc
	  					(cTRBUNC)->TIPO   := If(Val(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")) > 1,"1","2")
  						(cTRBUNC)->FINALI := ""
  						(cTRBUNC)->VALTAB := .T.
  						(cTRBUNC)->NRAGRU := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")
  						(cTRBUNC)->IDFRVI := "2"
  						(cTRBUNC)->SEQTRE := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")
	  					(cTRBUNC)->CHVGWU := 	xFilial("GWU") + ;
  												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTPDC") + ;
  												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"EMISDC") + ;
  												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SERDC")  + ;
  												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRDC")   + ;
  												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")
	  					MsUnLock(cTRBUNC)
  					Else
  						AADD(aTRBUNC1,{	cNumCalc,; 												//"NRCALC"
  										If(Val(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ")) > 1,"1","2"),; 					//"TIPO"  
  										Space(01),;  											//"FINALI"
  										StoD("  \  \  "),;  									//"DTPREN"
  										Space(05),;  											//"HRPREN"
  										Space(01),;  											//"TPTRIB"
  										0,;  													//"BASICM"
  										0,;  													//"PCICMS"
	  									0,;  													//"VLICMS"
  										0,;  													//"ICMRET"
  										0,;  													//"BASISS"
  										0,;  													//"PCISS" 
  										0,;  													//"VLISS" 
  										0,;  													//"BAPICO"
  										0,;  													//"VLPIS" 
  										0,;  													//"VLCOFI"
  										0,;  													//"PCREIC"
  										.T.,; 													//"VALTAB"
	  									GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU"),; //"NRAGRU"
  										"2",; 													//"IDFRVI"
  										GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ"),; 	//"SEQTRE"
  										Space(06),; 											//"CALBAS"
  										Space(01),; 											//"ADICIS"
  										xFilial("GWU")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"CDTPDC") + ;
  										               GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"EMISDC") + ;
  										               GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SERDC")  + ;
  										               GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRDC")   + ;
  										               GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"SEQ"),; //"CHVGWU"
	  									"0",;
  										Space(6)})
  					EndIf
  				EndIf
  
	  			AddToLog(STR0037 + cNumCalc + CRLF) //" -> Unid. cálculo "
  				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE3) //dbSelectArea(cTRBTRE)
  				GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
  				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE3, 7,"NRCALC",cNumCalc)
	  			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)
    		EndIf
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE3) //dbSelectArea(cTRBTRE)
			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
		EndDo
	EndDo

	If !lTabTemp
		aTRBUNC2 := aClone(aTRBUNC1)
		aTRBUNC3 := aClone(aTRBUNC1)
		aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
		aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
		aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})

		aTRBTRE1 := aClone(aTRBTRE3)
		aTRBTRE2 := aClone(aTRBTRE3)
		aTRBTRE4 := aClone(aTRBTRE3)
		aSort(aTRBTRE1,,,{|x,y| x[13]                         < y[13]})
		aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		aSort(aTRBTRE4,,,{|x,y| x[12]+x[03]+x[05]+x[10]+x[11] < y[12]+y[03]+y[05]+y[10]+y[11]})
	EndIf

	// Cria Tabela de Calculo de Frete, separando as unidades de calculo
	// por Classificacao de Frete e Tipo de Operacao
	AddToLog(CRLF + STR0038 + CRLF) //"  # Criando tabela de cálculo de frete..."
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoTop()
	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBUNC, @aTRBUNC1))
	EndIf
	While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6)
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(Oemtoansi(STR0039)) //"Identificando classificações/tipos de operação..."
		EndIf
		AddToLog(CRLF + STR0040 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") + CRLF) //"    Unid. cálculo "
		//localiza os trechos do calculo
		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
		GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
		GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"),.T.)
		While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC")

			//identifica o documento origem e percorre seus itens
			AddToLog(CRLF + STR0041 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
							STR0023 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
							STR0024 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
							STR0025 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   + ")" + CRLF) //"      Doc.Carga (Tp.Doc. "###"; Emis. "###"; Série "###"; Nr.Doc. "

			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
			GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(02)
			GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC") }) //dbSeek((cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC)

			GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
			GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBITE, @aTRBITE1, 8,{	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") , ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") , ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  , ;
															GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) //dbSeek(,.T.)

			While !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDTPDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"EMISDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"SERDC")  == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRDC")   == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")

				cCdClFr := cTpOper := ""
				//pesquisa no grupo subdividido
				GFEXFB_1AREA(.F.,, @aTRBGRB1)
				GFEXFB_BORDER(.F.,,03,4)
				If GFEXFB_CSEEK(.F.,, @aTRBGRB1, 4,{GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRGRUP")}) //dbSeek((cTRBITE)->NRGRUP)
					//pesquisa no agrupamento(romaneio) do grupo
					GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
					GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
					If GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")})
						cCdClFr := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDCLFR")
						cTpOper := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPOP")
					EndIf
				EndIf

				//separando por classificacao de frete e tipo de operacao
				AddToLog(STR0042 + If(Empty(cCdClFr),GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR"),cCdClFr) + STR0043 + cTpOper + CRLF) //"        Class.Frete "###", Tp.Oper "
				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
				If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), If(Empty(cCdClFr),GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR"),cCdClFr), cTpOper})
					AddToLog(STR0044 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")) + ;
							 STR0045 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR")) + ;
							 STR0046 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")) + ;
							 STR0047 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")) + CRLF) //"        + Qtde. "###", Peso Real "###", Valor "###", Volume "

					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"  ,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"  ) + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")  ) 
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR" ,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR" ) + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR") )
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT",GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT") + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDALT"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR" ,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR" ) + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR") )
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME",GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME") + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME"))
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
				Else
					AddToLog(STR0048 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE"))  + ;
							 STR0045 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR")) + ;
							 STR0046 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")) + ;
							 STR0047 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")) + CRLF) //"          Qtde. "###", Peso Real "###", Valor "###", Volume "
					if lTabTemp
						RecLock(cTRBTCF,.T.)
						(cTRBTCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
						(cTRBTCF)->CDCLFR := If(Empty(cCdClFr),GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR"),cCdClFr)
						(cTRBTCF)->CDTPOP := cTpOper
						(cTRBTCF)->SEQ    := ALLTRIM(STR((cTRBTCF)->(RecCount()) +1))
						//(cTRBTCF)->DTVIGE :=
						(cTRBTCF)->ITEM  := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"ITEM")
						(cTRBTCF)->CDTRP := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
						(cTRBTCF)->QTDE   := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")
						(cTRBTCF)->PESOR  := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR")
						(cTRBTCF)->QTDALT := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDALT")
						(cTRBTCF)->VALOR  := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")
						(cTRBTCF)->VOLUME := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")
						(cTRBTCF)->NRGRUP := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRGRUP")
						(cTRBTCF)->CDEMIT := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST")	// O destinatario será considerado para calcular os componentes por emitente da tabela encontrada
						MsUnLock(cTRBTCF)
					Else
						AADD(aTRBTCF1,{	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"),;	//"NRCALC"
										If(Empty(cCdClFr),GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR"),cCdClFr),;			//"CDCLFR"
										cTpOper,; 												//"CDTPOP"
										AllTrim(Str(GFEXFB_FRECCOUNT(lTabTemp,cTRBTCF, aTRBTCF1) +1)),; 						//"SEQ"   
										StoD("  \  \  "),; 										//"DTVIGE"
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"ITEM"),; 	//"ITEM"  
										GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),; 	//"CDTRP" 
										Space(06),; 											//"NRTAB" 
										Space(06),; 											//"NRNEG" 
										Space(04),; 											//"CDFXTV"
										Space(10),; 											//"CDTPVC"
										Space(04),; 											//"NRROTA"
										0,; 													//"QTCALC"
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE"),; 	//"QTDE"  
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR"),; 	//"PESOR" 
										0,; 													//"PESCUB"
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDALT"),; //"QTDALT"
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR"),;	//"VALOR" 
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME"),; //"VOLUME"
										GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRGRUP"),; //"NRGRUP"
										GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST"),; //"CDEMIT"
										Space(01),; 											//"PEDROM"
										Space(01),; 											//"PESPED"
										0,; 													//"PRAZO"
										"0"})													// DELETE
					EndIf

					// Caso se esteja assumindo a classificação de frete do agrupador de carga,
					// atualiza classificacao de frete no item do documento de carga
					// para calcular o peso cubado por classificacao de frete corretamente
					If !Empty(cCdClFr)
						GFEXFB_DRECLOCK(lTabTemp,cTRBITE,.F.) //RecLock(cTRBITE,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR", cCdClFr)
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBITE) //MsUnLock(cTRBITE)
					EndIf
				EndIf

				GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
				GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //dbSkip()
			EndDo

			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
		EndDo

		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
	EndDo
	
	aSort(aTRBTCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})

	// Ao final do processamento, deve ter gerado pelo menos uma unidade de calculo (cTRBUNC), com pelo menos uma tabela a localizar (cTRBTCF)
	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->( dbSetOrder(1) )
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( dbGoTop() )
	While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( Eof() )

		nUnCalc := 0
		nCalc   := 0

		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //(cTRBUNC)->( dbSetOrder(2) )
		GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //(cTRBUNC)->( dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))) //(cTRBAGRU)->NRAGRU) )
		While	!GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .And.;
		 		GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") //(cTRBAGRU)->NRAGRU

			nUnCalc++

			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->( dbSetOrder(1) )
			If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTCF)->( dbSeek((cTRBUNC)->NRCALC) )
				nCalc++
			EndIf

			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( dbSkip() )
		EndDo

		If nUnCalc == 0 .Or. nCalc == 0
			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
			GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //(cTRBDOC)->(dbSetOrder(1))
			GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCarg, 1,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //(cTRBDOC)->(dbSeek()) //(cTRBAGRU)->NRAGRU))

			bTrechoNPago := .F.

			While !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) .And. GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") /*(cTRBAGRU)->NRAGRU */ .And. !bTrechoNPago
				//Percorre os trechos do documento de carga
				dbSelectArea("GWU")
				GWU->(dbSetOrder(1))
				GWU->(dbSeek((xFilial("GWU")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"))))
				While !GWU->( Eof() ) .And. GWU->GWU_CDTPDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC");
				.And.GWU->GWU_EMISDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC") .And. GWU->GWU_SERDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC");
				.And. GWU->GWU_NRDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC")
					// Caso haja um documento de carga do tipo FOB, e trecho não pago, altera a variavel bTrechoNPago para .T.
					If GWU->GWU_PAGAR == "2" .AND. (GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"TPFRET") == "3" .Or. GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"TPFRET") == "4")
						bTrechoNPago := .T.
						Exit
					EndIf
					GWU->(dbSkip())
				EndDo
				GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //(cTRBDOC)->(dbSkip())
			EndDo
			// Caso não seja gerado nenhum cálculo mostra mensagem de erro.
			If !bTrechoNPago
				AddErroCalc("GEN", 4, {GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")/*(cTRBAGRU)->NRAGRU*/, "GWN"})

				GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
				GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->(dbSetOrder(1))
				GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //(cTRBAGRU)->NRAGRU
				GFEXFB_DRECLOCK(lTabTemp,cTRBAGRU,.F.) //RecLock(cTRBAGRU,.F.)
				GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO", '1') //(cTRBAGRU)->ERRO := "1"
				GFEXFB_EMSUNLOCK(lTabTemp,cTRBAGRU) //MsUnLock()

				lError := .T.
				AddToLog(STR0049 + CRLF) //"    *** Nenhuma unidade de calculo foi gerada, ou não há classificacao de frete/tipo de operacao para localizar tabela de frete!!"
				// Caso não seja gerado nenhum cálculo MAS só haja notas de saída, tipo FOB e com  trecho não pago, não necessidade de cálculo.
			Else
				AddToLog("*** Existem somente notas não pagas no agrupador, sem necessidade de geração de cálculo." + CRLF) //"    *** Somente notas não pagas no romaneio, sem necessidade de geração de cálculo."
			EndIf
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->( dbSkip() )
	EndDo

	//Verifica necessidade de apresentar tela de erros
	If lError
		AddToLog(CRLF + CRLF, _LOG_BEGIN)
	EndIf

	aTRBGRB3 := aClone(aTRBGRB1)
	aSort(aTRBGRB1,,,{|x,y| x[16]+x[06]+x[07]+x[05]+x[13]+x[12]+x[14]+x[15]+x[10]+x[09]+x[08] < y[16]+y[06]+y[07]+y[05]+y[13]+y[12]+y[14]+y[15]+y[10]+y[09]+y[08]})
	aSort(aTRBGRB3,,,{|x,y| x[01] < y[01]})

Return Nil	// FIM DefUnidCalc()


/*----------------------------------------------------------------------------
Verifica se foi informado array com dados de tabela de frete
----------------------------------------------------------------------------*/
Static Function UsaArrayTab()

Return (len(aTabelaFrt) > 2 .AND. Empty(aTabelaFrt[2]) /* Tabela não informada */ .AND. !Empty(aTabelaFrt[19,1,1])) // Foi informado pelo menos um componente


/*----------------------------------------------------------------------------
Retorna a estrutura da tabela cTRBSTF
----------------------------------------------------------------------------*/
Static Function GetStrSTF()

	Local aDBFSTF := {{"NRROM"  ,"C",08 ,0},; //Numero do Romaneio
	{"DOCS"   ,"C",34 ,0},; //Documentos de Carga
	{"CDTRP"  ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Codigo do Transportador (Base ou Vinculo)
	{"NRTAB"  ,"C",06 ,0},; //Numero da Tabela (Base ou Vinculo)
	{"NRNEG"  ,"C",06 ,0},; //Negociacao (Base ou Vinculo)
	{"NRCALC" ,"C",06 ,0},; //Numero do Calculo
	{"CDCLFR" ,"C",04 ,0},; //Classificacao de Frete
	{"CDTPOP" ,"C",10 ,0},; //Tipo Operacao
	{"CDFXTV" ,"C",04 ,0},; //Seq. Faixa
	{"CDTPVC" ,"C",10 ,0},; //Tipo de Veiculo
	{"NRROTA" ,"C",04 ,0},; //Rota
	{"DESROT" ,"C",155,0},; //Descricao da Rota
	{"DTVALI" ,"D",08 ,0},; //Data Vigencia Inicio
	{"DTVALF" ,"D",08 ,0},; //Data Vigencia Fim
	{"VLFRT"  ,"N",11 ,2},; //Valor Frete
	{"PRAZO"  ,"N",06 ,0},; //Prazo Entrega
	{"TPTAB"  ,"C",01 ,0},; //Tipo Tabela (1=Normal; 2=Vinculo)
	{"EMIVIN" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente Vinculo (Original)
	{"TABVIN" ,"C",06 ,0},; //Tabela Vinculo (Original)
	{"NRTAB1" ,"C",06 ,0},; //Não usado. Mantido por compatibilidade.
	{"ATRFAI" ,"C",02 ,0},; //Atributo da Faixa
	{"QTKGM3" ,"N",12 ,5},; //K3/M3 - Fator de Cubagem
	{"UNIFAI" ,"C",TamSX3("GV9_UNIFAI")[1] ,0},; //Unidade da Faixa
	{"TPLOTA" ,"C",01 ,0},; //Tipo Lotacao
	{"TPVCFX" ,"C",13 ,0},; //Grava se foi selecionada uma faixa ou um tipo de veiculo, usado na Simulação do Calculo de frete
	{"DEMCID" ,"L",01 ,0},; //Indica se rota eh demais cidades
	{"QTFAIXA","N",13 ,5},; //Quantidade usada para determinação da faixa, usada como quantidade para calculo quando a rota eh selecionada
	{"CONTPZ" ,"C",01 ,0},; //Indica a forma de contagem do prazo, dias corridos, uteis ou horas
	{"QTCOTA" ,"N",03 ,0},; //Cota Do tipo de Veículo, para validação
	{"VLALUG" ,"N",09 ,2},; //Valor da locação do tipo Veículo, para validação
	{"FRQKM"  ,"N",06 ,0},;  //Franquia em km, para validação
	{"VLKMEX" ,"N",07 ,3}}  //Valor excedente da franquia, para validação
	Local aIndexes := {"NRROM+NRTAB+NRNEG+NRROTA","NRCALC+CDCLFR+CDTPOP","EMIVIN+TABVIN+NRNEG+NRROTA"}
	// array ok

Return {aDBFSTF,aIndexes}

/*----------------------------------------------------------------------------
Retorna a estrutura da tabela cTRBSIM
----------------------------------------------------------------------------*/
Static Function GetStrSIM()

	Local aDBFSIM := {{"NRROM"  ,"C",08 ,0},; //Numero do Romaneio
	{"DOCS"   ,"C",34 ,0},; //Documentos de Carga
	{"CDTRP"  ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Codigo do Transportador (Base ou Vinculo)
	{"NRTAB"  ,"C",06 ,0},; //Numero da Tabela (Base ou Vinculo)
	{"NRNEG"  ,"C",06 ,0},; //Negociacao (Base ou Vinculo)
	{"NRCALC" ,"C",06 ,0},; //Numero do Calculo
	{"CDCLFR" ,"C",04 ,0},; //Classificacao de Frete
	{"CDTPOP" ,"C",10 ,0},; //Tipo Operacao
	{"CDFXTV" ,"C",04 ,0},; //Seq. Faixa
	{"CDTPVC" ,"C",10 ,0},; //Tipo de Veiculo
	{"NRROTA" ,"C",04 ,0},; //Rota
	{"DESROT" ,"C",155,0},; //Descricao da Rota
	{"DTVALI" ,"D",08 ,0},; //Data Vigencia Inicio
	{"DTVALF" ,"D",08 ,0},; //Data Vigencia Fim
	{"VLFRT"  ,"N",11 ,2},; //Valor Frete
	{"PRAZO"  ,"N",06 ,0},; //Prazo Entrega
	{"TPTAB"  ,"C",01 ,0},; //Tipo Tabela (1=Normal; 2=Vinculo)
	{"EMIVIN" ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente Vinculo (Original)
	{"TABVIN" ,"C",06 ,0},; //Tabela Vinculo (Original)
	{"NRTAB1" ,"C",06 ,0},; //Não usado. Mantido por compatibilidade
	{"ATRFAI" ,"C",02 ,0},; //Atributo da Faixa
	{"QTKGM3" ,"N",12 ,5},; //K3/M3 - Fator de Cubagem
	{"UNIFAI" ,"C",TamSX3("GV9_UNIFAI")[1] ,0},; //Unidade da Faixa
	{"TPLOTA" ,"C",01 ,0},; //Tipo Lotacao
	{"DEMCID" ,"L",01 ,0},; //Indica se rota eh demais cidades
	{"QTFAIXA","N",13 ,5},; //Quantidade usada para determinação da faixa, usada como quantidade para calculo quando a rota eh selecionada
	{"TPVCFX" ,"C",13 ,0},; //Grava se foi selecionada uma faixa ou um tipo de veiculo, usado na Simulação do Calculo de frete
	{"SELEC"  ,"C",01 ,0},; //Indica se a tabela foi calcula com sucesso
	{"VALROT" ,"C",03 ,0},; //Indica se rota foi validada com sucesso
	{"VALFAI" ,"C",03 ,0},; //Indica se faixa foi validada com sucesso
	{"VALTPVC","C",03 ,0},; //Indica se o Tipo de Veiculo foi validado com sucesso
	{"VALDATA","C",03 ,0},; //Indica se Data de vigencia foi validada com sucesso
	{"ROTSEL" ,"C",01 ,0}} //Rota Selecionada(1=Sim,2=Não)

	Local aIndexes := {"NRROM+NRTAB+NRNEG+NRCALC+NRROTA+SELEC",;
	"NRCALC+CDCLFR+CDTPOP+EMIVIN+TABVIN+NRNEG+NRROTA",;
	"NRCALC+CDCLFR+CDTPOP"}
	// Array OK

Return {aDBFSIM,aIndexes}

/*----------------------------------------------------------------------------
Gera unidades de cálculo adicionais para cada combinação de rotas possíveis
encontradas durante a simulação geral
Recebe o número da última unidade de cálculo gerada, a partir da qual serão
geradas as demais.
----------------------------------------------------------------------------*/
Static Function GFECalcSim(nNrUltCalc)

	Local aRecnoTCF := {}
	Local aGrupos   := {}
	Local nX        := 0
	Local aTRBTCF   := {} // Array usada para copiar o registro da tabela cTRBTCF caso seja uma simulação
	Local cChave    := ""
	Local aAux      := {}
	Local aTRBUNC   := {} // Array usada para copiar o registro da tabela cTRBUNC caso seja uma simulação
	Local aAreaUNC  := {}
	Local cNrCalc   := ""
	Local aCombTCF  := {}
	Local cRecnoTCF := ""
	Local nFatorCub := 0
	Local nY        := 0

	// Armazena o número dos registros originais da tabela, antes da criação das cópias
	GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
	GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
	if GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
		While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
			aAdd(aRecnoTCF,GFEXFB_GRECNO(lTabTemp, cTRBTCF, 5))
			GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
		EndDo
	EndIf

	AddToLog(CRLF + STR0536 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + CRLF) //"  # Rotas selecionadas para o cálculo "

	For nX := 1 to len(aRecnoTCF)

		// Posiciona no registro indicado pela posição do array
		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) 			//dbSelectArea(cTRBTCF)
		GFEXFB_HGOTO(lTabTemp,cTRBTCF, 5, aRecnoTCF[nX])	//dbGoTo(aRecnoTCF[nX])

		AddToLog(CRLF + STR0537 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + CRLF) //"    Class. Frete "###", Tipo Oper. "

		// Salva o registro corrente num array
		aTRBTCF := {GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"ITEM")  ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")  ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRGRUP"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDEMIT"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PEDROM"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESPED"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT")}

		GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
		GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(3)
		GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM2, 3,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")}) //dbSeek((cTRBTCF)->NRCALC+(cTRBTCF)->CDCLFR+(cTRBTCF)->CDTPOP)
		While  !GFEXFB_3EOF(lTabTemp, cTRBSIM, @aTRBSIM2, 3)  .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")   == GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRCALC")

			// Considerar apenas rotas válidas
			if GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"SELEC") != "1"
				GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
				GFEXFB_8SKIP(lTabTemp, cTRBSIM, 3) //dbSkip()
				Loop
			EndIf

			dbSelectArea("GV6")
			dbSetOrder(01)
			IF dbSeek(xFilial("GV6")+;
					  GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTRP")+;
					  GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRTAB")+;
					  GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG")+;
					  GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV")+;
					  GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA"))
				If Empty(aTRBTCF[7]) .And. Empty(aTRBTCF[8]) // Tabela e negociação vazias

					nFatorCub := Posicione("GV9",1,xFilial("GV9")+;
											GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTRP")+;
											GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRTAB")+;
											GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG"),"GV9_QTKGM3")

					//grava tabela encontrada para o calculo de frete
					GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP" , GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"EMIVIN"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB" , GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"TABVIN"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG" , GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA", GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC", GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPVC"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV", GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE", GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"DTVALI"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB", GFEPesoCub(nFatorCub,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC", GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"QTFAIXA"))   //quantidade para calculo
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PRAZO" , GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"PRAZO"))
					aTRBTCF[7]        := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB")
					aTRBTCF[8]        := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
				Else
					if lTabTemp
						dbSelectArea(cTRBTCF)
						RecLock(cTRBTCF,.T.)
						(cTRBTCF)->NRCALC  := aTRBTCF[1]
						(cTRBTCF)->CDCLFR  := aTRBTCF[2]
						(cTRBTCF)->CDTPOP  := aTRBTCF[3]
						(cTRBTCF)->SEQ     := ALLTRIM(STR((cTRBTCF)->(RecCount()) + 1))
						(cTRBTCF)->DTVIGE  := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"DTVALI")
						(cTRBTCF)->ITEM    := aTRBTCF[5]
						(cTRBTCF)->CDTRP   := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"EMIVIN")
						(cTRBTCF)->NRTAB   := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"TABVIN")
						(cTRBTCF)->NRNEG   := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG")
						(cTRBTCF)->CDFXTV  := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV")
						(cTRBTCF)->CDTPVC  := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPVC")
						(cTRBTCF)->NRROTA  := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA")
						(cTRBTCF)->QTCALC  := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"QTFAIXA")
						(cTRBTCF)->QTDE    := aTRBTCF[13]
						(cTRBTCF)->PESOR   := aTRBTCF[14]
						(cTRBTCF)->PESCUB  := aTRBTCF[15]
						(cTRBTCF)->VALOR   := aTRBTCF[16]
						(cTRBTCF)->VOLUME  := aTRBTCF[17]
						(cTRBTCF)->NRGRUP  := aTRBTCF[18]
						(cTRBTCF)->CDEMIT  := aTRBTCF[19]
						(cTRBTCF)->PEDROM  := aTRBTCF[20]
						(cTRBTCF)->PESPED  := aTRBTCF[21]
						(cTRBTCF)->QTDALT  := aTRBTCF[22]
						(cTRBTCF)->PRAZO   := GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"PRAZO")
						MsUnLock(cTRBTCF)
					Else
						AADD(aTRBTCF1,{	aTRBTCF[1],; 														//"NRCALC"
										aTRBTCF[2],;														//"CDCLFR"
										aTRBTCF[3],; 														//"CDTPOP"
										ALLTRIM(STR(GFEXFB_FRECCOUNT(lTabTemp,cTRBTCF, aTRBTCF1) + 1)),;	//"SEQ"   
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"DTVALI"),; 			//"DTVIGE"
										aTRBTCF[5],;								 						//"ITEM"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"EMIVIN"),; 			//"CDTRP" 
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"TABVIN"),; 			//"NRTAB"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG"),;				//"NRNEG"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV"),; 			//"CDFXTV"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPVC"),; 			//"CDTPVC"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA"),; 			//"NRROTA"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"QTFAIXA"),; 			//"QTCALC"
										aTRBTCF[13],; 														//"QTDE"
										aTRBTCF[14],; 														//"PESOR" 
										aTRBTCF[15],; 														//"PESCUB"
										aTRBTCF[22],; 														//"QTDALT"
										aTRBTCF[16],;														//"VALOR" 
										aTRBTCF[17],; 														//"VOLUME"
										aTRBTCF[18],; 														//"NRGRUP"
										aTRBTCF[19],; 														//"CDEMIT"
										aTRBTCF[20],; 														//"PEDROM"
										aTRBTCF[21],; 														//"PESPED"
										GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"PRAZO"),; 				//"PRAZO"
										"0"}) 																//"DELETE"
						GFEXFB_4IDX(5,.T.)
					EndIf
				EndIf

				AddToLog(CRLF + STR0091 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") + STR0067 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") + ;
								STR0068 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + STR0069 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") + ;
								STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") +; //"      *** Seleção finalizada -> Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
								STR0093 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC") + STR0094 + DTOC(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE")) + ;
								STR0095 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")) + ;
								STR0096 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"PRAZO")) +; //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "###"; Prazo(h) "
								STR0097 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VLFRT")) + CRLF) //"; Vl.Frete "
//								STR0096 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO")) +; //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "###"; Prazo(h) "
//								STR0097 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT")) + CRLF) //"; Vl.Frete "
			Else
				// Não tem tarifa, tabela invalida
				//AddErroCalc((cTRBTCF)->NRCALC, 8)
				//lError := .T.
				AddToLog(STR0098 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTRP")   + ;
						 STR0067 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRTAB")   + ;
						 STR0068 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG")   + ;
						 STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA")  + ;
						 STR0092 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV")  + ; //"      *** Foi encontrada tabela, mas não há tarifas para a mesma -> Transp. "###; Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
						 STR0093 + GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPVC") + ;
						 STR0094 + DTOC(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"DTVALI")) + ;
						 STR0095 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"QTFAIXA")) + CRLF) //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "

			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
			GFEXFB_8SKIP(lTabTemp, cTRBSIM, 3) //DbSkip()
		EndDo
	Next nX	// aRecnoTCF

	// Agrupa todos os TCFs do cálculo corrente
	GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
	GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
	if GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
		cChave  :=	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
		aAux    := {}
		aGrupos := {}
	EndIf
	While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
		if cChave !=	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + ;
						GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
			aAdd(aGrupos,aAux)
			aAux := {}
		EndIf
		aAdd(aAux,GFEXFB_GRECNO(lTabTemp, cTRBTCF, 5))
		cChave  := 	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + ;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")

		GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
	EndDo
	aAdd(aGrupos,aAux)

	// Retorna um array onde cada posição possui uma lista de recno's separados por virgula representando
	// as unidades de calculo que serão criadas
	aCombTCF := {}
	GFECombTCF(aCombTCF,aGrupos,1,"")

	// Salva o estado corrente da tabela cTRBUNC
	aAreaUNC := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(getArea())

	// Armazena os dados da unidade de calculo que serão utilizados mais a frente
	aTRBUNC := {GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"TIPO"),;
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU"),;
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"SEQTRE"),;
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"CHVGWU")}
	cNrCalc := 	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")		// Usado para guardar o calculo corrente

	// Converte os registros de TCF originais em uma lista de recno's separada por virgula
	cRecnoTCF := ""
	For nX := 1 to len(aRecnoTCF)
		cRecnoTCF += if(!Empty(cRecnoTCF),",","")+cValToChar(aRecnoTCF[nX])
	Next nX

	// Valida a lista de registros quanto a ter a mesma transportadora. Se não possuir, uma nova lista deve ser obtida
	If !ValCombTCF(cRecnoTCF)
		For nX := 1 to len(aCombTCF)
			if ValCombTCF(aCombTCF[nX])

				// Eliminar os TCFs anteriores
				aAux := StrTokArr(cRecnoTCF,",")
				For nY := 1 to len(aAux)
					GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
					GFEXFB_HGOTO(lTabTemp,cTRBTCF, 5, val(aAux[nY])) //dbGoTo(val(aAux[nY]))
					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					IF lTabTemp
						dbDelete()
					Else
						GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DELETE","1")
					EndIf
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
				Next nY
				cRecnoTCF := aCombTCF[nX]
				Exit
			EndIf
		Next nX
	EndIf

	// Criar as unidades de calculo com base nas combinações.
	// Manter a primeira combinação com as TCFs originais.
	For nX := 1 to len(aCombTCF)

		// Valida a combinação gerada, onde todos os TCFs devem ser do mesmo transportador
		If !ValCombTCF(aCombTCF[nX])
			Loop
		EndIf

		// Uma das combinações utilizará os registros originais de TCF, portanto não precisa fazer cópia
		if cRecnoTCF != aCombTCF[nX]
			// Cria um novo calculo
			If ltabTemp
				RecLock(cTRBUNC,.T.)
				(cTRBUNC)->NRCALC := STRZERO(++nNrUltCalc,6)
				(cTRBUNC)->VALTAB := .T.
				(cTRBUNC)->IDFRVI := "2"
				(cTRBUNC)->CALBAS := cNrCalc
				(cTRBUNC)->TIPO   := aTRBUNC[1]
				(cTRBUNC)->NRAGRU := aTRBUNC[2]
				(cTRBUNC)->SEQTRE := aTRBUNC[3]
				(cTRBUNC)->CHVGWU := aTRBUNC[4]
				MsUnLock(cTRBUNC)
			Else
				AADD(aTRBUNC2,{	STRZERO(++nNrUltCalc,6),; 								//"NRCALC"
								aTRBUNC[1],; 											//"TIPO"  
								Space(01),;  											//"FINALI"
								StoD("  \  \  "),;  									//"DTPREN"
								Space(05),;  											//"HRPREN"
								Space(01),;  											//"TPTRIB"
								0,;  													//"BASICM"
								0,;  													//"PCICMS"
								0,;  													//"VLICMS"
								0,;  													//"ICMRET"
								0,;  													//"BASISS"
								0,;  													//"PCISS" 
								0,;  													//"VLISS" 
								0,;  													//"BAPICO"
								0,;  													//"VLPIS" 
								0,;  													//"VLCOFI"
								0,;  													//"PCREIC"
								.T.,; 													//"VALTAB"
								aTRBUNC[2],; 											//"NRAGRU"
								"2",; 													//"IDFRVI"
								aTRBUNC[3],; 											//"SEQTRE"
								cNrCalc,; 												//"CALBAS"
								Space(01),; 											//"ADICIS"
								aTRBUNC[4],; 											//"CHVGWU"
								"0",;
								Space(6)})
			EndIf

			// Criar os registros de TCF da combinação e vincular ao novo calculo
			aAux := StrTokArr(aCombTCF[nX],",")
			For nY := 1 to len(aAux)
				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_HGOTO(lTabTemp,cTRBTCF, 5, val(aAux[nY])) //dbGoTo(val(aAux[nY]))

				if 	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") != cNrCalc .OR. ;
					ValorNaLista(ALLTRIM(STR(GFEXFB_GRECNO(lTabTemp, cTRBTCF, 5))), cRecnoTCF)
					// Cria uma copia do registro, atualizando o numero do calculo
					// Salva o registro corrente num array
					aTRBTCF := {GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"ITEM")  ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")  ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRGRUP"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDEMIT"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PEDROM"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESPED"),;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PRAZO") ,;
								GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT")}

					// Cria um novo TCF para corresponder à combinação indicada em aCombTCF
					if lTabTemp
						RecLock(cTRBTCF,.T.)
						(cTRBTCF)->NRCALC  := STRZERO(nNrUltCalc,6)
						(cTRBTCF)->SEQ     := ALLTRIM(STR((cTRBTCF)->(RecCount()) + 1))
						(cTRBTCF)->CDCLFR  := aTRBTCF[2]
						(cTRBTCF)->CDTPOP  := aTRBTCF[3]
						(cTRBTCF)->DTVIGE  := aTRBTCF[4]
						(cTRBTCF)->ITEM    := aTRBTCF[5]
						(cTRBTCF)->CDTRP   := aTRBTCF[6]
						(cTRBTCF)->NRTAB   := aTRBTCF[7]
						(cTRBTCF)->NRNEG   := aTRBTCF[8]
						(cTRBTCF)->CDFXTV  := aTRBTCF[9]
						(cTRBTCF)->CDTPVC  := aTRBTCF[10]
						(cTRBTCF)->NRROTA  := aTRBTCF[11]
						(cTRBTCF)->QTCALC  := aTRBTCF[12]
						(cTRBTCF)->QTDE    := aTRBTCF[13]
						(cTRBTCF)->PESOR   := aTRBTCF[14]
						(cTRBTCF)->PESCUB  := aTRBTCF[15]
						(cTRBTCF)->VALOR   := aTRBTCF[16]
						(cTRBTCF)->VOLUME  := aTRBTCF[17]
						(cTRBTCF)->NRGRUP  := aTRBTCF[18]
						(cTRBTCF)->CDEMIT  := aTRBTCF[19]
						(cTRBTCF)->PEDROM  := aTRBTCF[20]
						(cTRBTCF)->PESPED  := aTRBTCF[21]
						(cTRBTCF)->PRAZO   := aTRBTCF[22]
						(cTRBTCF)->QTDALT  := aTRBTCF[23]
						MsUnLock(cTRBTCF)
					Else
						AADD(aTRBTCF1,{	STRZERO(nNrUltCalc,6),; 										//"NRCALC"
										aTRBTCF[2],;													//"CDCLFR"
										aTRBTCF[3],; 													//"CDTPOP"
										AllTrim(Str(GFEXFB_FRECCOUNT(lTabTemp,cTRBTCF, aTRBTCF1) +1)),; //"SEQ"   
										aTRBTCF[4],; 													//"DTVIGE"
										aTRBTCF[5],; 													//"ITEM"  
										aTRBTCF[6],; 													//"CDTRP" 
										aTRBTCF[7],; 													//"NRTAB" 
										aTRBTCF[8],; 													//"NRNEG" 
										aTRBTCF[9],; 													//"CDFXTV"
										aTRBTCF[10],; 													//"CDTPVC"
										aTRBTCF[11],; 													//"NRROTA"
										aTRBTCF[12],; 													//"QTCALC"
										aTRBTCF[13],; 													//"QTDE"  
										aTRBTCF[14],; 													//"PESOR" 
										aTRBTCF[15],; 													//"PESCUB"
										aTRBTCF[23],; 													//"QTDALT"
										aTRBTCF[16],;													//"VALOR" 
										aTRBTCF[17],; 													//"VOLUME"
										aTRBTCF[18],; 													//"NRGRUP"
										aTRBTCF[19],; 													//"CDEMIT"
										aTRBTCF[20],; 													//"PEDROM"
										aTRBTCF[21],; 													//"PESPED"
										aTRBTCF[22],; 													//"PRAZO"
										"0"})																// DELETE
					EndIf
				Else // if !ALLTRIM(STR((cTRBTCF)->(Recno())))$cRecnoTCF
					// Ajusta o número de calculo do TCF que foi criado na simulação
					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC",STRZERO(nNrUltCalc,6))
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
				EndIf
			Next nY
		EndIf

		VldAplicPedUC(aCombTCF[nX], StrZero(nNrUltCalc,6), .F.)

	Next nX

	IF !lTabTemp
		aTRBTCF2 := aClone(aTRBTCF1)
		aTRBTCF1 := {}
		For nX := 1 to len(aTRBTCF2)
			if aTRBTCF2[nX,25] == "0"
				AADD(aTRBTCF1, {aTRBTCF2[nx,01], aTRBTCF2[nx,02], aTRBTCF2[nx,03], aTRBTCF2[nx,04], aTRBTCF2[nx,05], aTRBTCF2[nx,06], aTRBTCF2[nx,07],; 
								aTRBTCF2[nx,08], aTRBTCF2[nx,09], aTRBTCF2[nx,10], aTRBTCF2[nx,11], aTRBTCF2[nx,12], aTRBTCF2[nx,13], aTRBTCF2[nx,14],;
								aTRBTCF2[nx,15], aTRBTCF2[nx,16], aTRBTCF2[nx,17], aTRBTCF2[nx,18], aTRBTCF2[nx,19], aTRBTCF2[nx,20], aTRBTCF2[nx,21],;
								aTRBTCF2[nx,22], aTRBTCF2[nx,23], aTRBTCF2[nx,24], aTRBTCF2[nx,25]})
			EndIf
		Next Nx

		aSort(aTRBTCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
		IIF(aTRBTCF2==NIL,,aSize(aTRBTCF2,0))
		aTRBTCF2 := {}
	EndIf

	// Reposiciona no registro salvo antes da criação dos novos UNCs
	GFEXFB_ARESTAREA(lTabTemp,aAreaUNC,6) //RestArea(aAreaUNC) //cTRBUNC

Return NIL	// FIM GFECalcSim()


/*----------------------------------------------------------------------------
Verifica se um dado valor está contido na lista fornecida.
----------------------------------------------------------------------------*/
Static Function ValorNaLista(cValor,cLista)

	Local lTemValor := .F.
	Local aAux      := StrTokArr(cLista,",")
	Local nI        := 0

	For nI := 1 to len(aAux)
		if aAux[nI] == cValor
			lTemValor := .T.
			Exit
		EndIf
	Next nI

Return lTemValor


/*----------------------------------------------------------------------------
Verifica se a lista de registros da combinação possuem o mesmo transportador.
A lista foi gerada pela função GFECombTCF e contem os Recno's da tabela cTRBTCF
----------------------------------------------------------------------------*/
Static Function ValCombTCF(cLista)

	Local lIgual    := .T.
	Local nX        := 0
	Local aComb     := StrTokArr(cLista,",")
	Local aAreaTCF  := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(GetArea())
	Local cCdTrp    := ""

	If !Empty(aComb)
		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
		GFEXFB_HGOTO(lTabTemp,cTRBTCF, 5, val(aComb[1])) //dbGoTo(val(aComb[1]))
		cCdTrp := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")

		For nX := 2 to len(aComb)
			GFEXFB_HGOTO(lTabTemp,cTRBTCF, 5, val(aComb[nX])) //dbGoTo(val(aComb[nX]))
			if cCdTrp != GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")
				lIgual := .F.
				Exit
			EndIf
		Next nX
	Else
		lIgual := .F.
	Endif

	GFEXFB_ARESTAREA(lTabTemp, aAreaTCF, 5) //RestArea(aAreaTCF)

Return lIgual


/*----------------------------------------------------------------------------
Retorna o peso cubado para os itens de uma classificação de frete
Se a classificação estiver em branco, retorna o peso cubado para os itens do cálculo
----------------------------------------------------------------------------*/
Static Function GFEPesoCub(nFatorCub, cCdClFr, cNrCalc)

	Local nPesCub := 0
	Local aAreaTRE := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(GetArea())
	Local aAreaITE := GFEXFB_9GETAREA(lTabTemp, cTRBITE, 8) //(cTRBITE)->(GetArea())
	Local lCalcPc := SuperGetMv("MV_GFEOPC",.F.,"0") == "1" // Calcula o peso cubado

//	if nFatorCub == "" .OR. nFatorCub == nil
		//nFatorCub := 1
	//EndIf
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
	GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc}) //dbSeek(cNrCalc,.T.)
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. cNrCalc == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC")
		GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
		GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //dbSetOrder(01)
		GFEXFB_CSEEK(lTabTemp, cTRBITE, @aTRBITE1, 8,{	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")})

		//percorre todos os itens para calcular peso cubado
		While  !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") == GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDTPDC") .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") == GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"EMISDC") .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  == GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"SERDC")  .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   == GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRDC")

			// Quando a classificacao de frete não é informada à função, devem ser somados todos os itens do cálculo
			// Do contrário, somam-se apenas os itens com classificação de frete igual a informada
			If Empty(cCdClFr) .OR. GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR") == cCdClFr
				If GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC") == 0 .Or. lCalcPC // Sempre calcula o fator de cubagem por classificação independente do informado nos itens
					If GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME") > 0
						nPesCub += (GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME") * nFatorCub)
					EndIf
				Else
					nPesCub += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC")
				EndIf
			EndIf
			GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //(cTRBITE)->(dbSkip())
		EndDo
		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(dbSkip())
	EndDo

	// Início Ponto de Entrada Wetzel
	If ExistBlock("XGFEPESC")
		nPesCub := ExecBlock("XGFEPESC",.f.,.f.,{nPesCub,(cTRBITE),(cTRBTRE), cNrCalc, cCdClFr, @aTRBITE1,@aTRBTRE1})
	EndIf
	// Fim Ponto de Entrada Wetzel

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7) //RestArea(aAreaTRE)
	GFEXFB_ARESTAREA(lTabTemp,aAreaITE,8) //RestArea(aAreaITE)

Return nPesCub

/*----------------------------------------------------------------------------
Recursivamente, combina os elementos de aGrupos, armazenando os valores combinados
em aCombTCF
nNivel indica para função o limite da recursividade
cElem contem o valor parcial recebido do nível anterior
----------------------------------------------------------------------------*/
Static Function GFECombTCF(aCombTCF,aGrupos,nNivel,cElem)

	Local nI := 0

	if !Empty(cElem)
		cElem += ","
	EndIf

	for nI := 1 to len(aGrupos[nNivel])
		if nNivel = len(aGrupos)
			aAdd(aCombTCF,cElem+cValToChar(aGrupos[nNivel,nI]))	// Adiciona um elemento no array
		else
			GFECombTCF(aCombTCF,aGrupos,nNivel+1,cElem+cValToChar(aGrupos[nNivel,nI]))
		EndIf
	Next nI

Return NIL	// FIM GFECombTCF()


/*----------------------------------------------------------------------------
{Protheus.doc} CalcFrete
Calcula Frete.
Uso: GFECLCFRT

@sample CalcFrete()

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function CalcFrete()

	Local nX, nPos     // Variavel de uso geral
	Local aComponentes // Array com os componentes de frete calculados
	Local aParamComp   // Array que resume os parametros dos componentes
	Local aTaxa        // Array criado para armazenar os componentes de fretes que são taxas
	Local aInfoTab	   // Array contendo as informações de vinculo de uma tabela de frete
	Local cCdTrpBase, cNrTabBase
	Local aValores := {}
	Local cTxtLogAux
	// Previsao de entrega
	Local dDtSaida, cHrSaida, aPreDataHR[2]
	// Frete mínimo por entrega
	Local nVlFretMin, nVlFrtM, nVlCompMin, nVlFrComMin, nVlFrtOutros
	Local aNegMin	   // Array com os dados da negociacao selecionada para tratar o frete minimo
	// Pedágio por romaneio
	Local aCompPed, cCriRat, cAtrComp, nQtdeCalc, nQtdeMin
	Local lPesPedIgual
	Local cPedRomAnt, cPesPedAnt
	Local cNrCalcAnt, nVlMaiorPed
	Local nMaiorPerc, nPerc := 0, nRecMaior, nTotPed
	Local nQtde, nPesReal, nPesCub, nVolume, nVlMerc, nVlFrete
	local nVlFrMinT    //       Valor do frete Minimo da tarifa
	local nVlFrMinTMax // Maior Valor do frete Minimo da tarifa
	Local nQtdCalc, nPesRealCalc, nPesCubCalc, nVolCalc, nVlMerCalc, nQtdPesAlt
	Local lPedRomNeg := .T.
	Local aValCalc	   // Array contendo os valores acumulados por calculo, de peso, valor mercadoria, quantidade e volume
	// Frete Minimo por Romaneio
	Local lFreMinIgual, cFreMinAnt, lTpFreMinIgual, cTpFreMin, cTpFreMinAnt
	Local aFreteSemMin, nMaiorQtMin, nQtCalcRom, nMaiorFrtComMin
	Local aMaiorTarifa := Array(17)
	Local nTotFrtSemMin, lCompFreRom, cCompFrGar
	Local nFrtVlFret, nTotVlFrt, nVlFrtFx, nQtEntregas, nMul, nAdc, nQtdComp
	// Frete Viagem
	Local cFreVia, cTipVal, cQtdCal
	Local lFreViaIgual, lTipValIgual, lQtdCalIgual
	Local cFreViaAnt, cTipValAnt, cQtdCalAnt
	Local cNrCalcSel
	Local cCalcDtPrev	:= "" // Tipo do cálculo de Previsão de Entrega. 0=
	Local aCompMaior    //Armazena os valores dos componentes de frete viagem, com maior valor. Utilizado no rateio.
	Local nValCpt := 0       //Armazena os valores dos componentes de frete viagem, com maior valor, se forem encontrados no array aCompMaior
	// Diária por Romaneio
	Local aCompDia		// Contem os componentes de diária de cada cálculo. Estrutura igual à aTaxa
	Local aCompDiaTt    // Totaliza os valores do array aCompDia 
	Local aValDiaria	// Contem os maiores valores dos componentes de diária em cada trecho. [1] - Trecho, [2] - Componente, [3] - Valor
	Local aTotCalc		// Totaliza os valores do cálculo : [1] Nr. unid. calc., [2] Qtde. itens, [3] Valor merc., [4] Peso real, [5] Peso cub., [6] Vol. merc.
	Local aTotTre		// Totaliza os valores do trecho  : [1] Seq. Trecho, [2] Qtde. itens, [3] Valor merc., [4] Peso real, [5] Peso cub., [6] Vol. merc., [7] Qtde. calculos
	Local nPosCalc		// Variável auxiliar com a posição do cálculo no array
	Local nPosTre		// Variável auxiliar com a posição do trecho no array
	Local aTabPrazo[14]		// Valores para o cálculo da data de previsão pela tabela de prazos
	Local aRetTabPrazo[6]	// Retorno da data de previsão pela tabela de prazos
	Local cIDVLAG   := "1"
	Local cCEPO := ""
	Local cTotFre
	Local cBASIMP
	Local cBAPICO
	Local cFREMIN

	// Indica se os valores por romaneio serão aplicados
	// No caso de simulação geral (iTipoSim == 0) os valores por romaneio não são aplicados,
	// pois a rotina considera que todas as situações geradas pela simulação fazem parte de
	// um mesmo romaneio, o que não é verdade
	Local lAplicValRom := !(lSimulacao .AND. iTipoSim == 0)
	Local lAplicViag   := .T.

	Local aDBFAgr := GetStrAgr()[1]
	Local aDBFDoc := GetStrDoc()[1]
	Local aDBFGru := GetStrGrup()[1]
	Local aDBFUnc := GetStrUnc()[1]
	Local aDBFTcf := GetStrTcf()[1]
	Local aDBFTre := GetStrTre()[1]
	Local aDBFIte := GetStrIte()[1]
	Local aDBFCCF := GetStrCCF()[1]
	Local aDBFENT := GetStrENT()[1]

	Local aValFV  := {}
  Local aAreaCCF
  Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")
  Local cTpEntr
  If cTpLocEntr != "1"
  	cTpLocEntr := ""
  EndIf
	nQtde := nVlFretMin := nVlCompMin := nX := 0
	aTaxa        := {}
	aNegMin      := {}
	aComponentes := {}
	aValCalc     := {}
	aFreteSemMin := {}

	// TABELA TEMPORARIA DE VALORES PARA CALCULO DO PEDAGIO POR ROMANEIO
	IF lTabTemp
		cTRBPED := GFECriaTab(GetStrPED())
	Else
		aTRBPED := {}
		CTRBPED := ''
	EndIf

	AddToLog(CRLF + STR0100 + CRLF)           //"4. Calculando Valores de Frete..."
	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBAGRU, @aAgrFrt)) //(cTRBAGRU)->(RecCount()))
	EndIf

	// Para cada agrupador
	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //dbGoTop()
	While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //Eof()
		If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO") != "0" .and. GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO") != "" //If (cTRBAGRU)->ERRO != "0" .and. (cTRBAGRU)->ERRO != ""
			GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
			Loop
		EndIf
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(OemToAnsi(STR0101+AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")))) //"Agrupador "
		EndIf
		// Inicializa as variaveis do cálculo do pedágio para este agrupador
		lPesPedIgual := .T.
		cPedRomAnt   := cPesPedAnt   := ""
		aParamComp   := {}
		aCompMaior   := {}
		aCompPed     := {}
		aCompDia     := {}
		aCompDiaTt   := {}
		nVlFrMinT    := 0  //       Valor do frete Minimo da tarifa
		nVlFrMinTMai := 0  // Maior Valor do frete Minimo da tarifa

		// Inicializa as variáveis de frete mínimo por romaneio
		lFreMinIgual := lTpFreMinIgual := .T.
		cFreMinAnt   := cTpFreMinAnt   := ""
		lCompFreRom  := .T.
		nMaiorQtMin  := 0
		nQtCalcRom   := 0

		// Inicializa as variáveis de frete viagem
		lFreViaIgual := lTipValIgual := lQtdCalIgual := lAplicViag := .T.
		cFreViaAnt   := cTipValAnt   := cQtdCalAnt   := ""

		// Para cada unidade de calculo relacionada ao agrupador
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(02)
		GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
		While  !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. ;
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

			aTaxa := {}

			// Ajusta os trechos do calculo base, vinculando-os temporariamente ao calculo corrente
			If lSimulacao .AND. iTipoSim == 0
				GFEAjusTre(.T.)	// .T. - Vincula o trecho ao cálculo simulado corrente, .F. - Retorna o trecho ao calculo original
			EndIf

			// Verifica as tabelas do calculo de frete
			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)

			While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

				AddToLog(CRLF + STR0102 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + STR0054 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0055 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + CRLF + CRLF) //"  # Processando Unid.Cálculo "###"; Class.Frete "###"; Tp.Oper. "

				dbSelectArea("GVA")
				dbSetOrder(01)
				dbSeek(xFilial("GVA")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))

				/************************************************/
				/*****      CALCULO DOS COMPONENTES         *****/
				/************************************************/
				if UsaArrayTab()
					// Calcula os componentes de frete usando os dados do array aTabelaFrt
					aComponentes := GFECalcTabInf(	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),; // Unidade de calculo
													GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),; // Classificacao de frete
													GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),; // Tipo de operacao
													GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC"),; // Quantidade para calculo
													@nVlFretMin)		  // Valor do frete minimo, que sera atualizado pela função
				Else
					aComponentes := GFECalcComp(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),; // Unidade de calculo
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;	// Classificacao de frete
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;	// Tipo de operacao
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),;	// Código do transportador
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"),;	// Numero da tabela
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),;	// Numero da negociacao
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),;	// Codigo da faixa/tipo de veiculo
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),;	// Numero da rota
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),;	// Código do tipo de veiculo
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC"),; // Quantidade para calculo
												@nVlFretMin,;		// Valor do frete minimo, que sera atualizado pela função
												@aNegMin)           // Contem a negociacao para tratar frete minimo, será atualizada pela função
				EndIf

				// Retorna informações de vinculo da tabela de frete
				aInfoTab   := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))
				cCdTrpBase := aInfoTab[2]
				cNrTabBase := aInfoTab[3]

				cTpLota    := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_TPLOTA")
				cAtrFai    := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_ATRFAI")
				cUniFai    := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_UNIFAI")
				cUniCal    := Posicione("GV7",1,xFilial("GV7")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),"GV7_UNICAL")
				nQtdeMin   := Posicione("GV6",1,xFilial("GV6")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),"GV6_QTMIN")
				cCalcDtPrev:= Posicione("GV6",1,xFilial("GV6")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),"GV6_CONSPZ")
				cCompFrGar := Posicione("GV6",1,xFilial("GV6")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),"GV6_COMFRG")

				// Frete Viagem
				cFreVia := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_FREVIA")
				cTipVal := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_TIPVAL")
				cQtdCal := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_QTDCAL")

				/************************************************/
				/*****         PEDAGIO POR ROMANEIO         *****/
				/************************************************/
				// Atribui a forma de cálculo do pedágio usada na negociacao
				GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PEDROM",Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_PEDROM"))
				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESPED",Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_PESPED"))
				GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)

				// Considera apenas cálculos do transportador do romaneio
				If GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

					// Identifica se uma das negociacoes usadas considera peso para pedagio de forma diferente das demais
					If GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESPED") != cPesPedAnt .AND. cPesPedAnt != ""
						lPesPedIgual := .F.
					EndIf

					cPedRomAnt := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PEDROM")
					cPesPedAnt := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESPED")

					// Acumular valores para o cálculo do pedágio por romaneio
					if lTabTemp
						RecLock(cTRBPED,.T.)
						(cTRBPED)->NRCALC  := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
						(cTRBPED)->CDCLFR  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
						(cTRBPED)->CDTPOP  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
						(cTRBPED)->CDTRP   := cCdTrpBase
						(cTRBPED)->NRTAB   := cNrTabBase
						(cTRBPED)->NRNEG   := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")
						(cTRBPED)->TPLOTA  := cTpLota
						(cTRBPED)->CDFXTV  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")
						(cTRBPED)->CDTPVC  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC")
						(cTRBPED)->ATRFAI  := cAtrFai
						(cTRBPED)->UNIFAI  := cUniFai
						(cTRBPED)->UNICAL  := cUniCal
						(cTRBPED)->NRROTA  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA")
						(cTRBPED)->QTDE    := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
						(cTRBPED)->PESOR   := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
						(cTRBPED)->PESCUB  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
						(cTRBPED)->QTDALT  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT")
						(cTRBPED)->VALOR   := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
						(cTRBPED)->VOLUME  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
						(cTRBPED)->QTCALC  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")
						MsUnLock(cTRBPED)
					Else
						aAdd(aTRBPED,{	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),; 
										cCdTrpBase,; 
										cNrTabBase,; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),; 
										cTpLota,; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),; 
										cAtrFai,; 
										cUniFai,; 
										cUniCal,; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),; 
										0,; 
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC"),; 
										Space(20)})					
					EndIf
				EndIf

				/************************************************/
				/*****      FRETE MINIMO POR ROMANEIO       *****/
				/************************************************/
				// Verifica se todas as tabelas utilizam frete minimo por romaneio
				If Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_FREROM") != cFreMinAnt .AND. cFreMinAnt != ""
					lFreMinIgual := .F.
				EndIf
				cFreMinAnt := Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_FREROM")

				// TODO: Verificação do atributo de calculo e da unidade de medida, efetuando conversão quando necessário
				nQtCalcRom += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")

				// Verifica a quantidade mínima da tarifa, salvando a maior
				nMaiorQtMin := MAX(nQtdeMin, nMaiorQtMin)

				nVlFrMinT    := Posicione("GV6",1,xFilial("GV6")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),"GV6_FRMIN")
				if nVlFrMinT > nVlFrMinTMai
					nVlFrMinTMai := nVlFrMinT
				EndIf
				// Verifica o tipo de frete minimo por romaneio
				If nQtdeMin   > 0 .AND.;
				nVlFrMinT == 0 .AND.;
				Empty(cCompFrGar)	// Componente Frete Garantia
					cTpFreMin := "2"	// 2-Quantidade
				Else
					cTpFreMin := "1" 	// 1-Valor
				EndIf

				If cTpFreMin != cTpFreMinAnt .AND. cTpFreMinAnt != ""
					lTpFreMinIgual := .F.
				EndIf
				cTpFreMinAnt := cTpFreMin

				/************************************************/
				/*****             FRETE VIAGEM             *****/
				/************************************************/
				// Considerar somente o trecho do transportador do romaneio
				If GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

					If cFreVia != cFreViaAnt .AND. cFreViaAnt != ""
						lFreViaIgual := .F.
					EndIf
					cFreViaAnt := cFreVia

					If cTipVal != cTipValAnt .AND. cTipValAnt != ""
						lTipValIgual := .F.
					EndIf
					cTipValAnt := cTipVal

					If cQtdCal != cQtdCalAnt .AND. cQtdCalAnt != ""
						lQtdCalIgual := .F.
					EndIf
					cQtdCalAnt := cQtdCal
				EndIf

				/************************************************/
				/*****       GRAVACAO DOS COMPONENTES       *****/
				/************************************************/
				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				For nX := 1 to len(aComponentes)

					// Gravar os componentes calculados
					if lTabTemp
						RecLock(cTRBCCF,.T.)
						(cTRBCCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")
						(cTRBCCF)->CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
						(cTRBCCF)->CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
						(cTRBCCF)->SEQ    := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"SEQ")
						(cTRBCCF)->CDCOMP := aComponentes[nX,_CDCOMP]
						(cTRBCCF)->CATVAL := aComponentes[nX,_CATVAL]
						(cTRBCCF)->VALOR  := aComponentes[nX,_VALOR]
						(cTRBCCF)->QTDE   := aComponentes[nX,_QTDE]
						(cTRBCCF)->TOTFRE := aComponentes[nX,_TOTFRE]
						(cTRBCCF)->BASIMP := aComponentes[nX,_BASIMP]
						(cTRBCCF)->BAPICO := aComponentes[nX,_BAPICO]
						(cTRBCCF)->FREMIN := aComponentes[nX,_FREMIN]
						(cTRBCCF)->IDMIN  := "2"
						MsUnLock(cTRBCCF)
					Else
						aAdd(aTRBCCF1,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
										GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"SEQ"),;
										aComponentes[nX,_CDCOMP],;
										aComponentes[nX,_CATVAL],;
										aComponentes[nX,_QTDE],;
										aComponentes[nX,_VALOR],;
										aComponentes[nX,_TOTFRE],;
										aComponentes[nX,_BASIMP],;
										aComponentes[nX,_BAPICO],;
										aComponentes[nX,_FREMIN],;
										"2",;
										0,;
										"0",;
										Space(6)})
					EndIf

					// Obter o componente de pedagio. Será usado posteriormente no cálculo do pedágio por romaneio
					If aComponentes[nX,_CATVAL] == "4" .AND. GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
						GFEXFB_IBOTTOM(lTabTemp, cTRBPED, @aTRBPED, 10)
						GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.) //RecLock(cTRBPED,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP",aComponentes[nX,_CDCOMP])
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED) //MsUnLock(cTRBPED)

						// Guarda o componente para utilizar no rateio do pedagio por romaneio
						If Empty(aCompPed)
							aCompPed := aComponentes[nX]
						EndIf
					EndIf

					// Quando Frete Mínimo por Romaneio, todos os componentes da negociação devem ser considerados no frete mínimo.
					// Exceção: componente usado para frete garantia
					If Posicione("GV9",1,xFilial("GV9")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),"GV9_FREROM") == "1" .AND. ;
						aComponentes[nX,_FREMIN] == "2" .AND.;
						aComponentes[nX,_CDCOMP] != cCompFrGar 
						lCompFreRom := .F.
					EndIf

					// Adiciona o componente no array de parametros, prevalecendo os parametros ativos
					GFEParamComp({	aComponentes[nX,_CDCOMP], ;
									aComponentes[nX,_TOTFRE], ;
									aComponentes[nX,_BASIMP], ;
									aComponentes[nX,_BAPICO], ;
									aComponentes[nX,_FREMIN], ;
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")},@aParamComp)

				Next nX
				
				if !lTabTemp
					aTRBCCF2 := aClone(aTRBCCF1)
					aTRBCCF3 := aClone(aTRBCCF1)
					aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
					aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
					aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
				EndIf

				/************************************************/
				/*****Busca a data\hora prevista de entrega *****/
				/************************************************/
				dbSelectArea("GWN")
				dbSetOrder(01)
				If dbSeek(xFilial("GWN")+GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"))
					If GFEVerCmpo({"GWN_CEPO"})
						cCEPO := GWN->GWN_CEPO
					EndIf
					If !Empty(GWN->GWN_DTSAI) .and. !Empty(GWN->GWN_HRSAI)
						dDtSaida := GWN->GWN_DTSAI
						cHrSaida := GWN->GWN_HRSAI
					Else
						dDtSaida := DDatabase
						cHrSaida := TIME()
					EndIf
				Else
					dDtSaida := DDatabase
					cHrSaida := TIME()
				EndIf

				aTabPrazo[1] := ""
				aTabPrazo[2] := ""
				aTabPrazo[3] := ""
				aTabPrazo[4] := ""
				aTabPrazo[5] := ""
				aTabPrazo[6] := ""
				aTabPrazo[7] := ""
				aTabPrazo[8] := ""
				aTabPrazo[9] := ""
				aTabPrazo[10] := ""
				aTabPrazo[11] := .F.
				aTabPrazo[12] := ""
				aTabPrazo[13] := ""
				aTabPrazo[14] := ""

				// Data Previsão - Tabela de Prazos
				If cCalcDtPrev == "0"
					AddToLog("    # Data Previsão calculada pela Tabela de Prazos." + CRLF)
					SaveLog()
					dbSelectArea("GV8")
					dbSetOrder(1)
					If dbSeek(xFilial("GV8") + cCdTrpBase + cNrTabBase + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"))
						If lSimulacao
							aTabPrazo[7] := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPOP")
							aTabPrazo[8] := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPVC")

							//Posiciona na tabela de grupos de entrega
							GFEXFB_1AREA(.F.,, @aTRBGRB1)
							GFEXFB_BORDER(.F.,,03,4) //dbSetOrder(03)
							If GFEXFB_CSEEK(.F.,, @aTRBGRB1, 4,{GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRGRUP")}) //dbSeek((cTRBTCF)->NRGRUP)
								GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
								GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
								If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCarg, 1,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt , 0,"NRAGRU"), ;
																				 GFEXFB_5CMP(.F.     ,         , @aTRBGRB1, 4,"CDTPDC"), ;
																				 GFEXFB_5CMP(.F.     ,         , @aTRBGRB1, 4,"EMISDC"), ;
																				 GFEXFB_5CMP(.F.     ,         , @aTRBGRB1, 4,"SERDC" ) , ;
																				 GFEXFB_5CMP(.F.     ,         , @aTRBGRB1, 4,"NRDC"  )}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")+CDTPDC+EMISDC+SERDC+NRDC)
									aTabPrazo[1]:= GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDREM")
									aTabPrazo[2]:= GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDDEST")
								EndIf

								GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
								GFEXFB_BORDER(lTabTemp,cTRBTRE,02,7) //dbSetOrder(02)
								if GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE2, 7,{GFEXFB_5CMP(.F.     ,        , @aTRBGRB1, 4,"CDTPDC"	), ;
																				 		GFEXFB_5CMP(.F.     ,        , @aTRBGRB1, 4,"EMISDC"	), ;
																				 		GFEXFB_5CMP(.F.     ,        , @aTRBGRB1, 4,"SERDC"	), ;
																				 		GFEXFB_5CMP(.F.     ,        , @aTRBGRB1, 4,"NRDC"	), ;
																				 		GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE")})
									aTabPrazo[3] := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"ORIGEM")
									aTabPrazo[4] := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"DESTIN")
									aTabPrazo[5] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")
									aTabPrazo[6] := POSICIONE("GU3", 1, xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"), "GU3_CDGRGL")
									aTabPrazo[9] := POSICIONE("GU3", 1, xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTRP"), "GU3_MODAL")
								EndIf
							EndIf
						Else
							dbSelectArea("GWU")
							dbSetOrder(1)
							If dbSeek(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CHVGWU"))
								aTabPrazo := GFEPrazoTre(GWU->GWU_FILIAL, GWU->GWU_CDTPDC, GWU->GWU_EMISDC, GWU->GWU_SERDC, GWU->GWU_NRDC, GWU->GWU_SEQ)
								If aTabPrazo[11] == .F.
									AddToLog("    *** Erro ao carregar dados da rota. Motivo: " + aTabPrazo[12] + CRLF)
									SaveLog()
								EndIf
							Else
								AddToLog("    *** Rota não encontrada. Chave: " + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CHVGWU") + CRLF)
								SaveLog()
							EndIf

							aTabPrazo[7]	:= GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")	// Tipo Operação

							// Se o tipo de veículo não for informado no trecho, busca do Romaneio
							If Empty(aTabPrazo[8])
								aTabPrazo[8]	:= GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC")	// Tipo Veículo
							EndIf
						EndIf

						// Classificação de Frete
						aTabPrazo[10] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")

						//////// CEP DE/ORIGEM ////////
						aTabPrazo[13] := cCEPO
						If Empty(aTabPrazo[13])
							aTabPrazo[13] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[1],"GU3_CEP")
						EndIf
						//////// CEP DE/ORIGEM ////////

						//////// CEP PARA/DESTINO ////////
						If !Empty(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CEPD"))
							aTabPrazo[14] := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CEPD")
						ElseIf !Empty(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTCEP"))
							aTabPrazo[14] := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"ENTCEP")
						Else
							aTabPrazo[14] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[2],"GU3_CEP")
						EndIf
						//////// CEP PARA/DESTINO ////////

						AddToLog("      Informações da rota: " + CRLF)
						AddToLog("        > Remetente.....: " + aTabPrazo[01] + CRLF)
						AddToLog("        > Destinatário..: " + aTabPrazo[02] + CRLF)
						AddToLog("        > Cidade Origem.: " + aTabPrazo[03] + CRLF)
						AddToLog("        > Cidade Destino: " + aTabPrazo[04] + CRLF)
						AddToLog("        > Transportador.: " + aTabPrazo[05] + CRLF)
						AddToLog("        > Grupo. Transp.: " + aTabPrazo[06] + CRLF)
						AddToLog("        > Tipo Operação.: " + aTabPrazo[07] + CRLF)
						AddToLog("        > Tipo Veículo..: " + aTabPrazo[08] + CRLF)
						AddToLog("        > Modal. Transp.: " + aTabPrazo[09] + CRLF)
						AddToLog("        > Class. Frete..: " + aTabPrazo[10] + CRLF)
						AddToLog("        > CEP Origem....: " + aTabPrazo[13] + CRLF)
						AddToLog("        > CEP Destino...: " + aTabPrazo[14] + CRLF)
						SaveLog()

						// Calcula o prazo de entrega com a tabela de prazos de acordo com o critério de aTabPrazo
						aRetTabPrazo := GFETabPrazo(aTabPrazo, dDtSaida, cHrSaida)

						If aRetTabPrazo[5] == .T.
							AddToLog("      Tabela de Prazos escolhida.: " + cValToChar(aRetTabPrazo[3]) + CRLF)
							If !Empty(aRetTabPrazo[6])
								AddToLog("      *** Warning: " + cValToChar(aRetTabPrazo[6]) + CRLF)
							EndIf

							AddToLog("        > Data de referência.........: " + cValToChar(dDtSaida) + CRLF)
							AddToLog("        > Hora de referência.........: " + cValToChar(cHrSaida) + CRLF)
							AddToLog("      Data de Previsão de Entrega: " + cValToChar(aRetTabPrazo[1]) + CRLF)
							AddToLog("      Hora de Previsão de Entrega: " + cValToChar(aRetTabPrazo[2]) + CRLF)

							GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN",aRetTabPrazo[1])
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"HRPREN",aRetTabPrazo[2])
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
						Else
							AddToLog("    *** Erro ao calcular data de previsão pela tabela de prazos. Motivo: " + aRetTabPrazo[6] + CRLF)
						EndIf
					EndIf
				EndIf

				// Data Previsão - Tarifa
				If cCalcDtPrev == "1"
					AddToLog("    # Data Previsão calculada pela Tarifa." + CRLF + CRLF)
					aPreDataHR := PrevDtEnt(dDtSaida, cHrSaida, cCdTrpBase, cNrTabBase, GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"), GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"), GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"))

					If aPreDataHR[3]
						// Deve gravar a data mais distante dentre as negociacoes
						If Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN")) .OR. ;
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN") < aPreDataHR[1] .OR. ;
							(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN") == aPreDataHR[1] .AND. ;
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"HRPREN") < aPreDataHR[2]) .Or. ;
							(aPreDataHR[1] < DDATABASE .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN") == aPreDataHR[1] .AND. ;
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"HRPREN") < aPreDataHR[2] )
							AddToLog("    -> Data Previsão:" + cValToChar(aPreDataHR[1]) + CRLF)
							AddToLog("    -> Hora Previsão:" + cValToChar(aPreDataHR[2]) + CRLF)

							GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DTPREN",aPreDataHR[1])
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"HRPREN",aPreDataHR[2])
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)

						EndIf
					Else
						AddToLog("    * * * ATENÇÃO Não foi possivel calcular a data da fatura corretamente pois não existe calendário cadastrado após " +cValToChar(aPreDataHR[1])+"."+  CRLF +"          Para que o cálculo da data da fatura seja feito usando dias úteis, como parametrizado na tabela de frete, por favor cadastre um calendário do transportador." +  CRLF)
					EndIf
				EndIf

				// Data Previsão - Não calcular
				If cCalcDtPrev == "2"
					AddToLog("    # Data Previsão parametrizada para não calcular." + CRLF)
				EndIf

				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
			EndDo // Tabelas do cálculo de frete cTRBPED 
			
			if !lTabTemp
				aSort(aTRBPED  ,,,{|x,y| x[01]+x[02]+x[03]      < y[01]+y[02]+y[03]})
			EndIf

			// Registra o valor do frete sem o minimo e o valor do frete minimo, para utilizar no frete minimo por romaneio
			aValores      := GFEVlBasComp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), aParamComp)
			aAdd(aFreteSemMin,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),;                              // Nr. da Unidade de cálculo
								aValores[1],; // Valor de Frete sem mínimo
								0,;                                              // Valor de frete c/ mínimo - será atualizado a seguir
								nVlFretMin,;                                     // Valor do frete mínimo
								aValores[4]})                                    // Valor que não faz parte do frete mínimo configurado na negociação

			/***********************************************/
			/********   CALCULO DO FRETE MINIMO    *********/
			/***********************************************/
			If cFreMinAnt == "2"
				AddToLog(CRLF + STR0115 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + CRLF + CRLF) //"  # Verificando frete minimo da unid. calculo "
				AddToLog(STR0116 + cValToChar(nVlFretMin) + CRLF)     //"    Frete mínimo selecionado: "
				nVlFrtM := nVlFretMin
				If Len(aNegMin) > 0
					AddToLog(STR0117 + aNegMin[1] + STR0118 + aNegMin[2] + STR0068 + aNegMin[3] + CRLF) //"    Negociacao selecionada: Transp. "###"; Nr.Tab. "###"; Negoc. "

					// Percorrer todos os componentes da unidade de cálculo, somar os que são considerados no frete minimo e comparar com o frete minimo selecionado
					// Se o minimo selecionado for maior que a soma dos componentes, efetuar o tratamento conforme parametrização da negociação
					nVlCompMin := GFEVlBasComp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),aParamComp)[4]
					If nVlCompMin > 0 .And. nVlCompMin < nVlFretMin

						AddToLog(STR0119 + cValToChar(nVlFretMin) + STR0120 + cValToChar(nVlCompMin) + STR0121 + CRLF) //"    Frete minimo ("###") maior que o valor base para comparacao ("###"). Aplicando tratamento..."

						dbSelectArea("GV9")
						dbSetOrder(1)
						If dbSeek(xFilial("GV9") + aNegMin[1] + aNegMin[2] + aNegMin[3])

							AddToLog(STR0123 + AllTrim(GFEFldInfo("GV9_DIFMIN",GV9->GV9_DIFMIN,2)) + STR0122 + AllTrim(GV9->GV9_COMMIN) + CRLF) //"    Gravar ### no componente ###

							nVlFrComMin  := 0
							nVlFrtOutros := 0
							nQtdComp     := 0

							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF2) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(2)
							GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF2, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
							While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF2, 9) .AND. ;
									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

								// O array aParamComp contem os componentes e seus parametros de totalizacao de frete, imposto e comparacao do frete minimo
								nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRCALC")})

								If GV9->GV9_COMMIN == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP") .And. AllTrim(Posicione("GV2", 1, xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP"), "GV2_ATRCAL")) == "9"
									nQtdComp++
								EndIf

								// Caso o componente exista no array, verifica se o mesmo é considerado na comparacao do frete minimo
								IF nPos > 0	.AND. aParamComp[nPos,5] == "1"

									// Acumula para ratear o frete minimo entre todos os componentes correspondentes
									If GV9->GV9_COMMIN == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP")
										nVlFrComMin += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")
									EndIf

									AddToLog(Space(6) + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP")) + STR0127 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")) + CRLF) //"###" considera na comparação frete mínimo. Valor: "

									// Desconta o valor do componente do frete minimo. O saldo final será a diferença entre o frete calculado e frete minimo
									nVlFretMin -= GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")

									IF  GV9->GV9_DIFMIN == "2" .AND.; // 1-Gravar a diferença, 2-Gravar total
									GV9->GV9_COMMIN != GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP")

										// Totaliza o valor dos componentes para somar ao componente
										// que receberá o valor total do frete mínimo
										nVlFrtOutros += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")

										// Elimina os demais componentes, deixando apenas o componente que receberá o valor total
										GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
										If lTabTemp
											dbDelete()
										Else
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"DELETE","1")
										EndIf
										GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
									EndIf
								Else
									AddToLog(Space(6) + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP")) + STR0128 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")) + CRLF)	 //"###" NÂO considera na comparação frete mínimo. Valor: "
								EndIf
								GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF2) //dbSelectArea(cTRBCCF)
								GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
							EndDo

							if !lTabTemp
								aTRBCCF1 := {}
								For nX := 1 to len(aTRBCCF2)
									if aTRBCCF2[nX,15] == "0"
										AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
														aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
														aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
									EndIf
								Next Nx
								aTRBCCF2 := aClone(aTRBCCF1)
								//aTRBCCF3 := aClone(aTRBCCF1)
								//aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
								aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
								//aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
							EndIf

							// Grava o saldo (diferenca) no componente indicado na negociação
							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF2) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(02)
							if GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF2, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), GV9->GV9_COMMIN}) //dbSeek()

								nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRCALC")})

								AddToLog(STR0129 + cValToChar(nVlFretMin) + STR0130 + AllTrim(GV9->GV9_COMMIN) + CRLF) //"    Somando frete mínimo ("###") ao componente "

								While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF2, 9) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP") == GV9->GV9_COMMIN

									AddToLog(Space(6) + STR0131 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCLFR") + ;
														STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDTPOP") + CRLF) //"Class. Frete "###", Tipo Oper. "

									GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)

									IF  GV9->GV9_DIFMIN == "2" // 1-Gravar a diferença, 2-Gravar total
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR",nVlFrtM)
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI",nVlFrtM)
									else
										// Acrescenta o valor dos outros componentes no componente frete mínimo
										// antes deste receber o rateio da diferença
										// Como o valor do componente foi alterado, é necessário ajustar o valor total usado para
										// rateio do frete mínimo, somando o valor dos outros componentes ao valor de frete com mínimo
										If nVlFrtOutros > 0
											If nQtdComp > 0 .And. nVlFrComMin == 0
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR",(nVlFrtOutros / nQtdComp))
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI",(nVlFretMin / nQtdComp))
											Else
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR" ,(nVlFrtOutros * (GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR") / nVlFrComMin)))
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI",(nVlFretMin * (GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR") / (nVlFrComMin + nVlFrtOutros))))
											EndIf
										Else
											If nQtdComp > 0 .And. nVlFrComMin == 0
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI",nVlFretMin / nQtdComp)
											Else
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI",(nVlFretMin * (GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR") / nVlFrComMin)))
											EndIf
										EndIf

										If aParamComp[nPos,5] == "1"
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR",(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI")))
										Else
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR",GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI"))
										EndIf
									EndIf

									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"IDMIN","1")

									GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)

									AddToLog(Space(8) + STR0132 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR") - GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI")) + CRLF) //" Frete normal: "
									AddToLog(Space(8) + STR0133 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VLFRMI")) + CRLF) //" Frete mínimo: "
									AddToLog(Space(8) + STR0134 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"VALOR")) + CRLF) //" Frete total : "

									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( dbSkip() )

								EndDo
							Else

								nVlFretMin += nVlFrtOutros

								AddToLog(STR0135 + AllTrim(GV9->GV9_COMMIN) + STR0136 + cValToChar(nVlFretMin) + ")" + CRLF) //"    Incluindo componente "###" com o valor do frete mínimo ("

								nQtde := 0
								GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
								GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
								if GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRCALC"), ;
																				 GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCLFR"), ;
																				 GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDTPOP")}) //dbSeek((cTRBCCF)->NRCALC+(cTRBCCF)->CDCLFR+(cTRBCCF)->CDTPOP)
									dbSelectArea("GV2")
									dbSetOrder(01)
									dbSeek(xFilial("GV2")+GV9->GV9_COMMIN)
									cIDVLAG := "1"
									If (GV2->GV2_CATVAL == "4") .OR. (GV2->GV2_IDVLRC == "2")
										cIDVLAG := "1"
									Else
										If GV2->( FieldPos("GV2_IDVLAG") ) > 0
											cIDVLAG := GV2->GV2_IDVLAG
										EndIf
									EndIf
									// Retorna a quantidade para calculo do novo componente
									nQtde := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
														GV2->GV2_ATRCAL,;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
														GV9->GV9_QTKGM3,;
														,;
														,;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
														0,;
														cIDVLAG,;
														GetTpEntr( cTpLocEntr,cIDVLAG),;
														GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRLCENT"))
								EndIf
								
								cTotFre := "1"
								cBASIMP := "1"
								cBAPICO := "1"
								cFREMIN := "2"

								if lTabTemp
									RecLock(cTRBCCF, .T.)
									(cTRBCCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
									(cTRBCCF)->CDCOMP := GV9->GV9_COMMIN
									(cTRBCCF)->CATVAL := AllTrim(Posicione("GV2",1,xFilial("GV2")+GV9->GV9_COMMIN,"GV2_CATVAL"))
									(cTRBCCF)->VLFRMI := nVlFretMin - nVlCompMin
									(cTRBCCF)->VALOR  := nVlFretMin
									(cTRBCCF)->QTDE   := nQtde
									(cTRBCCF)->TOTFRE := cTotFre
									(cTRBCCF)->BASIMP := cBASIMP
									(cTRBCCF)->BAPICO := cBAPICO
									(cTRBCCF)->FREMIN := cFREMIN
									(cTRBCCF)->IDMIN  := "1"
									MsUnLock(cTRBCCF)
								Else
									aAdd(aTRBCCF2,{	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),;
													Space(04),;
													Space(10),;
													Space(04),;
													GV9->GV9_COMMIN,;
													AllTrim(Posicione("GV2",1,xFilial("GV2")+GV9->GV9_COMMIN,"GV2_CATVAL")),;
													nQtde,;
													nVlFretMin,;
													cTOTFRE,; 
													cBASIMP,; 
													cBAPICO,; 
													cFREMIN,; 
													"1",;
													0,;
													"0",;
													Space(6)})
								EndIf
								// Adiciona o componente no array de parametros, prevalecendo os parametros ativos
								GFEParamComp({GV9->GV9_COMMIN,;
											  cTotFre,;
											  cBASIMP,;
											  cBAPICO,;
											  cFREMIN,;
											  GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")},;
											  @aParamComp)
							EndIf

							if !lTabTemp
								aTRBCCF1 := aClone(aTRBCCF2)
								//aTRBCCF3 := aClone(aTRBCCF1)
								aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
								//aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
								//aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
							EndIf
							/*******************************************************
							********* RECÁLCULO FRETE SOBRE VALOR DO FRETE *********
							*******************************************************/

							AddToLog("    # Recalculando componentes que calculam sobre o valor frete após aplicação do frete mínimo." + CRLF + CRLF) //"    # Verificando taxas da unidade de cálculo "

							nFrtVlFret := 0

							GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
							GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->( dbSetOrder(1) )
							GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTCF)->( dbSeek((cTRBUNC)->NRCALC) )
							While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

								aInfoTab := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))

								GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
								GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(1) )
								GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") ,;
																				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") ,;
																				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")})
								While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
								 

									dbSelectArea("GV9")
									GV9->( dbSetOrder(1) )
									If GV9->( dbSeek(xFilial("GV9") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )

										nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})

										If nPos > 0	.AND. ;
											aParamComp[nPos][2] == "1" .And. ;
											(AllTrim(Posicione("GV2", 1, xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"), "GV2_ATRCAL")) != "9" .Or. ;
											GV9->GV9_COMMIN == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .And. ;
											AllTrim(Posicione("GV2", 1, xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"), "GV2_ATRCAL")) == "9")

											nFrtVlFret += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")

										EndIf

									EndIf

									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( dbSkip() )

								EndDo

								GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( dbSkip() )

							EndDo

							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(1) )
							GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), Space(4), Space(10)})
							
							While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. ;
									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .AND. ;
									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == Space(4) .AND. ;
									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == Space(10)
									

								nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})

								If nPos > 0	.AND. aParamComp[nPos][2] == "1" .And. ;
								AllTrim(Posicione("GV2", 1, xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"), "GV2_ATRCAL")) != "9"

									nFrtVlFret += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")

								EndIf

								GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( dbSkip() )

							EndDo

							nTotVlFrt := nFrtVlFret

							AddToLog("      Valor Total do Frete após aplicação do frete mínimo: " + cValToChar(nTotVlFrt) + CRLF + CRLF) //"      Valor Total do Frete após aplicação do frete mínimo: "

							GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
							GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->( dbSetOrder(1) )
							GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTCF)->( dbSeek((cTRBUNC)->NRCALC) )
							While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

								aInfoTab := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))

								GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
								GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(1) )
								GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{	GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") ,;
																				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") ,;
																				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")})
								
								While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == ;
								GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")

									If AllTrim(Posicione("GV2", 1, xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"), "GV2_ATRCAL")) == "9"

										If aInfoTab[1]

											dbSelectArea("GVB")
											dbSetOrder(01)
											If dbSeek(xFilial("GVB") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"))
												nMul := GVB->GVB_VLMULT
												nAdc := GVB->GVB_VLADIC
											Else
												nMul := aInfoTab[4]
												nAdc := aInfoTab[5]
											EndIf

										EndIf

										dbSelectArea("GV9")
										GV9->( dbSetOrder(1) )
										If GV9->( dbSeek(xFilial("GV9") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )

											dbSelectArea("GV1")
											dbSetOrder(1)
											If dbSeek(xFilial("GV1")+ aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"))

												GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF, .F.)
												If GV9->GV9_COMMIN == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")
													GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + GFEVlComp({GV1->GV1_CDCOMP,GV1->GV1_VLFIXN,GV1->GV1_PCNORM,GV1->GV1_VLUNIN,GV1->GV1_VLFRAC,GV1->GV1_VLMINN,GV1->GV1_VLLIM,GV1->GV1_VLFIXE,GV1->GV1_PCEXTR,GV1->GV1_VLUNIE,GV1->GV1_CALCEX}, nFrtVlFret, 0, nMul, nAdc))
												Else
													GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",GFEVlComp({GV1->GV1_CDCOMP,GV1->GV1_VLFIXN,GV1->GV1_PCNORM,GV1->GV1_VLUNIN,GV1->GV1_VLFRAC,GV1->GV1_VLMINN,GV1->GV1_VLLIM,GV1->GV1_VLFIXE,GV1->GV1_PCEXTR,GV1->GV1_VLUNIE,GV1->GV1_CALCEX}, nFrtVlFret, 0, nMul, nAdc))
												EndIf
												GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //(cTRBCCF)->( MsUnlock() )

												AddToLog("      Componente " + AllTrim(GV1->GV1_CDCOMP) + " calcula sobre valor do frete, assumindo novo valor de: " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF + CRLF) //"      Componente " ### " calcula sobre valor do frete, assumindo novo valor de: "

												nTotVlFrt += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")

												If GV9->GV9_COMMIN == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")
													nTotVlFrt -= nVlFretMin
												EndIf

											EndIf

										EndIf

									EndIf

									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( dbSkip() )

								EndDo

								GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( dbSkip() )

							EndDo

							AddToLog("      Valor total do frete após recálculo dos componentes que calculam sobre o valor: " + cValToChar(nTotVlFrt) + CRLF + CRLF) //"      Valor total do frete após recálculo dos componentes que calculam sobre o valor:  "

							/**************************************************************
							********* RECÁLCULO TAXA POR ENTREGA DEPOIS DO MÍNIMO *********
							**************************************************************/

							GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
							GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->( dbSetOrder(1) )
							GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTCF)->( dbSeek((cTRBUNC)->NRCALC) )
							While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

								nQtEntregas := GFEQtdeEntr(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"), If(!Empty(cTpLocEntr),'1',''), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRLCENT") )
								nVlFrtFx    := 0

								dbSelectArea("GUZ")
								GUZ->( dbSetOrder(1) )
								GUZ->( dbSeek(xFilial("GUZ") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )
								While !GUZ->( Eof() ) .AND. GUZ->GUZ_FILIAL == xFilial("GUZ") .AND. GUZ->GUZ_CDEMIT == aInfoTab[2] .AND. GUZ->GUZ_NRTAB == aInfoTab[3] .AND. GUZ->GUZ_NRNEG == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")

									If nQtEntregas <= GUZ->GUZ_VLFXFI
										nVlFrtFx := (nTotVlFrt * GUZ->GUZ_PCENTR / 100) + GUZ->GUZ_VLENTR
										// Truncar ou Arredondar
										nVlFrtFx := GFETratDec(nVlFrtFx,8)
										Exit
									EndIf

									GUZ->( dbSkip() )
								EndDo

								If nVlFrtFx > 0

									AddToLog("    # Recalculando as taxas por entrega depois da aplicação do frete mínimo." + CRLF + CRLF) //"    # Recalculando as taxas por entrega depois da aplicação do frete mínimo."

									dbSelectArea("GV9")
									GV9->( dbSetOrder(1) )
									If GV9->( dbSeek(xFilial("GV9") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )

										GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
										GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(1) )
										If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") ,;
																						 GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") ,;
																						 GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") ,;
																						 GV9->GV9_COMFXE})

											GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF, .F.)
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") := nVlFrtFx
											GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //(cTRBCCF)->( MsUnlock() )

											AddToLog("      Assumindo novo valor para o componente de taxa de entrega " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")) + " : " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF + CRLF) //"      Assumindo novo valor para o componente de taxa de entrega "

										EndIf

									EndIf

								EndIf

								GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( dbSkip() )

							EndDo

						EndIf
					Else
						If nVlCompMin == 0
							AddToLog(STR0137 + CRLF) //"    Nenhum componente do cálculo foi considerado para comparação com o frete minimo. Mantendo frete calculado."
						Else
							AddToLog(STR0138 + cValToChar(nVlFretMin) + STR0139 + cValToChar(nVlCompMin) + STR0140 + CRLF) //"    Frete mínimo ("###") menor que o valor base para comparação ("###"). Mantendo frete calculado."
						EndIf
					EndIf
				EndIf
			EndIf

			// Adiciona o valor do frete com minimo no array
			nPos := aScan(aFreteSemMin,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
			If nPos > 0
				aFreteSemMin[nPos,3] := GFEVlBasComp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), aParamComp)[1]
			EndIf

			nVlFretMin := 0

			/***********************************************/
			/**********   TRATAMENTO DE TAXAS   ************/
			/***********************************************/
			AddToLog(STR0103 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + CRLF + CRLF) //"    # Verificando taxas da unidade de cálculo "

			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
			If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
				While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And.;
				(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC"))
					AddToLog(STR0104 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + STR0105 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") + CRLF) //"      Componente "###", Class. Frete "###", Tipo Oper. "
					dbSelectArea("GV2")
					dbSetOrder(01)
					If dbSeek(xFilial("GV2")+GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"))

						// Grava a taxa de maior valor quando esta for um valor fixo
						// Taxas baseadas em quantidade ou valor da mercadoria são gravadas como foram calculadas
						If (GV2->GV2_CATVAL == "3" .AND.; 				// Taxas
						(AllTrim(GV2->GV2_ATRCAL) == "8" .OR.;		//Valor Informado;
						AllTrim(GV2->GV2_ATRCAL) == "11")) .OR.; 	// Qtde.Serv
						GV2->GV2_IDVLRC == "1" 						// Aplicado por romaneio (diária)

							AddToLog(If(GV2->GV2_IDVLRC == "1", STR0107, STR0108) + STR0109 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //"        É aplicado por romaneio."###"        É taxa de valor informado."###" Valor atual: "

							nLin := aScan(aTaxa, {|x| x[_CDCOMP] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")})
							If nLin > 0
								If aTaxa[nLin,_VALOR] < GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
									AddToLog(STR0110 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //"        Assumindo maior valor para o componente: "
									aTaxa[nLin,_VALOR] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
								Else
									AddToLog(STR0111 + cValToChar(aTaxa[nLin,_VALOR]) + CRLF) //"        Valor atual do componente mantido: "
								EndIf
							else
								aAdd(aTaxa,{GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"),;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CATVAL"),;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") ,;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"QTDE")  ,;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE"),;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"BASIMP"),;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"BAPICO"),;
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"FREMIN"),;
											GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),;
						0})
								AddToLog(STR0112 + CRLF) //"        1a ocorrencia do componente. Registrando valor..."
							EndIf
						else
							AddToLog(IF(GV2->GV2_CATVAL != "3", STR0113, STR0114 + GFEFldInfo("GV2_ATRCAL", GV2->GV2_ATRCAL, 2)) + CRLF) //"        Não é taxa."###"        É taxa calculada sobre "
						endif
					endif
					GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
				EndDo
			EndIf

			// Elimina os componentes do array, deixando apenas uma ocorrência, ou seja, o componente que teve o maior valor.
			// No array podem constar taxas com valor informado ou componentes de diária
			For nX := 1 TO Len(aTaxa)
				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
				GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{aTaxa[nX,_NRCALC]}) //dbSeek(,.T.) // busca todos registros de componentes do mesmo calculo
				While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .and. ;
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == aTaxa[nX,_NRCALC]
					if GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") == aTaxa[nX,_CDCOMP] // filtra os componentes de acordo com o que esta gravado no array e elimina os registros
						GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
						If lTabTemp
							dbDelete()
						Else
							GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
						EndIf
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLocK(cTRBCCF)
					EndIf
					GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
				EndDo

				If lTabTemp
					dbSelectArea(cTRBCCF)
					dbSetOrder(01)
					//Cria um unico registro para cada componente que estiver no array.
					RecLock(cTRBCCF,.T.)
					(cTRBCCF)->CDCOMP := aTaxa[nX,_CDCOMP]
					(cTRBCCF)->CATVAL := aTaxa[nX,_CATVAL]
					(cTRBCCF)->VALOR  := aTaxa[nX,_VALOR]
					(cTRBCCF)->QTDE   := aTaxa[nX,_QTDE]
					(cTRBCCF)->TOTFRE := aTaxa[nX,_TOTFRE]
					(cTRBCCF)->BASIMP := aTaxa[nX,_BASIMP]
					(cTRBCCF)->BAPICO := aTaxa[nX,_BAPICO]
					(cTRBCCF)->FREMIN := aTaxa[nX,_FREMIN]
					(cTRBCCF)->NRCALC := aTaxa[nX,_NRCALC]
					(cTRBCCF)->IDMIN  := "2"
					MsUnLock(cTRBCCF)
				Else
					aAdd(aTRBCCF1,{	aTaxa[nX,_NRCALC],;
									Space(04),;
									Space(10),;
									Space(04),;
									aTaxa[nX,_CDCOMP],;
									aTaxa[nX,_CATVAL],;
									IIF(Empty(aTaxa[nX,_QTDE ]),0,aTaxa[nX,_QTDE ]),;
									IIF(Empty(aTaxa[nX,_VALOR]),0,aTaxa[nX,_VALOR]),;
									aTaxa[nX,_TOTFRE],;
									aTaxa[nX,_BASIMP],;
									aTaxa[nX,_BAPICO],;
									aTaxa[nX,_FREMIN],;
									"2",;
									0,;
									"0",;
									Space(6)})
				EndIf

				// Se for aplicado por romaneio, coloca num array para ser usado depois, no rateio por romaneio
				If Posicione("GV2",1,xFilial("GV2")+aTaxa[nX,_CDCOMP],"GV2_IDVLRC") == "1"
					aAdd(aCompDia,aTaxa[nX])
				EndIf

				//dbSelectArea(cTRBCCF)
				//dbSkip()
			Next nX

			if !lTabTemp
				aTRBCCF2 := aClone(aTRBCCF1)
				aTRBCCF1 := {}
				For nX := 1 to len(aTRBCCF2)
					if aTRBCCF2[nX,15] == "0"
						AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
										aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
										aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
					EndIf
				Next Nx
				//aTRBCCF3 := aClone(aTRBCCF1)
				aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
				//aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
				//aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
			EndIf
			// Ajusta os trechos do calculo base, vinculando-os temporariamente ao calculo corrente
			If lSimulacao .AND. iTipoSim == 0
				GFEAjusTre(.F.)	// .T. - Vincula o trecho ao cálculo simulado corrente, .F. - Retorna o trecho ao calculo original
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
		EndDo	// Unidade de Calculo

		If SuperGetMv('MV_TREENTR',.F.,"0") == "1"
			AddToLog("  # Verificando e relacionando componentes" + CRLF) 
			LocEntrg(.T.)
			aAreaCCF := GFEXFB_9GETAREA(lTabTemp, cTRBCCF, 9)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9)
			GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT1)
			GFEXFB_BORDER(lTabTemp,cTRBENT,1,12)
			For nX := 1 to Len(aCompDia)
				GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF2, 9,{aCompDia[nX,9],aCompDia[nX,1]})
				If !Empty(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRLCENT"));
					.And. GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT1, 12,;
							{GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRLCENT"),;
							 GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"CDCOMP" )});
					.And. GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"QTDCOMP" ) > 0
					
					aCompDia[nX,10] := 1/GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"QTDCOMP" )
					If GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"QTDCOMP" ) > 1
						AddToLog("  # Componente " + aCompDia[nX,1] + " rateado entre os cálculos do local de entrega: " + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF2, 9,"NRLCENT") + CRLF)
					EndIf
					
				EndIf 
			Next nX
			GFEXFB_ARESTAREA(lTabTemp,aAreaCCF,9)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9)
		EndIf
		AddToLog(CRLF + STR0141 + CRLF + CRLF) //"  # Parâmetros dos componentes das unidades de cálculo"
		AddToLog(STR0142 + CRLF) //"    Unid.Calc|Componente|Tot.Frete|Base.Imp|Base PIS/COFINS|Frete Min."

		For nX := 1 to Len(aParamComp)
			AddToLog(Space(4) + aParamComp[nX,6] + "|" + aParamComp[nX,1] + "|" + aParamComp[nX,2] + "|" + aParamComp[nX,3] + "|" + aParamComp[nX,4] + "|" + aParamComp[nX,5] + CRLF)
		Next nX

		/*****************************************************/
		/****RATEIO DE VALORES POR ROMANEIO (EX.: DIARIA)*****/
		/*****************************************************/
		AddToLog(CRLF + STR0143 + CRLF + CRLF) //"  # Calculando valores por romaneio..."

		If lAplicValRom
			aValDiaria := {}
			aTotTre    := {}
			aTotCalc   := {}
			aCompDiaTt := {}
			
			for nX:= 1 to Len(aCompDia)
				nPos := aScan(aCompDiaTt, {|x| x[1] == aCompDia[nX,_NRCALC]})
				if nPos == 0 
					aAdd(aCompDiaTt,{aCompDia[nX,_NRCALC],aCompDia[nX,_VALOR]})
				Else
					aCompDiaTt[nPos,2] += aCompDia[nX,_VALOR]
				EndIf
			next
			
			aSort(aCompDiaTt,,,{|x,y| x[02] > y[02]})

			AddToLog(STR0144 + GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") + CRLF) //"    Verificando unidades de cálculo do agrupador "

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC3) //dbSelectArea(cTRBUNC)
			GFEXFB_BORDER(lTabTemp,cTRBUNC,03,6) //dbSetOrder(3)
			If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC3, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
				While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC3, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

					AddToLog(CRLF + STR0145 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC") + STR0146 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") + CRLF)                         //"    # Acumulando valores da unidade de cálculo "###", Trecho "

					GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
					GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
					If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
						//While !(cTRBUNC)->(Eof()) .AND. (cTRBTCF)->NRCALC == (cTRBUNC)->NRCALC
						While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")

							AddToLog(STR0147 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + STR0148 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + ")" + CRLF) //"      Negociação "###" (Class. Frete "###", Tipo Oper. "

							// Acumular os valores da negociacao por trecho
							If (nPos := aScan(aTotTre,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") .AND. x[8] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})) == 0
								aAdd(aTotTre,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),0,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})
							Else
								aTotTre[nPos,2] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
								aTotTre[nPos,3] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
								aTotTre[nPos,4] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
								aTotTre[nPos,5] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
								aTotTre[nPos,6] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
							EndIf

							// Acumular os valores da negociacao por unidade de cálculo
							If (nPos := aScan(aTotCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC") .AND. x[7] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})) == 0
								aAdd(aTotCalc,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})
							Else
								aTotCalc[nPos,2] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
								aTotCalc[nPos,3] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
								aTotCalc[nPos,4] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
								aTotCalc[nPos,5] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
								aTotCalc[nPos,6] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
							EndIf

							GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
						EndDo
					EndIf	// Tabelas da unidade de cálculo

					If (nPos := aScan(aTotTre,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") .AND. x[8] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})) > 0
						aTotTre[nPos,7]++ // Quantidade de cálculos do trecho
					EndIf

					AddToLog(CRLF + STR0149 + CRLF) //"    # Determinando maiores valores dentre os componentes"

					GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
					GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
					GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
					// Determinar o maior valor de diária dentre os componentes dos cálculos do trecho
					For nX := 1 to len(aCompDia)
						// Para os componentes da unidade de cálculo...
						If aCompDia[nX,_NRCALC] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC") .AND. ;
							aCompDiaTt[1,1]     == aCompDia[nX,_NRCALC]
							
							AddToLog(STR0104 + aCompDia[nX,_CDCOMP] + STR0150 + cValToChar(aCompDia[nX,_VALOR]) + CRLF) //"      Componente "###" -> Valor "
							// Verifica se o componente existe no array aValDiaria e se o valor é maior
							nPos := aScan(aValDiaria,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") .AND. ;
														  x[2] == aCompDia[nX,_CDCOMP] .AND. ;
														  x[4] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") .And. ;
														  If(x[5] > 0, x[6] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRLCENT"),.T.)})
							if nPos > 0 .AND. (aValDiaria[nPos,3] < aCompDia[nX,_VALOR])

								AddToLog(STR0151 + cValToChar(aValDiaria[nPos,3]) + STR0152 + CRLF)  //"      Valor maior que o registrado para o trecho ("###"). Atualizando..."

								// Se sim, atualiza o componente no array com o valor
								aValDiaria[nPos,3] := aCompDia[nX,_VALOR]
							Else
								// Adiciona o componente no array de maior diária
								if nPos == 0
									aAdd(aValDiaria,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE"),aCompDia[nX,_CDCOMP],aCompDia[nX,_VALOR],GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),aCompDia[nX,10],GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRLCENT")})
								EndIf
							EndIf
						EndIf
					Next nX

					GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC3) //
					GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
				EndDo
			EndIf

			If Empty(aValDiaria)
				AddToLog(CRLF + Space(4) + STR0538 + CRLF) //"Não há componentes com valores aplicáveis ao romaneio."
			Else
				AddToLog(CRLF + STR0153 + CRLF + CRLF) //"    # Rateando valores entre os cálculos dos trechos "

				//	Ratear o maior valor de diária entre os cálculos do trecho
				cCriRat := GetNewPar("MV_CRIRAT", "1")

				AddToLog(STR0154 + GFEDsCriRat(cCriRat) + CRLF) //"      Critério de rateio: "

				GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC3) //dbSelectArea(cTRBUNC)
				GFEXFB_BORDER(lTabTemp,cTRBUNC,03,6) //dbSetOrder(3)
				If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC3, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
					While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC3, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

						AddToLog(STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC") + STR0146 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") + CRLF)			 //"      Unidade de cálculo "###", Trecho "

						GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
						GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
						GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)

						nPosCalc := aScan(aTotCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC") .AND. x[7] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})
						nPosTre  := aScan(aTotTre ,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") .AND. x[8] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")})

						if nPosCalc != 0 .AND. nPosTre != 0
							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
							if GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")}) //dbSeek()
								While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRCALC")
									If (nPos := aScan(aValDiaria,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"SEQTRE") .AND. x[2] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[4] == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") .And. If(x[5] > 0, x[6] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC3, 6,"NRLCENT"),.T.)})) > 0

										AddToLog(STR0104 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF + STR0156 + cValToChar(aValDiaria[nPos,3]) + CRLF) //"      Componente "###"        Valor a ratear "

										Do Case
											Case aValDiaria[nPos,5] > 0
												nPerc := aValDiaria[nPos,5]
												cDsCriRat := "1/"+ cValToChar(1/nPerc) // Critério de rateio de locais de entrega
											Case cCriRat == "1" .Or. !(cCriRat $ "2;3;4") // Peso
											// Verifica se peso real é maior que o cubado. Usa o que for maior
											if aTotTre[nPosTre,4] > aTotTre[nPosTre,5]
												nPerc := aTotCalc[nPosCalc,4] / aTotTre[nPosTre,4]
												cDsCriRat := cValToChar(aTotCalc[nPosCalc,4]) +"/"+ cValToChar(aTotTre[nPosTre,4])
											Else
												nPerc := aTotCalc[nPosCalc,5] / aTotTre[nPosTre,5]
												cDsCriRat := cValToChar(aTotCalc[nPosCalc,5]) +"/"+ cValToChar(aTotTre[nPosTre,5])
											EndIf
											Case cCriRat == "2" // Valor
											nPerc := aTotCalc[nPosCalc,3] / aTotTre[nPosTre,3]
											cDsCriRat := cValToChar(aTotCalc[nPosCalc,3]) +"/"+ cValToChar(aTotTre[nPosTre,3])
											Case cCriRat == "3" // Volume
											nPerc := aTotCalc[nPosCalc,6] / aTotTre[nPosTre,6]
											cDsCriRat := cValToChar(aTotCalc[nPosCalc,6]) +"/"+ cValToChar(aTotTre[nPosTre,6])
											Case cCriRat == "4" // Qtde
											nPerc := aTotCalc[nPosCalc,2] / aTotTre[nPosTre,2]
											cDsCriRat := cValToChar(aTotCalc[nPosCalc,2]) +"/"+ cValToChar(aTotTre[nPosTre,2])
										EndCase

										if nPerc == 0
											nPerc := 1 / aTotTre[nPosTre,7]
										EndIf

										AddToLog(STR0157 + '('+cDsCriRat + ') = '+cValToChar(nPerc) + CRLF) //"        Fator de rateio "

										GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",(ROUND(aValDiaria[nPos,3] * nPerc,2)))
										If aValDiaria[nPos,5] > 0 // Exibe a quantidade final do rateio
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"QTDE",aValDiaria[nPos,5])
										EndIf
										GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)

										AddToLog(STR0158 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //"        Novo valor "
									EndIf
									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
								EndDo
							EndIF
						EndIf

						GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
					EndDo
				EndIf
			EndIf
		Else
			AddToLog(CRLF + Space(4) + STR0539 + CRLF) //"Valores de componentes por romaneio não foram aplicados aos cálculos."
		EndIf

		/***********************************************/
		/**** CALCULO DO FRETE MINIMO POR ROMANEIO *****/
		/***********************************************/
		// TODO: Considerar para cada trecho o frete minimo por romaneio!!!
		AddToLog(CRLF + STR0159 + CRLF + CRLF) //"  # Verificando frete mínimo por romaneio..."

		If lAplicValRom
			If lFreMinIgual .AND. cFreMinAnt == "1" //.AND. lCompFreRom	// Frete minimo por romaneio

				If lTpFreMinIgual .AND. cTpFreMinAnt == "2"	// Por quantidade de mercadoria

					AddToLog(STR0160 + CRLF) //"    Calculando frete mínimo por romaneio considerando quantidade da mercadoria..."

					// Verificar a diferença entre a maior quantidade mínima e a quantidade total do romaneio
					If len(aFreteSemMin) > 0

						AddToLog(STR0161 + cValToChar(nMaiorQtMin) + STR0162 + cValToChar(nQtCalcRom) + "): " + cValToChar(nMaiorQtMin - nQtCalcRom) + CRLF) //"    Diferença entre maior quantidade mínima ("###") e quantidade total do agrupador ("

						If (nMaiorQtMin - nQtCalcRom) > 0
							AddToLog(STR0163 + CRLF) //"    Obtendo tarifa de maior valor baseada na diferença..."

							aMaiorTarifa := GFEMaiorTarifa(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),nMaiorQtMin - nQtCalcRom)

							AddToLog(STR0164 + cValToChar(aMaiorTarifa[1]) + CRLF) //"    Tarifa obtida: "

							If Empty(aMaiorTarifa[2])
								AddToLog(" ***Não foi encontrado componente 'Frete Unidade' para considerar a maior tarifa para o frete mínimo por quantidade de mercadoria!!!" + CRLF) //" ***Não foi encontrado componente 'Frete Unidade' para considerar a maior tarifa!!!"
								AddErroCalc("GEN", 9)
								lError := .T.
							Else
								// Ratear o valor de frete obtido entre as unidades de cálculo, proporcional ao valor de frete de cada uma
								GFERatVlFr(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"), aMaiorTarifa[1], aFreteSemMin)
							EndIf
						Else
							// Quando a diferença for menor ou igual a zero, grava os componentes da unidade de cálculo sem o frete minimo
							// Isso é feito através da função GFERatVlFr passando zero como maior tarifa (aMaiorTarifa)
							aMaiorTarifa[1] := 0
							aMaiorTarifa[2] := 0

							// Ratear o valor de frete obtido entre as unidades de cálculo, proporcional ao valor de frete de cada uma
							GFERatVlFr(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"), aMaiorTarifa[1], aFreteSemMin)
						EndIf

					ElseIf len(aFreteSemMin) > 0
						AddToLog(STR0165 + CRLF)								 //"    Mantendo frete mínimo por entrega: quantidade total do romaneio é maior ou igual à maior quantidade mínima do romaneio."
					EndIf
				Else	// 1- por valor da mercadoria
					If len(aFreteSemMin) > 0

						nMaiorFrtComMin := 0
						nTotFrtSemMin   := 0
						For nX := 1 to len(aFreteSemMin)
							// ACUMULA O VALOR DO COMPONENTE CONFIGURADO COMO BASE DO FRETE MÍNIMO
							nTotFrtSemMin += aFreteSemMin[nX,5]
						Next nX

						AddToLog(STR0168 + cValToChar(nTotFrtSemMin) + CRLF) //"    Total dos fretes sem mínimo: "
						If (nVlFrMinTMai - nTotFrtSemMin) > 0

							AddToLog(STR0169 + cValToChar(nVlFrMinTMai) + STR0170 + cValToChar(nTotFrtSemMin) + "): " + cValToChar(nVlFrMinTMai - nTotFrtSemMin) + CRLF) //"    Diferença entre maior frete com mínimo ("###") e total dos fretes sem mínimo ("

							// Ratear a diferença de frete entre as unidades de cálculo, proporcional ao valor de frete de cada uma
							GFERaVlFr(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"), nVlFrMinTMai - nTotFrtSemMin, aFreteSemMin, @aParamComp,aTotCalc,aTotTre,nVlFrMinTMai)

						Else
							AddToLog(STR0171 + CRLF) //"    Mantendo frete mínimo por entrega: total dos fretes, sem mínimo, é maior ou igual ao maior frete mínimo do romaneio."
						EndIf
					EndIf
				EndIf
				//aqui
			Else
				AddToLog(STR0172 + CRLF) //"    Mantendo frete mínimo por entrega: nem todas as negociações da tabela (ou seus componentes) estão configuradas para cálculo do frete mínimo por romaneio."
			EndIf
		Else
			AddToLog(Space(4) + STR0540 + CRLF) //"Frete mínimo por romaneio não foi aplicado aos cálculos."
		EndIf

		/***********************************************/
		/****                FIM                   *****/
		/**** CALCULO DO FRETE MINIMO POR ROMANEIO *****/
		/***********************************************/


		/***********************************************/
		/******* CALCULO DO PEDAGIO POR ROMANEIO********/
		/***********************************************/
		AddToLog(CRLF + STR0173 + CRLF + CRLF) //"  # Verificando pedágio por romaneio..."

		If lAplicValRom
			If cPedRomAnt == "2" // Pedagio por romaneio

				// Se o peso for do calculo ...
				If lPesPedIgual .AND. cPesPedAnt == "2"	// Peso do Calculo

					AddToLog(STR0174 + CRLF + CRLF) //"    Totalizando valores por unidade de cálculo."

					nQtde   := nVlMerc := nPesCub := nPesReal := nVolume := nQtdPesAlt := 0

					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)

					cNrCalcAnt := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")
					while !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)
						If cNrCalcAnt != GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")
							// Registrar os valores acumulados por cálculo no array
							aAdd(aValCalc,{cNrCalcAnt,nQtde,nVlMerc,nPesCub,nPesReal,nVolume,nQtdPesAlt})
							nQtde := nVlMerc := nPesCub := nPesReal := nVolume := nQtdPesAlt := 0
						EndIf

						// acumular os valores das negociações
						nQtde      += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE")
						nVlMerc    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR")
						nPesCub    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESCUB")
						nPesReal   += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR")
						nVolume    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME")
						nQtdPesAlt += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDALT")
						cNrCalcAnt := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")

						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo
					aAdd(aValCalc,{cNrCalcAnt,nQtde,nVlMerc,nPesCub,nPesReal,nVolume,nQtdPesAlt})

					AddToLog(STR0175 + CRLF) //"    # Verificando faixas de cálculo para as negociações..."

					// Pesquisa da faixa da tabela baseando-se nas quantidades acumuladas por calculo
					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
					while !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)

						AddToLog(CRLF + STR0176 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP") + STR0177 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB") + STR0178+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG") + STR0092 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV") + STR0069 +;
						GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA") + ")" + CRLF) //"      Verificando Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "

						nPos := aScan(aValCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")})
						If nPos > 0 .AND. GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"TPLOTA") == "1" // Carga Fracionada

							AddToLog(STR0179 + CRLF) //"      Determinando nova faixa para a tarifa..."
							AddToLog(STR0180 + GFEFldInfo("GV2_ATRCAL",IIf(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")=="10","8",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")),2)) //"      Atributo Faixa : "

							dbSelectArea("GV2")
							dbSetOrder(01)
							dbSeek(xFilial("GV2")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP"))
							cIDVLAG := "1"
							If (GV2->GV2_CATVAL == "4") .OR. (GV2->GV2_IDVLRC == "2")
								cIDVLAG := "1"
							Else
								If GV2->( FieldPos("GV2_IDVLAG") ) > 0
									cIDVLAG := GV2->GV2_IDVLAG
								EndIf
							EndIf
							nQtdeFaixa := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),;
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC") ,;
							""                ,;
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI") ,;
							aValCalc[nPos,2]  ,;
							aValCalc[nPos,5]  ,;
							aValCalc[nPos,3]  ,;
							aValCalc[nPos,6]  ,;
							Posicione("GV9",1,xFilial("GV9")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG"),"GV9_QTKGM3"),;
							0                 ,;
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"UNIFAI") ,;
							aValCalc[nPos,7],;
							0,;
							cIDVLAG,;
            	GetTpEntr( cTpLocEntr,cIDVLAG),;
		          GetLocEntr( GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC") ) )

							AddToLog(STR0181 + cValToChar(nQtdeFaixa) + CRLF) //" - Qtde. "

							// Verifica se houve mudança de faixa e ajusta a negociacao
							dbSelectArea("GV7")
							dbSetOrder(01)
							dbSeek(xFilial("GV7")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG"),.T.)
							While !Eof() .And. GV7->GV7_FILIAL == xFilial("GV7")   .And. GV7->GV7_CDEMIT == GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP");
							.And. GV7->GV7_NRTAB  == GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB") .And. GV7->GV7_NRNEG  == GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")

								If nQtdeFaixa <= GV7->GV7_QTFXFI
									AddToLog(STR0182 + GV7->GV7_CDFXTV + STR0183 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV") + STR0184 + GV7->GV7_UNICAL + CRLF) //"      Faixa Encontrada "###"; Faixa Atual "###"; Unid. Calc. "

									GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.) //RecLock(cTRBPED,.F.)
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV", GV7->GV7_CDFXTV)
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC", nQtdeFaixa)
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"UNICAL", GV7->GV7_UNICAL)
									GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED) //MsUnLock(cTRBPED)
									Exit
								EndIf

								dbSelectArea("GV7")
								dbSkip()
							EndDo
						EndIf
						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo
				Else
					AddToLog(STR0185 + CRLF) //"    Considerando valores por negociação."
				EndIf

				//Se for por negociação
				If lPesPedIgual .AND. cPesPedAnt == "1"

					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
					While !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)

						nQtde := 0
						// Obter os dados para calculo do componente
						dbSelectArea("GV1")
						dbSetOrder(01)
						If dbSeek(xFilial("GV1")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP"))

							AddToLog(CRLF + STR0186 + CRLF + CRLF) //"    # Calculando valor de pedágio..."
							AddToLog(STR0187 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP") + STR0177 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB") + STR0178 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG") + STR0092 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV") +;
							STR0069 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA") + ")" + CRLF) //"      Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
							AddToLog(STR0104 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP") + CRLF) //"      Componente "

							dbSelectArea("GV2")
							dbSetOrder(01)
							dbSeek(xFilial("GV2")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP"))
							cIDVLAG := "2"

							cAtrComp := GV2->GV2_ATRCAL

							// Quantidade minima da tarifa
							nQtdeMin  := Posicione("GV6",1,xFilial("GV6")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA"),"GV6_QTMIN")

							AddToLog(STR0188 + GFEFldInfo("GV9_TPLOTA",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"TPLOTA"),2) +;
							STR0189 + GFEFldInfo("GV2_ATRCAL",IIf(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")=="10","8",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")),2) + CRLF) //"      Tipo Lotação: "###"; Atributo Faixa: "


							// Verifica se há valores acumulados por unidade de cálculo. Se não houver, utiliza os valores da tabela
							IF Empty(aValCalc)
								AddToLog(STR0195) //"      Obtendo qtde. por negociação..."
								nQtde  := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC"),;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR"),;
								cAtrComp,;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE"),;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR"),;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR"),;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME"),;
								Posicione("GV9",1,xFilial("GV9")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG"),"GV9_QTKGM3"),;
								,;
								,;
								GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDALT"),;
								0,;
								cIDVLAG,;
								If(!Empty( cTpLocEntr),'1',''))//Valor é sempre por romaneio e não por entrega(IDVLAG)
							EndIf

							AddToLog(CRLF + STR0197 + GFEFldInfo("GV2_ATRCAL", GV2->GV2_ATRCAL, 2) + STR0198 + cValToChar(nQtde) + CRLF) //"      Atributo Componente: "###" - Qtde. cálculo: "
							
							GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED",GFEVlComp({GV1->GV1_CDCOMP,GV1->GV1_VLFIXN,GV1->GV1_PCNORM,GV1->GV1_VLUNIN,GV1->GV1_VLFRAC,GV1->GV1_VLMINN,GV1->GV1_VLLIM,GV1->GV1_VLFIXE,GV1->GV1_PCEXTR,GV1->GV1_VLUNIE,GV1->GV1_CALCEX},nQtde,0))
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC",nQtde)
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED)
							
							AddToLog(STR0199 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")) + CRLF) //"      Valor de pedágio: "
						EndIf

						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo

					lPedRomNeg := .F.

				EndIf

				If lPedRomNeg
					//Nao executa se entrou no pedagio por negociacao
					// Calcular o pedagio para cada negociacao
					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
					While !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)

						nQtde := 0
						// Obter os dados para calculo do componente
						dbSelectArea("GV1")
						dbSetOrder(01)
						If dbSeek(	xFilial("GV1")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA")+;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP"))

							AddToLog(CRLF + STR0186 + CRLF + CRLF) //"    # Calculando valor de pedágio..."
							AddToLog(	STR0187 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")  + ; 
										STR0177 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")  + ;
										STR0178 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")  + ;
										STR0092 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV") + ;
										STR0069 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA") + ")" + CRLF) //"      Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
							AddToLog(STR0104 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP") + CRLF) //"      Componente "

							dbSelectArea("GV2")
							dbSetOrder(01)
							dbSeek(xFilial("GV2")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP"))
							cIDVLAG := "1"
							If (GV2->GV2_CATVAL == "4") .OR. (GV2->GV2_IDVLRC == "2")
								cIDVLAG := "1"
							Else
								If GV2->( FieldPos("GV2_IDVLAG") ) > 0
									cIDVLAG := GV2->GV2_IDVLAG
								EndIf
							EndIf
							cAtrComp := GV2->GV2_ATRCAL

							// Quantidade minima da tarifa
							nQtdeMin  := Posicione("GV6",1,xFilial("GV6")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRROTA"),"GV6_QTMIN")

							AddToLog(STR0188 + GFEFldInfo("GV9_TPLOTA",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"TPLOTA"),2) +;
							STR0189 + GFEFldInfo("GV2_ATRCAL",IIf(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")=="10","8",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI")),2) + CRLF) //"      Tipo Lotação: "###"; Atributo Faixa: "

							If GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"TPLOTA") == "1" .AND. GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"ATRFAI") == cAtrComp

								nQtdeCalc := GFEConvUM(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"UNIFAI"),GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"UNICAL"),GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC"))
								nQtde     := IF(nQtdeMin < nQtdeCalc, nQtdeCalc, nQtdeMin)

								AddToLog(STR0191 + cValToChar(nQtdeCalc) + STR0192 + cValToChar(nQtdeMin) + CRLF) //"      Qtde. atual: "###"; Qtde. Mínima: "
								AddToLog(IF(nQtdeMin < nQtdeCalc, STR0193 + cValToChar(nQtdeCalc), STR0194 + cValToChar(nQtdeMin)) + CRLF) //"      Usando qtde. atual: "###"      Usando qtde. mínima: "
							Else
								// Verifica se há valores acumulados por unidade de cálculo. Se não houver, utiliza os valores da tabela
								IF Empty(aValCalc)
									AddToLog(STR0195) //"      Obtendo qtde. por negociação..."
									nQtde  := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC"),;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR"),;
									cAtrComp,;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE"),;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR"),;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR"),;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME"),;
									Posicione("GV9",1,xFilial("GV9")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG"),"GV9_QTKGM3"),;
									,;
									,;
									GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDALT"),;
									0,;
									cIDVLAG,;
									GetTpEntr( cTpLocEntr,cIDVLAG),;
									GetLocEntr( GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC") ) )
								Else
									// Obtem a quantidade para cálculo com os valores acumulados por cálculo
									nPos := aScan(aValCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")})
									if nPos > 0
										AddToLog(STR0196) //"      Obtendo qtde. por unidade de cálculo..."
										nQtde  := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),;
										GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC"),;
										"",;
										cAtrComp,;
										aValCalc[nPos,2],; // Quantidade
										aValCalc[nPos,5],; // Peso Real
										aValCalc[nPos,3],; // Valor da mercadoria
										aValCalc[nPos,6],; // Volume ocupado
										Posicione("GV9",1,xFilial("GV9")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRNEG"),"GV9_QTKGM3"),;
										,;
										,;
										aValCalc[nPos,7],;
										0,;
										cIDVLAG,;
										GetTpEntr( cTpLocEntr,cIDVLAG),;
										GetLocEntr( GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC") ))
									EndIf
								EndIf
							EndIf

							AddToLog(CRLF + STR0197 + GFEFldInfo("GV2_ATRCAL", GV2->GV2_ATRCAL, 2) + STR0198 + cValToChar(nQtde) + CRLF) //"      Atributo Componente: "###" - Qtde. cálculo: "
							
							GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED",GFEVlComp({GV1->GV1_CDCOMP,GV1->GV1_VLFIXN,GV1->GV1_PCNORM,GV1->GV1_VLUNIN,GV1->GV1_VLFRAC,GV1->GV1_VLMINN,GV1->GV1_VLLIM,GV1->GV1_VLFIXE,GV1->GV1_PCEXTR,GV1->GV1_VLUNIE,GV1->GV1_CALCEX},nQtde,0))
							GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC",nQtde)
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED)
							
							AddToLog(STR0199 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")) + CRLF) //"      Valor de pedágio: "
						EndIf

						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo

				EndIf

				// Selecionar o maior valor de pedágio
				nVlMaiorPed := nQtde := nPesReal := nPesCub := nVlMerc := nVolume := 0
				GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
				GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
				GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
				While !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)
					If nVlMaiorPed < GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")
						nVlMaiorPed := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")
					EndIf

					// Acumula os valores
					nQtde      += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE")
					nPesReal   += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR")
					nPesCub    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESCUB")
					nVlMerc    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR")
					nVolume    += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME")

					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
				EndDo

				// Ratear entre os cálculos
				If nVlMaiorPed > 0

					AddToLog(CRLF + STR0200 + cValToChar(nVlMaiorPed) + CRLF) //"    # Rateando maior valor de pedágio: "

					// Obtem o criterio de rateio do sistema
					cCriRat    := GetNewPar("MV_CRIRAT","1")
					nMaiorPerc := nTotPed := 0

					AddToLog(STR0154 + GFEDsCriRat(cCriRat) + CRLF) //"      Critério de rateio: "

					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
					While !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)
						Do Case
							Case cCriRat == "1"	// Peso
							If nPesReal > nPesCub
								AddToLog(STR0201 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR")) + STR0202 + cValToChar(nPesReal)) //"      Peso Real Negoc.: "###"; Peso Real Total: "
								nPerc := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESOR") / nPesReal
							Else
								AddToLog(STR0203 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESCUB")) + STR0204 + cValToChar(nPesCub)) //"      Peso Cub. Negoc.: "###"; Peso Cub. Total: "
								nPerc := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"PESCUB") / nPesCub
							EndIf
							Case cCriRat == "2" // Valor Mercadoria
							AddToLog(STR0205 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR")) + STR0206 + cValToChar(nVlMerc)) //"      Valor Merc. Negoc.: "###"; Valor Merc. Total: "
							nPerc := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VALOR") / nVlMerc
							Case cCriRat == "3" // Volume(M3)
							AddToLog(STR0207 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME")) + STR0208 + cValToChar(nVolume)) //"      Volume Negoc.: "###"; Volume Total: "
							nPerc := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VOLUME") / nVolume
							Case cCriRat == "4" // Qtde
							AddToLog(STR0209 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE")) + STR0210 + cValToChar(nQtde)) //"      Qtde. Negoc.: "###"; Qtde. Total: "
							nPerc := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTDE") / nQtde
						EndCase

						// Atualiza o valor do pedagio com o valor rateado
						GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED",Round(nVlMaiorPed * nPerc,2))
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED)

						nTotPed += GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")

						if nPerc >= nMaiorPerc
							nMaiorPerc := nPerc
							nRecMaior  := GFEXFB_GRECNO(lTabTemp, cTRBPED, 10)
						EndIf

						AddToLog(STR0211 + cValToChar(nPerc*100) + STR0212 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")) + CRLF) //"; Percentual: "###"; Valor pedágio: "

						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo

					//Acerto das diferencas de arredondamento: soma a diferenca na parcela de maior valor
					IF nVlMaiorPed <> nTotPed
						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
						GFEXFB_HGOTO(lTabTemp, cTRBPED, 10, nRecMaior)
						GFEXFB_DRECLOCK(lTabTemp,cTRBPED,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED") + (nVlMaiorPed - nTotPed))
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBPED)
					EndIf

					// Aplicação do novo valor nos cálculos
					// Tratar situacoes onde não ha o componente pedagio na negociacao: utilizar o primeiro encontrado
					AddToLog(CRLF + STR0213 + CRLF) //"    # Aplicando valores de pedágio nas unidades de cálculo..."
					GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
					GFEXFB_BORDER(lTabTemp,cTRBPED,01,10)
					GFEXFB_2TOP(lTabTemp, cTRBPED, @aTRBPED, 10)
					While !GFEXFB_3EOF(lTabTemp, cTRBPED, @aTRBPED, 10)

						AddToLog(STR0214 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC") + STR0054 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR") + STR0215 + GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTPOP") + CRLF) //"      Unid. Calc. "###"; Class.Frete "###"; Tipo Oper. "

						GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
						GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
						If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTPOP"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP")})
							AddToLog(STR0216 + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCOMP")) + STR0217 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")) + CRLF) //"      Atualizando componente "###" -> Valor: "
							GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED"))
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
						Else
							// Criar um componente no calculo para receber o valor de pedagio rateado
							// O array aCompPed foi atribuido com o primeiro componente de pedagio identificado
							AddToLog(STR0218 + AllTrim(aCompPed[_CDCOMP]) + STR0217 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")) + CRLF) //"      Criando novo componente "###" -> Valor: "
							IF lTabTemp
								RecLock(cTRBCCF,.T.)
								(cTRBCCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")
								(cTRBCCF)->CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR")
								(cTRBCCF)->CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTPOP")
								(cTRBCCF)->CDCOMP := aCompPed[_CDCOMP]
								(cTRBCCF)->CATVAL := aCompPed[_CATVAL]
								(cTRBCCF)->VALOR  := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED")   // Usa o valor calculado na rotina
								(cTRBCCF)->QTDE   := GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC")	// Usa a quantidade obtida na rotina
								(cTRBCCF)->TOTFRE := aCompPed[_TOTFRE]
								(cTRBCCF)->BASIMP := aCompPed[_BASIMP]
								(cTRBCCF)->BAPICO := aCompPed[_BAPICO]
								(cTRBCCF)->FREMIN := aCompPed[_FREMIN]
								(cTRBCCF)->IDMIN  := "2"
								MsUnLock(cTRBCCF)
							Else
								aAdd(aTRBCCF1,{	GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC"),;
												GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDCLFR"),;
												GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"CDTPOP"),;
												Space(04),;
												aCompPed[_CDCOMP],;
												aCompPed[_CATVAL],;
												GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"QTCALC"),;
												GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"VLPED"),;
												aCompPed[_TOTFRE],;
												aCompPed[_BASIMP],;
												aCompPed[_BAPICO],;
												aCompPed[_FREMIN],;
												"2",;
												0,;
												"0",;
												Space(6)})
							EndIf

							// Adiciona o componente no array de parametros, prevalecendo os parametros ativos
							GFEParamComp({aCompPed[_CDCOMP],;
										 aCompPed[_TOTFRE], ;
										 aCompPed[_BASIMP], ;
										 aCompPed[_BAPICO], ;
										 aCompPed[_FREMIN], ;
										 GFEXFB_5CMP(lTabTemp, cTRBPED, @aTRBPED, 10,"NRCALC")},;
										 @aParamComp)
						EndIf
						GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
						GFEXFB_8SKIP(lTabTemp, cTRBPED, 10)
					EndDo
				Else
					AddToLog(STR0219 + CRLF) //"    Não há valor de pedágio a ratear para o romaneio."
				EndIf
			Else
				AddToLog("    Pedágio por romaneio não habilitado." + CRLF) //"    Pedágio por romaneio não habilitado."
			EndIf
		Else
			AddToLog(Space(4) + STR0541 + CRLF) //"Pedágio por romaneio não foi aplicado aos cálculos."
		EndIf

		// elimina os registros do arquivo temporario de pedagio
		GFEXFB_1AREA(lTabTemp,cTRBPED, @aTRBPED)
		IF lTabTemp
			ZAP
		Else
			IIF(aTRBPED==NIL,,aSize(aTRBPED,0))
			aTRBPED := {}
		EndIf

		If !lAplicValRom

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
			GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
			GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
			While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
				GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
				If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTRE)->( dbSeek(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) )

					If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ") == "01"

						If Empty(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"))
							lAplicViag := .F.
						EndIf

						Exit
					EndIf

				EndIf
				GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
			EndDo

		EndIf

		/***********************************************/
		/********   CALCULO DO FRETE VIAGEM     ********/
		/***********************************************/
		// Verificar se todas as tabelas calculam frete viagem
		AddToLog(CRLF + STR0221 + CRLF + CRLF) //"  # Verificando frete viagem..."
		If lAplicValRom .Or. lAplicViag

			If lFreViaIgual .AND. cFreViaAnt == "1"

				AddToLog(STR0222 + CRLF) //"    Frete Viagem selecionado. Verificando tipo de geração e quantidade de cálculos..."

				// Verificar o tipo de valor para cálculo e a quantidade de cálculos
				If lTipValIgual .AND. lQtdCalIgual

					AddToLog(STR0223 + GFEFldInfo("GV9_TIPVAL",cTipValAnt,2) + CRLF) //"    Tipo de geração.: "
					AddToLog(STR0224 + GFEFldInfo("GV9_QTDCAL",cQtdCalAnt,2) + CRLF) //"    Qtde de cálculos: "

					If cTipValAnt == "1" // Maior calculo

						// Escolhe a unidade de cálculo de maior valor.
						nMaiorValor := nRecnoMaior := 0
						nQtde       := nVlMerc     := nPesCub := nPesReal := nVolume := 0
						aValCalc    := {}
						cNrCalcSel  := ""

						AddToLog(CRLF + STR0225 + CRLF) //"    # Selecionando unidade de cálculo de maior valor..."

						GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
						GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
						If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))

							While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

								AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "

								// Considera apenas as unidades de cálculo do transportador do romaneio
								If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
									AddToLog(STR0227 + CRLF) //"        Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
									Loop
								EndIf

								nVlFrete := 0

								//Posicoes do array: [1] Nr Calculo, [2] Qtde, [3] VlMerc, [4] Peso Cub, [5] Peso Real, [6] Volume, [7] Valor de Frete
								aAdd(aValCalc,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),0,0,0,0,0,0})

								// Identifica o maior valor de frete
								GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
								GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(2)
								if GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
									//Somatória do valor dos componentes das unidade de cálculo
									nPos := 0
									While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
										   GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
										
										nVlFrete += IF(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE")=="1",GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR"),0)
										
										nPos := aScan(aCompMaior, {|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")} )
										If nPos > 0
											If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") > aCompMaior[nPos,2]
												aCompMaior[nPos,2] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
											EndIf
										Else
											aAdd(aCompMaior,{GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"), GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")})
										EndIf
										GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
									EndDo
//									nPos := 0
//									dbSelectArea(cTRBCCF)
//									dbSetOrder(2)
//									If dbSeek(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
//										While !(cTRBCCF)->(Eof()) .AND. ;
//												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
//											nPos := aScan(aCompMaior, {|x| x[1] == (cTRBCCF)->CDCOMP} )
//											If nPos > 0
//												If (cTRBCCF)->VALOR > aCompMaior[nPos,2]
//													aCompMaior[nPos,2] := (cTRBCCF)->VALOR
//												EndIf
//											Else
//												aAdd(aCompMaior,{(cTRBCCF)->CDCOMP, (cTRBCCF)->VALOR})
//											EndIf
//											(cTRBCCF)->(dbSkip())
//										EndDo
//									EndIf

									nPos:= 0
									nPos := aScan(aValCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
									If nPos > 0
										aValCalc[nPos,7] := nVlFrete
									EndIf
								EndIf

								AddToLog(STR0228 + cValToChar(nVlFrete) + CRLF) //"        Valor de frete corrente    : "
								AddToLog(STR0229 + cValToChar(nMaiorValor) + CRLF) 						 //"        Maior valor atual          : "

								If nVlFrete > nMaiorValor
									cNrCalcSel  := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
									nMaiorValor := nVlFrete
								EndIf

								AddToLog(STR0230 + cValToChar(nMaiorValor) + CRLF) //"        Maior valor após comparação: "
								AddToLog(STR0231 + cNrCalcSel + CRLF) //"        Unid. cálculo maior valor  : "

								// Acumula os valores das unidades de cálculo, para utilizar no rateio, se necessario
								GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
								GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
								if GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
									While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
										nQtde    += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
										nVlMerc  += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
										nPesCub  += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
										nPesReal += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
										nVolume  += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")

										nPos := aScan(aValCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
										If nPos > 0
											aValCalc[nPos,2] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
											aValCalc[nPos,3] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
											aValCalc[nPos,4] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
											aValCalc[nPos,5] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
											aValCalc[nPos,6] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
										EndIf

										GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
									EndDo
								EndIf

								GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
							EndDo
						EndIf

						If cQtdCalAnt == "1" 	// Um cálculo por romaneio

							AddToLog(CRLF + STR0232 + cNrCalcSel + "..." + CRLF) //"    # Consolidando as unidades de cálculo do agrupador na unidade de cálculo "

							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
							if GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
								While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

									If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") != cNrCalcSel
										AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "
									EndIf

									// Considera apenas as unidades de cálculo do transportador do romaneio
									If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
										AddToLog(STR0227 + CRLF) //"        Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") != cNrCalcSel
										// Vincula os documentos de carga unidade de cálculo corrente
										// à unidade de cálculo informada. Não vincula os componentes.
										AddToLog(STR0233 + cNrCalcSel + CRLF) //"        Vinculando documentos de carga à unidade de cálculo "
										GFETratUniCal(GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6),cNrCalcSel,.F.)
									Else
										GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
										GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"IDFRVI","1")	// Unidade de calculo consolida frete viagem
										GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
									EndIf
									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
								EndDo
							EndIf
						ElseIf cQtdCalAnt == "2" // um cálculo por entrega

							AddToLog(CRLF + STR0234 + CRLF + CRLF) //"    # Rateando maior valor de frete entre as unidades de cálculo do agrupador."

							// O valor será rateado entre as todas as unidades de cálculo do romaneio, de acordo com critério definido no sistema (MV_CRIRAT).
							cCriRat := GetNewPar("MV_CRIRAT","1")

							AddToLog(STR0235 + GFEDsCriRat(cCriRat) + CRLF) //"      Critério de rateio      : "
							AddToLog(STR0236 + cValTochar(nMaiorValor) + CRLF) //"      Valor de frete a ratear : "

							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
							if GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
								While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

									AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "

									// Considera apenas as unidades de cálculo do transportador do romaneio
									If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
										AddToLog(STR0237 + CRLF) //"          Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									if (nPos := aScan(aValCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})) > 0
										Do Case
											Case cCriRat == "1"	// Peso
											If nPesReal > nPesCub
												nPerc := aValCalc[nPos,5] / nPesReal
											Else
												nPerc := aValCalc[nPos,4] / nPesCub
											EndIf
											Case cCriRat == "2" // Valor Mercadoria
											nPerc := aValCalc[nPos,3] / nVlMerc
											Case cCriRat == "3" // Volume(M3)
											nPerc := aValCalc[nPos,6] / nVolume
											Case cCriRat == "4" // Qtde
											nPerc := aValCalc[nPos,2] / nQtde
										EndCase

										nVlFrete := ROUND(nMaiorValor * nPerc,2)

										AddToLog(STR0238 + cValToChar(aValCalc[nPos,7]) + CRLF) //"        Valor de frete original: "
										AddToLog(STR0239 + cValTochar(nPerc * 100) + CRLF) //"        Percentual de rateio   : "
										AddToLog(STR0240 + cValToChar(nVlFrete) + CRLF + CRLF) //"        Novo valor de frete    : "

										// Definindo o valor da parcela de cada cálculo, este deve ser distribuido proporcionamente entre os componentes da unidade de cálculo.
										AddToLog(STR0241 + CRLF + CRLF) //"        Aplicando novo valor de frete aos componentes da unid. cálculo, proporcional ao valor original ..."
										GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
										GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
										if GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
											While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
													GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
												nPos := aScan(aCompMaior, {|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")} )

												nValCpt := aCompMaior[nPos,2]

												AddToLog(STR0242 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + ": " + cValToChar(nVlFrete) + " * ( " + cValToChar(nValCpt) + " / " + cValToChar(nMaiorValor) + " ) = ") //"        Componente "

												GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",(nVlFrete * (nValCpt / nMaiorValor)))
												GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)

												AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF)

												GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
											EndDo
										EndIf
									EndIf

									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
								EndDo
							EndIf
						EndIf
//						If !lTabTemp
//							// como houve alteração nas informações, é necessário ajustar todos os outros arrays com indices diferentes.
//							aTRBUNC1 := aClone(aTRBUNC2)
//							aTRBUNC3 := aClone(aTRBUNC2)
//							aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
//							aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
//							aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
//						EndIf
					ElseIf cTipValAnt == "2" // Maior Tarifa

						AddToLog(CRLF + STR0243 + CRLF + CRLF) //"    # Selecionando maior tarifa baseado nos componentes de categoria Frete Unidade..."

						// Escolhe a tarifa cujo componente "Frete Unidade" dê o maior resultado com a mesma quantidade.
						aInfoTarifa := GFEMaiorTarifa(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"), 1 /* Qtde. referencia */)
						cNrCalcSel  := ""

						If Empty(aInfoTarifa[2])
							AddToLog(" ***Não foi encontrado componente 'Frete Unidade' para considerar a maior tarifa!!!" + CRLF) //" ***Não foi encontrado componente 'Frete Unidade' para considerar a maior tarifa!!!"
							AddErroCalc("GEN", 10)
							lError := .T.
						ElseIf cQtdCalAnt == "1" //Um cálculo por Romaneio

							AddToLog("    # Um cálculo por Romaneio, somando todos valores do cálculo para aplicar na maior tarifa." + CRLF)  //    # Um cálculo por Romaneio, somando todos valores do cálculo para aplicar na maior tarifa.
							// Soma todos os valores dos cálculo para ser calculado o valor dos componentes da maior tarifa
							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
							if GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
								While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

									AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "

									// Considera apenas as unidades de cálculo do transportador do romaneio
									If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
										AddToLog(STR0227 + CRLF) //"        Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
									GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
									If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
										While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

											AddToLog( CRLF + STR0245 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") +;
											STR0067 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") +;
											STR0246 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") +;
											STR0069 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") +;
											STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + ") " + CRLF)
											//"        Tarifa corrente    (Transp. "###"; Tabela "###"; Negoc "###"; Rota "###"; Faixa "

											aInfoTab := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))

											dbSelectArea("GV9")
											GV9->( dbSetOrder(1) )
											If GV9->( dbSeek(xFilial("GV9") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )

												dbSelectArea("GV7")
												GV7->( dbSetOrder(1) )
												If GV7->( dbSeek(xFilial("GV7") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")) )

													If Empty(aValFV)
														aValFV := {GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
														GV9->GV9_QTKGM3,;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),;
														GV7->GV7_UNICAL,;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")}
													Else
														aValFV[1] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
														aValFV[2] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
														aValFV[3] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
														aValFV[4] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
														aValFV[6] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
														aValFV[8] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT")
														aValFV[9] += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")
													EndIf
												EndIf

											EndIf

											GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
										EndDo
									EndIf

									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
								EndDo
							EndIf

							// Posiciona a tabela TRBTCF na tarifa selecionada pela função GFEMaiorTarifa
							GFEXFB_HGOTO(lTabTemp, cTRBTCF, 5, aInfoTarifa[2]) //(cTRBTCF)->(dbGoTo(aInfoTarifa[2]))

							cNrCalcSel := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")

							dbSelectArea(cTRBUNC) /////GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //
							GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //(cTRBUNC)->( dbSetOrder(1) )
							GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNrCalcSel}) //(cTRBUNC)->( dbSeek(cNrCalcSel) )

							AddToLog( STR0247 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") +;
							STR0067 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") +;
							STR0246 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") +;
							STR0069 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") +;
							STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + ") " + CRLF)
							//"        Tarifa selecionada (Transp. "###"; Tabela "###"; Negoc "###"; Rota "###"; Faixa "

							AddToLog(STR0248 + cValToChar(nQtde) + CRLF + CRLF) //"        Quantidade p/ cálculo : "

							// Guarda o log até aqui
							cTxtLogAux := cTxtLog

							// Calcula os componentes considerando a tarifa da função GFEMaiorTarifa com a quantidade da tarifa corrente
							aComponentes := GFECalcComp(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;  // Unidade de calculo
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;	 // Classificacao de frete
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;	 // Tipo de operacao
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),;	 // Código do transportador
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"),;	 // Numero da tabela
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),;	 // Numero da negociacao
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),;	 // Codigo da faixa/tipo de veiculo
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),;	 // Numero da rota
														GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),;	 // Código do tipo de veiculo
														aValFV[9],,,aValFV)      // Quantidade para calculo (tarifa corrente)

							// Restaura o Log a partir do ponto salvo, ignorando as mensagens geradas na função GFECalcComp
							cTxtLog := cTxtLogAux + STR0249 + CRLF + CRLF //"        Componentes calculados com a tarifa selecionada."

							// Substituir os componentes atuais da unidade de cálculo pelos novos componentes.
							//1. apagar componentes atuais
							AddToLog(STR0250 + CRLF) //"        Eliminando componentes da tarifa corrente..."
							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
							If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek()
								While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
									
									AddToLog(STR0251 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + STR0105 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "

									// elimina o componente do array de parametros
									nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})
									if nPos > 0
										aDel(aParamComp,nPos)
										aSize(aParamComp,len(aParamComp)-1)
									EndIf

									GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
									if lTabTemp
										dbDelete()
									Else
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
									EndIf
									GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
								EndDo
							EndIf

							//2. criar novos componentes
							AddToLog(CRLF + STR0252 + CRLF) //"        Vinculando os componentes calculados à tarifa corrente..."
							For nX := 1 to len(aComponentes)

								AddToLog(STR0251 + aComponentes[nX,_CDCOMP] + STR0105 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + STR0046 + cValToChar(aComponentes[nX,_VALOR]) + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "###", Valor "

								IF lTabTemp
									RecLock(cTRBCCF,.T.)
									(cTRBCCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")
									(cTRBCCF)->CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
									(cTRBCCF)->CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
									(cTRBCCF)->CDCOMP := aComponentes[nX,_CDCOMP]
									(cTRBCCF)->CATVAL := aComponentes[nX,_CATVAL]
									(cTRBCCF)->VALOR  := aComponentes[nX,_VALOR]
									(cTRBCCF)->QTDE   := aComponentes[nX,_QTDE]
									(cTRBCCF)->TOTFRE := aComponentes[nX,_TOTFRE]
									(cTRBCCF)->BASIMP := aComponentes[nX,_BASIMP]
									(cTRBCCF)->BAPICO := aComponentes[nX,_BAPICO]
									(cTRBCCF)->FREMIN := aComponentes[nX,_FREMIN]
									(cTRBCCF)->IDMIN  := "2"
									MsUnLock(cTRBCCF)
								Else
									aAdd(aTRBCCF1,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
													GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
													GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
													Space(04),;
													aComponentes[nX,_CDCOMP],;
													aComponentes[nX,_CATVAL],;
													aComponentes[nX,_QTDE],;
													aComponentes[nX,_VALOR],;
													aComponentes[nX,_TOTFRE],;
													aComponentes[nX,_BASIMP],;
													aComponentes[nX,_BAPICO],;
													aComponentes[nX,_FREMIN],;
													"2",;
													0,;
													"0",;
													Space(6)})
								EndIf

								// Atualizar os parâmetros dos componentes
								GFEParamComp({	aComponentes[nX,_CDCOMP],;
												aComponentes[nX,_TOTFRE],;
												aComponentes[nX,_BASIMP],;
												aComponentes[nX,_BAPICO],;
												aComponentes[nX,_FREMIN],;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")},;
												@aParamComp)
							Next nX

							// Eliminar componentes sem classificação de frete e tipo de operação
							AddToLog(CRLF + STR0253 + CRLF) //"        Eliminando os componentes restantes da tarifa corrente..."
							GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
							GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
							If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"),;
																			 PadR("",4),;
																			 PadR("",10)})
								While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == PadR("",4) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == PadR("",10)
									AddToLog(STR0251 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + ;
											 STR0105 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + ;
											 STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") + ;
											 STR0046 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "###", Valor "
									GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
									IF lTabTemp
										dbDelete()
									Else
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
									EndIf
									GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
									GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
								EndDo
							EndIf

							if !lTabTemp
								aTRBCCF2 := aClone(aTRBCCF1)
								aTRBCCF1 := {}
								For nX := 1 to len(aTRBCCF2)
									if aTRBCCF2[nX,15] == "0"
										AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
														aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
														aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
									EndIf
								Next Nx
								//aTRBCCF3 := aClone(aTRBCCF1)
								aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
								//aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
								//aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
							EndIf

							// Seleciona a unidade de calculo para consolidar as demais
							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(1)
							If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNrCalcSel}) //dbSeek(cNrCalcSel)
								GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
								GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"IDFRVI","1")	// Unidade de calculo consolida frete viagem
								GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)

								If !lTabTemp
									// como houve alteração nas informações, é necessário ajustar todos os outros arrays com indices diferentes.
									aTRBUNC2 := aClone(aTRBUNC1)
									aTRBUNC3 := aClone(aTRBUNC1)
									aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
									aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
								EndIf
							EndIf

							AddToLog(CRLF + STR0254 + cNrCalcSel + CRLF)  //"    # Consolidando cálculos do agrupador na unidade de cálculo "

							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
							if GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
								While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

									If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") == cNrCalcSel
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "

									// Considera apenas as unidades de cálculo do transportador do romaneio
									If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
										If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") != cNrCalcSel
											AddToLog(STR0227 + CRLF) //"        Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
										EndIf
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									// Vincula os documentos de carga e os componentes da unidade de cálculo corrente
									// à unidade de cálculo informada
									AddToLog(STR0255 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0256 + cNrCalcSel + CRLF) //"        Vinculando documentos de carga e componentes da unid. calculo "###" a unid. calculo "
									GFETratUniCal(GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6),cNrCalcSel,.T.)

									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
								EndDo
							EndIf

						Else  //Um cálculo por entrega

							AddToLog(STR0244 + CRLF)  //"    # Aplicando a maior tarifa nas unidades de cálculo do agrupador..."
							// Aplica esta tarifa para todas as unidades de cálculo.
							GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
							GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
							If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
								While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. ;
										GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

									AddToLog(CRLF + STR0155 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + STR0226 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") + CRLF) //"      Unidade de cálculo "###", Agrupador "

									// Considera apenas as unidades de cálculo do transportador do romaneio
									If !GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
										AddToLog(STR0227 + CRLF) //"        Transportador da unid. cálculo difere do transportador do agrupador. Passando à próxima unidade de cálculo..."
										GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
										Loop
									EndIf

									If Empty(cNrCalcSel)
										cNrCalcSel := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
									EndIf

									GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
									GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
									If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
										While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

											AddToLog( CRLF + STR0245 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") +;
															 STR0067 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") +;
															 STR0246 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") +;
															 STR0069 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") +;
															 STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + ") " + CRLF)
											//"        Tarifa corrente    (Transp. "###"; Tabela "###"; Negoc "###"; Rota "###"; Faixa "

											aInfoTab := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))

											// Busca a quantidade de cálculo
											dbSelectArea("GV9")
											GV9->( dbSetOrder(1) )
											If GV9->( dbSeek(xFilial("GV9") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")) )

												dbSelectArea("GV7")
												GV7->( dbSetOrder(1) )
												If GV7->( dbSeek(xFilial("GV7") + aInfoTab[2] + aInfoTab[3] + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")) )

													aValFV := {	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
																GV9->GV9_QTKGM3,;
																nPesCub,;
																GV7->GV7_UNICAL,;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")}
												EndIf

											EndIf

											// Salva a posicao do registro da tarifa corrente
											aAreaTCF := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( GetArea() )

											// Posiciona a tabela TRBTCF na tarifa selecionada pela função GFEMaiorTarifa
											GFEXFB_HGOTO(lTabTemp, cTRBTCF, 5, aInfoTarifa[2]) //(cTRBTCF)->(dbGoTo(aInfoTarifa[2]))

											AddToLog( STR0247 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") +;
											STR0067 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") +;
											STR0246 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG") +;
											STR0069 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA") +;
											STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + ") " + CRLF)
											//"        Tarifa selecionada (Transp. "###"; Tabela "###"; Negoc "###"; Rota "###"; Faixa "

											AddToLog(STR0248 + cValToChar(nQtde) + CRLF + CRLF) //"        Quantidade p/ cálculo : "

											// Guarda o log até aqui
											cTxtLogAux := cTxtLog

											// Calcula os componentes considerando a tarifa da função GFEMaiorTarifa com a quantidade da tarifa corrente
											aComponentes := GFECalcComp(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;  // Unidade de calculo
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;	 // Classificacao de frete
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;	 // Tipo de operacao
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),;	 // Código do transportador
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"),;	 // Numero da tabela
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"),;	 // Numero da negociacao
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"),;	 // Codigo da faixa/tipo de veiculo
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"),;	 // Numero da rota
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC"),;	 // Código do tipo de veiculo
																		aValFV[9],,,aValFV) // Quantidade para calculo (tarifa corrente)

											// Restaura a posicao do registro para a tarifa corrente
											GFEXFB_ARESTAREA(lTabTemp,aAreaTCF,5) //RestArea(aAreaTCF)

											// Restaura o Log a partir do ponto salvo, ignorando as mensagens geradas na função GFECalcComp
											cTxtLog := cTxtLogAux + STR0249 + CRLF + CRLF //"        Componentes calculados com a tarifa selecionada."

											// Substituir os componentes atuais da unidade de cálculo pelos novos componentes.
											//1. apagar componentes atuais
											AddToLog(STR0250 + CRLF) //"        Eliminando componentes da tarifa corrente..."
											GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
											GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
											if GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), ;
																							 GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"), ;
																							 GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")}) //dbSeek()
												While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
														GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .AND. ;
														GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") .AND. ;
														GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")

													AddToLog(STR0251 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + ;
															 STR0105 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + ;
															 STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "

													// elimina o componente do array de parametros
													nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. ;
																				  x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})
													if nPos > 0
														aDel(aParamComp,nPos)
														aSize(aParamComp,len(aParamComp)-1)
													EndIf

													GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
													IF lTabTemp
														dbDelete()
													Else
														GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
													EndIf
													GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
													GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
												EndDo
											EndIf

											//2. criar novos componentes
											AddToLog(CRLF + STR0252 + CRLF) //"        Vinculando os componentes calculados à tarifa corrente..."
											For nX := 1 to len(aComponentes)

												AddToLog(STR0251 + aComponentes[nX,_CDCOMP] + STR0105 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0106 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + STR0046 + cValToChar(aComponentes[nX,_VALOR]) + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "###", Valor "
												if lTabTemp
													RecLock(cTRBCCF,.T.)
													(cTRBCCF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")
													(cTRBCCF)->CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
													(cTRBCCF)->CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
													(cTRBCCF)->CDCOMP := aComponentes[nX,_CDCOMP]
													(cTRBCCF)->CATVAL := aComponentes[nX,_CATVAL]
													(cTRBCCF)->VALOR  := aComponentes[nX,_VALOR]
													(cTRBCCF)->QTDE   := aComponentes[nX,_QTDE]
													(cTRBCCF)->TOTFRE := aComponentes[nX,_TOTFRE]
													(cTRBCCF)->BASIMP := aComponentes[nX,_BASIMP]
													(cTRBCCF)->BAPICO := aComponentes[nX,_BAPICO]
													(cTRBCCF)->FREMIN := aComponentes[nX,_FREMIN]
													(cTRBCCF)->IDMIN  := "2"
													MsUnLock(cTRBCCF)
												Else
													aAdd(aTRBCCF1,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
																	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
																	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
																	Space(04),;
																	aComponentes[nX,_CDCOMP],;
																	aComponentes[nX,_CATVAL],;
																	aComponentes[nX,_QTDE],;
																	aComponentes[nX,_VALOR],;
																	aComponentes[nX,_TOTFRE],;
																	aComponentes[nX,_BASIMP],;
																	aComponentes[nX,_BAPICO],;
																	aComponentes[nX,_FREMIN],;
																	"2",;
																	0,;
																	"0",;
																	Space(6)})
												EndIf

												// Atualizar os parâmetros dos componentes
												GFEParamComp({	aComponentes[nX,_CDCOMP],;
																aComponentes[nX,_TOTFRE],;
																aComponentes[nX,_BASIMP],;
																aComponentes[nX,_BAPICO],;
																aComponentes[nX,_FREMIN],;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")},;
																@aParamComp)
											Next nX
											GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
										EndDo
									EndIf

									// Eliminar componentes sem classificação de frete e tipo de operação
									AddToLog(CRLF + STR0253 + CRLF) //"        Eliminando os componentes restantes da tarifa corrente..."
									GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
									GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
									If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), PadR("",4), PadR("",10)}) //dbSeek()
										While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .AND. ;
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == PadR("",4) .AND. ;
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == PadR("",10)
											
											AddToLog(STR0251 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + ;
													 STR0105 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") + ;
													 STR0106 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") + ;
													 STR0046 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //"          Componente "###", Class. Frete "###", Tipo Oper. "###", Valor "
											
											GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
											if lTabTemp
												dbDelete()
											Else
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
											EndIf
											GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
											GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
										EndDo
									EndIf

									if !lTabTemp
										aTRBCCF2 := aClone(aTRBCCF1)
										aTRBCCF1 := {}
										For nX := 1 to len(aTRBCCF2)
											if aTRBCCF2[nX,15] == "0"
												AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
																aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
																aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
											EndIf
										Next Nx
										//aTRBCCF3 := aClone(aTRBCCF1)
										aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
										//aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
										//aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
									EndIf

									GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
								EndDo
							EndIf
						EndIf
					
						If !lTabTemp
							aTRBUNC1 := {}
							For nX := 1 to len(aTRBUNC2)
								if aTRBUNC2[nX,25] == "0"
									AADD(aTRBUNC1, {aTRBUNC2[nx,01], aTRBUNC2[nx,02], aTRBUNC2[nx,03], aTRBUNC2[nx,04], aTRBUNC2[nx,05], aTRBUNC2[nx,06], aTRBUNC2[nx,07],; 
													aTRBUNC2[nx,08], aTRBUNC2[nx,09], aTRBUNC2[nx,10], aTRBUNC2[nx,11], aTRBUNC2[nx,12], aTRBUNC2[nx,13], aTRBUNC2[nx,14],;
													aTRBUNC2[nx,15], aTRBUNC2[nx,16], aTRBUNC2[nx,17], aTRBUNC2[nx,18], aTRBUNC2[nx,19], aTRBUNC2[nx,20], aTRBUNC2[nx,21],;
													aTRBUNC2[nx,22], aTRBUNC2[nx,23], aTRBUNC2[nx,24], aTRBUNC2[nx,25], aTRBUNC2[nx,26]})
								EndIf
							Next Nx
							aTRBUNC2 := aClone(aTRBUNC1)
							aTRBUNC3 := aClone(aTRBUNC1)
							aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
							aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
							aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
						EndIf

					EndIf
				Else
					AddToLog(STR0257 + CRLF) //"    Frete Viagem não calculado. Tipo de geração ou quantidade de cálculos não são iguais entre as tabelas."
				EndIf
			Else
				AddToLog(STR0258 + CRLF) //"    Frete Viagem não habilitado. Nem todas as tabelas calculam frete desta forma."
			EndIf
		Else
			AddToLog(Space(4) + STR0542 + CRLF) //"Frete Viagem não foi aplicado aos cálculos."
		EndIf


		If !lTabTemp
  		aTRBTRE2 := aClone(aTRBTRE1)
  		aTRBTRE3 := aClone(aTRBTRE1)
  		aTRBTRE4 := aClone(aTRBTRE1)
  		aSort(aTRBTRE1,,,{|x,y| x[13]                         < y[13]})
  		aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
  		aSort(aTRBTRE3,,,{|x,y| x[12]+x[05]+x[10]+x[11]       < y[12]+y[05]+y[10]+y[11]})
  		aSort(aTRBTRE4,,,{|x,y| x[12]+x[03]+x[05]+x[10]+x[11] < y[12]+y[03]+y[05]+y[10]+y[11]})
		EndIf

		/***********************************************/
		/********      CALCULO DE IMPOSTOS     *********/
		/***********************************************/
		// É feito neste ponto em função das mudanças que podem ocorrer
		// por conta do pedagio por romaneio e do frete minimo por romaneio
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(02)
		GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
		While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")
			AddToLog(CRLF + STR0259 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + CRLF + CRLF) //"  # Calculando impostos da unid. cálculo "

			// Ajusta os trechos do calculo base, vinculando-os temporariamente ao calculo corrente
			If lSimulacao .AND. iTipoSim == 0
				GFEAjusTre(.T.)	// .T. - Vincula o trecho ao cálculo simulado corrente, .F. - Retorna o trecho ao calculo original
			EndIf

			// Posiciona na 1a negociacao da unidade de calculo
			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
			If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)

				// Caso a tabela da negociacao seja de vinculo, retorna os dados da tabela base
				aInfoTab   := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))
				cCdTrpBase := aInfoTab[2]
				cNrTabBase := aInfoTab[3]

				GFECalcImp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), cCdTrpBase, cNrTabBase, GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"), aParamComp)
			EndIf

			// Ajusta os trechos do calculo base, vinculando-os temporariamente ao calculo corrente
			If lSimulacao .AND. iTipoSim == 0
				GFEAjusTre(.F.)	// .T. - Vincula o trecho ao cálculo simulado corrente, .F. - Retorna o trecho ao calculo original
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
		EndDo

		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
	EndDo	// Agrupador de Carga (romaneio)

	If !lTabTemp
		// como houve alteração nas informações, é necessário ajustar todos os outros arrays com indices diferentes.
		aTRBUNC1 := aClone(aTRBUNC2)
		aTRBUNC3 := aClone(aTRBUNC2)
		aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
		aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
	EndIf

	// Elimina o arquivo temporário de pedagio
	if lTabTemp
		GFEDelTab(cTRBPED)
	EndIf

	/***************************************************
	FIM DO CALCULO DE FRETE PROPRIAMENTE DITO
	****************************************************/

	AddToLog(CRLF + STR0260 + CRLF + CRLF) //"# Valor de frete total por unidade de cálculo"

	aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})

	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoTop()
	While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6)

		nVlFrete := 0

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(02)
		If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek()
			While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")

				nVlFrete += IF(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE")=="1",GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR"),0)

				// Se for "NÃO" em todas as opções, não há porque gravar o componente no cálculo
				If  GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE") == "2" .AND.;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"BASIMP") == "2" .AND.;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"BAPICO") == "2" .AND.;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"FREMIN") == "2"

					GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
					If lTabTemp
						dbDelete()
					Else
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
					EndIf
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
				EndIf

				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
			EndDo
		EndIf

		AddToLog(STR0261 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") + STR0262 + cValToChar(nVlFrete) + CRLF) //"  Unid.Cálculo: "###" -> Valor Frete: "

		If nVlFrete == 0 .And. !lSimulacao .And. !IsInCallStack("GFEA032")
			AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 25)
			lError := .T.
		EndIf 

		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
	EndDo

	If !lTabTemp
		aTRBCCF2 := aClone(aTRBCCF1)
		aTRBCCF1 := {}
		For nX := 1 to len(aTRBCCF2)
			if aTRBCCF2[nX,15] == "0"
				AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
								aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
								aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
			EndIf
		Next Nx
		aTRBCCF3 := aClone(aTRBCCF1)
		aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
		//aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
		aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
	EndIf

	/*AQUI*/
	IF lSaveLog
		// Listar no Log o conteudo das tabelas temporárias geradas
		AddToLog(CRLF + STR0263 + CRLF) //"# Dados gerados nos arquivos temporários..."

		AddToLog(CRLF + STR0264 + '- aDBFAGR ' + CRLF) //"  > Agrupadores de Carga"
		for nX := 1 to len(aDBFAGR)
			AddToLog(cValToChar(aDBFAGR[nX,1]) + IF(nX < Len(aDBFAGR), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //eof()
			For nX := 1 To Len(aDBFAGR)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,aDBFAGR[nX,1])) + IF(nX < Len(aDBFAGR), "|", CRLF),,.F.) //(cTRBAGRU)->&(aDBFAGR[nX,1])
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
			GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
		enddo

		AddToLog(CRLF + STR0265 + '- aDBFDOC ' + CRLF) //"  > Documentos de Carga"
		for nX := 1 to len(aDBFDOC)
			AddToLog(cValToChar(aDBFDOC[nX,1]) + IF(nX < Len(aDBFDOC), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
		GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBDOC, @aDocCarg, 1) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) //eof()
			For nX := 1 To Len(aDBFDOC)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,aDBFDOC[nX,1])) + IF(nX < Len(aDBFDOC), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
			GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
		enddo

		AddToLog(CRLF + STR0266 + '- aDBFTRE '+ CRLF) //"  > Trechos do Documento de Carga"
		for nX := 1 to len(aDBFTRE)
			AddToLog(cValToChar(aDBFTRE[nX,1]) + IF(nX < Len(aDBFTRE), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
		GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBTRE, @aTRBTRE1, 7) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) //eof()
			For nX := 1 To Len(aDBFTRE)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,aDBFTRE[nX,1])) + IF(nX < Len(aDBFTRE), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
		enddo

		AddToLog(CRLF + STR0267 + '- aDBFITE ' + CRLF) //"  > Itens do Documento de Carga"
		for nX := 1 to len(aDBFITE)
			AddToLog(cValToChar(aDBFITE[nX,1]) + IF(nX < Len(aDBFITE), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
		GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBITE, @aTRBITE1, 8) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) //eof()
			For nX := 1 To Len(aDBFITE)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,(aDBFITE[nX,1]))) + IF(nX < Len(aDBFITE), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
			GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //dbSkip()
		enddo

		AddToLog(CRLF + STR0268 + '- aDBFGRU ' + CRLF) //"  > Agrupamentos de Entrega"
		for nX := 1 to len(aDBFGRU)
			AddToLog(cValToChar(aDBFGRU[nX,1]) + IF(nX < Len(aDBFGRU), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(.F.,, @aTRBGRB1)
		GFEXFB_BORDER(.F.,,01,4)
		GFEXFB_2TOP(.F., , @aTRBGRB1, 4)
		while !GFEXFB_3EOF(.F.,, @aTRBGRB1, 4) //eof()
			For nX := 1 To Len(aDBFGRU)
				AddToLog(cValToChar(GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,(aDBFGRU[nX,1]))) + IF(nX < Len(aDBFGRU), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(.F.,, @aTRBGRB1)
			GFEXFB_8SKIP(.F.,, 4)
		enddo

		AddToLog(CRLF + STR0269 + '- aDBFUNC ' + CRLF) //"  > Unidades de Cálculo"
		for nX := 1 to len(aDBFUNC)
			AddToLog(cValToChar(aDBFUnc[nX,1]) + IF(nX < Len(aDBFUnc), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //
			For nX := 1 To Len(aDBFUnc)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,(aDBFUnc[nX,1]))) + IF(nX < Len(aDBFUnc), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
		enddo

		AddToLog(CRLF + STR0270 + '- aDBFTCF ' + CRLF) //"  > Tabelas da Unidade de Cálculo"
		for nX := 1 to len(aDBFTCF)
			AddToLog(cValToChar(aDBFTCF[nX,1]) + IF(nX < Len(aDBFTCF), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
		GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBTCF, @aTRBTCF1, 5) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) //eof()
			For nX := 1 To Len(aDBFTCF)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,(aDBFTCF[nX,1]))) + IF(nX < Len(aDBFTCF), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
		enddo

		AddToLog(CRLF + STR0271 + '- aDBFCCF ' + CRLF) //"  > Componentes da Unidade de Cálculo"
		for nX := 1 to len(aDBFCCF)
			AddToLog(cValToChar(aDBFCCF[nX,1]) + IF(nX < Len(aDBFCCF), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBCCF, @aTRBCCF1, 9) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) 
			For nX := 1 To Len(aDBFCCF)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,(aDBFCCF[nX,1]))) + IF(nX < Len(aDBFCCF), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
		enddo
		
		AddToLog(CRLF + "Locais de entrega - aDBFENT" + CRLF) //"  > LOCAIS da Unidade de Cálculo"
		for nX := 1 to len(aDBFENT)
			AddToLog(cValToChar(aDBFENT[nX,1]) + IF(nX < Len(aDBFENT), "|", CRLF),,.F.)
		next nX

		GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT1) //dbSelectArea(cTRBCCF)
		GFEXFB_BORDER(lTabTemp,cTRBENT,01,12) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBENT, @aTRBENT1, 12) //dbGoTop()
		while !GFEXFB_3EOF(lTabTemp, cTRBENT, @aTRBENT1, 12) 
			For nX := 1 To Len(aDBFENT)
				AddToLog(cValToChar(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,(aDBFENT[nX,1]))) + IF(nX < Len(aDBFENT), "|", CRLF),,.F.)
			Next nX
			GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT1) //dbSelectArea(cTRBENT)
			GFEXFB_8SKIP(lTabTemp, cTRBENT, 12) //dbSkip()
		enddo
				
	ENDIF
Return nil	//FIM CalcFrete()


/*----------------------------------------------------------------------------
Retorna a estrutura da tabela temporária usada no pedágio por romaneio
----------------------------------------------------------------------------*/
Static Function GetStrPED()

	Local aDBFPED := {{"NRCALC" ,"C",06 ,0},; //Numero do Calculo
	{"CDCLFR" ,"C",04 ,0},; //Classificacao de Frete
	{"CDTPOP" ,"C",10 ,0},; //Tipo Operacao
	{"CDTRP"  ,"C",TamSX3("GU3_CDEMIT")[1] ,0},; //Codigo do Transportador (Base ou Vinculo)
	{"NRTAB"  ,"C",06 ,0},; //Numero da Tabela (Base ou Vinculo)
	{"NRNEG"  ,"C",06 ,0},; //Negociacao (Base ou Vinculo)
	{"TPLOTA" ,"C",01 ,0},; //Tipo de lotação
	{"CDFXTV" ,"C",04 ,0},; //Seq. Faixa
	{"CDTPVC" ,"C",10 ,0},; //Tipo de Veiculo
	{"NRROTA" ,"C",04 ,0},; //Rota
	{"ATRFAI" ,"C",02 ,0},; //Atributo da Faixa
	{"UNIFAI" ,"C",TamSX3("GV9_UNIFAI")[1] ,0},; //Unidade de medida da faixa
	{"UNICAL" ,"C",TamSX3("GV7_UNICAL")[1] ,0},; //Unidade de medida para calculo
	{"QTDE"   ,"N",TamSX3("GW8_QTDE"  )[1], TamSX3("GW8_QTDE"  )[2]},; //Quantidade do Item
	{"PESOR"  ,"N",TamSX3("GW8_PESOR" )[1], TamSX3("GW8_PESOR" )[2]},; //Peso do Item
	{"PESCUB" ,"N",TamSX3("GW8_PESOC" )[1], TamSX3("GW8_PESOC" )[2]},; //Peso Cubado
	{"QTDALT" ,"N",TamSX3("GW8_QTDALT")[1], TamSX3("GW8_QTDALT")[2]},; //Quantidade/Peso Alternativo
	{"VALOR"  ,"N",TamSX3("GW8_VALOR" )[1], TamSX3("GW8_VALOR" )[2]},; //Valor do Item
	{"VOLUME" ,"N",TamSX3("GW8_VOLUME")[1], TamSX3("GW8_VOLUME")[2]},; //Volume ocupado (m3)
	{"VLPED"  ,"N",TamSX3("GW8_VALOR" )[1], TamSX3("GW8_VALOR" )[2]},;
	{"QTCALC" ,"N",TamSX3("GW8_QTDE"  )[1], TamSX3("GW8_QTDE"  )[2]},; //Quantidade usada para determinação da faixa, usada como quantidade para calculo quando a rota eh selecionada
	{"CDCOMP" ,"C",20 ,0}}

	Local aIndexes := {"NRCALC+CDCLFR+CDTPOP"}

Return {aDBFPED,aIndexes}


/*----------------------------------------------------------------------------
{Protheus.doc} GFECalcTabInf
Calcula o valor dos componentes com base nos dados informados no array aTabelaFrt
O array aTabelaFrt contem as seguintes informações:
[01]	Transportador
[02]	Numero da Tabela
[03]	Tipo Lotação
[04]	Atributo Faixa
[05]	Tipo Veiculo
[06]	Unid Medida
[07]	Kg/M3
[08]	Qtde Minima
[09]	Frete Mínimo
[10]	Comp Garantia
[11]	Considera Prazo?
[12]	Tipo de Prazo
[13]	Qtde Prazo
[14]	Contagem Prazo
[15]	Adiciona ISS?
[16]	Adiciona ICMS?
[17]	Rateia imposto
[18]	Componente Imposto
[19]	[N]	[01]	Código do Componente
[02]	Vl Fixo Normal
[03]	% Normal
[04]	Vl Unit Normal
[05]	Vl Fração
[06]	Vl Minimo Normal
[07]	Vl Limite
[08]	Vl Fixo Extra
[09]	% Extra
[10]	Vl Unit Extra
[11]	Forma de cálculo do excedente
[12]	Considera no total do frete?
[13]	Considera na base do imposto?
[14]	Considera na base do PIS/COFINS?
[15]	Considera no frete mínimo?


Uso: GFECalcTabInf(cNrCalc, cCdClFr, cCdTpOp, nQtCalc, @nVlFretMin)

@param  cNrCalc		Numero da unidade de calculo
@param	cCdClFr		Código da classificacao de frete
@param	cCdTpOp		Código do tipo de operacao
@param  nQtCalc     Quantidade para calculo
@param  nVlFretMin	Valor de referencia para frete minimo que será atualizado pela função

@sample GFECalcTabInf("00000001","1","",100,@nValFretMin)

@author Luciano de Araujo
@since 11/11/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFECalcTabInf(cNrCalc, cCdClFr, cCdTpOp, nQtCalc, nVlFretMin)

	Local cCatVal
	Local nX, nY, nQtde, nQtdePed, nQtdeFai
	Local nValCpn, nValor, nVlFretTot, nVlFrete
	Local nPos        := 0
	Local aCompCalc   := {}  // Array com os componentes calculados, que serao retornados pela funcao
	Local aComps      := {}  // Array com os componentes a serem calculados, combinando os componentes da tarifa com os componentes por emitente
	Local aCompVlFr   := {}  // Array com os componentes que são calculados sobre o valor do frete
	Local aAreaTRBTCF := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( GetArea() )
	Local cNrAgru
	Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")

	Default nVlFretMin := 0
	If cTpLocEntr != "1"
		cTpLocEntr := ""
	EndIf
	
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNrCalc})
	cNrAgru     := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")

	GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
	GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
	GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{cNrCalc, cCdClFr, cCdTpOp}) //dbSeek(cNrCalc+cCdClFr+cCdTpOp)

	While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. cNrCalc+cCdClFr+cCdTpOp == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")

		AddToLog(STR0543 + CRLF) //"    Faixas -> Usando dados de tabela de frete informados pelo usuário."

		nQtdePed := 0
		nQtdeFai := IF(aTabelaFrt[3]=="1",GFEConvUM(SuperGetMv("MV_UMPESO",,"KG"),aTabelaFrt[6],nQtCalc),nQtCalc)

		AddToLog(STR0340 + cValToChar(aTabelaFrt[9]) + STR0341 + cValToChar(nVlFretMin) + CRLF) //"      *** Frete mínimo da faixa: "###" x Frete mínimo selecionado: "
		If nVlFretMin < aTabelaFrt[9]
			nVlFretMin := aTabelaFrt[9]
		EndIf

		// Verifica a quantidade minima de calculo para a tarifa. Já está na unidade de medida da tarifa (GV7_UNICAL)
		IF nQtdeFai < aTabelaFrt[8]
			nQtdeFai := aTabelaFrt[8]
			nQtCalc  := GFEConvUM(aTabelaFrt[6],SuperGetMv("MV_UMPESO",,"KG"),aTabelaFrt[8])	// Converte a qtde minima para a unidade da faixa
			AddToLog(STR0342 + cValToChar(nQtdeFai) + CRLF) //"      *** Usando qtde. mínima da faixa: "
		EndIf

		// Acumula a quantidade original para utilizar no cálculo do pedágio
		nQtdePed += nQtCalc

		AddToLog(CRLF + STR0347 + CRLF + CRLF) //"    # Calculando valores dos componentes para as faixas encontradas..."

		aComps := {}	// Cada faixa pode ter um conjunto diferente de componentes

		AddToLog(STR0544 + CRLF)	 //"        Componentes gerais da tarifa na faixa "				 //"        Componentes informados:"

		For nX := 1 to len(aTabelaFrt[19])
			// Só adiciona se nao existir no array aComps
			If aScan(aComps,{|aComp| aComp[1] == aTabelaFrt[19,nX,1]}) == 0
				AddToLog("        " + aTabelaFrt[19,nX,1] + CRLF)
				aAdd(aComps,{aTabelaFrt[19,nX,1],;	// Código do componente
				aTabelaFrt[19,nX,2],;	// Valor fixo normal
				aTabelaFrt[19,nX,3],;	// Percentual normal
				aTabelaFrt[19,nX,4],;  // Valor unitario normal
				aTabelaFrt[19,nX,5],;	// Valor fração normal
				aTabelaFrt[19,nX,6],;	// Valor mínimo normal
				aTabelaFrt[19,nX,7],;	// Valor limite
				aTabelaFrt[19,nX,8],;	// Valor fixo extra
				aTabelaFrt[19,nX,9],;	// Percentual extra
				aTabelaFrt[19,nX,10],;	// Valor unitário extra
				aTabelaFrt[19,nX,11]})	// Forma de cálculo do excedente
			EndIf
		Next nX

		AddToLog(CRLF)

		if lCalcServ .and. Len(aComps) == 0
			AddToLog(CRLF + "Componente de Serviço não encontrado" + CRLF)
			AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 11)
			lError := .T.
		Endif

		For nY := 1 to len(aComps)

			nValor := nQtde := 0

			dbSelectArea("GV2")
			dbSetOrder(01)
			If dbSeek(xFilial("GV2")+aComps[nY,_CDCOMP])

				AddToLog(STR0353 + aComps[nY,_CDCOMP] + " - " + Posicione("GV2", 1, xFilial("GV2")+aComps[nY,_CDCOMP], "GV2_DSCOMP") + CRLF) //"        Calculando componente: "

				AddToLog(STR0355 + GFEFldInfo("GV2_ATRCAL", GV2->GV2_ATRCAL, 2)) //"          Atributo: "
				nValCpn := 0

				// Quando carga fracionada e atributo de calculo da faixa e do componente são igual, assume a quantidade da faixa para cálculo
				If aTabelaFrt[3] == "1" .AND. AllTrim(GV2->GV2_ATRCAL) == AllTrim(aTabelaFrt[4]) // Atributo da Faixa

					// Quando categoria do componente for Pedagio, utiliza a quantidade total e não a quantidade da faixa
					nValCpn := IF(GV2->GV2_CATVAL == "4",GFEConvUM(SuperGetMv("MV_UMPESO",,"KG"),aTabelaFrt[6] /*Unidade Calculo*/,nQtdePed), nQtCalc)
					AddToLog(STR0356) //" (Atributo Componente igual Atributo Faixa)"
				Else
					// Quando carga fechada ou atributos de cálculo da faixa e do componentes são diferentes, é necessário determinar a quantidade para cálculo
					AddToLog(IF(aTabelaFrt[3] == "1", STR0357, "")) //" (Atributo Componente diferente do Atributo Faixa)"

					If AllTrim(GV2->GV2_ATRCAL) != "9"	// Valor do Frete

						cIDVLAG := "1"
						If (GV2->GV2_CATVAL == "4") .OR. (GV2->GV2_IDVLRC == "2")
							cIDVLAG := "1"
						Else
							If GV2->( FieldPos("GV2_IDVLAG") ) > 0
								cIDVLAG := GV2->GV2_IDVLAG
							EndIf
						EndIf
						nValCpn := GFEQtdeComp( cNrAgru,;
												cNrCalc,;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
												GV2->GV2_ATRCAL,;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
												aTabelaFrt[7],;
												,;
												,;
												GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),; // Qtde Kg/M3
												0,;
												cIDVLAG,;
					              GetTpEntr( cTpLocEntr,cIDVLAG),;
					              GetLocEntr( cNrCalc ) )
					Else
						// O ULTIMO A SER CALCULADO, SOMATORIA DO VALOR TOTAL DO FRETE (TODOS OS COMPONENTES JA CALCULADOS)
						// Gravar o componente no array para calcular posteriormente
						aAdd(aCompVlFr,aComps[nY])
						AddToLog(STR0358 + CRLF + CRLF) //" - Cálculo postergado!"
						Loop	// Passa para o proximo componente
					EndIf
				EndIf
				
				If ExistBlock("GFEXFB02")
					nValCpn := ExecBlock("GFEXFB02",.f.,.f.,{ nValCpn })
				EndIf

				AddToLog(STR0198 + cValToChar(nValCpn) + CRLF) //" - Qtde. Cálculo: "

				// Calculo do valor do componente
				nValor := GFEVlComp(aComps[nY],nValCpn,@nQtde)

				// Gravacao do componente na lista de componentes calculados
				nPos := aScan(aCompCalc,{|x| x[1] == aComps[nY,_CDCOMP]})	// Componente já consta na lista?
				If nPos > 0
					AddToLog(STR0361 + cValToChar(nValor) + " (+" + AllTrim(STR(aCompCalc[nPos,_VALOR])) + STR0362 + cValToChar(nQtde) +;
					"(+" + AllTrim(STR(aCompCalc[nPos,_QTDE])) + ")" + CRLF + CRLF) //"          Somando com faixa anterior: Valor: "###"); Qtde.: "
					aCompCalc[nPos,_VALOR] += nValor
					aCompCalc[nPos,_QTDE]  += nQtde
				Else
					nPos := aScan(aTabelaFrt[19],{|x| x[1] == aComps[nY,_CDCOMP] })
					if nPos > 0

						// Verificando se componente é usado para frete garantia
						If aTabelaFrt[10] == aComps[nY,1]
							AddToLog(STR0363 + cValToChar(nValor) + STR0364 + cValToChar(nVlFretMin) + ")" + CRLF) //"          Componente é usado para FRETE GARANTIA. Comparando valor ("###") com o frete mínimo atual ("
							If nValor > nVlFretMin
								nVlFretMin := nValor
								AddToLog(STR0365 + cValToChar(nValor) + STR0366 + CRLF) //"          Assumindo valor do componente ("###") como frete mínimo."
							Else
								AddToLog(STR0367 + cValToChar(nVlFretMin) + ")." + CRLF) //"          Mantendo valor de frete mínimo ("
							EndIf

							/*Identificacao dos elementos no array aCompCalc: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
							aAdd(aCompCalc,{aComps[nY,_CDCOMP],GV2->GV2_CATVAL,nValor,nQtde,"2","2","2","2"})
						Else
							/*Identificacao dos elementos no array aCompCalc: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
							aAdd(aCompCalc,{aComps[nY,_CDCOMP],GV2->GV2_CATVAL,nValor,nQtde,aTabelaFrt[19,nPos,12],aTabelaFrt[19,nPos,13],aTabelaFrt[19,nPos,14],aTabelaFrt[19,nPos,15]})
						EndIf
						AddToLog(STR0368 + AllTrim(STR(nValor)) + STR0369 + AllTrim(Str(nQtde)) + STR0370 + GFEFldInfo("GV2_CATVAL",GV2->GV2_CATVAL,2) + CRLF + CRLF) //"          Calculado para esta faixa: Valor: "###"; Qtde.: "###"; Categoria: "
					EndIf
				EndIf
			Else
				AddToLog(CRLF + STR0371 + AllTrim(aComps[nY,_CDCOMP]) + STR0372 + CRLF) //"          ERRO!!! Componente "###" não está cadastrado!!!"
				AddErroCalc(cNrCalc, 11)
				lError := .T.
			EndIf	// Componente existe na GV2?
		Next nY // array de componentes da tarifa + componentes do emitente

		/************************************************/
		/*****      FRETE SOBRE O VALOR DO FRETE    *****/
		/************************************************/
		AddToLog(STR0373 + CRLF) //"      # Calculando componentes cujo atributo de cálculo é Valor do Frete..."

		// Obtem o valor total do frete calculado ate aqui
		nVlFrete := 0
		For nX := 1 to len(aCompCalc)
			IF aCompCalc[nX,_TOTFRE] == "1" // Componente soma no total do frete
				nVlFrete += aCompCalc[nX,_VALOR]
			EndIf
		Next nX

		nVlFretTot := nVlFrete

		If Empty(aCompVlFr)
			AddToLog(CRLF + STR0374 + CRLF) //"        Não há componentes para cálculo sobre o valor do frete."
		EndIf

		For nX := 1 to len(aCompVlFr)

			AddToLog(CRLF + STR0353 + aCompVlFr[nX,_CDCOMP] + " - " + Posicione("GV2",1,xFilial("GV2")+aCompVlFr[nX,_CDCOMP],"GV2_DSCOMP") + CRLF) //"        Calculando componente: "
			AddToLog(STR0375 + cValToChar(nVlFrete) + CRLF) //"          Valor de frete atual: "

			cCatVal := Posicione("GV2",1,xFilial("GV2")+aCompVlFr[nX,_CDCOMP],"GV2_CATVAL")
			nValor  := GFEVlComp(aCompVlFr[nX],nVlFrete,0)

			// Adicionar o valor de cada componente ao valor final de frete
			nVlFretTot += nValor

			nPos := aScan(aTabelaFrt[19],{|x| x[1] == aCompVlFr[nX,_CDCOMP]})

			if nPos > 0

				// Adiciona o componente na lista de componentes calculados
				aAdd(aCompCalc,{aCompVlFr[nX,_CDCOMP],cCatVal,nValor,nVlFrete,aTabelaFrt[19,nPos,12],aTabelaFrt[19,nPos,13],aTabelaFrt[19,nPos,14],aTabelaFrt[19,nPos,15]})

				AddToLog(STR0378 + AllTrim(STR(nValor)) + STR0369 + AllTrim(Str(nVlFrete)) + STR0370 + GFEFldInfo("GV2_CATVAL",cCatVal,2) + CRLF) //"        Componente calculado. Valor: "###"; Qtde.: "###"; Categoria: "
			End
		Next nX

		AddToLog(CRLF + STR0390 + cValToChar(nVlFretTot) + CRLF + CRLF) //"    -> Valor de Frete para esta tarifa: "

		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //DbSelectArea(cTRBTCF)
		GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //DbSkip()

		//limpando o Array
		aComps    := {}  // Array com os componentes a serem calculados, combinando os componentes da tarifa com os componentes por emitente
		aCompVlFr := {}
	EndDo

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRBTCF,5) //RestArea(aAreaTRBTCF)

Return aCompCalc // FIM GFECalcTabInf()


/*----------------------------------------------------------------------------
Função usada na simulação para permitir utilizar os trechos fornecidos sem que
seja preciso duplicá-los.
Recebe o parâmetro:
lAltera: indica o sentido da troca dos trechos
.T. = CALBAS -> NRCALC
.F. = NRCALC -> CALBAS
----------------------------------------------------------------------------*/
Static Function GFEAjusTre(lAltera)

	Local aRecnoTRE	:= {}
	Local cNrCalc   := if(lAltera,GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
	Local cNrCalc2  := if(lAltera,GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"),GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS"))
	Local nX        := 0

	// No caso do calculo ser o proprio calculo base, não terá o campo CALBAS preenchido
	// Tambem impede a função de "zerar" os número de cálculo dos trechos quando chamada com .F.
	if Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS")) .OR. Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))
		Return NIL
	EndIf

	// Obtém os trechos do calculo de origem
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(1)
	GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc}) //dbSeek(cNrCalc)
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .AND. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == cNrCalc
		//aAdd(aRecnoTRE,GFEXFB_GRECNO(lTabTemp, cTRBTRE, 7))
		GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
		GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC",cNrCalc2)
		GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)
		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(dbSkip())
	EndDo


	If !lTabTemp
		aTRBTRE2 := aClone(aTRBTRE1)
		aTRBTRE3 := aClone(aTRBTRE1)
		aTRBTRE4 := aClone(aTRBTRE1)
		aSort(aTRBTRE1,,,{|x,y| x[13]                         < y[13]})
		aSort(aTRBTRE2,,,{|x,y| x[04]+x[01]+x[02]+x[03]+x[05] < y[04]+y[01]+y[02]+y[03]+y[05]})
		aSort(aTRBTRE3,,,{|x,y| x[12]+x[05]+x[10]+x[11]       < y[12]+y[05]+y[10]+y[11]})
		aSort(aTRBTRE4,,,{|x,y| x[12]+x[03]+x[05]+x[10]+x[11] < y[12]+y[03]+y[05]+y[10]+y[11]})
	EndIf
	// Atualiza os trechos com o cálculo de destino
//	For nX := 1 to len(aRecnoTRE)
//		dbSelectArea(cTRBTRE)
//		dbGoto(aRecnoTRE[nX])
//		RecLock(cTRBTRE,.F.)
//		(cTRBTRE)->NRCALC := cNrCalc
//		MsUnLock(cTRBTRE)
//	Next nX

Return NIL	// FIM GFEAjusTre()


/*----------------------------------------------------------------------------
{Protheus.doc} GFERatImp
Função para ratear o imposto entre os componentes, recebe os parametros necessários
para encontrar os componentes e fazer o rateio

Uso: GFERatImp(cNrCalcImp, aParamComp, nVlFrete, nVlImposto)

@param cNrCalcImp - Numero do Calc para achar o Componente
@param aParamComp - Array com informações sobre os componentes (se totaliza no frete, se é base para imposto, etc.)
@param nVlFrete   - Valor de frete somado para todos os componentes
@param nVLImposto - Valor do Imposto a ser rateado

@sample GFERatImp("0000001","1","1","1",1000,200)

@author Luiz Fernando Soares
@since 27/01/10
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFERatImp (cNrCalcImp, aParamComp, nVlFrete, nVLImposto)

	Local nVlImpComp := 0 // Valor de imposto do componente
	Local lUsaArray  := UsaArrayTab()
	Local cTotFrete  := "1"
	Local cTotImp    := "1"
	Local nPos       := 0

	// Variáveis para compensação do rateio
	Local nTotImpComp := 0
	Local nMaiorValor := 0
	Local nRecnoMaior := 0

	//Buscar os componentes//
	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
	GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
	GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{cNrCalcImp}) //dbSeek(,.T.) // busca todos registros de componentes do mesmo calculo
	While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
			GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == cNrCalcImp
		if lUsaArray
			nPos := aScan(aTabelaFrt[19],{|x| x[1]==GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")})
			if nPos > 0
				cTotFrete := aTabelaFrt[19,nPos,12]	// Totaliza no valor de frete?
				cTotImp   := aTabelaFrt[19,nPos,13] // Totaliza no valor de base do imposto?
			EndIf
		Else
			nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == cNrCalcImp })
			If nPos > 0
				cTotFrete := aParamComp[nPos,2]
				cTotImp   := aParamComp[nPos,3]
			EndIf
		EndIf

		AddToLog(CRLF + STR0272 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF) //"        Verificando componente "
		If cTotFrete == "1" /* SIM */ .and. cTotImp == "1" /* SIM */
			AddToLog(STR0273 + CRLF) //"        Considera no total do frete e é base para imposto. Efetuando rateio..."
			AddToLog(STR0274 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + ") ") //"        Valor Componente ("

			nVlImpComp := NoRound((GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") / nVlFrete) * nVLImposto, 2)
			nTotImpComp += nVlImpComp

			If nVlImpComp > nMaiorValor
				nMaiorValor := nVlImpComp
				nRecnoMaior := GFEXFB_GRECNO(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(Recno()) 
			EndIf

			GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + nVlImpComp)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLocK(cTRBCCF)

			AddToLog(STR0275 + cValToChar(nVlImpComp) + ") = " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + CRLF) //" + Imposto ("
		Else
			AddToLog(STR0276 + CRLF) //"        Não considera no rateio. Não soma no total do frete OU não é base para imposto."
		EndIf

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip(
	EndDo

	// Compensação de diferenças devido ao rateio
	If nVlImposto <> nTotImpComp
		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_HGOTO(lTabTemp, cTRBCCF, 9, nRecnoMaior) //dbGoTo()
		If !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9)

			GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + (nVlImposto - nTotImpComp))
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLocK(cTRBCCF)

			AddToLog(CRLF + Space(8) + STR0621 + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")) + STR0622 + cValToChar(nVlImposto - nTotImpComp) + CRLF) //"Compensando diferença de rateio no componente " ### " somando "
		EndIf
	EndIf

Return	//FIM GFERatImp()


/*----------------------------------------------------------------------------
{Protheus.doc} GravaFrete
Grava Frete.
Uso: GFECLCFRT

@param nTabProv	Indica se deve ser usada a tabela de provisão
@sample GravaFrete(.T.)

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function GravaFrete(nTabProv)

	Local cFinCalc, cTpTransp, cEmiRed, cTpCalculo, lTemUsoCons := .F.
	Local nSeq, nX
	Local aCalcDocs   := {}		// Array para os calculos existente a serem verificados
	Local aDoctoCarga := {}		// Array para os documentos de carga que estão sendo calculados
	Local lGravaCalc  := .T.	// Indica se o calculo ao qual o documento de carga esta vinculado pode ser gravado
	Local lDesfazCalc := .F.	// indica se o calculo deve ser desfeito porque uma das validações excedeu os limites dos parametros
	Local cRetVlrMax  := "0" 	// Indica as ações a serem tomadas se algum valor exceder os limites dos parametros
	Local nQtCalc     := 0
	Local cCredPC
	Local aAreaTRE
	Local aTempErr := {}
	Local lLotaVeic
	Local cCredPCTF
	Local cAgruPC := ""
	Local lCalcPc := SuperGetMv("MV_GFEOPC",.F.,"0") == "1" // Calcula o peso cubado
	Local cMsg := ""
	Local cCredIcms := GetNewPar("MV_GFECRIC", "1")
	Local cIcmsSt   := SuperGetMv("MV_ICMSST",,"1")
	Local cFormCredICMS := GetNewPar("MV_CRDPAR", "1")
	Local lCrdSim := .F.

	dbSelectarea("GWN")
	lLotaVeic := GFEVerCmpo({"GWN_FECHAM"})

	AddToLog(CRLF + STR0277 + CRLF + CRLF) //"5. Gravando cálculos de frete..."

	// Verifica se os documentos de carga possuem calculos de frete na base
	AddToLog(STR0278 + CRLF + CRLF) //"  Procurando cálculos de frete para os documentos de carga..."

	GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
	GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBDOC, @aDocCarg, 1) //dbGotop()
	While !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCarg, 1) //Eof()

		// Adiciona o documento de carga no array, que será usado na validação mais abaixo
		aAdd(aDoctoCarga,GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"))

		nQtCalc := len(aCalcDocs)

		dbSelectArea("GWH")
		dbSetOrder(02)
		dbSeek(xFilial("GWH")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC")+GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC"))
		While !Eof() .AND. GWH->GWH_FILIAL == xFilial("GWH") .AND. GWH->GWH_EMISDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC") .AND. GWH->GWH_SERDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC") .AND. GWH->GWH_NRDC == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC")
			dbSelectArea("GWF")
			dbSetOrder(01)
			if dbSeek(xFilial("GWF")+GWH->GWH_NRCALC)

				// Revisar quando a rotina estiver apta para gerar outros tipos de calculo (reentrega, devolucao)
				If aScan(aCalcDocs,{|cNrCalc| cNrCalc == GWH->GWH_NRCALC}) == 0 .and. (GWF->GWF_TPCALC $ "168") // 1-Normal, 6-Redespacho, 8-Provisao
					aAdd(aCalcDocs, GWH->GWH_NRCALC)
					AddToLog(STR0279 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC") + STR0280 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC") + STR0024 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC") + STR0281 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC") + ; //"  Doc.Carga (Tp.Doc "###"; Emissor "###"; Série "###"; Nr.Doc "
					STR0282 + GWH->GWH_NRCALC + STR0283 + GFEFldInfo("GWF_TPCALC",GWF->GWF_TPCALC,2) + ")" + CRLF) //") está relacionado ao cálculo de frete ("###", tipo "
				EndIf
			EndIf

			dbSelectArea("GWH")
			dbSkip()
		EndDo

		// Nenhum calculo foi adicionado a lista
		If len(aCalcDocs) == nQtCalc
			AddToLog(STR0279 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"CDTPDC") + STR0280 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"EMISDC") + STR0024 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"SERDC") + STR0281 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRDC") + ; //"  Doc.Carga (Tp.Doc "###"; Emissor "###"; Série "###"; Nr.Doc "
			STR0284 + CRLF) //") não possui vinculo com cálculo de frete"
		EndIf

		GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
		GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
	EndDo

	// Verifica se todos os documentos de carga dos cálculos encontrados estão sendo considerados na rotina
	For nX := 1 To Len(aCalcDocs)
		lGravaCalc := .T.

		// Quando realizando cálculo de serviço não elimina outros cálculos
		If lCalcServ
			Exit
		EndIf

		If nTabProv != 0
			//
			// Validações para quando o cálculo é de Provisão/Estimativa
			//
			If Posicione("GWF",1,xFilial("GWF")+aCalcDocs[nX],"GWF_TPCALC") == "8"
				GFEDelCalc(aCalcDocs[nX])
				AddToLog(STR0297 + aCalcDocs[nX] + STR0298 + CRLF) //"  Cálculo de frete "###" eliminado."
			EndIf
		Else
			// Verifica se os documentos de carga dos cálculos de frete	encontrados acima estão sendo considerados neste processo de cálculo
			// Se algum documento de carga estiver fora do processo e o calculo não for de provisão, não permite apagar o cálculo
			If !GFEVldDocCalc(aCalcDocs[nX], aDoctoCarga) .AND. Posicione("GWF",1,xFilial("GWF")+aCalcDocs[nX],"GWF_TPCALC") != "8" // Provisao
				lGravaCalc := .F.
				AddToLog(STR0285 + aCalcDocs[nX] + STR0286 + CRLF) //"  Um dos documentos de carga do cálculo "###" não foi considerado nesta execução de cálculo de frete."
			EndIf

			// Valida o calculo de frete existente em relacao aos documentos de frete
			If !GFEVldDocFrete(aCalcDocs[nX])
				lGravaCalc := .F.
				AddToLog(STR0285 + aCalcDocs[nX] + STR0287 + CRLF) //"  Um dos documentos de carga do cálculo "###" está vinculado a documento de frete."
			EndIf

			// Valida o calculo de frete existente em relacao a pre-fatura
			If !GFEVldPreFat(aCalcDocs[nX])
				lGravaCalc := .F.
				AddToLog(STR0288 + aCalcDocs[nX] + STR0289 + CRLF) //"  Cálculo "###" está associado a pré-fatura de frete."
			EndIf

			If !GFEVldContr(aCalcDocs[nX])
				lGravaCalc := .F.
				AddToLog(STR0288 + aCalcDocs[nX] + STR0290 + CRLF) //"  Cálculo "###" está associado a contrato com autônomo."
			EndIf

			If !lGravaCalc
				AddToLog(STR0288 + aCalcDocs[nX] + STR0291 + CRLF) //"  Cálculo "###" não pode ser eliminado."
				AddErroCalc("GEN", 12, {aCalcDocs[nX], "GWF"})
			Else
				// Valida o calculo quanto a ovimentos contabeis integrados no ERP
				If !GFEVldMovCtb(aCalcDocs[nX])
					AddToLog(STR0288 + aCalcDocs[nX] + STR0292 + CRLF) //"  Cálculo "###" possui movimentos contábeis enviados ou atualizados no ERP."

					// Estorna o movimento contábil gerado para o cálculo, caso este seja de provisao
					cTpCalc := Posicione("GWF",1,xFilial("GWF")+aCalcDocs[nX],"GWF_TPCALC")
					If cTpCalc == "1"	// Normal
						AddToLog(STR0294 + aCalcDocs[nX] + STR0295 + CRLF) //"  Alterando tipo do cálculo "###" para Provisão..."
						dbSelectArea("GWF")
						dbSetOrder(01)
						If dbSeek(xFilial("GWF")+aCalcDocs[nX])
							RecLock("GWF",.F.)
							GWF->GWF_TPCALC := "8"	// Provisão
							MsUnLock("GWF")
						EndIf
					EndIf
				Else
					// Não exclui cálculos de estimativa
					// Não exclui cálculos simulados
					If Posicione("GWF",1,xFilial("GWF")+aCalcDocs[nX],"GWF_TPCALC") != "8";
					.And. Posicione("GWF",1,xFilial("GWF")+aCalcDocs[nX],"GWF_ORIGEM") != "4"
						// Apaga o calculo de frete e seus relacionamentos, incluindo movimentos contábeis
						GFEDelCalc(aCalcDocs[nX])
						AddToLog(STR0297 + aCalcDocs[nX] + STR0298 + CRLF) //"  Cálculo de frete "###" eliminado."
					EndIf
				EndIf
			EndIf
		EndIf
	Next nX

	cNewCod := " "

	// Verifica se deverá ser tomado alguma ação em relação ao cálculo e romaneio
	If lGravaCalc .And. !lSimulacao
		If (cRetVlrMax:= GFEVlrMaxVld()) != "0" // verifica, valida valores, adiciona no array de erro e adiciona no log
			If "5" $ cRetVlrMax .Or. "6" $ cRetVlrMax .Or. "7" $ cRetVlrMax .Or. "8" $ cRetVlrMax // Desfazer cálculo
				lDesfazCalc :=.T.
			EndIf
		EndIf
	EndIf


	If lDesfazCalc ==.T. //se desfaz o cálculo por parametrização do sistema
		lError := .T.
		lGravaCalc :=.F.
	ElseIf lGravaCalc ==.F. .And. lDesfazCalc ==.F. //se nao grava o calculo por outros motivos
		lError := .T.
	EndIf

	AddToLog(CRLF + STR0299 + CRLF + CRLF) //"# Gravando unidades de cálculo..."

	If lGravaCalc
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
		GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoTop()
		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBUNC, @aTRBUNC1))
		EndIf
		//para cada unidade de calculo
		While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6)
			lTemUsoCons := .F.
			If !IsBlind() .AND. lHideProcess == .F.
				oProcess:incRegua2(OemToAnsi(STR0052 + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")))) //"Unidade de cálculo "
			EndIf
			If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VALTAB") == .F.
				AddToLog(STR0300 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") + STR0301 + CRLF) //"  Unidade de cálculo "###" não foi gravada. Verifique o log acima para mais informações."
				GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
				GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
				Loop
			EndIf

			// Grava  o EMIRED de acordo com o transportador do trecho seguinte
			// cria a sequencia do registro corrente e acrescenta 1 para verificar
			// se tem um trecho seguinte
			nSeq := 0 //variavel para armazenar a sequencia
			cEmiRed := ""
			cTpCalculo := ""
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")) // pega o trecho corrente

			While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .AND. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
				nSeq := VAL(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ")) // grava a sequencia do trecho corrente
				nSeq++             //acrescenta mais um na sequencia

				aAreaTRE  := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(getArea())
				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE4) //dbSelectArea(cTRBTRE)
				GFEXFB_BORDER(lTabTemp,cTRBTRE,04,7) //dbSetOrder(04)

				If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE4, 7,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE4, 7,"NRGRUP") + ;
																 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE4, 7,"NRDC")   + ;
																 STRZERO(nSeq,2)})// verifica se existe um trecho seguinte e então grava o cEmiRed
					cEmiRed := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE4, 7,"CDTRP") // variavel sera gravada para atualizar o campo GWF_EMIRED
				endIf

				GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7) //RestArea(aAreaTRE)
				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
				GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //
				GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()

			enddo

			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(01) )
			If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")})

				GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
				GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //(cTRBDOC)->( dbSetOrder(02) )
				//If (cTRBDOC)->( dbSeek((cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC) ) .And. GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"USO") == "2"
				If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) .And. GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"USO") == "2"
					lTemUsoCons := .T.
				EndIf

			EndIf

			//posiciona trecho com mesmo Numero Calculo
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek()

			//posiciona Grupo de Entrega com mesmo Numero Grupo
			GFEXFB_1AREA(.F.,, @aTRBGRB1)
			GFEXFB_BORDER(.F.,,03,4)
			cGrupo := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")
			GFEXFB_CSEEK(.F.,, @aTRBGRB1, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")}) //dbSeek((cTRBTRE)->NRGRUP,.T.)

			// Verifica a finalidade do calculo
			cTpTransp := POSICIONE("GU3",1,XFILIAL("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),"GU3_AUTON")
			if cTpTransp == "1"
				cFinCalc := "3"	// Contrato com Autonomo
			else
				if GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") <> GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")
					cFinCalc := "1"	// Conhecimento de Carga (CTRC)
				else
					cFinCalc := "2"	// Nota Fiscal de Servico (NFS)
				endif
			endif

			If nTabProv != 0
				cTpCalculo := "8"   // Cálculo de provisão
			Else
				// verifica o tipo de calculo se for a partir do 2 trecho deve gravar redespacho//
				if GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"SEQTRE") > "01"
					cTpCalculo := "6"	// Redespacho
				else
					cTpCalculo := "1"	// Normal
				endif
			Endif

			if lCalcServ
				cTpCalculo := "7"
			endif

			/* Verifica o tipo de frete para definir o pagador,
			se for cif ou cif com redes e o remetente
			se for fob ou fob com redes e o destinatario */
			if GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"TPFRET") == "1" .or. GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"TPFRET") == "2"
				cPagador := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"CDREM")
			else
				cPagador := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"CDDEST")
			endif

			cNewCod := GETSXENUM("GWF","GWF_NRCALC")

			If lLotaVeic .And. !Empty(GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")) .And. !lSimulacao
				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->(dbSetOrder(1))
				If GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //(cTRBTCF)->(dbSeek((cTRBUNC)->NRCALC))
					dbSelectarea("GWN")
					GWN->(dbSetOrder(1))
					If GWN->(dbSeek(xFilial("GWN") + GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")))
						dbSelectArea("GV9")
						GV9->(dbSetOrder(1))
						dbSelectArea("GVA")
						dbSetOrder(01)
						dbSeek(xFilial("GVA")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))
										
						If (GVA->GVA_TPTAB == "1") //Tabela de Normal
							cCDTRPF := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")	
							cNRTABF := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB")	
						else 	
							cCDTRPF := GVA->GVA_EMIVIN
							cNRTABF := GVA->GVA_TABVIN
						endif 			
						RecLock("GWN",.F.)
						If GV9->(dbSeek(xFilial("GV9") + cCDTRPF + cNRTABF + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"))) .And. GV9->GV9_TPLOTA == "3"
							If cTpCalculo == "6" // Redespacho
								AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 20,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},,.T.)
								AddToLog(CRLF +"  Alerta: Unidade de calculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")) +" possuí redespacho e foi utilizado uma tabela de negociação para Veículo Dedicado" + CRLF )
								GWN->GWN_FECHAM := "1"
							Else
								GWN->GWN_FECHAM := "2"
							EndIf
						Else
							GWN->GWN_FECHAM := "1"
						EndIf
						MsUnlock("GWN")
					EndIf
				EndIf
			EndIf


			//Atualiza os alertas, se existirem
			For nX := 1 To Len (aErroCalc)
				If AllTrim(aErroCalc[nX][3]) == AllTrim(GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")) .And. aErroCalc[nX][5] == .T. .And. aErroCalc[nX][1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
					aErroCalc[nX][1] := cNewCod
				EndIf
			Next nX



			//GRAVA AS INFORMACOES DE TODAS AS TABELAS REFERENTES AO CALCULO
			dbSelectArea("GWF")
			dbSetOrder(01)

			RecLock("GWF",.T.)
			GWF->GWF_FILIAL := xFilial("GWF")
			GWF->GWF_NRCALC := cNewCod
			GWF->GWF_EMIREM := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"CDREM")
			GWF->GWF_EMIDES := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"CDDEST")
			GWF->GWF_EMIRED := cEmiRed
			GWF->GWF_EMIPAG := cPagador
			GWF->GWF_BASICM := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"BASICM")
			GWF->GWF_BAPICO := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"BAPICO")
			GWF->GWF_TRANSP := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
			GWF->GWF_ORIGEM := "1"
			GWF->GWF_TPCALC := cTpCalculo
			GWF->GWF_TPFRET := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"TPFRET")
			GWF->GWF_FINCAL := cFinCalc
			GWF->GWF_TPTRIB := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"TPTRIB")
			GWF->GWF_CIDORI := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM")
			GWF->GWF_CIDDES := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")

			IF lCalcServ
				GWF->GWF_NROCO := cNrOcor
			Endif

			//
			// Quando calculo de estimativa/provisão, grava a data de emissão do documetno de carga como data de "criação" do cálculo
			//
			If cTpCalculo == "8"
				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
				GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
				GFEXFB_2TOP(lTabTemp, cTRBTRE, @aTRBTRE1, 7) //(cTRBTRE)->( dbGoTop() )
				GWF->GWF_DTCRIA := Posicione("GW1",1,xFilial("GW1") + ;
													 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
													 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
													 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
													 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC"),"GW1_DTEMIS")
			Else
				If lCalcDataBase
					GWF->GWF_DTCRIA := DDATABASE
				Else
					GWF->GWF_DTCRIA := Date()
				EndIf
			EndIf

			GWF->GWF_HRCRIA := SubStr(TIME(), 1, 5)
			GWF->GWF_IDFRVI := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"IDFRVI")
			GWF->GWF_CARREG := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"CARREG")
			GWF->GWF_CIDENT := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"ENTNRC")

			If (!empty(GW1->GW1_NRROM)) .and. (AllTrim(GWF->GWF_NROCO) == AllTrim(GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")))
				GWF->GWF_NRROM  := GW1->GW1_NRROM
			Else
				GWF->GWF_NRROM  := if(AllTrim(GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU")) == "99999999", "", GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU"))
			Endif
			GWF->GWF_PCICMS := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"PCICMS")
			GWF->GWF_PCREIC := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"PCREIC")
			GWF->GWF_VLCOFI := GFETratDec(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VLCOFI"),0,.T.)
			GWF->GWF_VLICMS := GFETratDec(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VLICMS"),0,.T.)
			GWF->GWF_ICMRET := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"ICMRET")
			GWF->GWF_VLPIS  := GFETratDec(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VLPIS"),0,.T.)
			GWF->GWF_BASISS := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"BASISS")
			GWF->GWF_PCISS  := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"PCISS")
			GWF->GWF_VLISS  := GFETratDec(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VLISS"),0,.T.)
			GWF->GWF_DTPREN := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"DTPREN")
			GWF->GWF_HRPREN := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"HRPREN")
			GWF->GWF_AGRUP  := "2"
			GWF->GWF_USUCRI := cUserName
			GWF->GWF_SEQTRE := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"SEQTRE")
			GWF->GWF_ADICIS := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"ADICIS")

			// Cálculo de serviço para ocorrência e tipo de imposto ISS (Cidade Origem ou Destino)
			If lCalcServ .AND. (cServTpImp == "2" .OR. cServTpImp == "3")
				GWF->GWF_IMPOST := "2"
				GWF->GWF_OBS 	:= "Imposto de ISS com base na cidade de " + If(cServTpImp == "2", "origem", "destino") + " conforme tipo de imposto cadastrado no tipo de ocorrência."
			Else
				If GWF->GWF_CIDORI == GWF->GWF_CIDDES
					GWF->GWF_IMPOST := "2"
				Else
					GWF->GWF_IMPOST := "1"
				Endif
			EndIf

			If lCalcPc .And. cTpCalculo == "1" .And. !(cAgruPC $ "'" + GWF->GWF_NRROM + "'") // Somente o transportador do cálculo normal pode gravar o
				If !Empty(cAgruPC)
					cAgruPC += ","
				EndIf
				cAgruPC += "'" + GWF->GWF_NRROM + "'" // Agrupador para auxiliar nos filtros SQL
			EndIf

			/* Definição Credito ICMS */
			// Definindo o campo CRDICM para os tipos de tributação
			If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"TPTRIB") $ "3;4;7"
				// Quando o tipo de tributação for "Substituição Tributária", "Diferida" ou "Presumida"
				// é verificado o parâmetro "ICMS ST", sendo 1 igual a tributado e 2 igual a não
				If cIcmsSt == "1"
					GWF->GWF_CRDICM := "1"
				Else
					GWF->GWF_CRDICM := "2"
				EndIf
			ElseIf GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"TPTRIB") $ "2;6"
				// Quando o tipo for "Isento" ou "Outros", o documento não será tributado
				GWF->GWF_CRDICM := "2"
			Else
				// O else é referente aos valores "Tributado" ou "Reduzido", nesse caso o documento será tributado
				GWF->GWF_CRDICM := "1"
			EndIf 
			// Finalizada a definição do crédito de ICMS conforme tipo de tributação

			// Após definir o Crédito de ICMS pelo tipo de tributação, caso esse seja Sim é validado o parâmetro da Forma de Crédito de ICMS
			If GWF->GWF_CRDICM == "1"
				If cCredIcms == "1" //Tributado
					// Parâmetro que indica se o Crédito ICMS é pela Regra Sistema(Crédito Total)
					// ou se é Conforme Itens Nota(Crédito Parcial), respectivamente igual a 1 e 2
					If alltrim(cFormCredICMS) == alltrim("2")
						// Opção referente ao Crédito de ICMS Conforme Itens Nota(Crédito Parcial)
						dbSelectArea("GW1")
						dbSetOrder(9)
						If dbSeek(xFilial("GW1")+GWF->GWF_NRROM)
							// Percorre todos os relacionamentos documentos de carga com o cálculo
							While !EoF() .And. GW1->GW1_FILIAL+GW1->GW1_NRROM == xFilial("GW1")+GWF->GWF_NRROM
								dbSelectArea("GW8")
								dbSetOrder(2)
								If dbSeek(xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
									// Percorre todos os itens do documento de carga relacionado ao cálculo
									// Obs: Está sendo utilizada a tabela teporária visto que a GWH ainda nõ foi criada para este cálculo
									While !EoF() .And. GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC == ;
									xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC
										// Verifica se o item possui a informação de credita ICMS como Sim
										// Caso possua atribui verdadeiro a variável que indica se existe algum item que credita ICMS
										// Senão passa ao próximo item deste documento de carga e depois ao próximo documento de carga relacionado ao cálculo
										If GW8->GW8_CRDICM == "1"
											// Atribui verdadeiro a variável que indica se existe algum item que credita ICMS
											lCrdSim := .T.
											EXIT // Encerra o While dos itens do documento de carga, pois já existe um que credita ICMS
										EndIf
										GW8->(dbSkip())
									EndDo
								EndIf
								If lCrdSim
									EXIT // Encerra o While dos documentos de carga, pois já existe um item que credita ICMS
								EndIf
								GW1->(dbSkip())
							EndDo
						EndIf
						// Verifica a variável que indica se existe algum item que possua o Crédito de ICMS como Sim
						// Caso exista o documento de frete credita ICMS, senão o documento não credita ICMS
						If lCrdSim == .F.
							// Credita como Não
							GWF->GWF_CRDICM := "2"
						EndIf
					Else
						// Opção referente ao Crédito de ICMS Regra Sistema(Crédito Total)
						// Verifica se o cálculo possui documentos relacionados que sejam Uso e Consumo
						If lTemUsoCons
							dbSelectArea("GW1")
							dbSetOrder(9)
							dbSeek(xFilial("GW1") + GWF->GWF_NRROM)
							// Verificação do sentido da nota fiscal, sendo 1 igual a Entrada
							If(Posicione("GV5", 1, xFilial("GV5") + GW1->GW1_CDTPDC, "GV5_SENTID") == "1")
								// Credita como Não
								GWF->GWF_CRDICM := "2"
							EndIf
						EndIf
					EndIf
				Else
					// Credita como Não
					GWF->GWF_CRDICM := "2"
				EndIf
			EndIf
			/* Fim Definição Credito ICMS */

			/* Crédito PIS/COFINS */
			cCredPC := GetNewPar("MV_GFEPC", "1", GWF->GWF_FILIAL)
			cCredPCTF := GetNewPar("MV_PICOTR", "2", GWF->GWF_FILIAL)

			If Empty(cCredPC)
				cCredPC := "1"
			EndIf

			If Empty(cCredPCTF)
				cCredPCTF := "2"
			EndIf

			If cCredPC == "2" .Or. GWF->GWF_FINCAL == "3" .Or. lTemUsoCons
				GWF->GWF_CRDPC := "2"
			ElseIf (Posicione("GU3", 1, xFilial("GU3") + GWF->GWF_EMIREM, "GU3->GU3_EMFIL") == "1";
			.And. Posicione("GU3", 1, xFilial("GU3") + GWF->GWF_EMIDES, "GU3->GU3_EMFIL") == "1");
			.And. SubStr(Posicione("GU3", 1, xFilial("GU3") + GWF->GWF_EMIREM, "GU3->GU3_IDFED"), 1, 8) == SubStr(Posicione("GU3", 1, xFilial("GU3") + GWF->GWF_EMIDES, "GU3->GU3_IDFED"), 1, 8);
			.And. cCredPCTF == "2"
				GWF->GWF_CRDPC := "2"
			Else
				GWF->GWF_CRDPC := "1"
			EndIf

			MsUnLock("GWF")
			AddToLog(STR0302 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") + STR0303 + GWF->GWF_NRCALC + CRLF) //"  Unidade de calculo "###" gravada com número "
			ConfirmSX8()

			//percorre tabelas do calculos de frete relacionadas
			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC,.T.)
			While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")
				AddToLog("   > FILIAL: " + GWF->GWF_FILIAL)
				AddToLog(", CDCLFR: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"))
				AddToLog(", CDTPOP: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"))
				AddToLog(", NRTAB: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))
				AddToLog(", NRNEG: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"))
				AddToLog(", CDFXTV: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV"))
				AddToLog(", NRROTA: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA"))
				AddToLog(", CDTPVC: " + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC") + CRLF)
				SaveLog()

				RecLock("GWG",.T.)
				GWG->GWG_FILIAL := GWF->GWF_FILIAL
				GWG->GWG_NRCALC := GWF->GWF_NRCALC
				GWG->GWG_CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
				GWG->GWG_CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
				GWG->GWG_DTVALI := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE")
				GWG->GWG_CDEMIT := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")
				GWG->GWG_NRTAB  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB")
				GWG->GWG_NRNEG  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")
				GWG->GWG_CDFXTV := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")
				GWG->GWG_CDTPVC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC")
				GWG->GWG_NRROTA := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA")
				GWG->GWG_QTM3   := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
				GWG->GWG_QTPESO := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
				GWG->GWG_PESCUB := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
				GWG->GWG_QTITEM := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
				GWG->GWG_VLMERC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
				GWG->(MsUnLock())

				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
			enddo

			//percorre os trechos do calculo de frete relacionado
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")})
			while !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .and. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")

				RecLock("GWH",.T.)
				GWH->GWH_FILIAL := xFilial("GWH")
				GWH->GWH_NRCALC := GWF->GWF_NRCALC
				GWH->GWH_CDTPDC := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC")
				GWH->GWH_EMISDC := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC")
				GWH->GWH_SERDC  := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")
				GWH->GWH_NRDC   := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")
				MsUnLock("GWH")

				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
				GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()
			enddo

			//percorre os componentes do calculo de frete relacionada
			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek(,.T.)
			While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")

				RecLock("GWI",.T.)
				GWI->GWI_FILIAL := xFilial("GWI")
				GWI->GWI_NRCALC := GWF->GWF_NRCALC
				GWI->GWI_CDCLFR := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR")
				GWI->GWI_CDTPOP := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP")
				GWI->GWI_CDCOMP := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")
				GWI->GWI_VLFRET := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
				GWI->GWI_QTCALC := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"QTDE")
				GWI->GWI_IDMIN  := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"IDMIN")
				GWI->GWI_TOTFRE := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE")
				MsUnLock("GWI")

				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
			EndDo

			If !IsBlind() .AND. lHideProcess == .F.
				oProcess:IncRegua1("Contabilizando")
				oProcess:SetRegua2(0)
				oProcess:IncRegua2("Gerando grade contábil")
			EndIf

			aRetRateio := GFERatCal(nTabProv != 0, GWF->GWF_NRCALC, oProcess)
			If aRetRateio[1] == .F.
				If !IsInCallStack("GFEA088")
					Alert(STR0304 + GWF->GWF_NRCALC + ". Verifique o arquivo de Log do Rateio para maiores informações.") //"Não foi possível gerar movimentos contábeis para o cálculo: "
				EndIf

				AddToLog(STR0305 + GWF->GWF_NRCALC + ". Verifique o arquivo de Log do Rateio para maiores informações." + CRLF) //"  Não foi possível gerar movimentos contábeis para o cálculo: "
			Endif

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
		EndDo
		If !Empty(cAgruPC)

			cMsg := GfeAtuPesC(cAgruPC) // Atualiza o peso cubado dos itens somente dos romaneios envolvidos
			If Empty(cMsg)
				AddToLog("Conforme o parâmetro MV_GFEOPC, foi gravado nos itens dos documentos de carga o seu respectivo Peso Cubado." + CRLF)
			Else
				AddToLog("Ocorreu o seguinte erro durante a atualização do peso cubado nos itens:" + cMsg + CRLF)
			EndIf


		EndIf
	Else
		AddToLog(STR0306 + CRLF) //"  Não foi possível gravar as unidades de calculo geradas!!!"
		AddToLog(STR0307 + CRLF) //"  Um ou mais cálculos existentes para os documentos de carga não puderam ser eliminados."
		AddToLog(STR0308 + CRLF) //"  Verifique o log acima para mais informações."
	EndIf

Return	// FIM GravaFrete()


/*----------------------------------------------------------------------------
{Protheus.doc} GFEESCTAB
Escolha da tabela de frete.
Uso: GFECLCFRT

@sample GFEESCTAB()

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEESCTAB()

	Local cCadastro := OemToAnsi(STR0309) //"Seleção de Tabela de Frete"
	Local nAlt := (GetScreenRes()[2]-150)
	Local nLrg := (GetScreenRes()[1]-150)
	Local oDlg, oListTbl
	Local asMenu, oMenu
	Local oListDoc
	Local aItens := {}
	Local nX := 0
	Local aRet := {} 

	if lTabTemp
		if GFENumReg(cTRBSTF) == 0
			Return .T.
		Endif
	Else
		if Len(aTRBSTF1) == 0
			Return .T.
		EndIf
	EndIf
	
	GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
	GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //dbGoTop()	// Posiciona na 1a rota para selecao
	// Início Ponto de Entrada Usina Colombo - TUHOTD		    	
	If ExistBlock("GFEXFB05")  
	   	aRet := ExecBlock("GFEXFB05",.f.,.f.,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROM"), lTabTemp, cTRBSTF, @aTRBSTF1})
	    AddToLog(aRet[2] + CRLF)
	    if aRet[1] == .T.
	    	Return .T. 
	    endif
	EndIf      	
	// Fim Ponto de Entrada Usina Colombo

	while !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2)
		AADD(aItens,{	GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN") ,; 
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")  ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDCLFR") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPOP") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA") ,;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DESROT") ,;
						Transform(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT"),"@E 999,999,999.99"),;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO"),;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROM"),;
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")})
		GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //
	End
	GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2)
	
	Define MsDialog oDlg Title cCadastro From 0,0 To nAlt*0.4,nLrg*0.8 Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
	oDlg:lEscClose := .F.

	oPnlC := tPanel():New(00,00,,oDlg,,,,,,0,20,.F.,.F.)
	oPnlC:Align := CONTROL_ALIGN_BOTTOM

	oPnlC1 := tPanel():New(05,01,,oPnlC,,,,,,50,10,.F.,.F.)
	oPnlC1:Align := CONTROL_ALIGN_RIGHT
	oBtnOK := TButton():New( 05, 05, STR0310,oPnlC1,{|| oDlg:End() },35,12,,,.F.,.T.,.F.,,.F.,,,.F. ) //"OK"

	oPnlA := tPanel():New(00,00,,oDlg,,,,,,0,16,.F.,.F.)
	oPnlA:Align := CONTROL_ALIGN_TOP

	Private oFont12  := TFont():New("Arial",,-11,,.F.,,,,.T.,.F.)
	Private oFont12B := TFont():New("Arial",,-11,,.T.,,,,.T.,.F.)

	@ 05,05 SAY STR0311 Pixel Of oPnlA Font oFont12B //"Romaneio: "
	@ 05,40 SAY GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROM") Pixel Of oPnlA Font oFont12

	@ 05,105 SAY STR0312 Pixel Of oPnlA Font oFont12B //"Documentos de Carga: "
	@ 05,175 SAY GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DOCS") Pixel Of oPnlA Font oFont12

	oPnlB := tPanel():New(00,00,,oDlg,,,,,,0,0,.F.,.F.)
	oPnlB:Align := CONTROL_ALIGN_ALLCLIENT
	@ 0,0 Listbox oListDoc Fields HEADERS STR0313, STR0314, STR0315, STR0316, STR0317, STR0318, STR0319, STR0320, STR0321, STR0623, STR0322, "Info 1", "Info 2" ;
	Size 140,290 Pixel Of oPnlB ;
	FieldSizes 45,25,33,33,40,30,35,36,120,50,48,16,25,45

	oListDoc:Align := CONTROL_ALIGN_ALLCLIENT
	oListDoc:blDblClick := {||oDlg:End()}
	//oListDoc:blDblClick := {||GFEESCTA(aItens[oListDoc:nAt,12],aItens[oListDoc:nAt,13],aItens[oListDoc:nAt,03],aItens[oListDoc:nAt,08])}
	oListDoc:SetArray(aItens)
	oListDoc:bLine := {||{	aItens[oListDoc:nAt, 1],;
							aItens[oListDoc:nAt, 2],;
							aItens[oListDoc:nAt, 3],;
							aItens[oListDoc:nAt, 4],;
							aItens[oListDoc:nAt, 5],;
							aItens[oListDoc:nAt, 6],;
							aItens[oListDoc:nAt, 7],;
							aItens[oListDoc:nAt, 8],;
							aItens[oListDoc:nAt, 9],;
							aItens[oListDoc:nAt,10],;
							aItens[oListDoc:nAt,11],;
							aItens[oListDoc:nAt,12],;
							aItens[oListDoc:nAt,13]}}
	oListDoc:bChange := {||GFEESCTA(aItens[oListDoc:nAt,12],aItens[oListDoc:nAt,13],aItens[oListDoc:nAt,03],aItens[oListDoc:nAt,08])}

	ACTIVATE MSDIALOG oDlg CENTERED

Return .T.	// FIM GFEEscTab()

Static Function GFEESCTA(cPar1, cPar2, cPar3, cPar4)
	GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF1, 2,{cPar1, cPar2, cPar3, cPar4}) //
Return .T.

/*---------------------------------------------------------------------------
{Protheus.doc} ShowErrLog
Apresentacao do log de processo/erro em tela.
Uso: GFECLCFRT

@param  cTxtLog        texto log para apresentacao

@sample ShowErrLog(cTxtLog)

@author Felipe Nathan Welter, Luiz Fernando Soares, Octávio Augusto Felippe de Macedo
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function ShowErrLog(cArqLog)

	Local cPrograma := Substr(ProcName(1),3,Len(ProcName(1)))
	Local oFont, oDlg
	Local aLog := Array(1)
	Local oButton1, oButton2, oButton3, oButton4, oButton5
	Local oPanel1, oPanel2, oPanel3, oPanel4, oPanel5, oPanel6, oPanel7
	Local oMGet3
	Local oDbTree
	Local oFolder1, oFolder2, oFolder3
	Local cProb := ""
	Local cSolu := ""
	Local cLog  := ""
	Local lErro
	Local lAviso :=.F.
	Local aAreaAG := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->( GetArea() )
	Local aAreaCF := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( GetArea() )
	Local aAreaTR := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->( GetArea() )
	Local aAreaDC := GFEXFB_9GETAREA(lTabTemp, cTRBDOC, 1) //(cTRBDOC)->( GetArea() )
	Local nI
	Local nCount  := 0
	Local cIniDoc := ""
	Local cText   := ""
	Local aItemText := {}
	Local nItemSel := 1
	Local nTotRom
	Local nRow
	Local cDesc
	Private oSay1, oSay2, oSay03, oList1
	Private oMGet1, oMGet2

	cDesc := IIf(lCalcServ, "Ocorrência ", "Romaneio ")

	If !Empty(cArqLog)

		If !lSaveLog
			cLog := "O sistema está parametrizado para não gerar arquivo de log"
		EndIf

		DEFINE MSDIALOG oDlg TITLE "Resumo - Memória de Cálculo" FROM 000, 000  TO 542, 664 COLORS 0, 16777215 PIXEL

		oPanel2 := tPanel():New(0, 0,, oDlg,,,,,, 0, 0, .F., .F.)
		oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

		oPanel3 := tPanel():New(0, 0,, oPanel2,,,,,, 0, 0, .F., .F.)
		oPanel3:Align := CONTROL_ALIGN_ALLCLIENT

		oPanel4 := tPanel():New(0, 0,, oPanel3,,,,,, 138, 72, .F., .F.)
		oPanel4:Align := CONTROL_ALIGN_LEFT

		oFolder1 := TFolder():New(0, 0, {"Cálculos"}, {"Cálculos"}, oPanel4,,,, .T., , 0, 0)
		oFolder1:Align := CONTROL_ALIGN_ALLCLIENT

		oDbTree := dbTree():New(0, 0, 0, 0, oFolder1:aDialogs[1], {|| GFEErrProb(oDbTree:GetCargo(), @cProb, @cSolu, @cText, @aItemText)},, .T.)
		oDbTree:Align := CONTROL_ALIGN_ALLCLIENT

		If lError .Or. lSimulacao

			GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
			GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->( dbSelectArea(1) )
			GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( dbGoTop() )

			If GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( Eof() )

				lErro := AScan(aErroCalc, {|x| x[1] == "GEN"}) != 0

				oDbTree:AddTree("Gerais", .T., IIf(lErro, "UPDERROR", "OK"),,,, "GEN0")

				For nI := 1 To Len(aErroCalc)

					If aErroCalc[nI][1] == "GEN"
						oDbTree:AddTreeItem("Erro " + AllTrim(Str(++nCount)), "BEND",, "GEN" + AllTrim(Str(nI)))
					EndIf

				Next

				oDbTree:EndTree()

			Else

				While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( Eof() )

					lErro := AScan(aErroCalc, {|x| x[3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") }  ) != 0

					GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
					GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //(cTRBUNC)->( dbSetOrder(2) )
					GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //(cTRBUNC)->( dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) )

					If GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) //(cTRBUNC)->( Eof())
						nRow := 0
					Else
						nRow := GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(RecNo()) // Evita um segundo dbseek para a mesma sequencia de registros
					EndIF

					nTotRom := 0

					While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

						nTotRom += GFETotFret(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) //Função para totalizar um cálculo temporário dentro da rotina de cálculo de frete

						GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( dbSkip() )

					EndDo

					oDbTree:AddTree(IIf(lSimulacao, "Agrupador ", cDesc) + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) + " - Total: " + PadR(AllTrim(Transform(nTotRom, "@E 999,999,999.99")), 14), .T., IIf(lErro, "UPDERROR", "OK"),,,, "AGR" + GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))

					If nRow > 0
						GFEXFB_HGOTO(lTabTemp, cTRBUNC, 6, nRow) //(cTRBUNC)->(dbGoto(nRow))
					EndIf

					cIniDoc := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
					While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")
					
						lErro  := AScan(aErroCalc, {|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .And. x[5] == .F.}) != 0
						lAviso := AScan(aErroCalc, {|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") .And. x[5] == .T.}) != 0

						// Se houve erro na seleção da tabela de frete e não existe erro nessa unidade de cálculo, o valor do trecho
						// estará zerado porque houve erro em outra unidade e portanto o cálculo de frete não foi realizado
						If lErrSelTab .And. !lErro
							AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 27)
						EndIf

						oDbTree:AddTree("Unid. Cálc. " + AllTrim(Str(Val(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")))) + " - Valor: " + AllTrim(Transform(GFETotFret(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")), "@E 999,999,999.99")) , .T., IIf(lErro, "UPDERROR", IIf(lAviso,"pmsinfo","OK")),,,, GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

						GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
						GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
						GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{IIf(Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS")), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS"))}) //
						While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == IIf(Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS")), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"CALBAS"))

							GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
							GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //(cTRBDOC)->( dbSetOrder(2) )
							If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
																			 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
																			 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC"), ;
																			 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) //(cTRBDOC)->( dbSeek((cTRBTRE)->CDTPDC + (cTRBTRE)->EMISDC + (cTRBTRE)->SERDC + (cTRBTRE)->NRDC) )

								oDbTree:AddTreeItem("DC: " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")) + " Trecho: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ"), "PMSDOC",, GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

							EndIf

							GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->( dbSkip() )
						EndDo

						oDbTree:EndTree()

						GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( dbSkip() )
					EndDo

					lErro := AScan(aErroCalc, {|x| x[1] == "GEN" .And. x[3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) != 0

					oDbTree:AddTree("Gerais", .T., IIf(lErro, "UPDERROR", "OK"),,,, "GEN0")

					For nI := 1 To Len(aErroCalc)

						If aErroCalc[nI][1] == "GEN" .And. aErroCalc[nI][3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")
							oDbTree:AddTreeItem("Erro " + AllTrim(Str(++nCount)), "BEND",, "GEN" + AllTrim(Str(nI)))
						EndIf

					Next

					oDbTree:EndTree()

					oDbTree:EndTree()

					GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->( dbSkip() )

				EndDo

			EndIf

		Else

			GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
			GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->( dbSetOrder(1) )
			GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( dbGoTop() )
			While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) // (cTRBAGRU)->( Eof() )

				dbSelectArea("GWF")

				If !lCalcServ
					GWF->( dbSetOrder(4) )
				Else
					GWF->( dbSetOrder(5) )
				EndIf

				GWF->( dbSeek(xFilial("GWF") + PadR(AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")), 8)) )

				If GWF->( Eof())
					nRow := 0
				Else
					nRow := GWF->(RecNo()) // Evita um segundo dbseek para a mesma sequencia de registros
				EndIF

				nTotRom := 0

				if lCalcServ
					While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. AllTrim(GWF->GWF_NROCO) == AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))

						if !(GWF->GWF_TPCALC $ '7') // Apresentar no resumo somente os cálculos de serviço
							GWF->(dbSkip())
							Loop
						EndIf
						nTotRom += VLTOTFRET(GWF->GWF_NRCALC) // Função que totaliza um cálculo existente na base somando os componentes, essa função está no GFEXFUNA
						GWF->( dbSkip() )

					EndDo
				Else
					While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. AllTrim(GWF->GWF_NRROM) == AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))

						if !(GWF->GWF_TPCALC $ '16') // Apresentar no resumo somente os cálculos de tipo normal e redespacho
							GWF->(dbSkip())
							Loop
						EndIf
						nTotRom += VLTOTFRET(GWF->GWF_NRCALC) // Função que totaliza um cálculo existente na base somando os componentes, essa função está no GFEXFUNA
						GWF->( dbSkip() )

					EndDo
				Endif

				lAviso := AScan(aErroCalc, {|x| x[3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") .And. x[5] == .T.}) != 0

				oDbTree:AddTree(cDesc + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) + " - Total: " + PadR(AllTrim(Transform(nTotRom, "@E 999,999,999.99")), 14), .T., IIf(lAviso,"pmsinfo","OK"),,,, "AGR" + GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))

				If nRow > 0
					GWF->(dbGoto(nRow))
				EndIF
				If !Empty(cIniDoc)
					cIniDoc := GWF->GWF_NRCALC
				EndIf

				if lCalcServ

					While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. AllTrim(GWF->GWF_NROCO) == AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
						If !(GWF->GWF_TPCALC $ '7') // Apresentar no resumo somente os cálculos de serviço
							GWF->(dbSkip())
							Loop
						EndIf
						lAviso := AScan(aErroCalc, {|x| x[1] == GWF->GWF_NRCALC .And. x[3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") .And. x[5] == .T. }) != 0
						oDbTree:AddTree("Cálculo " + GWF->GWF_NRCALC + " - Valor: " + AllTrim(Transform(VLTOTFRET(GWF->GWF_NRCALC), "@E 999,999,999.99")) , .T., IIf(lAviso,"pmsinfo","OK"),,,, GWF->GWF_NRCALC)

						dbSelectArea("GWH")
						GWH->( dbSetOrder(1) )
						GWH->( dbSeek(xFilial("GWH") + GWF->GWF_NRCALC) )
						While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == xFilial("GWH") .And. GWH->GWH_NRCALC = GWF->GWF_NRCALC

							dbSelectArea("GWU")
							GWU->( dbSetOrder(1) )
							If GWU->( dbSeek(xFilial("GWU") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + ;
							GWH->GWH_NRDC + GWF->GWF_SEQTRE) )

								oDbTree:AddTreeItem("DC: " + AllTrim(GWH->GWH_NRDC) + " Trecho: " + GWF->GWF_SEQTRE, "PMSDOC",, GWF->GWF_NRCALC)

							EndIf

							GWH->( dbSkip() )

						EndDo

						oDbTree:EndTree()

						GWF->( dbSkip() )

					EndDo
				else
					While !GWF->( Eof() ) .And. GWF->GWF_FILIAL == xFilial("GWF") .And. AllTrim(GWF->GWF_NRROM) == AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
						If !(GWF->GWF_TPCALC $ '16') // Apresentar no resumo somente os cálculos de tipo normal e redespacho
							GWF->(dbSkip())
							Loop
						EndIf
						lAviso := AScan(aErroCalc, {|x| x[1] == GWF->GWF_NRCALC .And. x[3] == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU") .And. x[5] == .T. }) != 0
						oDbTree:AddTree("Cálculo " + GWF->GWF_NRCALC + " - Valor: " + AllTrim(Transform(VLTOTFRET(GWF->GWF_NRCALC), "@E 999,999,999.99")) , .T., IIf(lAviso,"pmsinfo","OK"),,,, GWF->GWF_NRCALC)

						dbSelectArea("GWH")
						GWH->( dbSetOrder(1) )
						GWH->( dbSeek(xFilial("GWH") + GWF->GWF_NRCALC) )
						While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == xFilial("GWH") .And. GWH->GWH_NRCALC = GWF->GWF_NRCALC

							dbSelectArea("GWU")
							GWU->( dbSetOrder(1) )
							If GWU->( dbSeek(xFilial("GWU") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + ;
							GWH->GWH_NRDC + GWF->GWF_SEQTRE) )

								oDbTree:AddTreeItem("DC: " + AllTrim(GWH->GWH_NRDC) + " Trecho: " + GWF->GWF_SEQTRE, "PMSDOC",, GWF->GWF_NRCALC)

							EndIf

							GWH->( dbSkip() )

						EndDo

						oDbTree:EndTree()

						GWF->( dbSkip() )

					EndDo

				endif

				oDbTree:EndTree()

				GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->( dbSkip() )

			EndDo

		EndIf

		oPanel5 := tPanel():New(0, 0,, oPanel3,,,,,, 0, 0, .F., .F.)
		oPanel5:Align := CONTROL_ALIGN_ALLCLIENT

		oFolder2 := TFolder():New(0, 0, {"Detalhes"}, {"Detalhes"}, oPanel5,,,, .T., , 0, 0)
		oFolder2:Align := CONTROL_ALIGN_ALLCLIENT

		oSay1 := tSay():New( 3, 6, {||"Problema: "}, oFolder2:aDialogs[1],, ,,,, .T.,, CLR_WHITE, 60, 8) //"Log Cálculo: "

		oMGet1:= tMultiget():New(11, 5, {|u| if(Pcount()>0, cProb:=u, cProb)}, oFolder2:aDialogs[1] , 185, 36,,,,,, .T.,,,,,, .T.)
		oMGet1:EnableVScroll(.T.)
		oMGet1:EnableHScroll(.T.)
		oMGet1:oFont := TFont():New('Courier New', 6, 16)

		oSay2 := tSay():New(48, 6, {||"Solução: "}, oFolder2:aDialogs[1],, ,,,, .T.,, CLR_WHITE, 60, 8) // "Ação: "

		oMGet2:= tMultiget():New(57, 5, {|u| if(Pcount()>0, cSolu:=u, cSolu)}, oFolder2:aDialogs[1] , 185, 36,,,,,, .T.,,,,,, .T.)
		oMGet2:EnableVScroll(.T.)
		oMGet2:EnableHScroll(.T.)
		oMGet2:oFont := TFont():New('Courier New', 6, 16)

		//oSay3 := tSay():New(13, 5, {|| cText}, oFolder2:aDialogs[1],, ,,,, .T.,, CLR_WHITE, 200, 8) // "Ação: "
		//oSay3:Hide()

		oList1 := tListbox():New(0, 0, {|u| if( Pcount( )>0, nItemSel:= u, nItemSel )}, aItemText ,200, 100,,oFolder2:aDialogs[1],,,,.T.,,,,,,,,,,,)
		oList1:Hide()
		oPanel4 := tPanel():New(0, 0,, oPanel2,,,,,, 400, 138, .F., .F.)
		oPanel4:Align := CONTROL_ALIGN_BOTTOM

		oFolder3 := TFolder():New(0, 0, {"Memória de Cálculo"}, {"Memória de Cálculo"}, oPanel4,,,, .T., , 0, 0)
		oFolder3:Align := CONTROL_ALIGN_ALLCLIENT

		oMGet3:= tMultiget():New(0,0,{|u| if(Pcount()>0, cLog:=u, cLog)}, oFolder3:aDialogs[1], 0, 0,,,,,, .T.,,,,,, .T.)
		oMGet3:EnableVScroll(.T.)
		oMGet3:EnableHScroll(.T.)
		oMGet3:Align := CONTROL_ALIGN_ALLCLIENT
		oMGet3:oFont := TFont():New('Courier New', 6, 16 )
		oMGet3:lWordWrap := .F.

		oPanel7 := tPanel():New(0, 0,, oDlg,,,,,, 31, 20, .F., .F.)
		oPanel7:Align := CONTROL_ALIGN_BOTTOM

		@ 005, 005 BUTTON oButton2 PROMPT "Detalhes" SIZE 037, 012 OF oPanel7 PIXEL ACTION Iif(Empty(cLog) .And. !oPanel4:lVisible,;
		Processa({|| CarregaLog(@cLog,cArqLog,oDlg,oPanel4,.T.,.T.)},"Detalhes"),;
		CarregaLog(cLog,cArqLog,oDlg,oPanel4,.F.,.T.))

		If !lError .And. !lSimulacao
			@ 005, 156 BUTTON oButton5 PROMPT "Visu. Calc" SIZE 037, 012 OF oPanel7 PIXEL ACTION GFEVisuCalc(oDbTree:GetCargo())
		EndIf

		@ 005, 198 BUTTON oButton4 PROMPT "Salvar"   SIZE 037, 012 OF oPanel7 PIXEL ACTION (Iif(Empty(cLog),;
		(Processa({|| CarregaLog(@cLog,cArqLog,,,.T.)},"Imprimir"),GFECalcSav(cLog)),;
		GFECalcSav(cLog)),;
		oDlg:End())
		@ 005, 240 BUTTON oButton3 PROMPT "Imprimir" SIZE 037, 012 OF oPanel7 PIXEL ACTION Iif(Empty(cLog),;
		(Processa({|| CarregaLog(@cLog,cArqLog,,,.T.)},"Salvar"),LOGPRINT(cLog,cPrograma)),;
		LOGPRINT(cLog,cPrograma))
		@ 005, 282 BUTTON oButton1 PROMPT "Fechar"  SIZE 037, 012 OF oPanel7 PIXEL ACTION oDlg:End()

		oPanel4:Hide()
		oDlg:nHeight -= 275

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT GFEErrProb(oDbTree:GetCargo(), @cProb, @cSolu, @cText, aItemText)

		GFEXFB_ARESTAREA(lTabTemp,aAreaAG,0) //RestArea(aAreaAG)
		GFEXFB_ARESTAREA(lTabTemp,aAreaCF,6) //RestArea(aAreaCF)
		GFEXFB_ARESTAREA(lTabTemp,aAreaTR,7) //RestArea(aAreaTR)
		GFEXFB_ARESTAREA(lTabTemp,aAreaDC,1) //RestArea(aAreaDC)

	EndIf

Return NIL // FIM ShowErrLog()

//---------------------------------------

Static Function GFEVisuCalc(cCalc)

	dbSelectArea("GWF")
	GWF->( dbSetOrder(1) )
	If GWF->( dbSeek(xFilial("GWF") + cCalc) )

		FWExecView("Visualizar", "GFEC080", 1,, {||.T.})

	EndIf

Return

//---------------------------------------

Static Function GFECalcSav(cLog)

	Local cMask := STR0323 //"Arquivos Texto (*.TXT) |*.txt|"
	Local cFile := ''

	cFile := cGetFile(cMask,OemToAnsi(STR0327))

	If !Empty(cFile)
		MemoWrite(cFile,cLog)
	EndIf

Return

//---------------------------------------

Static Function GFETotFret(cNrCalc)

	Local aAreaCCF := GFEXFB_9GETAREA(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( GetArea() )
	Local nVlTot   := 0

	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
	GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(2) )
	GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{cNrCalc}) //(cTRBCCF)->( dbSeek() )
	While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == cNrCalc

		If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"TOTFRE") == "1"
			nVlTot += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->( dbSkip() )
	EndDo

	GFEXFB_ARESTAREA(lTabTemp,aAreaCCF,9) //RestArea(aAreaCCF)

Return nVlTot

//---------------------------------------

Static Function GFEErrProb(cCalc, cProb, cSolu, cText, aItemText)

	Local nPos
	Local aErr
	Local nX
	Local nY
	Local cDesc := Iif(lCalcServ, "Ocorrência ","Romaneio ")
	Local cSeparador := CRLF + "--------------------------------------------------------" + CRLF
	If SubStr(cCalc, 1, 3) == "GEN" // erro na geração do romaneio

		nX := Val(SubStr(cCalc, 4))

		If nX == 0 .And. (nX := AScan(aErroCalc, {|x| x[1] == "GEN"})) == 0

			Return

		EndIf

		aErr := GFECalcErr(aErroCalc[nX][2])

		oMGet1:Show()
		oMGet2:Show()

		oSay1:Show()
		oSay2:Show()
		//oSay3:Hide()
		oList1:Hide()

		cProb := aErr[1]
		cSolu := aErr[2]

		oMGet1:Refresh()
		oMGet2:Refresh()

	ElseIf SubStr(cCalc, 1, 3) == "AGR" //agrupador ou romaneio

		If (nX := AScan(aErroCalc, {|x| x[3] == SubStr(cCalc, 4)})) == 0

			aItemText:= {IIf(lSimulacao, "Agrupador ", cDesc) + AllTrim(SubStr(cCalc, 4)) + " calculado com sucesso."}
			oMGet1:Hide()
			oMGet2:Hide()

			oSay1:Hide()
			oSay2:Hide()
			oList1:SetArray(aItemText)
			oList1:Show()
			oList1:Refresh()
		Else

			nX := AScan(aErroCalc, {|x| x[3] == SubStr(cCalc, 4) .And. x[5] == .F.})

			If nX > 0 //tem erros
				cProb := cSolu := ""
				nX := AScan(aErroCalc, {|x| x[3] == SubStr(cCalc, 4) .And. x[1] == "" .And. x[5] == .F.})
				If nX > 0 // é um erro do romaneio
					For nX := 1 To Len(aErroCalc)
						If aErroCalc[nX][3] == SubStr(cCalc, 4) .And. aErroCalc[nX][1] == "" .And. aErroCalc[nX][5] == .F.
							aErr:=GFECalcErr(aErroCalc[nX][2])
							For nY:= 1 to Len(aErroCalc[nX][4])
								aErr[1] := StrTran(aErr[1],"[" + cValToChar(nY) + "]",aErroCalc[nX][4][nY])
							Next
							If !Empty(cProb)
								cProb += cSeparador
								cSolu += cSeparador
							EndIf
							cProb += aErr[1]
							cSolu += aErr[2]
						EndIf
					Next
					oMGet1:Show()
					oMGet2:Show()

					oSay1:Show()
					oSay2:Show()
					//oSay3:Hide()
					oList1:Hide()

					oMGet1:Refresh()
					oMGet2:Refresh()
				Else // é um erro do cálculo
					aItemText := {}
					If AScan(aErroCalc, {|x| x[3] == SubStr(cCalc, 4) .And. x[1] != "" .And. x[5] == .F. .And. x[2]>= 16 .And. x[2] <= 19}) != 0
						aAdd(aItemText,IIf(lSimulacao, "Agrupador ", cDesc) + "possui cálculos com valores acima do limite.")
					Else
						aAdd(aItemText,IIf(lSimulacao, "Agrupador ", cDesc) + "possui um ou mais erros no cálculo.")
					EndIf

					aAdd(aItemText,IIf(lSimulacao, "Agrupador ", cDesc) + "calculado com erros.")
					oMGet1:Hide()
					oMGet2:Hide()

					oSay1:Hide()
					oSay2:Hide()
					oList1:SetArray(aItemText)
					oList1:Show()
					oList1:Refresh()
				EndIf

			Else

				aItemText := {}
				For nX := 1 To Len(aErroCalc)
					If aErroCalc[nX][3] ==SubStr(cCalc, 4) .And. aErroCalc[nX][1] == ""
						aErr:=GFECalcErr(aErroCalc[nX][2])

						For nY:= 1 to Len(aErroCalc[nX][4])
							aErr[3] := StrTran(aErr[3],"[" + cValToChar(nY) + "]",aErroCalc[nX][4][nY])
						Next

						//						aErr[3] := IIf(lSimulacao, "Agrupador ", "Romaneio ") + SubStr(cCalc, 4) + aErr[3]
						aAdd(aItemText,aErr[3])
					EndIf
				Next nX

				If AScan(aErroCalc, {|x| x[3] == SubStr(cCalc, 4)  .And. x[1] != ""}) > 0
					aAdd(aItemText,IIf(lSimulacao, "Agrupador ", cDesc) + AllTrim(SubStr(cCalc, 4)) + " possui alertas.")
				EndIf

				aAdd(aItemText,IIf(lSimulacao, "Agrupador ", cDesc) + AllTrim(SubStr(cCalc, 4)) + " calculado com sucesso.")

				oMGet1:Hide()
				oMGet2:Hide()

				oSay1:Hide()
				oSay2:Hide()
				oList1:SetArray(aItemText)
				oList1:Show()
				oList1:Refresh()
			EndIf

		EndIf


	ElseIf (nPos := AScan(aErroCalc, {|x| AllTrim(x[1]) == AllTrim(cCalc)})) != 0 //cálculo ou unid de calc

		nX := AScan(aErroCalc, {|x| AllTrim(x[1]) == AllTrim(cCalc) .And. x[5] == .F.})

		If nX > 0 //tem erros
			cProb := cSolu := ""
			For nX := 1 To Len(aErroCalc)
				If AllTrim(AllTrim(aErroCalc[nX][1])) == AllTrim(cCalc) .And. aErroCalc[nX][5] == .F.
					aErr:=GFECalcErr(aErroCalc[nX][2])
					For nY:= 1 to Len(aErroCalc[nX][4])
						aErr[1] := StrTran(aErr[1],"[" + cValToChar(nY) + "]",aErroCalc[nX][4][nY])
					Next
					If !Empty(cProb)
						cProb += cSeparador
						cSolu += cSeparador
					EndIf
					cProb += aErr[1]
					cSolu += aErr[2]
				EndIf
			Next
			oMGet1:Show()
			oMGet2:Show()

			oSay1:Show()
			oSay2:Show()
			//oSay3:Hide()
			oList1:Hide()

			oMGet1:Refresh()
			oMGet2:Refresh()
		Else
			aItemText := {}
			For nX := 1 To Len(aErroCalc)
				If AllTrim(aErroCalc[nX][1]) == AllTrim(cCalc) .And. aErroCalc[nX][5] == .T.
					aErr:=GFECalcErr(aErroCalc[nX][2])

					For nY:= 1 to Len(aErroCalc[nX][4])
						aErr[3] := StrTran(aErr[3],"[" + cValToChar(nY) + "]",aErroCalc[nX][4][nY])
					Next

					//						aErr[3] := IIf(lError .Or. lSimulacao, "Unid. de Cálc ", "Cálculo ") + AllTrim(Str(Val(cCalc))) + " " +  aErr[3]
					aAdd(aItemText,aErr[3])
				EndIf
			Next nX


			aAdd(aItemText,IIf(lError .Or. lSimulacao, "Unid. de Cálc ", "Cálculo ") +AllTrim(Str(Val(cCalc))) + " gerado com sucesso.")

			oMGet1:Hide()
			oMGet2:Hide()

			oSay1:Hide()
			oSay2:Hide()
			oList1:SetArray(aItemText)
			oList1:Show()
			oList1:Refresh()
		EndIf

	Else

		If lError .Or. lSimulacao
			aItemText := {"Unidade de Cálculo " + AllTrim(Str(Val(cCalc))) + " realizada com sucesso."}
		Else
			aItemText := {"Cálculo " + Alltrim(cCalc) + " realizado com sucesso."}
		EndIf

		oMGet1:Hide()
		oMGet2:Hide()

		oSay1:Hide()
		oSay2:Hide()
		//oSay3:Show()
		//oSay3:Refresh()
		oList1:SetArray(aItemText)
		oList1:Show()
		oList1:Refresh()

	EndIf

Return

/*----------------------------------------------------------------------------
Retorna um novo nome de arquivo de log
----------------------------------------------------------------------------*/
Static Function NewLogFile(cAgrFrt)
	Local cPath
	Local cDir

	If !lSaveLog
		Return "---"
	EndIf

	If !Empty(GetMv("MV_DRTLOG"))
		cDir := GetMv("MV_DRTLOG")

		If SubStr(cDir, Len(cDir), 1) != '/' .AND. SubStr(cDir, Len(cDir), 1) != '\'
			cDir += "\"
		EndIf

		cDir += STR0328		// "CalculoFrete"
	Else
		cDir := STR0328		// "CalculoFrete"
	EndIf

	If !Empty(cAgrFrt) .AND. IsInCallStack("GFEA050") // Cálculo do romaneio, adiciona o número do romaneio no nome do arquivo.
		cPath := cDir + "_" + cAgrFrt + "_"
	Else
		cPath := cDir + "_"
	EndIf

	cPath += SM0->M0_CODIGO + SM0->M0_CODFIL + "_" + Dtos(Date()) + "_" + StrTran(Time(),":","") + ".LOG"

Return cPath

/*----------------------------------------------------------------------------
Registra o texto de log recebido na variável de log
Caso a variável exceda o limite estabelecido, o conteúdo é gravado em arquivo
----------------------------------------------------------------------------*/
Static Function AddToLog(cTexto, nPosicao, lTime)

	Local nLimit	:= 1000000
	Local cTime

	Default lTime	:= .T.
	Default nPosicao := _LOG_END

	If !lSaveLog
		Return
	EndIf

	/*If lTime
		cTime	:= GFENOW()
		if AT(CHR(13),cTexto) == 1
			cTexto	:=  CRLF + cTime +'-||||-'+ substr(cTexto,AT(CHR(13),cTexto)+2,len(cTexto))
		elseif AT(CHR(13),cTexto) > 0  
			cTexto	:=  cTime +'-||||-'+ cTexto
		EndIf
	EndIf*/


	If nPosicao == _LOG_BEGIN // inicio do log (1)
		cTxtLog := cTexto + cTxtLog
	Else	// final do log (2)
		cTxtLog += cTexto
	EndIf

	if len(cTxtLog) > nLimit
		cTxtLog += CRLF + STR0545 + cValToChar(nLimit) + STR0546 + CRLF //"**** Limite de "###" bytes atingido. Gravando em arquivo. ****"
		SaveLog()
	EndIf

Return NIL


/*----------------------------------------------------------------------------
{Protheus.doc} SaveLog
Salva o log em um arquivo texto
Uso: SaveLog

@sample SaveLog()

@author Luciano de Araujo
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function SaveLog()

	Local nHandle := 0

	If lSaveLog

		cInfoLine := If(!Empty(cInfoLine),cInfoLine+CRLF,"") //Retira o último ponto e vírgula e adiciona uma quebra de linha

		If !File(cArqLog)  // Arquivo não existe
			// Cria o arquivo de log
			nHandle := FCreate(cArqLog,FC_NORMAL)
			If nHandle <= 0
				conout("[GFEXFUNB] Não foi possivel gerar o arquivo de LOG. Diretório informado no Parâmetros do módulo está inválido, este diretório deve ser na instalação do Protheus.")
				Return Nil
			EndIf
			FSeek(nHandle, 0)	// Posiciona no inicio do arquivo de log
		Else	// Arquivo existe
			nHandle := FOpen(cArqLog,FO_READWRITE+FO_EXCLUSIVE)
			If nHandle = 0
				conout("[GFEXFUNB] Não foi possivel gerar o arquivo de LOG. Diretório informado no Parâmetros do módulo está inválido, este diretório deve ser na instalação do Protheus.")
				Return Nil
			EndIf
			FSeek(nHandle, 0, FS_END)	// Posiciona no fim do arquivo de log
		EndIf

		FWrite(nHandle,cInfoLine+cTxtLog,len(cInfoLine+cTxtLog)) // Grava o conteudo da variavel no arquivo de log

		cInfoLine := "" //Apaga seu conteúdo pois é necessário imprimí-la apenas uma vez

		FClose(nHandle) // Fecha o arquivo de log

	EndIf

	cTxtLog := "" // "Zera" a variavel

Return NIL


/*----------------------------------------------------------------------------
{Protheus.doc} LOGPRINT
Impressao do log.
Uso: ShowErrLog

@param  aLog        array contendo o conteudo para impressao
@param  cPrograma   programa que chama a impressao

@sample GFEESCTAB()

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function LOGPRINT(cLog,cPrograma)
	Local aTitle := {If(lError,STR0324,STR0325)+STR0326} //"Inconsistência"###"Log de Processo"###" - Cálculo de Frete"
	Local aLog   := {}
	AAdd(aLog,{cLog})
	CursorWait()
	fMakeLog( aLog,aTitle,,.T.,cPrograma,aTitle[1],"G","P",,.F.)
	CursorArrow()
Return NIL


/*----------------------------------------------------------------------------
{Protheus.doc} GFEConvUM
Conversao de Unidades de Medida para a rotina de calculo de frete.
Uso: GFECLCFRT

@param  cUMOri      Unidade Origem
@param  cUMDes      Unidade Destino
@param  nQtd        Quantidade para Conversao

@sample GFEConvUM(cUMOri,cUMDes,nQtd)

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEConvUM(cUMOri,cUMDes,nQtd)

	If (cUMOri <> cUMDes)
		dbSelectArea("GUV")
		dbSetOrder(01)
		If dbSeek(xFilial("GUV")+cUMOri+cUMDes)
			nQtd := (nQtd/GUV->GUV_QTDDE) * GUV->GUV_QTDPAR
		Else
			If dbSeek(xFilial("GUV")+cUMDes+cUMOri)
				nQtd := (nQtd/GUV->GUV_QTDPAR) * GUV->GUV_QTDDE
			Else
				AddToLog(STR0329 + cUMOri + STR0330 + cUMDes + STR0331 + CRLF) //" ERRO!!! Conversão de Unidades de "###" para "###" não cadastrada."
				AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 13)
				lError := .T.
				nQtd := 0
			EndIf
		EndIf
	EndIf

Return nQtd


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVlBasComp
Retorna array com os valores que serão usados para total do frete, base para imposto, base para PIS/COFINS
e comparação com o frete minimo

Uso: GFEVlBasComp(cNrCalc, aParComp)

@param  cNrCalc     Número da unidade de calculo
@param  aParComp    Array com os componentes e seus parametros de calculo de frete minimo

O 2o parametro é um array de 5 posições, cada qual armazenando os seguintes valores:
1 - Codigo do componente
2 - Se componente soma no total do frete
3 - Se componente é base para imposto (ISS/ICMS)
4 - Se componente é base para PIS/COFINS
5 - Se componente é considerado na comparação do frete minimo
6 - Numero da unidade de calculo

@sample GFEVlBasComp(cNrCalc,aParComp)

@author Luciano de Araujo
@since 19/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEVlBasComp(cNrCalc, aParComp)

	Local aValor := {0,0,0,0}
	Local nPos   := 0

	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
	GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(02)
	GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{cNrCalc}) //dbSeek()
	while !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == cNrCalc

		nPos := aScan(aParComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})
		IF nPos > 0  // Componente do cálculo existe no array de parametros

			If aParComp[nPos,2] == "1" // Considera componente no total do frete
				aValor[1] += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")

				If aParComp[nPos,3] == "1" // Considera componente na base de ICMS/ISS
					aValor[2] += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
				EndIf

				If aParComp[nPos,4] == "1" // Considera componente na base de PIS/COFINS
					aValor[3] += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
				EndIf
			EndIf

			If aParComp[nPos,5] == "1" // Considera componente na comparação do frete minimo
				aValor[4] += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
			EndIf
		EndIf

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
	EndDo

Return aValor


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVldMovCtb
Verifica se o calculo de frete possui movimentos contabeis enviados para o ERP. Neste caso o
calculo de frete nao pode ser eliminado.

Uso: GFEVldMovCtb(cNrCalc)

@param  cNrCalc    		Número do calculo de frete a verificar

@sample GFEVldMovCtb("00000001")

@author Luciano de Araujo
@since 14/04/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEVldMovCtb(cNrCalc)

	Local lApaga := .T.

	dbSelectArea("GWA")
	dbSetOrder(01)
	If dbSeek(xFilial("GWA")+"1"/*Tp.Docto*/+PadR("",5)/*Esp.Doc.*/+PadR("",9)/*Emit.*/+PadR("",5)/*Serie*/+cNrCalc)
		While !Eof() .AND. GWA->GWA_FILIAL == xFilial("GWA");
		.AND. GWA->GWA_TPDOC  == "1" /*Cálculo de frete*/;
		.AND. GWA->GWA_CDESP  == PadR("",5);
		.AND. GWA->GWA_CDEMIT == PadR("",TamSX3("GU3_CDEMIT")[1]);
		.AND. GWA->GWA_SERIE  == PadR("",5);
		.AND. AllTrim(GWA->GWA_NRDOC) == AllTrim(cNrCalc)
			If GWA->GWA_SITCTB $ "24"	// Situacao do movimento igual a 2 (Pendente) ou 4 (Atualizado)
				lApaga := .F.
				Exit
			EndIf
			dbSelectArea("GWA")
			dbSkip()
		EndDo
	EndIf

Return lApaga


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVldDocFrete
Verifica se os documentos de carga do cálculo estão associados a um documento de frete, retornando
falso(.F.) quando houver o vínculo.

Uso: GFEVldDocFrete(cNrCalc)

@param  cNrCalc    		Número do cálculo de frete a verificar

@sample GFEVldDocFrete("00000001")

@author Luciano de Araujo
@since 11/05/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEVldDocFrete(cNrCalc, lTpDf)

Local lApaga := .T.
Default lTpDf := .F.

dbSelectArea("GW3")
dbSetOrder(01)

dbSelectArea("GWF")
dbSetOrder(01)

dbSelectArea("GWH")
dbSetOrder(01)

dbSeek(xFilial("GWH")+cNrCalc)
While lApaga .And. !Eof() .and. GWH->GWH_NRCALC == cNrCalc

	// Verifica se o documento de carga do calculo esta vinculado a um documento de frete
	dbSelectArea("GW4")
	dbSetOrder(02)
	if dbSeek(xFilial("GW4") + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC + GWH->GWH_CDTPDC)
		While !GW4->(Eof()) .And. xFilial("GW4") + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC + GWH->GWH_CDTPDC == GW4->(GW4_FILIAL+GW4_EMISDC+GW4_SERDC+GW4_NRDC+GW4_TPDC)
			If lTpDf
				GWF->(dbseek(xFilial("GWF")+cNrCalc))
				GW3->(dbSeek(GW4->(GW4_FILIAL+GW4_CDESP+GW4_EMISDF+GW4_SERDF+GW4_NRDF+DTOS(GW4_DTEMIS))))
				If GW3->GW3_TPDF == GWF->GWF_TPCALC
					lApaga := .F.
					Exit
				EndIf
				
			Else
				lApaga := .F.
				Exit
			EndIf
			GW4->(dbSkip())
		EndDo
	EndIf

	dbSelectArea("GWH")
	dbSkip()
EndDo

Return lApaga


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVldDocCalc
Verifica se os documentos de carga do cálculo de frete foram considerados na geracao do calculo.
Se algum documento de carga nao foi considerado, significa que o novo calculo esta gerando
um novo agrupamento de documentos de carga.

Uso: GFEVldDocCalc(cNrCalc,aDoctoCarga)

@param  cNrCalc    		Número do calculo de frete a verificar
@param  [aDoctoCarga]	Array com os documentos de carga do processo de calculo. Opcional.

@sample GFEVldDocCalc("00000001",)

@author Luciano de Araujo
@since 19/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEVldDocCalc(cNrCalc,aDoctoCarga)

	Local lApaga := .T.

	Default aDoctoCarga := {}

	dbSelectArea("GWH")
	dbSetOrder(01)
	dbSeek(xFilial("GWH")+cNrCalc)
	While !Eof() .and. GWH->GWH_NRCALC == cNrCalc

		// Verifica se o documento de carga do calculo consta na lista de documentos de carga recebidos para calcular
		// Quando aDoctoCarga é maior que zero, significa que a funcao foi chamada da rotina de calculo
		if len(aDoctoCarga) > 0 .and. aScan(aDoctoCarga,{|cChave| cChave == GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC}) == 0
			lApaga := .F.
			Exit
		EndIf

		dbSelectArea("GWH")
		dbSkip()
	EndDo

Return lApaga


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVldPreFat
Verifica se o calculo de frete esta vinculado a uma pre-fatura, retornando .T.
caso nao possua tal vinculo.

Uso: GFEVldPreFat(cNrCalc)

@param  cNrCalc     Número do calculo de frete a verificar

@sample GFEVldPreFat("00000001")

@author Luciano de Araujo
@since 19/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEVldPreFat(cNrCalc)

	Local lApaga := .T.

	dbSelectArea("GWF")
	dbSetOrder(01)
	if dbSeek(xFilial("GWF")+cNrCalc) .AND. !Empty(GWF->GWF_NRPREF)
		lApaga := .F.
	EndIf

Return lApaga


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVldContr
Verifica se o calculo de frete esta vinculado a um contrato com autonomos,
retornando .T. caso nao possua tal vinculo.

Uso: GFEVldContr(cNrCalc)

@param  cNrCalc     Número do calculo de frete a verificar

@sample GFEVldContr("00000001")

@author Luciano de Araujo
@since 19/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEVldContr(cNrCalc)

	Local lApaga := .T.

	dbSelectArea("GWF")
	dbSetOrder(01)
	if dbSeek(xFilial("GWF")+cNrCalc) .AND. !Empty(GWF->GWF_NRCONT)
		lApaga := .F.
	EndIf

Return lApaga


/*----------------------------------------------------------------------------
{Protheus.doc} GFEDelCalc
Elimina o calculo de frete e seus relacionamentos

Uso: GFEDelCalc(cNrCalc, [ cFilCalc ] )

@param  cNrCalc     Número do calculo de frete a eliminar
@param  cFilCalc    Filial do calculo de frete a eliminar. Em branco utiliza a filial corrente
@param  lDeleta		Opcional, evita ou permite a exclusão de cálculo ORIGEM = 4 (Simulação)

@sample GFEDelCalc("00000001", "01")

@author Luciano de Araujo
@since 19/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFEDelCalc(cNrCalc, cFilCalc, lDeleta)

	Local aAreaGWF  := GWF->( GetArea() )
	Local aAreaGWH  := GWH->( GetArea() )
	Local aAreaGWG  := GWG->( GetArea() )
	Local aAreaGWI  := GWI->( GetArea() )
	Local aAreaGWA  := GWA->( GetArea() )
	Local aAreaGWM  := GWM->( GetArea() )
	Local aAreaGWO  := GWO->( GetArea() )
	Local cTpDoc	:= "1"

	Default cFilCalc:= xFilial("GWF")
	Default lDeleta	:= .F.

	dbSelectArea("GWF")
	dbSetOrder(01)
	If dbSeek(cFilCalc+cNrCalc)

		// Comportamento específico para esse tipo
		If GWF->GWF_ORIGEM == "4" .And. !lDeleta
			RecLock("GWF",.F.)
			GWF->GWF_NRROM := ""
			GWF->(MsUnlock())
			RestArea(aAreaGWF)
			Return
		EndIf

		cTpDoc := If(GWF->GWF_TPCALC == "8", "4", "1")

		// Documentos do calculo de frete
		dbSelectArea("GWH")
		dbSetOrder(01)
		dbSeek(cFilCalc+GWF->GWF_NRCALC)
		While !Eof() .and. GWH->GWH_NRCALC == GWF->GWF_NRCALC
			RecLock("GWH",.F.)
			dbDelete()
			MsUnLocK("GWH")
			dbSelectArea("GWH")
			dbSkip()
		EndDo

		// Tabelas do calculo de frete
		dbSelectArea("GWG")
		dbSetOrder(01)
		dbSeek(cFilCalc+GWF->GWF_NRCALC)
		While !eof() .and. GWG->GWG_NRCALC == GWF->GWF_NRCALC
			RecLock("GWG",.F.)
			dbDelete()
			MsUnLocK("GWG")
			dbSelectArea("GWG")
			dbSkip()
		EndDo

		// Componentes do calculo de frete
		dbSelectArea("GWI")
		dbSetOrder(01)
		dbSeek(cFilCalc+GWF->GWF_NRCALC)
		While !eof() .and. GWI->GWI_NRCALC == GWF->GWF_NRCALC
			RecLock("GWI",.F.)
			dbDelete()
			MsUnLocK("GWI")
			dbSelectArea("GWI")
			dbSkip()
		EndDo

		// Movimentos contábeis do cálculo de frete
		dbSelectArea("GWA")
		dbSetOrder(1)
		If dbSeek(cFilCalc+cTpDoc+PadR("",5)+GWF->GWF_TRANSP+PadR("",5)+GWF->GWF_NRCALC)
			While !GWA->(Eof()) .AND. GWA->GWA_FILIAL == cFilCalc;
			.AND. GWA->GWA_TPDOC  == cTpDoc /*Cálculo de frete*/;
			.AND. GWA->GWA_CDESP  == PadR("",5);
			.AND. GWA->GWA_CDEMIT == GWF->GWF_TRANSP;
			.AND. GWA->GWA_SERIE  == PadR("",5);
			.AND. AllTrim(GWA->GWA_NRDOC)  == AllTrim(GWF->GWF_NRCALC)
				RecLock("GWA",.F.)
				dbDelete()
				MsUnLock("GWA")
				GWA->(dbSkip())
			EndDo
		EndIf

		// Rateios contábeis do cálculo de frete
		dbSelectArea("GWM")
		dbSetOrder(1)
		If dbSeek(cFilCalc+cTpDoc+PadR("",5)+GWF->GWF_TRANSP+PadR("",5)+GWF->GWF_NRCALC)
			While !GWM->(Eof()) .And. cFilCalc  == GWM->GWM_FILIAL;
			.And. GWM->GWM_TPDOC  == cTpDoc;
			.And. GWM->GWM_CDESP  == PadR("",5);
			.And. GWM->GWM_CDTRP  == GWF->GWF_TRANSP;
			.And. GWM->GWM_SERDOC == PadR("",5);
			.And. Alltrim(GWM->GWM_NRDOC) == Alltrim(GWF->GWF_NRCALC)
				RecLock("GWM",.F.)
				dbDelete()
				MsUnLock("GWM")
				GWM->(dbSkip())
			EndDo
		EndIf

		// Ajustes dos calculos
		dbSelectArea("GWO")
		dbSetOrder(1)
		If dbSeek(cFilCalc+GWF->GWF_NRCALC)
			While !GWO->(Eof());
			.And. cFilCalc  == GWO->GWO_FILIAL;
			.And. GWO->GWO_NRCALC == GWF->GWF_NRCALC
				RecLock("GWO",.F.)
				dbDelete()
				MsUnLock("GWO")
				GWO->(dbSkip())
			EndDo
		EndIf
		RecLock("GWF",.F.)
		dbDelete()
		MsUnLock("GWF")
	EndIf

	RestArea(aAreaGWF)
	RestArea(aAreaGWH)
	RestArea(aAreaGWG)
	RestArea(aAreaGWI)
	RestArea(aAreaGWA)
	RestArea(aAreaGWM)
	RestArea(aAreaGWO)

Return


/*----------------------------------------------------------------------------
{Protheus.doc} GFEPISCOF
Função que verifica quais itens fazem parte para a soma dos valores do PIS/COFINS

Uso: GFEPISCOF(cNrCalc)

@param  cNrCalc      Numero do Calculo

@sample GFEPISCOF("00000001")

@author Luiz Fernando Soares
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEPISCOF(cNRCalc)

	Local nPerPisCof := 0
	Local nPesPisCof := 0, nValPisCof := 0, nM3PisCof := 0, nQtdPisCof := 0
	Local nPesoTotal := 0, nValorTotal := 0, nM3Total := 0, nQtdTotal := 0
	Local cMV_CRIRAT := IIf(Empty(GetMv("MV_CRIRAT")), "1", GetMv("MV_CRIRAT"))
	Local cCredPCTF := GetNewPar("MV_PICOTR", "1", cFilAnt)
	Local lTribPC := .F.

	AddToLog("      Calculando percentual dos itens que fazem parte do PIS/COFINS. " + CRLF)
	AddToLog("      Critério utilizado: " + {"Peso","Valor","M3","Quantidade"}[Val(cMV_CRIRAT)] + CRLF)

	If Empty(cCredPCTF)
		cCredPCTF := "2"
	EndIf

	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
	GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNRCalc}) //(cTRBTRE)->( dbSeek(cNRCalc, .T.) )

	GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCarg) //dbSelectArea(cTRBDOC)
	GFEXFB_BORDER(lTabTemp,cTRBDOC,01,1) //	(cTRBDOC)->( dbSetOrder(2) )
	GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCarg, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
												  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
												  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
												  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC") }) //(cTRBDOC)->( dbSeek((cTRBTRE)->CDTPDC + (cTRBTRE)->EMISDC + (cTRBTRE)->SERDC + (cTRBTRE)->NRDC, .T.) )
	If GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"USO") == "1" .And. cCredPCTF == "1" .And. GWF->GWF_FINCAL != "3"
		lTribPC := .T.
	EndIf

	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. cNRCalc == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC")
		//Identifica o documento origem e percorre seus itens
		GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
		GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //(cTRBITE)->( dbSetOrder(1) )
		GFEXFB_CSEEK(lTabTemp, cTRBITE, @aTRBITE1, 8,{	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) 
		While !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDTPDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"EMISDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"SERDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")   .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRDC") == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")

			If GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"TRIBP") == "1" .Or. lTribPC //verifica se credita PIS/COFINS
				nPesPisCof += IIf(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR") > GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC"), GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR"), GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC"))
				nValPisCof += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")
				nM3PisCof  += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")
				nQtdPisCof += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")
			EndIf

			nPesoTotal  += IIf(GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR") > GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC"), GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR"), GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC"))
			nValorTotal += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")
			nM3Total    += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")
			nQtdTotal   += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")

			GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //(cTRBITE)->( dbSkip() )
		EndDo

		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->( dbSkip() )
	EndDo

	Do Case
		Case cMV_CRIRAT == "1" //peso
		AddToLog("      Total do Peso : " + AllTrim(Str(nPesoTotal)) + CRLF)
		AddToLog("      Total do Pis/Cofins : " + AllTrim(Str(nPesPisCof)) + CRLF)
		AddToLog("      Percentual dos itens: " + AllTrim(Str(nPesPisCof / nPesoTotal)) + " X 100 = " + AllTrim(Str(nPesPisCof / nPesoTotal * 100)) + "%" + CRLF)
		nPerPisCof := (nPesPisCof / nPesoTotal)
		Case cMV_CRIRAT == "2" //Valor
		AddToLog("      Total do Peso : " + AllTrim(Str(nValorTotal)) + CRLF)
		AddToLog("      Total do Pis/Cofins : " + AllTrim(Str(nValPisCof)) + CRLF)
		AddToLog("      Percentual dos itens: " + AllTrim(Str(nValPisCof / nValorTotal)) + " X 100 = " + AllTrim(Str(nValPisCof / nValorTotal * 100)) + "%" + CRLF)
		nPerPisCof := (nValPisCof / nValorTotal)
		Case cMV_CRIRAT == "3" //M3
		AddToLog("      Total do Peso : " + AllTrim(Str(nM3Total)) + CRLF)
		AddToLog("      Total do Pis/Cofins : " + AllTrim(Str(nM3PisCof)) + CRLF)
		AddToLog("      Percentual dos itens: " + AllTrim(Str(nM3PisCof / nM3Total)) + " X 100 = " + AllTrim(Str(nM3PisCof / nM3Total * 100)) + "%" + CRLF)
		nPerPisCof := (nM3PisCof / nM3Total)
		Case cMV_CRIRAT == "4" //Quantidade
		AddToLog("      Total do Peso : " + AllTrim(Str(nQtdTotal)) + CRLF)
		AddToLog("      Total do Pis/Cofins : " + AllTrim(Str(nQtdPisCof)) + CRLF)
		AddToLog("      Percentual dos itens: " + AllTrim(Str(nQtdPisCof / nQtdTotal)) + " X 100 = " + AllTrim(Str(nQtdPisCof / nQtdTotal * 100)) + "%" + CRLF)
		nPerPisCof := (nQtdPisCof / nQtdTotal)
	EndCase

	AddToLog(CRLF)

Return nPerPisCof

/*----------------------------------------------------------------------------
{Protheus.doc} GFETratDec
Retorna o valor recebido com decimais de acordo com a parametrização da tabela de frete
Uso: GFETratDec

@param  nValor     Valor a ser tratado e retornado
@param  [nPad]     Quantidade de espaços em branco antes de mostrar a mensagem no log

@sample GFETratDec(nValor,6)

@author Luciano de Araujo
@since 25/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFETratDec(nValor,nPad,lArred)

	Default nPad := 0
	Default lArred := .F.

	If lArred //Arredondar PIS, COFINS, ICMS, ISS
		nValor := Round(nValor,2)
	else
		If GVA->GVA_TPARRE == "1" //Truncar
			nValor := NoRound(nValor,2)
		Else //Arredondar
			nValor := Round(nValor,2)
		EndIf
	Endif

	If nPad > 0
		AddToLog(PadR("",nPad) + "[" + Iif(lArred, STR0333, Iif(GVA->GVA_TPARRE == "1", STR0332, STR0333)) + " -> " + cValToChar(nValor) + "]" + CRLF) //"Truncando"###"Arredondando"
	EndIf

Return nValor

/*----------------------------------------------------------------------------
{Protheus.doc} GFECalcComp
Calcula o valor dos componentes para uma tarifa recebida

Uso: GFECalcComp(cNrCalc, cCdClFr, cCdTpOp, cCdTrp, cNumTab, cNrNeg, cCdFxTv, cNrRota, cCdTpVc, nQtCalc, @nVlFretMin, @aNegMin)

@param  cNrCalc		Numero da unidade de calculo
@param	cCdClFr		Código da classificacao de frete
@param	cCdTpOp		Código do tipo de operacao
@param	cCdTrp		Código do emitente transportador
@param	cNumTab		Número da tabela de frete
@param	cNrNeg		Número da negociacao de frete
@param	cCdFxTv		Número da faixa/tipo de veículo
@param	cNrRota		Número da rota
@param  cCdTpVc     Código do tipo de veiculo
@param  nQtCalc     Quantidade para calculo
@param  nVlFretMin	Valor de referencia para frete minimo que será atualizado pela função
@param  aNegMin     Array que será atualizado com a negociacao do frete minimo
@param lSimulFrt    Verifica se a função é chamada pela GfeSimulFret

@sample GFECalcComp("00000001","1","","1","1","1,"0001","0001","CAMINHAO",100,@nValFretMin,)

@author Luciano de Araujo
@since 29/03/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFECalcComp(cNrCalc, cCdClFr, cCdTpOp, cCdTrp, cNumTab, cNrNeg, cCdFxTv, cNrRota, cCdTpVc, nQtCalc, nVlFretMin, aNegMin, aValFV, lSimulFrt)

	Local cCdEmit, cNrTab, cCatVal
	Local lVinculo    := .T.
	Local nPos        := 0
	Local nQtEntregas := 0
	Local nMulVin, nAdcVin, nMul, nAdc, nX, nY, nZ, nQtde, nQtdePed, nQtdeFai, nFaixa
	Local nValCpn, nValor, nVlFretTot, nVlFrete, nVlFxEntr
	Local aCompCalc := {}  // Array com os componentes calculados, que serao retornados pela funcao
	Local aComps    := {}  // Array com os componentes a serem calculados, combinando os componentes da tarifa com os componentes por emitente
	Local aCompVlFr := {}  // Array com os componentes que são calculados sobre o valor do frete
	Local aFaixa    := {}  // Array com as faixas soma vinculadas à faixa principal
	Local aInfoTab  := {}  // Array com informações de vinculo de uma tabela de frete
	Local aAreaTRBTCF  := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( GetArea() )
	Local aAreaTRBUNC  := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( GetArea() )
	Local cNrAgru
	Local lServ        := .F.
	Local lServErro    := .F.
	Local lErroServ   := .F.
	Local aCompServ   := {}
	Local lGFEXFB04    := ExistBlock("GFEXFB04")
	Local lRetPE       := .F.
	Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")
	
	Default nVlFretMin := 0
	Default aNegMin    := {}
	Default aValFV     := {}
	Default lSimulFrt  := .F.
	
	If cTpLocEntr != "1"
		cTpLocEntr := ""
	EndIf

	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //
	GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNrCalc}) //
	cNrAgru := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRBUNC,6) //RestArea(aAreaTRBUNC)

	GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
	GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
	GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{cNrCalc, cCdClFr, cCdTpOp}) //dbSeek(cNrCalc + cCdClFr + cCdTpOp)

	While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. ;
			cNrCalc + cCdClFr + cCdTpOp == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") .And. lVinculo
		// Retorna as informações de vinculo de uma tabela
		aInfoTab := GFEInfoTab(cCdTrp,cNumTab)
		lVinculo := aInfoTab[1]
		cCdEmit  := aInfoTab[2]
		cNrTab   := aInfoTab[3]
		nMulVin  := aInfoTab[4]
		nAdcVin  := aInfoTab[5]

		AddToLog(STR0334 + cCdEmit + STR0067 + cNrTab + STR0246 + cNrNeg + STR0069 + cNrRota + STR0092 + cCdFxTv + ") " +; //"    Tarifa (Transp. "###"; Tabela "###"; Negoc "###"; Rota "###"; Faixa "
		STR0335 + If(lVinculo, STR0336, STR0076) + If(lVinculo, CRLF + STR0337 + cValToChar(nMulVin) + STR0338 + cValToChar(nAdcVin) + CRLF, CRLF)) //"; Tipo Tab. "###"Vínculo"###"Normal"###"      Multiplicar valores da tarifa por "###", adicionar "

		//Verifica o tipo de lotação da negociação da tabela
		dbSelectArea("GV9")
		dbSetOrder(01)
		dbSeek(xFilial("GV9")+cCdEmit+cNrTab+cNrNeg)

		If GV9->GV9_TPLOTA $ "2;3"	 //Carga Fechada ou Veículo Dedicado
			//************************
			//*TIPO VEICULO			 *
			//************************
			//Procura faixa pelo tipo de veiculo
			dbSelectArea("GV7")
			dbSetOrder(02)
			If dbSeek(xFilial("GV7")+cCdEmit+cNrTab+cNrNeg+cCdTpVc)
				// Imprimi mensagem
				AddToLog(STR0624 + cCdTpVc + STR0058 + GV7->GV7_CDFXTV + CRLF) //"    Tipo Veículo (" ### ") -> Faixa "
				// Cria o array com a unica faixa de tipo de veiculo, somente existira uma faixa.
				aAdd(aFaixa,{GV7->GV7_CDFXTV,/*Qtde p/ calculo*/,/*Qtde convertida*/,GV7->(RecNo()),0})

			EndIf
		Else
			//************************
			//* FAIXA     			 *
			//************************
			nFaixa := 0
			dbSelectArea("GV7")
			dbSetOrder(01)
			If dbSeek(xFilial("GV7")+cCdEmit+cNrTab+cNrNeg+cCdFxTv)

				aAdd(aFaixa,{cCdFxTv,/*Qtde p/ calculo*/,/* Qtde convertida*/,GV7->(RecNo()),0})
				nFaixa++

				AddToLog(CRLF + STR0339 + cCdFxTv) //"    Faixas ("

				While !Empty(GV7->GV7_FXSOMA) .And. (aScan(aFaixa, {|x| x[1] == GV7->GV7_FXSOMA}) == 0)
					dbSelectArea("GV7")
					dbSetOrder(01)
					If dbSeek(xFilial("GV7")+cCdEmit+cNrTab+cNrNeg+GV7->GV7_FXSOMA)

						// Grava na faixa anterior o valor final da faixa corrente
						// Este valor será usado adiante para definir as quantidades para calculo por faixa
						aFaixa[nFaixa,5] := GV7->GV7_QTFXFI

						//grava o array com as informações das várias faixas que podem existir
						aAdd(aFaixa,{GV7->GV7_CDFXTV,,,GV7->(RecNo()),0})
						nFaixa++
						AddToLog(" -> " + GV7->GV7_CDFXTV)
					EndIf
				EndDo
				AddToLog(")" + CRLF)
			EndIf
		EndIf

		nQtdePed := 0
		nQtdeFai := 0

		//verifica se existem tarifas para cada faixa encontrada com a rota selecionada,
		//no caso de tipo de veiculo entra, mas não grava as posicoes 2 e 3 do array aFaixa
		//pois esses valores somente serao utilizados se o calculo for por faixa
		For nX := 1 To Len(aFaixa)

			// Faixa da tabela de frete
			dbSelectArea("GV7")
			dbSetOrder(01)
			If dbSeek(xFilial("GV7")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1])

				// Verifica se existe componente para a faixa
				dbSelectArea("GV1")
				dbSetOrder(01)
				If dbSeek(xFilial("GV1")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1]+cNrRota)

					nQtdeFai := IF(GV9->GV9_TPLOTA=="1",GFEConvUM(GV9->GV9_UNIFAI,GV7->GV7_UNICAL,nQtCalc),nQtCalc)

					// Tarifa do componente
					dbSelectArea("GV6")
					dbSetOrder(01)
					If dbSeek(xFilial("GV6")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1]+cNrRota)

						// Verifica o valor minimo de frete da negociacao
						// Quando ha faixas soma, considera o valor apenas da 1a faixa
						If nX == 1
							AddToLog(STR0340 + cValToChar(GV6->GV6_FRMIN) + STR0341 + cValToChar(nVlFretMin) + CRLF) //"      *** Frete mínimo da faixa: "###" x Frete mínimo selecionado: "
							If nVlFretMin < GV6->GV6_FRMIN
								nVlFretMin := GV6->GV6_FRMIN
								aNegMin := {GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG}
							EndIf
						EndIf

						// Verifica a quantidade minima de calculo para a tarifa. Já está na unidade de medida da tarifa (GV7_UNICAL)
						IF nQtdeFai < GV6->GV6_QTMIN
							nQtdeFai := GV6->GV6_QTMIN

							If GV9->GV9_TPLOTA == "1"
								nQtCalc := GFEConvUM(GV7->GV7_UNICAL,GV9->GV9_UNIFAI,GV6->GV6_QTMIN)	// Converte a qtde minima para a unidade da faixa
							Else
								nQtCalc := GV6->GV6_QTMIN
							EndIf

							AddToLog(STR0342 + cValToChar(nQtdeFai) + CRLF) //"      *** Usando qtde. mínima da faixa: "
						EndIf
					EndIf

					// Tratamento da quantidade para calculo quando ha mais de uma faixa (faixas soma). Carga fechada não tem faixa soma.
					IF Len(aFaixa) > 1
						If aFaixa[nX,5] > 0
							nQtdeFai -= GFEConvUM(GV9->GV9_UNIFAI,GV7->GV7_UNICAL,aFaixa[nX,5])	// Desconta o valor final da faixa anterior da quantidade para calculo
							nQtCalc  -= aFaixa[nX,5]
						Else
							nQtdeFai = GFEConvUM(GV9->GV9_UNIFAI,GV7->GV7_UNICAL,GV7->GV7_QTFXFI)	// Na ultima faixa, utiliza o valor final da faixa
							nQtCalc  = GV7->GV7_QTFXFI
						EndIf
					EndIf

					// Acumula a quantidade original para utilizar no cálculo do pedágio
					nQtdePed += nQtCalc

					aFaixa[nX,2] := nQtCalc
					// Quando 1-carga fracionada, converte a quantidade para calculo da unidade da faixa para a unidade para calculo
					aFaixa[nX,3] := IF(GV9->GV9_TPLOTA == "1",GFEConvUM(GV9->GV9_UNIFAI,GV7->GV7_UNICAL,aFaixa[nX,2]),nQtCalc)

					AddToLog(STR0343 + aFaixa[nX,1] + STR0344 + cValToChar(aFaixa[nX,3]) +; //"      Faixa: "###" Qtde. Cálculo: "
					IF(GV9->GV9_TPLOTA=="1", " (" + GV9->GV9_UNIFAI+  " -> " + GV7->GV7_UNICAL + ")" + CRLF, CRLF))
				Else
					AddToLog(STR0345 + aFaixa[nX,1] + STR0346 + AllTrim(cNrRota) + "." + CRLF) //"      Não encontrada tarifa para faixa "###"e rota "
				EndIf
			EndIf
		Next nX

		AddToLog(CRLF + STR0347 + CRLF + CRLF) //"    # Calculando valores dos componentes para as faixas encontradas..."

		For nX := 1 to Len(aFaixa)

			AddToLog(STR0348 + aFaixa[nX,1] + CRLF + CRLF) //"      # Calculando faixa "

			aComps := {}	// Cada faixa pode ter um conjunto diferente de componentes

			// Posiciona na tarifa da tabela de frete
			dbSelectArea("GV6")
			dbSetOrder(01)
			dbSeek(xFilial("GV6")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1]+cNrRota)

			// Posiciona na faixa da tarifa
			dbSelectArea("GV7")
			dbSetOrder(01)
			dbSeek(xFilial("GV7")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1])

			// Componentes da tarifa da tabela para o emitente
			dbSelectArea("GUC")
			dbSetOrder(01)
			dbSeek(xFilial("GUC")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1]+cNrRota)

			AddToLog(STR0349 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDEMIT") + STR0350 + aFaixa[nX,1] + ":" + CRLF) //"        Componentes da tarifa para o emitente "###" na faixa "

			While !Eof() .AND. GUC->GUC_FILIAL == xFilial("GUC");
			.And. GUC->GUC_CDEMIT == cCdEmit;
			.And. GUC->GUC_NRTAB  == cNrTab;
			.And. GUC->GUC_NRNEG  == cNrNeg;
			.And. GUC->GUC_CDFXTV == aFaixa[nX,1];
			.And. GUC->GUC_NRROTA == cNrRota

				//Ponto de Entrada que permite indicar quais os componentes adicionais
				//por emitente podem ser utilizados no cálculo do frete
				If lGFEXFB04
					lRetPE := ExecBlock("GFEXFB04",.F.,.F.)
					lRetPE := Iif(ValType(lRetPE)=="L",lRetPE,.F.)
				EndIf

				If GUC->GUC_EMICOM == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDEMIT") .Or. lRetPE
					AddToLog("        " + GUC->GUC_CDCOMP + CRLF)
					aAdd(aComps,{GUC->GUC_CDCOMP,GUC->GUC_VLFIXN,GUC->GUC_PCNORM,GUC->GUC_VLUNIN,GUC->GUC_VLFRAC,GUC->GUC_VLMINN,GUC->GUC_VLLIM,GUC->GUC_VLFIXE,GUC->GUC_PCEXTR,GUC->GUC_VLUNIE,GUC->GUC_CALCEX})
				EndIf

				dbSelectArea("GUC")
				dbSkip()
			EndDo

			If Len(aComps) == 0
				AddToLog(STR0351 + CRLF) //"        Não há componentes cadastrados para o emitente nesta faixa."
			EndIf

			//Componentes da tarifa da tabela de frete
			dbSelectArea("GV1")
			dbSetOrder(01)
			dbSeek(xFilial("GV1")+cCdEmit+cNrTab+cNrNeg+aFaixa[nX,1]+cNrRota,.T.)

			AddToLog(CRLF + STR0352 + aFaixa[nX,1] + ":" + CRLF)	 //"        Componentes gerais da tarifa na faixa "

			While !Eof() .And. GV1->GV1_FILIAL == xFilial("GV1") .And. GV1->GV1_CDEMIT == cCdEmit .And. ;
			GV1->GV1_NRTAB == cNrTab .And. GV1->GV1_NRNEG == cNrNeg .And. ;
			GV1->GV1_CDFXTV == aFaixa[nX,1] .And. GV1->GV1_NRROTA == cNrRota

				// Só adiciona se nao existir no array aComps
				If aScan(aComps,{|aComp| aComp[1] == GV1->GV1_CDCOMP}) == 0
					AddToLog("        " + GV1->GV1_CDCOMP + CRLF)
					aAdd(aComps,{GV1->GV1_CDCOMP,GV1->GV1_VLFIXN,GV1->GV1_PCNORM,GV1->GV1_VLUNIN,GV1->GV1_VLFRAC,GV1->GV1_VLMINN,GV1->GV1_VLLIM,GV1->GV1_VLFIXE,GV1->GV1_PCEXTR,GV1->GV1_VLUNIE,GV1->GV1_CALCEX})
				EndIf

				dbSelectArea("GV1")
				dbSkip()
			EndDo

			AddToLog(CRLF)

			if lCalcServ .and. Len(aComps) == 0
				AddToLog(CRLF + "Componente de Serviço não encontrado" + CRLF)
				AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 11)
				lError := .T.
			Endif

			if lCalcServ
				aServErro := {}
				aServ2 := {}
			Endif

			For nY := 1 to Len(aComps)

				nValor := nQtde := 0

				dbSelectArea("GV2")
				dbSetOrder(01)
				If dbSeek(xFilial("GV2")+aComps[nY,_CDCOMP])

					if !lCalcServ
						If GV2->GV2_SERVI == "1"
							// Componente de serviço não é considerado no cálculo de frete normal
							AddToLog(Space(8)+STR0555 + aComps[nY,_CDCOMP] + STR0556 + CRLF + CRLF) //"Componente "###" configurado para Serviço. Passando ao próximo componente da faixa..."
							Loop
						Else
							AddToLog(STR0353 + aComps[nY,_CDCOMP] + " - " + Posicione("GV2",1,xFilial("GV2")+aComps[nY,_CDCOMP],"GV2_DSCOMP") + CRLF) //"        Calculando componente: "
						EndIf
					else
						If GV2->GV2_SERVI != "1"
							// Componente que não é de serviço não é considerado no cálculo de frete de serviço realizado pelo GFEA032
							//AddToLog(Space(8)+STR0555 + aComps[nY,_CDCOMP] + STR0556 + CRLF + CRLF) //"Componente "###" configurado para Serviço. Passando ao próximo componente da faixa..."
							Loop
						Else
							aAdd(aCompServ,GV2->GV2_CDCOMP)
							if SuperGetMV("MV_SERVTO",.F.,"2") == "1"
								lServ := .F.
								For nZ := 1 to Len(aCServ)

									if aCServ[nz] == GV2->GV2_CDCOMP
										lServ = .T.
										aAdd(aServErro,GV2->GV2_CDCOMP)
									EndIf
								Next nZ

								if lServ == .F.
									Loop
								endif

							EndIf

							AddToLog(STR0353 + aComps[nY,_CDCOMP] + " - " + Posicione("GV2",1,xFilial("GV2")+aComps[nY,_CDCOMP],"GV2_DSCOMP") + CRLF) //"        Calculando componente: "

						EndIf

					endif

					// Quando há faixas para soma, o calculo deve considerar os componentes do tipo frete valor, pedagio e taxas apenas da 1a faixa.
					// Os componentes do tipo frete unidade são considerados de todas as faixas identificadas
					If nX != 1 .And. GV2->GV2_CATVAL != "1"	// Não é primeira Faixa e componente não é frete unidade
						AddToLog(STR0354 + CRLF + CRLF) //"          Categoria diferente de Frete Unidade. Passando ao próximo componente da faixa..."
						Loop // Passa para o proximo componente
					EndIf

					AddToLog(STR0355 + GFEFldInfo("GV2_ATRCAL",GV2->GV2_ATRCAL,2)) //"          Atributo: "
					nValCpn := 0

					// Quando carga fracionada e atributo de calculo da faixa e do componente são igual, assume a quantidade da faixa para cálculo
					If GV9->GV9_TPLOTA == "1" .AND. GV2->GV2_ATRCAL == Posicione("GV9",1,xFilial("GV9")+cCdEmit+cNrTab+cNrNeg,"GV9_ATRFAI")

						// Quando categoria do componente for Pedagio, utiliza a quantidade total e não a quantidade da faixa
						nValCpn := IF(GV2->GV2_CATVAL == "4",GFEConvUM(GV9->GV9_UNIFAI,GV7->GV7_UNICAL,nQtdePed), aFaixa[nX,3])
						AddToLog(STR0356) //" (Atributo Componente igual Atributo Faixa)"
					Else
						// Quando carga fechada ou atributos de cálculo da faixa e do componentes são diferentes, é necessário determinar a quantidade para cálculo
						AddToLog(IF(GV9->GV9_TPLOTA == "1", STR0357, "")) //" (Atributo Componente diferente do Atributo Faixa)"

						If AllTrim(GV2->GV2_ATRCAL) != "9"	// Valor do Frete

							GUY->( dbSelectArea("GUY") )
							GUY->( dbSetOrder(1) )
							If GUY->( dbSeek(xFilial("GUY") + cCdEmit + cNrTab + cNrNeg + aComps[nY,_CDCOMP]) )

								cIDVLAG := "1"
								If (GV2->GV2_CATVAL == "4") .OR. (GV2->GV2_IDVLRC == "2")
									cIDVLAG := "1"
								Else
									If GV2->( FieldPos("GV2_IDVLAG") ) > 0
										cIDVLAG := GV2->GV2_IDVLAG
									EndIf
								EndIf
								// Quando for frete viagem com maior tarifa, um romaneio por cálculo e a quantidade de cálculo zerada (nQtCalc),
								// Utiliza o valor da quantidade de cálculo informada
								If GV9->GV9_FREVIA == "1" .AND. GV9->GV9_TIPVAL == "2" .AND. !Empty(aValFV) /*GV9->GV9_QTDCAL == "1" .AND.*/

									nValCpn := GFEQtdeComp( cNrAgru,;			// Agrupador
									cNrCalc,;			// Número do Cálculo
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;	// Classificação de Frete
									GV2->GV2_ATRCAL,;   // AtribCalc
									aValFV[1],;			// Qtde
									aValFV[2],; 	    // PesoReal
									aValFV[3],; 	    // Valor
									aValFV[4],;         // Volume
									aValFV[5],;         // Fator Cub
									aValFV[6],;
									aValFV[7],;
									aValFV[8],;
									IIf(GUY->GUY_FREMIN == "1", GV6->GV6_QTMIN, 0),;
									cIDVLAG,;
									GetTpEntr( cTpLocEntr,cIDVLAG),;
									GetLocEntr( cNrCalc ) )

									//nValCpn := GFEConvUM(GetMv("MV_UMPESO"),GV7->GV7_UNICAL,nQtCalc)
								Else

									nValCpn := GFEQtdeComp(cNrAgru,;			// Agrupador
									cNrCalc,;			// Número do Cálculo
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;	// Classificação de Frete
									GV2->GV2_ATRCAL,;   // AtribCalc
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE"),;  	// Qtde
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR"),; 	// PesoReal
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"),; 	// Valor
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),; // Volume
									GV9->GV9_QTKGM3,;   // Fator Cub
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB"),; //
									GV7->GV7_UNICAL,;
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
									IIf(GUY->GUY_FREMIN == "1", GV6->GV6_QTMIN, 0),;
									cIDVLAG,;
									GetTpEntr( cTpLocEntr,cIDVLAG),;
									GetLocEntr( cNrCalc ) )
								EndIf

							EndIf

						Else
							// O ULTIMO A SER CALCULADO, SOMATORIA DO VALOR TOTAL DO FRETE (TODOS OS COMPONENTES JA CALCULADOS)
							// Gravar o componente no array para calcular posteriormente
							aAdd(aCompVlFr,aComps[nY])
							AddToLog(STR0358 + CRLF + CRLF) //" - Cálculo postergado!"
							Loop	// Passa para o proximo componente
						EndIf
					EndIf

					If ExistBlock("GFEXFB02")
						nValCpn := ExecBlock("GFEXFB02",.f.,.f.,{ nValCpn })
					EndIf
					
					AddToLog(STR0198 + cValToChar(nValCpn) + CRLF) //" - Qtde. Cálculo: "

					// Aplica os multiplicadores e adicionais da tabela de vinculo, se houver
					If lVinculo
						//verifica se existe multiplicador e adicional para o componente
						dbSelectArea("GVB")
						dbSetOrder(01)
						If dbSeek(xFilial("GVB")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") + GV2->GV2_CDCOMP)
							nMul := GVB->GVB_VLMULT
							nAdc := GVB->GVB_VLADIC
							AddToLog(STR0359 + cValToChar(nMul) + STR0338 + cValToChar(nAdc) + CRLF) //"          Usando valores do componente, multiplicar por "###", adicionar "
						Else
							AddToLog(STR0360 + CRLF) //"          Multiplicador e adicional não encontrados para o componente. Usando valores da tabela."
							nMul := nMulVin
							nAdc := nAdcVin
						EndIf
					EndIf

					// Verifica se a cidade de destino usa taxa suframa
					AddToLog(Space(10) + STR0547 + GFEFldInfo("GV2_TABSUF",GV2->GV2_TABSUF,2) + CRLF) //"Aplicação de Taxa Suframa para o componente: "
					lSuframa := .F.
					IF GV2->GV2_TABSUF != "1" // Não se aplica
						GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
						GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(1)
						if GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc}) //dbSeek(cNrCalc)
							cCidDest := GFECidDest({GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"),;
													GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"),;
													GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC"), ;
													GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")})
							lSuframa := (Posicione("GU7",1,xFilial("GU7")+cCidDest,"GU7_SUFRAM") == "1")
						EndIf
					EndIf

					if GV2->GV2_TABSUF == "3" // Tabela Suframa por Faixa
						if lSuframa
							AddToLog(Space(10) + STR0548 + DTOC(dDataBase) + STR0549 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")) + CRLF) //"Suframa baseado na tabela por faixas. Data referencia: "###", Valor Merc. "
							nValor := GFEVlSuframa(dDataBase, GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR"))
							nQtde  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
						Else
							AddToLog(Space(10) + STR0550 + cCidDest + " - " + Posicione("GU7",1,xFilial("GU7")+cCidDest,"GU7_NMCID") + ")" + CRLF) //"Cidade destino não utiliza Taxa Suframa ("
							nValor := 0
						EndIf
					Else
						If GV2->GV2_TABSUF == "1" /* Não se aplica */ .OR.;
						(GV2->GV2_TABSUF == "2" /* Tarifa Tab. Frete */ .AND. lSuframa)
							// Calculo do valor do componente
							nValor := GFEVlComp(aComps[nY],nValCpn,@nQtde,nMul,nAdc)
						Else
							AddToLog(Space(10) + STR0550 + cCidDest + " - " + Posicione("GU7",1,xFilial("GU7")+cCidDest,"GU7_NMCID") + ")" + CRLF) //"Cidade destino não utiliza Taxa Suframa ("
							nValor := 0
						EndIF
					EndIf

					if SuperGetMV("MV_SERVTO",.F.,"2") == "1"
						if lCalcServ .And. GV2->GV2_ATRCAL == "11" // Qtde Serviço
							nValor := nValor * nQtServ
							if nQtServ == 0
								aAdd(aServ2,GV2->GV2_CDCOMP)
								AddToLog("Componente de Frete " + cValToChar(GV2->GV2_CDCOMP) + " utiliza a Quantidade de Serviço informada na Ocorrência, porém, a Quantidade está zerada." + CRLF + CRLF)
							EndIf
						endif
					EndIf

					if (SuperGetMV("MV_SERVTO",.F.,"2") == "2" .and. lCalcServ)
						nValor := aComps[nY][2] * nQtServ
					EndIf

					// Gravacao do componente na lista de componentes calculados
					nPos := aScan(aCompCalc,{|x| x[1] == aComps[nY,_CDCOMP]})	// Componente já consta na lista?
					If nPos > 0
						AddToLog(STR0361 + cValToChar(nValor) + " (+" + AllTrim(STR(aCompCalc[nPos,_VALOR])) + STR0362 + cValToChar(nQtde) + "(+" + AllTrim(STR(aCompCalc[nPos,_QTDE])) + ")" + CRLF + CRLF) //"          Somando com faixa anterior: Valor: "###"); Qtde.: "
						aCompCalc[nPos,_VALOR] += nValor
						aCompCalc[nPos,_QTDE]  += nQtde
					Else
						// Componente padrao da negociacao
						dbSelectArea("GUY")
						dbSetOrder(01)

						If dbSeek(xFilial("GUY")+cCdEmit+cNrTab+cNrNeg+aComps[nY,_CDCOMP])

							// Verificando se componente é usado para frete garantia
							If GV6->GV6_COMFRG == aComps[nY,1]
								AddToLog(STR0363 + cValToChar(nValor) + STR0364 + cValToChar(nVlFretMin) + ")" + CRLF) //"          Componente é usado para FRETE GARANTIA. Comparando valor ("###") com o frete mínimo atual ("
								If nValor > nVlFretMin
									nVlFretMin := nValor
									aNegMin := {GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG}
									AddToLog(STR0365 + cValToChar(nValor) + STR0366 + CRLF) //"          Assumindo valor do componente ("###") como frete mínimo."
								Else
									AddToLog(STR0367 + cValToChar(nVlFretMin) + ")." + CRLF) //"          Mantendo valor de frete mínimo ("
								EndIf

								/*Identificacao dos elementos no array aCompCalc: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
								aAdd(aCompCalc,{aComps[nY,_CDCOMP],GV2->GV2_CATVAL,nValor,nQtde,"2","2","2","2"})
							Else
								/*Identificacao dos elementos no array aCompCalc: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
								aAdd(aCompCalc,{aComps[nY,_CDCOMP],GV2->GV2_CATVAL,nValor,nQtde,GUY->GUY_TOTFRE,GUY->GUY_BASIMP,GUY->GUY_BAPICO,GUY->GUY_FREMIN})
							EndIf
							AddToLog(STR0368 + AllTrim(STR(nValor)) + STR0369 + AllTrim(Str(nQtde)) + STR0370 + GFEFldInfo("GV2_CATVAL",GV2->GV2_CATVAL,2) + CRLF + CRLF) //"          Calculado para esta faixa: Valor: "###"; Qtde.: "###"; Categoria: "
						EndIf
					EndIf
				Else
					AddToLog(CRLF + STR0371 + AllTrim(aComps[nY,_CDCOMP]) + STR0372 + CRLF) //"          ERRO!!! Componente "###" não está cadastrado!!!"
					AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 14)
					lError := .T.
				EndIf	// Componente existe na GV2?

			Next nY // array de componentes da tarifa + componentes do emitente
		Next nX	// Faixas da tabela de frete

		if lCalcServ

			if (Len(aServErro) < Len(aCServ))

				For nX := 1 to Len(aCServ)
					lServErro := .F.
					For nZ := 1 to Len(aServErro)

						If aCServ[nX] == aServErro[nZ]
							lServErro := .T.
						Endif
					Next nZ
					if !lServErro
						AddToLog(CRLF + "Componente de Serviço " + AllTrim(aCServ[nX]) + " não está cadastrado na tabela de frete" + CRLF)
						lErroServ := .T. // Utilizado para limpar o array dos componentes caso não encontre nenhum de serviço
					EndIf
				Next nX

				If !lSimulFrt .and. nNumRegSTF <= 1
					AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 22)
					lError := .T.
				EndIf
			EndIf

			if len(aServ2) != 0
				AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 23)
				lErroServ := .T.
				lError := .T.
			Endif

			if len(aCompServ) == 0
				AddToLog(CRLF + "Componente de Serviço não está cadastrado na tabela de frete" + CRLF)
				lErroServ := .T. // Utilizado para limpar o array dos componentes caso não encontre nenhum de serviço
				If !lSimulFrt .and. nNumRegSTF <= 1
					AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), 24)
					lError := .T.
				EndIf
			Endif
		Endif

		/************************************************/
		/*****      TAXA DE ENTREGA POR FAIXA       *****/
		/************************************************/

		//Chamado TT0487 - Quando o cálculo é de serviço não calcula taxa de entrega.
		If !lCalcServ
			// Obtem o valor total do frete calculado ate aqui
			nVlFrete := 0
			For nX := 1 to len(aCompCalc)
				IF aCompCalc[nX,_TOTFRE] == "1" // Componente soma no total do frete
					nVlFrete += aCompCalc[nX,_VALOR]
				EndIf
			Next nX
	
			nVlFretTot := nVlFrete
	
			AddToLog(CRLF + STR0379 + CRLF + CRLF) //"      # Calculando Taxa de Entrega por Faixa..."
			nQtEntregas := GFEQtdeEntr(cNrAgru, If(!Empty(cTpLocEntr),'1',''), GetLocEntr(cNrCalc))
			nVlFxEntr   := 0
			nVlFrete    := nVlFretTot
	
			AddToLog(STR0380 + cValToChar(nVlFrete) + CRLF +; //"        Valor de frete: "
			STR0381 + cValToChar(nQtEntregas) + CRLF) //"        Qtde. Entregas: "
	
			dbSelectArea("GUZ")
			dbSetOrder(01)
			dbSeek(xFilial("GUZ")+cCdEmit+cNrTab+cNrNeg)
			while !Eof() .AND. GUZ->GUZ_FILIAL == xFilial("GUZ") .AND. GUZ->GUZ_CDEMIT == cCdEmit .AND. GUZ->GUZ_NRTAB == cNrTab .AND. GUZ->GUZ_NRNEG == cNrNeg
	
				If nQtEntregas <= GUZ->GUZ_VLFXFI
					AddToLog(STR0382 + cValToChar(GUZ->GUZ_VLFXFI) + STR0383 + cValToChar(GUZ->GUZ_PCENTR) + STR0384 + cValToChar(GUZ->GUZ_VLENTR) + CRLF) //"        Até "###" entregas -> Percentual: "###"; Vl.Adicional: "
					nVlFxEntr := (nVlFrete * GUZ->GUZ_PCENTR / 100) + GUZ->GUZ_VLENTR
					AddToLog(STR0385 + cValToChar(nVlFxEntr) + " -> (" + cValToChar(nVlFrete) + " x " + cValToChar(GUZ->GUZ_PCENTR) + " / 100) + " + cValToChar(GUZ->GUZ_VLENTR) + CRLF) //"        Valor Taxa = "
					// Truncar ou Arredondar
					nVlFxEntr := GFETratDec(nVlFxEntr,8)
					Exit
				EndIf
	
				dbSelectArea("GUZ")
				dbSkip()
			EndDo
	
			If nVlFxEntr > 0
	
				nVlFretTot += nVlFxEntr
	
				// Adiciona o componente da taxa de entrega por faixa na lista de componentes calculados
				dbSelectArea("GUY")
				dbSetOrder(01)
				If dbSeek(xFilial("GUY") + cCdEmit + cNrTab + cNrNeg + GV9->GV9_COMFXE)
	
					AddToLog(STR0386 + GV9->GV9_COMFXE + CRLF + CRLF) //"        Gravando valor da taxa no componente "
	
					/*Identificacao dos elementos no array aCompCalc: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
					aAdd(aCompCalc,{GV9->GV9_COMFXE,Posicione("GV2",1,xFilial("GV2")+GV9->GV9_COMFXE,"GV2_CATVAL"),nVlFxEntr,nQtEntregas,GUY->GUY_TOTFRE,GUY->GUY_BASIMP,GUY->GUY_BAPICO,GUY->GUY_FREMIN})
	
				Else
					AddToLog(STR0387 + IF(nVlFxEntr > 0,STR0388,"") + CRLF + CRLF) //"        Componente para Taxa de Entrega por Faixa nao foi informado ou não consta dentre os componentes da negociação!"###" Valor da taxa não será gravado!"
				EndIf
			Else
				AddToLog(STR0389 + CRLF + CRLF) //"        Taxa de Entrega por Faixa não está configurada para esta negociação OU valor calculado é igual a zero!"
			EndIf
	
			AddToLog(STR0390 + cValToChar(nVlFretTot) + CRLF + CRLF) //"    -> Valor de Frete para esta tarifa: "
		EndIf

		/************************************************/
		/*****      FRETE SOBRE O VALOR DO FRETE    *****/
		/************************************************/
		AddToLog(STR0373 + CRLF) //"      # Calculando componentes cujo atributo de cálculo é Valor do Frete..."

		// Obtem o valor total do frete calculado ate aqui
		nVlFrete := 0
		For nX := 1 to len(aCompCalc)
			IF aCompCalc[nX,_TOTFRE] == "1" // Componente soma no total do frete
				nVlFrete += aCompCalc[nX,_VALOR]
			EndIf
		Next nX

		nVlFretTot := nVlFrete

		If Empty(aCompVlFr)
			AddToLog(CRLF + STR0374 + CRLF) //"        Não há componentes para cálculo sobre o valor do frete."
		EndIf

		For nX := 1 to len(aCompVlFr)

			AddToLog(STR0353 + aCompVlFr[nX,_CDCOMP] + " - " + Posicione("GV2",1,xFilial("GV2")+aCompVlFr[nX,_CDCOMP],"GV2_DSCOMP") + CRLF) //"        Calculando componente: "
			AddToLog(STR0375 + cValToChar(nVlFrete) + CRLF) //"          Valor de frete atual: "

			// Aplica os multiplicadores e adicionais da tabela de vinculo, se houver
			If lVinculo
				//verifica se existe multiplicador e adicional para o componente
				dbSelectArea("GVB")
				dbSetOrder(01)
				If dbSeek(xFilial("GVB")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB")+GV2->GV2_CDCOMP)
					nMul := GVB->GVB_VLMULT
					nAdc := GVB->GVB_VLADIC
					AddToLog(STR0376 + cValToChar(nMul) + STR0338 + cValToChar(nAdc) + CRLF) //"        Usando valores do componente, multiplicar por "###", adicionar "
				Else
					AddToLog(STR0377 + CRLF) //"        Multiplicador e adicional não encontrados para o componente. Usando valores da tabela."
					nMul := nMulVin
					nAdc := nAdcVin
				EndIf
			EndIf

			cCatVal := Posicione("GV2", 1, xFilial("GV2") + aCompVlFr[nX,_CDCOMP], "GV2_CATVAL")
			nValor  := GFEVlComp(aCompVlFr[nX], nVlFrete, 0, nMul, nAdc)

			// Adicionar o valor de cada componente ao valor final de frete
			nVlFretTot += nValor

			// Componente padrao da negociacao
			dbSelectArea("GUY")
			dbSetOrder(01)
			If dbSeek(xFilial("GUY")+cCdEmit+cNrTab+cNrNeg+aCompVlFr[nX,_CDCOMP])

				// Adiciona o componente na lista de componentes calculados
				aAdd(aCompCalc,{aCompVlFr[nX,_CDCOMP],cCatVal,nValor,nVlFrete,GUY->GUY_TOTFRE,GUY->GUY_BASIMP,GUY->GUY_BAPICO,GUY->GUY_FREMIN})

				AddToLog(STR0378 + AllTrim(STR(nValor)) + STR0369 + AllTrim(Str(nVlFrete)) + STR0370 + GFEFldInfo("GV2_CATVAL",cCatVal,2) + CRLF) //"        Componente calculado. Valor: "###"; Qtde.: "###"; Categoria: "

			EndIf

		Next nX

		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
		GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
		//limpando o Array
		aFaixa := {}
		aComps    := {}  // Array com os componentes a serem calculados, combinando os componentes da tarifa com os componentes por emitente
		aCompVlFr := {}
	EndDo

	if lCalcServ .and. lErroServ
		aCompCalc := {}
	Endif

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRBTCF,5) //RestArea(aAreaTRBTCF)

Return aCompCalc


/*----------------------------------------------------------------------------
{Protheus.doc} GFEVlComp
Retorna o valor do componente
Uso: GFEVlComp

@param  aDadosComp     Array com os dados para cálculo do componente.
[ 1] Código do componente
[ 2] Valor Fixo Normal
[ 3] Percentual Normal
[ 4] Valor Unitário Normal
[ 5] Valor da Fração Normal
[ 6] Valor Mínimo Normal
[ 7] Valor Limite
[ 8] Valor Fixo Extra
[ 9] Percentual Extra
[10] Valor Unitário Extra
[11] Forma de cálculo diferença
@param  nValCpn        Valor base para cálculo do componente (Ex. Peso da mercadoria, valor da mercadoria, etc.).
@param  nQtd           Acumulador do valor base para cálculo do componente.
@param  [nMulti]       Opcional - Multiplicador a ser aplicado sobre o valor do componente. Default = 1
@param  [nAdic]        Opcional - Adicional a ser somado ao valor do componente. Default = 0

@author Luciano de Araujo
@since 09/04/2010
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEVlComp(aDadosComp, nValCpn, nQtd, nMulti, nAdic)

	Local nValor := 0
	Local cAux
	Local nValExt, nTExtra

	Default nMulti := 1
	Default nAdic  := 0

	// Caso o atributo de cálculo do compoenente é de '2'(Valor Mercadoria) ou '9'(Valor Frete), zera os outros valores.
	If AllTrim(Posicione("GV2",1,xFilial("GV2")+aDadosComp[1],"GV2_ATRCAL")) $ "29"
		aDadosComp[2]  := 0
		aDadosComp[4]  := 0
		aDadosComp[5]  := 0
		//aDadosComp[6]  := 0 //Não zerar o valor mínimo
		aDadosComp[8]  := 0
		aDadosComp[10] := 0
	EndIf

	//Valor Fixo Tarifa Normal
	If !Empty(aDadosComp[2])
		nValor += aDadosComp[2]
		AddToLog(STR0391 + cValToChar(aDadosComp[2]) + CRLF) //"          + Valor Fixo Tarifa Normal: "

		If AllTrim(Posicione("GV2",1,xFilial("GV2")+aDadosComp[1],"GV2_ATRCAL")) $ "8"
			If nValCpn > aDadosComp[7] .AND. aDadosComp[7] > 0
				nQtd += aDadosComp[7]
			Else
				nQtd += nValCpn
			EndIf
			Return nValor
		EndIf
	Else
		AddToLog(STR0392 + CRLF) //"          + Valor Fixo Tarifa Normal: 0"
	EndIf

	//Percentual Tarifa Normal: Apenas componentes com atributo de cálculo 2 (Valor Merc.) ou 9 (Valor Frete) calculam sobre o percentual
	If AllTrim(Posicione("GV2", 1, xFilial("GV2") + aDadosComp[1], "GV2->GV2_ATRCAL")) $ "29"
		nValor += (nValCpn*(aDadosComp[3]/100))
		AddToLog(STR0393 + cValToChar(nValCpn) + " x " + cValToChar(aDadosComp[3]/100) + " = " + cValToChar((nValCpn*(aDadosComp[3]/100))) + CRLF) //"          + Percentual Tarifa Normal: "
	Else
		AddToLog(STR0394 + CRLF) //"          + Percentual Tarifa Normal: 0"
	EndIf

	//Valor Unitário Tarifa Normal
	If !Empty(aDadosComp[5])
		cAux := cValToChar(nValCpn/aDadosComp[5])
		nValor += If(At('.',cAux) > 0, Val(SubStr(cAux,1,At('.',cAux)))+1 , Val(cAux) ) * aDadosComp[4]
		AddToLog(STR0395 + cAux + STR0396 + cValToChar(aDadosComp[5]) + "): " +; //"          + Valor Unitario Tarifa Normal ("###" fração(ões) de "
		cValToChar(If(At('.',cAux) > 0, Val(SubStr(cAux,1,At('.',cAux)))+1,Val(cAux))) + " x " + cValToChar(aDadosComp[4]) +;
		" = " + cValToChar(If(At('.',cAux) > 0, Val(SubStr(cAux,1,At('.',cAux)))+1 , Val(cAux) ) * aDadosComp[4]) + CRLF)
	Else
		// Se o valor do componente exceder o limite, calcula até o limite
		If aDadosComp[7] > 0
			nValor += (MIN(nValCpn, aDadosComp[7]) * aDadosComp[4])
		Else
			nValor += nValCpn * aDadosComp[4]
		EndIf


		AddToLog(STR0397 + cValToChar(nValCpn) + " (desconsiderando o excedente ao limite) x " + cValToChar(aDadosComp[4]) + " = " + cValToChar(nValor) + CRLF) //"          + Valor Unitario Tarifa Normal: "
	EndIf

	//Valor Minimo
	If nValor < aDadosComp[6]
		AddToLog(STR0398 + cValToChar(nValor) + STR0399 + cValToChar(aDadosComp[6]) + STR0400 + CRLF) //"            Valor calc.: "###" Minimo: "###" -> Valor mínimo assumido"
		nValor := aDadosComp[6]
	Else
		AddToLog(STR0398 + cValToChar(nValor) + STR0399 + cValToChar(aDadosComp[6]) + STR0401 + CRLF) //"            Valor calc.: "###" Minimo: "###" -> Valor calculado mantido"
	EndIf

	//Verifica se ultrapassou o limite estabelecido
	nValExt := 0
	If nValCpn > aDadosComp[7] .AND. aDadosComp[7] > 0
		nValExt := nValCpn - aDadosComp[7]
		nValCpn := aDadosComp[7]
		AddToLog(STR0402 + cValToChar(nValCpn) + STR0403 + cValToChar(aDadosComp[7]) + STR0404 + cValToChar(nValExt) + CRLF) //"            Qtde. calc.: "###"; Limite: "###"; Excedente: "
	Else
		AddToLog(STR0402 + cValToChar(nValCpn) + STR0403 + cValToChar(aDadosComp[7]) + STR0405 + CRLF) //"            Qtde. calc.: "###"; Limite: "###"; Excedente: 0"
	EndIf

	nQtd += nValCpn

	If nValExt > 0

		nTExtra := 0

		AddToLog(STR0406 + CRLF) //"          Tarifa extra:"

		//Valor fixo para tarifa extra
		If aDadosComp[8] > 0
			nTExtra := aDadosComp[8]
			AddToLog(STR0407 + cValToChar(nTExtra) + CRLF) //"          Valor fixo tarifa extra: "
		EndIf

		//Calcula tarifa extra sobre a diferenca

		If aDadosComp[11] == "1"

			AddToLog(STR0408 + CRLF) //"          Tarifa extra sobre a diferença:"

			If aDadosComp[9] != 0	// percentual sobre a diferença
				nTExtra += ((nValExt)*(aDadosComp[9]/100))
				AddToLog(STR0409 + cValToChar(nValExt) + " x " + cValToChar(aDadosComp[9]/100) + " = " + cValToChar(((nValExt)*(aDadosComp[9]/100))) + CRLF) //"            Percentual: "
			EndIf

			If aDadosComp[10] > 0 // valor unitário
				nTExtra += ((nValExt)*aDadosComp[10])
				AddToLog(STR0410 + cValToChar(nValExt) + " x " + cValToChar(aDadosComp[10]) + " = " + cValToChar(((nValExt)*(aDadosComp[10]))) + CRLF) //"            Vl. Unitário:"
			EndIf

			AddToLog(STR0413 + cValToChar(nTExtra) + CRLF) //"          + Tarifa Extra: "
			nValor += nTExtra

			//Calcula tarifa extra sobre o total
		ElseIf aDadosComp[11] == "2"

			AddToLog(STR0411 + CRLF) //"          Tarifa extra sobre o total:"

			If aDadosComp[9] != 0	// percentual sobre o total
				nTExtra += ((nValCpn+nValExt)*(aDadosComp[9]/100))
				AddToLog(STR0409 + cValToChar((nValCpn+nValExt)) + " x " + cValToChar(aDadosComp[9]/100) + " = " + cValToChar((((nValCpn+nValExt))*(aDadosComp[9]/100))) + CRLF) //"            Percentual: "
			EndIf
			If aDadosComp[10] > 0 // valor unitário
				nTExtra += ((nValCpn+nValExt)*aDadosComp[10])
				AddToLog(STR0412 + cValToChar((nValCpn+nValExt)) + " x " + cValToChar(aDadosComp[10]) + " = " + cValToChar((((nValCpn+nValExt))*(aDadosComp[10]))) + CRLF) //"            Vl. Unitário: "
			EndIf

			AddToLog(STR0413 + cValToChar(nTExtra) + CRLF) //"          + Tarifa Extra: "
			nValor := nTExtra
		EndIf

		AddToLog("          Valor com a tarifa extra calculada pelo excedente: " + cValToChar(nTExtra) + CRLF)

	Else
		AddToLog(STR0414 + CRLF) //"          + Tarifa extra: 0"
	EndIf

	//Aplicando multiplicador e adicional
	AddToLog(STR0415 + CRLF) //"          Aplicando multiplicador e adicional..."
	AddToLog("          " + cValToChar(nValor) + " x " + cValToChar(nMulti))
	nValor *= nMulti
	AddToLog(" = " + cValToChar(nValor) + CRLF + "          " + cValToChar(nValor) + " + " + cValToChar(nAdic))
	nValor += nAdic
	AddToLog(" = " + cValToChar(nValor) + CRLF)

	// trunca ou arredonda
	nValor := GFETratDec(nValor,10)

	AddToLog(STR0416 + cValToChar(nValor) + CRLF) //"          = Valor do componente: "

Return nValor


/*----------------------------------------------------------------------------
Retorna a quantidade de entregas, verificando os grupos de entrega criados
para o agrupador informado.
----------------------------------------------------------------------------*/
Static Function GFEQtdeEntr(cAgrupador, cTipo, cNrLocEnt)

	Local nQtdeEntr := 0
	Local cGrupo    := ""
	Local aAreaGRU  := GFEXFB_9GETAREA(.F.,, 4)
	Local aAreaEnt  := GFEXFB_9GETAREA(lTabTemp, cTRBENT, 12) //(cTRBENT)->(GetArea())
	If Empty(cTipo)
		GFEXFB_1AREA(.F.,, @aTRBGRB1)
		GFEXFB_BORDER(.F.,,01,4)
		If GFEXFB_CSEEK(.F.,, @aTRBGRB1, 4,{cAgrupador})
			While  !GFEXFB_3EOF(.F.,, @aTRBGRB1, 4) .And. ;
					GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRAGRU") == cAgrupador
				If cGrupo != GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRGRUP")
					nQtdeEntr++
					cGrupo := GFEXFB_5CMP(.F.,, @aTRBGRB1, 4,"NRGRUP")
				EndIf
				GFEXFB_1AREA(.F.,, @aTRBGRB1)
				GFEXFB_8SKIP(.F.,, 4) 
			EndDo
		EndIf
	Else
		If cTipo == '1' // Quantidade de entregas para componente
			GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT1)//dbSelectarea(cTRBENT)
			GFEXFB_BORDER(lTabTemp,cTRBENT,01,12)    //(cTRBENT)->(dbSetOrder(1))
			If GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT1, 12,{cNrLocEnt})
				cNrLocEnt := GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDTRP")
				GFEXFB_BORDER(lTabTemp,cTRBENT,02,12)    //(cTRBENT)->(dbSetOrder(1))
				GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT2, 12,{cNrLocEnt})
				While !GFEXFB_3EOF(lTabTemp, cTRBENT, @aTRBENT2, 12) .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"CDTRP") == cNrLocEnt
					nQtdeEntr++
					GFEXFB_1AREA(lTabTemp, cTRBENT, @aTRBENT2) //dbSelectArea(cTRBENT)
					GFEXFB_8SKIP(lTabTemp, cTRBENT, 12) //dbSkip()
				EndDo
			EndIf
		ElseIf cTipo == '2'
			nQtdeEntr := 1		
		EndIf
	EndIf
	GFEXFB_ARESTAREA(.F.,aAreaGRU,4) //RestArea(aAreaGRU)
	GFEXFB_ARESTAREA(lTabTemp,aAreaEnt,12) //RestArea(aAreaEnt)

Return nQtdeEntr


/*----------------------------------------------------------------------------
Simula o valor de frete das tabelas encontradas
----------------------------------------------------------------------------*/
Static Function GFESimulFret()

	Local aComps, nX, nVlFrete, cTxtLogAux
	Local cCdClfrete
	Local cTpOper
	AddToLog(CRLF + STR0417 + CRLF + CRLF) //"      # Simulando valor de frete para as tabelas encontradas..."

	GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
	GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //dbGotop()
	while !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //Eof()

		if !lTabTemp
			If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO") == "1"
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
				Loop
			EndIf
		EndIf

		AddToLog(STR0418 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN") + ;
				 STR0177 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN") + ;
				 STR0178 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")  + ;
				 STR0092 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV") + ;
				 STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA") + "), ") //"        Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
		AddToLog(STR0131 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDCLFR") + ;
				 STR0106 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPOP") + " -> ") //"Class. Frete "###", Tipo Oper. "

		// Salva o log até este ponto
		cTxtLogAux := cTxtLog

		If Empty(cCdClfrete :=GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDCLFR"))
			cCdClfrete := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
		EndIf
		If Empty(cTpOper:=GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPOP"))
			cTpOper := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
		EndIf
		/*Identificacao dos elementos no array: 1-Componente, 2-Categoria, 3-Valor, 4-Qtde., 5-Total Frete ,6-Base Imposto ,7-Base Pis/Cof, 8-Frete Min*/
		aComps := GFECalcComp(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRCALC"), ;
							  cCdClfrete, cTpOper, GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP"), ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN"), ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),  ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV"), ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA"), ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC"), ;
							  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTFAIXA"),,,,.T.)

		// Sobrepõe o texto gerado pela função GFECalcComp
		cTxtLog := cTxtLogAux

		nVlFrete := 0
		For nX := 1 to len(aComps)
			IF aComps[nX,_TOTFRE] == "1"	// Componente soma no total do frete
				nvlFrete += aComps[nX,_VALOR]	// Valor do componente
			EndIf
		Next nX

		if lCalcServ .and. len(aComps) == 0
			if lTabTemp
				RecLock(cTRBSTF,.F.)
				(cTRBSTF)->(dbdelete())
				MsUnLock(cTRBSTF)
			Else
				GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO","1")
			EndIf

			GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->(dbSkip())
		Else
			AddToLog(STR0419 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO")) + ;
					 STR0420 + cValToChar(nVlFrete) + CRLF) //"Prazo(h) "###", Valor Frete "

			GFEXFB_DRECLOCK(lTabTemp,cTRBSTF,.F.) //RecLock(cTRBSTF,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT",nVlFrete)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBSTF) //MsUnLock(cTRBSTF)

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
			GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
		EndIf

	EndDo
	
	If !lTabTemp
		aTRBSTF3 := aClone(aTRBSTF1)
		IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
		aTRBSTF1 := {}
		For nX:= 1 to Len(aTRBSTF3)
			If aTRBSTF3[nx,33] == '0'
				AADD(aTRBSTF1, {aTRBSTF3[nx,01], aTRBSTF3[nx,02], aTRBSTF3[nx,03], aTRBSTF3[nx,04], aTRBSTF3[nx,05], aTRBSTF3[nx,06], aTRBSTF3[nx,07],; 
								aTRBSTF3[nx,08], aTRBSTF3[nx,09], aTRBSTF3[nx,10], aTRBSTF3[nx,11], aTRBSTF3[nx,12], aTRBSTF3[nx,13], aTRBSTF3[nx,14],;
								aTRBSTF3[nx,15], aTRBSTF3[nx,16], aTRBSTF3[nx,17], aTRBSTF3[nx,18], aTRBSTF3[nx,19], aTRBSTF3[nx,20], aTRBSTF3[nx,21],;
								aTRBSTF3[nx,22], aTRBSTF3[nx,23], aTRBSTF3[nx,24], aTRBSTF3[nx,25], aTRBSTF3[nx,26], aTRBSTF3[nx,27], aTRBSTF3[nx,28],;
								aTRBSTF3[nx,29], aTRBSTF3[nx,30], aTRBSTF3[nx,31], aTRBSTF3[nx,32], aTRBSTF3[nx,33]})
			EndIf
		next
		aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
		aTRBSTF3 := aClone(aTRBSTF1)
		aSort(aTRBSTF3  ,,,{|x,y| x[18]+x[19]+x[05]+x[11]      < y[18]+y[19]+y[05]+y[11]})
	EndIf

Return


/*----------------------------------------------------------------------------
Posiciona na rota com menor valor de frete
----------------------------------------------------------------------------*/
Static Function GFEEscTabVl()

	Local aComps, nX, nVlFrete, nVlFreteMin, nRecno, cTxtLogAux
	Local cCdClfrete
	Local cTpOper
	Local aRet := {}

	nVlFreteMin := 999999999

	AddToLog(CRLF + STR0421 + CRLF + CRLF) //"      # Selecionando tabelas de frete com base no menor valor de frete..."

	GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
	GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2) //dbSetOrder(01)
	GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //dbGotop()
	
	// Início Ponto de Entrada Usina Colombo - TUHOTD		    	
	If ExistBlock("GFEXFB05")  
	   	aRet := {}
	   	aRet := ExecBlock("GFEXFB05",.f.,.f.,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROM"), lTabTemp, cTRBSTF, @aTRBSTF1})
	    AddToLog(aRet[2] + CRLF)
	    if aRet[1] == .T.
	    	Return .T. 
	    endif
	EndIf      	
	// Fim Ponto de Entrada Usina Colombo
	while !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //Eof()

		// Salva o log até este ponto
		cTxtLogAux := cTxtLog

		If Empty(cCdClfrete :=GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDCLFR"))
			cCdClfrete := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
		EndIf
		If Empty(cTpOper:=GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPOP"))
			cTpOper := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
		EndIf
		// Calcula o valor de frete para os componentes da rota
		aComps := GFECalcComp(	GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRCALC"), ;
								cCdClfrete, ;
								cTpOper, ; 
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC"), ;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTFAIXA"),,)

		// Sobrepõe o texto de log gerado pela função GFECalcComp
		cTxtLog := cTxtLogAux

		// Obtem o frete total da rota, somando os componentes
		nVlFrete := 0
		For nX := 1 to len(aComps)
			/*Posicoes no array aComps: 1-Componente,2-Categoria,3-Valor,4-Qtde.,5-Total Frete,6-Base Imposto,7-Base Pis/Cof,8-Frete Min*/
			IF aComps[nX,_TOTFRE] == "1"
				nvlFrete += aComps[nX,_VALOR]
			EndIf
		Next nX

		// Para cálculo de serviço ignora negociações que não possuam componentes de serviço
		if lCalcServ .and. len(aComps) == 0
			if lTabTemp
				RecLock(cTRBSTF,.F.)
				(cTRBSTF)->(dbdelete())
				MsUnLock(cTRBSTF)
			Else
				GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO","1")
			EndIf

		else

			// Grava o valor na rota
			GFEXFB_DRECLOCK(lTabTemp,cTRBSTF,.F.) //RecLock(cTRBSTF,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT",nVlFrete)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBSTF) //MsUnLock(cTRBSTF)

			AddToLog(STR0418 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN") + ;
					 STR0177 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN") + ;
					 STR0178 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")  + ;
					 STR0092 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV") + ;
					 STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA") + ") -> ") //"        Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
			AddToLog(STR0422 + cValToChar(nVlFrete) + CRLF) //"Valor Frete "

			// Identifica a rota com o menor valor
			If nVlFrete < nVlFreteMin
				nVlFreteMin := nVlFrete
				nRecno := GFEXFB_GRECNO(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->(Recno())
			EndIf

		EndIf

		GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
		GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()

	EndDo

	// Seleciona a rota com menor valor
	if !empty(nRecno)
		GFEXFB_HGOTO(lTabTemp, cTRBSTF, 2, nRecno) //dbGoto(nRecno)
	Endif
Return


/*----------------------------------------------------------------------------
Posiciona na rota com menor prazo de entrega
----------------------------------------------------------------------------*/
Static Function GFEEscTabPE()

	Local nPrzEntMin
	Local nRecno
	Local cContPz      //Dias úteis ou corridos | Anterior
	Local cContPzCor   //Dias úteis ou corridos | Corrente no cursor
	Local cConsPz		 //0=Tabela Prazos 1=Tarifas 2=Nao Calcula
	Local nRetPrzCorr
	AddToLog(CRLF + STR0423 + CRLF + CRLF) //"      # Selecionando tabelas de frete com base no menor prazo de entrega..."


	dbSelectArea(cTRBSTF)
	dbSetOrder(01)
	dbGotop()

	nPrzEntMin := (cTRBSTF)->PRAZO
	nRecno     := (cTRBSTF)->(Recno())
	cContPz    := Posicione("GV6",1,xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->CDFXTV+(cTRBSTF)->NRROTA,"GV6->GV6_CONTPZ")
	AddToLog(STR0418 + (cTRBSTF)->EMIVIN + STR0177 + (cTRBSTF)->TABVIN + STR0178 + (cTRBSTF)->NRNEG + STR0092 + (cTRBSTF)->CDFXTV + STR0069 + (cTRBSTF)->NRROTA + ") -> ") //"        Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
	AddToLog(STR0419 + cValToChar((cTRBSTF)->PRAZO) + CRLF) //"Prazo(h) "
	dbSelectArea(cTRBSTF)
	dbSkip()

	While !Eof()
		cTpPraz    := Posicione("GV6",1,xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->CDFXTV+(cTRBSTF)->NRROTA,"GV6->GV6_TPPRAZ") //1=dias; 2=Horas
		cConsPz    := Posicione("GV6",1,xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->CDFXTV+(cTRBSTF)->NRROTA,"GV6->GV6_CONSPZ")
		cContPzCor := (cTRBSTF)->CONTPZ
		If cConsPz == "0" //Tabela de prazos
			//Tarifas: Contador de prazo:
			//1 - Dias Corridos
			//2 - Dias Uteis
			//Tabela de prazo: Contador de prazo:
			//0 - Dias Uteis
			//1 - Dias Corridos
			//2 - Horas
			//"Converte":
			If (cTRBSTF)->CONTPZ == "0"
				cContPzCor = "2"
			ElseIf	(cTRBSTF)->CONTPZ == "1"
				cContPzCor = "1"
			ElseIf	(cTRBSTF)->CONTPZ == "2"
				cTpPraz = "2"
			EndIf
		EndIf

		If (cTRBSTF)->PRAZO != Nil //No caso de estar configurado para buscar o prazo na tabela de prazos, mas não existir cadastro na mesma
			If (cContPzCor == "1" .AND. cContPz == "1" ) .Or. (cContPzCor == "2" .AND. cContPz == "2" ) .Or. cTpPraz == "2"
				If (cTRBSTF)->PRAZO < nPrzEntMin
					nPrzEntMin := (cTRBSTF)->PRAZO
					cContPz    := cContPzCor
					nRecno     := (cTRBSTF)->(Recno())
				EndIf
			Else
				If cContPzCor == "1" .AND. cContPz == "2"
					nRetPrzCorr := GFEPrzCorr(nPrzEntMin)

					If !Empty(nRetPrzCorr)
						If nRetPrzCorr > (cTRBSTF)->PRAZO
							nPrzEntMin := (cTRBSTF)->PRAZO
							cContPz    := cContPzCor
							nRecno     := (cTRBSTF)->(Recno())
						EndIf
					EndIf

				ElseIf cContPzCor == "2" .AND. cContPz == "1"
					nRetPrzCorr := GFEPrzCorr((cTRBSTF)->PRAZO)

					If !Empty(nRetPrzCorr)
						If nRetPrzCorr < nPrzEntMin
							nPrzEntMin := (cTRBSTF)->PRAZO
							cContPz    := cContPzCor
							nRecno     := (cTRBSTF)->(Recno())
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		AddToLog(STR0418 + (cTRBSTF)->EMIVIN + STR0177 + (cTRBSTF)->TABVIN + STR0178 + (cTRBSTF)->NRNEG + STR0092 + (cTRBSTF)->CDFXTV + STR0069 + (cTRBSTF)->NRROTA + ") -> ") //"        Tarifa (Transp. "###"; Tab. "###"; Neg. "###"; Faixa "###"; Rota "
		AddToLog(STR0419 + cValToChar((cTRBSTF)->PRAZO) + CRLF) //"Prazo(h) "

		dbSelectArea(cTRBSTF)
		dbSkip()
	EndDo

	// Seleciona a rota com menor valor
	dbGoto(nRecno)

Return


/*----------------------------------------------------------------------------
Retorna informações de vinculo da tabela de frete
Dados retornados pela função no array aInfoTab
1-Tabela é de vinculo,
2-Transportador Tabela Base,
3-Nr. Tabela Base,
4-Multip. Tabela Vinculo,
5-Adic. Tabela Vinculo
----------------------------------------------------------------------------*/
Function GFEInfoTab(cCdTrp, cNrTab)

	Local aInfoTab := {.F.,cCdTrp,cNrTab,1,0}
	Local aAreaGVA := GVA->(getArea())

	//Posiciona na tabela de frete a ser utilizada
	dbSelectArea("GVA")
	dbSetOrder(01)
	dbSeek(xFilial("GVA")+cCdTrp+cNrTab)
	If (GVA->GVA_TPTAB == "2") //Tabela de Vinculo
		aInfoTab[1] := .T.
		aInfoTab[2] := GVA->GVA_EMIVIN
		ainfoTab[3] := GVA->GVA_TABVIN
		aInfoTab[4] := GVA->GVA_VLMULT
		aInfoTab[5] := GVA->GVA_VLADIC
	EndIf

	RestArea(aAreaGVA)

Return aInfoTab


/*----------------------------------------------------------------------------
Retorna informações sobre um campo do dicionario que tenha lista de opcoes
iInfoType: 1-Codigo, 2-Descricao
----------------------------------------------------------------------------*/
Function GFEFldInfo(cNmFld,cValue,iInfoType)

	Local cAux

	If iInfoType <> 1 .AND. iInfoType <> 2
		Return ""
	EndIf

	If Empty(cValue)
		cValue := "0"
	Endif

	If val(cValue) == 0
		Return ""
	EndIf


	cAux := StrTokArr(Posicione("SX3",2,cNmFld,"X3_CBOX"),';')[val(cValue)]

Return If(!Empty(cAux),StrTokArr(cAux,"=")[iInfoType],"")


/*----------------------------------------------------------------------------
Retorna o valor para calculo de acordo com o atributo do componente
cAgrup       Número do Agrupador
cNrCalculo   Número da Unidade de Cálculo
cCdClFr      Código da Classificação de Frete
cAtribCalc   Atributo de cálculo da faixa/componente
nQtde        Quantidade de itens
nPesoReal    Peso real dos itens
nValor       Valor total dos itens
nVolume      Volume ocupado pelos itens
nFatorCub    Fator de cubagem para calculo do peso cubado
[nPesoCub]   Peso cubado a ser atualizado pela função
[cUnidMedFx] Unidade de medida da faixa
cTpEntr		 Tipo de atributo faixa/componentes
cNrLocEnt		 Número de local de entrega
----------------------------------------------------------------------------*/
Static Function GFEQtdeComp(cAgrup, cNrCalculo, cCdClFr, cAtribCalc, nQtde, nPesoReal, nValor, nVolume, nFatorCub, nPesCub, cUnidMedFx, nPesoAlter, nQtdMin, cIDVLAG, cTpEntr, cNrLocEnt)
	Local nValCpn  := 0

	Local aAreaTRE    := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(getArea())
	Local aAreaITE    := GFEXFB_9GETAREA(lTabTemp, cTRBITE, 8) //(cTRBITE)->(getArea())
	Local aAreaDOC    := GFEXFB_9GETAREA(lTabTemp, cTRBDOC, 1) //(cTRBDOC)->(getArea())
	Local aAreaAGR    := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU,0) //(cTRBAGRU)->(getArea())
	Local aAreaTCF    := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(getArea())
	Local aAreaGRU    := GFEXFB_9GETAREA(.F., , 4)
	Local nTQtde      := 0
	Local nTPesoReal  := 0
	Local nTValor     := 0
	Local nTVolume    := 0
	Local nTPesCub    := 0
	Local nTPesoAlter := 0
	Local aRetPE      := {}

	Default nPesCub    := 0
	Default cUnidMedFx := ""
	Default nQtdMin    := 0
	Default cIDVLAG    := "1"
	Default cTpEntr    := ""

	If cIDVLAG == "2"

		//Se é por romaneio o que importa é a soma dos itens para o cálculo do componente.
		GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
		GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //(cTRBITE)->( dbSetOrder(01) )
		GFEXFB_2TOP(lTabTemp, cTRBITE, @aTRBITE1, 8) //(cTRBITE)->( dbGoTop() )
		While !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) //(cTRBITE)->(Eof())

			nTQtde      += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDE")
			nTPesoReal  += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOR")
			nTValor     += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VALOR")
			nTVolume    += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"VOLUME")
			nTPesCub    += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"PESOC")
			nTPesoAlter += GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"QTDALT")

			GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //(cTRBITE)->( dbSkip() )
		EndDo

		nQtde      := nTQtde
		nPesoReal  := nTPesoReal
		nValor     := nTValor
		nVolume    := nTVolume
		nPesCub    := nTPesCub
		nPesoAlter := nTPesoAlter

	EndIf

	cAtribCalc := AllTrim(cAtribCalc)

	If cAtribCalc $ "1;5" // 1- Peso Mercadoria, 5-Qtde Volumes

		If cAtribCalc == "1" .And. nPesCub == 0	// Peso da mercadoria

			nPesCub := GFEPesoCub(nFatorCub, cCdClFr, cNrCalculo)

		Else	// Qtde Volumes
			//posiciona e percorre trechos com mesmo Numero Calculo
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalculo}) //dbSeek(cNrCalculo,.T.)

			While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. cNrCalculo == GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC")

				GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
				GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(02)
				GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
															  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
															  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
															  GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) //dbSeek((cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC)

				// percorre todos os documentos de carga do trecho para obter a quantidade de volumes/unitizadores
				While !GFEXFB_3EOF(lTabTemp, cTRBDOC, @aDocCar2, 1) .AND.; //Eof() .AND.;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDTPDC") .And.;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"EMISDC") .And.;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"SERDC")  .And.;
				GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   == GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"NRDC")
					nValCpn += GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"QTUNIT")
					GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
					GFEXFB_8SKIP(lTabTemp, cTRBDOC, 1) //dbSkip()
				EndDo

				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
				GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //dbSkip()

			EndDo
		EndIf

		If cAtribCalc == "1"	// Peso da mercadoria

			// Ponto de entrada que permite a escolha do peso a ser utilizado no cálculo do componente
			If ExistBlock("GFEXFB11")
				aRetPE  := ExecBlock("GFEXFB11",.F.,.F.,{cCdClFr,nPesCub,nPesoReal})
				nValCpn := aRetPE[1]
				AddToLog(aRetPE[2])
			Else
				//determina o peso para calculo
				nValCpn := If(nPesCub > nPesoReal, nPesCub, nPesoReal)
				AddToLog(If(nPesCub > nPesoReal, STR0424 + cValtoChar(nFatorCub) + " KG/M3) ", STR0425)) //" - Cubado ("###" - Real "
			EndIf

			//conversao de unidades
			If !Empty(cUnidMedFx)
				nValCpn := GFEConvUM(GetNewPar("MV_UMPESO","KG"),cUnidMedFx,nValCpn)
				AddToLog(STR0426 + GetNewPar("MV_UMPESO","KG") + STR0427 + cUnidMedFx + STR0428) //", Conversão de "###" (Sistema) para "###" (Faixa) - "
			EndIf

		EndIf

	ElseIf cAtribCalc == "2" //2=Valor Mercad.

		nValCpn := nValor

	ElseIf cAtribCalc == "3" //3=Qtde Itens

		nValCpn := nQtde

	ElseIf cAtribCalc == "10" //10=Quantidade/Peso Alternativo

		nValCpn := nPesoAlter

		If !Empty(cUnidMedFx)
			nValCpn := GFEConvUM(GetNewPar("MV_UMPESO","KG"),cUnidMedFx,nValCpn)
			AddToLog(STR0426 + GetNewPar("MV_UMPESO","KG") + STR0427 + cUnidMedFx + STR0428) //", Conversão de "###" (Sistema) para "###" (Faixa) - "
		EndIf

	ElseIf cAtribCalc == "4" //4=Volume Mercad.

		nValCpn := nVolume

	ElseIf cAtribCalc == "6" //6=Dist. Percorrida

		//pesquisa no agrupamento(romaneio) do grupo
		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
		If GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{cAgrup}) //dbSeek(cAgrup)
			nValCpn := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN")
		EndIf

	ElseIf cAtribCalc == "7" //7=Qtde Entregas

		nValCpn := GFEQtdeEntr(cAgrup,cTpEntr,cNrLocEnt)

	EndIf

	If nQtdMin > nValCpn
		nValCpn := nQtdMin
	EndIf

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7) //RestArea(aAreaTRE)
	GFEXFB_ARESTAREA(lTabTemp,aAreaITE,8) //RestArea(aAreaITE)
	GFEXFB_ARESTAREA(lTabTemp,aAreaDOC,1) //RestArea(aAreaDOC)
	GFEXFB_ARESTAREA(lTabTemp,aAreaAGR,0) //RestArea(aAreaAGR)
	GFEXFB_ARESTAREA(lTabTemp,aAreaTCF,5) //RestArea(aAreaTCF)
	GFEXFB_ARESTAREA(.F.,aAreaGRU,4) //RestArea(aAreaGRU)

Return nValCpn

/*----------------------------------------------------------------------------
Calcula os impostos incidentes no calculo de frete
----------------------------------------------------------------------------*/
Static Function GFECalcImp(cNrCalc, cCdTrp, cNrTab, cNrNeg, aParamComp)

	Local aValores      := {}
	Local nVlFretImp    := 0
	Local nVlFretPISCOF := 0
	Local nBaseImp      := 0
	Local nVLImp        := 0
	Local nBasePISCOF   := 0
	Local cRegTriFil    := ""
	Local cRgTriTrp     := ""
	Local cCidTrp       := ""
	Local cUFTrp        := ""
	Local cUfOrigem     := ""
	Local cUfDestino    := ""
	Local cRgTriRem     := ""
	Local cRgTriDest    := ""
	Local cUsoCarga     := ""
	Local cTpItens      := ""
	Local cTpClass      := ""
	Local cTribIcms     := ""
	Local aRetICMS      := {0," "}
	Local nAliqIss      := 0
	Local aRetPisCof    := {0,0}
	Local nVlPis        := 0
	Local nVlCofins     := 0
	Local lUsaArray     := UsaArrayTab()
	Local cAdicIcms     := "1"	// 1-Adiciona imposto (ICMS) no frete
	Local cAdicIss      := "1"  // 1-Adiciona imposto (ISS) no frete
	Local cRatImp       := "1"	// 1-Rateia imposto entre os componentes
	Local cCompImp      := ""
	Local cTotFre       := "1"
	Local cBasImp       := "1"
	Local cBaPiCo       := "1"
	Local cFreMin       := "1"
	Local nPos          := 0
	Local nFatRed       := 1
	Local cTpTrib
	Local nPisComIcm    := 0
	Local nPisSemIcm    := 0
	Local nVlImpRet 	   := 0
	Local cTmpTrp       := ''
	Local cTipoImposto	:= ""	// 1=ICMS, 2=ISS
	Local cGU3_PCISS

	If !lUsaArray
		AddToLog(STR0429 + cCdTrp + STR0067 + cNrTab + STR0068 + cNrNeg + ")" + CRLF) //"    Usando negociação (Transp. "###"; Tabela "###"; Negoc. "
	EndIf

	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE) //Trechos
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
	If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc}) //dbSeek(cNrCalc,.T.)

		aValores      := GFEVlBasComp(cNrCalc, aParamComp)
		nVlFretImp    := aValores[2] // Valor da soma dos componentes do cálculo que estão marcados como sim para ICMS/ISS na Negociação
		nVlFretPISCOF := aValores[3] // Valor da soma dos componentes do cálculo que estão marcados como sim para PIS/COFINS na Negociação

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(2)
		GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{cNrCalc}) //dbSeek()
		While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == cNrCalc
			nPos := aScan(aParamComp,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") .AND. x[6] == GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC")})
			If nPos > 0  // Componente do cálculo existe no array de parametros
				If aParamComp[nPos,2] == "1" // Considera componente no total do frete
					If aParamComp[nPos,3] == "1" .And. aParamComp[nPos,4] == "2"// Considera componente na base de ICMS/ISS
						nPisComIcm += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
					EndIf

					If aParamComp[nPos,3] == "2" .And. aParamComp[nPos,4] == "2" // Considera componente na base de PIS/COFINS
						nPisSemIcm += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
					EndIf
				EndIf
			EndIf
			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
		EndDo

		AddToLog(STR0430 + AllTrim(STR(nVlFretImp)) + CRLF) //"    Valor Base Imposto "

		//Se a cidade de origem e Destino for diferente o calculo é de ICMS, senão é ISS
		AddToLog(STR0431 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + ;
				 STR0432 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") + ;
				 STR0433 + IF(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") <> GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),"ICMS","ISS") + CRLF + CRLF) //"    Cidade Origem "###"; Cidade Destino "###" -> Imposto "

		if lUsaArray // Indica que serão usados os dados de tabela de frete informados pelo usuário
			if GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") <> GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")
				cAdicIcms := aTabelaFrt[16]	// Adiciona ICMS ao Frete?
			Else
				cAdicIss := aTabelaFrt[15]	// Adiciona ISS ao Frete?
			EndIf

			cRatImp  := aTabelaFrt[17]  // Rateia imposto?
			cCompImp := aTabelaFrt[18]	// Componente para receber o imposto adicionado
			nPos     := aScan(aTabelaFrt[19],{|x| x[1]==cCompImp})

			if nPos > 0
				cTotFre := aTabelaFrt[19,nPos,12]
				cBasImp := aTabelaFrt[19,nPos,13]
				cBaPiCo := aTabelaFrt[19,nPos,14]
				cFreMin := aTabelaFrt[19,nPos,15]
			EndIf
		Else
			cAdicIcms := Posicione("GV9",1,xFilial("GV9")+cCdTrp+cNrTab+cNrNeg,"GV9_ADICMS") // Adiciona ICMS ao Frete?
			cAdicIss  := Posicione("GV9",1,xFilial("GV9")+cCdTrp+cNrTab+cNrNeg,"GV9_ADISS") // Adiciona ISS ao Frete?
			cRatImp   := Posicione("GV9",1,xFilial("GV9")+cCdTrp+cNrTab+cNrNeg,"GV9_RATIMP") // Rateia imposto pelos componentes?
			cCompImp  := Posicione("GV9",1,xFilial("GV9")+cCdTrp+cNrTab+cNrNeg,"GV9_COMIMP")
			cTotFre   := Posicione("GUY",1,xFilial("GUY")+cCdTrp+cNrTab+cNrNeg+cCompImp,"GUY_TOTFRE")
			cBasImp   := Posicione("GUY",1,xFilial("GUY")+cCdTrp+cNrTab+cNrNeg+cCompImp,"GUY_BASIMP")
			cBaPiCo   := Posicione("GUY",1,xFilial("GUY")+cCdTrp+cNrTab+cNrNeg+cCompImp,"GUY_BAPICO")
			cFreMin   := Posicione("GUY",1,xFilial("GUY")+cCdTrp+cNrTab+cNrNeg+cCompImp,"GUY_FREMIN")
		EndIf


		//So pode calcular ICMS se o transportador for pessoa Juridica
		cTmpTrp := If(Empty(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")),cCdTrp,GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"))

		If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") <> GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") .AND. POSICIONE("GU3",1,XFILIAL("GU3")+cTmpTrp,"GU3_TRANSP") == '1' .And. POSICIONE("GU3",1,XFILIAL("GU3")+cTmpTrp,"GU3_AUTON") <> '1'
			cTipoImposto := "1"
		Else
			cTipoImposto := "2"
		EndIf

		// Quando for cálculo de serviço para ocorrência e o tipo de imposto for ISS (Cidade Origem ou Destino)
		// Força o cálculo de ISS
		If lCalcServ .AND. (cServTpImp == "2" .OR. cServTpImp == "3")
			AddToLog("    # Cálculo de serviço para ocorrência com imposto de ISS. Tipo de imposto ISS (Definido no cadastro de tipo de ocorrência): " + cServTpImp + " [1:ICMS ou ISS, conforme cidade origem x destino, 2: Cidade origem, 3: Cidade destino]" + CRLF + CRLF)
			cTipoImposto := "2"
		EndIf

		/*******************************/
		/************  ICMS  ***********/
		/*******************************/
		If cTipoImposto == "1"
			AddToLog(STR0434 + CRLF + CRLF) //"    # Calculando ICMS..."

			GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)  //Documento de Carga
			GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(02)
			if GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC"), GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) //dbseek((cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC,.T.)
				GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)  //Itens do Documento de Carga
				GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //dbSetOrder(01)
				if GFEXFB_CSEEK(lTabTemp, cTRBITE, @aTRBITE1, 8,{	GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDTPDC"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"EMISDC")  , ;
																  GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"SERDC")   , ;
																  GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"NRDC")})

					cUsoCarga := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"USO")
					cTpItens  := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"TPITEM")
					cTpClass  := GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDCLFR")
					cTribICMS := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ICMSDC")

					AddToLog(Space(6) + STR0435 + CRLF) //"Obtendo alíquota e tributação..."
					AddToLog(Space(8) + STR0436 + cTmpTrp  + CRLF +; // Transportador :
					Space(8) + STR0437 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDREM")  + CRLF +; // Remetente     :
					Space(8) + STR0438 + GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDDEST") + CRLF +; // Destinatario  :
					Space(8) + STR0439 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF +; // Cidade Origem :
					Space(8) + STR0440 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") + CRLF +; // Cidade Destino:
					Space(8) + STR0443 + GFEFldInfo("GW1_USO",cUsoCarga,2) + CRLF +; // Uso da Carga  :
					Space(8) + STR0444 + cTpItens          + CRLF +; // Tipo de Item  :
					Space(8) + STR0557 + cTpClass          + CRLF +; // Class. Frete  : //"Class. Frete  : "
					Space(8) + STR0445 + GFEFldInfo("GW1_ICMSDC",cTribIcms,2) + CRLF)   // ICMS na Merc. :

					//aRetICMS := GFEFnIcms(cRegTriFil, cRgTriTrp, cUFTrp, cUFOrigem, cUFDestino, cRgTriRem, cRgTriDest, cUsoCarga, cTpItens, cTpClass, cTribIcms)
					
					GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt)
					GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0)
					GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0)
					GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"NRAGRU")})

					aRetICMS := GFEFnIcms(cTmpTrp, ; // Código do transportador
					GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDREM"), ; // Código do remetente
					GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDDEST"),; // Código do destinatario
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),; // Número da cidade de origem
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),; // Número da cidade de destino
					cUsoCarga,; // Forma de utilização da mercadoria
					cTpItens, ; // Tipo de item
					cTpClass, ; // Classificação de frete
					cTribIcms, ; // Mercadoria é tributada de ICMS?
					GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPOP"),; //Posicione(cTRBAGRU,1,GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCarg, 1,"NRAGRU"),"CDTPOP"),; //Tipo de Operação do Agrupador do Documento de Carga
					xFilial("GWF")) // Filial do cálculo - Usado no parâmetro MV_GFECRIC para as exceções das filiais que não tem direito a crédito

					AddToLog(Space(8) + STR0446 + cValToChar(aRetICMs[1]) + CRLF +; // Aliquota      :
					Space(8) + STR0447 + AllTrim(GFEFldInfo("GUT_TREC", aRetICMS[2], 2)) + CRLF +; // Tributação    :
					Space(8) + STR0441 + cValToChar(aRetIcms[3]) + CRLF +; // % Redução Base:
					Space(8) + STR0442 + cValToChar(aRetIcms[4]) + CRLF)   // % Crédito ICMS:

					nBaseImp := nVlFretImp

					If aRetICMS[2] $ "13567" // Tipo tributacao: 1-Normal, 3-Subst. Tributaria, 5 - Reduzido, 6 - Outros, 7 - Presumido
						If cAdicIcms == "1"  // 1-Adiciona ICMS ao Frete

							AddToLog(STR0448 + CRLF) //"      Adicionando ICMS ao frete"

							If aRetICMS[2] == "5"
								AddToLog(Space(8) + STR0558 + cValToChar(aRetICMS[3]) + STR0559 + CRLF) //"Com redução da base em "###" %"

								nFatRed := 1 - aRetICMS[3]/100
							EndIf

							nBaseImp   := nVlFretImp / (1-((aRetICMs[1]/100) * nFatRed))
							nPisComIcm := nPisComIcm / (1-((aRetICMs[1]/100) * nFatRed))
							AddToLog(STR0449 + cValToChar(nBaseImp) + CRLF) //"      Nova base de cálculo "

							// Tratar truncamento/arredondamento do valor do imposto
							nBaseImp := GFETratDec(nBaseImp,6)
							nPisComIcm := GFETratDec(nPisComIcm,6)

							nVLImp := nBaseImp - nVlFretImp
							AddToLog(STR0450 + cValToChar(nVlImp) + CRLF)  //"      Valor do Imposto "

							// Como o imposto foi adicionado ao frete, também deve ser adicionado a base de calculo do PIS/COFINS
							nVlFretPISCOF := 0
							nVlFretPISCOF += nBaseImp - nPisComIcm

							// Tratar truncamento/arredondamento do valor do imposto
							nVlImp := GFETratDec(nVlImp,6)

							/*Chamado: TIFRU8. Ao ratear o valor de ICMS ou jogar em um componente específico,
							verificar se o cálculo tem valor de ICMS retido maior que zero E
							o valor do ICMS retido é diferente do valor do ICMS.
							Nesta situação, o valor a ser rateado/gravado em componente a parte, não será
							mais o total do ICMS e sim, o valor do ICMS descontando o valor do ICMS retido.*/

							//Copia o valor do imposto para outra variável
							nVlImpST := nVlImp
							nVlImpRet := nVlImp * (1 - (aRetIcms[4] / 100))
							
							If SuperGetMv("MV_DIMRET", .F., "2") == "2"
							
								If nVlImpRet > 0 .And. nVlImpRet != nVlImp
									nVlImpST := nVlImp - nVlImpRet
									AddToLog("	Descontando valor do ICMS Retido do ICMS. " + cValToChar(nVlImp) + " (Valor Imposto) - " + cValToChar(nVlImpRet) + " (Valor do Imposto Retido)" + CRLF )
									AddToLog("	Novo valor de ICMS do frete: " + cValToChar(nVlImpST) + "." + CRLF)
									nVlImpST := GFETratDec(nVlImpST,6)
								EndIf
							EndIf

							/*-------------------------------------------*/

							If cRatImp == "1"
								//Ratear o imposto entre os componentes
								AddToLog(CRLF + STR0451 + cValToChar(nVlImpST) + STR0452 + CRLF) //"      # Rateando valor do imposto ("###") entre os componentes..."
								GFERatImp(cNrCalc, aParamComp, nVlFretImp, nVlImpST)
							Else
								/*Verifica em que componente deve gravar o valor do imposto, se encontrar soma imposto ao valor do componente*/
								GFEGrvComImp(cNrCalc, cCompImp, nVlImpST, cTotFre, cBasImp, cBaPiCo, cFreMin,"2",0)
							EndIf
						Else

							If aRetICMS[2] == "5"
								AddToLog(Space(8) + STR0558 + cValToChar(aRetICMS[3]) + STR0559 + CRLF) //"Com redução da base em "###" %"
								nFatRed  := 1 - aRetICMS[3]/100
								nBaseImp := nBaseImp * nFatRed
							EndIf

							//2-apenas calcula o imposto de acordo com a Aliquota
							nVLImp := nBaseImp * (aRetICMs[1]/100)
							AddToLog(STR0453 + AllTrim(STR(nVlImp)) + CRLF) //"      Destacando ICMS do frete "

							// Tratar truncamento/arredondamento do valor do imposto
							nVlImp := GFETratDec(nVlImp,6)
						EndIf
					Else
						AddToLog(Space(6) + STR0560 + AllTrim(GFEFldInfo("GUT_TREC",aRetIcms[2],2)) + STR0561 + CRLF) //"Tipo de tributação "###" não gera valor de imposto."
					EndIf

					GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLICMS",nVLImp)
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ICMRET",if(aRetICMS[2] == "7" /*Presumido*/, nVlImp * (1 - (aRetIcms[4] / 100)), 0))
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"PCICMS",aRetIcms[1])
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"BASICM",nBaseImp)
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"TPTRIB",aRetIcms[2])
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"PCREIC",aRetIcms[3])
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ADICIS",cAdicIcms)
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock()

					if aRetIcms[2] == "7"
						AddToLog(CRLF + Space(6) + STR0562 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ICMRET")) + CRLF) //"Valor do ICMS retido: "
					EndIf

				EndIf
			EndIf
		ElseIf POSICIONE("GU3",1,XFILIAL("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),"GU3_AUTON") <> '1'

			AddToLog(STR0454 + CRLF + CRLF) //"    # Calculando ISS..."

			/*******************************/
			/************  ISS   ***********/
			/*******************************/

			/* --- Definição da Alíquota de ISS ---
			- Verifica se no
			*/
			cGU3_PCISS := POSICIONE("GU3", 1, xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"), "GU3_PCISS")

			If !ChkFile("GXM") .Or. Type("cTpOcor") == "U"
				If (cServTpImp != "2" .AND. cServTpImp != "3") .OR. !Empty(cGU3_PCISS)
					If Empty(cGU3_PCISS)
						nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
						AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
					Else
						nAliqISS := cGU3_PCISS
						AddToLog("      # Alíquota de ISS com base no cadastro do transportador: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP") + CRLF)
					EndIf
				Else
					// Cálculo de serviço para ocorrência, com tipo de imposto ISS (Cidade Origem ou Destino)
					If cServTpImp == "2"
						// ISS: Cidade Origem
						nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
						AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
					ElseIf cServTpImp == "3"
						// ISS: Cidade Destino
						nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
						AddToLog("      # Alíquota de ISS com base na cidade de destino: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") + CRLF)
					EndIf
				EndIf
			Else
				dbSelectArea("GXM")
				dbSetOrder(01)
				If (cServTpImp != "2" .AND. cServTpImp != "3") .OR. !Empty(cGU3_PCISS)
					If dbSeek(xFilial("GXM")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM")+cTpOcor)
						nAliqISS := GXM->GXM_PCISS
						AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
						AddToLog("      # Percentual de ISS por tipo de ocorrência encontrado! Sobrepondo percentual anterior " + CRLF)
						AddToLog("      # Percentual antigo: " + cValToChar(Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")) + ". Novo percentual: " + cValToChar(GXM->GXM_PCISS) + ". " + CRLF)	
					ElseIf Empty(cGU3_PCISS)
						nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
						AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
					Else
						nAliqISS := cGU3_PCISS
						AddToLog("      # Alíquota de ISS com base no cadastro do transportador: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP") + CRLF)
					EndIf
				Else
					//Cálculo de serviço para ocorrência, com tipo de imposto ISS (Cidade Origem ou Destino)
					//Chamado TROMFP

					If cServTpImp == "2"
						If dbSeek(xFilial("GXM")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM")+cTpOcor)
							nAliqISS := GXM->GXM_PCISS
							AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
							AddToLog("      # Percentual de ISS por tipo de ocorrência encontrado! Sobrepondo percentual anterior " + CRLF)
							AddToLog("      # Percentual antigo: " + cValToChar(Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")) + ". Novo percentual: " + cValToChar(GXM->GXM_PCISS) + ". " + CRLF)
						Else
							// ISS: Cidade Origem
							nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
							AddToLog("      # Alíquota de ISS com base na cidade de origem: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)	
						EndIf
					ElseIf cServTpImp == "3"
						If dbSeek(xFilial("GXM")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")+cTpOcor)
							nAliqISS := GXM->GXM_PCISS
							AddToLog("      # Alíquota de ISS com base na cidade de destino: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + CRLF)
							AddToLog("      # Percentual de ISS por tipo de ocorrência encontrado! Sobrepondo percentual anterior " + CRLF)
							AddToLog("      # Percentual antigo: " + cValToChar(Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),"GU7_PCISS")) + ". Novo percentual: " + cValToChar(GXM->GXM_PCISS) + ". " + CRLF)
						Else
							// ISS: Cidade Destino
							nAliqISS := Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),"GU7_PCISS")	 // Busca a aliquota no cadastro de cidades
							AddToLog("      # Alíquota de ISS com base na cidade de destino: " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") + CRLF)
						EndIf
					EndIf

				EndIf
			EndIf

			nBaseImp := nVlFretImp
			AddToLog(STR0455 + cValToChar(nAliqISS) + CRLF)

			dbSelectArea("GU3")
			GU3->( dbSetOrder(1) )
			GU3->( dbSeek(xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")) )
			
			If lSimulacao .and. Empty(GU3->GU3_CONISS)
				GU3->( dbSeek(xFilial("GU3") + cCdTrp))
			Endif
			
			If GU3->GU3_CONISS == "1"

				If cAdicIss == "1" //1-Adiciona ISS ao Frete

					AddToLog(STR0456 + CRLF) //"      Adicionando ISS ao frete"

					nBaseImp := nVlFretImp / (1-(nAliqISS/100))
					nPisComIcm := nPisComIcm / (1-(nAliqISS/100))
					AddToLog(STR0449 + cValToChar(nBaseImp) + CRLF) //"      Nova base de cálculo "

					// Tratar truncamento/arredondamento da base do imposto
					nBaseImp := GFETratDec(nBaseImp,6)
					nPisComIcm := GFETratDec(nPisComIcm,6)

					nVLImp  := nBaseImp - nVlFretImp
					AddToLog(STR0450 + cValToChar(nVlImp) + CRLF)  //"      Valor do Imposto "

					// Tratar truncamento/arredondamento do valor do imposto
					nVlImp := GFETratDec(nVlImp,6)

					// Como o imposto foi adicionado ao frete, também deve ser adicionado a base de calculo do PIS/COFINS
					nVlFretPISCOF := 0
					nVlFretPISCOF += nBaseImp - nPisComIcm

					If cRatImp == "1"
						// Ratear o imposto entre os componentes
						AddToLog(CRLF + STR0451 + cValToChar(nVlImp) + STR0452 + CRLF)					 //"      # Rateando valor do imposto ("###") entre os componentes..."
						GFERatImp(cNrCalc, aParamComp, nVlFretImp, nVLImp)
					Else
						// Gravar o valor do imposto em um componente da tabela
						GFEGrvComImp(cNrCalc, /*GV9->GV9_COMIMP*/ cCompImp, nVlImp, cTotFre, cBasImp, cBaPiCo, cFreMin,"2",0)
					EndIf
				Else
					//2-apenas calcula o imposto de acordo com a Aliquota
					nVLImp := nVlFretImp * (nAliqISS/100)
					AddToLog(STR0457 + AllTrim(STR(nVlImp)) + CRLF)	   //"      Destacando ISS do frete "

					// Tratar truncamento/arredondamento do valor do imposto
					nVlImp := GFETratDec(nVlImp,6)
				EndIf

				If nVLImp > 0
					If GU3->GU3_APUISS == "1"
						cTpTrib := "1"
					ElseIf Gu3->GU3_APUISS == "2"
						cTpTrib := "3"
					EndIf
				Else
					cTpTrib := "2"
				EndIf

			Else

				cTpTrib  := "2"
				nVLImp   := 0
				nAliqISS := 0

			EndIf

			GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLISS",nVLImp)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"BASISS",nBaseImp)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"PCISS",nAliqISS)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"TPTRIB",cTpTrib) //IF(nAliqISS > 0,"1","2") // 1-Tributado, 2-Nao Tributado
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ADICIS",cAdicIss)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)



		ElseIf Posicione("GU3", 1, xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"), "GU3_AUTON") == '1'

			GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC, .F.)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"TPTRIB","6")
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //(cTRBUNC)->( MsUnLock() )


		EndIf

		/**************************/
		/********PIS/COFINS********/
		/**************************/

		If Posicione("GU3", 1, xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"), "GU3_AUTON") <> "1"

			AddToLog(CRLF + STR0458 + CRLF + CRLF) //" # Calculando PIS/COFINS..."

			nBasePISCOF := nVlFretPISCOF

			If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLISS") > 0//(cTRBTRE)->ORIGEM == (cTRBTRE)->DESTIN //VERIFICA SE E ISS
				If SuperGetMV('MV_ISSBAPI',,'2') $ "2N" // RETORNA O VALOR SE CALCULA PIS COM BASE NO ISS
					AddToLog("      Subtraindo ISS (" + cValToChar(nVlImp) + ") da base de cálculo de PIS/COFINS." + CRLF) //"      Somando ISS ("###") na base de PIS ("

					nBasePISCOF -= nVlImp

					If nBasePISCOF < 0
						nBasePISCOF := 0
					EndIf

					// Tratar truncamento/arredondamento da base do imposto
					nBasePISCOF := GFETratDec(nBasePISCOF,6)
				EndIf
			EndIf
			If GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLICMS") > 0 //VERIFICA SE E ICMS
				If SuperGetMV('MV_ICMBAPI',,'2') $ "2N" // RETORNA O VALOR SE CALCULA PIS COM BASE NO ICMS
					AddToLog("      Subtraindo ICMS (" + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ICMRET")) + ") da base de cálculo de PIS/COFINS." + CRLF) //"      Somando ICMS ("###") na base de PIS ("

					nBasePISCOF -= GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"ICMRET")

					If nBasePISCOF < 0
						nBasePISCOF := 0
					EndIf

					// Tratar truncamento/arredondamento da base do imposto
					nBasePISCOF := GFETratDec(nBasePISCOF,6)
				EndIf
			EndIf
			//Chama a função, para retornar o percentual do PIS\COFINS de acordo com os itens dos documentos de carga {[1] PIS, [2] COFINS}
			aRetPisCof := GFEPISCOF(cNrCalc)

			AddToLog(STR0459 + ":" + AllTrim(STR(aRetPisCof)) + " X " + AllTrim(STR(nBasePISCOF)) + " = " + AllTrim(STR(aRetPisCof * nBasePISCOF)) + CRLF) //" Valor Base PIS/COFINS "

			nPcPis := SuperGetMV('MV_PCPIS',,'1') // BUSCA VALOR DO PERCENTUAL DE PIS
			nVlPIS := GFETratDec((aRetPisCof * nBasePISCOF) * (nPCPIS/100),0,.T.)

			AddToLog(CRLF)
			AddToLog(STR0463 + cValToChar(nPcPis) + CRLF) //"      Alíquota PIS "
			AddToLog(STR0465 + cValToChar(nPcPis) + "/100) X " + cValToChar(aRetPisCof * nBasePISCOF) + " = " + cValToChar(nVlPis) + CRLF) //"      Valor de PIS -> ("

			// Tratar truncamento/arredondamento do valor do imposto
			nVlPis := GFETratDec(nVlPis,6,.T.)

			AddToLog(CRLF)

			nPcCofins := SuperGetMV('MV_PCCOFI',,'1')
			nVlCofins := (aRetPisCof * nBasePISCOF) * (nPCCofins/100)

			AddToLog(STR0466 + cValToChar(nPcCofins) + CRLF) //"      Alíquota Cofins "
			AddToLog(STR0467 + cValToChar(nPcCofins) + "/100) X " + cValToChar(aRetPisCof * nBasePISCOF) + " = " + AllTrim(STR(nVlCofins)) + CRLF) //"      Valor de Cofins -> ("

			// Tratar truncamento/arredondamento do valor do imposto
			nVlCofins := GFETratDec(nVlCofins,6,.T.)

			GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC, .F.)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLCOFI",nVlCofins)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VLPIS",nVLPIS)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"BAPICO",aRetPisCof * nBasePISCOF)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
		EndIf
	EndIf // Existe trecho da unidade de calculo

Return // fim GFECalcImp

/*----------------------------------------------------------------------------
Grava o imposto no componente informado
----------------------------------------------------------------------------*/
Static Function GFEGrvComImp(cNrCalc, cCdComImp, nVlImposto, cTotFre, cBasImp, cBaPiCo, cFreMin, cIdMin, nVlFrMi)

	AddToLog("      Gravando o valor " + cValToChar(nVlImposto) + " como componente..." + CRLF)

	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
	GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(02)
	If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{cNrCalc, cCdComImp}) //dbSeek(cNrCalc+cCdComImp)
		GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
		GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + nVLImposto)
		GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
		AddToLog(STR0470 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + STR0471 + AllTrim(STR(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR"))) + CRLF) //"      Componente Imposto encontrado: "###"; Valor: "
	Else
		//senao encontrou um componente entao cria um novo com o valor informado na negociação
		if lTabTemp
			RecLock(cTRBCCF,.T.)
			(cTRBCCF)->NRCALC := cNrCalc
			(cTRBCCF)->CDCOMP := cCdComImp
			(cTRBCCF)->CATVAL := Posicione("GV2",1,xFilial("GV2")+cCdComImp,"GV2_CATVAL")
			(cTRBCCF)->VALOR  := nVLImposto
			(cTRBCCF)->VLFRMI := nVlFrMi
			(cTRBCCF)->QTDE   := 0
			(cTRBCCF)->TOTFRE := cTotFre
			(cTRBCCF)->BASIMP := cBasImp
			(cTRBCCF)->BAPICO := cBaPiCo
			(cTRBCCF)->FREMIN := cFreMin
			(cTRBCCF)->IDMIN  := cIdMin //"2"
			MsUnLock(cTRBCCF)
		Else
			aAdd(aTRBCCF1,{	cNrCalc,;
							Space(04),;
							Space(10),;
							Space(04),;
							cCdComImp,;
							Posicione("GV2",1,xFilial("GV2")+cCdComImp,"GV2_CATVAL"),;
							0,;
							nVLImposto,;
							cTotFre,;
							cBasImp,;
							cBaPiCo,;
							cFreMin,;
							cIdMin,;
							nVlFrMi,;
							"0",;
							Space(6)})
		EndIf
		AddToLog("      Novo componente: " + cCdComImp + STR0471 + AllTrim(STR(nVLImposto)) + CRLF)
	EndIf

Return


/*----------------------------------------------------------------------------
Atribui o grupo aos itens e trechos do documento de carga informado
----------------------------------------------------------------------------*/
Static Function GFEAtribGrp(cEmisDc, cSerieDC, cNrDC, cCdTpDC, cNumGrup)

	AddToLog(STR0475 + STR0476 + CRLF) //"    # Atribuir grupo de entregas aos trechos e itens do documento de carga: "

	//Alimenta campo interno "NRGRUP" (trechos)
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,02,7) //dbSetOrder(02)
	GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE2, 7,{cCdTpDC, cEmisDC, cSerieDC, cNrDC}) //dbSeek(cCdTpDC+cEmisDC+cSerieDC+cNrDC,.T.)
	While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE2, 7) .And. ;
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"CDTPDC") + ;
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"EMISDC") + ;
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SERDC")  + ;
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRDC") == cCdTpDC+cEmisDC+cSerieDC+cNrDC
		AddToLog(STR0477 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"SEQ") + STR0478 + cNumGrup + CRLF) //"      Trecho "###" -> Grupo "
		GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
		GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"NRGRUP",cNumGrup)
		GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)
		GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(dbSkip())
	EndDo

	//Alimenta campo interno "NRGRUP" (itens)
	GFEXFB_1AREA(lTabTemp,cTRBITE, @aTRBITE1) //dbSelectArea(cTRBITE)
	GFEXFB_BORDER(lTabTemp,cTRBITE,01,8) //dbSetOrder(01)
	GFEXFB_CSEEK(lTabTemp, cTRBITE, @aTRBITE1, 8,{cCdTpDC, cEmisDC, cSerieDC, cNrDC})
	While  !GFEXFB_3EOF(lTabTemp, cTRBITE, @aTRBITE1, 8) .And. ;
			GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"CDTPDC") + ;
			GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"EMISDC") + ;
			GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"SERDC") + ;
			GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRDC") == cCdTpDC+cEmisDC+cSerieDC+cNrDC
		
		AddToLog(STR0479 + GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"ITEM") + STR0480 + cNumGrup + CRLF) //"      Item "###" -> Grupo: "
		
		GFEXFB_DRECLOCK(lTabTemp,cTRBITE,.F.) //RecLock(cTRBITE,.F.)
		GFEXFB_5CMP(lTabTemp, cTRBITE, @aTRBITE1, 8,"NRGRUP",cNumGrup)
		GFEXFB_EMSUNLOCK(lTabTemp,cTRBITE) //MsUnLock(cTRBITE)
		GFEXFB_8SKIP(lTabTemp, cTRBITE, 8) //(cTRBITE)->(dbSkip())
	EndDo

Return


/*----------------------------------------------------------------------------
Rateia o valor recebido entre os cálculos do romaneio, proporcional ao valor de frete
de cada calculo.
cNrAgrup	Número do agrupador de frete (romaneio)
nVlFrtRat	Valor de frete a ratear entre os cálculos do agrupador
aVlFrtCalc	Array contendo os valores de frete para cada cálculo do agrupador
[1] - Número da unidade de cálculo
[2] - Valor de frete considerando frete mínimo
[3] - Valor de frete desconsiderando frete mínimo
[4] - Valor do frete mínimo
----------------------------------------------------------------------------*/
Static Function GFERatVlFr(cNrAgrup,nVlFrtRat,aVlFrtCalc)

	Local nFrtComMinTot := 0
	Local nPos      := 0
	Local nValor    := 0
	Local nTotRat   := 0
	Local nRecNo    := 0
	Local nMaior    := 0
	Local nVlFrMin  := 0
	Local nQtComMin := 0
	Local cTxtAux   := 0

	AddToLog(STR0481 + cValToChar(nVlFrtRat) + STR0482 + cNrAgrup + CRLF) //"    Rateando valor do frete mínimo ("###") entre os cálculos do agrupador "

	// Obtem o valor total de frete do romaneio
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgrup}) //dbSeek(cNrAgrup)
	while !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == cNrAgrup

		// para cada calculo do romaneio, verifica se tem valor de frete
		nPos := aScan(aVlFrtCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
		If nPos > 0
			nFrtComMinTot += aVlFrtCalc[nPos,2]
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
	EndDo

	AddToLog(STR0483 + cValToChar(nFrtComMinTot) + CRLF) //"    Valor total do agrupador: "

	// Efetua o rateio do valor de frete recebido entre os cálculos do romaneio
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgrup}) //dbSeek(cNrAgrup)
	while !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == cNrAgrup

		nPos := aScan(aVlFrtCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
		If nPos > 0

			// Calcula a parcela do valor de frete correspondente ao valor do cálculo de frete
			nValor := nVlFrtRat * (aVlFrtCalc[nPos,2] / nFrtComMinTot)
			AddToLog(STR0484 + GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC") + ": " + cValToChar(nValor) + ; //"    Valor da parcela para o cálculo "
			" => " + cValtoChar(nVlFrtRat) + " * (" + cValTochar(aVlFrtCalc[nPos,2]) + "/" + cValtoChar(nFrtComMinTot) + ")" + CRLF)

			// Identifica em qual cálculo foi gravada a maior parcela do rateio
			If nMaior < nValor
				nMaior := nValor
				nRecNo := GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(RecNo())
			EndIf
			nTotRat += nValor

			// Totaliza o frete normal dos componentes que receberam o frete minimo
			nVlFrMin  := 0
			nQtComMin := 0
			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
			If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
				While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
					If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"IDMIN") == "1"	// Indica que o componente recebeu o valor minimo
						nVlFrMin += (GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") - GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI"))
						nQtComMin++
					EndIf
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
				EndDo
			EndIf

			// Atualiza a parcela do rateio nos componentes usados para receber o frete mínimo
			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
			GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
			While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
				If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"IDMIN") == "1"	// Indica que o componente recebeu o valor minimo

					AddToLog(STR0485 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF) //"    Atualizando valor de frete mínimo no componente: "
					AddToLog(STR0486 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) + CRLF) //"    Valor atual: "
					GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLocK(cTRBCCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") - GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI"))	// Desconta o valor de frete minimo adicionado anteriormente
					If nVlFrMin > 0
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI",(nValor * (GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") / nVlFrMin)))
						AddToLog(STR0487 + CRLF) //"    Rateio proporcional ao valor do componente..."
						cTxtAux := " -> " + cValToChar(nValor) + " * ( " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")) + " / " + cValToChar(nVlFrMin) + " )"
					Else
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI",nValor	/ nQtComMin)
						AddToLog(STR0488 + CRLF) //"    Rateio proporcional a quantidade de componentes..."
						cTxtAux := " -> " + cValToChar(nValor) + " / " + cValToChar(nQtComMin)
					EndIf
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) // Adiciona o novo valor de frete mínimo
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
					AddToLog(STR0489 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) + cTxtAux + CRLF) //"    Novo valor: "

				EndIf
				GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
			EndDo
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
	EndDo

	If (nTotRat != nVlFrtRat)

		AddToLog(STR0490 + CRLF) //"    Ajustando diferença em função do rateio..."

		// Se houver diferença entre a soma das parcelas de rateio e o valor a ratear, joga esta diferença
		// no 1o componente do cálculo que recebeu a maior parcela
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
		GFEXFB_HGOTO(lTabTemp, cTRBUNC, 6, nRecNo) //dbGoTo(nRecNo)

		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
		If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
			While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
				If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"IDMIN") == "1"	// Indica que o componente recebeu o valor minimo
					AddToLog(STR0491 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF) //"    Atualizando diferença no componente marcado para frete mínimo: "
					GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLocK(cTRBCCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI") + (nTotRat - nVlFrtRat)) 
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
					AddToLog(STR0492 + cValToChar(nTotRat - nVlFrtRat) + CRLF)				 //"    Valor somado: "
					Exit
				EndIf
				GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
			EndDo
		EndIf
	EndIf

Return

/*----------------------------------------------------------------------------
Rateia o valor recebido entre os cálculos do romaneio, proporcional ao valor de frete
de cada calculo.
cNrAgrup	Número do agrupador de frete (romaneio)
nVlFrtRat	Valor de frete a ratear entre os cálculos do agrupador
aVlFrtCalc	Array contendo os valores de frete para cada cálculo do agrupador
[1] - Número da unidade de cálculo
[2] - Valor de frete considerando frete mínimo
[3] - Valor de frete desconsiderando frete mínimo
[4] - Valor do frete mínimo
----------------------------------------------------------------------------*/
/***********************************************/
/***** RATEIO DO FRETE MINIMO POR ROMANEIO *****/
/***********************************************/

Static Function GFERaVlFr(cNrAgrup,nVlFrtRat,aVlFrtCalc,aParamComp,aTotCalc,aTotTre,nVlFrtMn)

	Local nFrtComMinTot := 0
	Local nPos      := 0
	Local nValor    := 0
	Local nTotRat   := 0
	Local nRecNo    := 0
	Local nMaior    := 0
	Local nVlFrMin  := 0
	Local nQtComMin := 0
	Local cTxtAux   := 0
	Local cCompImp  := ""
	local nVlComp   := 0
	local cDifMin   := ""
	local nPerc     := 0
	local nVlRatea  := 0
	local nCount    := 0
	local nValorTT  := 0
	local lFindComp := .F.   							//Indica se encontrou o componente para gravar a diferença do frete mínimo
	Local cCriRat   := GetNewPar("MV_CRIRAT2", "1") 	//"1=Valor do Frete","2=Peso Carga","3=Valor Carga","4=Quantidade Itens","5=Volume Carga"
	/* 1=Diferença          - Utiliza o valor da subtação entre o valor calculado do valor do frete mínimo para realizar o rateio
	2=Total Frete Mínimo - Quando a rotina assume o valor do frete mínimo, rateia o valor total do frete mínimo ignorando o frete já calculado. */
	Local cCriRat3  := GetNewPar("MV_CRIRAT3", "1")
	Local nX

	AddToLog(CRLF+"    Critério de Rateio do Frete Mínimo Por Romaneio -> " )
	Do Case
		Case cCriRat == "1"; AddToLog("1=Valor do Frete"   + CRLF)
		Case cCriRat == "2"; AddToLog("2=Peso Carga"       + CRLF)
		Case cCriRat == "3"; AddToLog("3=Valor Carga"      + CRLF)
		Case cCriRat == "4"; AddToLog("4=Quantidade Itens" + CRLF)
		Case cCriRat == "5"; AddToLog("5=Volume Carga"     + CRLF)
	EndCase
	AddToLog(CRLF+"    Critério do valor que será Rateado -> " )
	if cCriRat3 == "1"
		AddToLog("1=Diferença"   + CRLF)
		AddToLog("                                          Subtrai o valor da soma dos componente que fazem parte "   + CRLF)
		AddToLog("                                          do Frete Mínimo do valor do frete mínimo assumindo da negociação "   + CRLF)
		AddToLog("    Rateando valor do frete mínimo (" + cValToChar(nVlFrtRat) + ") entre os cálculos do agrupador " + cNrAgrup + CRLF)
		nVlRatea := nVlFrtRat
	else
		AddToLog("1=Valor do Frete"   + CRLF)
		AddToLog("                                          Utiliza o valor do Frete Mínimo assumindo da negociação "   + CRLF)
		AddToLog("    Rateando valor do frete mínimo (" + cValToChar(nVlFrtMn) +") Agrupador:"+ cNrAgrup + CRLF)
		nVlRatea := nVlFrtMn
	EndIF

	// Obtem o valor total de frete do romaneio
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgrup}) //dbSeek(cNrAgrup)
	while !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == cNrAgrup

		// para cada calculo do romaneio, verifica se tem valor de frete
		nPos := aScan(aVlFrtCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
		If nPos > 0
			nCount++
			nFrtComMinTot += aVlFrtCalc[nPos,5]
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
	EndDo

	AddToLog(STR0483 + cValToChar(nFrtComMinTot) + CRLF) //"    Valor total do agrupador: "

	// Efetua o rateio do valor de frete recebido entre os cálculos do romaneio
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(2)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgrup}) //dbSeek(cNrAgrup)
	while !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == cNrAgrup

		nPos := aScan(aVlFrtCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
		If nPos > 0

			lFindComp := .F.

			// Calcula a parcela do valor de frete correspondente ao valor do cálculo de frete
			nPosCalc := aScan(aTotCalc,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
			nPosTre  := aScan(aTotTre ,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE")})

			Do Case
				Case cCriRat == "1" // Valor do frete
				nPerc := aVlFrtCalc[nPos,5] / nFrtComMinTot
				AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aVlFrtCalc[nPos,5]) + ' / ' + cValToChar(nFrtComMinTot)+' = '+ cValToChar(nPerc) + CRLF)

				Case cCriRat == "2"	// Peso
				if aTotTre[nPosTre,4] > aTotTre[nPosTre,5]				// Verifica se peso real é maior que o cubado. Usa o que for maior
					nPerc := aTotCalc[nPosCalc,4] / aTotTre[nPosTre,4]
					AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aTotCalc[nPosCalc,4]) + ' / ' + cValToChar(aTotTre[nPosTre,4])+' = '+ cValToChar(nPerc) + CRLF)
				Else
					nPerc := aTotCalc[nPosCalc,5] / aTotTre[nPosTre,5]
					AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aTotCalc[nPosCalc,5]) + ' / ' + cValToChar(aTotTre[nPosTre,5])+' = '+ cValToChar(nPerc) + CRLF)
				EndIf

				Case cCriRat == "3" // Valor Carga
				nPerc := aTotCalc[nPosCalc,3] / aTotTre[nPosTre,3]
				AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aTotCalc[nPosCalc,3]) + ' / ' + cValToChar(aTotTre[nPosTre,3])+' = '+ cValToChar(nPerc) + CRLF)

				Case cCriRat == "4" // Quantidade
				nPerc := aTotCalc[nPosCalc,2] / aTotTre[nPosTre,2]
				AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aTotCalc[nPosCalc,2]) + ' / ' + cValToChar(aTotTre[nPosTre,2])+' = '+ cValToChar(nPerc) + CRLF)

				Case cCriRat == "5" // Volume Carga
				nPerc := aTotCalc[nPosCalc,6] / aTotTre[nPosTre,6]
				AddToLog(CRLF+"    Fator de rateio-> " + cValToChar(aTotCalc[nPosCalc,6]) + ' / ' + cValToChar(aTotTre[nPosTre,6])+' = '+ cValToChar(nPerc) + CRLF)
			EndCase

			nValor := ROUND(nVlRatea * nPerc,2)

			// TRATAMENTO PARA AJUSTE DE ARREDONDAMENTO DE 0,01. DEVIDO AO ARREDONDAMENTO, PODE GERAR DIFERENÇA DE 0,01
			// QUANDO FOR O ULTIMO VALOR, SUBTRAI O VALOR TOTAL DO VALOR JÁ RATEADO ANTERIORMENTE.
			nCount--
			if nCount = 0
				nValor := nVlRatea - nValorTT
			EndIf
			// TRATAMENTO PARA AJUSTE DE ARREDONDAMENTO DE 0,01. DEVIDO AO ARREDONDAMENTO, PODE GERAR DIFERENÇA DE 0,01

			nValorTT := nValorTT + nValor

			AddToLog("      Novo valor: " + cValToChar(nValor) + CRLF)

			nVlFrMin := nValor

			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)

			dbSelectArea("GV9")
			dbSetOrder(01)
			dbSeek(xFilial("GV9") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"))

			cCompImp := GV9->GV9_COMMIN
			cDifMin  := GV9->GV9_DIFMIN
			nVlComp  := 0

			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(1)
			If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
				While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
					IF GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"FREMIN") == '1'
						If GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") == cCompImp

							lFindComp := .T.

							AddToLog("    Atualizando valor de frete mínimo no componente: " + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF)
							AddToLog("    Valor atual: " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) + CRLF)

							GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLocK(cTRBCCF,.F.)

							// Quando configurado 1=Diferença - Soma o valor calculado ao valor do frete ja existente/calculado
							if cCriRat3 == "1"
								nVlComp += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")					// Tem que pegar o valor antes de alterar. Importante que esteja abaixo do RecLock
								GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") - GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI"))		// Desconta o valor de frete minimo adicionado anteriormente
								GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI",nValor)
								GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) 		// Adiciona o novo valor de frete mínimo
							else
								// 2=Total Frete Mínimo - Assume o valor total calculado
								GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI",nValor)
								GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR", nValor)    				// Adiciona o novo valor de frete mínimo
							EndIf
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)

							AddToLog("    Novo valor: " + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI")) + CRLF) //"    Novo valor: "
						else
							IF cDifMin == "2" .OR.; // 1-Gravar a diferença, 2-Gravar total
							cCriRat3 == "2"      // 2=Total Frete Mínimo - Assume o valor total calculado
								GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
								if lTabTemp
									dbDelete()
								Else
									GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
								EndIf
								GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
								IF cDifMin == "2"
									nVlComp += GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
								EndIf
							EndIf
						EndIf
					EndIf
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
				EndDo
			endif
			if !lTabTemp
				aTRBCCF2 := aClone(aTRBCCF1)
				aTRBCCF1 := {}
				For nX := 1 to len(aTRBCCF2)
					if aTRBCCF2[nX,15] == "0"
						AADD(aTRBCCF1, {aTRBCCF2[nx,01], aTRBCCF2[nx,02], aTRBCCF2[nx,03], aTRBCCF2[nx,04], aTRBCCF2[nx,05], aTRBCCF2[nx,06], ;
										aTRBCCF2[nx,07], aTRBCCF2[nx,08], aTRBCCF2[nx,09], aTRBCCF2[nx,10], aTRBCCF2[nx,11], aTRBCCF2[nx,12], ;
										aTRBCCF2[nx,13], aTRBCCF2[nx,14], aTRBCCF2[nx,15], aTRBCCF2[nx,16]})
					EndIf
				Next Nx
				aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
			EndIf
			IF cDifMin == "2" // 1-Gravar a diferença, 2-Gravar total
				nValor += nVlComp
			EndIf

			if !lFindComp
				AddToLog("      Inclusão de novo componente com a diferença do frete mínimo" + CRLF)
				AddToLog("      Componente: " + cCompImp + CRLF)
				AddToLog("      Valor: " + cValToChar(nValor) + CRLF)

				GFEGrvComImp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), cCompImp, nValor, "1", "1", "1", "1","1",nVlFrMin)
				GFEParamComp({cCompImp,"1","1","1","1",GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")},@aParamComp)
			else
				IF cDifMin == "2" // 1-Gravar a diferença, 2-Gravar total
					GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
					GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(2)
					If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), cCompImp})
						GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLocK(cTRBCCF,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR",nValor)
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VLFRMI",nVlFrMin)
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"IDMIN","1")
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
					EndIf
				EndIf
			EndIf
		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
	EndDo

Return

/*----------------------------------------------------------------------------
Obter a tarifa de maior valor dentre as negociacoes dos calculos de um agrupador
cNrAgrupador  Numero do agrupador
nQtde	        Quantidade usada para o cálculo das tarifas
----------------------------------------------------------------------------*/
Static Function GFEMaiorTarifa(cNrAgrupador, nQtde)

	Local aInfoTab, cCdTrpBase, cNrTabBase, nMaiorTarifa, nValTarifa
	Local nRecNoTarifa, nRecno
	Local aRetInfTar[17]

	/*nMaiorTarifa[1] -> Retorna o Valor da Maior Tarifa
	nRecNoTarifa[2] -> Retorna o Recno da Tarifa*/

	nMaiorTarifa := nRecnoTarifa := nRecno := 0
	aInfoTab     := {}

	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //dbSetOrder(02)
	GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgrupador}) //dbSeek(cNrAgrupador)
	While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .AND. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == cNrAgrupador

		If GFETrpTrecho(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"), GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
			While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

				nValTarifa := 0

				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //dbSetOrder(01)
				GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"), ;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"), ;
																GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")})
				While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") .AND. ;
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") .AND. ;
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")

					If AllTrim(Posicione("GV2",1,xFilial("GV2")+GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"),"GV2_ATRCAL")) == "1" // Frete Unidade

						// Caso seja uma tabela de vinculo, retorna os dados da tabela base
						aInfoTab   := GFEInfoTab(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"),GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB"))
						cCdTrpBase := aInfoTab[2]
						cNrTabBase := aInfoTab[3]

						dbSelectArea("GV1")
						dbSetOrder(1)
						If dbSeek(xFilial("GV1")+cCdTrpBase+cNrTabBase+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")+GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA")+GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"))

							AddToLog(STR0493 + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP") + CRLF) //"    Calculando tarifa usando componente "

							// Calcula o valor da tarifa
							nValTarifa := GFEVlComp({GV1->GV1_CDCOMP,;
													GV1->GV1_VLFIXN,;
													GV1->GV1_PCNORM,;
													GV1->GV1_VLUNIN,;
													GV1->GV1_VLFRAC,;
													GV1->GV1_VLMINN,;
													GV1->GV1_VLLIM,;
													GV1->GV1_VLFIXE,;
													GV1->GV1_PCEXTR,;
													GV1->GV1_VLUNIE,;
													GV1->GV1_CALCEX},nQtde,0)
							AddToLog(CRLF)

							nRecno         := GFEXFB_GRECNO(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(recNo())
							Exit
						EndIf
					EndIf
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //(cTRBCCF)->(dbSkip())
				EndDo

				If nValTarifa > nMaiorTarifa
					nMaiorTarifa  := nValTarifa
					aRetInfTar[1] := nValTarifa
					aRetInfTar[2] := nRecno
					aRetInfTar[3]  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
					aRetInfTar[4]  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
					aRetInfTar[5]  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE")
					aRetInfTar[6]  := cCdTrpBase
					aRetInfTar[7]  := cNrTabBase
					aRetInfTar[8]  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG")
					aRetInfTar[9]  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV")
					aRetInfTar[10] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC")
					aRetInfTar[11] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA")
					aRetInfTar[12] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")
					aRetInfTar[13] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
					aRetInfTar[14] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB")
					aRetInfTar[15] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
					aRetInfTar[16] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME")
					aRetInfTar[17] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT")
				EndIf

				GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
			EndDo

		EndIf

		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
	EndDo

Return aRetInfTar


/*----------------------------------------------------------------------------
Atualiza o array de parametros com o componente recebido
aCompToAdd
[1] - Código do componente
[2] - Indica se o componente soma no total do frete
[3] - Indica se o componente soma na base de calculo do imposto (ISS/ICMS)
[4] - Indica se o componente soma na base de calculo de PIS/COFINS
[5] - Indica se o componente é considerado na comparação do frete minimo
[6] - Número da unidade de cálculo ao qual o componente está associado
aParam - array ao qual será adicionado o array aCompToAdd
----------------------------------------------------------------------------*/
Static Function GFEParamComp(aCompToAdd,aParam)

	Local nI := 0

	/*
	Supondo a seguinte configuração de componentes padrao da negociacao (tabela GUY)
	+------+-------------+--------+-------+----------+--------+
	|Negoc |Componente   |TotFrete|BaseImp|BasePISCOF|FreteMin|
	+------+-------------+--------+-------+----------+--------+
	|1     |FRETE PESO   |1       |1      |1         |2       |
	|      |PEDAGIO      |1       |2      |2         |1       |
	|2     |FRETE VALOR  |1       |2      |2         |2       |
	|      |PEDAGIO      |1       |1      |1         |2       |
	+------+-------------+--------+-------+----------+--------+

	O array aParamComp deve conter o seguinte, apos passar por todos os componentes e negociacoes
	+-------------+--------+-------+----------+--------+
	|Componente   |TotFrete|BaseImp|BasePISCOF|FreteMin|
	+-------------+--------+-------+----------+--------+
	|FRETE PESO   |1       |1      |1         |2       |
	|PEDAGIO      |1       |1      |1         |1       |
	|FRETE VALOR  |1       |2      |2         |2       |
	+-------------+--------+-------+----------+--------+

	Observe que para o componente PEDAGIO, que aparece duas vezes na tabela GUY
	prevaleceu o valor "1" para os parãmetros.
	*/

	// Adiciona o componente no array de parametros, prevalecendo os parametros ativos
	nI := aScan(aParam,{|x| x[1] == aCompToAdd[1] .AND. x[6] == aCompToAdd[6]})
	if nI == 0
		aAdd(aParam,aCompToAdd)
	Else
		aParam[nI,2] := IF(aCompToAdd[2] == "1",aCompToAdd[2],aParam[nI,2])
		aParam[nI,3] := IF(aCompToAdd[3] == "1",aCompToAdd[3],aParam[nI,3])
		aParam[nI,4] := IF(aCompToAdd[4] == "1",aCompToAdd[4],aParam[nI,4])
		aParam[nI,5] := IF(aCompToAdd[5] == "1",aCompToAdd[5],aParam[nI,5])
	EndIf

Return


/*----------------------------------------------------------------------------
Ajusta a unidade de calculo corrente, vinculando os documentos de carga e os
componentes na unidade de calculo recebida. Ao final, a unidade de cálculo
corrente é eliminada.
----------------------------------------------------------------------------*/
Static Function GFETratUniCal(nRecNoCalc,cNrCalc,lSomaComp)

	Local cChave   := ""
	Local aChave   := {}
	Local nValor   := 0
	Local lExiste  := .F.
	Local aAreaCCF := {}
	Local aAreaTRE := {}
	Local nX       := 0
	Local aAux     := {}
	Local aAuxTre  := {}
	Local nQtdCalc := 0

	// Posiciona na unidade de calculo corrente
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_HGOTO(lTabTemp, cTRBUNC, 6, nRecNoCalc) //dbGoTo(nRecNoCalc)

	// Vincula todos os documentos de carga na unidade de cálculo informada
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(1)
	If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()
		While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .AND. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

			aAreaTRE := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //getArea()
			aChave   := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") , ;
						 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") , ;
						 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  , ;
						 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}
			lExiste  := .F.

			// Verifica se o documento de carga já está na unidade de cálculo informada
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE2) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,02,7) //dbSetOrder(2)
			if GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE2, 7,aChave) //dbSeek(cChave)
				While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE2, 7) .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") == aChave[1] .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") == aChave[2] .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  == aChave[3] .AND. ;
					GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   == aChave[4]
					If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == cNrCalc
						lExiste := .T.
					EndIf
					GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(dbSkip())
				EndDo
			EndIf

			// Reposiciona no documento de frete da unidade de calculo corrente
			GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7) //RestArea(aAreaTRE)

			If !lExiste
				aAdd(aAuxTre,GFEXFB_GRECNO(lTabTemp, cTRBTRE, 7))
			Endif

			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(dbSkip())
		EndDo

		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
		For nX := 1 to len(aAuxTre)
			GFEXFB_HGOTO(lTabTemp, cTRBTRE, 7, aAuxTre[nX]) //dbGoTo(aAuxTre[nX])
			GFEXFB_DRECLOCK(lTabTemp,cTRBTRE,.F.) //RecLock(cTRBTRE,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC",cNrCalc)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTRE) //MsUnLock(cTRBTRE)
		Next nX
	EndIf

	// Vincula os componentes na unidade de cálculo informada
	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
	GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(2)
	If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek()

		While  !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .AND. ;
				GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")

			if lSomaComp	// Indica se os componentes da unidade de cálculo corrente serão somados a unidade de cálculo informada
				nValor   := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"VALOR")
				nQtdCalc := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"QTDE")
				aChave   := {cNrCalc, GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")} //(cTRBCCF)->CDCLFR+(cTRBCCF)->CDTPOP+

				// Guarda o registro corrente de componente para reposicionar em outro registro da mesma tabela.
				aAreaCCF := GFEXFB_9GETAREA(lTabTemp, cTRBCCF, 9) //GetArea()

				GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
				GFEXFB_BORDER(lTabTemp,cTRBCCF,02,9) //dbSetOrder(2)
				// Procura o componente na unidade de cálculo informada
				If GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,aChave) //dbSeek(cChave)

					// Reposiciona no componente da unidade da cálculo corrente
					GFEXFB_ARESTAREA(lTabTemp,aAreaCCF,9) //RestArea(aAreaCCF)

					// Elimina o componente da unidade de cálculo corrente
					GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF, .F.)
					if lTabTemp
						dbDelete()
					Else
						GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
					EndIf
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
				Else
					// Reposiciona no componente da unidade de cálculo corrente
					GFEXFB_ARESTAREA(lTabTemp,aAreaCCF,9) //RestArea(aAreaCCF)

					// Componente não existe na unidade de cálculo recebida
					// Guarda o registro num array para alterar o número da unidade de cálculo depois
					aAdd(aAux, GFEXFB_GRECNO(lTabTemp, cTRBCCF, 9))
				EndIf

			Else
				// Elimina os componentes da unidade de cálculo corrente
				GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF, .F.)
				if lTabTemp
					dbDelete()
				Else
					GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"DELETE","1")
				EndIf
				GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
			GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9) //dbSkip()
		EndDo

		// Vincula os componentes do array à unidade de cálculo recebida
		GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF)
		For nX := 1 to len(aAux)
			GFEXFB_HGOTO(lTabTemp, cTRBCCF, 9, aAux[nX]) //dbGoTo()
			GFEXFB_DRECLOCK(lTabTemp,cTRBCCF,.F.) //RecLock(cTRBCCF,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC", cNrCalc)
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBCCF) //MsUnLock(cTRBCCF)
		Next nX
	EndIf

	// Elimina as tabelas da unidade de cálculo corrente, pois serão consideradas as da unidade de cálculo recebida como parâmetro
	GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
	GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(1)
	if GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)
		While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .AND. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
			GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
			if lTabTemp
				dbDelete()
			Else
				GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DELETE","1")
			EndIf
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
			GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
		EndDo
	EndIf

	// Elimina a unidade de cálculo corrente
	GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBTCF,.F.)
	if lTabTemp
		dbDelete()
	Else
		GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"DELETE","1")
	EndIf
	GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBTCF)
Return //GFETratUniCal

/*----------------------------------------------------------------------------
Valida se o transportador do cálculo corresponde ao transportador do romaneio.
----------------------------------------------------------------------------*/
Static Function GFETrpTrecho(cNrAgrup,cNrCalc)

	Local aAreaTRE   := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->(GetArea())
	Local aAreaAGRU  := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->(GetArea())
	Local cCdTrpCalc := ""
	Local lRet       := .F.

	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(1)
	if GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc}) //dbSeek(cNrCalc)
		cCdTrpCalc := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
	EndIf

	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0)
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0)
	GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{cNrAgrup})
	
	lRet := (GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTRP") == cCdTrpCalc)

	GFEXFB_ARESTAREA(lTabTemp,aAreaTRE ,7) //RestArea(aAreaTRE)
	GFEXFB_ARESTAREA(lTabTemp,aAreaAGRU,0) //RestArea(aAreaAGRU)

Return lRet


/*----------------------------------------------------------------------------
Retorna a descrição do critério de rateio
----------------------------------------------------------------------------*/
Function GFEDsCriRat(cCriRat)

	Local cDsCriRat

	If val(cCriRat) > 0 .AND. val(cCriRat) < 5
		cDsCriRat := {STR0494,STR0495,STR0496,STR0497}[val(cCriRat)] //"Peso"###"Valor"###"Volume (m3)"###"Quantidade"
	Else
		cDsCriRat := STR0498 + cCriRat + ")" //"Critério inválido ("
	EndIf

Return cDsCriRat


/*----------------------------------------------------------------------------
{Protheus.doc} GFECalcMan
Calcula Frete Manual de Devolução e Reentrega.
Uso: GFEA083

@param aNfCalc   Array bidimensional contendo os documentos de carga a vincular no novo calculo
[N][1] Caracter - Emissor do documento de carga
[N][2] Caracter - Série do documento de carga
[N][3] Caracter - Número do documento de carga
[N][4] Caracter - Tipo do documento de carga
@param cNrCalc   Número do novo cálculo de frete
@param cNrBase   Número do cálculo de frete usado como base
@param cTipoCalc Tipo de cálculo a ser gerado
@param nQt       Quantidade a ser multiplicada pelo valor de serviço
@param nServ     Valor de frete informado pelo usuário. Opcional.
@param lOcor     Indica se a rotina foi chamada a partir de ocorrência

@sample GFECalcMan(aNfCalc)

@author Luiz Fernando Soares
@since 03/08/2010
@version 1.0
----------------------------------------------------------------------------*/
Function GFECalcMan(aNfCalc, cNrCalc, cNrBase, cTipoCalc, nQt, nServ, lOcor, cOcor)

	Local nX, nY
	Local lRet        := .T.
	Local aArea       := GetArea()
	//Local nVlFrAd     := 0
	LOcal nPercDev    := 0
	Local nPercReen   := 0
	Local nPerPisCal  := SuperGetMV('MV_PCPIS',,'1')
	Local nPerCofCal  := SuperGetMV('MV_PCCOFI',,'1')
	Local nTotCompCa  := 0
	Local nTotOcor    := 0
	Local nVlCompSrv  := 0
	Local nMaxReen    := 0
	Local aNfSel      := {}
	Local nPcPis      := 0
	Local nPcCofi	  := 0
	Local cEmitTab    := ""
	Local cNrTab      := ""
	Local cAdIcmsFre  := ""
	Local lSair       := .F.
	Local aInfoTab    := {}
	Local aAux        := {}
	Local aAreaGWD
	Local cCompServ := ""	// Componente de Serviço Customizado - XGFEOCSV
	Local cCdCompServ := ""	// Código do Componente de Serviço escolhido
	Local nVlCompServ := 0	// Valor do Componente de Serviço escolhido
	Local nMinReen    := 0
	Local cTransp
	Local lExistCamp  := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX()) 
	/* >>> Variaveis usadas no cálculo de devolução*/
	Local cCdTrp   := ""
	Local cCdRem   := ""
	Local cCdDest  := ""
	Local cOrigem  := ""
	Local cDestin  := ""
	Local cUsoCarga:= ""
	Local cTpItens := ""
	Local cTpClass := ""
	Local cTribIcms:= ""
	Local cRomTpOp := ""
	Local aGFEOCOVL[5]
	/* <<< */

	Private aTRBSEL := {} // Indice 1

	Private idpSEL := 1 // posição do array cTRBNFSel
	Private idxSEL := 1 // Indice  da array cTRBNFSel
	Private _aCmpSEL := {	"EMISDC",;
							"SERDC" ,;
							"NRDC"  ,;
							"CDTPDC"}

	Default nServ := 0
	Default cOcor := ""

	If ExistBlock("XGFEOCSV")
		aAreaGWD := GWD->(GetArea())
		dbSelectArea("GWD")
		dbSetOrder(1)
		If dbSeek(xFilial("GWD") + cOcor)
			dbSelectArea("GU5")
			dbSetOrder(1)
			If dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)
				If GU5->GU5_TPCALC == "3"
					cCompServ := ExecBlock("XGFEOCSV",.f.,.f.,{GWD->GWD_FILIAL, GWD->GWD_NROCO, GWD->GWD_CDTIPO, GWD->GWD_CDMOT})
				EndIf
			Endif
		EndIf
		RestArea(aAreaGWD)
	EndIf

	// Transfere os documentos de carga do array para uma tabela temporária
	aTRBSEL := aClone(aNfCalc)
	aSort(aTRBSEL  ,,,{|x,y| x[04]+x[01]+x[02]+x[03]      < y[04]+y[01]+y[02]+y[03]})
	
	// Cria um novo cálculo (cNrCalc) com base no cálculo original (cNrBase)
	dbSelectArea("GWF")
	dbSetOrder(01)
	if dbSeek(xFilial("GWF")+cNrBase)

		nBaIcmsImp := GWF->GWF_BASICM
		nBaIssImp  := GWF->GWF_BASISS

		GFEXCOPREG( "GWF", { {'GWF_NRCALC', cNrCalc}, {'GWF_TPCALC', cTipoCalc}, {'GWF_NROCO', cOcor} } )

		dbSelectArea("GWF")
		GWF->( dbSetOrder(1) )
		GWF->( dbSeek(xFilial("GWF")+cNrCalc) )
		RecLock( "GWF", .F. )
		GWF->GWF_DTCRIA := DDATABASE
		GWF->GWF_HRCRIA := SubStr(TIME(), 1, 5)
		GWF->GWF_DTPREN := StoD("  \  \  ")
		GWF->GWF_HRPREN := "    "
		GWF->GWF_NRCONT := "        "
		GWF->GWF_FILPRE := "        "
		GWF->GWF_NRPREF := "        "
		GWF->GWF_VLAJUS := 0
		If lExistCamp
			GWF->GWF_CDESP  := ""
			GWF->GWF_EMISDF := ""
			GWF->GWF_SERDF  := ""
			GWF->GWF_NRDF   := ""
			GWF->GWF_DTEMDF := StoD("  \  \  ")
		EndIf
		MsUnlock()

		dbSeek(xFilial("GWF")+cNrBase)
	endif

	//Vincula as notas recebidas ao novo cálculo
	GFEXFB_1AREA(.F.,'', @aTRBSEL)
	GFEXFB_BORDER(.F.,'',01,11)
	GFEXFB_2TOP(.F.,'', @aTRBSEL, 11)
	while !GFEXFB_3EOF(.F.,'', @aTRBSEL, 11)
		dbSelectArea("GWH")
		dbSetOrder(02)
		dbSeek(xFilial("GWH")+GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"CDTPDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"EMISDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"SERDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"NRDC") + cNrBase)
		while !EOF().and. GWH->GWH_NRDC == GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"NRDC") .and. GWH->GWH_NRCALC  == cNrBase

			GFEXCOPREG( "GWH", { { 'GWH_NRCALC', cNrCalc } } )

			dbSelectArea("GWH")
			dbSkip()
		enddo
		GFEXFB_1AREA(.F.,'', @aTRBSEL)
		GFEXFB_8SKIP(.F.,'', 11)
	end

	// Copia os componentes do cálculo base para o novo calculo
	If  cTipoCalc == "7" // Serviço

		lSair := .F.
		dbSelectArea("GWG")
		dbSetOrder(01)
		if dbSeek(xFilial("GWG")+cNrBase)
			While !Eof() .AND. !lSair .AND. xFilial("GWG") == GWG->GWG_FILIAL .AND. cNrBase == GWG->GWG_NRCALC

				aInfoTab := GFEInfoTab(GWG->GWG_CDEMIT, GWG->GWG_NRTAB)
				cEmitTab := aInfoTab[2]
				cNrTab   := aInfoTab[3]

				dbSelectArea("GV1")
				dbSetOrder(01)
				If dbSeek(xFilial("GV1")+cEmitTab+cNrTab+GWG->GWG_NRNEG+GWG->GWG_CDFXTV+GWG->GWG_NRROTA)
					While !Eof() .AND.;
					xFilial("GV1")  == GV1->GV1_FILIAL .AND.;
					cEmitTab        == GV1->GV1_CDEMIT .AND.;
					cNrTab          == GV1->GV1_NRTAB  .AND.;
					GWG->GWG_NRNEG  == GV1->GV1_NRNEG  .AND.;
					GWG->GWG_CDFXTV == GV1->GV1_CDFXTV .AND.;
					GWG->GWG_NRROTA == GV1->GV1_NRROTA

						// Componente da tarifa da tabela base é de Serviço
						if Posicione("GV2",1,xFilial("GV2")+GV1->GV1_CDCOMP,"GV2_SERVI") == "1"

							If !Empty(cCompServ)
								If AllTrim(cCompServ) == AllTrim(GV1->GV1_CDCOMP)
									cCdCompServ := GV1->GV1_CDCOMP
									nVlCompServ := If(nServ > 0, nServ, GV1->GV1_VLFIXN) * nQt
									lSair := .T.
									Exit
								EndIf

								// Garante que pelo menos o primeiro componente de serviço seja escolhido
								If Empty(cCdCompServ)
									cCdCompServ := GV1->GV1_CDCOMP
									nVlCompServ := If(nServ > 0, nServ, GV1->GV1_VLFIXN) * nQt
								EndIf
							Else
								cCdCompServ := GV1->GV1_CDCOMP
								nVlCompServ := If(nServ > 0, nServ, GV1->GV1_VLFIXN) * nQt

								lSair := .T.
								Exit
							EndIf
						EndIf

						dbSelectArea("GV1")
						dbSkip()
					EndDo

					If !Empty(cCdCompServ)
						/*
						ID | Campo relativo | Tipo |Descrição
						---|----------------|--------------------------------------
						1  | GWI_CDCOMP 		|	C	| Codigo do Componente
						2  | GWI_VLFRET		|	N	| Valor Frete
						3  | GWI_QTCALC		| 	N	| Quantidade Calculo
						4  | GWI_IDMIN		| 	C	| Minimo?
						5  | GWI_TOTFRE		| 	C	| Soma no total do frete?
						*/
						aGFEOCOVL[1] := cCdCompServ
						aGFEOCOVL[2] := nVlCompServ
						aGFEOCOVL[3] := 0
						aGFEOCOVL[4] := "2"
						aGFEOCOVL[5] := "1"


						// Ponto de entrada para customizar o valor do cálculo da ocorrência
						If lOcor .AND. ExistBlock("GFEOCOVL")
							aAreaGWD := GWD->(GetArea())
							dbSelectArea("GWD")
							dbSetOrder(1)
							If dbSeek(xFilial("GWD") + cOcor)
								aGFEOCOVL := ExecBlock("GFEOCOVL",.f.,.f.,{xFilial("GWF"), cNrCalc, GWD->GWD_FILIAL, GWD->GWD_NROCO, GWD->GWD_CDTIPO, GWD->GWD_CDMOT, aGFEOCOVL})
							Else
								aGFEOCOVL := ExecBlock("GFEOCOVL",.f.,.f.,{xFilial("GWF"), cNrCalc, "", "", "", "", aGFEOCOVL})
							EndIf
							RestArea(aAreaGWD)
						EndIf

						// Criar o componente no cálculo novo e atribuir o valor
						RecLock("GWI",.T.)
						GWI->GWI_FILIAL := xFilial("GWI")
						GWI->GWI_NRCALC := cNrCalc
						GWI->GWI_CDCOMP := aGFEOCOVL[1]
						GWI->GWI_VLFRET := aGFEOCOVL[2]
						GWI->GWI_QTCALC := aGFEOCOVL[3]
						GWI->GWI_IDMIN  := aGFEOCOVL[4]
						GWI->GWI_TOTFRE := aGFEOCOVL[5]
						MsUnLock()
					EndIf
				EndIf

				dbSelectArea("GWG")
				dbSkip()
			EndDo
		EndIf

		dbSelectArea("GWI")
		dbSetOrder(01)
		if !dbSeek(xFilial("GWI")+cNrCalc)
			GFEMsgErro(STR0551) //"Cálculo não foi gerado. Não encontrado componente de serviço"
			Finalizar(.F., cNrCalc, aArea, aTRBSEL)
			Return .F.
		EndIf
	else
		if lOcor
			dbSelectArea("GWI")
			dbSetOrder(01)
			dbSeek(xFilial("GWI")+cNrBase)
			while !EOF().and. GWI->GWI_NRCALC  == cNrBase
				nTotCompCa += GWI->GWI_VLFRET
				GFEXCOPREG( "GWI", { { 'GWI_NRCALC', cNrCalc } } )

				dbSelectArea("GWI")
				dbSkip()
			enddo
		else
			dbSelectArea("GWI")
			dbSetOrder(01)
			dbSeek(xFilial("GWI")+cNrCalc)
			while !EOF().and. GWI->GWI_NRCALC  == cNrCalc

				nTotCompCa += GWI->GWI_VLFRET

				dbSelectArea("GWI")
				dbSkip()
			enddo
		endif
	endif

	// Copia as tabelas do cálculo base para o novo calculo
	dbSelectArea("GWG")
	dbSetOrder(01)
	dbSeek(xFilial("GWG")+cNrBase)
	while !EOF() .and. GWG->GWG_NRCALC == cNrBase

		GFEXCOPREG( "GWG", { { 'GWG_NRCALC', cNrCalc } } )

		dbSelectArea("GWG")
		dbSkip()
	enddo

	// Cálculos de reentrega e devolucao criados a partir da ocorrencia
	If cTipoCalc <> "7" /* Servico  */ .AND. lOcor

		// Obter os percentuais de reentrega, devolução e Adicional Imposto
		// Para os percentuais serão obtidos os maiores valores dentre as tabelas do calculo base
		// Para o adicional de ICMS, será considerado o da 1a tabela do cálculo base
		aAux := GFEPcReenDev(cNrCalc)
		nPercReen := aAux[1]
		nMaxReen  := aAux[2]
		nPercDev  := aAux[3]
		nMinReen  := aAux[4]
		cTransp   := aAux[5]

		dbSelectArea("GWG")
		dbSetOrder(01)
		if dbSeek(xFilial("GWG")+cNrCalc)
			While !Eof() .AND. GWG->GWG_FILIAL+GWG->GWG_NRCALC == xFilial("GWG")+cNrCalc

				// Retorna o emitente e tabela corretos, dependendo do tipo da tabela (normal ou vinculo)
				aInfoTab := GFEInfoTab(GWG->GWG_CDEMIT, GWG->GWG_NRTAB)
				cEmitTab := aInfoTab[2]
				cNrTab   := aInfoTab[3]

				if Empty(cAdIcmsFre)
					cAdIcmsFre := Posicione("GV9",1,xFilial("GV9")+cEmitTab+cNrTab+GWG->GWG_NRNEG,"GV9_ADICMS")
				EndIf

				dbSelectArea("GWG")
				dbSkip()
			EndDo
		EndIf

		If cTipoCalc == "4" /*Reentrega*/ .AND. nMaxReen == 0
			GFEMsgErro(STR0552) //"Valor máximo de reentrega está zerado! Cálculo de frete não foi gerado."
			Finalizar(.F., cNrCalc, aArea, aTRBSEL)
			Return .F.
		EndIf

		// Ajusta os percentuais (divide por 100)
		if nPercReen > 0
			nPercReen /= 100
		EndIf

		if nPercDev > 0
			nPercDev  /= 100
		EndIf

		// se valor é informado, calcula os percentuais com base no novo valor
		If nServ > 0
			nPercReen := nPercDev := (nServ / nTotCompCa)
			nTotOcor := nServ
			if cTipoCalc == "4" .And. nServ > nMaxReen
				nPercReen := (nMaxReen / nTotCompCa)
				nTotOcor  := nMaxReen
			EndIf
			if cTipoCalc == "4" .And. nServ < nMinReen
				nPercReen := (nMinReen / nTotCompCa)
				nTotOcor  := nMinReen
			EndIf
		Else
			If cTipoCalc == "4"
				nTotOcor := nTotCompCa * nPercReen
			EndIf

			If cTipoCalc == "5"
				nTotOcor := nTotCompCa * nPercDev
			EndIf
		EndIf
	Elseif !lOcor
		nTotOcor := nTotCompCa
	EndIf

	// Atribuição dos valores de frete aos componentes do novo cálculo
	dbSelectArea("GWI")
	dbSetOrder(01)
	dbSeek(xFilial("GWI")+cNrCalc)
	while !Eof() .and. xFilial("GWI")+GWI->GWI_NRCALC == xFilial("GWF")+cNrCalc

		If cTipoCalc $ "45" .and. lOcor // 4 - Reentrega, 5 - Devolucao
			RecLock( "GWI", .F. )
			GWI->GWI_VLFRET *= if(cTipoCalc == "4", nPercReen, nPercDev)
			GWI->GWI_QTCALC *= if(cTipoCalc == "4", nPercReen, nPercDev)
			MsUnlock()
		elseif cTipoCalc == "7" // 7 - Serviço
			nVlCompSrv += GWI->GWI_VLFRET
		EndIf

		dbSelectArea("GWI")
		dbSkip()
	enddo

	//trecho responsavel por acrescentar ou tirar 0,01 dos arredondamentos
	If cTipoCalc <> "7" // Serviço
		nVlTotal := 0
		nVlMaior := 0

		// Obtem o valor total com base nos componentes
		dbSelectArea("GWI")
		dbSetOrder(01)
		dbSeek(xFilial("GWI")+cNrCalc)
		While !eof() .and. GWI->GWI_NRCALC == cNrCalc
			nVlMaior := Max(GWI->GWI_VLFRET, nVlMaior)
			nVlTotal := GWI->GWI_VLFRET + nVlTotal
			dbSelectArea("GWI")
			dbSkip()
		EndDo

		// A soma dos componentes é diferente do valor total original
		If nTotOcor != nVlTotal
			dbSeek(xFilial("GWI")+cNrCalc)
			while !Eof() .And. GWI->GWI_NRCALC == cNrCalc
				// Busca o componente de maior valor para fazer a compensação
				If GWI->GWI_VLFRET == nVlMaior
					RecLock( "GWI", .F. )
					GWI->GWI_VLFRET += (nTotOcor - nVlTotal)
					MsUnlock()
					Exit
				EndIf
				dbSelectArea("GWI")
				dbSkip()
			enddo
		EndIF
	EndIf

	nTotCompCa := nTotOcor

	//**********************IMPOSTOS**************************//
	nPcPis  := GetMv("MV_PCPIS")
	nPcCofi	:= GetMv("MV_PCCOFI")

	dbSelectArea("GWF")
	dbSetOrder(01)
	If dbSeek(xFilial("GWF")+cNrCalc)
		RecLock( "GWF", .F. )
		If cTipoCalc == "7" // Serviço
			if GWF->GWF_IMPOST == "1"  .or. empty(GWF->GWF_IMPOST)   //ICMS
				GWF->GWF_BASICM :=  nVlCompSrv
				GWF->GWF_VLICMS :=  GWF->GWF_BASICM * (GWF->GWF_PCICMS/100)
			elseif GWF->GWF_IMPOST == "2"  //ISS
				GWF->GWF_BASISS :=  nVlCompSrv
				GWF->GWF_VLISS  :=  GWF->GWF_BASISS * (GWF->GWF_PCISS/100)
			endif

			GWF->GWF_BAPICO :=  nVlCompSrv
			GWF->GWF_VLPIS  :=  GWF->GWF_BAPICO * (nPerPisCal/100)
			GWF->GWF_VLCOFI :=  GWF->GWF_BAPICO * (nPerCofCal/100)
		elseif cTipoCalc <> "7" // Diferente de serviço, ou seja, reentrega e devolução
			If cTipoCalc == "4"  // Reentrega
				If GWF->GWF_IMPOST == "1"	// ICMS
					GWF->GWF_BASICM := nTotCompCa
					//GWF->GWF_VLICMS := (GWF->GWF_BASICM / (1-( GWF->GWF_PCICMS/100 ))) - GWF->GWF_BASICM
					GWF->GWF_VLICMS := (GWF->GWF_BASICM * (GWF->GWF_PCICMS/100))
				Else
					GWF->GWF_BASISS :=  nTotCompCa
					GWF->GWF_VLISS  :=  (GWF->GWF_PCISS/100) * GWF->GWF_BASISS
				Endif
			Else
				cCdTrp   := GWF->GWF_TRANSP
				cCdRem   := GWF->GWF_EMIDES
				cCdDest  := GWF->GWF_EMIREM
				cOrigem  := GWF->GWF_CIDDES
				cDestin  := GWF->GWF_CIDORI

				GFEXFB_1AREA(.F.,'', @aTRBSEL)
				GFEXFB_BORDER(.F.,'',01,11)
				GFEXFB_2TOP(.F.,'', @aTRBSEL, 11)

				dbSelectArea("GW1")
				dbSetOrder(1)
				//GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC
				If dbSeek(xFilial("GW1") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"CDTPDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"EMISDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"SERDC") + GFEXFB_5CMP(.F.,'', @aTRBSEL, 11,"NRDC"))
					dbSelectArea("GW8")
					GW8->( dbSetOrder(1) )
					If GW8->( dbSeek( xFilial("GW8") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
						cUsoCarga:= GW1->GW1_USO
						cTpItens := GW8->GW8_TPITEM
						cTpClass := GW8->GW8_CDCLFR
						cTribIcms:= GW1->GW1_ICMSDC
						cRomTpOp := Posicione("GWN", 1, xFilial("GWN") + GW1->GW1_NRROM, "GWN_CDTPOP")
					EndIf
				EndIf

				aRet := GFEFnIcms(cCdTrp, cCdRem, cCdDest, cOrigem, cDestin, cUsoCarga, cTpItens, cTpClass, cTribIcms, cRomTpOp)

				If GWF->GWF_IMPOST == "1"	// ICMS
					// TODO: Verificar o conceito correto de adição de ICMS no frete para reentrega e devolução.
					// Não deveria adicionar o ICMS pois este já vem adicionado sobre o frete original
					//#### Comentado para nao adicionar ICMS no campo base ICMS - chamado TFOLV9 ####

					/*If cAdIcmsFre == "1" // 1-Adiciona ICMS no frete
					GWF->GWF_BASICM :=  nTotCompCa / (1 - (GWF->GWF_PCICMS/100))
					GWF->GWF_VLICMS :=  GWF->GWF_BASICM - nTotCompCa
					*/

					GWF->GWF_PCICMS :=  aRet[1]
					GWF->GWF_TPTRIB :=  aRet[2]
					GWF->GWF_BASICM :=  nTotCompCa
					GWF->GWF_VLICMS :=  GWF->GWF_BASICM * (aRet[1]/100)
				Else
					GWF->GWF_TPTRIB :=  aRet[2]
					GWF->GWF_BASISS :=  nTotCompCa
					GWF->GWF_VLISS  :=  GWF->GWF_BASISS * (GWF->GWF_PCISS/100)
				EndIf
			EndIf
			GWF->GWF_BAPICO :=  nTotCompCa
			GWF->GWF_VLPIS  :=  GWF->GWF_BAPICO * (nPerPisCal/100)
			GWF->GWF_VLCOFI :=  GWF->GWF_BAPICO * (nPerCofCal/100)
		endif
		MsUnlock()
	endif

	If lRet
		aRetRateio := GFERatCal(.F., cNrCalc)
		if aRetRateio[1] == .F.
			GFEMsgErro(STR0304 + cNrCalc) //"Não foi possível gerar movimentos contábeis para o cálculo: "
		Endif
	endif

	if lRet .and. !empty(cTransp)
		dbSelectArea("GWF")
		dbSetOrder(01)
		If dbSeek(xFilial("GWF")+cNrCalc)

			dbSelectArea("GWL")
			dbSetOrder(01)
			dbSeek(xFilial("GWL")+cOcor)
			While !Eof() .AND. xFilial("GWL") == GWL->GWL_FILIAL .AND. GWL->GWL_NROCO == cOcor


				dbSelectArea("GWM")
				dbSetOrder(02)
				If dbSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC)
					RecLock( "GWM", .F. )
					GWM->GWM_CDTRP := cTransp
					MsUnlock()
				EndIf
				dbSelectArea("GWL")
				dbSkip()
			EndDo

			dbSelectArea("GWA")
			dbSetOrder(03)
			If dbSeek(xFilial("GWA")+'1'+cNrCalc)
				RecLock( "GWA", .F. )
				GWA->GWA_CDEMIT := cTransp
				MsUnlock()
			EndIf

			RecLock( "GWF", .F. )
			GWF->GWF_TRANSP := cTransp
			MsUnlock()
		EndIf
	endif

	Finalizar(lRet, cNrCalc, aArea, aTRBSEL)

Return lRet


/*----------------------------------------------------------------------------
Retorna os percentuais de reentrega e devolução e o máximo de reentrega das tabelas
usadas no cálculo de frete informado.
----------------------------------------------------------------------------*/
Function GFEPcReenDev(cNrCalculo,cTpCalc)

	Local aPcReenDev := {0,0,0,0,'','','','',''}
	Local nValor
	Local cValor
	Local cEmitTab
	Local cNrTab

	dbSelectArea("GWG")
	dbSetOrder(01)
	if dbSeek(xFilial("GWG")+cNrCalculo)
		While !Eof() .AND. xFilial("GWG")+GWG->GWG_NRCALC == xFilial("GWF")+cNrCalculo

			// Retorna o emitente e tabela corretos, dependendo do tipo da tabela (normal ou vinculo)
			aInfoTab := GFEInfoTab(GWG->GWG_CDEMIT, GWG->GWG_NRTAB)
			cEmitTab := aInfoTab[2]
			cNrTab   := aInfoTab[3]

			nValor := Posicione("GV8",1,xFilial("GV8")+PadR(cEmitTab, TamSX3("GV8_CDEMIT")[1])+PadR(cNrTab, TamSX3("GV8_NRTAB")[1])+GWG->GWG_NRNEG+GWG->GWG_NRROTA,"GV8_PCREEN")
			If nValor > aPcReenDev[1]
				aPcReenDev[1] := nValor
				If cTpCalc == "4"
					aPcReenDev[6] := cEmitTab
					aPcReenDev[7] := cNrTab
					aPcReenDev[8] := GWG->GWG_NRNEG
					aPcReenDev[9] := GWG->GWG_NRROTA
				EndIf
			EndIf
			
			nValor := Posicione("GV8",1,xFilial("GV8")+PadR(cEmitTab, TamSX3("GV8_CDEMIT")[1])+PadR(cNrTab, TamSX3("GV8_NRTAB")[1])+GWG->GWG_NRNEG+GWG->GWG_NRROTA,"GV8_VLMXRE")
			If nValor > aPcReenDev[2]
				aPcReenDev[2] := nValor
				If cTpCalc == "5"
					aPcReenDev[6] := cEmitTab
					aPcReenDev[7] := cNrTab
					aPcReenDev[8] := GWG->GWG_NRNEG
					aPcReenDev[9] := GWG->GWG_NRROTA
				EndIf
			EndIf

			nValor := Posicione("GV8",1,xFilial("GV8")+PadR(cEmitTab, TamSX3("GV8_CDEMIT")[1])+PadR(cNrTab, TamSX3("GV8_NRTAB")[1])+GWG->GWG_NRNEG+GWG->GWG_NRROTA,"GV8_PCDEV")
			aPcReenDev[3] := Max(aPcReenDev[3], nValor)

			If GfeVerCmpo({"GV8_VLMINR"})
				nValor := Posicione("GV8",1,xFilial("GV8")+PadR(cEmitTab, TamSX3("GV8_CDEMIT")[1])+PadR(cNrTab, TamSX3("GV8_NRTAB")[1])+GWG->GWG_NRNEG+GWG->GWG_NRROTA,"GV8_VLMINR")
				aPcReenDev[4] := Max(aPcReenDev[4], nValor)
			Endif

			If GfeVerCmpo({"GV8_TRPREE"})
				cValor := Posicione("GV8",1,xFilial("GV8")+PadR(cEmitTab, TamSX3("GV8_CDEMIT")[1])+PadR(cNrTab, TamSX3("GV8_NRTAB")[1])+GWG->GWG_NRNEG+GWG->GWG_NRROTA,"GV8_TRPREE")
				aPcReenDev[5] := if(!Empty(cValor),cValor,aPcReenDev[5])
			EndIf
			
			If Empty(aPcReenDev[6]) //devolução ou reentrega não preenchidos
				aPcReenDev[6] := cEmitTab
				aPcReenDev[7] := cNrTab
				aPcReenDev[8] := GWG->GWG_NRNEG
				aPcReenDev[9] := GWG->GWG_NRROTA
			EndIf

			dbSelectArea("GWG")
			dbSkip()
		EndDo
	EndIf

Return aPcReenDev


/*-------------------------------------------------------------------
Retorna o valor de servico da tabela do cálculo informado
-------------------------------------------------------------------*/
Function GFEVlServ(cNrCalc, cFilOco, cNrOco)
	Local nVlServ  := 0
	Local aInfoTab := {}
	Local cEmitTab := ""
	Local cNrTab   := ""
	Local lSair    := .F. // Variavel de controle, indica que encontrou componente de serviço
	Local aAreaGWD
	Local cCompServ := ""	// Componente de Serviço Customizado - XGFEOCSV
	Local cCompEnco := ""
	Local cNrNeg 	:= ""
	Local cNrRota 	:= ""
	Local cCdFaixa 	:= ""
	Default cFilOco := xFilial("GWD")
	Default cNrOco  := ""
	If Type("GFELog032") != "O"
		GFELog032 := GFELogMock():New()
	EndIf
	
	If ExistBlock("XGFEOCSV")
		aAreaGWD := GWD->(GetArea())
		dbSelectArea("GWD")
		dbSetOrder(1)
		If dbSeek(cFilOco + cNrOco)
			dbSelectArea("GU5")
			dbSetOrder(1)
			If dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)
				If GU5->GU5_TPCALC == "3"
					cCompServ := ExecBlock("XGFEOCSV",.f.,.f.,{GWD->GWD_FILIAL, GWD->GWD_NROCO, GWD->GWD_CDTIPO, GWD->GWD_CDMOT})
				EndIf
			Endif
		EndIf
		RestArea(aAreaGWD)
	EndIf

	dbSelectArea("GWG")
	dbSetOrder(01)
	dbSeek(xFilial("GWG")+cNrCalc)
	While !Eof()                          .AND.;
		!lSair                            .AND.;
		GWG->GWG_FILIAL == xFilial("GWG") .AND.;
		GWG->GWG_NRCALC == cNrCalc

		// Verifica se a tabela é normal ou de vinculo
		aInfoTab := GFEInfoTab(GWG->GWG_CDEMIT, GWG->GWG_NRTAB)
		cEmitTab := aInfoTab[2]
		cNrTab   := aInfoTab[3]

		dbSelectArea("GV1")
		dbSetOrder(01)
		If dbSeek(xFilial("GV1")+cEmitTab+cNrTab+GWG->GWG_NRNEG+GWG->GWG_CDFXTV+GWG->GWG_NRROTA)
			While !Eof() .AND.;
			xFilial("GV1")  == GV1->GV1_FILIAL .AND.;
			cEmitTab        == GV1->GV1_CDEMIT .AND.;
			cNrTab          == GV1->GV1_NRTAB  .AND.;
			GWG->GWG_NRNEG  == GV1->GV1_NRNEG  .AND.;
			GWG->GWG_CDFXTV == GV1->GV1_CDFXTV .AND.;
			GWG->GWG_NRROTA == GV1->GV1_NRROTA

				// Componente da tarifa da tabela base é de Serviço
				If Posicione("GV2",1,xFilial("GV2")+GV1->GV1_CDCOMP,"GV2_SERVI") == "1"
					// XGFEOCSV
					If !Empty(cCompServ)
						If AllTrim(cCompServ) == AllTrim(GV1->GV1_CDCOMP)
							nVlServ := GV1->GV1_VLFIXN
							lSair := .T.
							GFELog032:NewLine()
							GFELog032:Add("Componente encontrado: " +  GV1->GV1_CDCOMP + " - Valor: " + Transform(GV1->GV1_VLFIXN,"@E 999,999,999.99"))
							GFELog032:Add("Emitente..: " + cEmitTab + " - Tabela: " + cNrTab)
							GFELog032:Add("Negociação: " + GWG->GWG_NRNEG + " - Rota: " + GWG->GWG_NRROTA)
							GFELog032:Add("Faixa.....: " + GWG->GWG_CDFXTV )
							Exit
						EndIf

						// Garante que pelo menos o primeiro componente seja escolhido
						If !lSair .AND. nVlServ == 0
							nVlServ := GV1->GV1_VLFIXN
							cCompEnco := GV1->GV1_CDCOMP
							cNrNeg := GWG->GWG_NRNEG
							cNrRota := GWG->GWG_NRROTA
							cCdFaixa := GWG->GWG_CDFXTV
						EndIf
			   	Else
						GFELog032:NewLine()
						GFELog032:Add("Componente encontrado: " +  GV1->GV1_CDCOMP + " - Valor: " + Transform(GV1->GV1_VLFIXN,"@E 999,999,999.99"))
						GFELog032:Add("Emitente..: " + cEmitTab + " - Tabela: " + cNrTab)
						GFELog032:Add("Negociação: " + GWG->GWG_NRNEG + " - Rota: " + GWG->GWG_NRROTA)
						GFELog032:Add("Faixa.....: " + GWG->GWG_CDFXTV )
						nVlServ := GV1->GV1_VLFIXN
						lSair := .T.
						Exit
					EndIf
				EndIf

				dbSelectArea("GV1")
				dbSkip()
			EndDo
		EndIf
		dbSelectArea("GWG")
		dbSkip()
	EndDo
	
	If !Empty(cCompEnco) .And. !lSair
		GFELog032:NewLine()
		GFELog032:Add("Componente encontrado: " +  cCompEnco + " - Valor: " + Transform(nVlServ,"@E 999,999,999.99"))
		GFELog032:Add("Emitente..: " + cEmitTab + " - Tabela: " + cNrTab)
		GFELog032:Add("Negociação: " + cNrNeg + " - Rota: " + cNrRota)
		GFELog032:Add("Faixa.....: " + cCdFaixa )
	EndIf

Return nVlServ


/*----------------------------------------------------------------------------
----------------------------------------------------------------------------*/
Static Function Finalizar(lOk, cNrCalc, aArea, aTRBSEL)

	if !lOk
		dbSelectArea("GWF")
		dbSetOrder(01)
		If dbSeek(xFilial("GWF")+cNrCalc)
			RecLock( "GWF", .F. )
			dbDelete()
			MsUnlock()
		EndIf

		dbSelectArea("GWG")
		dbSetOrder(01)
		dbSeek(xFilial("GWG")+cNrCalc)
		While !Eof() .AND. GWG->GWG_NRCALC == cNrCalc
			RecLock( "GWG", .F. )
			dbDelete()
			MsUnlock()
			dbSelectArea("GWG")
			dbSkip()
		EndDo

		dbSelectArea("GWH")
		dbSetOrder(01)
		dbSeek(xFilial("GWH")+cNrCalc)
		while !EOF() .and. GWH->GWH_NRCALC == cNrCalc
			RecLock( "GWH", .F. )
			dbDelete()
			MsUnlock()
			dbSelectArea("GWH")
			dbSkip()
		enddo

		dbSelectArea("GWI")
		dbSetOrder(01)
		dbSeek(xFilial("GWI")+cNrCalc)
		while !EOF()  .and. GWI->GWI_NRCALC == cNrCalc
			RecLock( "GWI", .F. )
			dbDelete()
			MsUnlock()
			dbSelectArea("GWI")
			dbSkip()
		enddo
	endif
	IIF(aTRBSEL==NIL,,aSize(aTRBSEL,0))
	aTRBSEL := {}
	RestArea( aArea )

Return NIL


/*----------------------------------------------------------------------------
Retorna a estrutura da tabela temporária de documentos de carga
----------------------------------------------------------------------------*/
Static Function GetStrNfSel()

	Local aNfSel := {	{"EMISDC", "C", TamSX3("GU3_CDEMIT")[1] ,0},; //Emitente do Documento
						{"SERDC" , "C", TamSX3("GW1_SERDC")[1] ,0},; //Serie do Documento
						{"NRDC"  , "C", 16 ,0},; //Numero do Documento
						{"CDTPDC", "C", 05 ,0}}  //Tipo de documento de carga

	aIndexes := {"CDTPDC+EMISDC+SERDC+NRDC"}

Return {aNfSel,aIndexes}


/*----------------------------------------------------------------------------
Cria o cálculo complementar
----------------------------------------------------------------------------*/
Function GFECalComp(aCompDF,cTpCal,cEmisDF,CNrDF,cSerDF,cTipoDF,cEspecie,dDtEmissao,nAliqImpDC,nValImpDC,nBaseCalcN,nAliqICMS,nAliqISS)
	Local nX
	local lRet := .T.
	local cCodCalc := GETSXENUM("GWF","GWF_NRCALC")
	Local nVlTotCoDC := 0
	Local nPerPis  := SuperGetMV('MV_PCPIS',,'1')
	Local nPerCof  := SuperGetMV('MV_PCCOFI',,'1')

	// As três variáveis a seguir são utilizadas pela função SaveLog()
	Private cArqLog
	Private cTxtLog  := "" // Variável utilizada em todo o programa para geracao de arquivo de log
	Private lSaveLog := Iif(SuperGetMV("MV_LOGCALC",,'1') == '2',.F., .T.) //Indica se será gerado ou não o log de cálculo

	dbSelectArea("GW3")
	dbSetOrder(01)
	if dbSeek(xFilial("GW3")+cEspecie+cEmisDF+cSerDF+CNrDF+dtos(dDtEmissao))
		//GRAVA AS INFORMACOES DE TODAS AS TABELAS REFERENTES AO CALCULO
		dbSelectArea("GWF")
		dbSetOrder(01)

		RecLock("GWF",.T.)
		GWF->GWF_FILIAL := xFilial("GWF")
		GWF->GWF_NRCALC := cCodCalc
		GWF->GWF_EMIREM := GW3->GW3_CDREM
		GWF->GWF_EMIDES := GW3->GW3_CDDEST
		GWF->GWF_TRANSP := GW3->GW3_EMISDF
		GWF->GWF_ORIGEM := "2"
		GWF->GWF_TPCALC := cTpCal
		GWF->GWF_FINCAL := "1"
		GWF->GWF_DTCRIA := DDATABASE
		GWF->GWF_HRCRIA := SubStr(TIME(), 1, 5)
		GWF->GWF_AGRUP  := "2"
		GWF->GWF_USUCRI := cUserName
		MsUnLock("GWF")

		dbSelectArea("GW4")
		dbSetOrder(01)
		dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+dtos(GW3->GW3_DTEMIS))
		While !Eof() .and. GW4->GW4_NRDF == GW3->GW3_NRDF .and. GW4->GW4_EMISDF == GW3->GW3_EMISDF .and. GW4->GW4_CDESP == GW3->GW3_CDESP .and. GW4->GW4_SERDF == GW3->GW3_SERDF

			RecLock("GWH",.T.)
			GWH->GWH_FILIAL := xFilial("GWH")
			GWH->GWH_NRCALC := GWF->GWF_NRCALC
			GWH->GWH_CDTPDC := GW4->GW4_TPDC
			GWH->GWH_EMISDC := GW4->GW4_EMISDC
			GWH->GWH_SERDC  := GW4->GW4_SERDC
			GWH->GWH_NRDC   := GW4->GW4_NRDC
			MsUnLock("GWH")

			dbSelectArea("GW4")
			dbSkip()
		EndDo

		If cTpCal == "2"
			For nX := 1 To Len(aCompDF)
				dbSelectArea("GWI")
				dbSetOrder(01)
				If !empty(aCompDF[nX,2] )
					RecLock("GWI",.T.)
					GWI->GWI_FILIAL := xFilial("GWI")
					GWI->GWI_NRCALC := GWF->GWF_NRCALC
					GWI->GWI_CDCOMP := aCompDF[nX,2]
					GWI->GWI_VLFRET := aCompDF[nX,3]
					GWI->GWI_TOTFRE := "1"
					MsUnLock("GWI")
					nVlTotCoDC += GWI->GWI_VLFRET
				endif

			next nX

			dbSelectArea("GWF")
			dbSetOrder(01)
			If dbSeek(xFilial("GWF")+cCodCalc)
				dbSelectArea("GVT")
				dbSetOrder(01)
				If dbSeek(xFilial("GVT")+cEspecie)
					if GVT->GVT_TPIMP == "1" // ICMS
						RecLock("GWF",.F.)
						GWF->GWF_BASICM := nVlTotCoDC
						GWF->GWF_PCICMS := nAliqICMS
						GWF->GWF_VLICMS := GFETratDec(nVlTotCoDC * (nAliqICMS/100),0,.T.)
						GWF->GWF_IMPOST  := GVT->GVT_TPIMP
						GWF->GWF_BAPICO :=  nVlTotCoDC
						GWF->GWF_VLPIS  :=  GFETratDec(nVlTotCoDC * (nPerPis/100),0,.T.)
						GWF->GWF_VLCOFI :=  GFETratDec(nVlTotCoDC * (nPerCof/100),0,.T.)
						MsUnLock("GWF")
					elseif GVT->GVT_TPIMP == "2" //ISS
						RecLock("GWF",.F.)
						GWF->GWF_BASISS := nBaseCalcN
						GWF->GWF_PCISS  := nAliqISS
						GWF->GWF_VLISS  := GFETratDec(nVlTotCoDC * (nAliqISS/100),0,.T.)
						GWF->GWF_IMPOST := GVT->GVT_TPIMP
						GWF->GWF_BAPICO :=  nVlTotCoDC
						GWF->GWF_VLPIS  := GFETratDec( nVlTotCoDC * (nPerPis/100),0,.T.)
						GWF->GWF_VLCOFI := GFETratDec( nVlTotCoDC * (nPerCof/100),6,.T.)
						MsUnLock("GWF")
					endif
				endif
			endif
		elseif cTpCal == "3"
			For nX := 1 To 1
				dbSelectArea("GWI")
				dbSetOrder(01)
				if !empty(aCompDF[nX,2] )
					RecLock("GWI",.T.)
					GWI->GWI_FILIAL := xFilial("GWI")
					GWI->GWI_NRCALC := GWF->GWF_NRCALC
					GWI->GWI_CDCOMP := aCompDF[nX,2]
					GWI->GWI_VLFRET := nValImpDC
					GWI->GWI_TOTFRE := "1"
					MsUnLock("GWI")
					nVlTotCoDC += GWI->GWI_VLFRET
				endif

			next nX

			dbSelectArea("GWF")
			dbSetOrder(01)
			If dbSeek(xFilial("GWF")+cCodCalc)
				dbSelectArea("GVT")
				dbSetOrder(01)
				If dbSeek(xFilial("GVT")+cEspecie)
					if GVT->GVT_TPIMP == "1" // ICMS
						RecLock("GWF",.F.)
						GWF->GWF_BASICM := nBaseCalcN
						GWF->GWF_PCICMS := nAliqImpDC
						GWF->GWF_VLICMS := GFETratDec(nValImpDC,0,.T.)
						GWF->GWF_IMPOST  := GVT->GVT_TPIMP
						GWF->GWF_BAPICO :=  nValImpDC
						GWF->GWF_VLPIS  :=  GFETratDec(nValImpDC * (nPerPis/100),0,.T.)
						GWF->GWF_VLCOFI :=  GFETratDec(nValImpDC * (nPerCof/100),0,.T.)
						MsUnLock("GWF")
					elseif GVT->GVT_TPIMP == "2" //ISS
						RecLock("GWF",.F.)
						GWF->GWF_BASISS := nBaseCalcN
						GWF->GWF_PCISS  := nAliqImpDC
						GWF->GWF_VLISS  :=GFETratDec( nValImpDC,0,.T.)
						GWF->GWF_IMPOST := GVT->GVT_TPIMP
						GWF->GWF_BAPICO :=  nValImpDC
						GWF->GWF_VLPIS  :=  GFETratDec(nValImpDC * (nPerPis/100),0,.T.)
						GWF->GWF_VLCOFI :=  GFETratDec(nValImpDC * (nPerCof/100),0,.T.)
						MsUnLock("GWF")
					endif
				endif
			endif
		endif
	endif

	ConfirmSX8()
	If lRet

		aRetRateio := GFERatCal(.F., cCodCalc)
		If aRetRateio[1] == .F.
			Alert(STR0304 + cCodCalc) //"Não foi possível gerar movimentos contábeis para o cálculo: "
		EndIf

		MsgInfo(STR0553 + CRLF + STR0554 + " " + cCodCalc, "Cálculo de Frete") // "Cálculo gerado com sucesso!" "Número do novo cálculo: "######"

	EndIf

Return lRet


/*----------------------------------------------------------------------------
Cria copia de um registro da tabela informada
----------------------------------------------------------------------------*/
Function GFEXCOPREG( cTabela, aCposAlt )
	Local aStru   := (cTabela)->( dbStruct() )
	Local aDados  := {}
	Local nI      := 0
	Local nPosOri := (cTabela)->( Recno() )
	Local nAux    := 0
	Local aArea   := GetArea()

	For nI := 1 To Len( aStru )
		aAdd( aDados, { PadR( aStru[nI][1], 10 ), (cTabela)->( FieldGet( nI ) ) } )
	Next

	For nI := 1 To Len( aCposAlt )
		If ( nAux := aScan( aDados, { |x| x[1] == PadR( aCposAlt[nI][1], 10 ) } ) ) > 0
			aDados[nAux][2] := aCposAlt[nI][2]
		Endif
	Next

	RecLock( cTabela, .T. )
	For nI := 1 To Len( aDados )
		(cTabela)->( FieldPut( nI, aDados[nI][2] ) )
	Next
	MsUnlock()

	(cTabela)->( dbGoTo( nPosOri ) )

	RestArea( aArea )
Return NIL


/*----------------------------------------------------------------------------
Retorna o valor da taxa de suframa, de acordo com a data de referencia e o valor
de mercadoria informados
----------------------------------------------------------------------------*/
Function GFEVlSuframa(dDtRef, nVlMerc)

	Local nVlSuframa := 0
	Local cFiltro    := ""

	dbSelectArea("GVN")
	dbSetOrder(1)
	dbSetFilter({|| DTOS(GVN->GVN_INIVIG) <= DTOS(dDtRef)},"")
	if dbSeek(xFilial("GVN"))
		While !Eof() .AND. xFilial("GVN") == GVN->GVN_FILIAL

			if DTOS(GVN->GVN_FINVIG) >= DTOS(dDtRef) .OR. Empty(GVN->GVN_FINVIG)

				cFiltro := GVN->GVN_FILIAL+GVN->GVN_TABSUF
				dbSelectArea("GVO")
				dbSetOrder(1)
				dbSetFilter({|| GVO->GVO_FILIAL+GVO->GVO_TABSUF == cFiltro .AND. GVO->GVO_VALINI <= nVlMerc .AND. GVO->GVO_VALFIN >= nVlMerc},"")
				dbGoTop()
				if !Eof()
					nVlSuframa := GVO->GVO_VALTAX
				EndIf
				dbClearFilter()
			EndIf

			dbSelectArea("GVN")
			dbSkip()
		EndDo
	EndIf

	dbSelectArea("GVN")
	dbClearFilter()

Return nVlSuframa

/*----------------------------------------------------
Função para validar se uma unidade de cálculo
possui diferentes tipos de aplicação de pedágio
cPedRom -> String com os RecNo's das tabelas de frete separados por vírgula
cUniCalc -> Número da unidade de cálculo apenas para informar no log
lReal -> Se a operação é real ou simulação, pois, na simulação não encerra o cálculo
----------------------------------------------------*/

Static Function VldAplicPedUC(cPedRom, cUniCalc, lReal)
	Local aAux
	Local nX
	Local aPedRom := {}
	Local cPed
	Local aAreaTCF := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->( GetArea() )

	If Empty(cPedRom)
		Return
	EndIf

	aAux := StrTokArr(cPedRom,",")

	For nX := 1 to Len(aAux)
		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
		GFEXFB_HGOTO(lTabTemp, cTRBTCF, 5, Val(aAux[nX])) //(cTRBTCF)->( dbGoTo(Val(aAux[nX])) )

		AAdd(aPedRom, Posicione("GV9", 1, xFilial("GV9") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB") + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG"), "GV9_PEDROM"))

	Next nX

	cPed := aPedRom[1]

	If AScan(aPedRom,{|x| x != cPed}) != 0

		If lReal
			AddToLog(CRLF + "    *** A Unidade de Cálculo " + cUniCalc + " possui Rotas com Negociações de valores Aplicação de Pedágio diferentes." + ;
			"O cálculo não será realizado!!!" + CRLF)
			AddErroCalc(cUniCalc, 15)
			lError := .T.
		Else
			AddToLog(CRLF + "    *** A Unidade de Cálculo " + cUniCalc + " possui Rotas com Negociações de valores Aplicação de Pedágio diferentes." + CRLF)
		EndIf

	EndIf

	GFEXFB_ARESTAREA(lTabTemp,aAreaTCF,5) //RestArea(aAreaTCF)

Return

/*----------------------------------------------------
Função que lista os possíveis erros do cálculo de frete
e retorna o problema e solução conforme o número do erro
passado por parâmetro. Pode se utilzar de parametros
como posicoes de array, usado na AddErroCalc, para mostrar
algum valor dinamico,ex:
valor do cálculo [1] ultrapassa o limite [2] parametrizado
----------------------------------------------------*/

Function GFECalcErr(nErr)
	Local aErr := {}

	Do Case
		Case nErr == 1
		aErr := { ;
		;//Problema
		"Parâmetro 'Emitente da Tabela de Provisão' (MV_EMIPRO) não foi definido ou não possui valor!", ;
		;//Solução
		"Para realizar gerar os Cálculos de Frete com finalidade exclusiva de provisionamento " + ;
		"o código do Emitente da Tabela de Frete a ser usada deve ser informado nos Parâmetros " + ;
		"do Módulo (ou pelo módulo Configurador, parâmetro MV_EMIPRO).", ;
		;//Alerta
		"";
		}
		Case nErr == 2
		aErr := { ;
		;//Problema
		"Parâmetro 'Tabela de Provisão' (MV_TABPRO) não foi definido ou não possui valor!", ;
		;//Solução
		"Para realizar gerar os Cálculos de Frete com finalidade exclusiva de provisionamento " + ;
		"o número da Tabela de Frete a ser usada deve ser informado nos Parâmetros do Módulo " + ;
		"(ou pelo módulo Configurador, parâmetro MV_TABPRO).", ;
		;//Alerta
		"";
		}
		Case nErr == 3
		aErr := { ;
		;//Problema
		"Parâmetro 'Negociação da Tabela de Provisão' (MV_NEGPRO) não foi definido ou não possui valor!", ;
		;//Solução
		"Para realizar gerar os Cálculos de Frete com finalidade exclusiva de provisionamento " + ;
		"o número da Negociação (da Tabela de Frete) a ser usada deve ser informado nos Parâmetros " + ;
		"do Módulo (ou pelo módulo Configurador, parâmetro MV_NEGPRO). ",  ;
		;//Alerta
		"";
		}
		Case nErr == 4
		aErr := { ;
		;//Problema
		"Nenhuma Unidade de Cálculo foi gerada, ou não há Classificação de Frete/Tipo de Operação para localizar a Tabela de Frete!", ;
		;//Solução
		"Nenhum Cálculo de Frete foi gerado para o Romaneio. Verifique se existem trechos " + ;
		"pagos pelo Embarcador nos Documentos de Carga do Romaneio e se o Tipo de Operação do Romaneio e a " + ;
		"Classificação de Frete do Romaneio (opcional) e dos Itens dos Documentos de Carga (obrigatórias) são válidos.", ;
		;//Alerta
		"";
		}
		Case nErr == 5
		aErr := { ;
		;//Problema
		"Não foi encontrada Tabela de Frete válida para a Unidade de Cálculo.", ;
		;//Solução
		"Verifique se o Transportador do Romaneio possui Tabelas de Frete e Negociações liberadas, " + ;
		"vigentes nesta data e compatíveis com o Tipo de Operação do Romaneio e Classificação de Frete do Romaneio " + ;
		"e/ou Itens dos Documentos de Carga.", ;
		;//Alerta
		"";
		}
		Case nErr == 6
		aErr := { ;
		;//Problema
		"Não foi encontrada Tabela de Frete válida para a Unidade de Cálculo.", ;
		;//Solução
		"Verifique se o Transportador do Romaneio possui Tabelas de Frete e Negociações liberadas, " + ;
		"vigentes nesta data e compatíveis com o Tipo de Operação do Romaneio e Classificação de Frete do Romaneio " + ;
		"e/ou Itens dos Documentos de Carga. Havendo Tabelas e Negociações válidas verifique se as Faixas ou Tipos de veículo " + ;
		"e as Rotas correspondentes a todas as origens e destinos do Romaneio estão cadastrados e se essas Rotas e " + ;
		"Faixas ou Tipos de Veículo possuem Tarifas informadas.", ;
		;//Alerta
		"";
		}
		Case nErr == 7
		aErr := { ;
		;//Problema
		"Não foi encontrada Tabela de Frete válida para a Unidade de Cálculo.", ;
		;//Solução
		"Verifique se o Transportador do Romaneio possui Tabelas de Frete e Negociações liberadas, " + ;
		"vigentes nesta data e compatíveis com o Tipo de Operação do Romaneio e Classificação de Frete do Romaneio " + ;
		"e/ou Itens dos Documentos de Carga.", ;
		;//Alerta
		"";
		}
		Case nErr == 8
		aErr := { ;
		;//Problema
		"Foi encontrada Tabela de Frete, mas não há Tarifas cadastradas.", ;
		;//Solução
		"Verifique se as Faixas ou Tipos de Veículo e as Rotas correspondentes a todas as origens " + ;
		"e destinos do Romaneio estão cadastrados e se essas Rotas e Faixas ou Tipos de Veículo possuem tarifas informadas.", ;
		;//Alerta
		"";
		}
		Case nErr == 9
		aErr := { ;
		;//Problema
		"Não foi encontrado componente 'Frete Unidade' para considerar a Maior Tarifa.", ;
		;//Solução
		"Verifique dentre as tarifas da Rota x Faixa ou Tipo de Veículo se há pelo menos um Componente de Frete " + ;
		"que calcula sobre o Peso da Carga (cadastro de Componentes de Frete). Esse tipo de Componente de Frete " + ;
		"é utilizado no cálculo dos fretes com Negociação do tipo 'Frete Viagem' com critério de cálculo que " + ;
		"considera a 'Maior Tarifa'.", ;
		;//Alerta
		"";
		}
		Case nErr == 10
		aErr := { ;
		;//Problema
		"Não foi encontrado componente 'Frete Unidade' para considerar a Maior Tarifa. ", ;
		;//Solução
		"Verifique dentre as tarifas da Rota x Faixa ou Tipo de Veículo se há pelo menos um Componente de Frete" + ;
		" que calcula sobre o Peso da Carga (cadastro de Componentes de Frete). Esse tipo de Componente de Frete " + ;
		"é utilizado no cálculo dos fretes com Negociação do tipo 'Frete Viagem' com critério de cálculo que considera a 'Maior Tarifa'.", ;
		;//Alerta
		"";
		}
		Case nErr == 11
		aErr := { ;
		;//Problema
		"Componente de Frete não cadastrado.", ;
		;//Solução
		"Verifique se há pelo menos um Componentes de Frete relacionado à(s) Negociação(ões) da(s) Tabela(s) de Frete do Transportador.", ;
		;//Alerta
		"";
		}
		Case nErr == 12
		aErr := { ;
		;//Problema
		"Não foi possível gravar as Unidades de Cálculo geradas. Um ou mais Cálculos de Frete " + ;
		"existentes para os Documentos de Carga não puderam ser eliminados. ", ;
		;//Solução
		"O recálculo do frete não foi realizado porque um ou mais cálculos gerados anteriormente para o Romaneio " + ;
		"já foram relacionados à Pré-fatura ou um ou mais Documentos de Carga do Romaneio já foram relacionados " + ;
		"a um Documento de Frete. Cancele a Pré-fatura e/ou desvincule o(s) Documento(s) de Carga do Romaneio " + ;
		"para que o sistema possa realizar o recálculo completo do Romaneio. ", ;
		;//Alerta
		"";
		}
		Case nErr == 13
		aErr := { ;
		;//Problema
		"Conversão entre as Unidades de Medida não cadastrada.", ;
		;//Solução
		"O fator de conversão da unidade de medida de quilogramas para a unidade de medida da faixa " + ;
		"ou dos componentes não foi encontrado. Verifique na Negociação quais são as Unidades de Medida da Faixa " + ;
		"e dos Componentes e cadastre o fator de conversão  manutenção de Conversão de Unidades de Medida. ", ;
		;//Alerta
		"";
		}
		Case nErr == 14
		aErr := { ;
		;//Problema
		"Componente de Frete não cadastrado.", ;
		;//Solução
		"Há pelo menos um componente informado nas Tarifas ou Negociações da Tabela de Frete que não foi encontrado. " + ;
		"Cadastre o Componente de Frete ou substitua-o por um Componente de Frete corretamente cadastrado.", ;
		;//Alerta
		"";
		}
		Case nErr == 15
		aErr := { ;
		;//Problema
		"Há Negociações de Frete selecionadas para as rotas com Aplicações de Pedágio diferentes.", ;
		;//Solução
		"Não é possível determinar qual critério de cálculo de pedágio considerar para a unidade de cálculo " + ;
		"pois há duas ou mais Negpciações com critérios distintos. Revise o cadastramento das Negociações da Tabela de Frete " + ;
		"para que tenham o mesmo critério de cálculo de pedágio.", ;
		;//Alerta
		"";
		}
		Case nErr == 16
		aErr := { ;
		;//Problema
		"Cálculo de valor [1] acima do valor limite de [2] com parametrização para desfazer o cálculo.", ;
		;//Solução
		"Verifique se os valores dos Documentos de Carga estão informados corretamente, assim como os valores das " + ;
		"tarifas da Tabela de Frete que podem causar um valor excessivo incorretamente.", ;
		;//Alerta
		"Valor [1] acima do valor limite de [2]";
		}
		Case nErr == 17
		aErr := { ;
		;//Problema
		"Romaneio de valor [1] acima do valor limite de [2] com parametrização para desfazer o cálculo.", ;
		;//Solução
		"Verifique se os valores dos Documentos de Carga estão informados corretamente, assim como os valores das " + ;
		"tarifas da Tabela de Frete que podem causar um valor excessivo incorretamente.", ;
		;//Alerta
		"Valor [1] acima do valor limite de [2]";
		}
		Case nErr == 18
		aErr := { ;
		;//Problema
		"Percentual do valor de cálculo em relação ao valor da carga [1]% acima do limite de [2]% com "+;
		"parametrização para desfazer o cálculo.", ;
		;//Solução
		"Verifique se os valores dos itens dos Documentos de Carga estão informados corretamente, assim como os valores das " + ;
		"tarifas da Tabela de Frete que podem causar um valor excessivo incorretamente.", ;
		;//Alerta
		"Percentual valor/carga de [1]% acima do valor limite de [2]%";
		}
		Case nErr == 19
		aErr := { ;
		;//Problema
		"Valor de cálculo em relação ao peso(ton) da carga [1] acima do limite de [2] com "+;
		"parametrização para desfazer o cálculo.", ;
		;//Solução
		"Verifique se os pesos dos itens dos Documentos de Carga estão informados corretamente, assim como os valores das " + ;
		"tarifas da Tabela de Frete que podem causar um valor excessivo incorretamente.", ;
		;//Alerta
		"Valor/peso(ton) de [1] acima do valor limite de [2]";
		}
		Case nErr == 20
		aErr := { ;
		;//Problema
		"", ;
		;//Solução
		"", ;
		;//Alerta
		"Possuí redespacho e o tipo de lotação da tabela de negociação é 3=Veículo Dedicado.";
		}
		Case nErr == 21
		aErr := { ;
		;//Problema
		"Há Negociações de Frete selecionadas com divergências entre [1]", ;
		;//Solução
		"Verifique se os Documentos de Carga deste Romaneio correspondem a Negociações " + ;
		"de Frete com Tipo de Lotação com Veículo Dedicado e critérios de negociação " + ;
		"diferentes (Cotas, Locação, Excedente). Classificações de Frete diferentes entre os itens dos Documentos "+;
		"de Carga direcionam a rotina à utilização de mais de uma Negociação durante o cálculo do frete", ;
		;//Alerta
		"";
		}
		Case nErr == 22
		aErr := { ;
		;//Problema
		"Componente de Frete não cadastrado", ;
		;//Solução
		"No Tipo da Ocorrência há Componentes de Serviço cadastrados " + ;
		"que não estão vinculados a Tabela de Frete", ;
		;//Alerta
		"";
		}
		Case nErr == 23
		aErr := { ;
		;//Problema
		"Quantidade de Serviço não foi informada", ;
		;//Solução
		"Para que o Componente de Frete de serviço seja calculado " + ;
		"é necessário que a Quantidade de Serviço seja informada na ocorrência", ;
		;//Alerta
		"";
		}
		Case nErr == 24
		aErr := { ;
		;//Problema
		"Componente de Frete não cadastrado", ;
		;//Solução
		"Verifique se há pelo menos um Componentes de Serviço relacionado à(s) Negociação(ões) da(s) Tabela(s) de Frete do Transportador.", ;
		;//Alerta
		"";
		}
		Case nErr == 25
		aErr := { ;
		;//Problema
		"Valor do cálculo esta zerado", ;
		;//Solução
		"Verifique se há valores relacionados aos componentes na tarifa da Tabela de Frete de todos os trechos.", ;
		;//Alerta
		"";
		}
		Case nErr == 26
		aErr := { ;
		;//Problema
		"O Documento está sendo calculado por outro usuário.", ;
		;//Solução
		"Tente novamente mais tarde.", ;
		;//Alerta
		"";
		}
		Case nErr == 27
		aErr := { ;
		;//Problema
		"Cálculo de frete não realizado por erro em outra Unidade de Cálculo.", ;
		;//Solução
		"Verifique os erros apontados nas Unidades de Cálculo.", ;
		;//Alerta
		"";
		}
	EndCase

	aErr[1] = "Erro (" + AllTrim(Str(nErr)) + ") - " + aErr[1]

Return aErr

/*----------------------------------------------------
Função que adiciona no array de erros dos cálculos
um array contendo o número do cálculo e o número do erro
relacionado, além de uma lista de informações para
serem adicionadas no texto do log.
----------------------------------------------------*/

Static Function AddErroCalc(cCalc, nErr, aRom, aVal, lAviso)
	Local nX
	Local cRom  := ""
	Local aAreaGWF := GWF->( GetArea() )
	Default aRom := {}
	Default aVal := {} //Valores para serem substituidos nos erros conhecidos, usar array com strings!
	Default lAviso := .F. // O padrão é um erro

	If ((Type("cTRBAGRU") == "C" .And. !Empty(cTRBAGRU)) .OR. (aAgrFrt != Nil)).And. !Empty(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))
		cRom := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")
	ElseIf ((Type("cTRBUNC") == "C" .And. !Empty(cTRBUNC)) .OR. (aTRBUNC2 != Nil)) .And. !Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU"))
		cRom := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU")
	ElseIf !Empty(aRom)

		If aRom[2] == "GWF"

			dbSelectArea("GWF")
			GWF->( dbSetOrder(1) )
			If GWF->( dbSeek(xFilial("GWF") + aRom[1]) )

				cRom := GWF->GWF_NRROM

			EndIf

		ElseIf aRom[2] == "GWN"

			cRom := aRom[1]

		EndIf

	EndIf

	cRom := PadR(cRom, 10)

	For nX := 1 to Len(aVal)
		Do Case
			Case ValType( aVal[nX]) == "N"
				aVal[nX] := cValTochar(aVal[nX])
			Case ValType( aVal[nX]) == "D"
				aVal[nX] := DTOS(aVal[nX])
		EndCase
	Next nX

	AAdd(aErroCalc, {cCalc, nErr, cRom, aVal, lAviso})

	RestArea(aAreaGWF)

Return Nil

/*----------------------------------------------------
Função que retorna todos os erros de um referido
----------------------------------------------------*/

Function GFERomErro(aErro, cRom)

	Local nI
	Local nY
	Local cMotCalc := ""
	Local aErr
	For nI := 1 To Len(aErro)
		If AllTrim(aErro[nI][3]) == cRom .And. aErro[nI][5] == .F.
			aErr:=GFECalcErr(aErro[nI][2])
			For nY:= 1 to Len(aErro[nI][4])
				aErr[1] := StrTran(aErr[1],"[" + cValToChar(nY) + "]",aErro[nI][4][nY])
			Next
			cMotCalc += aErr[1] + CRLF + "----" + CRLF
		EndIf
	Next

Return cMotCalc

/*----------------------------------------------------
Função de retorna o número de registros das tabelas
temporárias.
----------------------------------------------------*/

Function GFENumReg(cAliasTab)
	Local nNrReg := 0
	Local aAreaAnt := (cAliasTab)->(getArea())
	dbSelectArea(cAliasTab)
	dbGoTop()
	While !Eof()
		nNrReg++
		(cAliasTab)->(dbSkip())
	EndDo
	RestArea(aAreaAnt)
Return nNrReg

/*----------------------------------------------------
Função que posiciona, gera romaneio e dispara a rotina
de cálculo do romaneio para documentos do sentido entrada.
----------------------------------------------------*/
Function GFECalCAut()
	Local lRet 		 := .T.
	Local cNrRom 	 := GW1->GW1_NRROM
	Local aErros 	 := {}
	Local aRetRom 	 := {}
	Local lCalc 	 := .T.
	Local cChaveGW1	 := GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC
	Local cFili 	 := GW1->GW1_FILIAL
	Local cNrDoc 	 := GW1->GW1_NRDC
	Local cSerDoc 	 := GW1->GW1_SERDC
	Local cCarreg 	 := GW1->GW1_CARREG
	Local dDtImplGW1 := GW1->GW1_DTIMPL
	Local aAreaGV5 
	Local aAreaGW1 
	Local aAreaGWN 
	Local aAreaGWB 
	Local aAreaGWU 
	Local aAreaGW8
	Local nCont		:= 1
	Local lDtEntAut := .F.
	Local cBloqPF 	:= "2"
	Local cQuery
	Local nTimeCalc := 0
	Local cGFETrace := GFETraceCfg()
	Local lNFSaida  := .F.
	Local lCalcular := .T.
	Local cERPGFE := GetMv("MV_ERPGFE")	
	Private dDataCalc //Variavel necessaria para calculo de frete
	
	If Posicione("GV5", 1, xFilial("GV5") + GW1->GW1_CDTPDC, "GV5_SENTID") == "2"
		lNFSaida  := .T.
	EndIf

	dbSelectArea("GW1")
	//Declaração de uso de tabelas
	dbSelectArea("GV5")
	dbSelectArea("GV4")
	dbSelectArea("GW1")
	dbSelectArea("GWN")
	dbSelectArea("GWB")
	dbSelectArea("GWU")
	dbSelectArea("GW8")
	aAreaGV5 := GV5->(GetArea())
	aAreaGW1 := GW1->(GetArea())
	aAreaGWN := GWN->(GetArea())
	aAreaGWB := GWB->(GetArea())
	aAreaGWU := GWU->(GetArea())
	aAreaGW8 := GW8->(GetArea())

	GV5->(dbSetOrder(1))
	GV5->(dbSeek(xFilial("GV5") + GW1->GW1_CDTPDC))

	If !GFEVerCmpo( {"GV5_CALC","GV5_EMITPF","GV5_DTENAT","GW1_CALCAT","GV4_LBRMAT"})
		lRet := .F.
		GFETrace(cGFETrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(cNrDoc) + ", Carreg: " + AllTrim(cCarreg) + "]       ** Para utilizar a função de cálculo automático, faz-se necessário a atualização do pacote ou execução de update")
		aAdd(aErros,"Para utilizar a função de calculo automatico, faz-se necessário a atualizacao do pacote ou execucao de update")
	EndIf


	dbSelectArea("GW1")
	If lRet .And. !GW1->(Eof())	.And. (!Empty(GW1->GW1_CALCAT) .And. GW1->GW1_CALCAT != "1")
		lRet := .F.
		GFETraceVerbose(cGFETrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(cNrDoc) + ", Carreg: " + AllTrim(cCarreg) + "]       ** Situacao do calulo automatico deve ser 1=Calculo aut. pendente")
		aAdd(aErros,"Situação do cálulo automático deve ser 1=Cálculo aut. pendente")
	EndIf

	If lRet .And. !GW1->(Eof())	.And. !(GW1->GW1_SIT $ "1345") // pode ser que venha embarcado da integração
		lRet := .F.
		GFETrace(cGFETrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(cNrDoc) + ", Carreg: " + AllTrim(cCarreg) + "]       ** Situacao do Documento de Carga deve ser 1=Digitado;3=Liberado;4=embarcado;5=Entregue")
		aAdd(aErros,"Situação do Documento de Carga deve ser 1=Digitado;3=Liberado;4=embarcado;5=Entregue")
	EndIf

	If lRet .And. !GV5->(Eof())	.And. GV5->GV5_CALC != "2"
		lRet := .F.
		GFETraceVerbose(cGFETrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(cNrDoc) + ", Carreg: " + AllTrim(cCarreg) + "]       ** Tipo de documento de carga nao é 2=calculo automatico")
		aAdd(aErros,"Tipo de documento de carga não é 2=cálculo automático")
		RecLock("GW1", .F.)
		GW1->GW1_CALCAT := "0"
		MsUnlock("GW1")
	EndIf

	If lRet
		lDtEntAut := GV5->GV5_DTENAT == "1" 		
		If Empty(cNrRom)
			//Busca Romaneio de Documentos do mesmo carrregamento
			GW1->(dbSetOrder(14))
			If !Empty(cCarreg) .And. GW1->(dbSeek(cFili + cCarreg))
				While !GW1->(Eof()) .AND. ;
				GW1->GW1_FILIAL == cFili .AND. ;
				GW1->GW1_CARREG == cCarreg
					//Documento não deve ser o próprio que está sendo gerado/selecionado
					//Deve Estar embarcado
					//Deve possuir mesma data de criação do romaneio

					If cChaveGW1 != GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC
						If Empty(cNrRom) 																  .AND. ;
						((GW1->GW1_SIT == "4") .OR. (lDtEntAut .AND. GW1->GW1_SIT == "5")) 			  .AND. ;
						Posicione("GWN",1,GW1->GW1_FILIAL + GW1->GW1_NRROM,"GWN_DTIMPL") == dDtImplGW1 .AND. ;
						Posicione("GWN",1,GW1->GW1_FILIAL + GW1->GW1_NRROM,"GWN_CDTRP")  == Posicione("GWU",1,cChaveGW1,"GWU_CDTRP")

							cNrRom := GW1->GW1_NRROM
							Exit
						EndIf
					EndIf

					GW1->(dbSkip())
				EndDo
			EndIf
			RestArea(aAreaGW1)

			If Empty(cNrRom) //Gerar romaneio pois não encontrou pelo numero de carregamento
				aRetRom:= GFEA44NVR( cBloqPF )
				If aRetRom[1] == .T.
					cNrRom := aRetRom[2]
				Else
					For nCont := 1 To Len(aRetRom[3])
						aAdd(aErros, aRetRom[3][nCont])
					Next nCont
				EndIf
			EndIf
		EndIf
	EndIf


	If lRet .AND. lNFSaida
		// Verifica se todos os documentos de carga do carregamento estão liberados
		// - Integração Datasul x GFE
		// - Apenas para notas de saída
		// - Apenas se o existir número de Romaneio ou Carregamento
		
		If cERPGFE == "1"
			 If (!Empty(cNrRom) .OR. !Empty(cCarreg))
				cQuery := "SELECT COUNT(*) AS TOTAL_BLOQUEADOS FROM " + RetSQLName("GW1") + " GW1 WHERE GW1_FILIAL = '" + xFilial("GW1") + "' "
				
				If !Empty(cNrRom)
					cQuery += " AND GW1.GW1_NRROM = '" + cNrRom + "'"
				ElseIf !Empty(cCarreg)
					cQuery += " AND GW1.GW1_CARREG = '" + cCarreg + "'" 
				EndIf
				
				cQuery += " AND GW1.GW1_NRDC != '" + cNrDoc + "' AND GW1.GW1_SIT = '2' AND GW1.D_E_L_E_T_ = ''"
				cQuery := ChangeQuery(cQuery)
			
				cGW1Bloq := GetNextAlias()
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cGW1Bloq, .F., .T.)
			
				dbSelectArea(cGW1Bloq) 
				(cGW1Bloq)->( dbGoTop() )
				If !(cGW1Bloq)->(Eof())
					If (cGW1Bloq)->TOTAL_BLOQUEADOS > 0
						lCalcular := .F.
					EndIf
				EndIf
				
				(cGW1Bloq)->( dbCloseArea() )
			EndIf
		EndIf
			
		// Verifica se todos os documentos de carga da carga já foram integrados e faturados no OMS
		// - Integração OMS x GFE
		// - Integração Direta
		// - Carga do OMS como Integrar (MV_GFEI12)
		// - Apenas para notas de saída
		// - Apenas para os documentos de carga com Romaneio informado
		If cERPGFE == "2" .AND. !Empty(cNrRom)
			If SuperGetMV('MV_GFEI12',,'2') == "1" .AND. SuperGetMv("MV_INTGFE",.F.,.F.) .AND. SuperGetMv("MV_INTGFE2",.F.,"2") $ "1S"
				lCalcular := UltDocCargaOMS(cGFETrace)
			EndIf
		EndIf
	EndIf


	If lRet
		If !Empty(cNrRom)
			cBloqPF := If( (GV5->GV5_EMITPF == "1" .Or. Empty(GV5->GV5_EMITPF)), "2", "1")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(cFili + cNrRom) )
				RecLock ("GWN", .F.)
				GWN->GWN_BLOQPF := cBloqPF // Indica bloqueio de préfatura
				GWN->(MsUnlock())
			EndIf

			RecLock("GW1",.F.)
			GW1->GW1_NRROM := cNrRom
			If GW1->GW1_SIT != "5"
				GW1->GW1_SIT := "4"	
			EndIf
			GW1->(MsUnlock())

			// Se todos os documentos de carga do carregamento estiverem liberados, realiza o cálculo de frete
			If lCalcular
				GFE50LbRom() // Verificar e liberar romaneio
				If cGFETrace == "1"
					nTimeCalc := SECONDS()
				EndIf

				lCalc := GFE050CALC(.F.) // Calcula!

				GFETrace(cGFETrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(cNrDoc) + ;
																	  ", Serie: " + AllTrim(cSerDoc) + ;
																	  ", Romaneio: " + AllTrim(cNrRom) + ;
																	  IIf(!Empty(cCarreg), ", Carregamento: " + AllTrim(cCarreg), "") + ;
																	  "] [Tempo de calculo: " + PrintElapsed(nTimeCalc) + "]")
				RestArea(aAreaGW1)

				aAreaGW1 := GW1->(GetArea())

				GW1->(dbSetOrder(14))
				If !Empty(cCarreg) .And. GW1->(dbSeek(cFili + cCarreg))
					While !GW1->(Eof()) .AND. ;
						   GW1->GW1_FILIAL == cFili 	.AND. ;
						   GW1->GW1_CARREG == cCarreg

						If GW1->GW1_SIT != "2"
							RecLock("GW1",.F.)
								If lCalc == .T.
									GW1->GW1_CALCAT := "2" // Sucesso no cálculo do romaneio
								Else
									GW1->GW1_CALCAT := "3" // Falha no cálculo do romaneio
								EndIf
							GW1->(MsUnlock())
						EndIf

						GW1->(dbSkip())
					EndDo
				Else
					RecLock("GW1",.F.)
					If lCalc == .T.
						GW1->GW1_CALCAT := "2" // Sucesso no cálculo do romaneio
					Else
						GW1->GW1_CALCAT := "3" // Falha no cálculo do romaneio
					EndIf
					GW1->(MsUnlock())				
				EndIf
				RestArea(aAreaGW1)
			Else
				aAdd(aErros,"Todos os documentos de carga devem estar desbloqueados para realizar o cálculo automático.")			
			EndIf
		Else
			RecLock("GW1",.F.)
			GW1->GW1_CALCAT := "4" // Sem Sucesso na geração/vinculo do romaneio ao documento			
			GW1->(MsUnlock())
		EndIf
	EndIf

	RestArea(aAreaGV5)
	RestArea(aAreaGW1)
	RestArea(aAreaGWN)
	RestArea(aAreaGWB)
	RestArea(aAreaGWU)
	RestArea(aAreaGW8)
Return {lRet,cNrRom,aErros}


/*----------------------------------------------------------------------------
PrintElapsed
Retorna o tempo decorrido com base em um tempo inicial e o tempo atual
----------------------------------------------------------------------------*/
Static Function PrintElapsed(nTempoIni)
	Local nTempoTotal
	Local cRet := ""

	nTempoTotal := SECONDS() - nTempoIni

	If nTempoTotal > 60
		cRet := cValToChar(NoRound(nTempoTotal / 60, 1)) + " Minutos"
	Else
		cRet := cValToChar(NoRound(nTempoTotal, 1)) + " Segundos"
	EndIf

Return(cRet)



/*----------------------------------------------------------------------------
{Protheus.doc} UltDocCargaOMS
Integração OMS x GFE
Verifica se todos os documentos do OMS foram integrados no GFE, verificando
se a carga já foi faturada.

Função utilizada para executar o cálculo automático apenas quando o documento
integrado for o último da carga.

Retorno:
	A função retornará 'false' apenas quando for encontrado todos os registros
	necessários para a verificação da carga (DAK).
	Caso falhe em achar algum registro fundamental para a verificação, por exemplo, 
	o código do Cliente ou o registro com o relacionamento da carga e documentos (DAI)
	a função retornará 'true'.


@author  Israel Alcantara Possoli
@since   02/07/2015
@version 1.0
----------------------------------------------------------------------------*/
Static Function UltDocCargaOMS(cTrace)
	Local lNumProp := SuperGetMv("MV_EMITMP") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
	Local cClient
	Local cLoja
	Local cCGCDest
	Local cCodCarga := ""
	Local cSeqCarga := ""
	Local cQuery
	Default cTrace	:= "0"
	
	If lNumProp
		dbSelectArea("GU3")
		dbSetOrder(1)
		If dbSeek(xFilial("GU3") + GW1->GW1_CDDEST)
			cClient := GU3->GU3_CDERP
			cLoja	:= GU3->GU3_CDCERP
		Else
			GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Emitente não encontrado com o código: " + GW1->GW1_CDDEST)
			Return(.T.)
		EndIf
	Else
		cCGCDest := POSICIONE("GU3", 1, xFilial("GU3") + GW1->GW1_CDDEST, "GU3_IDFED")
		
		dbSelectArea("SA1")
		dbSetOrder(3)
		
		If dbSeek(xFilial("SA1") + cCGCDest)
			cClient	:= SA1->A1_COD
			cLoja	:= SA1->A1_LOJA
		Else
			GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Cliente não encontrado com o CNPJ/CPF: " + cCGCDest)
			Return(.T.)
		EndIf
	EndIf
	
	If Empty(cClient)
		GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Codigo da loja nao informado no cadastro de emitente do GFE. Emitente:  " + GW1->GW1_CDDEST)
		Return(.T.)
	EndIf

	// Busca o código da Carga com base no documento de carga selecionado	
	cQuery := "SELECT DAI_COD, DAI_SEQCAR FROM " + RetSQLName("DAI") + " DAI"
	cQuery += " WHERE DAI_FILIAL = '" + GW1->GW1_FILIAL + "' AND DAI_NFISCA = '" + GW1->GW1_NRDC + "' AND DAI_SERIE = '" + GW1->GW1_SERDC + "' AND DAI_CLIENT = '" + cClient + "' AND DAI_LOJA = '" + cLoja + "'"
	cQuery += " AND DAI.D_E_L_E_T_ = ''"
	cQuery := ChangeQuery(cQuery)
	
	cAliasDAI := GetNextAlias()
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDAI, .F., .T.)
	
	dbSelectArea(cAliasDAI)
	(cAliasDAI)->( dbGoTop() )
	If !(cAliasDAI)->(Eof())
		cCodCarga := (cAliasDAI)->DAI_COD
		cSeqCarga := (cAliasDAI)->DAI_SEQCAR
	Else
		GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Codigo da carga não encontrado com base no documento de carga.")
		
		Return(.T.)
	EndIf
	
	(cAliasDAI)->( dbCloseArea() )
	
	dbSelectArea("DAK")
	If DAK->( FieldPos("DAK_FEZNF") ) > 0
		// Busca a carga relacionada ao romaneio
		cQuery := "SELECT DAK_FEZNF FROM " + RetSQLName("DAK") + " DAK"
		cQuery += " WHERE DAK_FILIAL = '" + GW1->GW1_FILIAL + "' AND DAK_COD = '" + cCodCarga + "' AND DAK_SEQCAR = '" + cSeqCarga + "'"
		cQuery += " AND DAK.D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
		
		cAliasDAI := GetNextAlias()
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDAI, .F., .T.)
		
		dbSelectArea(cAliasDAI)
		(cAliasDAI)->( dbGoTop() )
		If !(cAliasDAI)->(Eof())
			// Verifica se a carga está faturada
			If (cAliasDAI)->DAK_FEZNF != "1"
				GFETraceVerbose(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + ", Romaneio: " + AllTrim(GW1->GW1_NRROM) + "] [SKIP] ** Carga nao foi faturada totalmente, documento deve ser o ultimo da integracao. Filial: " + GW1->GW1_FILIAL + ", Carga: " + AllTrim(cCodCarga) + ", Seq: " + AllTrim(cSeqCarga))
				Return(.F.)
			Else
				Return(.T.)
			EndIf
		Else
			GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Carga nao encontrada. Filial: " + GW1->GW1_FILIAL + ", Cod: " + AllTrim(cCodCarga) + ", Seq: " + AllTrim(cSeqCarga))
			
			Return(.T.)
		EndIf	
	Else
		cQuery := "SELECT DAI_FILIAL,DAI_NFISCA,DAI_SERIE,DAI_CLIENT,DAI_LOJA,DAI_SEQUEN FROM " + RetSQLName("DAI") + " DAI"
		cQuery += " WHERE DAI_FILIAL = '" + GW1->GW1_FILIAL + "' AND DAI_COD = '" + cCodCarga + "' AND DAI_SEQCAR = '" + cSeqCarga + "'"
		cQuery += " AND DAI.D_E_L_E_T_ = '' ORDER BY DAI_SEQUEN DESC"
		cQuery := ChangeQuery(cQuery)
		
		cAliasDAI := GetNextAlias()
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDAI, .F., .T.)
		
		dbSelectArea(cAliasDAI)
		(cAliasDAI)->( dbGoTop() )
		If !(cAliasDAI)->(Eof())
			// Verifica se o documento de carga é o último da carga		
			If AllTrim(GW1->GW1_NRDC) != AllTrim((cAliasDAI)->DAI_NFISCA) .OR. AllTrim(GW1->GW1_SERDC) != AllTrim((cAliasDAI)->DAI_SERIE)
				GFETraceVerbose(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [SKIP] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Documento de carga nao e o ultimo da carga.")
				Return(.F.)	
			EndIf
		Else
			GFETraceErro(cTrace, "[GFEXFUNB] [CALCULO AUTOMATICO] [SKIP] [Doc: " + AllTrim(GW1->GW1_NRDC) + ", Serie: " + AllTrim(GW1->GW1_SERDC) + "] ** Ultima nota da carga não encontrada. Filial: " + GW1->GW1_FILIAL + ", Cod: " + AllTrim(cCodCarga) + ", Seq: " + AllTrim(cSeqCarga))
			
			Return(.T.)
		EndIf
		
	EndIf
	
	(cAliasDAI)->( dbCloseArea() )
		
Return(.T.)


/*
Função GFEVerCmpo verifica se determinados campos existem nas tabelas padrão
Utilizar com cautela
*/
Function GFEVerCmpo(aCampos)
	Local lRet := .T.
	Local nCount := 1
	Local nPos := 0
	If Len(aCampos) == 0
		Return .F.
	End If

	For nCount := 1 To Len(aCampos)
		If SUBSTR(aCampos[nCount],4,1) != "_"
			Return .F.
		EndIf
		If Empty( &(SUBSTR(aCampos[nCount],1,3)+"->(FieldPos('"+aCampos[nCount]+"'))" ) )
			Return .F.
		EndIf
	Next nCount
Return lRet

/*----------------------------------------------------------------------------
{Protheus.doc} GFEVlrMaxVld
Verifica se os valores dos cálculos ultrapassam os valores limite
dos parâmetros de auditoria antecipada

Uso: GFEVlrMaxVld()



@sample GFEVlrMaxVld()
@return // O retorno é concatenado, se tiver um alerta pelo peso e um desfazer pelo total do calcul: "35" ou desafazer pelo calculo, carga e peso : "567"
"0" //tudo certo ou sem verificação
"1" // Alerta pelo valor total do calculo
"2" // Alerta pelo valor do frete pela carga
"3" // Alerta pelo valor do frete pelo peso
"4" // Alerta pelo valor total do romaneio
"5" // Desfazer pelo valor total do calculo
"6" // Desfazer pelo valor do frete pela carga
"7" // Desfazer pelo valor do frete pelo peso
"8" // Desfazer pelo valor total do romaneio

@author Siegklenes.Beulke
@since 28/08/2013
@version 1.0
----------------------------------------------------------------------------*/
Static Function GFEVlrMaxVld()
	Local nVlrCalc 	 := 0
	Local nVlrTes		 := 0
	Local cRetorno 	 := ""
	Local nTotValCrg := 0
	Local nTotPesCrg := 0
	Local nTotRom 	 := 0
	Local aAreaTCF 	 := GFEXFB_9GETAREA(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(GetArea())
	Local aAreaUNC	 := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(GetArea())
	Local aAreaAGR	 := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->(GetArea())
	Local lDesfazer  := .F.

	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->( dbSetOrder(1) )
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->( dbGoTop() )
	AddToLog(CRLF +"# Verificação dos limites de cálculo " + CRLF)
	If SuperGetMv("MV_GFELAC1",.F.,"0") $ "12" .Or. SuperGetMv("MV_GFELAC2",.F.,"0") $ "12";
	.Or. SuperGetMv("MV_GFELAC3",.F.,"0") $ "12" .Or. SuperGetMv("MV_GFELAC4",.F.,"0") $ "12"


		While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //(cTRBAGRU)->(Eof())
			AddToLog(CRLF +"## Verificando " + IIf(lSimulacao,"agrupador ", "romaneio ") + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"))  + CRLF)
			nTotRom := 0

			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
			GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //(cTRBUNC)->( dbSetOrder(2) )
			GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")}) //(cTRBUNC)->( dbSeek(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) )

			While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6) .And. ;
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU") == GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")

				nVlrCalc := GFETotFret(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"))

				If SuperGetMv("MV_GFELAC2",.F.,"0") $ "12";
				.And. nVlrCalc > 0  .And. nVlrCalc > SuperGetMv("MV_GFELIM2",.F.,999999.99)

					If SuperGetMv("MV_GFELAC2",.F.,"0") == "1"
						cRetorno += "1"
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 16,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrCalc,"@E 999,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99"))},.T.)
						AddToLog(CRLF +"  Alerta: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor " + AllTrim(Transform(nVlrCalc,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99")) + CRLF)
					Else
						cRetorno += "5"
						lDesfazer := .T.
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 16,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrCalc,"@E 999,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99"))},.F.)
						AddToLog( CRLF +"  Erro: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor " + AllTrim(Transform(nVlrCalc,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99")) + CRLF + "  Cálculo Desfeito..." + CRLF )
					EndIf
				ElseIf SuperGetMv("MV_GFELAC2",.F.,"0") == "0" .And. nVlrCalc > 0  .And. nVlrCalc > SuperGetMv("MV_GFELIM2",.F.,999999.99)
					AddToLog(CRLF + "  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor " + AllTrim(Transform(nVlrCalc,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99")) + CRLF + "  Nenhuma ação foi tomada..." + CRLF )
				Else
					AddToLog(CRLF +"  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor " + AllTrim(Transform(nVlrCalc,"@E 999,999.99")) + " dentro do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM2",.F.,999999.99),"@E 999,999.99")) +  CRLF)
				EndIf

				GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //(cTRBTCF)->(dbSetOrder(1))
				GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")}) //(cTRBTCF)->(dbSeek((cTRBUNC)->NRCALC))

				While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") ==GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
					nTotValCrg += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR")
					nTotPesCrg += GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR")
					GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
				EndDo

				If SuperGetMv("MV_GFELAC3",.F.,"0") $ "12" ;
				.And. nTotValCrg > 0  .And. (nVlrTes:=(nVlrCalc/nTotValCrg)*100) > SuperGetMv("MV_GFELIM3",.F.,9999.99)

					If SuperGetMv("MV_GFELAC3",.F.,"0") == "1"
						cRetorno += "2"
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 18,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrTes,"@E 9,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99"))},.T.)
						AddToLog(CRLF +"  Alerta: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de percentual valor frete/valor carga " + AllTrim(Transform(nVlrTes,"@E 9,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99")) + CRLF )
					Else
						cRetorno += "6"
						lDesfazer := .T.
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 18,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrTes,"@E 9,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99"))})
						AddToLog( CRLF +"  Erro: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de percentual valor frete/valor carga " + AllTrim(Transform(nVlrTes,"@E 9,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99")) + CRLF + "  Cálculo Desfeito..." + CRLF )
					EndIf
				ElseIf 	SuperGetMv("MV_GFELAC3",.F.,"0") == "0" .And. nTotValCrg > 0  .And. (nVlrTes:=(nVlrCalc/nTotValCrg)*100) > SuperGetMv("MV_GFELIM3",.F.,9999.99)
					AddToLog(CRLF + "  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de percentual valor frete/valor carga " + AllTrim(Transform(nVlrTes,"@E 9,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99")) + CRLF + "  Nenhuma ação foi tomada..." + CRLF )
				Else
					AddToLog(CRLF + "  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de percentual valor frete/valor carga " + AllTrim(Transform(nVlrTes,"@E 9,999.99")) + " dentro do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM3",.F.,9999.99),"@E 9,999.99")) + CRLF)
				EndIf
				nTotValCrg := 0
				If SuperGetMv("MV_GFELAC4",.F.,"0") $ "12" ;
				.And. nTotPesCrg >0 .And. (nVlrTes:=(nVlrCalc/(nTotPesCrg/1000))) > SuperGetMv("MV_GFELIM4",.F.,9999.999)

					If SuperGetMv("MV_GFELAC4",.F.,"0") == "1"
						cRetorno += "3"
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 19,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrTes,"@E 9,999.999")),AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999"))},.T.)
						AddToLog(CRLF +"  Alerta: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor frete/peso(ton) " + AllTrim(Transform(nVlrTes,"@E 9,999.999")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999")) + CRLF )
					Else
						cRetorno += "7"
						lDesfazer := .T.
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC"), 19,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nVlrTes,"@E 9,999.999")),AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999"))})
						AddToLog(CRLF + "  Erro: Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor frete/peso(ton) " + AllTrim(Transform(nVlrTes,"@E 9,999.999")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999")) + CRLF + "  Cálculo Desfeito..." + CRLF )
					EndIf
				ElseIf SuperGetMv("MV_GFELAC4",.F.,"0") == "0" .And. nTotPesCrg >0 .And. (nVlrTes:=(nVlrCalc/(nTotPesCrg/1000))) > SuperGetMv("MV_GFELIM4",.F.,9999.999)
					AddToLog(CRLF +"  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor frete/peso(ton) " + AllTrim(Transform(nVlrTes,"@E 9,999.999")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999")) + CRLF + "  Nenhuma ação foi tomada..." + CRLF )
				Else
					AddToLog(CRLF +"  Cálculo " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")) +" de valor frete/peso(ton) " + AllTrim(Transform(nVlrTes,"@E 9,999.999")) + " dentro do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM4",.F.,9999.999),"@E 9,999.999")) + CRLF )
				EndIf
				nTotPesCrg := 0
				nTotRom += nVlrCalc
				GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->( dbSkip() )

			EndDo

			If SuperGetMv("MV_GFELAC1",.F.,"0") $ "12" ;
			.And. nTotRom > 0 .And. nTotRom > SuperGetMv("MV_GFELIM1",.F.,999999.99)
				If SuperGetMv("MV_GFELAC1",.F.,"0") == "1"
					cRetorno += "4"
					AddErroCalc("", 17,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nTotRom,"@E 999,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99"))},.T.)
					AddToLog(CRLF +"  Alerta: " + IIf(lSimulacao,"Agrupador ", "Romaneio ") + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) +" de valor frete " + AllTrim(Transform(nTotRom,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99")) + CRLF )
				Else
					cRetorno += "8"
					lDesfazer := .T.
					AddErroCalc("", 17,{GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU"),"GWN"},{AllTrim(Transform(nTotRom,"@E 999,999.99")),AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99"))})
					AddToLog( CRLF +"  Erro: " + IIf(lSimulacao,"Agrupador ", "Romaneio ") + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) +" de valor frete " + AllTrim(Transform(nTotRom,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99")) + CRLF + "  Cálculo Desfeito..." + CRLF )
				EndIf
			ElseIf SuperGetMv("MV_GFELAC1",.F.,"0") == "0" .And. nTotRom > 0 .And. nTotRom > SuperGetMv("MV_GFELIM1",.F.,999999.99)
				AddToLog(CRLF + IIf(lSimulacao,"  Agrupador ", "  Romaneio ") + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) +" de valor frete " + AllTrim(Transform(nTotRom,"@E 999,999.99")) + " acima do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99")) + CRLF + "  Nenhuma ação foi tomada..." + CRLF )
			Else
				AddToLog(CRLF +IIf(lSimulacao,"  Agrupador ", "  Romaneio ") + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) +" de valor frete " + AllTrim(Transform(nTotRom,"@E 999,999.99")) + " dentro do limite parametrizado " + AllTrim(Transform(SuperGetMv("MV_GFELIM1",.F.,999999.99),"@E 999,999.99")) + CRLF )
			EndIf

			GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //(cTRBAGRU)->(dbSkip())
		EndDo
	Else
		AddToLog(CRLF +" Nenhuma ação identificada, verificação ignorada..." + CRLF)
	EndIf

	If cRetorno == ""
		cRetorno:= "0"
	EndIf
	AddToLog(CRLF +"# Fim da Verificação dos limites de cálculo " + CRLF)

	GFEXFB_ARESTAREA(lTabTemp,aAreaTCF,5) //RestArea(aAreaTCF)
	GFEXFB_ARESTAREA(lTabTemp,aAreaUNC,6) //RestArea(aAreaUNC)
	GFEXFB_ARESTAREA(lTabTemp,aAreaAGR,0) //RestArea(aAreaAGR)
Return cRetorno //fim GFEVlrMaxVld

// Verifica se o update passado como parametro foi aplicado
Function GFEVerComp(cUpdate,cMensagem)
	dbSelectArea("GW0")
	GW0->(dbSetOrder(1))

	If !GW0->(dbSeek(Space(TamSX3("GW0_FILIAL")[1])+PadR("GFEUMAN", 20)+cUpdate)) .And. !GW0->(dbSeek(Space(TamSX3("GW0_FILIAL")[1])+PadR("GFEUDES", 20)+cUpdate))
		If cMensagem!= Nil .And. !Empty(cMensagem)
			MsgStop( cMensagem )
		EndIf
		Return .F.
	Else
		Return .T.
	EndIf
Return


/*----------------------------------------------------------------------------
{Protheus.doc} GetQuery
//Função que gera a query para ser executada no sql, lGenerica = .T.
busca negociações genericas, lGenerica = .F. é necessario uma negociação exata a classifica/tipo de operação


@author Jorge Valcanaia
@since 12/12/2013
@version 1.0
----------------------------------------------------------------------------*/
Static Function GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , cCdTrp , cCdClFr , cCdTpOp , lGenerica, lTabNor, aQryPar)
	Local cQryCon := ""

	Default lGenerica := .F.
	Default aQryPar   := {.F.,; // REALIZA FILTROS ADICIONAIS - PERFORMANCE MELHORADA
							'', ; // CIDADE ORIGEM
							'', ; // CIDADE DESTINO
							.F.,; // .T. Utiliza Região GW1 / .F. Utiliza GV8
							'', ; //  
							'', ; // cGW1FILIAL 
							'', ; // cGW1CDTPDC 
							'', ; // cGW1EMISDC
							'', ; // cGW1SERDC 
							''  } // cGW1NRDC

	AddToLog("      #Dados Localização Tabela de Frete" + CRLF)
	AddToLog(      " #Tipo Operação:" + cCdTpOp)
	AddToLog(      " #Classificação Frete:" + cCdClFr)

	cQryCon := " SELECT "
	cQryCon += " GVA.GVA_EMIVIN,"
	cQryCon += " GVA.GVA_TABVIN,"
	cQryCon += " GVA.GVA_CDEMIT,"
	cQryCon += " GVA.GVA_NRTAB,"
	cQryCon += " GV9.GV9_DTVALF,"
	cQryCon += " GV9.GV9_NRNEG,"
	cQryCon += " GV9.GV9_CDCLFR,"
	cQryCon += " GV9.GV9_CDTPOP,"
	cQryCon += " GV9.GV9_DTVALI,"
	cQryCon += " GV9.GV9_DTVALF,"
	cQryCon += " GV9.GV9_ATRFAI,"
	cQryCon += " GV9.GV9_QTKGM3,"
	cQryCon += " GV9.GV9_UNIFAI,"
	cQryCon += " GV9.GV9_TPLOTA,"
	cQryCon += " GV8.GV8_NRROTA"

	IF aQryPar[1] = .T.
		If lTabNor
			cQryCon += " , 	   '1' AS NOR_VIN, "
		Else
			cQryCon += " , 	   '2' AS NOR_VIN, "
		EndIf
		
		cQryCon += " GV8.GV8_TPORIG, GV8.GV8_TPDEST, GV8.GV8_NRCIOR, GV8.GV8_NRCIDS, "
		cQryCon += " GU7ORI.GU7_CDUF, GU7ORI.GU7_CDPAIS, GV8.GV8_CDUFOR, GV8.GV8_CDPAOR, "
		cQryCon += " GU7DES.GU7_CDUF, GU7DES.GU7_CDPAIS, GV8.GV8_CDUFDS, GV8.GV8_CDPADS, "
		cQryCon += " GV8.GV8_DSTORI,  GV8.GV8_DSTORF,    GV8.GV8_NRREOR, GV8.GV8_CDREM, "
		cQryCon += " GV8.GV8_DSTDEI,  GV8.GV8_DSTDEF,    GV8.GV8_NRREDS, GV8.GV8_CDDEST, "
		cQryCon += " GV8.GV8_DUPSEN, "
		cQryCon += " ISNULL(GU9ORI.GU9_SIT,'') AS GU9_SIT, ISNULL(GU9ORI.GU9_NMREG,'') AS GU9_NMREG, "
		cQryCon += " GU3DES.GU3_NMEMIT, GU3DES.GU3_NRCID, GU3ORI.GU3_NMEMIT AS GU3_NMEMITORI, "
		cQryCon += " ISNULL(GU9DES.GU9_NMREG,'') AS GU9_NMREGDS, "
		cQryCon += " CASE "
		//cQryCon += " 	WHEN EXISTS(SELECT GUA.GUA_FILIAL  "
		cQryCon += " 	WHEN (SELECT COUNT(GUA.GUA_FILIAL)  "
		cQryCon += " 		    FROM "+RetSQLName("GUA")+" GUA  "
		cQryCon += " 			JOIN "+RetSQLName("GU9")+" GU9 ON (GU9.GU9_NRREG = GUA.GUA_NRREG) "
		//cQryCon += " 			JOIN "+RetSQLName("GV8")+" GV81 ON GV9.GV9_CDEMIT = GV81.GV8_CDEMIT AND GV9.GV9_NRTAB = GV81.GV8_NRTAB AND GV9.GV9_NRNEG = GV81.GV8_NRNEG "
		cQryCon += " 		   WHERE GUA.GUA_FILIAL = '"+xFilial("GUA")+"' "
		cQryCon += " 		     AND GU9.GU9_FILIAL = '"+xFilial("GU9")+"' "
		cQryCon += "			 AND GUA.D_E_L_E_T_ <> '*' "
		cQryCon += "			 AND GU9.D_E_L_E_T_ <> '*' "
		//cQryCon += "			 AND GV81.D_E_L_E_T_ <> '*' "
		cQryCon += " 			 AND GU9.GU9_SIT = '1' "
		//cQryCon += " 		     AND GUA.GUA_NRREG = GV81.GV8_NRREOR "
		//cQryCon += "			 AND (GUA.GUA_NRCID = '"+aQryPar[2]+"' OR (GV81.GV8_DUPSEN = '1' AND GUA.GUA_NRCID = '"+aQryPar[3]+"') "
		cQryCon += " 		     AND GUA.GUA_NRREG = GV8.GV8_NRREOR "
		cQryCon += "			 AND (GUA.GUA_NRCID = '"+aQryPar[2]+"' OR (GV8.GV8_DUPSEN = '1' AND GUA.GUA_NRCID = '"+aQryPar[3]+"') "
		//		cQryCon += "					 ))  "
		cQryCon += "					 )) > 0 "
		cQryCon += " 		 THEN 1 ELSE 0 "
		cQryCon += " END AS REG_ORI, "

		cQryCon += " (CASE GV8.GV8_TPDEST " // DESTINO
		cQryCon += " WHEN '3' THEN " // REGIAO
		cQryCon += "    CASE "
		//cQryCon += " 		WHEN EXISTS(SELECT GUA.GUA_FILIAL "
		cQryCon += " 		WHEN (SELECT COUNT(GUA.GUA_FILIAL) "
		cQryCon += " 			    FROM "+RetSQLName("GUA")+" GUA " 
		cQryCon += " 				JOIN "+RetSQLName("GU9")+" GU9 ON (GU9.GU9_NRREG = GUA.GUA_NRREG) "
		cQryCon += " 			   WHERE GUA.GUA_FILIAL = '"+xFilial("GUA")+"' "
		cQryCon += " 			     AND GU9.GU9_FILIAL = '"+xFilial("GU9")+"' "
		cQryCon += " 				 AND GU9.D_E_L_E_T_ <> '*' "
		cQryCon += " 				 AND GUA.D_E_L_E_T_ <> '*' "
		cQryCon += " 				 AND GU9.GU9_SIT = '1' "
		IF aQryPar[4]
			cQryCon += " 			     AND GUA.GUA_NRREG =  '" +aQryPar[5]+ "' "
		Else
			cQryCon += " 			     AND GUA.GUA_NRREG = GV8.GV8_NRREDS "
		EndIf
		//cQryCon += " 				 AND GUA.GUA_NRCID = '"+aQryPar[2]+"') "
		cQryCon += " 				 AND GUA.GUA_NRCID = '"+aQryPar[2]+"') > 0 "
		cQryCon += " 			 THEN 1 ELSE 0 "
		cQryCon += "    END "
		cQryCon += " ELSE 0 "
		cQryCon += " END) AS REG_DEST1, "

		cQryCon += " (CASE GV8.GV8_TPDEST " // DESTINO
		cQryCon += " WHEN '3' THEN " // REGIAO
		cQryCon += "    CASE "
		//cQryCon += " 		WHEN EXISTS(SELECT GUA.GUA_FILIAL "
		cQryCon += " 		WHEN (SELECT COUNT(GUA.GUA_FILIAL) "
		cQryCon += " 			    FROM "+RetSQLName("GUA")+" GUA " 
		cQryCon += " 				JOIN "+RetSQLName("GU9")+" GU9 ON (GU9.GU9_NRREG = GUA.GUA_NRREG) "
		cQryCon += " 			   WHERE GUA.GUA_FILIAL = '"+xFilial("GUA")+"' "
		cQryCon += " 			     AND GU9.GU9_FILIAL = '"+xFilial("GU9")+"' "
		cQryCon += " 				 AND GU9.D_E_L_E_T_ <> '*' "
		cQryCon += " 				 AND GUA.D_E_L_E_T_ <> '*' "
		cQryCon += " 				 AND GU9.GU9_SIT = '1' "
		IF aQryPar[4]
			cQryCon += " 			     AND GUA.GUA_NRREG =  '" +aQryPar[5]+ "' "
		Else
			cQryCon += " 			     AND GUA.GUA_NRREG = GV8.GV8_NRREDS "
		EndIf
		//cQryCon += " 				 AND GUA.GUA_NRCID = '"+aQryPar[3]+"') "
		cQryCon += " 				 AND GUA.GUA_NRCID = '"+aQryPar[3]+"') > 0 "
		cQryCon += " 			 THEN 1 ELSE 0 "
		cQryCon += "    END "
		cQryCon += " ELSE 0 "
		cQryCon += " END) AS REG_DEST2, "
		cQryCon += " ISNULL(GWU.GWU_CDTRP,'') AS GWU_CDTRP, ISNULL(GU3GWU.GU3_CEP,'') AS GU3_CEP "

	EndIf

	cQryCon += " FROM "+RetSQLName("GVA")+" GVA"
	If lTabNor
		cQryCon += " JOIN "+RetSQLName("GV9")+" GV9 ON GVA.GVA_CDEMIT = GV9.GV9_CDEMIT AND GVA.GVA_NRTAB = GV9.GV9_NRTAB"
	Else
		cQryCon += " JOIN "+RetSQLName("GV9")+" GV9 ON GVA.GVA_EMIVIN = GV9.GV9_CDEMIT AND GVA.GVA_TABVIN = GV9.GV9_NRTAB"
	EndIf
	cQryCon += " JOIN "+RetSQLName("GV8")+" GV8 ON GV9.GV9_CDEMIT = GV8.GV8_CDEMIT AND GV9.GV9_NRTAB = GV8.GV8_NRTAB AND GV9.GV9_NRNEG = GV8.GV8_NRNEG"

	IF aQryPar[1] = .T.
		cQryCon += " LEFT JOIN "+RetSQLName("GU7")+" GU7ORI ON GU7ORI.GU7_NRCID  = '"+aQryPar[2]+"' AND GU7ORI.GU7_FILIAL = '"+xFilial("GU7")+"' AND GU7ORI.D_E_L_E_T_ <> '*'"
		cQryCon += " LEFT JOIN "+RetSQLName("GU7")+" GU7DES ON GU7DES.GU7_NRCID  = '"+aQryPar[3]+"' AND GU7DES.GU7_FILIAL = '"+xFilial("GU7")+"' AND GU7DES.D_E_L_E_T_ <> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GU9")+" GU9ORI ON GU9ORI.GU9_FILIAL = '"+xFilial("GU9")+"' AND GU9ORI.GU9_NRREG  = GV8.GV8_NRREOR AND GU9ORI.D_E_L_E_T_ <> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GU9")+" GU9DES ON GU9DES.GU9_FILIAL = '"+xFilial("GU9")+"' AND GU9DES.GU9_NRREG  = GV8.GV8_NRREDS AND GU9DES.D_E_L_E_T_ <> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GU3")+" GU3DES ON GU3DES.GU3_FILIAL = '"+xFilial("GU3")+"' AND GU3DES.GU3_CDEMIT = GV8.GV8_CDDEST AND GU3DES.D_E_L_E_T_ <> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GU3")+" GU3ORI ON GU3ORI.GU3_FILIAL = '"+xFilial("GU3")+"' AND GU3ORI.GU3_CDEMIT = GV8.GV8_CDREM  AND GU3ORI.D_E_L_E_T_ <> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GWU")+" GWU ON " 
		cQryCon += "     GWU.GWU_FILIAL = '"+aQryPar[6]+"' " 
		cQryCon += " AND GWU.GWU_CDTPDC = '"+aQryPar[07]+"' "
		cQryCon += " AND GWU.GWU_EMISDC = '"+aQryPar[08]+"' "
		cQryCon += "  AND GWU.GWU_SERDC = '"+aQryPar[09]+"' "
		cQryCon += "   AND GWU.GWU_NRDC = '"+aQryPar[10]+"' "
		cQryCon += "    AND GWU.GWU_SEQ = '02' "
		cQryCon += "    AND GWU.D_E_L_E_T_<> '*' "
		cQryCon += " LEFT JOIN "+RetSQLName("GU3")+" GU3GWU ON GU3GWU.GU3_FILIAL = '"+xFilial("GU3")+"'  AND GU3GWU.GU3_CDEMIT = GWU.GWU_CDTRP AND GU3GWU.D_E_L_E_T_<>'*' "

	EndIf

	cQryCon += " WHERE "
	If lTabInf //Se o parametro lTabInf for verdadeiro então acrescenta-se no SQL a Tabela e Negociação a ser utilizada
		AddToLog(" #Transportador:" + cCdTrpInf)
		cQryCon += " GV9.GV9_CDEMIT = '" + cCdTrpInf + "'"
		If !Empty(cNrTabInf)
			cQryCon += " AND GV9.GV9_NRTAB = '" + cNrTabInf + "'" + If(!Empty(cNrNegInf)," AND GV9.GV9_NRNEG = '" + cNrNegInf + "' AND "," AND ")
		Else
			cQryCon += " AND "
		EndIf
	Else
		If !Empty( cCdTrp )
			AddToLog(" #Transportador:" + cCdTrp + CRLF)
			cQryCon += " GVA.GVA_CDEMIT = '" + cCdTrp + "' AND " //- Tranportador igual ao do trecho
		EndIf
	Endif
	If lTabNor
		cQryCon += " GVA.GVA_TPTAB = '1'"
	Else
		cQryCon += " GVA.GVA_TPTAB = '2'"
	EndIf

	If lCalcDataBase
		cQryCon += " AND GV9.GV9_DTVALI <= '"+DTOS(dDataBase)+"'"
	Else
		cQryCon += " AND GV9.GV9_DTVALI <= '"+DTOS(Date())+"'" 
	EndIf

	//Verifica se deve filtrar as tabelas de frete em negociação
	If !lConsNeg
		cQryCon += " AND GV9.GV9_SIT     = '2'"  // Situacao da tabela igual a Liberada
	EndIf
	If !lTabNor
		cQryCon += " AND GV9.GV9_SIT     = '2'"  // Situacao da tabela NORMAL  igual a Liberada
		cQryCon += " AND GVA.GVA_SITVIN  = '2'"  // Situacao da tabela VINCULO igual a Liberada
	EndIf

	// Tabelas com class. frete igual a class. de frete do romaneio/documentos de carga ou tabelas com class. de frete em branco

	If lGenerica
		if !Empty(cCdTpOp)
			cQryCon += " AND (GV9.GV9_CDTPOP = '"+ cCdTpOp +"' OR GV9.GV9_CDTPOP = '')"
		EndIf
		if !Empty(cCdClFr)
			cQryCon += " AND (GV9.GV9_CDCLFR = '"+ cCdClFr +"' OR GV9.GV9_CDCLFR = '')"
		EndIf
	Else
		cQryCon += " AND (GV9.GV9_CDCLFR = '"+ cCdClFr +"')"
		cQryCon += " AND (GV9.GV9_CDTPOP = '"+ cCdTpOp +"')"
	EndIf

	AddToLog(      " #Data Base:" + DTOS(dDataBase) + CRLF)

	//---------------------------------
	cQryCon += " AND GVA.GVA_FILIAL = '"+xFilial("GVA")+"' AND GV9.GV9_FILIAL = '"+xFilial("GV9")+"' AND GV8.GV8_FILIAL = '"+xFilial("GV8")+"'"

	IF aQryPar[1] = .T.
		cQryCon += " AND (ISNULL(GV9.GV9_DTVALF,'') = '' OR GV9.GV9_DTVALF >= '"+DTOS(dDataBase)+"') "
		cQryCon += " AND ( ( GV8.GV8_TPORIG = '1'"     // Origem Cidade
		cQryCon +=        " AND ( ( GV8.GV8_NRCIOR = '"+aQryPar[2]+"' )"
		cQryCon +=              " OR ( GV8.GV8_DUPSEN = '1'"
		cQryCon +=                    " AND GV8.GV8_NRCIOR = '"+aQryPar[3]+"' ) ) )"
		cQryCon +=        " OR ( GV8.GV8_TPORIG = '4'" // Origem País/UF
		cQryCon +=              " AND ( GU7ORI.GU7_CDUF = GV8.GV8_CDUFOR"
		cQryCon +=                    " AND GU7ORI.GU7_CDPAIS = GV8.GV8_CDPAOR )"
		cQryCon +=              " OR ( GV8.GV8_DUPSEN = '1'"
		cQryCon +=                    " AND GU7DES.GU7_CDUF = GV8.GV8_CDUFOR"
		cQryCon +=                    " AND GU7DES.GU7_CDPAIS = GV8.GV8_CDPAOR ) )"
		cQryCon +=              " OR ( GV8.GV8_TPORIG = '2' )"
		cQryCon +=              " OR ( GV8.GV8_TPORIG = '3' )"
		cQryCon +=              " OR ( GV8.GV8_TPORIG = '5' ) )"
		cQryCon += " AND ( ( GV8.GV8_TPDEST = '1'"     // Destino Cidade
		cQryCon +=        " AND ( ( GV8.GV8_NRCIDS = '"+aQryPar[3]+"' )"
		cQryCon +=              " OR ( GV8.GV8_DUPSEN = '1'"
		cQryCon +=                    " AND GV8.GV8_NRCIDS = '"+aQryPar[2]+"' ) ) )"
		cQryCon +=        " OR ( GV8.GV8_TPDEST = '4'" // Destino País/UF
		cQryCon +=              " AND ( GU7DES.GU7_CDUF = GV8.GV8_CDUFDS"
		cQryCon +=                    " AND GU7DES.GU7_CDPAIS = GV8.GV8_CDPADS )"
		cQryCon +=              " OR ( GV8.GV8_DUPSEN = '1'"
		cQryCon +=                    " AND GU7ORI.GU7_CDUF = GV8.GV8_CDUFDS" 
		cQryCon +=                    " AND GU7ORI.GU7_CDPAIS = GV8.GV8_CDPADS ) ) "
		cQryCon +=              " OR ( GV8.GV8_TPDEST = '2' )"
		cQryCon +=              " OR ( GV8.GV8_TPDEST = '3' )"
		cQryCon +=              " OR ( GV8.GV8_TPDEST = '5' ) )"
	EndIf

	cQryCon += " AND GVA.D_E_L_E_T_ <> '*' AND GV9.D_E_L_E_T_ <> '*' AND GV8.D_E_L_E_T_ <> '*'"

Return cQryCon

Function GFEServFrete (aComp, aAgrFrt, aDocCarg, aTrchDoc, aItDoc, nServico, cNumOcor, lGfea117, cTipoImp, cCdTipo,lSimular)
	Local aRet := {}
	Local nLog := 0
	Default cTipoImp := "1"
	Default lSimular := .F.
	
	Private aCServ := aComp
	Private aServ2 := {}
	Private aServErro := {}
	Private nQtServ := nServico
	Private cNrOcor := cNumOcor
	Private cTpOcor := cCdTipo

	Private lEdi    := lGfea117

	// Se for chamado pelo programa de importação de ocorrência através de EDI
	// o log não deve ser mostrado
	if !lGfea117 //.or. SuperGetMV("MV_SERVTO",.F.,"2") != "1"
		nLog := 1
	Endif
	
	If lSimular
		nLog := 2
	EndIf

	aRet := GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, , !lSimular, nLog, 0, .F., 1, .F., .F., .T., .T., cTipoImp)

Return aRet


/*/{Protheus.doc} GfeAtuPesC

Atualiza o peso cubado dos itens dos cálculos, recuperando sempre as tabelas do primeiro cálculo, normal ou redespacho(o que vier primeiro) daquele documento
utilizando um agrupador(romaneio) como filtro, acelerando o processamento.

@author siegklenes.beulke
@since 20/11/2014
@version 1.0
@param cAgruPc, char, nr de romaneio separados em com virgula para uso na clausula in
@example
GfeAtuPesC("'0000001','0000002'")

/*/
Function GfeAtuPesC(cAgruPc)
Local cQuery := ""
Local cMsg := ""
Local cAliasQry := GetNextAlias()

cQuery += " SELECT GV9.GV9_QTKGM3 ,"
cQuery += "		GW8.GW8_FILIAL ,"
cQuery += "		GW8.GW8_CDTPDC ,"
cQuery += "		GW8.GW8_EMISDC ,"
cQuery += "		GW8.GW8_NRDC  ,"
cQuery += "		GW8.GW8_SERDC ,"
cQuery += "		GW8.GW8_SEQ   "
cQuery += "		FROM " + RetSqlName("GW8") + " GW8 "
cQuery += "		INNER JOIN " + RetSqlName("GWH") + " GWH "
cQuery += "		ON GWH.GWH_FILIAL 	= GW8.GW8_FILIAL "
cQuery += "	AND GWH.GWH_CDTPDC 		= GW8.GW8_CDTPDC "
cQuery += "	AND GWH.GWH_EMISDC 		= GW8.GW8_EMISDC "
cQuery += "	AND GWH.GWH_NRDC   		= GW8.GW8_NRDC "
cQuery += "	AND GWH.GWH_SERDC  		= GW8.GW8_SERDC "
cQuery += "	AND GWH.D_E_L_E_T_ = '' "
cQuery += "	AND GW8.D_E_L_E_T_ = '' "
cQuery += "	"
cQuery += "		INNER JOIN " + RetSqlName("GWG") + " GWG "
cQuery += "		ON GWG.GWG_FILIAL	= GWH.GWH_FILIAL "
cQuery += "	AND GWG.GWG_NRCALC		= GWH.GWH_NRCALC "
cQuery += "	AND GWG.D_E_L_E_T_		= '' "
cQuery += "	"
cQuery += "		INNER JOIN " + RetSqlName("GWF") + " GWF "
cQuery += "		ON GWG.GWG_FILIAL	= GWF.GWF_FILIAL "
cQuery += "	AND GWG.GWG_NRCALC		= GWF.GWF_NRCALC "
cQuery += "	AND GWF.GWF_TPCALC		= '1' "
cQuery += "	AND GWF.D_E_L_E_T_		= '' "
cQuery += "	"
cQuery += "		INNER JOIN " + RetSqlName("GV9") + " GV9 "
cQuery += "		ON GV9.GV9_FILIAL	= '" + xFilial("GV9") + "' "
cQuery += "	AND GV9.GV9_CDEMIT		= GWG.GWG_CDEMIT "
cQuery += "	AND GV9.GV9_NRTAB		= GWG.GWG_NRTAB "
cQuery += "	AND GV9.GV9_NRNEG		= GWG.GWG_NRNEG "
cQuery += "	AND GV9.D_E_L_E_T_		= '' "
cQuery += "	"
cQuery += "	INNER JOIN " + RetSqlName("GWN") + " GWN "
cQuery += "		ON GWF.GWF_FILIAL	= GWN.GWN_FILIAL "
cQuery += "	AND GWN.GWN_NRROM		= GWF.GWF_NRROM "
cQuery += "	AND GWN.GWN_NRROM		IN (" + cAgruPc + ") "
cQuery += "	AND GWN.D_E_L_E_T_		= '' "
cQuery += "	"
cQuery += "	WHERE GWG.GWG_CDCLFR = GW8.GW8_CDCLFR AND GW8.GW8_FILIAL = '" + xFilial("GW8") + "' "
cQuery += "  GROUP BY GW8.GW8_FILIAL , "
cQuery += "  GW8.GW8_CDTPDC , "
cQuery += "  GW8.GW8_EMISDC , "
cQuery += "  GW8.GW8_NRDC ,  "
cQuery += "  GW8.GW8_SERDC, GW8.GW8_SEQ , GV9.GV9_QTKGM3 "

dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)),cAliasQry, .F., .T.)

dbSelectArea("GW8")
GW8->(dbSetOrder(2))
(cAliasQry)->(dbGoTop())
While !(cAliasQry)->(Eof())
	If GW8->(dbSeek((cAliasQry)->(GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_SEQ)))
		RecLock("GW8",.F.)
		GW8->GW8_PESOC := (cAliasQry)->GV9_QTKGM3 * GW8->GW8_VOLUME
		GW8->(MsUnLock())
	EndIf
	(cAliasQry)->(dbSkip())
EndDo

(cAliasQry)->(dbCloseArea())
Return cMsg

/*----------------------------------------------------------------------------
{Protheus.doc}
Função para carregar o log do cálculo de frete apenas ao clicar no botão Detalhes

Obs: Necessidade econtrada no chamado TREEPC.
Quando o log de cálculo é extenso e gravado em um local fora do AppServer,
por exemplo, em um diretório no lado do client (C:\TEMP\), o sistema
apresenta lentidão para carregar a tela de resultado do cálculo.

@author  Guilherme Alexandre Metzger
@since   20/01/2015
@version 1.0
----------------------------------------------------------------------------*/
Static Function CarregaLog(cLog,cArqLog,oDlg,oPanel4,lProcess,lDetail)

	Default lDetail := .F.

	If lProcess
		ProcRegua(2)
		IncProc("Carregando Log...")
	EndIf

	If lDetail .And. oPanel4:lVisible
		Eval({|| oDlg:nHeight -= 275, oPanel4:Hide(), oDlg:Refresh()})
	Else
		If lSaveLog .And. Empty(cLog)
			//Carrega o log efetivamente
			cLog := GFEX1MEMO(AllTrim(cArqLog))
			IncProc("Carregando Log...")
		EndIf
		If lDetail
			Eval({|| oDlg:nHeight += 275, oPanel4:Show(), oDlg:Refresh()})
		EndIf
	EndIf

Return .T.

/*----------------------------------------------------------------------------
{Protheus.doc} SelTabFrete
Seleciona Tabela de Frete.
Uso: GFECLCFRT

@param nTabProv	Indica se deve ser utilizada a tabela de provisão

@sample SelTabFrete(.T.)

@author Felipe Nathan Welter, Luiz Fernando Soares
@since 11/11/09
@version 1.0
----------------------------------------------------------------------------*/
Static Function SelTabFrete(nTabProv)

Local nFatCub, nPesCub:=0, nQtdFaixa, nX, nQtPrazo, nRecUltUNC, nNrUltCalc
Local cCodFaixa := ""
Local lDemaisOri	// Indica se a rota selecionada é demais cidades origem
Local lCidOri // Indica se a rota selecionada é mais expecifica origem
Local lDemaisDes	// Indica se a rota selecionada é demais cidades destino
Local lCidDes // Indica se a rota selecionada é mais expecifica destino
//Local lEliminaDemCid    // Indica que a rota demais cidades deve ser eliminada 
Local aRotDemOri := {} // Recebe as rotas selecionadas que são demais cidades Origem
Local aRotCidOri := {} // Recebe as rotas selecionadas que são expecificas origem
Local aRotDemDes := {} // Recebe as rotas selecionadas que são demais cidades destino
Local aRotCidDes := {} // Recebe as rotas selecionadas que são expecificas destino
Local aAreaTCF
Local aArea

Local aAreaTRE
Local cTrcOri
Local cTrcDes
Local cCepOri   := ""
Local cCepDes   := ""
Local lFxCEPOri := .F.
Local lFxCEPDes := .F.
Local lLstTre   := .F.
Local cInfRegDC := ""
Local lRegDC    := .F.
Local cSelDC    := ""
Local cDCDest   := ""

Local cChave  := ""
Local aChvRot := {}
Local nPos
Local xAux //Vai receber a query da busca da tabela de frete normal

Local cPedRom  := ""
Local aDelTpVc := {} //Indica se deverá deletar as outras tabelas selecionadas caso encontrar uma tabela válida por carga fechada.
Local nPosFret

// Armazenam o transportador e tabela informados para calculo
// Pode ser a tabela de provisão registrada no sistema ou uma tabela específica para simulação
Local cCdTrpInf, cNrTabInf, cNrNegInf
Local lTabInf := .F.
Local cContPz
Local aTabPrazo[14]		// Valores para o cálculo da data de previsão pela tabela de prazos
Local aRetTabPrazo[6]   // Array que armazena os valores retornados pela função GFETabPrazo

//Verificação de divergencia entre {tipos de lotação, Cotas, Locação, Franquia ou excedente}
Local aVerDiver := {}
Local lVerDiver
Local lTpLota3 := .F. // Existe um tipo de lotação 3
Local lBuscaEspe      //caso exista tabela específica
Local cChaveDes
Local lTariVali := .T.
Local lSmlVei := .F.

Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")
Local aAreaUNC  := {}
Local cSeqTre
If cTpLocEntr != "1"
	cTpLocEntr := ""
EndIf

dbSelectarea("GV7")
lVerDiver := GFEVerCmpo({'GV7_VLALUG'})

AddToLog(CRLF + STR0050 + CRLF) //"3. Selecionando tabela de frete..."

If nTabProv == 1
	lTabInf   := .T.
	cCdTrpInf := GetMv("MV_EMIPRO")
	cNrTabInf := GetMv("MV_TABPRO")
	cNrNegInf := GetMv("MV_NEGPRO")
ElseIf !Empty(aTabelaFrt)
	// Tabela Frete Informada
	If UsaArrayTab()
		AddToLog(CRLF + STR0504 + CRLF)		 //"  Foram informados dados da tabela de frete. Seleção de tabela de frete não será realizada."
		AddToLog(CRLF + STR0505 + CRLF +; //"  Dados informados:"
					CRLF + STR0506 + aTabelaFrt[1] + ; //"  Transportador.......: "
					CRLF + STR0507 + aTabelaFrt[2] + ; //"  Tabela de Frete.....: "
					CRLF + STR0508 + IF(aTabelaFrt[3]=="1",STR0509,STR0510) + ; //"  Tipo de Lotação.....: "###"Fracionado"###"Fechado"
					CRLF + STR0511 + GFEFldInfo("GV9_ATRFAI",IIf(aTabelaFrt[4]=="10","8",aTabelaFrt[4]),2 /*Descricao*/) + ; //"  Atributo da Faixa...: "
					CRLF + STR0512 + aTabelaFrt[5] + ; //"  Tipo de Veículo.....: "
					CRLF + STR0513 + aTabelaFrt[6] + ; //"  Unidade de Medida...: "
					CRLF + STR0514 + cValToChar(aTabelaFrt[7]) + ; //"  Fator de Cubagem....: "
					CRLF + STR0515 + cValToChar(aTabelaFrt[8]) + ; //"  Qtde. Mínima........: "
					CRLF + STR0516 + cValToChar(aTabelaFrt[9]) + ; //"  Vl. Frete Mínimo....: "
					CRLF + STR0517 + aTabelaFrt[10] + ; //"  Comp. Frt. Garantia.: "
					CRLF + STR0518 + If(aTabelaFrt[11]=="1",STR0010,STR0519) + ; //"  Considera Prazo?....: "###"Sim"###"Não"
					CRLF + STR0520 + If(aTabelaFrt[12]=="1",STR0521,STR0522) + ; //"  Tipo de Prazo.......: "###"Dias"###"Horas"
					CRLF + STR0523 + cValToChar(aTabelaFrt[13]) + ; //"  Qtde. Prazo.........: "
					CRLF + STR0524 + If(aTabelaFrt[14]=="1",STR0525,STR0526) + ; //"  Contagem do Prazo...: "###"Dias Corridos"###"Dias Úteis"
					CRLF + STR0527 + If(aTabelaFrt[15]=="1",STR0010,STR0519) + ; //"  Adic. ISS no Frete?.: "###"Sim"###"Não"
					CRLF + STR0528 + If(aTabelaFrt[16]=="1",STR0010,STR0519) + ; //"  Adic. ICMS no Frete?: "###"Sim"###"Não"
					CRLF + STR0529 + If(aTabelaFrt[17]=="1",STR0010,STR0519) + ; //"  Rateia Imposto?.....: "###"Sim"###"Não"
					CRLF + STR0530 + aTabelaFrt[18] + ; //"  Compon. p/ Imposto..: "
					CRLF + STR0531 ) //"  Componentes.........: "
		For nX := 1 to len(aTabelaFrt[19])
			if nX > 1
				AddToLog(",")
			EndIf
			AddToLog(TRIM(aTabelaFrt[19,nX,1])) // Código do componente
		Next nX

		AddToLog(CRLF)

		// Atualizar o peso para calculo das tabelas da unidade de calculo
		//posiciona e percorre trechos com mesmo Numero Calculo para calcular o peso cubado
		dbSelectArea(cTRBUNC)
		dbSetOrder(01)
		dbGotop()
		While !(cTRBUNC)->(Eof())
			dbSelectArea(cTRBTCF)
			dbSetOrder(01)
			dbSeek((cTRBUNC)->NRCALC)

			//percorre tabelas do calculos de frete relacionadas
			While !(cTRBTCF)->(Eof()) .And. (cTRBUNC)->NRCALC == (cTRBTCF)->NRCALC

				dbSelectArea(cTRBAGRU)
				dbSetOrder(01)
				dbSeek((cTRBUNC)->NRAGRU)
				If (cTRBAGRU)->ERRO == "1"
					dbSkip()
					Loop
				EndIf
				dbSelectArea(cTRBUNC)

				AddToLog(CRLF + STR0053 + (cTRBTCF)->NRCALC + STR0054 + (cTRBTCF)->CDCLFR + STR0055 + (cTRBTCF)->CDTPOP + CRLF + CRLF) //"  # Unid.Calculo "###"; Class.Frete "###"; Tp.Oper. "

				AddToLog(STR0532 + GFEFldInfo("GV9_ATRFAI",IIf(aTabelaFrt[4]=="10","8",aTabelaFrt[4]),2)) //"    Obtendo quantidade para cálculo baseado em "

				nQtdFaixa := GFEQtdeComp((cTRBUNC)->NRAGRU,;
													(cTRBTCF)->NRCALC,;
													(cTRBTCF)->CDCLFR,;
													aTabelaFrt[4]    ,; // Atributo da faixa
													(cTRBTCF)->QTDE  ,;
													(cTRBTCF)->PESOR ,;
													(cTRBTCF)->VALOR ,;
													(cTRBTCF)->VOLUME,;
													aTabelaFrt[7]    ,; // Fator de cubagem
													@nPesCub         ,; // Peso cubado a ser atualizado pela função
													SuperGetMv("MV_UMPESO",,"KG"),;
													(cTRBTCF)->QTDALT,;
													0,;
													"1",;
													If(!Empty(cTpLocEntr), "1",""),;
													(cTRBUNC)->NRLCENT)
				RecLock(cTRBTCF,.F.)
				(cTRBTCF)->QTCALC := nQtdFaixa
				MsUnLock(cTRBTCF)

				AddToLog(" " + cValToChar(nQtdFaixa) + CRLF)

				(cTRBTCF)->(dbSkip())
			EndDo
			(cTRBUNC)->(dbSkip())
		EndDo

		AddToLog(CRLF)

		Return NIL
	EndIf
	// Tabela Frete Informada

	lTabInf   := .T.
	cCdTrpInf := aTabelaFrt[1]
	cNrTabInf := aTabelaFrt[2]
	cNrNegInf := ""
EndIf

If lTabInf
	AddToLog(CRLF + STR0533 + cCdTrpInf + STR0534 + cNrTabInf + STR0068 + cNrNegInf + CRLF) //"  Usando tabela informada -> Transp. "###"; Nr. Tab. "###"; Negoc. "
EndIf

//TABELAS DE FRETE (STF = Selecao Tabela Frete)
//arquivo temporario que armazena as tabelas pre-selecionadas
//com objetivo de realizar um filtro e excluir tabelas invalidas
cTRBSTF := GFECriaTab(GetStrSTF())

cTRBSIM := GFECriaTab(GetStrSIM()) //DBF usado na Simulação do Cálculo de frete
cAliasQry := GetNextAlias()

dbSelectArea(cTRBUNC)
dbSetOrder(01)

dbGoBottom()
nNrUltCalc := Val((cTRBUNC)->NRCALC)	// Será usado na criação de novos registros de UNC
nRecUltUNC := (cTRBUNC)->(Recno())

dbGoTop()
If !IsBlind() .AND. lHideProcess == .F.
	oProcess:setRegua2((cTRBUNC)->(RecCount()))
EndIf

// Quando simulação geral, novas unidades de cálculo são criadas dentro do while.
// Validando o último registro, os novos registros são ignorados, evitando que o laço entre em loop infinito
lVazio := GFENumReg(cTRBUNC) == 0

While !(cTRBUNC)->(EOF()) .And. ((cTRBUNC)->(Recno()) <= nRecUltUNC) .And. !lVazio

	dbSelectArea(cTRBAGRU)
	dbSetOrder(01)
	dbSeek((cTRBUNC)->NRAGRU)
	If (cTRBAGRU)->ERRO == "1"
		(cTRBUNC)->(dbSkip())
		Loop
	EndIf
	dbSelectArea(cTRBUNC)

	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:incRegua2(Oemtoansi(STR0052 + AllTrim((cTRBUNC)->NRCALC))) //"Unidade de cálculo "
	EndIf

	cPedRom := ""

	dbSelectArea(cTRBTCF)
	dbSetOrder(01)
	dbSeek((cTRBUNC)->NRCALC,.T.)

	//percorre tabelas do calculos de frete relacionadas
	While !(cTRBTCF)->(Eof()) .And. (cTRBUNC)->NRCALC == (cTRBTCF)->NRCALC
		aDelTpVc := {}
		lBuscaEspe := .F.
		AddToLog(CRLF + STR0053 + (cTRBTCF)->NRCALC + STR0054 + (cTRBTCF)->CDCLFR + STR0055 + (cTRBTCF)->CDTPOP + CRLF + CRLF) //"  # Unid.Calculo "###"; Class.Frete "###"; Tp.Oper. "

		//libera alias para que possa ser reutilizada
		If Select(cAliasQry) > 0
			(cAliasQry)->(dbCloseArea())
		EndIf

		//posiciona trecho com mesmo Numero Calculo
		dbSelectArea(cTRBTRE)
		dbSetOrder(01)
		dbSeek((cTRBTCF)->NRCALC)

		//posiciona Grupo de Entrega com mesmo Numero Grupo
		GFEXFB_1AREA(.F.,, @aTRBGRB3)
		GFEXFB_BORDER(.F.,,03,4)
		GFEXFB_CSEEK(.F.,, @aTRBGRB3, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")}) //dbSeek((cTRBTRE)->NRGRUP)

		AddToLog(STR0031 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
				 STR0023 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
				 STR0024 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
				 STR0025 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   + ;
				 STR0032 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ")    + ;
				 STR0033 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP") + ;
				 STR0034 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")  + CRLF) //" Trecho (Tp.Doc. "###"; Emis. "###"; Série "###"; Nr.Doc. "###"; Seq. "###"), Grupo "###", Transp. "

		//lista os documentos relacionados
		cGrupo := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP")
		cDoc := ""
		While !GFEXFB_3EOF(.F.,, @aTRBGRB3, 4) .And. ;
			  cGrupo == GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP")

			cDoc += GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRDC")
			GFEXFB_8SKIP(.F.,, 4) //dbSkip()
			cDoc += If(!GFEXFB_3EOF(.F.,, @aTRBGRB3, 4) .And. cGrupo == GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP"),", ","")
		EndDo
		AddToLog(STR0056 + cDoc + CRLF + CRLF) //"    Doctos. Carga: "

		//reposiciona Grupo de Entrega com mesmo Numero Grupo
		GFEXFB_CSEEK(.F.,, @aTRBGRB3, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")}) //dbSeek((cTRBTRE)->NRGRUP)

		//limpa arquivo de tabelas de frete
		dbSelectArea(cTRBSTF)
		ZAP

		AddToLog(STR0057 + CRLF) //"    # Pre-seleção de tabelas tipo NORMAL:"
		//codigo SQL faz pre-selecao de tabelas/negociacoes/rotas tipo (1) NORMAL para filtragem posterior, valida Dt.Vigencia
		//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA ESPECIFICA****
		cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , (cTRBTCF)->CDTRP , (cTRBTCF)->CDCLFR , (cTRBTCF)->CDTPOP , (If((lSimulacao .AND. iTipoSim == 0),.T.,.F.)), .T. )

		// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
		xAux := cQuery

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)


		dbSelectArea(cAliasQry)
		dbGoTop()
		If (cAliasQry)->( EOF() ) .AND. (cAliasQry)->( BOF() )
			//libera alias para que possa ser reutilizada
			If Select(cAliasQry) > 0
				(cAliasQry)->(dbCloseArea())
			EndIf

			//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA GENERICA***
			cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , (cTRBTCF)->CDTRP , (cTRBTCF)->CDCLFR , (cTRBTCF)->CDTPOP , .T., .T.)

			// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
			xAux := cQuery

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		Else
			lBuscaEspe := .T.
		Endif

		///grava tabelas de frete selecionadas do tipo (1) NORMAL
		nX := 0
		dbSelectArea(cAliasQry)
		dbGoTop()
		While !Eof()

			nX++

			If Empty((cAliasQry)->GV9_DTVALF) .Or. (!Empty((cAliasQry)->GV9_DTVALF) .And. (STOD((cAliasQry)->GV9_DTVALF) >= dDataBase))
				dbSelectArea(cTRBSTF)
				RecLock(cTRBSTF,.T.)
				(cTRBSTF)->NRROM  := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")
				(cTRBSTF)->DOCS   := cDoc
				(cTRBSTF)->CDTRP  := (cAliasQry)->GVA_CDEMIT //-> emitente que sera utilizado nas validacoes
				(cTRBSTF)->NRTAB  := (cAliasQry)->GVA_NRTAB  //-> tabela que sera utilizada nas validacoes
				(cTRBSTF)->NRNEG  := (cAliasQry)->GV9_NRNEG
				(cTRBSTF)->NRCALC := (cTRBTCF)->NRCALC

				(cTRBSTF)->CDCLFR := (cTRBTCF)->CDCLFR
				(cTRBSTF)->CDTPOP := (cTRBTCF)->CDTPOP

				(cTRBSTF)->NRROTA := (cAliasQry)->GV8_NRROTA
				(cTRBSTF)->DTVALI := STOD((cAliasQry)->GV9_DTVALI)
				(cTRBSTF)->DTVALF := STOD((cAliasQry)->GV9_DTVALF)
				(cTRBSTF)->VLFRT  := 0
				(cTRBSTF)->PRAZO  := 0 //tarifas
				(cTRBSTF)->TPTAB  := "1"
				(cTRBSTF)->EMIVIN := (cAliasQry)->GVA_CDEMIT // Recebe o proprio transportador
				(cTRBSTF)->TABVIN := (cAliasQry)->GVA_NRTAB  // Recebe a propria tabela
				(cTRBSTF)->ATRFAI := (cAliasQry)->GV9_ATRFAI
				(cTRBSTF)->QTKGM3 := (cAliasQry)->GV9_QTKGM3
				(cTRBSTF)->UNIFAI := (cAliasQry)->GV9_UNIFAI
				(cTRBSTF)->TPLOTA := (cAliasQry)->GV9_TPLOTA
				MsUnLock(cTRBSTF)

				AddToLog(STR0059 + (cTRBSTF)->EMIVIN + STR0060 + (cTRBSTF)->TABVIN + STR0061 + (cTRBSTF)->NRNEG + STR0062 + (cTRBSTF)->NRROTA + CRLF) //"      Transp.: "###"; Nr. Tab: "###"; Nr. Neg: "###"; Rota: "
			EndIf

			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo

		//libera alias para que possa ser reutilizada
		If Select(cAliasQry) > 0
			(cAliasQry)->(dbCloseArea())
		EndIf

		if nX==0
			AddToLog(STR0063 + If(lTabInf,cCdTrpInf,(cTRBTCF)->CDTRP) + STR0064 + CRLF) //"      Não foram encontradas tabelas do tipo NORMAL para o transp. "###" com situação Liberada, vigentes para a data de hoje."
		endif

///-------------------------------------------------------------------///
///------------------------ TABELA VINCULO ---------------------------///
///-------------------------------------------------------------------///
		If nTabProv != 1//So busca tabela vinculada se cálculo não for tabela de provisão
			AddToLog(CRLF + STR0065 + CRLF) //"    # Pre-selecao de tabelas tipo VINCULO:"
			cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , (cTRBTCF)->CDTRP , (cTRBTCF)->CDCLFR , (cTRBTCF)->CDTPOP , (If((lSimulacao .AND. iTipoSim == 0),.T.,.F.)), .F. )

			// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
			xAux := cQuery

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)


			dbSelectArea(cAliasQry)
			dbGoTop()
			If (cAliasQry)->( EOF() ) .AND. (cAliasQry)->( BOF() )
				//libera alias para que possa ser reutilizada
				If Select(cAliasQry) > 0
					(cAliasQry)->(dbCloseArea())
				EndIf

				//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA GENERICA***
				cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , (cTRBTCF)->CDTRP , (cTRBTCF)->CDCLFR , (cTRBTCF)->CDTPOP , .T., .F.)

				// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
				xAux := cQuery

				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			Endif

			///grava tabelas de frete selecionadas do tipo (1) NORMAL
			nX := 0
			dbSelectArea(cAliasQry)
			dbGoTop()
			While !Eof()

				nX++

				If Empty((cAliasQry)->GV9_DTVALF) .Or. (!Empty((cAliasQry)->GV9_DTVALF) .And. (STOD((cAliasQry)->GV9_DTVALF) >= dDataBase))
					dbSelectArea(cTRBSTF)
					RecLock(cTRBSTF,.T.)
					(cTRBSTF)->NRROM  := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")
					(cTRBSTF)->DOCS   := cDoc
					(cTRBSTF)->CDTRP  := (cAliasQry)->GVA_EMIVIN //-> emitente que sera utilizado nas validacoes
					(cTRBSTF)->NRTAB  := (cAliasQry)->GVA_TABVIN  //-> tabela que sera utilizada nas validacoes
					(cTRBSTF)->NRNEG  := (cAliasQry)->GV9_NRNEG
					(cTRBSTF)->NRCALC := (cTRBTCF)->NRCALC

					(cTRBSTF)->CDCLFR := (cAliasQry)->GV9_CDCLFR
					(cTRBSTF)->CDTPOP := (cAliasQry)->GV9_CDTPOP

					(cTRBSTF)->NRROTA := (cAliasQry)->GV8_NRROTA
					(cTRBSTF)->DTVALI := STOD((cAliasQry)->GV9_DTVALI)
					(cTRBSTF)->DTVALF := STOD((cAliasQry)->GV9_DTVALF)
					(cTRBSTF)->VLFRT  := 0
					(cTRBSTF)->PRAZO  := 0 //tarifas
					(cTRBSTF)->TPTAB  := "2"
					(cTRBSTF)->EMIVIN := (cAliasQry)->GVA_CDEMIT // Recebe o proprio transportador
					(cTRBSTF)->TABVIN := (cAliasQry)->GVA_NRTAB  // Recebe a propria tabela
					(cTRBSTF)->ATRFAI := (cAliasQry)->GV9_ATRFAI
					(cTRBSTF)->QTKGM3 := (cAliasQry)->GV9_QTKGM3
					(cTRBSTF)->UNIFAI := (cAliasQry)->GV9_UNIFAI
					(cTRBSTF)->TPLOTA := (cAliasQry)->GV9_TPLOTA
					MsUnLock(cTRBSTF)

					AddToLog(STR0066 + (cTRBSTF)->EMIVIN + STR0067 + (cTRBSTF)->TABVIN + STR0068 + (cTRBSTF)->NRNEG + STR0069 + (cTRBSTF)->NRROTA +;
					         STR0535 + (cTRBSTF)->CDTRP + STR0067 + (cTRBSTF)->NRTAB + ")" + CRLF) //"        Transp. "###"; Tabela "###"; Negoc. "###"; Rota " //" (Transp. "
				EndIf

				dbSelectArea(cAliasQry)
				dbSkip()
			EndDo

			//libera alias para que possa ser reutilizada
			If Select(cAliasQry) > 0
				(cAliasQry)->(dbCloseArea())
			EndIf

			If nX == 0
				AddToLog(STR0070 + If(lTabInf,cCdTrpInf,(cTRBTCF)->CDTRP) + STR0071 + CRLF)	 //"      Não foram encontradas tabelas do tipo VINCULO para o transp. "###" com situação Liberada, vigentes para a data de hoje"
			EndIf
		EndIf
		//*********************************//*********************************//
		//Faz a copia dos registros da tabela de rotas pré-selecionadas para o DBF utilizado na simulação
		If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
			dbSelectArea(cTRBSTF)
			dbGoTop()
			While !EoF()

				dbSelectArea(cTRBSIM)
				RecLock((cTRBSIM),.T.)
				(cTRBSIM)->NRROM   := (cTRBSTF)->NRROM
				(cTRBSIM)->DOCS    := (cTRBSTF)->DOCS
				(cTRBSIM)->CDTRP   := (cTRBSTF)->CDTRP
			    (cTRBSIM)->NRTAB   := (cTRBSTF)->NRTAB
				(cTRBSIM)->NRNEG   := (cTRBSTF)->NRNEG
				(cTRBSIM)->NRCALC  := (cTRBSTF)->NRCALC
				(cTRBSIM)->CDCLFR  := (cTRBSTF)->CDCLFR
				(cTRBSIM)->CDTPOP  := (cTRBSTF)->CDTPOP
				(cTRBSIM)->CDFXTV  := (cTRBSTF)->CDFXTV
				(cTRBSIM)->CDTPVC  := (cTRBSTF)->CDTPVC
				(cTRBSIM)->NRROTA  := (cTRBSTF)->NRROTA
				(cTRBSIM)->DESROT  := (cTRBSTF)->DESROT
				(cTRBSIM)->DTVALI  := (cTRBSTF)->DTVALI
				(cTRBSIM)->DTVALF  := (cTRBSTF)->DTVALF
				(cTRBSIM)->VLFRT   := (cTRBSTF)->VLFRT
				(cTRBSIM)->PRAZO   := (cTRBSTF)->PRAZO
				(cTRBSIM)->TPTAB   := (cTRBSTF)->TPTAB
				(cTRBSIM)->EMIVIN  := (cTRBSTF)->EMIVIN
				(cTRBSIM)->TABVIN  := (cTRBSTF)->TABVIN
				(cTRBSIM)->ATRFAI  := (cTRBSTF)->ATRFAI
				(cTRBSIM)->QTKGM3  := (cTRBSTF)->QTKGM3
				(cTRBSIM)->UNIFAI  := (cTRBSTF)->UNIFAI
				(cTRBSIM)->TPLOTA  := (cTRBSTF)->TPLOTA
				(cTRBSIM)->DEMCID  := (cTRBSTF)->DEMCID
				(cTRBSIM)->QTFAIXA := (cTRBSTF)->QTFAIXA
				(cTRBSIM)->TPVCFX  := (cTRBSTF)->TPVCFX
				MsUnLock(cTRBSIM)

	   			dbSelectArea(cTRBSTF)
	   			DbSkip()
			EndDo
		EndIF
		//*********************************//*********************************//

		dbSelectArea(cTRBSTF)
		(cTRBSTF)->( dbGoTop() )
		If !(cTRBSTF)->( Eof() )

			AddToLog(CRLF + STR0072 + CRLF) //"    # Filtrando tabelas pre-selecionadas - ROTAS: "

			//************************
			//*VALIDA ROTAS          *
			//************************
			AddToLog(CRLF + "      " + STR0576 + " (" + STR0591 + " " + (cTRBTRE)->CDTRP + "; " + STR0592 + " " + (cTRBTRE)->ORIGEM + " - " +; //"Trecho" ### "Transp." ### "Cid.Origem"
			         AllTrim(Posicione("GU7",1,xFilial("GU7")+(cTRBTRE)->ORIGEM,"GU7_NMCID")) +;
  				     "; " + STR0593 + " " + (cTRBTRE)->DESTIN + " - "+AllTrim(Posicione("GU7",1,xFilial("GU7")+(cTRBTRE)->DESTIN,"GU7_NMCID")) + ")" + CRLF) //"Cid.Destino"

			aRotDemOri := {}
			aRotCidOri := {}
			aRotDemDes := {}
			aRotCidDes := {}
			nLoop      := 0
			aChvRot    := {}

			dbSelectArea(cTRBSTF)
			(cTRBSTF)->( dbGoTop() )

			While !(cTRBSTF)->( Eof() )
				lDemaisOri := .F.
				lDemaisDes := .F.
				lCidOri    := .F.
				lCidDes    := .F.
				If nLoop == 0
					cCidOri := (cTRBTRE)->ORIGEM
					cCidDes := (cTRBTRE)->DESTIN
					cDsOrig := ""
					cDsDest := ""

					AddToLog(CRLF + "        " + STR0591 + " " + (cTRBSTF)->EMIVIN + "; " + STR0594 + " " + (cTRBSTF)->TABVIN + "; " + STR0595 + " " + (cTRBSTF)->NRNEG +; //"Transp." ### "Tabela" ### "Negoc."
				         "; " + STR0596 + " " + (cTRBSTF)->NRROTA + "; " + STR0597 + " " + If((cTRBSTF)->TPTAB=="1", STR0598, STR0599) + CRLF) //"Rota" ### "Tp.Tab." ### "Normal" ### "Vinculo"
				Else
					AddToLog("        *** " + STR0600 + CRLF) //"Rota permite duplo sentido, invertendo origem e destino do trecho..."
				EndIf

				//posiciona na tabela de rotas
				dbSelectArea("GV8")
				GV8->( dbSetOrder(01) )
				GV8->( dbSeek(xFilial("GV8")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA) )

				lRotaVld  := .F.
				lFxCEPOri := .F.
				//----ORIGEM----
				cDsOrig := ""
				cTpOrig := GV8->GV8_TPORIG

				AddToLog("          " + STR0601 + " : " + AllTrim(GFEFldInfo("GV8_TPORIG",cTpOrig,2))) //"Tipo Origem"
				If cTpOrig == "1" //Cidade
					cDsOrig := AllTrim(Posicione("GU7",1,xFilial("GU7")+GV8->GV8_NRCIOR,"GU7_NMCID"))
					If AllTrim(cCidOri) == AllTrim(GV8->GV8_NRCIOR)
						lRotaVld := .T.
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + AllTrim(GV8->GV8_NRCIOR) + " - " + cDsOrig + ")-> OK", STR0603 + " (" + AllTrim(GV8->GV8_NRCIOR) + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				ElseIf cTpOrig == "2" //Distancia
					dbSelectArea(cTRBAGRU)
					dbSetOrder(01)
					If dbSeek(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"))
						If (cTRBAGRU)->DISTAN > GV8->GV8_DSTORI .And. (cTRBAGRU)->DISTAN <= GV8->GV8_DSTORF
							lRotaVld := .T.
							cDsOrig := SubStr(STR0604 + AllTrim(STR((cTRBAGRU)->DISTAN)),1,23) //"Dist.: "
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + cDsOrig + ")-> OK", STR0603 + " (" + cValToChar(GV8->GV8_DSTORI) + " - " + cValToChar(GV8->GV8_DSTORF) + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				ElseIf cTpOrig == "3" //Regiao
					dbSelectArea("GUA")
					dbSetOrder(01)
					If dbSeek(xFilial("GUA")+GV8->GV8_NRREOR+cCidOri)
						dbSelectArea("GU9")
						dbSetOrder(01)
						dbSeek(xFilial("GU9")+GUA->GUA_NRREG)
						cDsOrig := AllTrim(Posicione("GU9",1,xFilial("GU9")+GV8->GV8_NRREOR,"GU9_NMREG"))
						If GU9->GU9_SIT == "1"
							lRotaVld := .T.
							lCidOri := .T.
						EndIf
					Else // verifica se a regiao eh demais cidades ou se está na faixa de CEP

						cTrcOri := (cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC

						If (cTRBTRE)->SEQ == "01"
							dbSelectArea("GWN")
							dbSetOrder(1)
							If dbSeek(xFilial("GWN")+(cTRBAGRU)->NRAGRU) .AND. GFEVerCmpo({"GWN_CEPO"}) .AND. !Empty(GWN->GWN_CEPO)
								cCepOri := GWN->GWN_CEPO
							Else
								dbSelectArea("GW1")
								GW1->( dbSetOrder(1) )
								If GW1->( dbSeek(xFilial("GW1") + cTrcOri) )

									cCepOri := Posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_CEP")

									If Empty(cCepOri)
										cDsOrig := AllTrim(Posicione("GU9",1,xFilial("GU9")+GV8->GV8_NRREOR,"GU9_NMREG")) + "; " + STR0313 + " '" + GW1->GW1_CDREM + "' " + STR0625 // "Transportador" ### "não possui CEP."
									EndIf

								EndIf
							EndIf
						Else

							cCepOri := Posicione("GU3",1,xFilial("GU3")+(cTRBTRE)->CDTRP,"GU3_CEP")

							If Empty(cCepOri)
								cDsOrig := AllTrim(Posicione("GU9",1,xFilial("GU9")+GV8->GV8_NRREOR,"GU9_NMREG")) + "; " + STR0608 + " '" + (cTRBTRE)->CDTRP + "' " + STR0625 // "Remetente" ### "não possui CEP."
							EndIf

						EndIf

						If !Empty(cCepOri)

							cCepOri := GetDtoVal(cCepOri)

							dbSelectArea("GUL") //Verifica faixa de CEP
							GUL->( dbSetOrder(1) )
							GUL->( dbSeek(xFilial("GUL") + GV8->GV8_NRREOR) )

                     While !GUL->( Eof() ) .And. GUL->GUL_FILIAL == xFilial("GUL") .And. GUL->GUL_NRREG == GV8->GV8_NRREOR

                        If GetDtoVal(GUL->GUL_CEPINI) <= cCepOri .And. cCepOri <= GetDtoVal(GUL->GUL_CEPFIM)

	                        cDsOrig   := AllTrim(Posicione("GU9",1,xFilial("GU9")+GV8->GV8_NRREOR,"GU9_NMREG")) + "; " + STR0626 + " : " + GUL->GUL_CEPINI + ", " + STR0627 + " : " + GUL->GUL_CEPFIM + ". " + STR0628 + " : " + AllTrim(Str(cCepOri)) // "Faixa de CEP inicial" ### "Final" ### "CEP selecionado"

	                        dbSelectArea("GU9")
									GU9->( dbSetOrder(1) )
									If GU9->( dbSeek(xFilial("GU9")+GV8->GV8_NRREOR) )
										If GU9->GU9_SIT == "1"
											lRotaVld  := .T.
			                        lFxCEPOri := .T.
										EndIf
									EndIf
                           Exit
                        EndIf

                        dbSelectArea("GUL")
                        GUL->( dbSkip() )
                     EndDo

					    EndIf

						If !lFxCEPOri
							dbSelectArea("GU7")
							dbSetOrder(01)
							If dbSeek(xFilial("GU7")+cCidOri)
								dbSelectArea("GU9")
								dbSetOrder(01)
								If dbSeek(xFilial("GU9")+GV8->GV8_NRREOR)
									If GU9->GU9_DEMCID == "1" .And. alltrim(GU9->GU9_CDUF) == alltrim(GU7->GU7_CDUF) .And. GU9->GU9_SIT == "1"
										lRotaVld := .T.
										lDemaisOri := .T.
										cDsOrig := STR0605 + " ("+GU9->GU9_CDUF+")" //"Demais Cidades"
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + GV8->GV8_NRREOR + " - " + cDsOrig + ")-> OK", STR0606 + " (" + GV8->GV8_NRREOR + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Não localizada" ### "INVALIDO"
				ElseIf cTpOrig == "4" //Pais/UF
					dbSelectArea("GU7")
					dbSetOrder(01)
					If dbSeek(xFilial("GU7")+cCidOri)
						cDsOrig := AllTrim(SubStr(Posicione("SYA",1,xFilial("SYA")+GV8->GV8_CDPAOR,"YA_DESCR"),1,18))+" - "+GU7->GU7_CDUF
						If GU7->GU7_CDUF == GV8->GV8_CDUFOR .And. GU7->GU7_CDPAIS == GV8->GV8_CDPAOR
							lRotaVld := .T.
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + cDsOrig + ")-> OK", STR0607)) //"Correspondente" ### "Diferente / cidade não localizada -> INVALIDO"
				ElseIf cTpOrig == "5" //Remetente
					cDsOrig := AllTrim(POSICIONE("GU3",1,XFILIAL("GU3")+GV8->GV8_CDREM,"GU3_NMEMIT")) //"Remetente"

					If (lSimulacao .AND. iTipoSim == 0)

						If IIf(nLoop == 0, GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDREM") == GV8->GV8_CDREM, GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDDEST") == GV8->GV8_CDREM)
							lRotaVld := .T.
							If AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA}) == 0
								AAdd(aChvRot, {(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA, 1})
							EndIf
						Endif


					Else
						dbSelectArea("GW1")
						dbSetOrder(1)
						If dbSeek(xFilial("GW1") + (cTRBTRE)->CDTPDC + (cTRBTRE)->EMISDC + (cTRBTRE)->SERDC + (cTRBTRE)->NRDC)
						 	If IIf(nLoop == 0, GW1->GW1_CDREM == GV8->GV8_CDREM, GW1->GW1_CDDEST == GV8->GV8_CDREM)
								lRotaVld := .T.
								If AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA}) == 0
									AAdd(aChvRot, {(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA, 1})
								EndIf
							Endif
						EndIf

					Endif

					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + AllTrim(GV8->GV8_CDREM) + " - " + cDsOrig + ")-> OK", STR0603 + " (" + AllTrim(GV8->GV8_CDREM) + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				EndIf
				AddToLog(CRLF)

				If cTpOrig == "2" .And. (lRotaVld .OR. (lSimulacao .AND. iTipoSim == 0))

					lRotaVldDes := .T.

				ElseIf lRotaVld .OR. (lSimulacao .AND. iTipoSim == 0) // 0-Simulação Geral, 1-Simulação Específica
					lRotaVldDes := .F.
					lFxCEPDes   := .F.
					//----DESTINO----
					cDsDest := ""
					cTPDest := GV8->GV8_TPDEST
					AddToLog("          " + STR0610 + " " + AllTrim(GFEFldInfo("GV8_TPDEST",cTPDest,2))) //"Tipo Destino:"
					If cTPDest == "1" //Cidade
						cDsDest := AllTrim(Posicione("GU7",1,xFilial("GU7")+GV8->GV8_NRCIDS,"GU7_NMCID"))
						If Alltrim(cCidDes) == Alltrim(GV8->GV8_NRCIDS)
							lRotaVldDes := .T.
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + GV8->GV8_NRCIDS + " - " + cDsDest + ")-> OK", STR0603 + " (" + GV8->GV8_NRCIDS + " - " + cDsDest + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
					ElseIf cTPDest == "2" //Distancia
						dbSelectArea(cTRBAGRU)
						dbSetOrder(01)
						If dbSeek(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"))
							cDsDest := SubStr("Dist.: "+AllTrim(STR((cTRBAGRU)->DISTAN)),1,23)
							If (cTRBAGRU)->DISTAN > GV8->GV8_DSTDEI .And. (cTRBAGRU)->DISTAN <= GV8->GV8_DSTDEF
								lRotaVldDes := .T.
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cDsDest + ")-> OK", STR0603 + " (" + cValToChar(GV8->GV8_DSTORI) + " - " + cValToChar(GV8->GV8_DSTORF) + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
					ElseIf cTPDest == "3" //Regiao

						aAreaTRE := (cTRBTRE)->( GetArea() )

						cTrcDes := (cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC
						cTrpDes := (cTRBTRE)->CDTRP
						(cTRBTRE)->( dbSkip() )
						If !(cTRBTRE)->( Eof() ) .And. cTrcDes == (cTRBTRE)->CDTPDC+(cTRBTRE)->EMISDC+(cTRBTRE)->SERDC+(cTRBTRE)->NRDC
							lLstTre := .F.
						Else
							lLstTre := .T.
						EndIf

						RestArea(aAreaTRE)

						dbSelectArea("GW1")
						GW1->( dbSetOrder(1) )
						If GW1->( dbSeek(xFilial("GW1") + cTrcDes) )
							If GFEUSADO("GW1_NRREG")
								cInfRegDC := GW1->GW1_NRREG
							EndIf
							cDCDest   := GW1->GW1_CDDEST
						EndIf

						If (AllTrim(cDCDest) == "")
							dbSelectArea(cTRBDOC)
							dbSetOrder(2)
							If dbSeek(cTrcDes)
								cDCDest   := (cTRBDOC)->CDDEST
							EndIf
						EndIf

						If (lRegDC := lLstTre .And. !Empty(cInfRegDC))
							cSelDC := cInfRegDC
						Else
							cSelDC := GV8->GV8_NRREDS
						EndIf

						dbSelectArea("GUA")
						GUA->( dbSetOrder(01) )
						If GUA->( dbSeek(xFilial("GUA")+cSelDC+cCidDes) )
							dbSelectArea("GU9")
							GU9->( dbSetOrder(01) )
							GU9->( dbSeek(xFilial("GU9")+GUA->GUA_NRREG) )
							cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+cSelDC,"GU9_NMREG"))
							If GU9->GU9_SIT == "1"
								lRotaVldDes := .T.
								lCidDes := .T.
							EndIf
						Else // verifica se regiao eh demais cidades ou está dentro da faixa de CEP

							If !lLstTre

								cCepDes := Posicione("GU3",1,xFilial("GU3")+cTrpDes,"GU3_CEP")

								If Empty(cCepDes)
									cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+GV8->GV8_NRREDS,"GU9_NMREG")) + "; " + STR0608 + " '" + cTrpDes + "' " + STR0625 // "Transportador" ### "não possui CEP."
								EndIf

							Else
								dbSelectArea(cTRBAGRU)
								dbSetOrder(01)
								dbSeek(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"))

								dbSelectArea(cTRBDOC)
								dbSetOrder(02)
								dbSeek(GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)

								If !Empty((cTRBAGRU)->CEPD)
									cCepDes := (cTRBAGRU)->CEPD
								ElseIf (cTRBTRE)->PAGAR == "1" .and. !Empty((cTRBDOC)->ENTCEP) .and. Alltrim(cCidDes) == Alltrim(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC"))
									cCepDes := (cTRBDOC)->ENTCEP
								Else
									IF (Alltrim(cCidDes) != Alltrim(Posicione("GU3",1,xFilial("GU3")+cDCDest,"GU3_NRCID")))
										cChaveDes := GW1->GW1_FILIAL + GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC + '02'
										cDCDest:= Posicione("GWU",1,cChaveDes,"GWU_CDTRP")
									EndIf
						 				cCepDes := Posicione("GU3",1,xFilial("GU3")+cDCDest,"GU3_CEP")
						 		EndIf

						 		If Empty(cCepDes)
									cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+cSelDC,"GU9_NMREG")) + "; " + STR0629 + " '" + cDCDest + "' " + STR0625 // "Destinatário" ### "não possui CEP."
								EndIf

							EndIf

							If !Empty(cCepDes)

								cCepDes := GetDtoVal(cCepDes)

								dbSelectArea("GUL") //Verifica faixa de CEP
								GUL->( dbSetOrder(1) )
								GUL->( dbSeek(xFilial("GUL") + cSelDC) )

	                     While !GUL->( Eof() ) .And. GUL->GUL_FILIAL == xFilial("GUL") .And. GUL->GUL_NRREG == cSelDC

	                        If GetDtoVal(GUL->GUL_CEPINI) <= cCepDes .And. cCepDes <= GetDtoVal(GUL->GUL_CEPFIM)

		                        cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+cSelDC,"GU9_NMREG")) + "; " + STR0626 + " : " + GUL->GUL_CEPINI + ", " + STR0627 + " : " + GUL->GUL_CEPFIM + ". " + STR0628 + " : " + AllTrim(Str(cCepDes)) // "Faixa de CEP inicial" ### "Final" ### "CEP selecionado"

		                        dbSelectArea("GU9")
										GU9->( dbSetOrder(1) )
										If GU9->( dbSeek(xFilial("GU9")+cSelDC) )
											If GU9->GU9_SIT == "1"
												lRotaVldDes := .T.
				                        lFxCEPDes   := .T.
											EndIf
										EndIf
	                           Exit
	                        EndIf

	                        dbSelectArea("GUL")
	                        GUL->( dbSkip() )
	                     EndDo

						    EndIf

							If !lFxCEPDes
								dbSelectArea("GU7")
								dbSetOrder(01)
								If dbSeek(xFilial("GU7")+cCidDes)
									dbSelectArea("GU9")
									dbSetOrder(01)
									If dbSeek(xFilial("GU9")+cSelDC)
										If GU9->GU9_DEMCID == "1" .And. alltrim(GU9->GU9_CDUF) == alltrim(GU7->GU7_CDUF) .And. GU9->GU9_SIT == "1"
											lRotaVldDes := .T.
											lDemaisDes:= .T.
											cDsDest := STR0605 + " ("+GU9->GU9_CDUF+")" //"Demais Cidades"
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cSelDC + " - " + AllTrim(cDsDest) + IIf(lRegDC," - " + STR0630, "") + ")-> OK", STR0606 + " (" + cSelDC + " - " + AllTrim(cDsDest) + IIf(lRegDC,STR0630, "") + ") -> " + STR0609)) //"Correspondente" ### "Não localizada" ### "INVALIDO"
					ElseIf cTPDest == "4" //Pais/UF
						dbSelectArea("GU7")
						dbSetOrder(01)
						If dbSeek(xFilial("GU7")+cCidDes)
							If GU7->GU7_CDUF == GV8->GV8_CDUFDS .And. GU7->GU7_CDPAIS == GV8->GV8_CDPADS
								lRotaVldDes := .T.
								cDsDest := AllTrim(SubStr(Posicione("SYA",1,xFilial("SYA")+GV8->GV8_CDPADS,"YA_DESCR"),1,18))+" - "+GU7->GU7_CDUF
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cDsDest + ")-> OK", STR0607)) //"Correspondente" ### "Diferente / cidade não localizada -> INVALIDO"
					ElseIf cTPDest == "5" //Destinatário
						DbSelectArea("GU3")
						DbSetOrder(1)
						DbSeek(XFILIAL("GU3")+GV8->GV8_CDDEST)
						cDsDest := AllTrim(GU3->GU3_NMEMIT) //"Destinatario "

						If (lSimulacao .AND. iTipoSim == 0)
							If GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDDEST") == GV8->GV8_CDDEST .And. ;
							 	   ((Empty(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")) .And. GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC") != PadR("0", TamSX3("GW1_ENTNRC")[1])) .Or. (Alltrim(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")) == Alltrim(GU3->GU3_NRCID)))
									lRotaVldDes := .T.

								If (nPos := AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA})) != 0
									aChvRot[nPos][2]++
								Else
									AAdd(aChvRot, {(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA, 1})
								EndIf

							 Endif

						Else
							dbSelectArea("GW1")
							dbSetOrder(1)
							If dbSeek(xFilial("GW1") + (cTRBTRE)->CDTPDC + (cTRBTRE)->EMISDC + (cTRBTRE)->SERDC + (cTRBTRE)->NRDC)
							 	If IIf(nLoop == 0, GW1->GW1_CDDEST == GV8->GV8_CDDEST, GW1->GW1_CDREM == GV8->GV8_CDDEST) .And. ;
							 	   ((Empty(GW1->GW1_ENTNRC) .And. GW1->GW1_ENTNRC != PadR("0", TamSX3("GW1_ENTNRC")[1])) .Or. (GW1->GW1_ENTNRC == GU3->GU3_NRCID))
									lRotaVldDes := .T.

								If (nPos := AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA})) != 0
									aChvRot[nPos][2]++
								Else
									AAdd(aChvRot, {(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA, 1})
								EndIf

							   Endif
							EndIf

						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + AllTrim(GV8->GV8_CDDEST) + " - " + cDsDest + ")-> OK", STR0603 + " (" + AllTrim(GV8->GV8_CDDEST) + " - " + cDsDest + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
					EndIf
				AddToLog(CRLF)
				EndIf

				//caso rota seja invalida, porem duplo sentido, loop verifica sentido inverso
				If (!lRotaVld .Or. !lRotaVldDes) .And. GV8->GV8_DUPSEN == "1" .And. nLoop++ == 0
					cCidOri := (cTRBTRE)->DESTIN
					cCidDes := (cTRBTRE)->ORIGEM
					Loop
				EndIf

				//rota invalida e' excluida
				If !lRotaVld .Or. !lRotaVldDes
					If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
						dbSelectArea(cTRBSIM)
						dbSetOrder(2)
						If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
							RecLock(cTRBSIM,.F.)
							(cTRBSIM)->VALROT := "NAO"
							(cTRBSIM)->DESROT := STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest
							MsUnLock(cTRBSIM)
						EndIf
					EndIf

					If (nPos := AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA})) != 0
						ADel(aChvRot,nPos)
						ASize(aChvRot,Len(aChvRot)-1)
					EndIf

					dbSelectArea(cTRBSTF)
					RecLock(cTRBSTF,.F.)
					dbDelete()
					MsUnLock(cTRBSTF)

				Else
					//grava descricao da rota
					If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
						dbSelectArea(cTRBSIM)
						dbSetOrder(2)
						If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
							RecLock(cTRBSIM,.F.)
							(cTRBSIM)->VALROT := "SIM"
							(cTRBSIM)->ROTSEL := "1"
							(cTRBSIM)->DESROT := STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest
							MsUnLock(cTRBSIM)
						EndIf
					EndIf

					dbSelectArea(cTRBSTF)
					RecLock(cTRBSTF,.F.)
					(cTRBSTF)->DESROT := STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest
					MsUnLock(cTRBSTF)
					
					If lDemaisOri
						aAdd(aRotDemOri,{(cTRBSTF)->EMIVIN,(cTRBSTF)->TABVIN,(cTRBSTF)->NRNEG,(cTRBSTF)->NRROTA})
						lDemaisOri := .F.
					EndIf

					If lDemaisDes
						aAdd(aRotDemDes,{(cTRBSTF)->EMIVIN,(cTRBSTF)->TABVIN,(cTRBSTF)->NRNEG,(cTRBSTF)->NRROTA})
						lDemaisDes := .F.
					EndIf

					If lCidOri
						aAdd(aRotCidOri,{(cTRBSTF)->EMIVIN,(cTRBSTF)->TABVIN,(cTRBSTF)->NRNEG,(cTRBSTF)->NRROTA})
						lCidOri := .F.
					EndIf

					If lCidDes
						aAdd(aRotCidDes,{(cTRBSTF)->EMIVIN,(cTRBSTF)->TABVIN,(cTRBSTF)->NRNEG,(cTRBSTF)->NRROTA})
						lCidDes := .F.
					EndIf
				EndIf

				nLoop := 0

				dbSelectArea(cTRBSTF)
				dbSkip()
			EndDo

			//Caso array não esteja vazio indica que há rotas por remetente/destinatário que devem ser priorizadas.
			If !Empty(aChvRot) .AND. !(lSimulacao .AND. iTipoSim == 0)

				AddToLog(CRLF)

				If AScan(aChvRot, {|x| x[2] == 2}) != 0
					AddToLog("        Foram encontradas rotas válidas por Remetente e Destinatário, elas serão priorizadas na seleção, " + ;
							 "as demais rotas serão eliminadas." + CRLF)
					nX := 1
					While nX <= Len(aChvRot)
						If aChvRot[nX][2] == 2
							nX++
						Else
							ADel(aChvRot,nX)
							ASize(aChvRot,Len(aChvRot)-1)
						EndIf
					EndDo
				Else
					AddToLog("        Foram encontradas rotas válidas por Remetente ou Destinatário, elas serão priorizadas na seleção, " + ;
							 "as demais rotas serão eliminadas." + CRLF)
				EndIf

				//Percorre rotas pré-selecionadas e apaga as que não pertencem as rotas por remetente/destinatário
				dbSelectArea(cTRBSTF)
				(cTRBSTF)->( dbSetOrder(1) )
				(cTRBSTF)->( dbGoTop() )
				While !(cTRBSTF)->( Eof() )
					AddToLog(CRLF + "          Transp " + AllTrim((cTRBSTF)->CDTRP) + "; Tabela " + AllTrim((cTRBSTF)->NRTAB) + "; Negoc. " + AllTrim((cTRBSTF)->NRNEG) + ;
							 "; Rota " + AllTrim((cTRBSTF)->NRROTA) + "; Tp.Tab. " + If((cTRBSTF)->TPTAB=="1", STR0598, STR0599))
					If (nPos := AScan(aChvRot,{|x| x[1] == (cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA})) == 0
						RecLock(cTRBSTF, .F.)
							dbDelete()
						MsUnlock(cTRBSTF)
						AddToLog(" -> ELIMINADA" + CRLF)
					Else
						AddToLog(" -> PRIORIZADA" + CRLF)
					EndIf

					dbSelectArea(cTRBSTF)
					(cTRBSTF)->( dbSkip() )
				EndDo

			EndIf

			//------------------------------------------------------------------------------------------
			// Se existirem rotas específicas, deve verificar se existem rotas do tipo demais cidades
			// para o mesmo transportador/tabela de frete/negociação, e removê-las da tabela temporária.
			// O sistema deve considerar, para efeito de cálculo, sempre as rotas mais específicas.
			//------------------------------------------------------------------------------------------
			If Len(aRotCidOri) > 0
				For nX := 1 to Len(aRotDemOri)
					dbSelectArea(cTRBSTF)
					dbSetOrder(03)
					// Verifica se a rota ainda não foi eliminada da tabela temporária
					If dbSeek(aRotDemOri[nX,1]+aRotDemOri[nX,2]+aRotDemOri[nX,3]+aRotDemOri[nX,4])
						// Verifica se a rota demais cidadades diz respeito ao mesmo transportador/tab. frete/negociação
						If AScan(aRotCidOri,{|x| x[1]+x[2]+x[3] == aRotDemOri[nX,1]+aRotDemOri[nX,2]+aRotDemOri[nX,3]}) > 0
							dbSelectArea("GV8")
							dbSetOrder(1)
							If dbSeek(xFilial("GV8") + (cTRBSTF)->EMIVIN + (cTRBSTF)->TABVIN + (cTRBSTF)->NRNEG + (cTRBSTF)->NRROTA )
								dbSelectArea("GU9")
								GU9->( dbSetOrder(1) )
								If GU9->( dbSeek(xFilial("GU9")+GV8->GV8_NRREOR) )
									If GU9->GU9_DEMCID == '1'
										// Elimina a rota demais cidades
										RecLock(cTRBSTF,.F.)
										(cTRBSTF)->(DbDelete())
										(cTRBSTF)->(MsUnlock())
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				Next nX
			EndIf

			If Len(aRotCidDes) > 0
				For nX := 1 to Len(aRotDemDes)
					dbSelectArea(cTRBSTF)
					dbSetOrder(03)
					// Verifica se a rota ainda não foi eliminada da tabela temporária
					If dbSeek(aRotDemDes[nX,1]+aRotDemDes[nX,2]+aRotDemDes[nX,3]+aRotDemDes[nX,4])
						// Verifica se a rota demais cidadades diz respeito ao mesmo transportador/tab. frete/negociação
						If AScan(aRotCidDes,{|x| x[1]+x[2]+x[3] == aRotDemDes[nX,1]+aRotDemDes[nX,2]+aRotDemDes[nX,3]}) > 0
							dbSelectArea("GV8")
							dbSetOrder(1)
							If dbSeek(xFilial("GV8") + (cTRBSTF)->EMIVIN + (cTRBSTF)->TABVIN + (cTRBSTF)->NRNEG + (cTRBSTF)->NRROTA )
								dbSelectArea("GU9")
								GU9->( dbSetOrder(1) )
								If GU9->( dbSeek(xFilial("GU9")+GV8->GV8_NRREDS) )
									If GU9->GU9_DEMCID == '1'
										// Elimina a rota demais cidades
										RecLock(cTRBSTF,.F.)
										(cTRBSTF)->(DbDelete())
										(cTRBSTF)->(MsUnlock())
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				Next nX
			EndIf

			//percorre tabelas pre-selecionadas
			AddToLog(CRLF + STR0073 + CRLF) //"    # Filtrando tabelas pre-selecionadas - FAIXAS/TIPO VEICULOS: "

			dbSelectArea(cTRBSTF)
			(cTRBSTF)->( dbGoTop() )
			While !(cTRBSTF)->( Eof() )

				nQtPrazo := 0

				AddToLog(CRLF + STR0074 + (cTRBSTF)->EMIVIN + STR0067 + (cTRBSTF)->TABVIN + STR0068 + (cTRBSTF)->NRNEG +; //"      Transp. "###"; Tabela "###"; Negoc. "
				         STR0069 + (cTRBSTF)->NRROTA + STR0075 + If((cTRBSTF)->TPTAB=="1", STR0076, STR0077) + CRLF) //"; Rota "###"; Tp.Tab. "###"Normal"###"Vinculo"

				nPesCub := GFEPesoCub((cTRBSTF)->QTKGM3, (cTRBTCF)->CDCLFR, (cTRBTCF)->NRCALC)

				If (cTRBSTF)->TPLOTA == "1"  //tipo lotacao : 1=carga fracionada
					//***************
					//*VALIDA FAIXAS*
					//***************
					nQtdFaixa := 0
					nPesCub   := 0

				 	AddToLog(STR0612 + GFEFldInfo("GV9_ATRFAI",IIf((cTRBSTF)->ATRFAI=="10","8",(cTRBSTF)->ATRFAI),2)) //"        Faixa baseada em "
					nQtdFaixa := GFEQtdeComp(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"),;
  			                                 (cTRBTCF)->NRCALC,;
			                                 (cTRBTCF)->CDCLFR,;
			                                 (cTRBSTF)->ATRFAI,;
			                                 (cTRBTCF)->QTDE  ,;
  					                         (cTRBTCF)->PESOR ,;
			                                 (cTRBTCF)->VALOR ,;
			                                 (cTRBTCF)->VOLUME,;
			                                 (cTRBSTF)->QTKGM3,;
			                                 @nPesCub         ,; // Peso cubado a ser atualizado pela função
			                                 (cTRBSTF)->UNIFAI,;
			                                 (cTRBTCF)->QTDALT,;
			                                 0,;
			                                 "1",;
			                                 If(!Empty(cTpLocEntr), "1",""),;
			                                 GetLocEntr((cTRBTCF)->NRCALC))

					AddToLog(" " + cValToChar(nQtdFaixa) + CRLF)

					cCodFaixa := ""
					//seleciona faixa valida para o valor encontrado
					dbSelectArea("GV7")
					dbSetOrder(01)
					dbSeek(xFilial("GV7")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG,.T.)
					While !Eof() .And. ;
						GV7->GV7_FILIAL == xFilial("GV7")   .And. GV7->GV7_CDEMIT == (cTRBSTF)->CDTRP .And.;
						GV7->GV7_NRTAB  == (cTRBSTF)->NRTAB .And. GV7->GV7_NRNEG  == (cTRBSTF)->NRNEG

						If nQtdFaixa <= GV7->GV7_QTFXFI
							cCodFaixa		:= GV7->GV7_CDFXTV
							Exit
						EndIf

						dbSelectArea("GV7")
						dbSkip()
					EndDo

					//grava faixa para tabela de frete se houver tarifa para a tabela de frete
					If !Empty(cCodFaixa)

						// Início Ponto de Entrada Engepack
						lTariVali := .T.
						If ExistBlock("GFEXFB01")
						   	lTariVali := ExecBlock("GFEXFB01",.f.,.f.,{cCodFaixa})
						EndIf
						// Fim Ponto de Entrada Engepack

						dbSelectArea("GV6")
						dbSetOrder(01)
						If dbSeek(xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+cCodFaixa+(cTRBSTF)->NRROTA) .And. lTariVali

							If GV6->GV6_CONSPZ == "0" // Tabela de prazos
								aTabPrazo    := GFEPrazoTre(xFilial("GWU"), (cTRBTRE)->CDTPDC, (cTRBTRE)->EMISDC, (cTRBTRE)->SERDC, (cTRBTRE)->NRDC, (cTRBTRE)->SEQ)

								// Classificação de Frete
								aTabPrazo[10] := (cTRBTCF)->CDCLFR

					            //////// CEP DE/ORIGEM ////////
           						aTabPrazo[13] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[1],"GU3_CEP")
            		            //////// CEP DE/ORIGEM ////////

		                        //////// CEP PARA/DESTINO ////////
			            			aTabPrazo[14] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[2],"GU3_CEP")
		                        //////// CEP PARA/DESTINO ////////

								aRetTabPrazo := GFETabPrazo(aTabPrazo)
								If aRetTabPrazo[5]
									nQtPrazo := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_PRAZO")
									cContPz  := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_TPPRAZ") // 0=Dias Corridos; 1=Dias Uteis; 2=Horas

									If cContPz == "2"
										nQtPrazo := nQtPrazo * 24
									EndIf
								Else
									nQtPrazo := Nil //Não há tabela de prazos cadastrada
								EndIf

							ElseIf GV6->GV6_CONSPZ == "1" // Tarifas

								nQtPrazo := GV6->GV6_QTPRAZ
								cContPz  := GV6->GV6_CONTPZ

								If GV6->GV6_TPPRAZ == "2"
									nQtPrazo := GV6->GV6_QTPRAZ * 24
								EndIf
							EndIf

							dbSelectArea(cTRBSTF)
							RecLock(cTRBSTF,.F.)
							(cTRBSTF)->CDFXTV := cCodFaixa
							(cTRBSTF)->PRAZO  := nQtPrazo
							(cTRBSTF)->TPVCFX := "FAIXAS"
							(cTRBSTF)->CONTPZ := cContPz
							MsUnLock(cTRBSTF)
							If lSimulacao .AND. iTipoSim == 0
								dbSelectArea(cTRBSIM)
								dbSetOrder(2)
								If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
									RecLock(cTRBSIM,.F.)
									(cTRBSIM)->VALFAI := "SIM"
									(cTRBSIM)->QTFAIXA := nQtdFaixa
									MsUnLock(cTRBSIM)
								EndIf
							EndIf
							AddToLog("      *** " + STR0613 + cCodFaixa + " (" + STR0614 + cValToChar(nQtdFaixa) + ")" + CRLF) //"Faixa selecionada " ### "Qtd "
						Else
							AddToLog("      *** " + STR0615 + cCodFaixa + " (" + STR0614 + cValToChar(nQtdFaixa) + ")." + CRLF) //"Não existe tarifa para a faixa " ### "Qtd "
						EndIf
					Else
						AddToLog("      *** " + STR0616 + STR0614 + cValToChar(nQtdFaixa) + ")." + CRLF)//"Não existem faixas válidas para a tabela (" ### "Qtd "
					EndIf

					//exclui tabela de frete selecionada caso nao haja faixa
					If Empty((cTRBSTF)->CDFXTV)
	  					If lSimulacao .AND. iTipoSim == 0
							dbSelectArea(cTRBSIM)
							dbSetOrder(2)
							If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
								RecLock(cTRBSIM,.F.)
								(cTRBSIM)->VALFAI := "NAO"
								MsUnLock(cTRBSIM)
							EndIf
						Else
							RecLock(cTRBSTF,.F.)
							dbDelete()
							MsUnLock(cTRBSTF)
						EndIf
		  			Else
						RecLock(cTRBSTF,.F.)
						(cTRBSTF)->QTFAIXA := nQtdFaixa
						MsUnLock(cTRBSTF)
					EndIf
				Else //tipo lotacao : 2=carga fechada  ou 3 = Veículo Dedicado
					If (cTRBSTF)->TPLOTA == "3"
						lTpLota3 := .T.
					EndIf
					//*********************
					//*VALIDA TIPO VEICULO*
					//*********************
					// Início Ponto de Entrada Harley Davidson
					lSmlVei := .F.
					If ExistBlock("GFEXFB03")
					   	lSmlVei := ExecBlock("GFEXFB03",.f.,.f.,{lSimulacao})
					EndIf
					// Fim Ponto de Entrada Harley Davidson
					//posiciona no agrupador para selecionar cod. tipo veiculo
					dbSelectArea(cTRBAGRU)
					dbSetOrder(01)
					If dbSeek(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"))
						//Se não houver tipo de veiculo informado no agrupador, utiliza o do trecho
						cCdTpVei := If( Empty( (cTRBAGRU)->CDTPVC ),(cTRBTRE)->CDTPVC,(cTRBAGRU)->CDTPVC )
						If !Empty(cCdTpVei) .Or. lSmlVei
							//percorre faixa/tp veiculo tabela de frete procurando o mesmo tipo de veiculo
							dbSelectArea("GV7")
							dbSetOrder(01)
							dbSeek(xFilial("GV7")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG,.T.)
							While !Eof() .And. ;
								GV7->GV7_FILIAL == xFilial("GV7")   .And. GV7->GV7_CDEMIT == (cTRBSTF)->CDTRP .And.;
								GV7->GV7_NRTAB  == (cTRBSTF)->NRTAB .And. GV7->GV7_NRNEG  == (cTRBSTF)->NRNEG

								// Início Ponto de Entrada Engepack
								lTariVali := .T.
								If ExistBlock("GFEXFB01")	
								   	lTariVali := ExecBlock("GFEXFB01",.f.,.f.,{GV7->GV7_CDFXTV})
								EndIf
								// Fim Ponto de Entrada Engepack
								If (cCdTpVei == GV7->GV7_CDTPVC .And. lTariVali) .Or. lSmlVei

									// Verifica o prazo
									dbSelectArea("GV6")
									dbSetOrder(01)
									If dbSeek(xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+GV7->GV7_CDFXTV+(cTRBSTF)->NRROTA)
										If GV6->GV6_CONSPZ == "0" // Tabela de prazos
											aTabPrazo    := GFEPrazoTre(xFilial("GW1"), (cTRBTRE)->CDTPDC, (cTRBTRE)->EMISDC, (cTRBTRE)->SERDC, (cTRBTRE)->NRDC, (cTRBTRE)->SEQ)
											aTabPrazo[10] := (cTRBTCF)->CDCLFR
								            //////// CEP DE/ORIGEM ////////
           									aTabPrazo[13] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[1],"GU3_CEP")
		            			            //////// CEP DE/ORIGEM ////////

					                        //////// CEP PARA/DESTINO ////////
						            			aTabPrazo[14] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[2],"GU3_CEP")
			            		            //////// CEP PARA/DESTINO ////////

											aRetTabPrazo := GFETabPrazo(aTabPrazo)
											If aRetTabPrazo[5]
												nQtPrazo := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_PRAZO")
												cContPz  := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_TPPRAZ") // 0=Dias Corridos; 1=Dias Uteis; 2=Horas

												If cContPz == "2"
													nQtPrazo := nQtPrazo * 24
												EndIf
											Else
												nQtPrazo := Nil //Não há tabela de prazos cadastrada
											EndIf

										ElseIf GV6->GV6_CONSPZ == "1" // Tarifas

											nQtPrazo := GV6->GV6_QTPRAZ
											cContPz  := GV6->GV6_CONTPZ

											If GV6->GV6_TPPRAZ == "2"
												nQtPrazo := GV6->GV6_QTPRAZ * 24
											EndIf
										EndIf

										//grava tipo veiculo para tabela de frete
										dbSelectArea(cTRBSTF)
										RecLock(cTRBSTF,.F.)
										(cTRBSTF)->CDTPVC := cCdTpVei
										(cTRBSTF)->CDFXTV := GV7->GV7_CDFXTV
										If lVerDiver
											(cTRBSTF)->QTCOTA	:= GV7->GV7_QTCOTA
											(cTRBSTF)->VLALUG	:= GV7->GV7_VLALUG
											(cTRBSTF)->FRQKM	:= GV7->GV7_FRQKM
											(cTRBSTF)->VLKMEX	:= GV7->GV7_VLKMEX
										EndIf
										(cTRBSTF)->PRAZO  := nQtPrazo
										(cTRBSTF)->TPVCFX := "VEICULOS"
										MsUnLock(cTRBSTF)

										If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
											dbSelectArea(cTRBSIM)
											dbSetOrder(2)
											If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
												RecLock(cTRBSIM,.F.)
												(cTRBSIM)->VALTPVC := "SIM"
												MsUnLock(cTRBSIM)
											EndIf
										EndIf

										AddToLog("      *** " + STR0613 + cCodFaixa + STR0617 + (cTRBSTF)->CDFXTV + "). " + STR0618 + cValtoChar(nQtPrazo) + CRLF) //"Faixa selecionada " ### " (Tipo Veiculo " ### "Prazo (em horas): "
									EndIf
								EndIf

								dbSelectArea("GV7")
								dbSkip()
							EndDo
						EndIf
					EndIf

					//exclui rota/tipo de veículo selecionado caso nao haja tipo veiculo
						If Empty((cTRBSTF)->CDTPVC)

						//Pode não existir tarifa para faixa/tipo de veículo ou
						//Pode não haver grupos de entrega (???) para a TABELA.
						If !Empty(cCdTpVei) 
							AddToLog("      *** Não existe tarifa para a faixa (Tipo veículo). " + CRLF) //"Não existe tarifa para a faixa (Tipo de veículo " ### ").
						Else
							AddToLog("      *** " + STR0619 + CRLF) //"Nao existem faixas de tipo de veículo válidas para a tabela."
						EndIf
						If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
							dbSelectArea(cTRBSIM)
							dbSetOrder(2)
							If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
								RecLock(cTRBSIM,.F.)
								(cTRBSIM)->VALTPVC := "NAO"
								MsUnLock(cTRBSIM)
							EndIf
						Else
						  	RecLock(cTRBSTF,.F.)
						  	dbDelete()
							MsUnLock(cTRBSTF)
						EndIf

					ElseIf (cTRBSTF)->TPLOTA $ "2;3"

						AAdd(aDelTpVc, (cTRBSTF)->NRROM + (cTRBSTF)->NRTAB + (cTRBSTF)->NRNEG + (cTRBSTF)->NRROTA)

					EndIf
				EndIf

				dbSelectArea(cTRBSTF)
				dbSkip()
			EndDo

			//************************
			//*VALIDA DATA VIGENCIA  *
			//************************
			If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
				dbSelectArea(cTRBSTF)
				dbSetOrder(03)
				dbGoTop()
				While !Eof()
					dbSelectArea(cTRBSIM)
					dbSetOrder(2)
					If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
						While !Eof() .And. (cTRBSIM)->NRCALC  == (cTRBSTF)->NRCALC .And. (cTRBSIM)->CDCLFR  == (cTRBSTF)->CDCLFR .And. (cTRBSIM)->CDTPOP  == (cTRBSTF)->CDTPOP .And.;
										   (cTRBSIM)->EMIVIN  == (cTRBSTF)->EMIVIN .And. (cTRBSIM)->TABVIN  == (cTRBSTF)->TABVIN .And. (cTRBSIM)->NRNEG   == (cTRBSTF)->NRNEG  .And. (cTRBSIM)->NRROTA  == (cTRBSTF)->NRROTA
	           	               	If (cTRBSIM)->VALROT == "NAO" .OR. ((cTRBSIM)->VALFAI == "NAO" .OR. (cTRBSIM)->VALTPVC == "NAO") .OR. (cTRBSIM)->VALDATA == "NAO"
									RecLock(cTRBSTF,.F.)
								  	dbDelete()
									MsUnLock(cTRBSTF)
								EndIf
		   			   		dbSelectArea(cTRBSIM)
		   			   		dbSkip()
		   				EndDo
					Endif
					dbSelectArea(cTRBSTF)
					dbSkip()
				EndDo

				dbSelectArea(cTRBSTF)

			Endif

			AddToLog(CRLF + STR0620 + CRLF + CRLF) //"    # Filtrando tabelas pre-selecionadas - DATA VIGÊNCIA: "
			cChave := ""
			dbSelectArea(cTRBSTF)
			dbSetOrder(03)
			dbGoTop()
			While !Eof()

				aGV9 := {/* chave, quantidade de dias que a tabela esta vigente, nr.tab, nr.neg, transportador */}
				cChave := (cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN
				While !Eof() .And. (cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN == cChave
					aAdd(aGV9,{(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG,dDataBase-(cTRBSTF)->DTVALI,(cTRBSTF)->TABVIN,(cTRBSTF)->NRNEG,(cTRBSTF)->EMIVIN})
					dbSelectArea(cTRBSTF)
					dbSkip()
				EndDo
				nRec := (cTRBSTF)->(RecNo())
				aSort(aGV9,,,{|x,y|x[2] < y[2]}) //ordena por tempo de vigencia, sendo a posicao 1 a menor vigencia

				AddToLog(STR0074 + aGV9[1,5] + STR0078 + aGV9[1,3] + STR0079 + aGV9[1,4] + STR0080 + DTOC(dDataBase-aGV9[1,2]) + " (" + cValToChar(aGV9[1,2]) + STR0081 + CRLF) //"      Tabela "###", Negoc "###" vigente desde "###" dias) -> OK"

				For nX := 2 To Len(aGV9)
					AddToLog(STR0074 + aGV9[nX,5] + STR0078 + aGV9[nX,3] + STR0079 + aGV9[nX,4] + STR0080 + DTOC(dDataBase-aGV9[nX,2]) + " (" + cValToChar(aGV9[nX,2]) + STR0082) //"      Tabela "###", Negoc "###" vigente desde "###" dias)"
					If (aGV9[nX,2] != aGV9[1,2]) //se a vigencia nao for igual a vigencia da negociacao que e' valida
						dbSelectArea(cTRBSTF)
						dbSetOrder(03)
						If dbSeek(aGV9[nX,1])
					  		If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
								dbSelectArea(cTRBSIM)
								dbSetOrder(2)
								If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
									RecLock(cTRBSIM,.F.)
									(cTRBSIM)->VALDATA := "NAO"
									MsUnLock(cTRBSIM)
								EndIf
							Else
								RecLock(cTRBSTF,.F.)
						  		dbDelete()
								MsUnLocK(cTRBSTF)
				   			EndIf
							AddToLog(STR0083 + CRLF) //" -> INVALIDO"
						EndIf
					Else
						AddToLog(STR0084 + CRLF) //" -> OK"
					EndIf
				Next nX
				(cTRBSTF)->(dbGoTo(nRec))
			EndDo

			If lSimulacao .AND. iTipoSim == 0

				dbSelectArea(cTRBSTF)
				dbSetOrder(1)
				dbgotop()
				While !Eof()
				    dbSelectArea(cTRBSIM)
					dbSetOrder(2)
					If dbSeek((cTRBSTF)->NRCALC+(cTRBSTF)->CDCLFR+(cTRBSTF)->CDTPOP+(cTRBSTF)->EMIVIN+(cTRBSTF)->TABVIN+(cTRBSTF)->NRNEG+(cTRBSTF)->NRROTA)
						If (cTRBSIM)->VALROT == "NAO" .OR. ((cTRBSIM)->VALFAI == "NAO" .OR. (cTRBSIM)->VALTPVC == "NAO") .OR. (cTRBSIM)->VALDATA == "NAO"
							RecLock(cTRBSTF,.F.)
							dbDelete()
							MsUnLock(cTRBSTF)
						Else
							RecLock(cTRBSIM,.F.)
							(cTRBSIM)->SELEC  := "1"
							(cTRBSIM)->CDFXTV := (cTRBSTF)->CDFXTV
							(cTRBSIM)->CDTPVC := (cTRBSTF)->CDTPVC
							MsUnLock(cTRBSIM)
						EndIf
					EndIf
				    dbSelectArea(cTRBSTF)
				    dbSkip()
				EndDo

			ElseIf !Empty(aDelTpVc)

				//Percorre tabelas pré-selecionadas e apaga caso haja tabela informada por tipo de veículo
				dbSelectArea(cTRBSTF)
				(cTRBSTF)->( dbSetOrder(1) )

				For nX := 1 To Len(aDelTpVc)

					If (cTRBSTF)->( dbSeek(aDelTpVc[nX]) )

						AddToLog(CRLF + "        Foram encontradas Tabelas de Frete por Tipo de Veículo válidas, elas serão priorizadas na seleção, " + ;
							 "as demais rotas serão eliminadas." + CRLF)

						(cTRBSTF)->( dbGoTop() )
						While !(cTRBSTF)->( Eof() )

							AddToLog(CRLF + "          Transp " + AllTrim((cTRBSTF)->CDTRP) + "; Tabela " + AllTrim((cTRBSTF)->NRTAB) + "; Negoc. " + AllTrim((cTRBSTF)->NRNEG) + ;
									 "; Rota " + AllTrim((cTRBSTF)->NRROTA) + "; Tp.Tab. " + If((cTRBSTF)->TPTAB=="1", STR0598, STR0599))

							If !((cTRBSTF)->TPLOTA $ "2;3")
								RecLock(cTRBSTF, .F.)
									dbDelete()
								MsUnlock(cTRBSTF)
								AddToLog(" -> ELIMINADA" + CRLF)
							Else
								AddToLog(" -> PRIORIZADA" + CRLF)
							EndIf

							dbSelectArea(cTRBSTF)
							(cTRBSTF)->( dbSkip() )
						EndDo

						Exit
					EndIf

				Next nX

			EndIf
			//elimina tabelas invalidas excluidas do arquivo de pre-selecao
			dbSelectArea(cTRBSTF)
			(cTRBSTF)->( dbGoTop() )

			If lTpLota3 .And. lVerDiver .And. !(cTRBSTF)->(Eof())
				//// Verifica Divergencias entre tipos de lotação da seleção da tabela de Frete
				AddToLog(CRLF + "      Verificando divergências nas Tabelas Selecionadas: ")
				While !(cTRBSTF)->(Eof())

					If (nDiver:= aScan(aVerDiver,{|x| x[1] != (cTRBSTF)->TPLOTA .Or. x[2] != (cTRBSTF)->QTCOTA .Or. x[3] != (cTRBSTF)->VLALUG .Or. x[4] != (cTRBSTF)->FRQKM .Or. x[5] != (cTRBSTF)->VLKMEX } )) == 0
						aAdd(aVerDiver,{(cTRBSTF)->TPLOTA,(cTRBSTF)->QTCOTA,(cTRBSTF)->VLALUG, (cTRBSTF)->FRQKM, (cTRBSTF)->VLKMEX, (cTRBSTF)->NRTAB, (cTRBSTF)->NRNEG})
					Else
						If aVerDiver[nDiver][1] != (cTRBSTF)->TPLOTA
							AddErroCalc((cTRBUNC)->NRCALC, 21, , {"os Tipos de Lotação"})
							AddToLog(CRLF + "      ###### Tipos de Lotação Divergentes!" + CRLF + "        Tabela      Negociação  Tipo de Lotação" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + aVerDiver[nDiver][1] + CRLF + "        " + PadR((cTRBSTF)->NRTAB,12," ") + PadR((cTRBSTF)->NRNEG,12," ") + (cTRBSTF)->TPLOTA + CRLF )
						EndIf
						If aVerDiver[nDiver][2] != (cTRBSTF)->QTCOTA
							AddErroCalc((cTRBUNC)->NRCALC, 21, , {"as Quantidades de Cotas"})
							AddToLog(CRLF + "      ###### Cotas Mínimas Divergentes!" + CRLF + "        Tabela      Negociação  Cota Mínima" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][2]) + CRLF + "        " + PadR((cTRBSTF)->NRTAB,12," ") + PadR((cTRBSTF)->NRNEG,12," ") + cValToChar((cTRBSTF)->QTCOTA) + CRLF )
						EndIf
						If aVerDiver[nDiver][3] != (cTRBSTF)->VLALUG
							AddErroCalc((cTRBUNC)->NRCALC, 21, , {"os Valores da Locação"})
							AddToLog(CRLF + "      ###### Valores da Locação Divergentes!" + CRLF + "        Tabela      Negociação  Valor da Locação" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][3]) + CRLF + "        " + PadR((cTRBSTF)->NRTAB,12," ") + PadR((cTRBSTF)->NRNEG,12," ") + cValToChar((cTRBSTF)->VLALUG) + CRLF )
						EndIf
						If aVerDiver[nDiver][4] != (cTRBSTF)->FRQKM
							AddErroCalc((cTRBUNC)->NRCALC, 21, , {"as Franquias em Quilômetros"})
							AddToLog(CRLF + "      ###### Franquias Km Divergentes!" + CRLF + "        Tabela      Negociação  Franquia Km" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][4]) + CRLF + "        " + PadR((cTRBSTF)->NRTAB,12," ") + PadR((cTRBSTF)->NRNEG,12," ") + cValToChar((cTRBSTF)->FRQKM) + CRLF )
						EndIf
						If aVerDiver[nDiver][5] != (cTRBSTF)->VLKMEX
							AddErroCalc((cTRBUNC)->NRCALC, 21, , {"as Tarifas por KM excedido franquia"})
							AddToLog(CRLF + "      ###### Val Km Exced Divergentes!" + CRLF + "        Tabela      Negociação  Val Km Exced" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][5]) + CRLF + "        " + PadR((cTRBSTF)->NRTAB,12," ") + PadR((cTRBSTF)->NRNEG,12," ") + cValToChar((cTRBSTF)->VLKMEX) + CRLF )
						EndIf
						RecLock(cTRBSTF, .F.)
							dbDelete()
						MsUnlock(cTRBSTF)
						AddToLog(CRLF + "          Transp " + AllTrim((cTRBSTF)->CDTRP) + "; Tabela " + AllTrim((cTRBSTF)->NRTAB) + "; Negoc. " + AllTrim((cTRBSTF)->NRNEG) + ;
									 "; Rota " + AllTrim((cTRBSTF)->NRROTA) + " -> ELIMINADA" + CRLF)
					EndIf
					(cTRBSTF)->(dbSkip())
				EndDo

			EndIf


			dbSelectArea(cTRBSTF)
			(cTRBSTF)->( dbGoTop() )
			nNumRegSTF := GFENumReg(cTRBSTF)
			// Simular o frete para cada tabela encontrada
			AddToLog(CRLF + STR0085 + cValToChar( nNumRegSTF ) + CRLF) //"      Total de tabelas válidas: "
			(cTRBSTF)->( dbGoTop() )
			If nNumRegSTF > 1
				cSelTabFrt := GetNewPar("MV_ESCTAB","1")
				If (IsBlind() .Or. lHideProcess)
					cSelTabFrt := SUPERGETMV("MV_ESCTBAT",.F.,"1")
					If cSelTabFrt == "1" .Or. Empty(cSelTabFrt)
						cSelTabFrt :=  "2"
					ElseIf cSelTabFrt == "2"
						cSelTabFrt := "3"
					EndIf
				EndIf


				AddToLog(STR0086 + If(cSelTabFrt=="1", STR0087, If(cSelTabFrt=="2", STR0088, STR0089)) + CRLF) //" Forma de seleção: "###"Manual (Usuário)"###"Valor Frete"###"Prazo Entrega"
				// Simular com todas as opções possíveis
					If lSimulacao .AND. iTipoSim == 0 // 0-Simulação Geral, 1-Simulação Específica
						If Empty((cTRBTRE)->CDTRP)  /*trecho em branco*/
							GFESimulFret()//Função usada para calcular todos as tabelas de frete encontrada
						Else
							GFEEscTabVl()
							/*deletar não selecionadas*/
							nPosFret := (cTRBSTF)->(RecNo()) //Salva o registro posicionado na tabela
							(cTRBSTF)->( DbGoTop() )//Vai ao primeiro registro
								While !(cTRBSTF)->( Eof() ) .And. (cTRBSTF)->(RecNo()) != nPosFret //Enquanto o indice for diferente do salvo no Recno
									RecLock(cTRBSTF,.F.)
									dbDelete() //Apaga o registro
									MsUnLock(cTRBSTF)
									(cTRBSTF)->( DbSkip() )
								EndDo
							(cTRBSTF)->( DbGoTo(nPosFret) ) //Restaura o posicionamento salvo
						EndIf

					Else
						If cSelTabFrt == "1" // 1-pelo usuario
							if !lCalcServ
								GFESimulFret()
								GFEESCTAB()
							else
								// EDI não pode ter interação com o usuário pois o processo poderá estar rodando através do Schedule
								// Neste caso deverá utilizar o menor valor de frete encontrado
								if lEdi
									GFEEscTabVl()
								else
									GFESimulFret()
									GFEESCTAB()
								Endif
							Endif
						ElseIf cSelTabFrt == "2" // 2-menor valor de frete
							GFEEscTabVl()
						ElseIf cSelTabFrt == "3" // 3-menor prazo de entrega
							// Para cálculos de serviço não será utilizado o menor prazo de entrega.
							// Nesta situação utiliza o menor valor de frete
							if lCalcServ
								GFEEscTabVl()
							Else
								GFEEscTabPE()
							EndIf
						EndIf
					EndIf
			elseif nNumRegSTF == 0
			  	RecLock(cTRBUNC,.F.)
				(cTRBUNC)->VALTAB := .F.	// Nao foi encontrada tabela valida para a unidade de calculo
				MsUnLock(cTRBUNC)
				AddErroCalc((cTRBUNC)->NRCALC, 5)

				dbSelectArea(cTRBAGRU)
				(cTRBAGRU)->(dbSetOrder(1))
				dbSeek((cTRBUNC)->NRAGRU)
				RecLock(cTRBAGRU,.F.)
					(cTRBAGRU)->ERRO := "1"
				MsUnLock(cTRBAGRU)

				lError := .T.
				AddToLog(STR0090) //"      *** Nao foi encontrada tabela válida para a unidade de cálculo."
			EndIf

			// Se cálculo real ou simulação específica, atualiza a tabela da unidade de calculo
		 	If !(lSimulacao .AND. iTipoSim == 0) // 0-Simulação Geral, 1-Simulação Específica
				// Verifica se tem tarifa
				dbSelectArea("GV6")
				dbSetOrder(01)
				If dbSeek(xFilial("GV6")+(cTRBSTF)->CDTRP+(cTRBSTF)->NRTAB+(cTRBSTF)->NRNEG+(cTRBSTF)->CDFXTV+(cTRBSTF)->NRROTA)

					If !Empty(cPedRom)
						cPedRom += ","
					EndIf

					cPedRom += cValToChar((cTRBTCF)->(RecNo()))

					//grava tabela encontrada para o calculo de frete
					dbSelectArea(cTRBTCF)
					RecLock(cTRBTCF,.F.)
					if lTabInf .OR. Empty((cTRBTCF)->CDTRP)	// Tabela informada ou tabela de provisão
						(cTRBTCF)->CDTRP := (cTRBSTF)->EMIVIN
					EndIf
					(cTRBTCF)->NRTAB  := (cTRBSTF)->TABVIN
					(cTRBTCF)->NRNEG  := (cTRBSTF)->NRNEG
					(cTRBTCF)->NRROTA := (cTRBSTF)->NRROTA
					(cTRBTCF)->CDTPVC := (cTRBSTF)->CDTPVC
					(cTRBTCF)->CDFXTV := (cTRBSTF)->CDFXTV
					(cTRBTCF)->DTVIGE := (cTRBSTF)->DTVALI
					(cTRBTCF)->PESCUB := GFEPesoCub((cTRBSTF)->QTKGM3, (cTRBTCF)->CDCLFR, (cTRBTCF)->NRCALC) // Recupera a cubagem por classificação da tabela do transportador
					(cTRBTCF)->QTCALC := (cTRBSTF)->QTFAIXA      //quantidade para calculo
					(cTRBTCF)->PRAZO  := (cTRBSTF)->PRAZO
					MsUnLock(cTRBTCF)

					AddToLog(CRLF + STR0091 + (cTRBSTF)->EMIVIN + STR0067 + (cTRBSTF)->TABVIN + STR0068 + (cTRBSTF)->NRNEG + STR0069 + (cTRBSTF)->NRROTA + STR0092 + (cTRBTCF)->CDFXTV +; //"      *** Seleção finalizada -> Transp. "###"; Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
							 STR0093 + (cTRBTCF)->CDTPVC + STR0094 + DTOC((cTRBTCF)->DTVIGE) + STR0095 + cValToChar((cTRBTCF)->QTCALC) + STR0096 + cValToChar((cTRBSTF)->PRAZO) +; //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "###"; Prazo(h) "
 						     STR0097 + cValToChar((cTRBSTF)->VLFRT) + CRLF) //"; Vl.Frete "
				Else
					// Não tem tarifa, tabela invalida
				  	RecLock(cTRBUNC,.F.)
					(cTRBUNC)->VALTAB := .F.	// Nao foi encontrada tabela valida para a unidade de calculo
					MsUnLock(cTRBUNC)
					AddErroCalc((cTRBUNC)->NRCALC, 6)

					dbSelectArea(cTRBAGRU)
					(cTRBAGRU)->(dbSetOrder(1))
					dbSeek((cTRBUNC)->NRAGRU)
					RecLock(cTRBAGRU,.F.)
						(cTRBAGRU)->ERRO := "1"
					MsUnLock(cTRBAGRU)

					lError := .T.
					AddToLog(STR0098 + (cTRBSTF)->EMIVIN + STR0067 + (cTRBSTF)->TABVIN + STR0068 + (cTRBSTF)->NRNEG + STR0069 + (cTRBSTF)->NRROTA + STR0092 + (cTRBSTF)->CDFXTV +; //"      *** Foi encontrada tabela, mas não há tarifas para a mesma -> Transp. "###"; Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
							 STR0093 + (cTRBSTF)->CDTPVC + STR0094 + DTOC((cTRBSTF)->DTVALI) + STR0095 + cValToChar((cTRBSTF)->QTFAIXA) + CRLF) //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "
				EndIf
			EndIf
		Else
			RecLock(cTRBUNC,.F.)
			(cTRBUNC)->VALTAB := .F.	// Não foi encontrada tabela valida para a unidade de calculo
			MsUnLock(cTRBUNC)

			AddErroCalc((cTRBUNC)->NRCALC, 7)

			dbSelectArea(cTRBAGRU)
			(cTRBAGRU)->(dbSetOrder(1))
			dbSeek((cTRBUNC)->NRAGRU)
			RecLock(cTRBAGRU,.F.)
				(cTRBAGRU)->ERRO := "1"
			MsUnLock(cTRBAGRU)

			lError := .T.
			AddToLog(STR0099 + CRLF) //"      *** Nenhuma tabela foi selecionada!!!"
		EndIf

		dbSelectArea(cTRBTCF)
		dbSkip()
	EndDo	// While !(cTRBTCF)->(Eof()) .And. (cTRBUNC)->NRCALC == (cTRBTCF)->NRCALC

	// Cria um novo TCF //TABELA DO CALCULO DE FRETE para cada tabela encontrada
	If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
	    GFECalcSim(@nNrUltCalc)
	Else
		VldAplicPedUC(cPedRom, (cTRBUNC)->NRCALC, .T.)
	EndIf

	dbSelectArea(cTRBUNC)
	dbSkip()
EndDo

If lError
	AddToLog(CRLF+CRLF, _LOG_BEGIN)
EndIf

//libera e exclui arquivo temporario
GFEDelTab(cTRBSTF)
GFEDelTab(cAliasQry)
If Select(cAliasQry) > 0
	(cAliasQry)->(dbCloseArea())
endif

If lDelDBF .Or. !lSimulacao
	GFEDelTab(cTRBSIM)
EndIf

Return NIL	// FIM SelTabFrete()



/*----------------------------------------------------------------------------
{Protheus.doc} SELTABFRT
Seleciona Tabela de Frete.
Uso: GFECLCFRT

@param nTabProv	Indica se deve ser utilizada a tabela de provisão

@sample SELTABFRT(.T.)

@author Andre Luis Wisnheski
@since 04/06/15
@version 1.0
----------------------------------------------------------------------------*/
Static Function SELTABFRT(nTabProv)
	Local nRecUltUNC, nNrUltCalc
	Local lSelDC
	Local aQryPar
	Local xAux //Vai receber a query da busca da tabela de frete normal
	Local cQryAux
	Local cCdTrpInf, cNrTabInf, cNrNegInf
	Local lBuscaEspe      //caso exista tabela específica
	Local nX
	Local nCntRot

	Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")
	Local aAreaUNC  := {}
	Local cSeqTre
	If cTpLocEntr != "1"
		cTpLocEntr := ""
  	EndIf

	Private nPesCub:=0, nQtdFaixa, nQtPrazo
	Private aAreaTRE
	Private cTrcDes
	Private cTrpDes
	Private cCepDsGU3 := ""
	Private lLstTre   := .F.
	Private cInfRegDC := ""
	Private lRegDC    := .F.
	Private cDCDest   := ""
	Private lGW1Enc
	Private cGW1CDDEST := CriaVar('GW1_CDDEST',.F.)
	Private cGW1CDREM  := CriaVar('GW1_CDREM',.F.)
	Private cGW1CDTPDC := CriaVar('GW1_CDTPDC',.F.)
	Private cGW1EMISDC := CriaVar('GW1_EMISDC',.F.)
	Private cGW1ENTNRC := CriaVar('GW1_ENTNRC',.F.)
	Private cGW1NRDC   := CriaVar('GW1_NRDC',.F.)
	Private cGW1NRREG  := CriaVar('GW1_NRREG',.F.)
	Private cGW1SERDC  := CriaVar('GW1_SERDC',.F.)
	Private cGW1FILIAL := CriaVar('GW1_FILIAL',.F.)
	Private lGW1NRREG  := GFEUSADO("GW1_NRREG")
	Private cPedRom  := ""
	Private aDelTpVc := {} //Indica se deverá deletar as outras tabelas selecionadas caso encontrar uma tabela válida por carga fechada.
	Private lTabInf := .F.
	Private lVerDiver

	dbSelectarea("GV7")
	lVerDiver := GFEVerCmpo({'GV7_VLALUG'})

	AddToLog(CRLF + STR0050 + CRLF) //"3. Selecionando tabela de frete..."

	If nTabProv == 1
		lTabInf   := .T.
		cCdTrpInf := GetMv("MV_EMIPRO")
		cNrTabInf := GetMv("MV_TABPRO")
		cNrNegInf := GetMv("MV_NEGPRO")
	ElseIf !Empty(aTabelaFrt)
		// Tabela Frete Informada
		If UsaArrayTab()
			AddToLog(CRLF + STR0504 + CRLF)		 //"  Foram informados dados da tabela de frete. Seleção de tabela de frete não será realizada."
			AddToLog(CRLF + STR0505 + CRLF +; //"  Dados informados:"
			CRLF + STR0506 + aTabelaFrt[1] + ; //"  Transportador.......: "
			CRLF + STR0507 + aTabelaFrt[2] + ; //"  Tabela de Frete.....: "
			CRLF + STR0508 + IF(aTabelaFrt[3]=="1",STR0509,STR0510) + ; //"  Tipo de Lotação.....: "###"Fracionado"###"Fechado"
			CRLF + STR0511 + GFEFldInfo("GV9_ATRFAI",IIf(aTabelaFrt[4]=="10","8",aTabelaFrt[4]),2 /*Descricao*/) + ; //"  Atributo da Faixa...: "
			CRLF + STR0512 + aTabelaFrt[5] + ; //"  Tipo de Veículo.....: "
			CRLF + STR0513 + aTabelaFrt[6] + ; //"  Unidade de Medida...: "
			CRLF + STR0514 + cValToChar(aTabelaFrt[7]) + ; //"  Fator de Cubagem....: "
			CRLF + STR0515 + cValToChar(aTabelaFrt[8]) + ; //"  Qtde. Mínima........: "
			CRLF + STR0516 + cValToChar(aTabelaFrt[9]) + ; //"  Vl. Frete Mínimo....: "
			CRLF + STR0517 + aTabelaFrt[10] + ; //"  Comp. Frt. Garantia.: "
			CRLF + STR0518 + If(aTabelaFrt[11]=="1",STR0010,STR0519) + ; //"  Considera Prazo?....: "###"Sim"###"Não"
			CRLF + STR0520 + If(aTabelaFrt[12]=="1",STR0521,STR0522) + ; //"  Tipo de Prazo.......: "###"Dias"###"Horas"
			CRLF + STR0523 + cValToChar(aTabelaFrt[13]) + ; //"  Qtde. Prazo.........: "
			CRLF + STR0524 + If(aTabelaFrt[14]=="1",STR0525,STR0526) + ; //"  Contagem do Prazo...: "###"Dias Corridos"###"Dias Úteis"
			CRLF + STR0527 + If(aTabelaFrt[15]=="1",STR0010,STR0519) + ; //"  Adic. ISS no Frete?.: "###"Sim"###"Não"
			CRLF + STR0528 + If(aTabelaFrt[16]=="1",STR0010,STR0519) + ; //"  Adic. ICMS no Frete?: "###"Sim"###"Não"
			CRLF + STR0529 + If(aTabelaFrt[17]=="1",STR0010,STR0519) + ; //"  Rateia Imposto?.....: "###"Sim"###"Não"
			CRLF + STR0530 + aTabelaFrt[18] + ; //"  Compon. p/ Imposto..: "
			CRLF + STR0531 ) //"  Componentes.........: "
			For nX := 1 to len(aTabelaFrt[19])
				if nX > 1
					AddToLog(",")
				EndIf
				AddToLog(TRIM(aTabelaFrt[19,nX,1])) // Código do componente
			Next nX

			AddToLog(CRLF)

			// Atualizar o peso para calculo das tabelas da unidade de calculo
			//posiciona e percorre trechos com mesmo Numero Calculo para calcular o peso cubado
			GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
			GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)
			GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGotop()
			While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //(cTRBUNC)->(Eof())
				GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
				GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
				GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC)

				//percorre tabelas do calculos de frete relacionadas
				While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")

					GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
					GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
					GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")}) //dbSeek((cTRBUNC)->NRAGRU)
					If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO") == '1' //(cTRBAGRU)->ERRO == "1"
						GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0) //dbSkip()
						Loop
					EndIf
					GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)

					AddToLog(CRLF + STR0053 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + STR0054 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0055 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + CRLF + CRLF) //"  # Unid.Calculo "###"; Class.Frete "###"; Tp.Oper. "

					AddToLog(STR0532 + GFEFldInfo("GV9_ATRFAI",IIf(aTabelaFrt[4]=="10","8",aTabelaFrt[4]),2)) //"    Obtendo quantidade para cálculo baseado em "

					nQtdFaixa := GFEQtdeComp(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
					aTabelaFrt[4]    ,; // Atributo da faixa
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")  ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR") ,;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
					aTabelaFrt[7]    ,; // Fator de cubagem
					@nPesCub         ,; // Peso cubado a ser atualizado pela função
					SuperGetMv("MV_UMPESO",,"KG"),;
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
					0,;
					"1",;
					If(!Empty(cTpLocEntr), "1",""),;
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRLCENT"))
					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC",nQtdFaixa)
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)

					AddToLog(" " + cValToChar(nQtdFaixa) + CRLF)

					GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //(cTRBTCF)->(dbSkip())
				EndDo
				GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
			EndDo

			AddToLog(CRLF)

			Return NIL
		EndIf
		// Tabela Frete Informada

		lTabInf   := .T.
		cCdTrpInf := aTabelaFrt[1]
		cNrTabInf := aTabelaFrt[2]
		cNrNegInf := ""
	EndIf

	If lTabInf
		AddToLog(CRLF + STR0533 + cCdTrpInf + STR0534 + cNrTabInf + STR0068 + cNrNegInf + CRLF) //"  Usando tabela informada -> Transp. "###"; Nr. Tab. "###"; Negoc. "
	EndIf

	//TABELAS DE FRETE (STF = Selecao Tabela Frete)
	//arquivo temporario que armazena as tabelas pre-selecionadas
	//com objetivo de realizar um filtro e excluir tabelas invalidas
	If lTabTemp
		cTRBSTF := GFECriaTab(GetStrSTF())
		cTRBSIM := GFECriaTab(GetStrSIM()) //DBF usado na Simulação do Cálculo de frete
	Else
		cTRBSTF := ''
		cTRBSIM := ''
	EndIf

	cAliasSTA := GetNextAlias()

	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,01,6) //dbSetOrder(01)

	GFEXFB_IBOTTOM(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoBottom()
	nNrUltCalc := Val(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"))	// Será usado na criação de novos registros de UNC
	nRecUltUNC := GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(Recno())

	GFEXFB_2TOP(lTabTemp, cTRBUNC, @aTRBUNC1, 6) //dbGoTop()
	If !IsBlind() .AND. lHideProcess == .F.
		oProcess:setRegua2(GFEXFB_FRECCOUNT(lTabTemp, cTRBUNC, @aTRBUNC1))
	EndIf

	// Quando simulação geral, novas unidades de cálculo são criadas dentro do while.
	// Validando o último registro, os novos registros são ignorados, evitando que o laço entre em loop infinito
	IF lTabTemp
		lVazio := (GFENumReg(cTRBUNC) == 0)
	Else
		lVazio := (Len(aTRBUNC1) == 0)
	EndIf

	While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC1, 6) .And. (GFEXFB_GRECNO(lTabTemp, cTRBUNC, 6) <= nRecUltUNC) .And. !lVazio

		GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
		GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
		GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")}) //dbSeek((cTRBUNC)->NRAGRU)
		If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO") == '1' //(cTRBAGRU)->ERRO == "1"
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //(cTRBUNC)->(dbSkip())
			Loop
		EndIf
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)

		If !IsBlind() .AND. lHideProcess == .F.
			oProcess:incRegua2(Oemtoansi(STR0052 + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")))) //"Unidade de cálculo "
		EndIf

		cPedRom := ""

		GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
		GFEXFB_BORDER(lTabTemp,cTRBTCF,01,5) //dbSetOrder(01)
		GFEXFB_CSEEK(lTabTemp, cTRBTCF, @aTRBTCF1, 5,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC")}) //dbSeek((cTRBUNC)->NRCALC,.T.)

		//percorre tabelas do calculos de frete relacionadas
		// AddToLog('PONTOYY 02_05 INI' + CRLF)
		While !GFEXFB_3EOF(lTabTemp, cTRBTCF, @aTRBTCF1, 5) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")
			aDelTpVc := {}
			lBuscaEspe := .F.
			AddToLog(CRLF + STR0053 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC") + STR0054 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") + STR0055 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") + CRLF + CRLF) //"  # Unid.Calculo "###"; Class.Frete "###"; Tp.Oper. "

			//libera alias para que possa ser reutilizada
			If Select(cAliasSTA) > 0
				(cAliasSTA)->(dbCloseArea())
			EndIf

			//posiciona trecho com mesmo Numero Calculo
			GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
			GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //dbSetOrder(01)
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")}) //dbSeek(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"))

			//posiciona Grupo de Entrega com mesmo Numero Grupo
			GFEXFB_1AREA(.F.,, @aTRBGRB3)
			GFEXFB_BORDER(.F.,,03,4)
			GFEXFB_CSEEK(.F.,, @aTRBGRB3, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")}) //dbSeek((cTRBTRE)->NRGRUP)

			AddToLog(STR0031 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
					 STR0023 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
					 STR0024 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
					 STR0025 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")   + ;
					 STR0032 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ")    + ;
					 STR0033 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP") + ;
					 STR0034 + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")  + CRLF) //" Trecho (Tp.Doc. "###"; Emis. "###"; Série "###"; Nr.Doc. "###"; Seq. "###"), Grupo "###", Transp. "

			//lista os documentos relacionados
			cGrupo := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP")
			cDoc := ""
			While !GFEXFB_3EOF(.F.,, @aTRBGRB3, 4) .And. ;
				  cGrupo == GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP")

				cDoc += GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRDC")
				GFEXFB_8SKIP(.F.,, 4) //dbSkip()
				cDoc += If(!GFEXFB_3EOF(.F.,, @aTRBGRB3, 4) .And. cGrupo == GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRGRUP"),", ","")
			EndDo
			AddToLog(STR0056 + cDoc + CRLF + CRLF) //"    Doctos. Carga: "

			//reposiciona Grupo de Entrega com mesmo Numero Grupo
			GFEXFB_CSEEK(.F.,, @aTRBGRB3, 4,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")}) //dbSeek((cTRBTRE)->NRGRUP)

			//limpa arquivo de tabelas de frete
			If lTabTemp
				dbSelectArea(cTRBSTF)
				ZAP
			Else
				IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
				IIF(aTRBSTF2==NIL,,aSize(aTRBSTF2,0))
				IIF(aTRBSTF3==NIL,,aSize(aTRBSTF3,0))
				aTRBSTF1 := {}
				aTRBSTF2 := {}
				aTRBSTF3 := {}
			EndIf

			AddToLog(STR0057 + CRLF) //"    # Pre-seleção de tabelas tipo NORMAL:"

			lGW1Enc := .F.

			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			If GW1->( dbSeek(xFilial("GW1") + ;
							 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
							 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
							 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
							 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")))
				lGW1Enc := .T.
				cGW1CDDEST := GW1->GW1_CDDEST
				cGW1CDREM  := GW1->GW1_CDREM
				cGW1CDTPDC := GW1->GW1_CDTPDC
				cGW1EMISDC := GW1->GW1_EMISDC
				cGW1ENTNRC := GW1->GW1_ENTNRC
				cGW1NRDC   := GW1->GW1_NRDC
				cGW1NRREG  := GW1->GW1_NRREG
				cGW1SERDC  := GW1->GW1_SERDC
				cGW1FILIAL := GW1->GW1_FILIAL
			EndIf

			/* BLOCO TRASFERIDO*/

			aAreaTRE := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->( GetArea() )

			cTrcDes := 	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
						GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
						GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
						GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")
			cTrpDes := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
			cCepDsGU3 := Posicione("GU3",1,xFilial("GU3")+cTrpDes,"GU3_CEP")

			GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7) //(cTRBTRE)->( dbSkip() )
			If !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. ;
				cTrcDes == 	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC") + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC") + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC")  + ;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")
				lLstTre := .F.
			Else
				lLstTre := .T.
			EndIf

			GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7) //RestArea(aAreaTRE)
			cInfRegDC := ''

			// // AddToLog('PONTOYY RE_02 INI' + CRLF)
			If lGW1Enc
				If lGW1NRREG
					cInfRegDC := cGW1NRREG
				EndIf
				cDCDest   := cGW1CDDEST
			EndIf 

			// // AddToLog('PONTOYY RE_03 INI' + CRLF)
			If (AllTrim(cDCDest) == "")
				GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
				GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(2)
				If GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
																 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
																 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
																 GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")}) //dbSeek(cTrcDes)
					cDCDest   := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"CDDEST")
				EndIf
			EndIf 

			If (lRegDC := lLstTre .And. !Empty(cInfRegDC))
				lSelDC := .T.
			Else
				lSelDC := .F.
			EndIf

			/* BLOCO TRASFERIDO*/

			aQryPar := {.T., 				;	// REALIZA FILTROS ADICIONAIS - PERFORMANCE MELHORADA 
						GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"), 	;	// CIDADE ORIGEM
						GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),  ; 	// CIDADE DESTINO
						lSelDC,				;	// .T. Utiliza Região GW1 / .F. Utiliza GV8
						cInfRegDC,          ;
						cGW1FILIAL,         ;
						cGW1CDTPDC,         ;
						cGW1EMISDC,         ;
						cGW1SERDC,          ;
						cGW1NRDC            }

			nCntRot := 0
			
			//codigo SQL faz pre-selecao de tabelas/negociacoes/rotas tipo (1) NORMAL para filtragem posterior, valida Dt.Vigencia
			//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA ESPECIFICA****
			cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") , (If((lSimulacao .AND. iTipoSim == 0),.T.,.F.)), .T.,aQryPar)

			cQryAux := cQuery

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSTA, .F., .T.)


			dbSelectArea(cAliasSTA)
			dbGoTop()
			If (cAliasSTA)->( EOF() ) .AND. (cAliasSTA)->( BOF() )
				//libera alias para que possa ser reutilizada
				If Select(cAliasSTA) > 0
					(cAliasSTA)->(dbCloseArea())
				EndIf

				//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA GENERICA***
				cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") , .T., .T.,aQryPar)

				cQryAux := cQuery

				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSTA, .F., .T.)
			Else
				lBuscaEspe := .T.
			Endif

			dbSelectArea(cAliasSTA)
			dbGoTop()
			If (cAliasSTA)->( EOF() ) .AND. (cAliasSTA)->( BOF() )
				AddToLog(STR0063 + If(lTabInf,cCdTrpInf,GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP")) + STR0064 + CRLF) //"      Não foram encontradas tabelas do tipo NORMAL para o transp. "###" com situação Liberada, vigentes para a data de hoje."
			Else
//				if !lTabTemp
//					if Len(aTRBSIM2) > 0
//						aTRBSIM1 := aClone(aTRBSIM2)
//						aSort(aTRBSIM1  ,,,{|x,y| x[01]+x[04]+x[05]+x[06]+x[11]+x[28]      < y[01]+y[04]+y[05]+y[06]+y[11]+y[28]})
//						IIF(aTRBSIM2==NIL,,aSize(aTRBSIM2,0))
//						aTRBSIM2 := {}
//					EndIf
//				EndIf
				nCntRot += SELTABGR()
			EndIf

			cQuery := ''

			///grava tabelas de frete selecionadas do tipo (1) NORMAL
			//libera alias para que possa ser reutilizada
			If Select(cAliasSTA) > 0
				(cAliasSTA)->(dbCloseArea())
			EndIf

			///-------------------------------------------------------------------///
			///------------------------ TABELA VINCULO ---------------------------///
			///-------------------------------------------------------------------///
			If nTabProv != 1//So busca tabela vinculada se cálculo não for tabela de provisão
				AddToLog(CRLF + STR0065 + CRLF) //"    # Pre-selecao de tabelas tipo VINCULO:"
				cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") , (If((lSimulacao .AND. iTipoSim == 0),.T.,.F.)), .F.,aQryPar )

				// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
				xAux := cQuery

				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSTA, .F., .T.)


				dbSelectArea(cAliasSTA)
				dbGoTop()
				If (cAliasSTA)->( EOF() ) .AND. (cAliasSTA)->( BOF() )
					//libera alias para que possa ser reutilizada
					If Select(cAliasSTA) > 0
						(cAliasSTA)->(dbCloseArea())
					EndIf

					//Chamada da função GetTabSql para que possa ser buscadas as tabelas de frete genericas ou não para o romaneio, ***BUSCA GENERICA***
					cQuery := GetQuery( lTabInf , cCdTrpInf , cNrTabInf , cNrNegInf , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR") , GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP") , .T., .F.,aQryPar)

					// xAux -> Contém a query da busca da tabela de frete normal, alteração necessaria para não acontecer erro em banco DB2
					xAux := cQuery

					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSTA, .F., .T.)
				Endif
				
//				if !lTabTemp
//					if Len(aTRBSIM2) > 0
//						aTRBSIM1 := aClone(aTRBSIM2)
//						aSort(aTRBSIM1  ,,,{|x,y| x[01]+x[04]+x[05]+x[06]+x[11]+x[28]      < y[01]+y[04]+y[05]+y[06]+y[11]+y[28]})
//						IIF(aTRBSIM2==NIL,,aSize(aTRBSIM2,0))
//						aTRBSIM2 := {}
//					EndIf
//				EndIf
				nCntRot += SELTABGR()
				
			EndIf
			IF nCntRot == 0
				GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
				GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VALTAB",.F.)	// Não foi encontrada tabela valida para a unidade de calculo
				GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
		
				AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 7)
		
				GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
				GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->(dbSetOrder(1))
				GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")}) //dbSeek((cTRBUNC)->NRAGRU)
				GFEXFB_DRECLOCK(lTabTemp,cTRBAGRU,.F.) //RecLock(cTRBAGRU,.F.)
				GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO", '1') //(cTRBAGRU)->ERRO := "1"
				GFEXFB_EMSUNLOCK(lTabTemp,cTRBAGRU) //MsUnLock(cTRBAGRU)
		
				lError := .T.
				AddToLog(STR0099 + CRLF) //"      *** Nenhuma tabela foi selecionada!!!"
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
			GFEXFB_8SKIP(lTabTemp, cTRBTCF, 5) //dbSkip()
		EndDo	// While !(cTRBTCF)->(Eof()) .And. (cTRBUNC)->NRCALC == (cTRBTCF)->NRCALC
		// AddToLog('PONTOYY 02_05 FIM' + CRLF)

		// Cria um novo TCF //TABELA DO CALCULO DE FRETE para cada tabela encontrada
		// AddToLog('PONTOYY 02_20 INI' + CRLF)
		If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
			GFECalcSim(@nNrUltCalc)
		Else
			VldAplicPedUC(cPedRom, GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), .T.)
		EndIf
		// AddToLog('PONTOYY 02_20 FIM' + CRLF)

		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
		GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6) //dbSkip()
	EndDo

	If !lTabTemp
		// Na função GFECalcSim() e SELTABGR pode ser incluido informações no array 2, por este motivo ele pode ser maior.
		IF Len(aTRBUNC2) > Len(aTRBUNC1)
			// Como acima pode ter ocorrido alteração de registro, do campo VALTAB, esta informação precisa ser passada para array 2 para ser utilizado como clone
			for nX:= 1 to Len(aTRBUNC1)
				if aTRBUNC1[nX,18] == .F. //"VALTAB",; // 18
					GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2)
					GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6)
					GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{aTRBUNC1[nX,19],aTRBUNC1[nX,01]})
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"VALTAB",.F.)
				EndIf
			next
			aTRBUNC1 := aClone(aTRBUNC2)
			aTRBUNC3 := aClone(aTRBUNC2)
		Else
			// se os dois arrays são iguais, deve ser realizado uma copia. O array 1 pode ter sido alterado.
			aTRBUNC2 := aClone(aTRBUNC1)
			aTRBUNC3 := aClone(aTRBUNC1)
		EndIf
		aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
		aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
		aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
	EndIf

	If lError
		AddToLog(CRLF+CRLF, _LOG_BEGIN)
	EndIf

	//libera e exclui arquivo temporario
	// AddToLog('PONTOYY 02_21 INI' + CRLF)
	if lTabTemp
		GFEDelTab(cTRBSTF)
	Else
		IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
		IIF(aTRBSTF2==NIL,,aSize(aTRBSTF2,0))
		IIF(aTRBSTF3==NIL,,aSize(aTRBSTF3,0))
		aTRBSTF1 := {}
		aTRBSTF2 := {}
		aTRBSTF3 := {}
	EndIf

	GFEDelTab(cAliasSTA)
	If Select(cAliasSTA) > 0
		(cAliasSTA)->(dbCloseArea())
	endif

	if lTabTemp
		If lDelDBF .Or. !lSimulacao
			GFEDelTab(cTRBSIM)
		EndIf
		IIF(aTRBSIM1==NIL,,aSize(aTRBSIM1,0))
		aTRBSIM1 := Nil
		IIF(aTRBSIM2==NIL,,aSize(aTRBSIM2,0))
		aTRBSIM2 := Nil
	EndIf 

Return NIL	// FIM SELTABFRT()

/*----------------------------------------------------------------------------
{Protheus.doc} SELTABGR
Grava em tabelas temporárias as rotas que possivelmente poderão ser utilizadas para realizar o cálculo de frete .


@sample GFECLCFRT()

@Return Vetor contendo dados do cálculo
[1] 0-Não possui Rotas válidas / 1-Possui rotas válidas 

@author Andre Luis Wisnheski
@since 11/06/15
@version 1.0
----------------------------------------------------------------------------*/

Static function SELTABGR()
	Local cCodFaixa := ""
	Local lDemaisOri	// Indica se a rota selecionada é demais cidades origem
	Local lCidOri // Indica se a rota selecionada é mais expecifica origem
	Local lDemaisDes	// Indica se a rota selecionada é demais cidades destino
	Local lCidDes // Indica se a rota selecionada é mais expecifica destino
	//Local lEliminaDemCid    // Indica que a rota demais cidades deve ser eliminada 
	Local aRotDemOri := {} // Recebe as rotas selecionadas que são demais cidades Origem
	Local aRotCidOri := {} // Recebe as rotas selecionadas que são expecificas origem
	Local aRotDemDes := {} // Recebe as rotas selecionadas que são demais cidades destino
	Local aRotCidDes := {} // Recebe as rotas selecionadas que são expecificas destino
	Local cCepOri   := ""
	Local cCepDes   := ""
	Local lFxCEPOri := .F.
	Local lFxCEPDes := .F.
	Local cSelDC    := ""
	Local cChave  := ""
	Local cChaveDes
	Local aChave := {}
	Local aChvRot := {}
	Local nPos
	Local nPosFret
	Local cContPz
	Local aTabPrazo[14]		// Valores para o cálculo da data de previsão pela tabela de prazos
	Local aRetTabPrazo[6]   // Array que armazena os valores retornados pela função GFETabPrazo
	Local aVerDiver := {}
	Local lTpLota3 := .F. // Existe um tipo de lotação 3
	Local lTariVali := .T.
	Local lSmlVei := .F.
	Local nX
	Local nY
	Local nRet := 1
	Local cTpLocEntr := SuperGetMv('MV_TREENTR',.F.,"0")
	Local aAreaUNC  := {}
	Local cSeqTre
	//Dados diferenciados entre tabela normal e vínculo
	Local cCdTrp
	Local nNrTab
	Local nNrNeg
	Local cCdClfr
	Local cCdTpop
	If cTpLocEntr != "1"
		cTpLocEntr := ""
	EndIf


	dbSelectArea(cAliasSTA)
	dbGoTop()
	If !(cAliasSTA)->( EOF() )

		AddToLog(CRLF + STR0072 + CRLF) //"    # Filtrando tabelas pre-selecionadas - ROTAS: "

		//************************
		//*VALIDA ROTAS          *
		//************************
		AddToLog(CRLF + "      " +  STR0576 + " (" + ;
									STR0591 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP") + "; " + ; 
									STR0592 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM") + " - " + ; //"Trecho" ### "Transp." ### "Cid.Origem"
									AllTrim(Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),"GU7_NMCID")) +"; " + ;
									STR0593 + " " + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN") + " - "+AllTrim(Posicione("GU7",1,xFilial("GU7")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN"),"GU7_NMCID")) + ")" + CRLF) //"Cid.Destino"

		aRotDemOri := {}
		aRotCidOri := {}
		aRotDemDes := {}
		aRotCidDes := {}
		nLoop      := 0
		aChvRot    := {}

		While !(cAliasSTA)->( Eof() )
			lDemaisOri := .F.
			lDemaisDes := .F.
			lCidOri := .F.
			lCidDes := .F.
			If nLoop == 0
				cCidOri := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM")
				cCidDes := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")
				cDsOrig := ""
				cDsDest := ""

				AddToLog(CRLF + "        " + STR0591 + " " + (cAliasSTA)->GVA_CDEMIT + "; " + STR0594 + " " + (cAliasSTA)->GVA_NRTAB + "; " + STR0595 + " " + (cAliasSTA)->GV9_NRNEG +; //"Transp." ### "Tabela" ### "Negoc."
				"; " + STR0596 + " " + (cAliasSTA)->GV8_NRROTA + "; " + STR0597 + " " + If((cAliasSTA)->NOR_VIN=="1", STR0598, STR0599) + CRLF) //"Rota" ### "Tp.Tab." ### "Normal" ### "Vinculo"
			Else
				AddToLog("        *** " + STR0600 + CRLF) //"Rota permite duplo sentido, invertendo origem e destino do trecho..."
			EndIf

			lRotaVld  := .F.
			lFxCEPOri := .F.

			//*********************************************************//
			//************************  ORIGEM  ***********************//
			//*********************************************************//

			cDsOrig := ""
			cTpOrig := (cAliasSTA)->GV8_TPORIG

			AddToLog("          " + STR0601 + " : " + AllTrim(GFEFldInfo("GV8_TPORIG",cTpOrig,2))) //"Tipo Origem"
			DO CASE
				CASE cTpOrig == "1" //Cidade // ESTA EM SQL
					cDsOrig := AllTrim(Posicione("GU7",1,xFilial("GU7")+(cAliasSTA)->GV8_NRCIOR,"GU7_NMCID"))
					If AllTrim(cCidOri) == AllTrim((cAliasSTA)->GV8_NRCIOR)
						lRotaVld := .T.
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + AllTrim((cAliasSTA)->GV8_NRCIOR) + " - " + cDsOrig + ")-> OK", STR0603 + " (" + AllTrim((cAliasSTA)->GV8_NRCIOR) + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				CASE cTpOrig == "2" //Distancia
					GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
					GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
					If GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")})
						If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN") > (cAliasSTA)->GV8_DSTORI .And. GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN") <= (cAliasSTA)->GV8_DSTORF
							lRotaVld := .T.
							cDsOrig := SubStr(STR0604 + AllTrim(STR(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN"))),1,23) //"Dist.: "
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + cDsOrig + ")-> OK", STR0603 + " (" + cValToChar((cAliasSTA)->GV8_DSTORI) + " - " + cValToChar((cAliasSTA)->GV8_DSTORF) + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				CASE cTpOrig == "3" //Regiao
					dbSelectArea("GUA")
					dbSetOrder(01)
					IF (cAliasSTA)->REG_ORI == 1
						lRotaVld := .T.
						lCidOri  := .T.
					Else // verifica se a regiao eh demais cidades ou se está na faixa de CEP
	
						If GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ") == "01"
							dbSelectArea("GWN")
							dbSetOrder(1)
							If dbSeek(xFilial("GWN")+GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")) .AND. GFEVerCmpo({"GWN_CEPO"}) .AND. !Empty(GWN->GWN_CEPO)
								cCepOri := GWN->GWN_CEPO
							Else
								If lGW1Enc
	
									cCepOri := Posicione("GU3",1,xFilial("GU3")+cGW1CDREM,"GU3_CEP")
	
									If Empty(cCepOri)
										cDsOrig := AllTrim((cAliasSTA)->GU9_NMREG) + "; " + STR0313 + " '" + cGW1CDREM + "' " + STR0625 // "Transportador" ### "não possui CEP."
									EndIf
	
								EndIf
							EndIf
						Else
	
							cCepOri := Posicione("GU3",1,xFilial("GU3")+GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),"GU3_CEP")
	
							If Empty(cCepOri)
								cDsOrig := AllTrim((cAliasSTA)->GU9_NMREG) + "; " + STR0608 + " '" + GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP") + "' " + STR0625 // "Remetente" ### "não possui CEP."
							EndIf
	
						EndIf
	
						If !Empty(cCepOri)
	
							cCepOri := GetDtoVal(cCepOri)
	
							dbSelectArea("GUL") //Verifica faixa de CEP
							GUL->( dbSetOrder(1) )
							GUL->( dbSeek(xFilial("GUL") + (cAliasSTA)->GV8_NRREOR) )
	
							While !GUL->( Eof() ) .And. GUL->GUL_FILIAL == xFilial("GUL") .And. GUL->GUL_NRREG == (cAliasSTA)->GV8_NRREOR
	
								If GetDtoVal(GUL->GUL_CEPINI) <= cCepOri .And. cCepOri <= GetDtoVal(GUL->GUL_CEPFIM)
	
									cDsOrig   := AllTrim((cAliasSTA)->GU9_NMREG) + "; " + STR0626 + " : " + GUL->GUL_CEPINI + ", " + STR0627 + " : " + GUL->GUL_CEPFIM + ". " + STR0628 + " : " + AllTrim(Str(cCepOri)) // "Faixa de CEP inicial" ### "Final" ### "CEP selecionado"
	
									If cValToChar((cAliasSTA)->GU9_SIT) == "1"
										lRotaVld  := .T.
										lFxCEPOri := .T.
									EndIf
									Exit
								EndIf
	
								dbSelectArea("GUL")
								GUL->( dbSkip() )
							EndDo
	
						EndIf
	
						If !lFxCEPOri
							dbSelectArea("GU7")
							dbSetOrder(01)
							If dbSeek(xFilial("GU7")+cCidOri)
								dbSelectArea("GU9")
								dbSetOrder(01)
								If dbSeek(xFilial("GU9")+(cAliasSTA)->GV8_NRREOR)
									If GU9->GU9_DEMCID == "1" .And. AllTrim(GU9->GU9_CDUF) == AllTrim(GU7->GU7_CDUF) .And. GU9->GU9_SIT == "1"
										lRotaVld := .T.
										lDemaisOri := .T.
										cDsOrig := STR0605 + " ("+GU9->GU9_CDUF+")" //"Demais Cidades"
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + (cAliasSTA)->GV8_NRREOR + " - " + cDsOrig + ")-> OK", STR0606 + " (" + (cAliasSTA)->GV8_NRREOR + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Não localizada" ### "INVALIDO"
				CASE cTpOrig == "4" //Pais/UF // ESTA EM SQL
					dbSelectArea("GU7")
					dbSetOrder(01)
					If dbSeek(xFilial("GU7")+cCidOri)
						cDsOrig := AllTrim(SubStr(Posicione("SYA",1,xFilial("SYA")+(cAliasSTA)->GV8_CDPAOR,"YA_DESCR"),1,18))+" - "+GU7->GU7_CDUF
						If GU7->GU7_CDUF == (cAliasSTA)->GV8_CDUFOR .And. GU7->GU7_CDPAIS == (cAliasSTA)->GV8_CDPAOR
							lRotaVld := .T.
						EndIf
					EndIf
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + cDsOrig + ")-> OK", STR0607)) //"Correspondente" ### "Diferente / cidade não localizada -> INVALIDO"
				CASE cTpOrig == "5" //Remetente
					cDsOrig := AllTrim((cAliasSTA)->GU3_NMEMITORI) //"Remetente"
	
					If (lSimulacao .AND. iTipoSim == 0)
	
						If IIf(nLoop == 0, GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDREM") == (cAliasSTA)->GV8_CDREM, GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDDEST") == (cAliasSTA)->GV8_CDREM)
							lRotaVld := .T.
							If AScan(aChvRot,{|x| x[1] == (cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA}) == 0
								AAdd(aChvRot, {(cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA, 1})
							EndIf
						Endif
	
	
					Else
						If lGW1Enc
							If IIf(nLoop == 0, cGW1CDREM == (cAliasSTA)->GV8_CDREM, cGW1CDDEST == (cAliasSTA)->GV8_CDREM)
								lRotaVld := .T.
								If AScan(aChvRot,{|x| x[1] == (cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA}) == 0
									AAdd(aChvRot, {(cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA, 1})
								EndIf
							Endif
						EndIf
	
					Endif
	
					AddToLog(" * " + If(lRotaVld, STR0602 + " (" + AllTrim((cAliasSTA)->GV8_CDREM) + " - " + cDsOrig + ")-> OK", STR0603 + " (" + AllTrim((cAliasSTA)->GV8_CDREM) + " - " + cDsOrig + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
			ENDCASE
			AddToLog(CRLF)

			//******************************** ************************//
			//************************ DESTINO ************************//
			//******************************** ************************//

			If cTpOrig == "2" .And. (lRotaVld .OR. (lSimulacao .AND. iTipoSim == 0))

				lRotaVldDes := .T.

			ElseIf lRotaVld .OR. (lSimulacao .AND. iTipoSim == 0) // 0-Simulação Geral, 1-Simulação Específica
				lRotaVldDes := .F.
				lFxCEPDes   := .F.
				//----DESTINO----
				cDsDest := ""
				cTPDest := (cAliasSTA)->GV8_TPDEST
				AddToLog("          " + STR0610 + " " + AllTrim(GFEFldInfo("GV8_TPDEST",cTPDest,2))) //"Tipo Destino:"
				DO CASE
					CASE cTPDest == "1" //Cidade // ESTA EM SQL
						cDsDest := AllTrim(Posicione("GU7",1,xFilial("GU7")+(cAliasSTA)->GV8_NRCIDS,"GU7_NMCID"))
						If Alltrim(cCidDes) == Alltrim((cAliasSTA)->GV8_NRCIDS)
							lRotaVldDes := .T.
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + (cAliasSTA)->GV8_NRCIDS + " - " + cDsDest + ")-> OK", STR0603 + " (" + (cAliasSTA)->GV8_NRCIDS + " - " + cDsDest + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
					CASE cTPDest == "2" //Distancia
						GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
						GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
						If GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")}) 
							cDsDest := SubStr("Dist.: "+AllTrim(STR(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN"))),1,23)
							If GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN") > (cAliasSTA)->GV8_DSTDEI .And. GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"DISTAN") <= (cAliasSTA)->GV8_DSTDEF
								lRotaVldDes := .T.
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cDsDest + ")-> OK", STR0603 + " (" + cValToChar((cAliasSTA)->GV8_DSTORI) + " - " + cValToChar((cAliasSTA)->GV8_DSTORF) + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
					CASE cTPDest == "3" //Regiao
						cDsDest := AllTrim((cAliasSTA)->GU9_NMREGDS)
	
						If (lRegDC := lLstTre .And. !Empty(cInfRegDC))
							cSelDC := cInfRegDC
						Else
							cSelDC := (cAliasSTA)->GV8_NRREDS
						EndIf
	
						IF ((cAliasSTA)->REG_DEST2 == 1 .AND. nLoop == 0) .OR. ((cAliasSTA)->REG_DEST1 == 1 .AND. nLoop > 0)
							lRotaVldDes := .T.
							lCidDes := .T. 
						Else // verifica se regiao eh demais cidades ou está dentro da faixa de CEP
	
							If !lLstTre
	
								cCepDes := cCepDsGU3 //Posicione("GU3",1,xFilial("GU3")+cTrpDes,"GU3_CEP")
	
								If Empty(cCepDes)
									cDsDest := AllTrim((cAliasSTA)->GU9_NMREGDS) + "; " + STR0608 + " '" + cTrpDes + "' " + STR0625 // "Transportador" ### "não possui CEP."
								EndIf
	
							Else
								GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
								GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
								GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")})
	
								GFEXFB_1AREA(lTabTemp,cTRBDOC, @aDocCar2) //dbSelectArea(cTRBDOC)
								GFEXFB_BORDER(lTabTemp,cTRBDOC,02,1) //dbSetOrder(02)
								GFEXFB_CSEEK(lTabTemp, cTRBDOC, @aDocCar2, 1,{cGW1CDTPDC, cGW1EMISDC, cGW1SERDC, cGW1NRDC}) //dbSeek(cGW1CDTPDC + cGW1EMISDC + cGW1SERDC + cGW1NRDC)
	
								If !Empty(GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CEPD"))
									cCepDes := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CEPD")
								ElseIf GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE2, 7,"PAGAR") == "1" .and. !Empty(GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ENTCEP")) .and. Alltrim(cCidDes) == Alltrim(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC"))
									cCepDes := GFEXFB_5CMP(lTabTemp, cTRBDOC, @aDocCar2, 1,"ENTCEP")
								Else
									IF (Alltrim(cCidDes) != Alltrim(Posicione("GU3",1,xFilial("GU3")+cDCDest,"GU3_NRCID")))
										//cChaveDes := cGW1FILIAL + cGW1CDTPDC + cGW1EMISDC + cGW1SERDC + cGW1NRDC + '02'
										cDCDest:= (cAliasSTA)->GWU_CDTRP //Posicione("GWU",1,cChaveDes,"GWU_CDTRP")
									EndIf
									cCepDes := Posicione("GU3",1,xFilial("GU3")+cDCDest,"GU3_CEP") //(cAliasSTA)->GU3_CEP 
								EndIf
	
								If Empty(cCepDes)
									cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+cSelDC,"GU9_NMREG")) + "; " + STR0629 + " '" + cDCDest + "' " + STR0625 // "Destinatário" ### "não possui CEP."
								EndIf
							EndIf
	
							If !Empty(cCepDes)
	
								cCepDes := GetDtoVal(cCepDes)
	
								dbSelectArea("GUL") //Verifica faixa de CEP
								GUL->( dbSetOrder(1) )
								GUL->( dbSeek(xFilial("GUL") + cSelDC) )
								While !GUL->( Eof() ) .And. GUL->GUL_FILIAL == xFilial("GUL") .And. GUL->GUL_NRREG == cSelDC
	
									If GetDtoVal(GUL->GUL_CEPINI) <= cCepDes .And. cCepDes <= GetDtoVal(GUL->GUL_CEPFIM)
	
										cDsDest := AllTrim(Posicione("GU9",1,xFilial("GU9")+cSelDC,"GU9_NMREG")) + "; " + STR0626 + " : " + GUL->GUL_CEPINI + ", " + STR0627 + " : " + GUL->GUL_CEPFIM + ". " + STR0628 + " : " + AllTrim(Str(cCepDes)) // "Faixa de CEP inicial" ### "Final" ### "CEP selecionado"
	
										dbSelectArea("GU9")
										GU9->( dbSetOrder(1) )
										If GU9->( dbSeek(xFilial("GU9")+cSelDC) )
											If GU9->GU9_SIT == "1"
												lRotaVldDes := .T.
												lFxCEPDes   := .T.
											EndIf
										EndIf
										Exit
									EndIf
	
									dbSelectArea("GUL")
									GUL->( dbSkip() )
								EndDo
	
							EndIf
	
							If !lFxCEPDes
								dbSelectArea("GU7")
								dbSetOrder(01)
								If dbSeek(xFilial("GU7")+cCidDes)
									dbSelectArea("GU9")
									dbSetOrder(01)
									If dbSeek(xFilial("GU9")+cSelDC)
										If GU9->GU9_DEMCID == "1" .And. AllTrim(GU9->GU9_CDUF) == AllTrim(GU7->GU7_CDUF) .And. GU9->GU9_SIT == "1"
											lRotaVldDes := .T.
											lDemaisDes:= .T.
											cDsDest := STR0605 + " ("+GU9->GU9_CDUF+")" //"Demais Cidades"
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cSelDC + " - " + AllTrim(cDsDest) + IIf(lRegDC," - " + STR0630, "") + ")-> OK", STR0606 + " (" + cSelDC + " - " + AllTrim(cDsDest) + IIf(lRegDC,STR0630, "") + ") -> " + STR0609)) //"Correspondente" ### "Não localizada" ### "INVALIDO"
					CASE cTPDest == "4" //Pais/UF // ESTA EM SQL
						dbSelectArea("GU7")
						dbSetOrder(01)
						If dbSeek(xFilial("GU7")+cCidDes)
							If GU7->GU7_CDUF == (cAliasSTA)->GV8_CDUFDS .And. GU7->GU7_CDPAIS == (cAliasSTA)->GV8_CDPADS
								lRotaVldDes := .T.
								cDsDest := AllTrim(SubStr(Posicione("SYA",1,xFilial("SYA")+(cAliasSTA)->GV8_CDPADS,"YA_DESCR"),1,18))+" - "+GU7->GU7_CDUF
							EndIf
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + cDsDest + ")-> OK", STR0607)) //"Correspondente" ### "Diferente / cidade não localizada -> INVALIDO"
					CASE cTPDest == "5" //Destinatário
						cDsDest := AllTrim((cAliasSTA)->GU3_NMEMIT) //"Destinatario "
	
						If (lSimulacao .AND. iTipoSim == 0)
							  If GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDDEST") == (cAliasSTA)->GV8_CDDEST .And. ;
							  ((Empty(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")) .And. GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC") != PadR("0", TamSX3("GW1_ENTNRC")[1])) .Or. (Alltrim(GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")) == Alltrim((cAliasSTA)->GU3_NRCID)))

								lRotaVldDes := .T.
	
								If (nPos := AScan(aChvRot,{|x| x[1] == (cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA})) != 0
									aChvRot[nPos][2]++
								Else
									AAdd(aChvRot, {(cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA, 1})
								EndIf
	
							Endif
	
						Else
							If lGW1Enc
								If IIf(nLoop == 0, cGW1CDDEST == (cAliasSTA)->GV8_CDDEST, cGW1CDREM == (cAliasSTA)->GV8_CDDEST) .And. ;
								((Empty(cGW1ENTNRC) .And. cGW1ENTNRC != PadR("0", TamSX3("GW1_ENTNRC")[1])) .Or. (cGW1ENTNRC == (cAliasSTA)->GU3_NRCID))
									lRotaVldDes := .T.
	
									If (nPos := AScan(aChvRot,{|x| x[1] == (cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA})) != 0
										aChvRot[nPos][2]++
									Else
										AAdd(aChvRot, {(cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA, 1})
									EndIf
	
								Endif
							EndIf
	
						EndIf
						AddToLog(" * " + If(lRotaVldDes, STR0602 + " (" + AllTrim((cAliasSTA)->GV8_CDDEST) + " - " + cDsDest + ")-> OK", STR0603 + " (" + AllTrim((cAliasSTA)->GV8_CDDEST) + " - " + cDsDest + ") -> " + STR0609)) //"Correspondente" ### "Diferente" ### "INVALIDO"
				ENDCASE
				AddToLog(CRLF)
			EndIf

			//caso rota seja invalida, porem duplo sentido, loop verifica sentido inverso
			If (!lRotaVld .Or. !lRotaVldDes) .And. (cAliasSTA)->GV8_DUPSEN == "1" .And. nLoop++ == 0
				cCidOri := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")
				cCidDes := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM")
				Loop
			EndIf

			//rota invalida e' excluida
			If !lRotaVld .Or. !lRotaVldDes
				If (nPos := AScan(aChvRot,{|x| x[1] == (cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA})) != 0
					ADel(aChvRot,nPos)
					ASize(aChvRot,Len(aChvRot)-1)
				EndIf
			Else
				If (cAliasSTA)->NOR_VIN = '1'
					cCdTrp   := (cAliasSTA)->GVA_CDEMIT
					nNrTab   := (cAliasSTA)->GVA_NRTAB
					nNrNeg   := (cAliasSTA)->GV9_NRNEG
					cCdClfr  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
					cCdTpop  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP")
				Else
					cCdTrp  := (cAliasSTA)->GVA_EMIVIN //-> emitente que sera utilizado nas validacoes
					nNrTab  := (cAliasSTA)->GVA_TABVIN  //-> tabela que sera utilizada nas validacoes
					nNrNeg  := (cAliasSTA)->GV9_NRNEG
					cCdClfr := (cAliasSTA)->GV9_CDCLFR
					cCdTpop := (cAliasSTA)->GV9_CDTPOP
				EndIf
				
				//grava descricao da rota
				If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
					GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //dbSelectArea(cTRBSIM)
					GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
					//If !dbSeek((cTRBTCF)->NRCALC+(cTRBTCF)->CDCLFR+(cTRBTCF)->CDTPOP+(cAliasSTA)->GVA_CDEMIT+(cAliasSTA)->GVA_NRTAB+(cAliasSTA)->GV9_NRNEG+(cAliasSTA)->GV8_NRROTA)
					If !GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM1, 3,{	GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
																		GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPOP"),;
																		(cAliasSTA)->GVA_CDEMIT,;
																		(cAliasSTA)->GVA_NRTAB,;
																		(cAliasSTA)->GV9_NRNEG,;
																		(cAliasSTA)->GV8_NRROTA})
						if lTabTemp
							/*Caso a função SelTabFrete seja removida, permanecendo apenas esta, deve-se testar
							  o cálculo com tabelas vínculo utilizando tabela temporária (parâmetro MV_GFEBRF=0).
							*/
							
							dbSelectArea(cTRBSIM)
							RecLock((cTRBSIM),.T.)
							(cTRBSIM)->NRROM   := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")
							(cTRBSIM)->DOCS    := cDoc
							(cTRBSIM)->CDTRP   := cCdTrp
							(cTRBSIM)->NRTAB   := nNrTab
							(cTRBSIM)->NRNEG   := nNrNeg
							(cTRBSIM)->NRCALC  := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")

							(cTRBSIM)->CDCLFR  := cCdClfr
							(cTRBSIM)->CDTPOP  := cCdTpop

							//(cTRBSIM)->CDFXTV  := (cTRBSTF)->CDFXTV
							//(cTRBSIM)->CDTPVC  := (cTRBSTF)->CDTPVC
							(cTRBSIM)->NRROTA  := (cAliasSTA)->GV8_NRROTA
							(cTRBSIM)->DESROT  := STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest
							(cTRBSIM)->DTVALI  := STOD((cAliasSTA)->GV9_DTVALI)
							(cTRBSIM)->DTVALF  := STOD((cAliasSTA)->GV9_DTVALF)
							(cTRBSIM)->VLFRT   := 0
							(cTRBSIM)->PRAZO   := 0
							(cTRBSIM)->TPTAB   := (cAliasSTA)->NOR_VIN
							(cTRBSIM)->EMIVIN  := (cAliasSTA)->GVA_CDEMIT
							(cTRBSIM)->TABVIN  := (cAliasSTA)->GVA_NRTAB
							(cTRBSIM)->ATRFAI  := (cAliasSTA)->GV9_ATRFAI
							(cTRBSIM)->QTKGM3  := (cAliasSTA)->GV9_QTKGM3
							(cTRBSIM)->UNIFAI  := (cAliasSTA)->GV9_UNIFAI
							(cTRBSIM)->TPLOTA  := (cAliasSTA)->GV9_TPLOTA
							//(cTRBSIM)->DEMCID  := (cTRBSTF)->DEMCID // aqui
							//(cTRBSIM)->QTFAIXA := (cTRBSTF)->QTFAIXA //aqui
							//(cTRBSIM)->TPVCFX  := (cTRBSTF)->TPVCFX  //aqui
							(cTRBSIM)->VALROT := "SIM"
							(cTRBSIM)->ROTSEL := "1"
							MsUnLock(cTRBSIM)
						Else
							AADD(aTRBSIM1,{ GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")											,;	//"NRROM"   ,;
											cDoc														,;	//"DOCS"   ,;
											cCdTrp														,; 	//"CDTRP"  ,;
											nNrTab														,;	//"NRTAB"  ,;
											nNrNeg														,;	//"NRNEG"  ,;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")											,;	//"NRCALC" ,;
											cCdClfr													,;	//"CDCLFR" ,;
											cCdTpop													,;	//"CDTPOP" ,;
											Space(04)													,;	//"CDFXTV" ,;
											Space(10)													,;	//"CDTPVC" ,;
											(cAliasSTA)->GV8_NRROTA									,;	//"NRROTA" ,;
											STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest	,;	//"DESROT" ,;
											STOD((cAliasSTA)->GV9_DTVALI)							,;	//"DTVALI" ,;
											STOD((cAliasSTA)->GV9_DTVALF)							,;	//"DTVALF" ,;
											0															,;	//"VLFRT"  ,;
											0															,;	//"PRAZO"  ,;
											(cAliasSTA)->NOR_VIN										,;	//"TPTAB"  ,;
											(cAliasSTA)->GVA_CDEMIT									,;	//"EMIVIN" ,;
											(cAliasSTA)->GVA_NRTAB									,;	//"TABVIN" ,;
											Space(06)													,;	//"NRTAB1" ,;
											(cAliasSTA)->GV9_ATRFAI									,;	//"ATRFAI" ,;
											(cAliasSTA)->GV9_QTKGM3									,;	//"QTKGM3" ,;
											(cAliasSTA)->GV9_UNIFAI									,;	//"UNIFAI" ,;
											(cAliasSTA)->GV9_TPLOTA									,;	//"TPLOTA" ,;
											.F.															,;	//"DEMCID" ,;
											0															,;	//"QTFAIXA",;
											Space(13)													,;	//"TPVCFX" ,;
											Space(01)													,;	//"SELEC"  ,;
											"SIM"														,;	//"VALROT" ,;
											Space(03)													,;	//"VALFAI" ,;
											Space(03)													,;	//"VALTPVC",;
											Space(03)													,;	//"VALDATA",;
											"1"															,;	//"ROTSEL" ,;
											"0"															})	//"ERRO"}							
						EndIf
					EndIf
				EndIf

				if lTabTemp
					/*Caso a função SelTabFrete seja removida, permanecendo apenas esta, deve-se testar
					  o cálculo com tabelas vínculo utilizando tabela temporária (parâmetro MV_GFEBRF=0).
					*/
					dbSelectArea(cTRBSTF)
					RecLock(cTRBSTF,.T.)
					(cTRBSTF)->NRROM  := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")
					(cTRBSTF)->DOCS   := cDoc
					(cTRBSTF)->CDTRP  := cCdTrp //-> emitente que sera utilizado nas validacoes
					(cTRBSTF)->NRTAB  := nNrTab  //-> tabela que sera utilizada nas validacoes
					(cTRBSTF)->NRNEG  := nNrNeg
					(cTRBSTF)->NRCALC := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")
					(cTRBSTF)->CDCLFR := cCdClfr
					(cTRBSTF)->CDTPOP := cCdTpop
					(cTRBSTF)->NRROTA := (cAliasSTA)->GV8_NRROTA
					(cTRBSTF)->DTVALI := STOD((cAliasSTA)->GV9_DTVALI)
					(cTRBSTF)->DTVALF := STOD((cAliasSTA)->GV9_DTVALF)
					(cTRBSTF)->VLFRT  := 0
					(cTRBSTF)->PRAZO  := 0 //tarifas
					(cTRBSTF)->TPTAB  := (cAliasSTA)->NOR_VIN
					(cTRBSTF)->EMIVIN := (cAliasSTA)->GVA_CDEMIT // Recebe o proprio transportador
					(cTRBSTF)->TABVIN := (cAliasSTA)->GVA_NRTAB  // Recebe a propria tabela
					(cTRBSTF)->ATRFAI := (cAliasSTA)->GV9_ATRFAI
					(cTRBSTF)->QTKGM3 := (cAliasSTA)->GV9_QTKGM3
					(cTRBSTF)->UNIFAI := (cAliasSTA)->GV9_UNIFAI
					(cTRBSTF)->TPLOTA := (cAliasSTA)->GV9_TPLOTA
					(cTRBSTF)->DESROT := STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest
					MsUnLock(cTRBSTF)
				Else
					AADD(aTRBSTF1,{GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU"),;                                            //NRROM"  ,; //Numero do Romaneio
									cDoc,;                                                        //DOCS"   ,; //Documentos de Carga
									cCdTrp,;                          						         //CDTRP"  ,; //Codigo do Transportador (Base ou Vinculo)
									nNrTab,;                      					                //NRTAB"  ,; //Numero da Tabela (Base ou Vinculo)
									nNrNeg,;                          					            //NRNEG"  ,; //Negociacao (Base ou Vinculo)
									GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;                                           //NRCALC" ,; //Numero do Calculo
									cCdClfr,;                           				            //CDCLFR" ,; //Classificacao de Frete
									cCdTpop,;                                				         //CDTPOP" ,; //Tipo Operacao
									Space(04) ,;                                                  //CDFXTV" ,; //Seq. Faixa
									Space(10) ,;                                                  //CDTPVC" ,; //Tipo de Veiculo
									(cAliasSTA)->GV8_NRROTA,;                                     //NRROTA" ,; //Rota
									STR0608 + ": " + cDsOrig + " x " + STR0611 + ": " + cDsDest,; //DESROT" ,; //Descricao da Rota
									STOD((cAliasSTA)->GV9_DTVALI),;                               //DTVALI" ,; //Data Vigencia Inicio
									STOD((cAliasSTA)->GV9_DTVALF),;                               //DTVALF" ,; //Data Vigencia Fim
									0 ,;                                                          //VLFRT"  ,; //Valor Frete
									0 ,;                                                          //PRAZO"  ,; //Prazo Entrega
									(cAliasSTA)->NOR_VIN,;                                        //TPTAB"  ,; //Tipo Tabela (1=Normal; 2=Vinculo)
									(cAliasSTA)->GVA_CDEMIT,;                                     //EMIVIN" ,; //Emitente Vinculo (Original)
									(cAliasSTA)->GVA_NRTAB,;                                      //TABVIN" ,; //Tabela Vinculo (Original)
									Space(06),;                                                   //NRTAB1" ,; //Não usado. Mantido por compatibilidade.
									(cAliasSTA)->GV9_ATRFAI,;                                     //ATRFAI" ,; //Atributo da Faixa
									(cAliasSTA)->GV9_QTKGM3,;                                     //QTKGM3" ,; //K3/M3 - Fator de Cubagem
									(cAliasSTA)->GV9_UNIFAI,;                                     //UNIFAI" ,; //Unidade da Faixa
									(cAliasSTA)->GV9_TPLOTA,;                                     //TPLOTA" ,; //Tipo Lotacao
									Space(13),;                                                   //TPVCFX" ,; //Grava se foi selecionada uma faixa ou um tipo de veiculo, usado na Simulação do Calculo de frete
									.F.,;                                                         //DEMCID" ,; //Indica se rota eh demais cidades
									0,;                                                           //QTFAIXA",; //Quantidade usada para determinação da faixa, usada como quantidade para calculo quando a rota eh selecionada
									Space(01),;                                                   //CONTPZ" ,; //Indica a forma de contagem do prazo, dias corridos, uteis ou horas
									0,;                                                           //QTCOTA" ,; //Cota Do tipo de Veículo, para validação
									0,;                                                           //VLALUG" ,; //Valor da locação do tipo Veículo, para validação
									0,;                                                           //FRQKM"  ,;  //Franquia em km, para validação
									0,;                                                           //VLKMEX" ,;  //Valor excedente da franquia, para validação
									'0'})                                                         //ERRO"}
				EndIf

				If lDemaisOri
					aAdd(aRotDemOri,{(cAliasSTA)->GVA_CDEMIT,(cAliasSTA)->GVA_NRTAB,(cAliasSTA)->GV9_NRNEG,(cAliasSTA)->GV8_NRROTA})
					lDemaisOri := .F.
				EndIf

				If lDemaisDes
					aAdd(aRotDemDes,{(cAliasSTA)->GVA_CDEMIT,(cAliasSTA)->GVA_NRTAB,(cAliasSTA)->GV9_NRNEG,(cAliasSTA)->GV8_NRROTA})
					lDemaisDes := .F.
				EndIf

				If lCidOri
					aAdd(aRotCidOri,{(cAliasSTA)->GVA_CDEMIT,(cAliasSTA)->GVA_NRTAB,(cAliasSTA)->GV9_NRNEG,(cAliasSTA)->GV8_NRROTA})
					lCidOri := .F.
				EndIf

				If lCidDes
					aAdd(aRotCidDes,{(cAliasSTA)->GVA_CDEMIT,(cAliasSTA)->GVA_NRTAB,(cAliasSTA)->GV9_NRNEG,(cAliasSTA)->GV8_NRROTA})
					lCidDes := .F.
				EndIf

			EndIf

			nLoop := 0

			dbSelectArea(cAliasSTA)
			dbSkip()
		EndDo

		If Select(cAliasSTA) > 0
			(cAliasSTA)->(dbCloseArea())
		EndIf
		//Caso array não esteja vazio indica que há rotas por remetente/destinatário que devem ser priorizadas.
		If !Empty(aChvRot) .AND. !(lSimulacao .AND. iTipoSim == 0)

			AddToLog(CRLF)

			If AScan(aChvRot, {|x| x[2] == 2}) != 0
				AddToLog("        Foram encontradas rotas válidas por Remetente e Destinatário, elas serão priorizadas na seleção, " + ;
				"as demais rotas serão eliminadas." + CRLF)
				nX := 1
				While nX <= Len(aChvRot)
					If aChvRot[nX][2] == 2
						nX++
					Else
						ADel(aChvRot,nX)
						ASize(aChvRot,Len(aChvRot)-1)
					EndIf
				EndDo
			Else
				AddToLog("        Foram encontradas rotas válidas por Remetente ou Destinatário, elas serão priorizadas na seleção, " + ;
				"as demais rotas serão eliminadas." + CRLF)
			EndIf

			//Percorre rotas pré-selecionadas e apaga as que não pertencem as rotas por remetente/destinatário
			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) 			//dbSelectArea(cTRBSTF)
			GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2) 				//(cTRBSTF)->( dbSetOrder(1) )
			GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) 		//(cTRBSTF)->( dbGoTop() )
			While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2)	//!(cTRBSTF)->( Eof() )
				AddToLog(CRLF + "          Transp " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP")) + ;
							"; Tabela " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")) + ;
							"; Negoc. " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")) + ;
							"; Rota " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA")) + ;
							"; Tp.Tab. " + If(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPTAB")=="1", STR0598, STR0599))
							
				If (nPos := AScan(aChvRot,{|x| x[1] == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA")})) == 0
					if lTabTemp
						RecLock(cTRBSTF, .F.)
						dbDelete()
						MsUnlock(cTRBSTF)
					EndIf
					AddToLog(" -> ELIMINADA" + CRLF)
				Else
					AADD(aTRBSTF2,{	GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROM"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DOCS"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRCALC"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDCLFR"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPOP"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DESROT"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DTVALI"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DTVALF"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPTAB"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB1"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ATRFAI"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTKGM3"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"UNIFAI"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPVCFX"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DEMCID"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTFAIXA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CONTPZ"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTCOTA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLALUG"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"FRQKM"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLKMEX"),;
									'0'})
					AddToLog(" -> PRIORIZADA" + CRLF)
				EndIf

				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->( dbSkip() )
			EndDo
			if !lTabTemp
				IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
				aTRBSTF1 := Nil
				aTRBSTF1 := aClone(aTRBSTF2)
			EndIf

		EndIf
		if !lTabTemp
			aTRBSTF3 := aClone(aTRBSTF1)
			aSort(aTRBSTF3  ,,,{|x,y| x[18]+x[19]+x[05]+x[11]      < y[18]+y[19]+y[05]+y[11]})
			IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
			aTRBSTF1 := {}
		EndIf
		
//		//*********************************//*********************************//
//		// Verificar rotas demais cidades dentre as rotas encontradas e retirar as desnecessárias
//		//*********************************//*********************************//
//		For nX := 1 to len(aRotaDemCid)
//
//			lEliminaDemCid := .F.
//			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
//			GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
//			GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF3, 2,{aRotaDemCid[nX,1], aRotaDemCid[nX,2], aRotaDemCid[nX,3]}) //dbSeek(aRotaDemCid[nX,1]+aRotaDemCid[nX,2]+aRotaDemCid[nX,3])
//			while !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) .AND. ;
//				   GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") == aRotaDemCid[nX,1] .And. ;
//				   GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") == aRotaDemCid[nX,2] .And. ;
//				   GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG" ) == aRotaDemCid[nX,3]
//
//				if GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA") != aRotaDemCid[nX,4]
//					lEliminaDemCid := .T.	// Como encontrou uma rota diferente de demais cidades, a rota demais cidades pode ser eliminada
//				EndIf
//
//				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
//				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
//			EndDo
//
//			// Elimina a rota demais cidades
//			if lEliminaDemCid
//				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
//				GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
//				if GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF3, 2,{aRotaDemCid[nX,1], aRotaDemCid[nX,2], aRotaDemCid[nX,3], aRotaDemCid[nX,4]}) //dbSeek(aRotaDemCid[nX,1]+aRotaDemCid[nX,2]+aRotaDemCid[nX,3]+aRotaDemCid[nX,4])
//					if lTabTemp
//						RecLock(cTRBSTF,.F.)
//						dbDelete()
//						MsUnLock(cTRBSTF)
//					Else
//						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", '1')
//					EndIf
//				EndIf
//			EndIf
//		Next nX

		//------------------------------------------------------------------------------------------
		// Se existirem rotas específicas, deve verificar se existem rotas do tipo demais cidades
		// para o mesmo transportador/tabela de frete/negociação, e removê-las da tabela temporária.
		// O sistema deve considerar, para efeito de cálculo, sempre as rotas mais específicas.
		//------------------------------------------------------------------------------------------
		If Len(aRotCidOri) > 0
			For nX := 1 to len(aRotDemOri)
				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) // dbSelectArea(cTRBSTF)
				GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
				// Verifica se a rota ainda não foi eliminada
				If GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF3, 2,{aRotDemOri[nX,1], aRotDemOri[nX,2], aRotDemOri[nX,3], aRotDemOri[nX,4]})
					// Verifica se a rota demais cidadades diz respeito ao mesmo transportador/tab. frete/negociação
					If AScan(aRotCidOri,{|x| x[1]+x[2]+x[3] == aRotDemOri[nX,1]+aRotDemOri[nX,2]+aRotDemOri[nX,3]}) > 0
						dbSelectArea("GV8")
						dbSetOrder(1)
						If dbSeek(xFilial("GV8") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA"))
							dbSelectArea("GU9")
							GU9->( dbSetOrder(1) )
							If GU9->( dbSeek(xFilial("GU9")+GV8->GV8_NRREOR) )
								If GU9->GU9_DEMCID == '1'
									// Elimina a rota demais cidades
									If lTabTemp
										RecLock(cTRBSTF,.F.)
										(cTRBSTF)->(DbDelete())
										(cTRBSTF)->(MsUnlock())
									Else
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", '1')
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			Next nX
		EndIf

		If Len(aRotCidDes) > 0
			For nX := 1 to Len(aRotDemDes)
				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) // dbSelectArea(cTRBSTF)
				GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
				// Verifica se a rota ainda não foi eliminada
				If GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF3, 2,{aRotDemDes[nX,1], aRotDemDes[nX,2], aRotDemDes[nX,3], aRotDemDes[nX,4]})
					// Verifica se a rota demais cidadades diz respeito ao mesmo transportador/tab. frete/negociação
					If AScan(aRotCidDes,{|x| x[1]+x[2]+x[3] == aRotDemDes[nX,1]+aRotDemDes[nX,2]+aRotDemDes[nX,3]}) > 0
						dbSelectArea("GV8")
						dbSetOrder(1)
						If dbSeek(xFilial("GV8") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA"))
							dbSelectArea("GU9")
							GU9->( dbSetOrder(1) )
							If GU9->( dbSeek(xFilial("GU9")+GV8->GV8_NRREDS) )
								If GU9->GU9_DEMCID == '1'
									// Elimina a rota demais cidades
									If lTabTemp
										RecLock(cTRBSTF,.F.)
										(cTRBSTF)->(DbDelete())
										(cTRBSTF)->(MsUnlock())
									Else
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", '1')
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			Next nX
		EndIf

		//percorre tabelas pre-selecionadas
		AddToLog(CRLF + STR0073 + CRLF) //"    # Filtrando tabelas pre-selecionadas - FAIXAS/TIPO VEICULOS: "

		GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
		GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //
		GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //(cTRBSTF)->( dbGoTop() )
		While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //(cTRBSTF)->( Eof() )

			if !lTabTemp
				if GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO") == '1'
					GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
					Loop
				EndIf
			EndIf
			
			nQtPrazo := 0

			AddToLog(CRLF + STR0074 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") + ;
							STR0067 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") + ;
							STR0068 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") +  ; 
							STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA") + ;
							STR0075 + If(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPTAB")=="1", STR0076, STR0077) + CRLF) //"      Transp. "###"; Tabela "###"; Negoc. "//"; Rota "###"; Tp.Tab. "###"Normal"###"Vinculo"

			nPesCub := GFEPesoCub(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"QTKGM3"), ;
								  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
								  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"))

			If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPLOTA") == "1"  //tipo lotacao : 1=carga fracionada
				//***************
				//*VALIDA FAIXAS*
				//***************
				nQtdFaixa := 0
				nPesCub   := 0

				AddToLog(STR0612 + GFEFldInfo("GV9_ATRFAI",IIf(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ATRFAI")=="10","8",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ATRFAI")),2)) //"        Faixa baseada em "
				nQtdFaixa := GFEQtdeComp(	GFEXFB_5CMP(.F.     ,        , @aTRBGRB3, 4,"NRAGRU"),;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"),;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"),;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ATRFAI"),;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDE")  ,;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESOR") ,;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VALOR") ,;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"VOLUME"),;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"QTKGM3"),;
											@nPesCub         ,; // Peso cubado a ser atualizado pela função
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"UNIFAI"),;
											GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTDALT"),;
											0,;
											"1",;
			                If(!Empty(cTpLocEntr), "1",""),;
			                GetLocEntr(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC")))

				AddToLog(" " + cValToChar(nQtdFaixa) + CRLF)

				cCodFaixa := ""
				//seleciona faixa valida para o valor encontrado
				dbSelectArea("GV7")
				dbSetOrder(01)
				dbSeek(xFilial("GV7")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG"),.T.)
				While !Eof() .And. ;
				GV7->GV7_FILIAL == xFilial("GV7")   .And. GV7->GV7_CDEMIT == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP") .And.;
				GV7->GV7_NRTAB  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB") .And. GV7->GV7_NRNEG  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")

					If nQtdFaixa <= GV7->GV7_QTFXFI
						cCodFaixa		:= GV7->GV7_CDFXTV
						Exit
					EndIf

					dbSelectArea("GV7")
					dbSkip()
				EndDo

				//grava faixa para tabela de frete se houver tarifa para a tabela de frete
				If !Empty(cCodFaixa)

					// Início Ponto de Entrada Engepack
					lTariVali := .T.
					If ExistBlock("GFEXFB01")
						lTariVali := ExecBlock("GFEXFB01",.f.,.f.,{cCodFaixa})
					EndIf
					// Fim Ponto de Entrada Engepack

					dbSelectArea("GV6")
					dbSetOrder(01)
					If dbSeek(xFilial("GV6")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")+cCodFaixa+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")) .And. lTariVali

						If GV6->GV6_CONSPZ == "0" // Tabela de prazos
							aTabPrazo    := GFEPrazoTre(xFilial("GWU"), ; 
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")  , ;
														GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ"))

							// Classificação de Frete
							aTabPrazo[10] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")

							//////// CEP DE/ORIGEM ////////
							aTabPrazo[13] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[1],"GU3_CEP")
							//////// CEP DE/ORIGEM ////////

							//////// CEP PARA/DESTINO ////////
							aTabPrazo[14] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[2],"GU3_CEP")
							//////// CEP PARA/DESTINO ////////

							aRetTabPrazo := GFETabPrazo(aTabPrazo)
							If aRetTabPrazo[5]
								nQtPrazo := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_PRAZO")
								cContPz  := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_TPPRAZ") // 0=Dias Corridos; 1=Dias Uteis; 2=Horas

								If cContPz == "2"
									nQtPrazo := nQtPrazo * 24
								EndIf
							Else
								nQtPrazo := Nil //Não há tabela de prazos cadastrada
							EndIf

						ElseIf GV6->GV6_CONSPZ == "1" // Tarifas

							nQtPrazo := GV6->GV6_QTPRAZ
							cContPz  := GV6->GV6_CONTPZ

							If GV6->GV6_TPPRAZ == "2"
								nQtPrazo := GV6->GV6_QTPRAZ * 24
							EndIf
						EndIf

						GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
						GFEXFB_DRECLOCK(lTabTemp,cTRBSTF,.F.) //RecLock(cTRBSTF,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDFXTV",cCodFaixa)
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"PRAZO" ,nQtPrazo)
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPVCFX","FAIXAS")
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CONTPZ",cContPz)
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBSTF) //MsUnLock(cTRBSTF)
						If lSimulacao .AND. iTipoSim == 0
							GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //dbSelectArea(cTRBSIM)
							GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
							If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM1, 3,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"), ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP"), ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN"), ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
								GFEXFB_DRECLOCK(lTabTemp,cTRBSIM,.F.) //RecLock(cTRBSIM,.F.)
								GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM1, 3,"VALFAI","SIM")
								GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM1, 3,"QTFAIXA", nQtdFaixa)
								GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
							EndIf
						EndIf
						AddToLog("      *** " + STR0613 + cCodFaixa + " (" + STR0614 + cValToChar(nQtdFaixa) + ")" + CRLF) //"Faixa selecionada " ### "Qtd "
					Else
						AddToLog("      *** " + STR0615 + cCodFaixa + " (" + STR0614 + cValToChar(nQtdFaixa) + ")." + CRLF) //"Não existe tarifa para a faixa " ### "Qtd "
					EndIf
				Else
					AddToLog("      *** " + STR0616 + STR0614 + cValToChar(nQtdFaixa) + ")." + CRLF)//"Não existem faixas válidas para a tabela (" ### "Qtd "
				EndIf

				//exclui tabela de frete selecionada caso nao haja faixa
				If Empty(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDFXTV"))
					If lSimulacao .AND. iTipoSim == 0
						GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //dbSelectArea(cTRBSIM)
						GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
						If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM1, 3,{GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"), ; 
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
							GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //RecLock(cTRBSIM,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM1, 3,"VALFAI","NAO")
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
						EndIf
					Else
						IF lTabTemp
							RecLock(cTRBSTF,.F.)
							dbDelete()
							MsUnLock(cTRBSTF)
						Else
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO","1")
						EndIf
					EndIf
				Else
					GFEXFB_DRECLOCK(lTabTemp,cTRBSTF,.F.) //RecLock(cTRBSTF,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"QTFAIXA",nQtdFaixa)
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBSTF) //MsUnLock(cTRBSTF)
				EndIf
			Else //tipo lotacao : 2=carga fechada  ou 3 = Veículo Dedicado
				If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPLOTA") == "3"
					lTpLota3 := .T.
				EndIf
				//*********************
				//*VALIDA TIPO VEICULO*
				//*********************
				// Início Ponto de Entrada Harley Davidson
				lSmlVei := .F.
				If ExistBlock("GFEXFB03")
					lSmlVei := ExecBlock("GFEXFB03",.f.,.f.,{lSimulacao})
				EndIf
				// Fim Ponto de Entrada Harley Davidson
				//posiciona no agrupador para selecionar cod. tipo veiculo
				GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
				GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //dbSetOrder(01)
				If GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"NRAGRU")})
					//Se não houver tipo de veiculo informado no agrupador, utiliza o do trecho
					cCdTpVei := If( Empty( GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPVC") ),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPVC"),GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"CDTPVC") )
					If !Empty(cCdTpVei) .Or. lSmlVei
						//percorre faixa/tp veiculo tabela de frete procurando o mesmo tipo de veiculo
						dbSelectArea("GV7")
						dbSetOrder(01)
						dbSeek( xFilial("GV7")+;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP")+;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB")+;
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG"),.T.)
						While !Eof() .And. ;
								GV7->GV7_FILIAL == xFilial("GV7")   .And. ;
								GV7->GV7_CDEMIT == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP") .And.;
								GV7->GV7_NRTAB  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB") .And. ;
								GV7->GV7_NRNEG  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")

							// Início Ponto de Entrada Engepack
							lTariVali := .T.
							If ExistBlock("GFEXFB01")
								lTariVali := ExecBlock("GFEXFB01",.f.,.f.,{GV7->GV7_CDFXTV})
							EndIf
							// Fim Ponto de Entrada Engepack
							If (cCdTpVei == GV7->GV7_CDTPVC .And. lTariVali) .Or. lSmlVei

								// Verifica o prazo
								dbSelectArea("GV6")
								dbSetOrder(01)
								If dbSeek(xFilial("GV6")+;
										  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTRP")+;
										  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB")+;
										  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")+;
										  GV7->GV7_CDFXTV+;
										  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA"))
									If GV6->GV6_CONSPZ == "0" // Tabela de prazos
										aTabPrazo    := GFEPrazoTre(xFilial("GW1"), ;
																	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTPDC"), ;
																	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"EMISDC"), ;
																	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SERDC") , ;
																	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC")  , ;
																	GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ"))
										aTabPrazo[10] := GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR")
										//////// CEP DE/ORIGEM ////////
										aTabPrazo[13] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[1],"GU3_CEP")
										//////// CEP DE/ORIGEM ////////

										//////// CEP PARA/DESTINO ////////
										aTabPrazo[14] := Posicione("GU3",1,xFilial("GU3")+aTabPrazo[2],"GU3_CEP")
										//////// CEP PARA/DESTINO ////////

										aRetTabPrazo := GFETabPrazo(aTabPrazo)
										If aRetTabPrazo[5]
											nQtPrazo := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_PRAZO")
											cContPz  := Posicione("GUN",1,xFilial("GUN")+aRetTabPrazo[3],"GUN_TPPRAZ") // 0=Dias Corridos; 1=Dias Uteis; 2=Horas

											If cContPz == "2"
												nQtPrazo := nQtPrazo * 24
											EndIf
										Else
											nQtPrazo := Nil //Não há tabela de prazos cadastrada
										EndIf

									ElseIf GV6->GV6_CONSPZ == "1" // Tarifas

										nQtPrazo := GV6->GV6_QTPRAZ
										cContPz  := GV6->GV6_CONTPZ

										If GV6->GV6_TPPRAZ == "2"
											nQtPrazo := GV6->GV6_QTPRAZ * 24
										EndIf
									EndIf

									//grava tipo veiculo para tabela de frete
									GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
									GFEXFB_DRECLOCK(lTabTemp,cTRBSTF,.F.) //RecLock(cTRBSTF,.F.)
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPVC", cCdTpVei)
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDFXTV", GV7->GV7_CDFXTV)
									If lVerDiver
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"QTCOTA", GV7->GV7_QTCOTA)
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"VLALUG", GV7->GV7_VLALUG)
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"FRQKM" , GV7->GV7_FRQKM)
										GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"VLKMEX", GV7->GV7_VLKMEX)
									EndIf
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"PRAZO" , nQtPrazo)
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPVCFX", "VEICULOS")
									GFEXFB_EMSUNLOCK(lTabTemp,cTRBSTF) //MsUnLock(cTRBSTF)

									If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
										GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //dbSelectArea(cTRBSIM)
										GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
										If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM1, 3,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG"), ;
																						  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
											GFEXFB_DRECLOCK(lTabTemp,cTRBSIM,.F.) //RecLock(cTRBSIM,.F.)
											GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM1, 3,"VALTPVC","SIM")
											GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
										EndIf
									EndIf
	
									AddToLog("      *** " + STR0613 + cCodFaixa + STR0617 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDFXTV") + "). " + STR0618 + cValtoChar(nQtPrazo) + CRLF) //"Faixa selecionada " ### " (Tipo Veiculo " ### "Prazo (em horas): "
								EndIf
							EndIF

							dbSelectArea("GV7")
							dbSkip()
						EndDo
					EndIf
				EndIf

				//exclui rota/tipo de veículo selecionado caso nao haja tipo veiculo
				If Empty(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPVC"))
					//Pode não existir tarifa para faixa/tipo de veículo ou
					//Pode não haver grupos de entrega (???) para a TABELA.
					If !Empty(cCdTpVei) 
						AddToLog("      *** Não existe tarifa para a faixa (Tipo veículo). " + CRLF) //"Não existe tarifa para a faixa (Tipo de veículo " ### ").
					Else
						AddToLog("      *** " + STR0619 + CRLF) //"Nao existem faixas de tipo de veículo válidas para a tabela."
					EndIf

					If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
						GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM1) //dbSelectArea(cTRBSIM)
						GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
						If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM1, 3,{GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
																		 GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
							GFEXFB_DRECLOCK(lTabTemp,cTRBSIM,.F.) //RecLock(cTRBSIM,.F.)
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM1, 3,"VALTPVC","NAO")
							GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
						EndIf
					Else
						if lTabTemp
							RecLock(cTRBSTF,.F.)
							dbDelete()
							MsUnLock(cTRBSTF)
						Else
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO","1")
						EndIf
					EndIf

				ElseIf GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TPLOTA") $ "2;3"

					AAdd(aDelTpVc,{GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROM"), ;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRTAB"), ; 
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG"), ;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})

				EndIf
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
			GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
		EndDo

		//************************
		//*VALIDA DATA VIGENCIA  *
		//************************
		If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica

			if !lTabTemp
				aTRBSIM2 := aClone(aTRBSIM1)
				aSort(aTRBSIM1  ,,,{|x,y| x[01]+x[04]+x[05]+x[06]+x[11]+x[28]      	< y[01]+y[04]+y[05]+y[06]+y[11]+y[28]})
				aSort(aTRBSIM2  ,,,{|x,y| x[06]+x[07]+x[08]+x[18]+x[19]+x[05]+x[11] < y[06]+y[07]+y[08]+y[18]+y[19]+y[05]+y[11]})
//				IIF(aTRBSIM2==NIL,,aSize(aTRBSIM2,0))
//				aTRBSIM2 := {}
			EndIf
//			aTRBSIM2 := aClone(aTRBSIM1)
//			aSort(aTRBSIM2  ,,,{|x,y| x[06]+x[07]+x[08]+x[18]+x[19]+x[05]+x[11]      < y[06]+y[07]+y[08]+y[18]+y[19]+y[05]+y[11]})
//			IIF(aTRBSIM1==NIL,,aSize(aTRBSIM1,0))
//			aTRBSIM1 := {}

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
			GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
			GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //dbGoTop()
			While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //Eof()
				if !lTabTemp
					If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO") == "1"
						GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
						Loop
					EndIf
				EndIf
				GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
				GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
				If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM2, 3,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
					While   !GFEXFB_3EOF(lTabTemp, cTRBSIM, @aTRBSIM2, 3) .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRCALC")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC") .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDCLFR")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR") .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPOP")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP") .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"EMIVIN")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"TABVIN")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRNEG")   == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")  .And. ;
							GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"NRROTA")  == GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")
						If GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALROT")    == "NAO"  .OR. ;
							(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALFAI")  == "NAO"  .OR. ;
							 GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALTPVC") == "NAO") .OR. ;
							 GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALDATA") == "NAO"
							IF lTabTemp
								RecLock(cTRBSTF,.F.)
								dbDelete()
								MsUnLock(cTRBSTF)
							Else
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", "1")
							EndIf
						EndIf
						GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
						GFEXFB_8SKIP(lTabTemp, cTRBSIM, 3) //dbSkip()
					EndDo
				Endif
				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
			EndDo

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)

		Endif

		if !lTabTemp
			IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
			aTRBSTF1 := {}
			for nX:= 1 to Len(aTRBSTF3)
				if aTRBSTF3[nx,33] == '0'
					AADD(aTRBSTF1, {aTRBSTF3[nx,01], aTRBSTF3[nx,02], aTRBSTF3[nx,03], aTRBSTF3[nx,04], aTRBSTF3[nx,05], aTRBSTF3[nx,06], aTRBSTF3[nx,07],; 
									aTRBSTF3[nx,08], aTRBSTF3[nx,09], aTRBSTF3[nx,10], aTRBSTF3[nx,11], aTRBSTF3[nx,12], aTRBSTF3[nx,13], aTRBSTF3[nx,14],;
									aTRBSTF3[nx,15], aTRBSTF3[nx,16], aTRBSTF3[nx,17], aTRBSTF3[nx,18], aTRBSTF3[nx,19], aTRBSTF3[nx,20], aTRBSTF3[nx,21],;
									aTRBSTF3[nx,22], aTRBSTF3[nx,23], aTRBSTF3[nx,24], aTRBSTF3[nx,25], aTRBSTF3[nx,26], aTRBSTF3[nx,27], aTRBSTF3[nx,28],;
									aTRBSTF3[nx,29], aTRBSTF3[nx,30], aTRBSTF3[nx,31], aTRBSTF3[nx,32], aTRBSTF3[nx,33]})
				EndIf
			next
			aTRBSTF3 := aClone(aTRBSTF1)
			aSort(aTRBSTF3  ,,,{|x,y| x[18]+x[19]+x[05]+x[11]      < y[18]+y[19]+y[05]+y[11]})
			IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
			aTRBSTF1 := {}
		EndIf

		AddToLog(CRLF + STR0620 + CRLF + CRLF) //"    # Filtrando tabelas pre-selecionadas - DATA VIGÊNCIA: "
		cChave := ""
		GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
		GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
		GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //dbGoTop()
		While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //Eof()

			if !lTabTemp
				If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO") == "1"
					GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
					Loop
				EndIf
			EndIf

			aGV9 := {/* chave, quantidade de dias que a tabela esta vigente, nr.tab, nr.neg, transportador */}
			cChave := GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN")+GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN")
			While  !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) .And. ;
					GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") == cChave
					
				aAdd(aGV9,{	GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN")+ ;
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN")+ ;
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
							dDataBase-(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"DTVALI")), ;
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN"), ;
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG") , ;
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN")})
				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
			EndDo
			
			nRec := GFEXFB_GRECNO(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->(RecNo())
			
			aSort(aGV9,,,{|x,y|x[2] < y[2]}) //ordena por tempo de vigencia, sendo a posicao 1 a menor vigencia

			AddToLog(STR0074 + aGV9[1,5] + STR0078 + aGV9[1,3] + STR0079 + aGV9[1,4] + STR0080 + DTOC(dDataBase-aGV9[1,2]) + " (" + cValToChar(aGV9[1,2]) + STR0081 + CRLF) //"      Tabela "###", Negoc "###" vigente desde "###" dias) -> OK"

			For nX := 2 To Len(aGV9)
				AddToLog(STR0074 + aGV9[nX,5] + STR0078 + aGV9[nX,3] + STR0079 + aGV9[nX,4] + STR0080 + DTOC(dDataBase-aGV9[nX,2]) + " (" + cValToChar(aGV9[nX,2]) + STR0082) //"      Tabela "###", Negoc "###" vigente desde "###" dias)"
				If (aGV9[nX,2] != aGV9[1,2]) //se a vigencia nao for igual a vigencia da negociacao que e' valida
					GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
					GFEXFB_BORDER(lTabTemp,cTRBSTF,03,2) //dbSetOrder(03)
					If GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF3, 2,{aGV9[nX,5], aGV9[nX,3], aGV9[nX,4]}) // dbSeek(aGV9[nX,1])
						If lSimulacao .AND. iTipoSim == 0	// 0-Simulação Geral, 1-Simulação Específica
							GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
							GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
							If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM2, 3,{GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC") ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR") ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP") ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")  ,;
																			  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
								GFEXFB_DRECLOCK(lTabTemp,cTRBSIM,.F.) //RecLock(cTRBSIM,.F.)
								GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALDATA","NAO")
								GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
							EndIf
						Else
							If lTabTemp
								RecLock(cTRBSTF,.F.)
								dbDelete()
								MsUnLocK(cTRBSTF)
							Else
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", "1")
							EndIf
						EndIf
						AddToLog(STR0083 + CRLF) //" -> INVALIDO"
					EndIf
				Else
					AddToLog(STR0084 + CRLF) //" -> OK"
				EndIf
			Next nX
			GFEXFB_HGOTO(lTabTemp, cTRBSTF, 2, nRec)//(cTRBSTF)->(dbGoTo(nRec))
		EndDo

		If lSimulacao .AND. iTipoSim == 0

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
			GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2) //dbSetOrder(1)
			GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //dbgotop()
			While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF3, 2) //Eof()

				if !lTabTemp
					If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO") == "1"
						GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
						Loop
					EndIf
				EndIf

				GFEXFB_1AREA(lTabTemp,cTRBSIM, @aTRBSIM2) //dbSelectArea(cTRBSIM)
				GFEXFB_BORDER(lTabTemp,cTRBSIM,02,3) //dbSetOrder(2)
				If GFEXFB_CSEEK(lTabTemp, cTRBSIM, @aTRBSIM2, 3,{ GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRCALC") ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDCLFR") ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPOP") ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"EMIVIN") ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"TABVIN") ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRNEG")  ,;
																  GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"NRROTA")})
					If 	GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALROT") == "NAO"  .OR. ;
						(GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALFAI") == "NAO" .OR. ;
						 GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALTPVC") == "NAO") .OR. ;
						GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"VALDATA") == "NAO"
						if lTabTemp
							RecLock(cTRBSTF,.F.)
							dbDelete()
							MsUnLock(cTRBSTF)
						Else
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"ERRO", "1")
						EndIf
					Else
						GFEXFB_DRECLOCK(lTabTemp,cTRBSIM,.F.) //RecLock(cTRBSIM,.F.)
						GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"SELEC","1")
						GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDFXTV",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDFXTV"))
						GFEXFB_5CMP(lTabTemp, cTRBSIM, @aTRBSIM2, 3,"CDTPVC",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF3, 2,"CDTPVC"))
						GFEXFB_EMSUNLOCK(lTabTemp,cTRBSIM) //MsUnLock(cTRBSIM)
					EndIf
				EndIf
				GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF3) //dbSelectArea(cTRBSTF)
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //dbSkip()
			EndDo
			if !lTabTemp
				aTRBSTF1 := aClone(aTRBSTF3)
				aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
			EndIf

		ElseIf !Empty(aDelTpVc)

			//Percorre tabelas pré-selecionadas e apaga caso haja tabela informada por tipo de veículo
			if !lTabTemp
				aTRBSTF1 := aClone(aTRBSTF3)
				aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
			EndIf

			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
			GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2) //(cTRBSTF)->( dbSetOrder(1) )
			GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //

			For nX := 1 To Len(aDelTpVc)

				If GFEXFB_CSEEK(lTabTemp, cTRBSTF, @aTRBSTF1, 2,aDelTpVc[nX]) // (cTRBSTF)->( dbSeek(aDelTpVc[nX]) )

					AddToLog(CRLF + "        Foram encontradas Tabelas de Frete por Tipo de Veículo válidas, elas serão priorizadas na seleção, " + ;
					"as demais rotas serão eliminadas." + CRLF)

					GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( dbGoTop() )
					While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( Eof() )

						AddToLog(CRLF + "          Transp " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP")) + ;
												"; Tabela " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")) + ;
												"; Negoc. " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")) + ;
												"; Rota " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA")) + ;
												"; Tp.Tab. " + If(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPTAB")=="1", STR0598, STR0599))

						If !(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA") $ "2;3")
							If lTabTemp
								RecLock(cTRBSTF, .F.)
								dbDelete()
								MsUnlock(cTRBSTF)
							Else
								GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO", "1")
							EndIf
							AddToLog(" -> ELIMINADA" + CRLF)
						Else
							AddToLog(" -> PRIORIZADA" + CRLF)
						EndIf

						GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
						GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->( dbSkip() )
					EndDo

					Exit
				EndIf

			Next nX
		Else
			if !lTabTemp
				aTRBSTF1 := aClone(aTRBSTF3)
				aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
			EndIf
		EndIf
		//elimina tabelas invalidas excluidas do arquivo de pre-selecao
		GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
		GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( dbGoTop() )

		If lTpLota3 .And. lVerDiver .And. !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->(Eof())
			//// Verifica Divergencias entre tipos de lotação da seleção da tabela de Frete
			AddToLog(CRLF + "      Verificando divergências nas Tabelas Selecionadas: ")
			While !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->(Eof())

				if !lTabTemp
					If GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO") == "1"
						GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2)
						Loop
					EndIf
				EndIf

				If (nDiver:= aScan(aVerDiver,{|x| 	x[1] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA") .Or. ;
													x[2] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTCOTA") .Or. ;
													x[3] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLALUG") .Or. ;
													x[4] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"FRQKM") .Or. ;
													x[5] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLKMEX") } )) == 0
					aAdd(aVerDiver,{GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTCOTA"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLALUG"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"FRQKM"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLKMEX"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),;
									GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")})
				Else
					If aVerDiver[nDiver][1] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA")
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 21, , {"os Tipos de Lotação"})
						AddToLog(CRLF + "      ###### Tipos de Lotação Divergentes!" + CRLF + "        Tabela      Negociação  Tipo de Lotação" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + aVerDiver[nDiver][1] + CRLF + "        " + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),12," ") + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),12," ") + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TPLOTA") + CRLF )
					EndIf
					If aVerDiver[nDiver][2] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTCOTA")
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 21, , {"as Quantidades de Cotas"})
						AddToLog(CRLF + "      ###### Cotas Mínimas Divergentes!" + CRLF + "        Tabela      Negociação  Cota Mínima" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][2]) + CRLF + "        " + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),12," ") + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),12," ") + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTCOTA")) + CRLF )
					EndIf
					If aVerDiver[nDiver][3] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLALUG")
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 21, , {"os Valores da Locação"})
						AddToLog(CRLF + "      ###### Valores da Locação Divergentes!" + CRLF + "        Tabela      Negociação  Valor da Locação" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][3]) + CRLF + "        " + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),12," ") + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),12," ") + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLALUG")) + CRLF )
					EndIf
					If aVerDiver[nDiver][4] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"FRQKM")
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 21, , {"as Franquias em Quilômetros"})
						AddToLog(CRLF + "      ###### Franquias Km Divergentes!" + CRLF + "        Tabela      Negociação  Franquia Km" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][4]) + CRLF + "        " + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),12," ") + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),12," ") + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"FRQKM")) + CRLF )
					EndIf
					If aVerDiver[nDiver][5] != GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLKMEX")
						AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 21, , {"as Tarifas por KM excedido franquia"})
						AddToLog(CRLF + "      ###### Val Km Exced Divergentes!" + CRLF + "        Tabela      Negociação  Val Km Exced" + CRLF + "        " + PadR(aVerDiver[nDiver][6],12," ") + PadR(aVerDiver[nDiver][7],12," ") + cValToChar(aVerDiver[nDiver][5]) + CRLF + "        " + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB"),12," ") + PadR(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"),12," ") + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLKMEX")) + CRLF )
					EndIf
					if lTabTemp
						RecLock(cTRBSTF, .F.)
						dbDelete()
						MsUnlock(cTRBSTF)
					Else
						GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO", "1")
					EndIf
					AddToLog(CRLF + "          Transp " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP")) + ;
									"; Tabela " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")) + ;
									"; Negoc. " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")) + ;
									"; Rota " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA")) + " -> ELIMINADA" + CRLF)
				EndIf
				GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->(dbSkip())
			EndDo

		EndIf
		
		if !lTabTemp
			aTRBSTF3 := aClone(aTRBSTF1)
			IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
			aTRBSTF1 := {}
			for nX:= 1 to Len(aTRBSTF3)
				if aTRBSTF3[nx,33] == '0'
					AADD(aTRBSTF1, {aTRBSTF3[nx,01], aTRBSTF3[nx,02], aTRBSTF3[nx,03], aTRBSTF3[nx,04], aTRBSTF3[nx,05], aTRBSTF3[nx,06], aTRBSTF3[nx,07],; 
									aTRBSTF3[nx,08], aTRBSTF3[nx,09], aTRBSTF3[nx,10], aTRBSTF3[nx,11], aTRBSTF3[nx,12], aTRBSTF3[nx,13], aTRBSTF3[nx,14],;
									aTRBSTF3[nx,15], aTRBSTF3[nx,16], aTRBSTF3[nx,17], aTRBSTF3[nx,18], aTRBSTF3[nx,19], aTRBSTF3[nx,20], aTRBSTF3[nx,21],;
									aTRBSTF3[nx,22], aTRBSTF3[nx,23], aTRBSTF3[nx,24], aTRBSTF3[nx,25], aTRBSTF3[nx,26], aTRBSTF3[nx,27], aTRBSTF3[nx,28],;
									aTRBSTF3[nx,29], aTRBSTF3[nx,30], aTRBSTF3[nx,31], aTRBSTF3[nx,32], aTRBSTF3[nx,33]})
				EndIf
			next
			aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
		EndIf

		GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1) //dbSelectArea(cTRBSTF)
		GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( dbGoTop() )
		if lTabTemp
			nNumRegSTF := GFENumReg(cTRBSTF)
		Else
			nNumRegSTF := Len(aTRBSTF1)
		EndIf
		// Simular o frete para cada tabela encontrada
		AddToLog(CRLF + STR0085 + cValToChar( nNumRegSTF ) + CRLF) //"      Total de tabelas válidas: "
		GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( dbGoTop() )
		If nNumRegSTF > 1
			cSelTabFrt := GetNewPar("MV_ESCTAB","1")
			If (IsBlind() .Or. lHideProcess)
				cSelTabFrt := SUPERGETMV("MV_ESCTBAT",.F.,"1")
				If cSelTabFrt == "1" .Or. Empty(cSelTabFrt)
					cSelTabFrt :=  "2"
				ElseIf cSelTabFrt == "2"
					cSelTabFrt := "3"
				EndIf
			EndIf


			AddToLog(STR0086 + If(cSelTabFrt=="1", STR0087, If(cSelTabFrt=="2", STR0088, STR0089)) + CRLF) //" Forma de seleção: "###"Manual (Usuário)"###"Valor Frete"###"Prazo Entrega"
			// Simular com todas as opções possíveis
			If lSimulacao .AND. iTipoSim == 0 // 0-Simulação Geral, 1-Simulação Específica
				If Empty(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"))  /*trecho em branco*/

					GFESimulFret()//Função usada para calcular todos as tabelas de frete encontrada
				Else
					GFEEscTabVl()
					/*deletar não selecionadas*/
					nPosFret := GFEXFB_GRECNO(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->(RecNo()) //Salva o registro posicionado na tabela
					GFEXFB_2TOP(lTabTemp, cTRBSTF, @aTRBSTF1, 2) //(cTRBSTF)->( DbGoTop() )//Vai ao primeiro registro
					//While  !(cTRBSTF)->( Eof() ) .And. (cTRBSTF)->(RecNo()) != nPosFret //Enquanto o indice for diferente do salvo no Recno
					While  !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2) .And. GFEXFB_GRECNO(lTabTemp, cTRBSTF, 2) != nPosFret //Enquanto o indice for diferente do salvo no Recno
						if lTabTemp
							RecLock(cTRBSTF,.F.)
							dbDelete() //Apaga o registro
							MsUnLock(cTRBSTF)
						Else
							GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"ERRO", "1")
						EndIf
						GFEXFB_8SKIP(lTabTemp, cTRBSTF, 2) //(cTRBSTF)->( DbSkip() )
					EndDo
					GFEXFB_HGOTO(lTabTemp, cTRBSTF, 2, nPosFret)//(cTRBSTF)->( DbGoTo(nPosFret) ) //Restaura o posicionamento salvo
				EndIf

			Else
				If cSelTabFrt == "1" // 1-pelo usuario
					if !lCalcServ
						GFESimulFret()
						GFEESCTAB()
					else
						// EDI não pode ter interação com o usuário pois o processo poderá estar rodando através do Schedule
						// Neste caso deverá utilizar o menor valor de frete encontrado
						if lEdi
							GFEEscTabVl()
						else
							GFESimulFret()
							GFEESCTAB()
						Endif
					Endif
				ElseIf cSelTabFrt == "2" // 2-menor valor de frete
					GFEEscTabVl()
				ElseIf cSelTabFrt == "3" // 3-menor prazo de entrega
					// Para cálculos de serviço não será utilizado o menor prazo de entrega.
					// Nesta situação utiliza o menor valor de frete
					if lCalcServ
						GFEEscTabVl()
					Else
						GFEEscTabPE()
					EndIf
				EndIf
			EndIf
			if !lTabTemp
				aTRBSTF3 := aClone(aTRBSTF1)
				IIF(aTRBSTF1==NIL,,aSize(aTRBSTF1,0))
				aTRBSTF1 := {}
				for nX:= 1 to Len(aTRBSTF3)
					if aTRBSTF3[nx,33] == '0'
						AADD(aTRBSTF1, {aTRBSTF3[nx,01], aTRBSTF3[nx,02], aTRBSTF3[nx,03], aTRBSTF3[nx,04], aTRBSTF3[nx,05], aTRBSTF3[nx,06], aTRBSTF3[nx,07],; 
										aTRBSTF3[nx,08], aTRBSTF3[nx,09], aTRBSTF3[nx,10], aTRBSTF3[nx,11], aTRBSTF3[nx,12], aTRBSTF3[nx,13], aTRBSTF3[nx,14],;
										aTRBSTF3[nx,15], aTRBSTF3[nx,16], aTRBSTF3[nx,17], aTRBSTF3[nx,18], aTRBSTF3[nx,19], aTRBSTF3[nx,20], aTRBSTF3[nx,21],;
										aTRBSTF3[nx,22], aTRBSTF3[nx,23], aTRBSTF3[nx,24], aTRBSTF3[nx,25], aTRBSTF3[nx,26], aTRBSTF3[nx,27], aTRBSTF3[nx,28],;
										aTRBSTF3[nx,29], aTRBSTF3[nx,30], aTRBSTF3[nx,31], aTRBSTF3[nx,32], aTRBSTF3[nx,33]})
					EndIf
				next
				aSort(aTRBSTF1  ,,,{|x,y| x[01]+x[04]+x[05]+x[11]      < y[01]+y[04]+y[05]+y[11]})
			EndIf
		elseif nNumRegSTF == 0
			GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VALTAB",.F.)	// Nao foi encontrada tabela valida para a unidade de calculo
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
			AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 5)

			GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
			GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->(dbSetOrder(1))
			GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")}) //dbSeek((cTRBUNC)->NRAGRU)
			GFEXFB_DRECLOCK(lTabTemp,cTRBAGRU,.F.) //RecLock(cTRBAGRU,.F.)
			GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO", "1") //(cTRBAGRU)->ERRO := "1"
			GFEXFB_EMSUNLOCK(lTabTemp,cTRBAGRU) //MsUnLock(cTRBAGRU)

			//lError := .T.
			nRet := 0
			AddToLog(STR0090) //"      *** Nao foi encontrada tabela válida para a unidade de cálculo."
		EndIf

		// Se cálculo real ou simulação específica, atualiza a tabela da unidade de calculo
		If !(lSimulacao .AND. iTipoSim == 0) // 0-Simulação Geral, 1-Simulação Específica
			// Verifica se tem tarifa
			GFEXFB_1AREA(lTabTemp,cTRBSTF, @aTRBSTF1)
			GFEXFB_BORDER(lTabTemp,cTRBSTF,01,2)
			if !GFEXFB_3EOF(lTabTemp, cTRBSTF, @aTRBSTF1, 2)
			
				dbSelectArea("GV6")
				dbSetOrder(01)
				If dbSeek(xFilial("GV6") + 	GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTRP")+;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRTAB")+;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG")+;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV")+;
											GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA"))
	
					If !Empty(cPedRom)
						cPedRom += ","
					EndIf
	
					cPedRom += cValToChar(GFEXFB_GRECNO(lTabTemp, cTRBTCF, 5)) //(cTRBTCF)->(RecNo()))
	
					//grava tabela encontrada para o calculo de frete
					GFEXFB_1AREA(lTabTemp,cTRBTCF, @aTRBTCF1) //dbSelectArea(cTRBTCF)
					GFEXFB_DRECLOCK(lTabTemp,cTRBTCF,.F.) //RecLock(cTRBTCF,.F.)
					if lTabInf .OR. Empty(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP"))	// Tabela informada ou tabela de provisão
						GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTRP",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN"))
					EndIf
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRTAB" ,GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRNEG" ,GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRROTA",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DTVALI"))
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PESCUB",GFEPesoCub(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTKGM3"), GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDCLFR"), GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"NRCALC"))) // Recupera a cubagem por classificação da tabela do transportador
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC",GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTFAIXA"))      //quantidade para calculo
					GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"PRAZO" ,GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO"))
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBTCF) //MsUnLock(cTRBTCF)
	
					AddToLog(CRLF + STR0091 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN") + ;
									STR0067 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN") + ;
									STR0068 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG") + ;
									STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA") + ;
									STR0092 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDFXTV") + ; //"      *** Seleção finalizada -> Transp. "###"; Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
									STR0093 + GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"CDTPVC") + ;
									STR0094 + DTOC(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"DTVIGE")) + ;
									STR0095 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBTCF, @aTRBTCF1, 5,"QTCALC")) + ;
									STR0096 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"PRAZO")) +; //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "###"; Prazo(h) "
									STR0097 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"VLFRT")) + CRLF) //"; Vl.Frete "
				Else
					// Não tem tarifa, tabela invalida
					GFEXFB_DRECLOCK(lTabTemp,cTRBUNC,.F.) //RecLock(cTRBUNC,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"VALTAB",.F.)	// Nao foi encontrada tabela valida para a unidade de calculo
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBUNC) //MsUnLock(cTRBUNC)
					AddErroCalc(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRCALC"), 6)
	
					GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt) //dbSelectArea(cTRBAGRU)
					GFEXFB_BORDER(lTabTemp,cTRBAGRU, 1,0) //(cTRBAGRU)->(dbSetOrder(1))
					GFEXFB_CSEEK(lTabTemp, cTRBAGRU, @aAgrFrt, 0,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC1, 6,"NRAGRU")}) //dbSeek((cTRBUNC)->NRAGRU)
					GFEXFB_DRECLOCK(lTabTemp,cTRBAGRU,.F.) //RecLock(cTRBAGRU,.F.)
					GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"ERRO", "1") //(cTRBAGRU)->ERRO := "1"
					GFEXFB_EMSUNLOCK(lTabTemp,cTRBAGRU) //MsUnLock(cTRBAGRU)
	
					//lError := .T.
					nRet := 0
					AddToLog(	STR0098 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"EMIVIN") + ;
								STR0067 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"TABVIN") + ;
								STR0068 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRNEG") + ;
								STR0069 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"NRROTA") + ;
								STR0092 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDFXTV") +; //"      *** Foi encontrada tabela, mas não há tarifas para a mesma -> Transp. "###"; Tabela "###"; Negoc. "###"; Rota "###"; Faixa "
								STR0093 + GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"CDTPVC") + ;
								STR0094 + DTOC(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"DTVALI")) + ;
								STR0095 + cValToChar(GFEXFB_5CMP(lTabTemp, cTRBSTF, @aTRBSTF1, 2,"QTFAIXA")) + CRLF) //"; Tp.Veic. "###"; Vigência "###"; Qtd.Calculo "
				EndIf
			Else
				nRet := 0 
			EndIf
		EndIf
	Else
		nRet := 0
	EndIf
Return nRet /*SELTABGR*/


Static Function LocEntrg(lRatComp)
	// Armazena a quantidade de entregas compartilhadas do cálculo
	// Para que dois cálculos compartilhem da mesma entrega, Transportador, sequencia, origem, destino, remetente e destinatário devem ser o mesmo.
	Local nCalc
	Local cEmiRed := ""
	Local cEmiOri := ""
	Local cNrCalcs := ""
	Local cNrDocs := ""
	Local cEntrNc := ""
	Local aAreaAGRU := GFEXFB_9GETAREA(lTabTemp, cTRBAGRU, 0)
	Local aAreaGV2 := GV2->(GetArea())
	Local aAreaCCF := GFEXFB_9GETAREA(lTabTemp, cTRBCCF, 9)
	Local aAreaUNC := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6)//(cTRBUNC)->(GetArea())
	Local aAreaTRE := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7)//(cTRBTRE)->(GetArea())
	Local aAreaGRU := GFEXFB_9GETAREA(.F.,, 4)
	Local cNrAgru
	Local cNrCalc
	Local nNrGru
	Local aCopy	:= {}
	Local nX
	Local nSrt
	Local aReg
	Local aChave
	Default lRatComp := .F.
	
	If !lRatComp
		AddToLog(CRLF + "  # Identificando e agrupando locais de entrega..." + CRLF + CRLF)
	Else
		AddToLog(CRLF + "  # Identificando e agrupando locais de entrega e seus componentes de taxas de entrega..." + CRLF + CRLF)
	EndIf
	
	dbSelectarea("GV2")
	GV2->(dbSetOrder(1))
	
	GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1) //dbSelectArea(cTRBCCF) 
	GFEXFB_BORDER(lTabTemp,cTRBCCF,01,9) //(cTRBCCF)->( dbSetOrder(1) )
	
	GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT2)//dbSelectarea(cTRBENT)
	GFEXFB_BORDER(lTabTemp,cTRBENT,02,12)    //(cTRBENT)->(dbSetOrder(2))
	
	GFEXFB_1AREA(lTabTemp,cTRBAGRU, @aAgrFrt)    //dbSelectArea(cTRBAGRU)
	GFEXFB_BORDER(lTabTemp,cTRBAGRU,01,0) //(cTRBAGRU)->(dbSetOrder(01))
	GFEXFB_2TOP(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //dbGoTop()
	
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC2) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,02,6) //(cTRBUNC)->( dbSetOrder(2) )
	
	GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
	
	GFEXFB_1AREA(.F.,, @aTRBGRB3)
	GFEXFB_BORDER(.F.,,03,4)
	
	nCalc := 0
	
	While !GFEXFB_3EOF(lTabTemp, cTRBAGRU, @aAgrFrt, 0) //Eof()
		cNrAgru := GFEXFB_5CMP(lTabTemp, cTRBAGRU, @aAgrFrt, 0,"NRAGRU")
		GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC2, 6,{cNrAgru}) //dbSeek(cNumCalc)
		
		While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC2, 6)  .And. cNrAgru == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRAGRU")
			
			cNrCalc := GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
			GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{cNrCalc})
			
			While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == cNrCalc
				
				cNrGru := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP")
				GFEXFB_CSEEK(.F.,, @aTRBGRB3, 4,{cNrGru})
			
				GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
	
				aAreaTRE  := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7)
				
				cEmiRed := ""
				cEmiOri := ""
				cEntrNc := ""
				While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .AND. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == cNrCalc
					nSeq := VAL(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"SEQ")) // grava a sequencia do trecho corrente
					nSeq++             //acrescenta mais um na sequencia
		
					aAreaTRE2  := GFEXFB_9GETAREA(lTabTemp, cTRBTRE, 7)
					GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE4)
					GFEXFB_BORDER(lTabTemp,cTRBTRE,04,7) //(cTRBTRE)->( dbSetOrder(4) )
					aChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRGRUP"),GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC"),STRZERO(nSeq,2)}
					
					If GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE4, 7,aChave)// verifica se existe um trecho seguinte e então grava o cEmiRed
						GFEXFB_ARESTAREA(lTabTemp,aAreaTRE2,7)// RestArea(aAreaTRE2)
						If nSeq-1 > 1 // Não é o primeiro trecho
							cEmiOri := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
						Else
							cEmiRed := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP") //No trecho de origem
						EndIf
						cEntrNc := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")
					Else //último trecho
						GFEXFB_ARESTAREA(lTabTemp,aAreaTRE2,7)// RestArea(aAreaTRE2)
						
						If nSeq-1 > 1
							cEmiOri := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP")
						EndIf
					EndIf

					GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1)
					GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7)
		
				enddo
				GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7)
				GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7)//RestArea(aAreaTRE)
				
				If Empty(cEmiOri)
					cEmiOri := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDREM")
				EndIf
				
				If Empty(cEmiRed)
					cEmiRed := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"CDDEST")
				EndIf
				
				If Empty(cEntrNc)//Destino do último trecho
					cEntrNc := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")
					If Empty(cEntrNc)
						cEntrNc := GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"DESTIN")//(cTRBTRE)->DESTIN
					EndIf
				EndIf
				
				If !lRatComp
				
					cChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),;
							GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE"),;
							GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),;
							cEntrNc,cEmiOri,cEmiRed}
					
					If !GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT2, 12,cChave)
						If lTabTemp
							RecLock(cTRBENT,.T.)
							(cTRBENT)->CDTRP	:= (cTRBTRE)->CDTRP
							(cTRBENT)->SEQTRE	:= (cTRBUNC)->SEQTRE
							(cTRBENT)->ORIGEM	:= (cTRBTRE)->ORIGEM
							(cTRBENT)->DESTIN	:= cEntrNc
							(cTRBENT)->CDREM	:= cEmiOri
							(cTRBENT)->CDDEST	:= cEmiRed
							(cTRBENT)->QTDCOMP:= 0
							(cTRBENT)->QTDENTR:= 0
							(cTRBENT)->NRLCENT:= STRZERO(++nCalc,6)
							(cTRBENT)->ENTNRC := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTNRC")
							(cTRBENT)->ENTEND := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTEND")
							(cTRBENT)->ENTBAI := GFEXFB_5CMP(.F.,, @aTRBGRB3, 4,"ENTBAI")
							(cTRBENT)->(MsUnLock())
						Else
							aAdd(aTRBENT2,{	STRZERO(++nCalc,6),;                                       //"NRLCENT" 1    
												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),; //"CDTRP"   2   
												GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE"),;//"SEQTRE"  3  
												GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),;//"ORIGEM"  4  
												cEntrNc,;                                              //"DESTIN"  5    
												cEmiOri,;                                              //"CDREM"   6  
												cEmiRed,;                                              //"CDDEST"  7    
												GFEXFB_5CMP(.F.     ,        , @aTRBGRB3, 4,"ENTNRC"),;//"ENTNRC"  8    
												GFEXFB_5CMP(.F.     ,        , @aTRBGRB3, 4,"ENTEND"),;//"ENTEND"  9    
												GFEXFB_5CMP(.F.     ,        , @aTRBGRB3, 4,"ENTBAI"),;//"ENTBAI"  10    
												'',;                                                   //"CDCOMP"  11   
												'',;                                                   //"CDCLFR"  12    
												'',;                                                   //"CDTPOP"  13    
												0,;                                                    //"QTDCOMP" 14    
												0})                                                    //"QTDENTR" 15
							idpENT := Len(aTRBENT2)
							aReg := aTRBENT2[idpENT]
							aTRBENT1 := {}
							aTRBENT3 := {}
							aTRBENT1 := GFEXFB_JCLONE(aTRBENT2)
							aTRBENT3 := GFEXFB_JCLONE(aTRBENT2)
							aSort(aTRBENT2,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7] < y[2] + y[3] + y[4] + y[5] + y[6] + y[7]})
							aSort(aTRBENT1,,,{|x,y| x[1] + x[11] < y[1] + y[11]})
							aSort(aTRBENT3,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[11] + x[12] + x[13] < y[2] + y[3] + y[4] + y[5] + y[6] + y[7] + y[11] + y[12] + y[13]})
							
						EndIf
					ElseIf !lTabTemp
						aReg := aTRBENT2[idpENT]
					EndIf
					If lTabTemp
						If Empty((cTRBUNC)->NRLCENT)
							RecLock(cTRBENT,.F.)
							(cTRBENT)->QTDENTR++
							(cTRBENT)->(MsUnLock())
						EndIf
					ElseIf Empty(GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRLCENT"))
						aReg[15]++
					EndIf
					If lTabTemp
						RecLock(cTRBUNC,.F.)
						(cTRBUNC)->NRLCENT := (cTRBENT)->NRLCENT
						(cTRBUNC)->(MsUnLock())
					Else
						GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRLCENT",aReg[1])
					EndIf
				Else
					GFEXFB_CSEEK(lTabTemp, cTRBCCF, @aTRBCCF1, 9,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")})
					While !GFEXFB_3EOF(lTabTemp, cTRBCCF, @aTRBCCF1, 9) .And. GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"NRCALC")
						GV2->(dbSeek(xFilial("GV2") + GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")))
						If AllTrim(GV2->GV2_ATRCAL) == "7" .And. GV2->GV2_CATVAL == "3" .And. GV2->GV2_IDVLRC == "1" .And. GV2->GV2_IDVLAG == "1"
							cChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),;
										GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE"),;
										GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),;
										cEntrNc,;
										cEmiOri,;
										cEmiRed,;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP"),;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR"),;
										GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP")}
							GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT3)//dbSelectarea(cTRBENT)
							GFEXFB_BORDER(lTabTemp,cTRBENT,03,12)    //(cTRBENT)->(dbSetOrder(3))
							If GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT3, 12,cChave)
								If Empty(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRLCENT"))
									If lTabTemp
										RecLock(cTRBENT,.F.)
										(cTRBENT)->QTDCOMP++
										(cTRBENT)->(MsUnLock())
										RecLock(cTRBCCF,.F.)
										(cTRBCCF)->NRLCENT := (cTRBENT)->NRLCENT
										(cTRBCCF)->(MsUnLock())
									Else
										aTRBENT3[idpENT,14]++
										aTRBCCF1[idpCCF,16] := aTRBENT3[idpENT,1]
									EndIf
								EndIf
							Else
								
								cChave := {GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"CDTRP"),;
										GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC2, 6,"SEQTRE"),;
										GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"ORIGEM"),;
										cEntrNc,;
										cEmiOri,;
										cEmiRed}
								GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT2)//dbSelectarea(cTRBENT)
								GFEXFB_BORDER(lTabTemp,cTRBENT,02,12)    //(cTRBENT)->(dbSetOrder(3))
								GFEXFB_CSEEK(lTabTemp, cTRBENT, @aTRBENT2, 12,cChave)
								If !GFEXFB_3EOF(lTabTemp, cTRBENT, @aTRBENT2, 12) ;
									.And. cChave[1] + cChave[2] + cChave[3] + cChave[4] + cChave[5] + cChave[6] ==; 
									GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"CDTRP")+;
									GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"SEQTRE")+;
									GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"ORIGEM")+;
									cEntrNc+;
									GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"CDREM")+;
									GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"CDDEST")
									If Empty(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT2, 12,"CDCOMP"))
										If Empty( GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRLCENT") )
											If lTabTemp
												RecLock(cTRBENT,.F.)
												(cTRBENT)->QTDCOMP++
												(cTRBENT)->CDCOMP:= (cTRBCCF)->CDCOMP
												(cTRBENT)->CDCLFR:= (cTRBCCF)->CDCLFR
												(cTRBENT)->CDTPOP:= (cTRBCCF)->CDTPOP
												(cTRBENT)->(MsUnLock())
												RecLock(cTRBCCF,.F.)
												(cTRBCCF)->NRLCENT := (cTRBENT)->NRLCENT
												(cTRBCCF)->(MsUnLock())
											Else
												aTRBENT2[idpENT,14]++
												aTRBENT2[idpENT,11] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")
												aTRBENT2[idpENT,12] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR")
												aTRBENT2[idpENT,13] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP")
												GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRLCENT",aTRBENT2[idpENT,1])
												aSort(aTRBENT3,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[11] + x[12] + x[13] < y[2] + y[3] + y[4] + y[5] + y[6] + y[7] + y[11] + y[12] + y[13]})
											EndIf
											
										EndIf
									EndIf
								EndIf
								If Empty(GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRLCENT"))
									If !GFEXFB_3EOF(lTabTemp, cTRBENT, @aTRBENT2, 12)
										If lTabTemp
											aCopy := {}
											For nX := 1 To Len((cTRBENT)->(dbStruct()))
												aAdd(aCopy,(cTRBENT)->(FieldGet(nX)))
											Next nX
											RecLock(cTRBENT,.T.)
											For nX := 1 To Len(aCopy)
												(cTRBENT)->(FieldPut(nX,aCopy[nX]))
											Next nX
											(cTRBENT)->(MsUnLock())
											RecLock(cTRBENT,.F.)
											(cTRBENT)->QTDCOMP := 1
											(cTRBENT)->CDCOMP:= (cTRBCCF)->CDCOMP
											(cTRBENT)->CDCLFR:= (cTRBCCF)->CDCLFR
											(cTRBENT)->CDTPOP:= (cTRBCCF)->CDTPOP
											(cTRBENT)->(MsUnLock())
											RecLock(cTRBCCF,.F.)
											(cTRBCCF)->NRLCENT := (cTRBENT)->NRLCENT
											(cTRBCCF)->(MsUnLock())
										ElseIf idpENT > 0
											aAdd(aTRBENT2,aClone(aTRBENT2[idpENT]))
											idpENT := Len(aTRBENT2)
											aTRBENT2[idpENT,14] := 1
											aTRBENT2[idpENT,11] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCOMP")
											aTRBENT2[idpENT,12] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDCLFR")
											aTRBENT2[idpENT,13] := GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"CDTPOP")
											GFEXFB_5CMP(lTabTemp, cTRBCCF, @aTRBCCF1, 9,"NRLCENT",aTRBENT2[idpENT,1])
											aAdd(aTRBENT1,aTRBENT2[idpENT])
											aAdd(aTRBENT3,aTRBENT2[idpENT])
											aSort(aTRBENT3,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[11] + x[12] + x[13] < y[2] + y[3] + y[4] + y[5] + y[6] + y[7] + y[11] + y[12] + y[13]})
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf
					GFEXFB_1AREA(lTabTemp,cTRBCCF, @aTRBCCF1)
					GFEXFB_8SKIP(lTabTemp, cTRBCCF, 9)
					EndDo
				EndIf
				GFEXFB_1AREA(lTabTemp, cTRBTRE, @aTRBTRE1, 7)
				GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7)
			EndDo
			GFEXFB_1AREA(lTabTemp, cTRBUNC, @aTRBUNC2, 6)
			GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6)
		EndDo
		GFEXFB_1AREA(lTabTemp, cTRBAGRU, @aAgrFrt, 0)
		GFEXFB_8SKIP(lTabTemp, cTRBAGRU, 0)
	EndDo
	aSort(aTRBENT2,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7]  < y[2] + y[3] + y[4] + y[5] + y[6] + y[7]})
	aSort(aTRBENT1,,,{|x,y| x[1] + x[11] < y[1] + y[11]})
	aSort(aTRBENT3,,,{|x,y| x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[11] + x[12] + x[13] < y[2] + y[3] + y[4] + y[5] + y[6] + y[7] + y[11] + y[12] + y[13]})
	aTRBCCF2 := aClone(aTRBCCF1)
	aTRBCCF3 := aClone(aTRBCCF1)
	aSort(aTRBCCF1  ,,,{|x,y| x[01]+x[02]+x[03]+x[05]      < y[01]+y[02]+y[03]+y[05]})
	aSort(aTRBCCF2  ,,,{|x,y| x[01]+x[05]                  < y[01]+y[05]})
	aSort(aTRBCCF3  ,,,{|x,y| x[01]+x[02]+x[03]+x[04]      < y[01]+y[02]+y[03]+y[04]})
	aTRBUNC1 := aClone(aTRBUNC2)
	aTRBUNC3 := aClone(aTRBUNC2)
	aTRBUNC4 := aClone(aTRBUNC2)
	aSort(aTRBUNC1  ,,,{|x,y| x[01]             < y[01]})
	aSort(aTRBUNC2  ,,,{|x,y| x[19]+x[01]       < y[19]+y[01]})
	aSort(aTRBUNC3  ,,,{|x,y| x[19]+x[21]+x[01] < y[19]+y[21]+y[01]})
	aSort(aTRBUNC4  ,,,{|x,y| x[26]             < y[26]})
	If !lRatComp .And. lSaveLog
		
		GFEXFB_1AREA(lTabTemp,cTRBTRE, @aTRBTRE1) //dbSelectArea(cTRBTRE)
		GFEXFB_BORDER(lTabTemp,cTRBTRE,01,7) //(cTRBTRE)->( dbSetOrder(1) )
		
		GFEXFB_1AREA(lTabTemp,cTRBENT, @aTRBENT1)//dbSelectarea(cTRBENT)
		GFEXFB_BORDER(lTabTemp,cTRBENT,01,12)    //(cTRBENT)->(dbSetOrder(2))
		
		GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC4) //dbSelectArea(cTRBUNC)
		GFEXFB_BORDER(lTabTemp,cTRBUNC,04,6) //(cTRBUNC)->( dbSetOrder(2) )
		
		GFEXFB_2TOP(lTabTemp, cTRBENT, @aTRBENT1, 12) //dbGoTop()
		While !GFEXFB_3EOF(lTabTemp, cTRBENT, @aTRBENT1, 12)
			
			AddToLog("##### Local de entrega: " + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"NRLCENT") + CRLF)
			AddToLog("    # Emitente de origem  - ")
			If GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"SEQTRE") == "01"
				AddToLog("Remente: ")
			Else
				AddToLog("Transportador: ")
			EndIf
			
			AddToLog( AllTrim(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDREM")) + " - " + AllTrim(Posicione("GU3",1,xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDREM"),"GU3_NMEMIT")) + CRLF)
			
			AddToLog("    # Emitente de destino - ")
			
			If GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDTRP") == GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDDEST")
				AddToLog("Transportador: ")
			Else
				AddToLog("Destinatário: ")
			EndIf
			
			AddToLog( AllTrim(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDDEST")) + " - " + AllTrim(Posicione("GU3",1,xFilial("GU3") + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDDEST"),"GU3_NMEMIT")) + CRLF)
			
			AddToLog("    # Cidade origem: " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ORIGEM")) + " - " + AllTrim(Posicione("GU7",1,xFilial("GU7") + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ORIGEM")	,"GU7_NMCID")) + CRLF)
			
			If GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDTRP") != GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"CDDEST") //último trecho
				If Empty(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTNRC")+GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTBAI")+GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTEND"))
					AddToLog("    # Cidade destino: " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN")) + " - " + AllTrim(Posicione("GU7",1,xFilial("GU7") + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN"),"GU7_NMCID")) + CRLF)
				Else
					AddToLog("    # Endereço destino: " + CRLF)
					AddToLog("        Cidade  : " + AllTrim(If (Empty(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTNRC")),GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN"),GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTNRC"))) + " - " + AllTrim(Posicione("GU7",1,xFilial("GU7") + If (Empty(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTNRC")),GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN"),GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTNRC")),"GU7_NMCID")) + CRLF)
					AddToLog("        Endereço: " + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTEND") + CRLF)
					AddToLog("        Bairro  : " + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"ENTBAI") + CRLF)
				EndIf
			Else
				AddToLog("    # Cidade destino: " + AllTrim(GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN")) + " - " + AllTrim(Posicione("GU7",1,xFilial("GU7") + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"DESTIN"),"GU7_NMCID")) + CRLF)
			EndIf
			GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC4, 6,{GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"NRLCENT")})
			cNrCalcs := ""
			cNrDocs := ""
			While !GFEXFB_3EOF(lTabTemp, cTRBUNC, @aTRBUNC4, 6) .And. GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC4, 6,"NRLCENT") == GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"NRLCENT")
				
				GFEXFB_CSEEK(lTabTemp, cTRBTRE, @aTRBTRE1, 7,{GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC4, 6,"NRCALC")})
				If !Empty(cNrCalcs)
					cNrCalcs += ","
				EndIf
				cNrCalcs += GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC4, 6,"NRCALC")
				While !GFEXFB_3EOF(lTabTemp, cTRBTRE, @aTRBTRE1, 7) .And. GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRCALC") == GFEXFB_5CMP(lTabTemp, cTRBUNC, @aTRBUNC4, 6,"NRCALC")
					If !Empty(cNrDocs)
						cNrDocs += ","
					EndIf
					cNrDocs += AllTrim(GFEXFB_5CMP(lTabTemp, cTRBTRE, @aTRBTRE1, 7,"NRDC"))
					GFEXFB_1AREA(lTabTemp, cTRBTRE, @aTRBTRE1, 7)
					GFEXFB_8SKIP(lTabTemp, cTRBTRE, 7)
				EndDo
			
				GFEXFB_1AREA(lTabTemp, cTRBUNC, @aTRBUNC4, 6)
				GFEXFB_8SKIP(lTabTemp, cTRBUNC, 6)
			EndDo
			
			AddToLog("    # Unidades: " + cNrCalcs + CRLF)
			AddToLog("    # Documentos: " + cNrDocs + CRLF)
			AddToLog("    # Trecho: " + GFEXFB_5CMP(lTabTemp, cTRBENT, @aTRBENT1, 12,"SEQTRE") + CRLF + CRLF)
			GFEXFB_1AREA(lTabTemp, cTRBENT, @aTRBENT1, 12)
			GFEXFB_8SKIP(lTabTemp, cTRBENT, 12)
		EndDo
	EndIf

	GFEXFB_ARESTAREA(lTabTemp,aAreaAGRU,0)
	RestArea(aAreaGV2)
	GFEXFB_ARESTAREA(lTabTemp,aAreaCCF,9)
	GFEXFB_ARESTAREA(lTabTemp,aAreaUNC,6)
	GFEXFB_ARESTAREA(lTabTemp,aAreaTRE,7)
	GFEXFB_ARESTAREA(.F.,aAreaGRU,4)
	
Return

Static Function GetTpentr(cTpLocEntr,cIDVLAG) // Quando o tipo do componente for taxa,entrega,valor por romaneio e valor por entrega, a quantidade sempre será 1 na função GFEQtdeEntr 
Local cTpEntr := ''
	If !Empty( cTpLocEntr )
		If GV2->GV2_CATVAL == '3'; 
			.And. AllTrim(GV2->GV2_ATRCAL) == '7';
			.And. GV2->GV2_IDVLRC == '1';
			.And. cIDVLAG         == '1'
			cTpEntr := '2'
		Else
			cTpEntr := '1'
		EndIf
	EndIf
Return cTpEntr

Static Function GetLocEntr(cNrCalc)

Local aAreaUNC := GFEXFB_9GETAREA(lTabTemp, cTRBUNC, 6)
Local cLocEntr := ""
	GFEXFB_1AREA(lTabTemp,cTRBUNC, @aTRBUNC1) //dbSelectArea(cTRBUNC)
	GFEXFB_BORDER(lTabTemp,cTRBUNC,1,6) //(cTRBUNC)->( dbSetOrder(2) )
	If GFEXFB_CSEEK(lTabTemp, cTRBUNC, @aTRBUNC1, 6,{cNrCalc})
		cLocEntr := GFEXFB_5CMP(lTabTemp, cTrbUNC, @aTRBUNC1, 6,"NRLCENT")
	EndIf
	
GFEXFB_ARESTAREA(lTabTemp, aAreaUNC, 6)
Return cLocEntr