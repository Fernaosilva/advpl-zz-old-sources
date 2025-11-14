#Include 'Protheus.ch'
#include 'Fileio.ch'

#Define F_BLOCK 		512
#DEFINE PDTE_VALID		"1" // Pendente Validação
#DEFINE VALIDO			"2" // Valido
#DEFINE INVALIDO		"3" // Inválido
#DEFINE APTRANS			"Microsiga Protheus"
#DEFINE HASHDIOPS		"hashdiops.tmp"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCNXMLDIO

Gera o arquivo XML para o DIOPS 

@param cTipo		Tipo da obrigação

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLXMLDIOPS(cTipo)
	Local cTexto		:= ""
	Local cDirDIOPS    	:= ""
	Local lXmlCad		:= ImprimeCadastral()
	Local lOk			:= .T.
	Private nArqHash	:= 0
	Default cTipo := ""
		
	Private cArqLog := "PLSDIOPS_" + Dtos(dDataBase) + "_" + Replace(Time(),":","") + ".LOG" // Nome do arquivo de log da execucao
	If cTipo="3" //DIOPS
		If Pergunte("PDIOPSXML",.T.)
		
			//Valido se os XSDs estão na pasta do DIOPS
			if !existDir("\diops")
				nRet := makeDir( "\diops" )
				if nRet != 0
					lOk := .F.
					cTexto := "Não foi possível criar o diretório " + GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97()) + "\diops" + " "
					cTexto += Replicate("-",30) + Chr(13)
					cTexto += Replicate("-",30) + Chr(13)
				endIf
			endif
			
			
			if lOk
				
				cDirDIOPS := "\diops"
			
				cArq := ""
				aArqSch := directory(cDirDIOPS + "\diops" + B3D->B3D_ANO + ".xsd")
				If Len(aArqSch) == 0
					cArq := "diops" + B3D->B3D_ANO + ".xsd"
				EndIf
				
				If !Empty(cArq)
					cTexto += "O arquivo "+ cDirDIOPS +"\" + cArq + " não foi encontrado no servidor." + Chr(13)
					cTexto += Replicate("-",30) + Chr(13)
					cTexto += Replicate("-",30) + Chr(13)
					LogGerArq(cTexto)
				Else
					//Organiza o XML para envio.
					Processa( {||MontaXml(lXmlCad) } , "Processando" , "Aguarde geração do XML DIOPS" , .F. )
				EndIf
			Else
				LogGerArq(cTexto)
			EndIf
		EndIf
	Else

		Alert("Operação não disponível para este tipo de obrigação.")

	EndIf

Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaXml

Monta as mensagens do DIOPS XML

@param cSequen		Sequencial do arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MontaXml(lXmlCad)

	Local cMsg		:= "" // Mensagem a ser apresentada no log e ao termino do processamento
	Local nRegua	:= 0 // tamanho da regua
	Local lCriaLog  := .F. // Gerar aquivo log
	Private cDir    := "" // Diretorio
	Default lXmlCad	:= .F.

	cDir     	:= AllTrim(mv_par01)
	lCriaLog 	:= If(mv_par02 == 1,.T.,.F.)
				
	If lCriaLog // Cabecalho do log
		cMsg := "Geração do arquivo do DIOPS - Início: " + Dtos(dDatabase) + " " + Time() + CRLF
		cMsg += "Parâmetros informados para processamento: " + CRLF
		
		cMsg += "Diretório: " + cDir + CRLF
		cMsg += "Gera arquivo log: " + If(lCrialog,"Sim","Não") + CRLF
		PlsLogFil(cMsg,cArqLog)
	EndIf
		
	If CriaArqTmp()
		
		nRegua := 4 //Nº de incproc que tem no fonte
		ProcRegua(nRegua)
				
		IncProc("Gerando cabeçalho...")
		PrintCab()
			
		IncProc("Gerando dados do corpo do arquivo...")
		PrintBody()
			
		IncProc("Gerando fim do arquivo...")
		PrintFooter()
			
		IncProc("Gravando arquivo a ser enviado ...")
		EscreveArq()
			
		MsgAlert("Geração do XML Financeiro concluída","Informativo")

	Else
		MsgAlert("Não foi possível criar o arquivo temporário. XML não gerado","Erro")
	EndIf
			
	If lXmlCad
	
		If CriaArqTmp()
		
			nRegua := 4 //Nº de incproc que tem no fonte
			ProcRegua(nRegua)
				
			IncProc("Gerando cabeçalho cadastral...")
			PrintCab(lXmlCad)
			
			IncProc("Gerando dados do arquivo cadastral...")
			lContinua := Modalidade(.T.)//Abre modalidade
			
			If lContinua
			
				IncProc("Gerando enquadramento da operadora ...")
				Enquadramento()
			
				IncProc("Gerando dados básico ...")
				DadosBasicos()
				
				IncProc("Gerando dados dos representantes ...")
				Representantes(.F.)

				IncProc("Gerando dados dos representantes RN 117 ...")
				Representantes(.T.)
				
				IncProc("Gerando dados dos acionistas / quotistas ...")
				Acionistas()
				
				IncProc("Gerando dados das controladas / coligadas ...")
				controlColigadas()

				IncProc("Gerando dados das dependencias ...")
				Dependencias()
				
				Modalidade(.F.)//Fecha modalidade
			
				IncProc("Gravando arquivo cadastral a ser enviado ...")
				EscreveArq(lXmlCad)
			
				MsgAlert("Geração do XML Cadastral concluída","Informativo")

			EndIf

		EndIf

	EndIf
	
Return .T.

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CriaArqTmp
Monta o cabeçalho do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function CriaArqTmp()

	Local cXmlTempFile	:= Alltrim(cDir)+"diopsbuffer.xml"
	Local nArqTmp := FCreate(cXmlTempFile,0,,.F.) // criacao do arquivo

	FClose(nArqTmp)
Return nArqTmp > 0
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintCab
Monta o cabeçalho do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function PrintCab(lXmlCad)
	Default lXmlCad	:= .F.

	nArqHash := FCreate(HASHDIOPS,0,,.F.)
	cCabXml := '<?xml version="1.0" encoding="ISO-8859-1"?> ' + CRLF

	If lXmlCad

		cCabXml += '<mensagemDiops xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns="http://www.ans.gov.br/padroes/diops/schemas" xsi:schemaLocation="http://www.ans.gov.br/padroes/diops/schemas diopsComplexTypes.xsd">' + CRLF
		cCabXml += '<diopsCadastral>' + CRLF
		InsInXMLTemp(cCabXml)
		InsInXMLTemp(MontaTag(2,'identificador','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(4,'registroANS',B3D->B3D_CODOPE,.T.,.T.,.F.,.F.) )
		InsInXMLTemp(MontaTag(4,'razaoSocial',AllTrim(B8M->B8M_RAZSOC),.T.,.T.,.F.,.F.) )
		InsInXMLTemp(MontaTag(4,'CNPJ',B8M->B8M_CNPJOP,.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(4,'periodo','2017-01-01',.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(4,'transacao','ENVIO_DIOPS_CADASTRAL',.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(4,'hashPwd',AllTrim(Lower(MD5(AllTrim(DIOPSGetPwd()),2))),.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(4,'apTrans',APTRANS,.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(2,'identificador','',.F.,.T.,.T.) )

	Else

		cCabXml += '<diops xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns="http://www.ans.gov.br/ws/diops/financeiro/schema/v' + B3D->B3D_ANO + '" xsi:schemaLocation="http://www.ans.gov.br/ws/diops/financeiro/schema/v' + B3D->B3D_ANO + '/Diops' + B3D->B3D_ANO + '.xsd"> ' + CRLF
		InsInXMLTemp(cCabXml)
		InsInXMLTemp(MontaTag(2,'identificacao','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(4,'registro',B3D->B3D_CODOPE,.T.,.T.,.F.,.F.) )
		InsInXMLTemp(MontaTag(4,'cnpj','85340271000149'/*cCNPJ*/,.T.,.T.,.F.) )
		InsInXMLTemp(MontaTag(4,'ano',B3D->B3D_ANO,.T.,.T.,.F.,.F.) )
		InsInXMLTemp(MontaTag(4,'trimestre',AllTrim(str(val(B3D->B3D_CODIGO))),.T.,.T.,.F.,.F.) )
		InsInXMLTemp(MontaTag(2,'identificacao','',.F.,.T.,.T.) )

	EndIf
		
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintBody
Monta o corpo do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function PrintBody()// Gravacao do arquivo SBX
	Local cTipoOpe := RetTipOpe(B3D->B3D_CODOPE) //Recupero o tipo de operadora: 1=padrao;2=cooperativa;3=administradora;

	InsInXMLTemp(MontaTag(2,'financeiro xsi:type="'+cTipoOpe+'"','',.T.,.F.,.T.) )
	//Quadros em comum entre todas as modalidades
	Balancete() //Balancete
	AtivGarant() //Ativos Garantidores
	FluxoCaixa() //Fluxo de Caixa
	IdadeSaldo() //Idade de Saldo
	LucrosPreju() //Lucros e Prejuízos

	If cTipoOpe $ "cooperativa;padrao"
		SldProvEvn() //Saldo da Provisão de Eventos Sinistros a Liquidar
		InterEvent() //Intercambio Eventual
		CoberAssis() //Cobertura Assistencial
		If cTipoOpe $ "cooperativa"
			ConCorCoop() //Conta-Corrente Cooperado
			ContaTribu() //Conta Tributo Passivo
		EndIf
		MvtEvntInd() //Movimentação de Eventos Indenizáveis
		MvtAgrCont() //Movimentação de Agrupamento de Contratos
		If B3D->B3D_ANO >= '2018'
			MvtEvtCor()	// Eventos em Corresponsabilidade (2018)
    	 	MvtFunCom()	// Quadro de Programas-Fundos Comuns de Despesas Assistenciais (2018)
		EndIf
	EndIf

	If cTipoOpe $ "administradora"
		ContraEstip() //Contratos Estipulados
		SegMontCont() //Segregação do Montante de Contraprestações a Repassar
	EndIf

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Balancete
Monta a tag do Balancete

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function Balancete()

	InsInXMLTemp(MontaTag(2,'balancete','',.T.,.F.,.T.) )
	TagContas("1","ativo")
	TagContas("2","passivo")
	TagContas("3","receita")
	TagContas("4","despesa")
	TagContas("7","conta")
	InsInXMLTemp(MontaTag(2,'balancete','',.F.,.T.,.T.) )

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagContas
Recupera os valores das contas e coloca os registros nas tags

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagContas(cConta,cTag)
	
	If TemConta(cConta)
		
		Do While !TRBCON->(Eof())
			
			InsInXMLTemp(MontaTag(4,cTag,'',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'conta',AllTrim(TRBCON->B8A_CONTA),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'saldoInicial',AllTrim(Str(TRBCON->B8A_SALANT)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'debitos',AllTrim(Str(TRBCON->B8A_DEBITO)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'creditos',AllTrim(Str(TRBCON->B8A_CREDIT)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'saldoFinal',AllTrim(Str(TRBCON->B8A_SALFIN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,cTag,'',.F.,.T.,.T.) )
			
			TRBCON->(DbSkip())
		
		EndDo
	EndIf
	TRBCON->(DbCloseArea())
	
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemConta
Recupera os valores das contas e coloca 

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemConta(cConta)
	Local cSql := ""
	Local lRet := .T.
	//B8A_FILIAL+B8A_CODOPE+B8A_CODOBR+B8A_ANOCMP+B8A_CDCOMP+B8A_CONTA
	cSql := " SELECT B8A_CONTA,B8A_SALANT,B8A_DEBITO,B8A_CREDIT,B8A_SALFIN FROM " + RetSqlName("B8A")
	cSql += " WHERE B8A_FILIAL = '" + xFilial("B8A") + "' "
	cSql += " AND B8A_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8A_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8A_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8A_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8A_CONTA like '" + cConta + "%' "
	cSql += " AND B8A_STATUS = '" + VALIDO + "' "
	cSql += " AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	lRet := !TRBCON->(Eof())

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtivGarant
Monta a tag do AtivGarant

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function AtivGarant()
	InsInXMLTemp(MontaTag(2,'ativoGarantidor','',.T.,.F.,.T.) )
	TagAtivoImob()
	TagAtvCustodia()
	TagAtvOutros()
	InsInXMLTemp(MontaTag(2,'ativoGarantidor','',.F.,.T.,.T.) )

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagAtivoImob
Monta a tag do TagAtivoImob

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagAtivoImob()
	
	If TemImob()
		
		Do While !TRBIMO->(Eof())
			
			InsInXMLTemp(MontaTag(4,'ativoImobiliario','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'rgi',AllTrim(TRBIMO->B8C_CODRGI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'redePropria',IIf(TRBIMO->B8C_REDPRO=="1",'true','false'),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'assistencial',IIf(TRBIMO->B8C_ASSIST=="1",'true','false'),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorContabil',AllTrim(Str(TRBIMO->B8C_VLRCON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'ativoImobiliario','',.F.,.T.,.T.) )
			
			TRBIMO->(DbSkip())
		
		EndDo
	EndIf
	TRBIMO->(DbCloseArea())
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemConta
Recupera os valores das contas e coloca 

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemImob()
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8C_CODOPE,B8C_CODRGI,B8C_REDPRO,B8C_ASSIST,B8C_VLRCON, "
	cSql += " B8C_VIGINI,B8C_VIGFIN "
	cSql += " FROM " + RetSqlName("B8C")
	cSql += " WHERE B8C_FILIAL = '" + xFilial("B8C") + "' "
	cSql += " AND B8C_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8C_VIGINI <= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"2") + "' "
	cSql += " AND (B8C_VIGFIN = '' OR B8C_VIGFIN >= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"1") + "') "
	cSql += " AND B8C_STATUS = '" + VALIDO + "' "
	cSql += " AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBIMO",.F.,.T.)

	lRet := !TRBIMO->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagAtivoImob
Monta a tag do TagAtivoImob

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagAtvCustodia()
	
	If TemCustodia()
		
		Do While !TRBCST->(Eof())
			
			InsInXMLTemp(MontaTag(4,'ativoInvestimento xsi:type="ativoInvestimentoCustodia"','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'codigo',AllTrim(TRBCST->B8D_CODATI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataEmissao',AllTrim(AjustaData(TRBCST->B8D_DATEMI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataVencimento',AllTrim(AjustaData(TRBCST->B8D_DATVEN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'quantidade',AllTrim(Str(TRBCST->B8D_QUANTI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'precoUnitario',AllTrim(Str(TRBCST->B8D_VLRUNI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorContabil',AllTrim(Str(TRBCST->B8D_VLRCON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'emissor',AllTrim(TRBCST->B8D_NOMEMI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'custodia',AllTrim(X3COMBO("B8D_TPCUST",TRBCST->B8D_TPCUST)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'tipo',AllTrim(TRBCST->B8D_TIPBEM),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'ativoInvestimento','',.F.,.T.,.T.) )
			
			TRBCST->(DbSkip())
		
		EndDo
	EndIf
	TRBCST->(DbCloseArea())
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaData
Ajusta a data para o formato do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function AjustaData(cData)
Return cData := Substr(cData,1,4) + "-" + Substr(cData,5,2) + "-" + Substr(cData,7,2)
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemCustodia
Recupera os valores dos ativos de custódia

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemCustodia()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8D_CODOPE,B8D_CODATI,B8D_DATEMI,B8D_DATVEN,B8D_QUANTI, "
	cSql += " B8D_VLRUNI,B8D_VLRCON,B8D_NOMEMI,B8D_TPCUST,B8D_TIPBEM "
	cSql += " FROM " + RetSqlName("B8D")
	cSql += " WHERE B8D_FILIAL = '" + xFilial("B8D") + "' "
	cSql += " AND B8D_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8D_TPCUST <> '3' "
	cSql += " AND B8D_VIGINI <= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"2") + "' "
	cSql += " AND (B8D_VIGFIN = '' OR B8D_VIGFIN >= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"1") + "') "
	cSql += " AND B8D_STATUS = '" + VALIDO + "' "
	cSql += " AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCST",.F.,.T.)

	lRet := !TRBCST->(Eof())

Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagAtivoImob
Monta a tag do TagAtvOutros

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagAtvOutros()
	
	If TemCustOutros()
		
		Do While !TRBCOU->(Eof())
			
			InsInXMLTemp(MontaTag(4,'ativoInvestimento xsi:type="ativoInvestimentoOutros"','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'codigo',AllTrim(TRBCOU->B8D_CODATI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataEmissao',AllTrim(AjustaData(TRBCOU->B8D_DATEMI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataVencimento',AllTrim(AjustaData(TRBCOU->B8D_DATVEN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'quantidade',AllTrim(Str(TRBCOU->B8D_QUANTI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'precoUnitario',AllTrim(Str(TRBCOU->B8D_VLRUNI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorContabil',AllTrim(Str(TRBCOU->B8D_VLRCON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'emissor',AllTrim(TRBCOU->B8D_NOMEMI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'custodia',AllTrim(X3COMBO("B8D_TPCUST",TRBCOU->B8D_TPCUST)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'tipo',AllTrim(TRBCOU->B8D_OUTBEM),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'ativoInvestimento','',.F.,.T.,.T.) )
			
			TRBCOU->(DbSkip())
		
		EndDo
	EndIf

	TRBCOU->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemCustOutros
Recupera os valores dos ativos de custódia do tipo outros

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemCustOutros()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8D_CODOPE,B8D_CODATI,B8D_DATEMI,B8D_DATVEN,B8D_QUANTI, "
	cSql += " B8D_VLRUNI,B8D_VLRCON,B8D_NOMEMI,B8D_TPCUST,B8D_OUTBEM "
	cSql += " FROM " + RetSqlName("B8D")
	cSql += " WHERE B8D_FILIAL = '" + xFilial("B8D") + "' "
	cSql += " AND B8D_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8D_TPCUST = '3' "
	cSql += " AND B8D_VIGINI <= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"2") + "' "
	cSql += " AND (B8D_VIGFIN = '' OR B8D_VIGFIN >= '" + DataTrimestre(B3D->B3D_ANO, val(B3D->B3D_CODIGO),"1") + "') "
	cSql += " AND B8D_STATUS = '" + VALIDO + "' "
	cSql += " AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOU",.F.,.T.)

	lRet := !TRBCOU->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FluxoCaixa
Monta a tag do FluxoCaixa

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function FluxoCaixa()
	If TemFlxCaixa()
		
		InsInXMLTemp(MontaTag(2,'fluxoCaixa','',.T.,.F.,.T.) )
		
		Do While !TRBFLX->(Eof())
			
			InsInXMLTemp(MontaTag(4,'lancamento','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'conta',AllTrim(TRBFLX->B8H_CODIGO),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valor',AllTrim(Str(TRBFLX->B8H_VLRCON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'lancamento','',.F.,.T.,.T.) )
			TRBFLX->(DbSkip())
		
		EndDo
		InsInXMLTemp(MontaTag(2,'fluxoCaixa','',.F.,.T.,.T.) )

	EndIf
	TRBFLX->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IdadeSaldo
Monta a tag do IdadeSaldo

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function IdadeSaldo()

	InsInXMLTemp(MontaTag(2,'idadeSaldo','',.T.,.F.,.T.) )

	TemPassivos()
	TemAtivos()

	InsInXMLTemp(MontaTag(2,'idadeSaldo','',.F.,.T.,.T.) )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LucrosPreju
Monta a tag do <lucrosPrejuizos>

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function LucrosPreju()
	
	InsInXMLTemp(MontaTag(2,'lucrosPrejuizos','',.T.,.F.,.T.) )
	TagLcrPMvt()
	InsInXMLTemp(MontaTag(2,'lucrosPrejuizos','',.F.,.T.,.T.) )
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagLcrPMvt
Monta a tag do <movimentacao>

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagLcrPMvt()
	
	If TemLcrPreju()
		
		Do While !TRBLCR->(Eof())
			
			InsInXMLTemp(MontaTag(4,'movimentacao','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'conta',AllTrim(TRBLCR->B8E_CONTA),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valor',AllTrim(Str(TRBLCR->B8E_VLRCON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'movimentacao','',.F.,.T.,.T.) )
			TRBLCR->(DbSkip())
		
		EndDo

	EndIf
	TRBLCR->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemLcrPreju
Recupera os valores de lucros e prejuízos

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemLcrPreju()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8E_CONTA,B8E_VLRCON "
	cSql += " FROM " + RetSqlName("B8E")
	cSql += " WHERE B8E_FILIAL = '" + xFilial("B8E") + "' "
	cSql += " AND B8E_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8E_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8E_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8E_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBLCR",.F.,.T.)

	lRet := !TRBLCR->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SldProvEvn
Monta a tag do SldProvEvn

@author Roger C
@since 12/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function SldProvEvn()
	Local cTipo		:= ''
	Local cTipCob	:= ''
	Local lGdePorte	:= .F.
	Local nMaxBen	:= IIf(B3D->B3D_ANO<'2018',100000,20000)

	If TemIntPESL()
	
		lGdePorte	:= ( TRBPES->B8J_QTDE > nMaxBen )
		InsInXMLTemp(MontaTag(2,'saldoProvEventosSinistrosLiq grandePorte="'+IIf(lGdePorte,'true','false')+'"','',.T.,.F.,.T.) )

		Do While !TRBPES->(Eof())

			InsInXMLTemp(MontaTag(6,'eventosSinistrosAte',AllTrim(Str(TRBPES->B8J_EVULTI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'eventosSinistrosPos',AllTrim(Str(TRBPES->B8J_EVMAIS)),.T.,.T.,.T.) )

			// Normativa RN 430 insere campos a partir da competencia 2018
			If B3D->B3D_ANO >= '2018'
				InsInXMLTemp(MontaTag(6,'eventosSinistrosCorrespAte',AllTrim(Str(TRBPES->B8J_CAULTI)),.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'eventosSinistrosCorrespPos',AllTrim(Str(TRBPES->B8J_CAMAIS)),.T.,.T.,.T.) )
			EndIf
			
			TRBPES->(DbSkip())
		EndDo

		InsInXMLTemp(MontaTag(2,'saldoProvEventosSinistrosLiq','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'saldoProvEventosSinistrosLiq','',.T.,.T.,.T.) )

	EndIf
	TRBPES->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CoberAssis
Monta a tag do CoberAssis

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function CoberAssis()
	Local nVez		:= 0
	Local nValor	:= 0
	Local cPlano	:= ''
	Local nQtdOrig	:= IIf( B3D->B3D_ANO>='2018', 6, 5 )
	If TemCobAssis()

		InsInXMLTemp(MontaTag(2,'coberturaAssistencial','',.T.,.F.,.T.) )

		Do While !TRBCOA->(Eof())
		
			cPlano := AllTrim(TRBCOA->B8I_PLANO)

			// Processa seis campos de cada registro - NAO MUDAR NUMERACAO, É USADA DESSA FORMA NO XML			
			For nVez := 0 to nQtdOrig
				
				Do Case
				Case nVez == 0	// Consulta
					nValor	:= TRBCOA->B8I_CONSUL
				Case nVez == 1	// Exames
					nValor	:= TRBCOA->B8I_EXAMES
				Case nVez == 2	// Terapias
					nValor	:= TRBCOA->B8I_TERAPI
				Case nVez == 3	// Internações
					nValor	:= TRBCOA->B8I_INTERN
				Case nVez == 4	// Outros Atendimentos
					nValor	:= TRBCOA->B8I_OUTROS
				Case nVez == 5	// Demais Despesas
					nValor	:= TRBCOA->B8I_DEMAIS
				EndCase
				
				// Se valor negativo ou nulo, pula campo
				If nValor <= 0
					Loop
				EndIf
				
				InsInXMLTemp(MontaTag(4,'lancCoberturaAssistencial','',.T.,.F.,.T.) )
			
				InsInXMLTemp(MontaTag(6,'plano',cPlano,.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'procedimento',AllTrim(Str(nVez)),.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'origem',AllTrim(TRBCOA->B8I_ORIGEM),.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'valor',AllTrim(Str(nValor)),.T.,.T.,.T.) )
		
				InsInXMLTemp(MontaTag(4,'lancCoberturaAssistencial','',.F.,.T.,.T.) )

			Next
	
			TRBCOA->(DbSkip())
		
		EndDo

		InsInXMLTemp(MontaTag(2,'coberturaAssistencial','',.F.,.T.,.T.) )

// ANS não aceita se não tiver o tag 'coberturaAssistencial'
	EndIf

	TRBCOA->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InterEvent
Monta a tag do InterEvent

@author Roger C
@since 01/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function InterEvent()
	Local cTipo		:= ''
	Local cTipCob	:= ''

	If TemIntEven()

		InsInXMLTemp(MontaTag(2,'intercambioEventual','',.T.,.F.,.T.) )

		Do While !TRBINT->(Eof())
		
			nSaldo := TRBINT->B8U_SALDO
		// Se valor negativo ou nulo, pula Registro
			If nSaldo <= 0
				TRBINT->(dbSkip())
				Loop
			EndIf

			cTipo := IIf(TRBINT->B8U_TIPO=='1', 'aReceber', IIf(TRBINT->B8U_TIPO=='2', 'aPagar', 'aFaturar' ) )
			
			InsInXMLTemp(MontaTag(4, cTipo,'',.T.,.F.,.T.) )
	
			InsInXMLTemp(MontaTag(6,'saldo',AllTrim(Str(nSaldo)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'assistencia',IIf(TRBINT->B8U_TIPCOB=='1','H','O'),.T.,.T.,.T.) )
			
			If cTipo <> 'aFaturar'
				InsInXMLTemp(MontaTag(6,'operadora',TRBINT->B8U_OPEINT,.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'dataVencimento',AjustaData(DTOS(TRBINT->B8U_VENCTO)),.T.,.T.,.T.) )
			EndIf
		
			InsInXMLTemp(MontaTag(4, cTipo,'',.F.,.T.,.T.) )

			TRBINT->(DbSkip())
		
		EndDo

		InsInXMLTemp(MontaTag(2,'intercambioEventual','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'intercambioEventual','',.T.,.T.,.T.) )

	EndIf
	TRBINT->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MvtAgrCont
Monta a tag do Movimento de Agrupamento de Contratos

@author Roger C
@since 11/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MvtAgrCont()
	Local aRet	:= {0,0,0,0,0,0,0,0}

	If TemMovAgCn()

		Do While !TRBAGC->(Eof())
	
			If TRBAGC->B8K_TIPO == '1'			// Agregados
				aRet[1]	:= TRBAGC->B8K_PLACE 	// Contraprestacao Emitida - Plano Coletivo por Adesão
				aRet[2]	:= TRBAGC->B8K_PLAEV	// Eventos a Liquidar - Plano Coletivo por Adesão
				aRet[3]	:= TRBAGC->B8K_PCECE	// Contraprestação Emitida - Plano Coletivo Empresarial
				aRet[4]	:= TRBAGC->B8K_PCEEV	// Eventos a Liquidar - Plano Coletivo Empresarial
			
			Else								// Demais Contratos
				aRet[5]	:= TRBAGC->B8K_PLACE	// Contraprestacao Emitida - Plano Coletivo por Adesão
				aRet[6]	:= TRBAGC->B8K_PLAEV	// Eventos a Liquidar - Plano Coletivo por Adesão
				aRet[7]	:= TRBAGC->B8K_PCECE	// Contraprestação Emitida - Plano Coletivo Empresarial
				aRet[8]	:= TRBAGC->B8K_PCEEV	// Eventos a Liquidar - Plano Coletivo Empresarial
			EndIf
			
			TRBAGC->(dbSkip())
		
		EndDo

		InsInXMLTemp(MontaTag(2,'agrupamentoContratos','',.T.,.F.,.T.) )
	
		// Coletivo por Adesão - Agregados
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'plano','PLA',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','80',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'contraEmitida',AllTrim(Str(aRet[1])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'eventosConhecidos',AllTrim(Str(aRet[2])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.F.,.T.,.T.) )
	
		// Coletivo por Adesão - Demais Contratos
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'plano','PLA',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','81',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'contraEmitida',AllTrim(Str(aRet[5])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'eventosConhecidos',AllTrim(Str(aRet[6])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.F.,.T.,.T.) )
	
		// Coletivo Empresarial - Agregados
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'plano','PCE',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','80',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'contraEmitida',AllTrim(Str(aRet[3])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'eventosConhecidos',AllTrim(Str(aRet[4])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.F.,.T.,.T.) )
	
		// Coletivo Empresarial - Demais Contratos
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'plano','PCE',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','81',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'contraEmitida',AllTrim(Str(aRet[7])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'eventosConhecidos',AllTrim(Str(aRet[8])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancAgrupamentoContratos','',.F.,.T.,.T.) )

		InsInXMLTemp(MontaTag(2,'agrupamentoContratos','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'agrupamentoContratos','',.T.,.T.,.T.) )

	EndIf
	
	TRBAGC->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MvtEvtCor
Monta a tag do Movimento de Eventos Corresponsabilidade

@author Roger C
@since 28/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MvtEvtCor()
	Local aRet	:= {0,0,0,0}

	If TemMovEvCo()
		Do While !TRBEVC->(Eof())
			// Há um único registro por competência
			aRet[1]	:= TRBEVC->B5R_EVEOPE
			aRet[2]	:= TRBEVC->B5R_OUTOPE
			aRet[3]	:= TRBEVC->B5R_EVECOA
			aRet[4]	:= TRBEVC->B5R_OUTCOA
			TRBEVC->(dbSkip())
		EndDo

		InsInXMLTemp(MontaTag(2,'eventoCorresponsabilidade','',.T.,.F.,.T.) )
	
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','82',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasEventos',AllTrim(Str(aRet[1])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasOutros',AllTrim(Str(aRet[2])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.F.,.T.,.T.) )
	
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','83',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasEventos',AllTrim(Str(aRet[3])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasOutros',AllTrim(Str(aRet[4])),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.F.,.T.,.T.) )

		InsInXMLTemp(MontaTag(2,'eventoCorresponsabilidade','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'eventoCorresponsabilidade','',.T.,.F.,.T.) )
	
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','82',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasEventos',AllTrim(Str(0)),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasOutros',AllTrim(Str(0)),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.F.,.T.,.T.) )
	
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.T.,.F.,.T.) )
		InsInXMLTemp(MontaTag(6,'movimentacao','83',.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasEventos',AllTrim(Str(0)),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(6,'despesasOutros',AllTrim(Str(0)),.T.,.T.,.T.) )
		InsInXMLTemp(MontaTag(4, 'lancEventoCorresponsabilidade','',.F.,.T.,.T.) )

		InsInXMLTemp(MontaTag(2,'eventoCorresponsabilidade','',.F.,.T.,.T.) )

	EndIf
	
	TRBEVC->(dbCloseArea())

Return



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MvtFunCom
Monta a tag do Movimento de Fundos Comuns

@author Roger C
@since 28/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MvtFunCom()
	Local aRet	:= {0,0,0,0}
// B6R_TIPO, B6R_CNPJ, B6R_NOME, B6R_SLDCRD, B6R_SLDDEB
	If TemMovFuCo()

		InsInXMLTemp(MontaTag(2,'fundosComuns','',.T.,.F.,.T.) )

		Do While !TRBFUC->(Eof())
			
			InsInXMLTemp(MontaTag(4,'lancFundosComuns xsi:type="lancFundosComuns'+IIf(TRBFUC->B6R_TIPO=='FCA','Adm','Part')+'Operadora"','',.T.,.F.,.T.) )

			InsInXMLTemp(MontaTag(6,'partFundo',AllTrim(TRBFUC->B6R_TIPO),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'programaFundo',AllTrim(TRBFUC->B6R_NOME),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'saldoCredor',AllTrim(Str(TRBFUC->B6R_SLDCRD)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'saldoDevedor',AllTrim(Str(TRBFUC->B6R_SLDDEB)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,IIf(TRBFUC->B6R_TIPO=='FCA','registroANS','regANSCnpj'),AllTrim(TRBFUC->B6R_CNPJ),.T.,.T.,.T.) )

			InsInXMLTemp(MontaTag(4,'lancFundosComuns','',.F.,.T.,.T.) )

			TRBFUC->(dbSkip())
		EndDo

		InsInXMLTemp(MontaTag(2,'fundosComuns','',.F.,.T.,.T.) )

	// Não há ELSE, envio não obrigatório, se não houver dados não manda no XML
	EndIf
	
	TRBFUC->(dbCloseArea())

Return



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MvtEvntInd
Monta a tag da Movimentação de Eventos Indenizáveis

@author RogerC
@since 04/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MvtEvntInd()
	Local nMes	:= 0

	If TemMovEvIn()

		InsInXMLTemp(MontaTag(2,'eventosIndenizaveis','',.T.,.F.,.T.) )
	
		cAno	:= B3D->B3D_ANO
		cMes 	:= IIf(B8L->B8L_REFERE=='01', '1', IIf(B8L->B8L_REFERE=='02', '4', IIf(B8L->B8L_REFERE=='03', '7', '10' ) ) )
	
	// Fará um loop 3 vezes para gravar separadamente cada mes
		For nMes := 1 to 3

			InsInXMLTemp(MontaTag(4,'lancEventosIndenizaveis','',.T.,.F.,.T.) )

			InsInXMLTemp(MontaTag(6,'mes',cAno+'-'+StrZero(Val(cMes),2,0),.T.,.T.,.T.) )

			TRBEVI->(dbGoTop())
			Do While !TRBEVI->(Eof())

				InsInXMLTemp(MontaTag(8,'prePagamento','',.T.,.F.,.T.) )

				InsInXMLTemp(MontaTag(10,'movimentacao',TRBEVI->B8L_CODIGO,.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(10,'valor',AllTrim(Str(&( 'TRBEVI->B8L_VLMES'+StrZero(nMes,1,0) ))),.T.,.T.,.T.) )
					
				InsInXMLTemp(MontaTag(8,'prePagamento','',.F.,.T.,.T.) )
						
				TRBEVI->(DbSkip())
			
			EndDo

			InsInXMLTemp(MontaTag(4,'lancEventosIndenizaveis','',.F.,.T.,.T.) )

			cMes := Soma1(cMes)

		Next

		InsInXMLTemp(MontaTag(2,'eventosIndenizaveis','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'eventosIndenizaveis','',.T.,.T.,.T.) )
	EndIf
	
	TRBEVI->(dbCloseArea())
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ContraEstip
Monta a tag do ContraEstip

@author Roger C
@since 28/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ContraEstip()

	If TemMovCoEs()

		InsInXMLTemp(MontaTag(2,'contratosEstipulados','',.T.,.F.,.T.) )

			TRBCOE->(dbGoTop())
			Do While !TRBCOE->(Eof())

				InsInXMLTemp(MontaTag(4,'contrato','',.T.,.F.,.T.) )

				InsInXMLTemp(MontaTag(8,'operadora',TRBCOE->BUP_OPECOE,.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(8,'valor',AllTrim(Str(&( 'TRBCOE->BUP_VLRFAT' ))),.T.,.T.,.T.) )

				InsInXMLTemp(MontaTag(4,'contrato','',.F.,.T.,.T.) )

				TRBCOE->(DbSkip())

			EndDo

		InsInXMLTemp(MontaTag(2,'contratosEstipulados','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'contratosEstipulados','',.T.,.T.,.T.) )
	EndIf
	
	TRBCOE->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} SegMontCont
Monta a tag do SegMontCont

@author Roger C
@since 08/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function SegMontCont()
	Local nMes	:= 0

	If TemMovSMCR()

		InsInXMLTemp(MontaTag(2,'contraprestacaoRepassar','',.T.,.F.,.T.) )
	
		cAno	:= B3D->B3D_ANO
		cMes 	:= IIf(BVS->BVS_REFERE=='01', '1', IIf(BVS->BVS_REFERE=='02', '4', IIf(BVS->BVS_REFERE=='03', '7', '10' ) ) )
	
		// Fará um loop 3 vezes para gravar separadamente cada mes
		For nMes := 1 to 3

			InsInXMLTemp(MontaTag(4,'segContraprestacaoRepassar','',.T.,.F.,.T.) )

			InsInXMLTemp(MontaTag(6,'mes',cAno+'-'+StrZero(Val(cMes),2,0),.T.,.T.,.T.) )

			TRBMCR->(dbGoTop())
			Do While !TRBMCR->(Eof())

				InsInXMLTemp(MontaTag(8,'lancamento','',.T.,.F.,.T.) )

				InsInXMLTemp(MontaTag(10,'movimentacao',TRBMCR->BVS_CODIGO,.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(10,'valor',AllTrim(Str(&( 'TRBMCR->BVS_VLMES'+StrZero(nMes,1,0) ))),.T.,.T.,.T.) )
					
				InsInXMLTemp(MontaTag(8,'lancamento','',.F.,.T.,.T.) )
						
				TRBMCR->(DbSkip())
			
			EndDo

			InsInXMLTemp(MontaTag(4,'segContraprestacaoRepassar','',.F.,.T.,.T.) )

			cMes := Soma1(cMes)

		Next

		InsInXMLTemp(MontaTag(2,'contraprestacaoRepassar','',.F.,.T.,.T.) )

	Else
		InsInXMLTemp(MontaTag(2,'contraprestacaoRepassar','',.T.,.T.,.T.) )
	EndIf
	
	TRBMCR->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ContaTribu
Monta a tag do ContaTribu

@author timoteo.bega
@since 02/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ContaTribu()

	If TemTriPas()

		InsInXMLTemp(MontaTag(2,'tributoPassivo','',.T.,.F.,.T.) )

		Do While !TRBCTP->(Eof())

			InsInXMLTemp(MontaTag(4,'lancTributoPassivo','',.T.,.F.,.T.) )

			InsInXMLTemp(MontaTag(6,'codigo',TRBCTP->BUY_CONTA,.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataCompetencia',AllTrim(AjustaData(TRBCTP->BUY_DTCOMP)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorInicial',AllTrim(Str(TRBCTP->BUY_VLRINI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorPago',AllTrim(Str(TRBCTP->BUY_VLRPAG)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorAtualMone',AllTrim(Str(TRBCTP->BUY_ATUMON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorSaldoFinal',AllTrim(Str(TRBCTP->BUY_SLDFIN)),.T.,.T.,.T.) )

			InsInXMLTemp(MontaTag(4,'lancTributoPassivo','',.F.,.T.,.T.) )

			TRBCTP->(dbSkip())

		EndDo

		InsInXMLTemp(MontaTag(2,'tributoPassivo','',.F.,.T.,.T.) )

	EndIf

	TRBCTP->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintFooter
Monta o fim do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function PrintFooter(lXmlCad)// Gravacao do arquivo SBX
	Default lXmlCad	:= .F.

	Epilogo()

	If !lXmlCad

		InsInXMLTemp(MontaTag(2,'financeiro','',.F.,.T.,.T.) )
		InsInXMLTemp(MontaTag(0,'diops','',.F.,.T.,.T.) )
		
	Else
		
		InsInXMLTemp(MontaTag(0,'diopsCadastral','',.F.,.T.,.T.) )
		InsInXMLTemp(MontaTag(0,'mensagemDiops','',.F.,.T.,.T.) )

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsInXMLTemp
Monta o fim do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function InsInXMLTemp(cXMLText)
	
	Local nFile			:=	0
	Local cBuffer 		:= Space(F_BLOCK)
	Local cDir 			:= IIf(alltrim(MV_PAR01)=="","C:\",alltrim(MV_PAR01))
	Local cXmlTempFile	:= Alltrim(cDir)+"diopsbuffer.xml"

	nFile := FOpen(cXmlTempFile,FO_READWRITE + FO_SHARED)
	If nFile > 0
		FSeek(nFile, 0, FS_END) //Posiciona no fim do arquivo
		FWrite(nFile,cXmlText )
	EndIf
	FClose(nFile)
		
Return cXmlTempFile

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} EscreveArq
Monta o fim do XML

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function EscreveArq(lXmlCad)

	Local cDir 			:= IIf(alltrim(MV_PAR01)=="","C:\",alltrim(MV_PAR01))
	Local cNamArq 		:= cDir + B3D->B3D_CODOPE + Dtos(dDataBase) + Replace(Time(),":","") + ".XML" // Nome do arquivo de envio do DIOPS a ser gerado
	Local cBuffer 		:= Space(F_BLOCK)
	Local cXmlVld 		:= ""
	Local cError 		:= ""
	Local cWarning 		:= ""
	Local cXmlTempFile	:= Alltrim(cDir)+"diopsbuffer.xml"
	local cXSD				:= ""
	Local nArqDiops := FCreate(cNamArq,0,,.F.) // criacao do arquivo
	Default lXmlCad		:= .F.

	If nArqDiops > 0
	
		lFinal := .F. // Vou apendar o arquivo temporario no arquivo SBX
		nTmpXml := FOpen(cXmlTempFile,FO_READWRITE + FO_SHARED)
		If nTmpXml > 0
			Do While !lFinal
				nBytes := FRead(nTmpXml, @cBuffer, F_BLOCK)
				cXmlVld += cBuffer
				If FWrite(nArqDiops,cBuffer,nBytes) < nBytes
					lFinal := .T.
				Else
					lFinal := (nBytes == 0)
				EndIf
			EndDo
			FClose(nTmpXml)
			FErase(cXmlTempFile)
		EndIf
	
		FClose(nArqDiops)
		
		If lXmlCad
			cXSD := "\diops\diopsComplexTypes.xsd"
		Else
			cXSD := "\diops\Diops"+B3D->B3D_ANO+".xsd"
		EndIf
	
		If !XmlSVldSch(cXmlVld,cXSD, @cError, @cWarning )
		
			cTexto := "Log da validação com o Schema da ANS "+CHR(13)+CHR(10)
			cTexto += "Erros: "+CHR(13)+CHR(10) + cError +CHR(13)+CHR(10)
			cTexto += "Avisos: "+CHR(13)+CHR(10) + cWarning
			LogGerArq(cTexto)

		EndIf

	Else
		MsgInfo("Não foi possível criar o arquivo " + cDir+cNamArq)
	EndIf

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
	BREAK

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LogGerArq

Monta tela para exibir o log da geração

@param cTexto Texto do Log

@author Everton.Mateus
@since 11/04/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function LogGerArq(cTexto)

	Local oDlg
	Local cFile	:= ""
	Local cMask	:= "Arquivos Texto (*.TXT) |*.txt|"

	//__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	
	DEFINE FONT oFont NAME "Mono AS" SIZE 8,18
	
	DEFINE MSDIALOG oDlg TITLE "XML DIOPS." From 3,0 to 340,417 PIXEL
	
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	
	oMemo:bRClicked := {||AllwaysTrue() }
	
	oMemo:oFont:=oFont
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaTag
Monta a Tag
@param nSpc     espaco para identar o arquivo
@param cTag     nome da tab
@param cVal     valor da tag
@param lIni     abertura de tag
@param lFin     fechamento de tag
@param lPerNul  permitido nulo na tag
@param lRetPto  retira caracteres especiais

@author Everton.Mateus
@since 11/04/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MontaTag(nSpc,cTag,cVal,lIni,lFin,lPerNul,lRetPto,lEnvTag)
							
	Local cRetTag := "" // Tag a ser gravada no arquivo texto
	Default lRetPto := .T.
	Default lEnvTag := .T.

	If !Empty(cVal) .Or. lPerNul

		If lIni // Inicializa a tag ?
			cRetTag += '<' + cTag + '>'
			cRetTag += AllTrim(cVal)
		EndIf

		If lFin // Finaliza a tag ?
			cRetTag += '</' + cTag + '>'
		EndIf

		cRetTag := Space(nSpc) + cRetTag + CRLF // Identa o arquivo

		If nArqHash > 0
			FWrite(nArqHash,AllTrim(cVal))
		EndIf

	EndIf

Return Iif(lEnvTag,cRetTag,"")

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
Static Function DataTrimestre(cAno,nTrimestre,cOpc)

	Local cTrimestre	:= ""
	Local aPeriodos	:= {}
	Local cData		:= DTOS(dDataBase)
	Default cOpc		:= ""// "" - AAAADD, "1" - AAAAMMDD inicial, "2" - AAAAMMDD final
	Default nTrimestre	:= 1

	aAdd(aPeriodos,{"01","02","03"})
	aAdd(aPeriodos,{"04","05","06"})
	aAdd(aPeriodos,{"07","08","09"})
	aAdd(aPeriodos,{"10","11","12"})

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

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemIdaSld

Funcao criada para Verificar se existe dados de idade de saldos a serem enviados

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemIdaSld(nPasAtv)
	Local lRet			:= .F.
	Local cSql			:= ""
	Default nPasAtv	:= 1

	If nPasAtv == 1 //Ativo
		cSql := "SELECT B8F_VENCTO, B8F_EVESUS, B8F_EVENTO, B8F_COMERC, B8F_DEBOPE, B8F_OUDBOP, B8F_TITSEN, B8F_DEPBEN, B8F_SERASS, B8F_AQUCAR, B8F_OUDBPG  FROM " + RetSqlName("B8F") + " WHERE B8F_FILIAL='" + xFilial("B8F") + "' AND B8F_CODOPE='" + B3D->B3D_CODOPE + "' AND B8F_CODOBR='" + B3D->B3D_CDOBRI + "' AND B8F_ANOCMP='" + B3D->B3D_ANO + "' "
		cSql += "AND B8F_CDCOMP='" + B3D->B3D_CODIGO + "' AND D_E_L_E_T_=' '
	Else//Passivo
		// Normativa RN 430 insere novas regras a partir da competencia 2018
		If B3D->B3D_ANO < '2018'
			cSql := "SELECT B8G_VENCTO, B8G_INDPRE, B8G_INDPOS, B8G_COLPRE, B8G_COLPOS, B8G_CREADM, B8G_PARBEN, B8G_OUCROP, B8G_OUCRPL, B8G_OUTCRE FROM " + RetSqlName("B8G") + " WHERE B8G_FILIAL='" + xFilial("B8G") + "' AND B8G_CODOPE='" + B3D->B3D_CODOPE + "' AND B8G_CODOBR='" + B3D->B3D_CDOBRI + "' AND B8G_ANOCMP='" + B3D->B3D_ANO + "' "
		Else
			cSql := "SELECT B8G_VENCTO, B8G_INDPRE, B8G_INDPOS, B8G_COLPRE, B8G_COLPOS, B8G_CREADM, B8G_PARBEN, B8G_OUCROP, B8G_CROPPO, B8G_OUCRPL, B8G_OUTCRE FROM " + RetSqlName("B8G") + " WHERE B8G_FILIAL='" + xFilial("B8G") + "' AND B8G_CODOPE='" + B3D->B3D_CODOPE + "' AND B8G_CODOBR='" + B3D->B3D_CDOBRI + "' AND B8G_ANOCMP='" + B3D->B3D_ANO + "' "
		EndIf
		cSql += "AND B8G_CDCOMP='" + B3D->B3D_CODIGO + "' AND D_E_L_E_T_=' '
	EndIf

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBID",.F.,.T.)

	lRet := !TRBID->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemPassivos

Funcao criada para escrever os dados de passivos no xml financeiro

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemPassivos()

	If TemIdaSld(1)

		While !TRBID->(Eof())
	
			InsInXMLTemp(MontaTag(4,'passivo','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'vencimento',AllTrim(TRBID->B8F_VENCTO),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'eventos',AllTrim(Str(TRBID->B8F_EVENTO)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'comercial',AllTrim(Str(TRBID->B8F_COMERC)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'debOper',AllTrim(Str(TRBID->B8F_DEBOPE)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'outrosDebOper',AllTrim(Str(TRBID->B8F_OUDBOP)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'depBenConSegRec',AllTrim(Str(TRBID->B8F_DEPBEN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'prestServAS',AllTrim(Str(TRBID->B8F_SERASS)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'depAquisCarre',AllTrim(Str(TRBID->B8F_AQUCAR)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'outrosDebPagar',AllTrim(Str(TRBID->B8F_OUDBPG)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'eventossus',AllTrim(Str(TRBID->B8F_EVESUS)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'titulosencargos',AllTrim(Str(TRBID->B8F_TITSEN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'passivo','',.F.,.T.,.T.) )
			TRBID->(dbSkip())

		EndDo

	EndIf
	
	TRBID->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemAtivos

Funcao criada para escrever os dados de ativos no xml financeiro

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemAtivos()

	If TemIdaSld(2)

		While !TRBID->(Eof())

			cVencto := Iif( TRBID->B8G_VENCTO == "099","999",TRBID->B8G_VENCTO )
		
			InsInXMLTemp(MontaTag(4,'ativo','',.T.,.F.,.T.) )
			InsInXMLTemp(MontaTag(6,'vencimento',AllTrim(Str(Val(cVencto))),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'individualPre',AllTrim(Str(TRBID->B8G_INDPRE)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'individualPos',AllTrim(Str(TRBID->B8G_INDPOS)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'coletivoPre',AllTrim(Str(TRBID->B8G_COLPRE)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'coletivoPos',AllTrim(Str(TRBID->B8G_COLPOS)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'credAdminBenef',AllTrim(Str(TRBID->B8G_CREADM)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'partBenefES',AllTrim(Str(TRBID->B8G_PARBEN)),.T.,.T.,.T.) )

			// Normativa RN 430 insere novas regras a partir da competencia 2018
			If B3D->B3D_ANO < '2018'
				InsInXMLTemp(MontaTag(6,'credOper',AllTrim(Str(TRBID->B8G_OUCROP)),.T.,.T.,.T.) )
			Else				
				InsInXMLTemp(MontaTag(6,'credOperPre',AllTrim(Str(TRBID->B8G_OUCROP)),.T.,.T.,.T.) )
				InsInXMLTemp(MontaTag(6,'credOperPos',AllTrim(Str(TRBID->B8G_CROPPO)),.T.,.T.,.T.) )
			EndIf	
			InsInXMLTemp(MontaTag(6,'outrosCredComPlano',AllTrim(Str(TRBID->B8G_OUCRPL)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'outrosCredSemPlano',AllTrim(Str(TRBID->B8G_OUTCRE)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(4,'ativo','',.F.,.T.,.T.) )
			TRBID->(dbSkip())

		EndDo
	
	EndIf
	
	TRBID->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemFlxCaixa
Recupera os valores do Fluxo de Caixa

@author Roger C
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemFlxCaixa()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8H_CODIGO,B8H_VLRCON "
	cSql += " FROM " + RetSqlName("B8H")
	cSql += " WHERE B8H_FILIAL = '" + xFilial("B8H") + "' "
	cSql += " AND B8H_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8H_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8H_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8H_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8H_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B8H_CODIGO "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBFLX",.F.,.T.)

	lRet := !TRBFLX->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemCobAssis
Recupera os valores do Cobertura Assistencial

@author Roger C
@since 14/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemCobAssis()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8I_PLANO, B8I_ORIGEM, B8I_CONSUL, B8I_EXAMES, B8I_TERAPI, B8I_INTERN, B8I_OUTROS, B8I_DEMAIS "
	cSql += " FROM " + RetSqlName("B8I")
	cSql += " WHERE B8I_FILIAL = '" + xFilial("B8I") + "' "
	cSql += " AND B8I_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8I_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8I_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8I_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8I_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B8I_PLANO, B8I_ORIGEM "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOA",.F.,.T.)

	lRet := !TRBCOA->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemIntEven
Recupera os valores do Intercambio Eventual

@author Roger C
@since 01/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemIntEven()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8U_TIPO, B8U_TIPCOB, B8U_OPEINT, B8U_VENCTO, B8U_SALDO "
	cSql += " FROM " + RetSqlName("B8U")
	cSql += " WHERE B8U_FILIAL = '" + xFilial("B8U") + "' "
	cSql += " AND B8U_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8U_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8U_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8U_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8U_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B8U_TIPO, B8U_TIPCOB, B8U_OPEINT "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBINT",.F.,.T.)
	TcSetField("TRBINT", "B8U_VENCTO", "D",  8, 0 )
	TcSetField("TRBINT", "B8U_SALDO",  "N", 16, 2 )

	lRet := !TRBINT->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemIntPESL
Recupera os valores do PESL

@author Roger C
@since 12/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemIntPESL()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8J_QTDE, B8J_EVULTI, B8J_EVMAIS, B8J_CAULTI, B8J_CAMAIS "
	cSql += " FROM " + RetSqlName("B8J")
	cSql += " WHERE B8J_FILIAL = '" + xFilial("B8J") + "' "
	cSql += " AND B8J_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8J_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8J_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8J_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8J_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBPES",.F.,.T.)
	TcSetField("TRBPES", "B8J_QTDE",   "N", 16, 0 )
	TcSetField("TRBPES", "B8J_EVULTI", "N", 16, 2 )
	TcSetField("TRBPES", "B8J_EVMAIS", "N", 16, 2 )
	TcSetField("TRBPES", "B8J_CAULTI", "N", 16, 2 )
	TcSetField("TRBPES", "B8J_CAMAIS", "N", 16, 2 )

	lRet := !TRBPES->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovAgCn
Recupera os valores do Movimento de Agrupamento de Contratos

@author Roger C
@since 11/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovAgCn()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8K_TIPO, B8K_PLACE, B8K_PLAEV, B8K_PCECE, B8K_PCEEV "
	cSql += " FROM " + RetSqlName("B8K")
	cSql += " WHERE B8K_FILIAL = '" + xFilial("B8K") + "' "
	cSql += " AND B8K_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8K_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8K_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8K_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8K_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B8K_TIPO "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBAGC",.F.,.T.)
	TcSetField("TRBAGC", "B8K_PLACE",  "N", 16, 2 )
	TcSetField("TRBAGC", "B8K_PLAEV",  "N", 16, 2 )
	TcSetField("TRBAGC", "B8K_PCECE",  "N", 16, 2 )
	TcSetField("TRBAGC", "B8K_PCEEV",  "N", 16, 2 )

	lRet := !TRBAGC->(Eof())
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovEvCo
Recupera os valores do Movimento de Eventos Corresponsabilidade

@author Roger C
@since 11/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovEvCo()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B5R_EVEOPE, B5R_OUTOPE, B5R_EVECOA, B5R_OUTCOA "
	cSql += " FROM " + RetSqlName("B5R")
	cSql += " WHERE B5R_FILIAL = '" + xFilial("B5R") + "' "
	cSql += " AND B5R_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B5R_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B5R_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B5R_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B5R_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B5R_REFERE "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBEVC",.F.,.T.)
	TcSetField("TRBEVC", "B5R_EVEOPE",  "N", 16, 2 )
	TcSetField("TRBEVC", "B5R_OUTOPE",  "N", 16, 2 )
	TcSetField("TRBEVC", "B5R_EVECOA",  "N", 16, 2 )
	TcSetField("TRBEVC", "B5R_OUTCOA",  "N", 16, 2 )

	lRet := !TRBEVC->(Eof())
	
Return lRet


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovFuCo
Recupera os valores do Fundo Comum

@author Roger C
@since 28/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovFuCo()
	
	Local cSql := ""
	Local lRet := .T.
	cSql := " SELECT B6R_TIPO, B6R_CNPJ, B6R_NOME, B6R_SLDCRD, B6R_SLDDEB "
	cSql += " FROM " + RetSqlName("B6R")
	cSql += " WHERE B6R_FILIAL = '" + xFilial("B6R") + "' "
	cSql += " AND B6R_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B6R_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B6R_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B6R_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B6R_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B6R_TIPO, B6R_CNPJ "
	cSql := ChangeQuery(cSql)

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBFUC",.F.,.T.)
	TcSetField("TRBFUC", "B6R_SLDCRD",  "N", 16, 2 )
	TcSetField("TRBFUC", "B6R_SLDDEB",  "N", 16, 2 )
	lRet := !TRBFUC->(Eof())
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovEvIn
Recupera os valores do Movimento de Eventos Indenizáveis

@author RogerC
@since 04/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovEvIn()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT B8L_CODIGO, B8L_VLMES1, B8L_VLMES2, B8L_VLMES3 "
	cSql += " FROM " + RetSqlName("B8L")
	cSql += " WHERE B8L_FILIAL = '" + xFilial("B8L") + "' "
	cSql += " AND B8L_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND B8L_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND B8L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND B8L_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND B8L_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY B8L_CODIGO "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBEVI",.F.,.T.)
	TcSetField("TRBEVI", "B8L_VLMES1",  "N", 16, 2 )
	TcSetField("TRBEVI", "B8L_VLMES2",  "N", 16, 2 )
	TcSetField("TRBEVI", "B8L_VLMES3",  "N", 16, 2 )

	lRet := !TRBEVI->(Eof())
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovCoEs
Recupera os valores de Contratos Estipulados

@author RogerC
@since 28/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovCoEs()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT BUP_OPECOE, BUP_VLRFAT "
	cSql += " FROM " + RetSqlName("BUP")
	cSql += " WHERE BUP_FILIAL = '" + xFilial("BUP") + "' "
	cSql += " AND BUP_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND BUP_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND BUP_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND BUP_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND BUP_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY BUP_OPECOE "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOE",.F.,.T.)
	TcSetField("TRBCOE", "BUP_VLRFAT",  "N", 16, 2 )

	lRet := !TRBCOE->(Eof())
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemMovSMCR
Recupera os valores da Segregação do Montante de Contraprestações a Repassar

@author RogerC
@since 08/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemMovSMCR()
	
	Local cSql := ""
	Local lRet := .T.

	cSql := " SELECT BVS_CODIGO, BVS_VLMES1, BVS_VLMES2, BVS_VLMES3 "
	cSql += " FROM " + RetSqlName("BVS")
	cSql += " WHERE BVS_FILIAL = '" + xFilial("BVS") + "' "
	cSql += " AND BVS_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND BVS_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND BVS_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND BVS_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND BVS_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY BVS_CODIGO "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBMCR",.F.,.T.)
	TcSetField("TRBMCR", "BVS_VLMES1",  "N", 16, 2 )
	TcSetField("TRBMCR", "BVS_VLMES2",  "N", 16, 2 )
	TcSetField("TRBMCR", "BVS_VLMES3",  "N", 16, 2 )

	lRet := !TRBMCR->(Eof())
	
Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ImprimeCadastral
Verifica se precisa escrever o xml do DIOPS Cadastral

@author timoteo.bega
@since 06/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ImprimeCadastral()
	Local lRet		:= .F.
	Local cSql		:= ""
	Local cNAlias	:= GetNextAlias()
	
	cSql := "SELECT R_E_C_N_O_ FROM " + RetSqlName("B8X") + " WHERE B8X_FILIAL = '" + xFilial("B8X") + "' AND B8X_CODOPE = '" + B3D->B3D_CODOPE + "' AND B8X_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B8X_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += "AND B8X_ANOCMP = '" + B3D->B3D_ANO + "' AND B8X_QUADRO = '2' AND B8X_RECEBI = '1' AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	If !(cNAlias)->(Eof())
		lRet	:= .T.
	EndIf
	
	(cNAlias)->(dbCloseArea())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Modalidade

Funcao criada para escrever os dados de modalidade no xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Modalidade(lInicio)
	Local lContinua	:= .T.
	Default lInicio	:= .T.//.T. - Inicio; .F. - Termino

	B8M->(dbSetOrder(1))
	If B8M->(dbSeek(xFilial("B8M")+B8A->B8A_CODOPE))

		cTag := B8MTagXML('M',B8M->B8M_MODALI)

	Else
		lContinua := .F.
	EndIf
	
	If lContinua .And. !Empty(cTag)

		InsInXMLTemp( MontaTag(0,cTag,'',lInicio,!lInicio,.T.) )
	
		If !lInicio
			PrintFooter(.T.)
		EndIf
	
	Else
		lContinua := .F.
	EndIf

	If !lContinua
		Help( ,, 'HELP',,"Cadastro de operadora não encontrado! Faça o cadastro para o registro " + B3A->B3A_CODOPE, 1, 0)
	EndIf

Return lContinua

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Enquadramento

Funcao criada para escrever os dados de enquadramento no xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Enquadramento()
	Local nUF	:= 0
	Local nMun	:= 0
	Local nMun	:= 0
	Local aUF	:= CarregaEstados()
	Local cSeg	:= Segmentacao()

	InsInXMLTemp( MontaTag(2,'enquadramento','',.T.,.F.,.T.) )

	InsInXMLTemp( MontaTag(2,'segmentacao',cSeg,.T.,.T.,.T.) )
	
	//Estados e municipios - inicio
	InsInXMLTemp( MontaTag(2,'UF','',.T.,.F.,.T.) )

	For nUF := 2 TO Len(aUF)

		InsInXMLTemp( MontaTag(4,'siglaUF',aUF[nUF,1],.T.,.T.,.T.) )
		
		If Len(aUF[nUF]) < 3

			InsInXMLTemp( MontaTag(6,'todosMunicipios','S',.T.,.T.,.T.) )

		Else

			If !Empty(aUF[nUF,3])

				InsInXMLTemp( MontaTag(6,'listaMunicipios','',.T.,.F.,.T.) )
				
				For nMun := nUF TO Len(aUF)
					InsInXMLTemp( MontaTag(8,'municipioIBGE',aUF[nMun,3],.T.,.T.,.T.) )
					nUF++
				Next nMun
				
				InsInXMLTemp( MontaTag(6,'listaMunicipios','',.F.,.T.,.T.) )

			EndIf

		EndIf
	
	Next nUF

	InsInXMLTemp( MontaTag(2,'UF','',.F.,.T.,.T.) )
	InsInXMLTemp( MontaTag(2,'enquadramento','',.F.,.T.,.T.) )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Segmentacao

Funcao criada para retornar o valor da tag segmentacao

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Segmentacao()
	Local cSeg	:= ''

	cSeg := B8M->B8M_SEGMEN

Return cSeg

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaEstados

Funcao criada para retornar os estados de atendidos pela operadora

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaEstados()
	Local aUF := {.F.}

	B8W->(dbSetOrder(1))
	If B8W->(dbSeek(xFilial("B8W")+B8A->B8A_CODOPE))

		aUF[1] := .T.
		
		While !B8W->(Eof()) .And. B8W->B8W_CODOPE = B8A->B8A_CODOPE

			aAdd(aUF,{B8W->B8W_SIGLUF,"",B8W->B8W_CDIBGE})
			B8W->(dbSkip())

		EndDo

	Else
		aUF := GetTabUF()
	EndIf

Return aUF

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DadosBasicos

Funcao criada para escrever os dados basicos dos responsaveis no xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function DadosBasicos()
	Local cTagResp		:= ""
	Local cTagIdent	:= ""

	B8Y->(dbSetOrder(1))
	If B8Y->(dbSeek(xFilial("B8Y")+B8A->B8A_CODOPE))
		
		InsInXMLTemp( MontaTag(2,"dadosBasicos",'',.T.,.F.,.T.) )

		While !B8Y->(Eof()) .And. B8Y->B8Y_CODOPE = B8A->B8A_CODOPE

			If B8Y->B8Y_TPRESP == "1"
				cTagResp := "respContabilidade"
			ElseIf B8Y->B8Y_TPRESP == "2"
				cTagResp := "respAtuaria"
			Else
				cTagResp := "respAuditoria"
			EndIf
			
			InsInXMLTemp( MontaTag(4,cTagResp,'',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(6,"identifResp",'',.T.,.F.,.T.) )"
			
			If Len(AllTrim(B8Y->B8Y_CPFCNP)) == 11
				cTagIdent := "CPF"
			Else
				cTagIdent := "CNPJ"
			EndIf

			InsInXMLTemp( MontaTag(8,cTagIdent,AllTrim(B8Y->B8Y_CPFCNP),.T.,.T.,.T.) )

			InsInXMLTemp( MontaTag(6,"identifResp",'',.F.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,"nome",AllTrim(B8Y->B8Y_NOMRAZ),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,"numRegistro",AllTrim(B8Y->B8Y_NUMREG),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,cTagResp,'',.F.,.T.,.T.) )

			B8Y->(dbSkip())

		EndDo
		
		InsInXMLTemp( MontaTag(2,"dadosBasicos",'',.F.,.T.,.T.) )

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Representantes

Funcao criada para escrever os dados dos representantes no xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Representantes(lRN117)
	Local cTagRepre	:= ""
	Default lRN117	:= .F.

	B8N->(dbSetOrder(1))
	If B8N->(dbSeek(xFilial("B8N")+B8A->B8A_CODOPE))
	
		If lRN117
			cTagRepre := "represRN117"
		Else
			cTagRepre := "representante"
		EndIf
	
		InsInXMLTemp( MontaTag(2,cTagRepre,'',.T.,.F.,.T.) )

		InsInXMLTemp( MontaTag(4,'CPF',B8N->B8N_CPFREP,.T.,.T.,.T.) )
		InsInXMLTemp( MontaTag(4,'nome',B8N->B8N_NOMEDE,.T.,.T.,.T.) )

		If lRN117//.And. bModalidade

				//Endereco
			InsInXMLTemp( MontaTag(4,'enderecoRepresentante','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(6,'logradouro',B8N->B8N_NMLOGR,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'numLogradouro',B8N->B8N_NUMLOG,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'complemento',B8N->B8N_COMPEN,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'bairro',B8N->B8N_BAIRRO,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'municipioIBGE',B8N->B8N_CDIBGE,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'siglaUF',B8N->B8N_SIGLUF,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'cep',B8N->B8N_CODCEP,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'enderecoRepresentante','',.F.,.T.,.T.) )
				//Telefone
			InsInXMLTemp( MontaTag(4,'telefone','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(6,'codigoDDI',B8N->B8N_CODDDI,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'codigoDDD',B8N->B8N_CODDDD,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'numeroTel',B8N->B8N_TELEFO,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'ramal',B8N->B8N_RAMAL,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'telefone','',.F.,.T.,.T.) )
				//RG
			InsInXMLTemp( MontaTag(4,'numeroRG',B8N->B8N_NUMERG,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'dataExpedicao',AllTrim(AjustaData(DTOS(B8N->B8N_DTEXRG))),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'orgaoExpedidor',B8N->B8N_ORGEXP,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'pais',AllTrim(Str(Val(B8N->B8N_PAIS))),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'cargo',AllTrim(Str(Val(B8N->B8N_CARGO))),.T.,.T.,.T.) )

		EndIf
	
		InsInXMLTemp( MontaTag(2,cTagRepre,'',.F.,.T.,.T.) )

	EndIf
	
Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Acionistas

Funcao criada para escrever os dados dos ancionista no xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Acionistas()
	Local cAcion	:= "ODGRP,MEGRP,FILAN,ADMIN"
	Local cTotPul	:= ""

	B8M->(dbSetOrder(1))
	If B8M->(dbSeek(xFilial("B8M")+B8A->B8A_CODOPE)) .And. B8M->B8M_MODALI $ cAcion

		B8S->(dbSetOrder(1))
		If B8S->(dbSeek(xFilial("B8S")+B8A->B8A_CODOPE))

			InsInXMLTemp( MontaTag(2,'acionQuotistas','',.T.,.F.,.T.) )

			cTotPul := TTPulveriz(B8A->B8A_CODOPE)
			InsInXMLTemp( MontaTag(4,'totalmentePulverizado',cTotPul,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'totalAcoesQuotas',TTAcoes(B8A->B8A_CODOPE),.T.,.T.,.T.) )

			If cTotPul == "N"

				While !B8S->(Eof()) .And. B8S->B8S_CODOPE = B8A->B8A_CODOPE

					cTagTpAcio := GetTagAcionista(B8S->B8S_TPACIO,'1')
					cNmRazao := GetTagAcionista(B8S->B8S_TPACIO,'2')
					cCPFCNPJ := GetTagAcionista(B8S->B8S_TPACIO,'3')
					InsInXMLTemp( MontaTag(6,'acionistaQuotista','',.T.,.F.,.T.) )
					InsInXMLTemp( MontaTag(8,cTagTpAcio,'',.T.,.F.,.T.) )
					InsInXMLTemp( MontaTag(10,cNmRazao,B8S->B8S_NOMRAZ,.T.,.T.,.T.) )
					InsInXMLTemp( MontaTag(10,cCPFCNPJ,B8S->B8S_CPFCNP,.T.,.T.,.T.) )
					InsInXMLTemp( MontaTag(10,'qtdAcoesQuotas',AllTrim(Str(Int(B8S->B8S_QTDQUO))),.T.,.T.,.T.) )
					InsInXMLTemp( MontaTag(8,cTagTpAcio,'',.F.,.T.,.T.) )
					InsInXMLTemp( MontaTag(6,'acionistaQuotista','',.F.,.T.,.T.) )

					B8S->(dbSkip())

				EndDo
			
			EndIf

			InsInXMLTemp( MontaTag(2,'acionQuotistas','',.F.,.T.,.T.) )

		EndIf

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TTPulveriz

Funcao criada para retornar se a acoes da operadora sao totalmente pulverizadas ou nao

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function TTPulveriz(cCodOpe)
	Local cTotPul		:= "S"//Totalmente pulverizado S=Sim, N=Nao
	Local nTTAcoes		:= 0//Total de acoes da operadora
	Local nTPerc		:= 0//Percentual de acoes do acionista
	Default cCodOpe	:= ""
	
	nTTAcoes := Val(TTAcoes(cCodOpe))

	B8S->(dbSetOrder(1))
	If B8S->(dbSeek(xFilial("B8S")+cCodOpe))

		While !B8S->(Eof()) .And. B8S->B8S_CODOPE = cCodOpe

			nTPerc := (B8S->B8S_QTDQUO / nTTAcoes) * 100//Acho o percentual do acionista
			If nTPerc > 5//Se pelo menos um tem mais de 5% nao e totalmente pulverizado
				cTotPul := "N"
			EndIf
			B8S->(dbSkip())

		EndDo

	EndIf
	
Return cTotPul

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TTAcoes

Funcao criada para retornar a quantidade total de acoes

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function TTAcoes(cCodOpe)
	Local cTTAcoes		:= ""
	Local cSql			:= ""
	Local cNAlias		:= GetNextAlias()
	Default cCodOpe	:= ""

	cSql := "SELECT SUM(B8S_QTDQUO) B8S_QTDQUO FROM " + RetSqlName("B8S") + " WHERE B8S_FILIAL = '" + xFilial("B8S") + "' AND B8S_CODOPE = '" + cCodOpe + "' AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cNAlias,.F.,.T.)
	
	If !(cNAlias)->(Eof())
		cTTAcoes := AllTrim( Str(Int((cNAlias)->B8S_QTDQUO)) )
	EndIf
	
	(cNAlias)->(dbCloseArea())
	
Return cTTAcoes

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetTagAcionista

Funcao criada para escrever a tag de acionista e acordo com o tipo cadastrado

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function GetTagAcionista(cTpAcio,cOpc)
	Local cTag			:= ""
	Default cTpAcio	:= "1"
	Default cOpc		:= "1"//1-Tipo de Acionista, 2-Nome/Razo, 3-CPF/CNPJ

	If cOpc == "1"
	
		If cTpAcio == "1"
			cTag	:= "acionistaPF"
		Else
			cTag	:= "acionistaPJ"
		EndIf
	
	ElseIf cOpc == "2"
	
		If cTpAcio == "1"
			cTag	:= "nome"
		Else
			cTag	:= "razaoSocial"
		EndIf
	
	Else
	
		If cTpAcio == "1"
			cTag	:= "CPF"
		Else
			cTag	:= "CNPJ"
		EndIf
	
	EndIf
	
Return cTag

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} controlColigadas

Funcao criada para escrever os dados de controladas / coligadas do xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function controlColigadas()

	B8T->(dbSetOrder(1))
	If B8T->(dbSeek(xFilial("B8T")+B8A->B8A_CODOPE))

		InsInXMLTemp( MontaTag(2,'controlColigadas','',.T.,.F.,.T.) )

		While !B8T->(Eof()) .And. B8T->B8T_CODOPE = B8A->B8A_CODOPE

			InsInXMLTemp( MontaTag(4,'empresa','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(6,'CNPJ',B8T->B8T_CNPJ,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'razaoSocial',B8T->B8T_RAZSOC,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'tipoVinculo',B8T->B8T_TPPART,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'classificacaoEmpresa',B8T->B8T_CLAEMP,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'qtdeAcoesQuotas',AllTrim(Str(Int(B8T->B8T_QTDACO))),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'totalAcoesQuotas',AllTrim(Str(Int(B8T->B8T_TOTACO))),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'empresa','',.F.,.T.,.T.) )

			B8T->(dbSkip())

		EndDo

		InsInXMLTemp( MontaTag(2,'controlColigadas','',.F.,.T.,.T.) )

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Dependencias

Funcao criada para escrever os dados de dependencia do xml cadastral

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Dependencias()
	Local cTipOde := ""

	B8Z->(dbSetOrder(1))
	If B8Z->(dbSeek(xFilial("B8Z")+B8A->B8A_CODOPE))

		InsInXMLTemp( MontaTag(2,'dependencias','',.T.,.F.,.T.) )

		While !B8Z->(Eof()) .And. B8Z->B8Z_CODOPE = B8A->B8A_CODOPE

			If B8Z->B8Z_TIPODE == "F"
				cTipOde := "Filial"
			ElseIf B8Z->B8Z_TIPODE == "S"
				cTipOde := "Sucursal"
			Else
				cTipOde := "Outras"
			EndIf

			InsInXMLTemp( MontaTag(4,'empresaDependente','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(6,'tipo',AllTrim(B8Z->B8Z_TIPODE),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'razaoSocial',B8Z->B8Z_NOMRAZ,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'CNPJ',B8Z->B8Z_CNPJ,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'enderecoDependente','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(8,'logradouro',B8Z->B8Z_NMLOGR,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'numLogradouro',B8Z->B8Z_NUMLOG,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'complemento',B8Z->B8Z_COMDEP,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'bairro',B8Z->B8Z_BAIRRO,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'municipioIBGE',B8Z->B8Z_CDIBGE,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'siglaUF',B8Z->B8Z_SIGLUF,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'cep',B8Z->B8Z_CODCEP,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'enderecoDependente','',.F.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'telefone','',.T.,.F.,.T.) )
			InsInXMLTemp( MontaTag(8,'codigoDDI',B8Z->B8Z_CODDDI,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'codigoDDD',B8Z->B8Z_CODDDD,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'numeroTel',B8Z->B8Z_TELEFO,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(8,'ramal',B8Z->B8Z_RAMAL,.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'telefone','',.F.,.T.,.T.) )
			InsInXMLTemp( MontaTag(6,'eMail',AllTrim(B8Z->B8Z_EMAIL),.T.,.T.,.T.) )
			InsInXMLTemp( MontaTag(4,'empresaDependente','',.F.,.T.,.T.) )
	
			B8Z->(dbSkip())

		EndDo

		InsInXMLTemp( MontaTag(2,'dependencias','',.F.,.T.,.T.) )

	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Epilogo

Funcao criada para escrever o epilogo do arquivo xml

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Epilogo()

	InsInXMLTemp( MontaTag(4,'epilogo','',.T.,.F.,.T.) )
	InsInXMLTemp( MontaTag(8,'hash',RetornaHash(),.T.,.T.,.T.) )
	InsInXMLTemp( MontaTag(4,'epilogo','',.F.,.T.,.T.) )

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaHash

Funcao criada para retornar o hash do arquivo

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetornaHash()
	Local cHash	:= ""

	If nArqHash > 0

		FClose(nArqHash)
		cHash := MD5File(HASHDIOPS)
		FErase(HASHDIOPS)

	EndIf

Return cHash

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DIOPSGetPwd

Funcao criada para que o usuario possa informar a senha da ANS a ser enviada criptografada no XML

@author timoteo.bega
@since 19/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function DIOPSGetPwd()
	Local oDlgSenha	:= Nil
	Local oGetSenha	:= Nil
	Local cSenha		:= Space(15)

	DEFINE DIALOG oDlgSenha Of GetWndDefault() TITLE "Informe a senha ANS" FROM 12, 30 TO 18,55
	@ .5,1 SAY "Senha: "
	@ 1.1,1 MSGET oGetSenha VAR cSenha PASSWORD
	DEFINE SBUTTON FROM 32,65 TYPE 1 ACTION oDlgSenha:End() ENABLE OF oDlgSenha
	ACTIVATE MSDIALOG oDlgSenha CENTERED

Return PADR( cSenha,15 )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ConCorCoop
Monta a tag do quadro Conta Corrente Cooperado

@author timoteo.bega
@since 20/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ConCorCoop()

	If TemConCor()

		InsInXMLTemp(MontaTag(2,'contaCorrenteCooperado','',.T.,.F.,.T.) )

		Do While !TRBCCC->(Eof())

			InsInXMLTemp(MontaTag(4,'lancContaCorrenteCooperado','',.T.,.F.,.T.) )

			InsInXMLTemp(MontaTag(6,'tipoImposto',TRBCCC->BUW_TIPO,.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'nomeImposto',AllTrim(TRBCCC->BUW_DENOMI),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataCompetencia',AllTrim(AjustaData(TRBCCC->BUW_DTCOMP)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'dataAdesaoRefis',AllTrim(AjustaData(TRBCCC->BUW_DTREFI)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'qtdeParcelas',AllTrim(Str(TRBCCC->BUW_NUMPAR)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorTotalFinanciado',AllTrim(Str(TRBCCC->BUW_VLRFIN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorTotalPago',AllTrim(Str(TRBCCC->BUW_VLRPAG)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorSaldoTrim',AllTrim(Str(TRBCCC->BUW_SLDFIN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'qtdeParcelasDevidas',AllTrim(Str(TRBCCC->BUW_QTPAIN)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorPagoTrim',AllTrim(Str(TRBCCC->BUW_VLPGTR)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'qtdeParcelasPagas',AllTrim(Str(TRBCCC->BUW_QTPAPG)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorAtualMone',AllTrim(Str(TRBCCC->BUW_ATUMON)),.T.,.T.,.T.) )
			InsInXMLTemp(MontaTag(6,'valorSaldoFinalTrim',AllTrim(Str(TRBCCC->BUW_SLDFIN)),.T.,.T.,.T.) )

			InsInXMLTemp(MontaTag(4,'lancContaCorrenteCooperado','',.F.,.T.,.T.) )

			TRBCCC->(dbSkip())

		EndDo

		InsInXMLTemp(MontaTag(2,'contaCorrenteCooperado','',.F.,.T.,.T.) )

	EndIf

	TRBCCC->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemConCor
Verifica se existem dados para o quadro conta corrente cooperado

@author timoteo.bega
@since 20/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemConCor()
	Local cSql		:= ""
	Local lRet		:= .T.

	cSql := "SELECT BUW_TIPO, BUW_DENOMI, BUW_DTCOMP, BUW_DTREFI, BUW_NUMPAR, BUW_VLRFIN, BUW_VLRPAG, BUW_SLDFIN, BUW_QTPAIN, BUW_VLPGTR, BUW_QTPAPG, BUW_ATUMON, BUW_SLDFIN "
	cSql += "FROM " + RetSqlName("BUW") + " WHERE BUW_FILIAL = '" + xFilial("BUW") + "' "
	cSql += " AND BUW_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND BUW_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND BUW_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND BUW_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND BUW_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCCC",.F.,.T.)

	lRet := !TRBCCC->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TemTriPas
Verifica se existem dados para o quadro conta tributo passivo

@author timoteo.bega
@since 02/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function TemTriPas()
	Local cSql		:= ""
	Local lRet		:= .T.

	cSql := "SELECT BUY_CONTA, BUY_DTCOMP, BUY_VLRINI, BUY_VLRPAG, BUY_ATUMON, BUY_SLDFIN "
	cSql += "FROM " + RetSqlName("BUY") + " WHERE BUY_FILIAL = '" + xFilial("BUY") + "' "
	cSql += " AND BUY_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND BUY_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND BUY_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND BUY_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND BUY_REFERE = '" + B3DRefere() + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCTP",.F.,.T.)

	lRet := !TRBCTP->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetTipOpe
Classifica o tipo de operadora para geração do XML

@author Roger C
@since 14/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetTipOpe(cCodOpe)

Local aArea	:= GetArea()
Default cCodOpe	:= ''

B2R->(dbSetOrder(1))
If B2R->(msSeek(xFilial('B2R')+cCodOpe,.F.))
	cRet	:= IIf(B2R->B2R_MODOPE=='1', 'padrao', IIf(B2R->B2R_MODOPE=='2', 'cooperativa', 'administradora' ) )  
Else
	MsgAlert('Não foi identificado o Tipo de Operadora. Será gerado o modelo padrão do XML.', 'Atenção: Verifique o Cadastro de Operadora.' ) 
	cRet	:= 'padrao'
EndIf

Return(cRet)
