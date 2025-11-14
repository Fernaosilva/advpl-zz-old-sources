#INCLUDE "JURA112B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//Define referente aos arrays aCmpProces \ aCmpAudPro \ aCmpsCompl \ aCmpAudObj
#DEFINE CAMPO		1		//Campo\Apelido
#DEFINE TITULO		2
#DEFINE TIPO		3
#DEFINE MASCARA		4
#DEFINE QUERYCAMPO	5

//Define referente ao array aColunas
#DEFINE PROCESSO	1	//Campos do processo NSZ
#DEFINE AUDPROCESS	2	//Campos auditados do processo O0F
#DEFINE AUDCOMPLE	3	//Campos auditados complementares O0C
#DEFINE AUDOBJETO	4	//Campos auditados do objeto O0G

Static cAba		:= STR0008	//"Auditoria"
Static cDescTab	:= ""

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA112B
Compara marcas da Auditoria 

@author  Rafael Tenorio da Costa
@since 	 12/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA112B()
	
	Local oGrid		:= Nil
	Local nRet		:= -1
	Local cPergunta	:= "JURA112B"
	
	/*	Pergunte() JURA112B
		MV_PAR01 - 1 Marca
		MV_PAR02 - 2 Marca
	*/
	
	//--------------------------------------------------------
	//@param cFunName     Nome da rotina de menu de processamento
	//@param cTitle       Titulo da rotina de menu
	//@param cDescription Descrição completa da rotina
	//@param bProcess     Bloco de código de processamento. O bloco recebe a variavel que informa que a rotina foi cancelada
	//@param cPerg        Nome do grupo de perguntas do dicionário de dados
	//--------------------------------------------------------
	oGrid := FWGridProcess():New(cPergunta, STR0001, STR0002, {|lEnd| nRet := Comparacao(oGrid, @lEnd)}, cPergunta, /*cGrid*/, /*lSaveLog*/)	//"Compara marcas da Auditoria"	//"Está rotina tem o objetivo de comparar duas marcas da Auditoria para assim exibir a evolução dos Processos."

	//Indica a quantidade de barras de processo
	oGrid:SetMeters(2)
			
	oGrid:Activate()
	oGrid:IsFinished()
	oGrid:DeActivate()
	FreeObj(oGrid)
	
	If nRet > 0
		ApMsgInfo(STR0003)	//"Comparação gerada com sucesso"
	ElseIf nRet == 0	
		ApMsgInfo(STR0004)	//"Não existe dados a serem processados com esses parâmetros"				
	EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Comparacao
Gera arquivo de comparação das auditorias

@author  Rafael Tenorio da Costa
@since 	 12/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Comparacao(oGrid, lEnd)

	Local nRet 		:= -1
	Local lContinua := .T.
	Local oExcel 	:= Nil
	
	oGrid:SetMaxMeter(5, 1, STR0005)	//"Validando parâmetros"
	
	//Efetua as validações antes de gerar a auditoria
	oGrid:SetIncMeter(1, STR0005)	//"Validando parâmetros"
	lContinua := ValidAudit()
	
	If lContinua
	
		cDescTab := I18n(STR0009, {DtoC(MV_PAR01), DtoC(MV_PAR02)})	//"Auditoria - Marca #1 x Marca #2"

		oGrid:SetIncMeter(1, STR0007)	//"Gerando Auditoria"	
		oExcel := FwMsExcel():New()
		GeraExcel(oExcel, oGrid)
			
		oExcel:DeActivate()
		FreeObj(oExcel)
	EndIf
	
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidAudit
Efetua as validações antes de comparar a auditoria

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidAudit()

	Local aArea		:= GetArea()
	Local lContinua := .T.
	
	//Valida marcas
	DbSelectArea("O0E")
	O0E->( DbSetOrder(1) )	//O0E_FILIAL + O0E_MARCA
	If !O0E->( DbSeek(xFilial("O0E") + DtoS(MV_PAR01)) ) .Or. !O0E->( DbSeek(xFilial("O0E") + DtoS(MV_PAR02)) )
		JurMsgErro(STR0006)	//"Marca Inválida"
		lContinua := .F.		
	EndIf 
	
	//Valida período
	If lContinua
		lContinua := J112aVldDt(MV_PAR01, MV_PAR02)
	EndIf

	RestArea(aArea)
	
Return lContinua

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraExcel
Gera o arquivo em excel com a comparação entre as marcas da auditoria

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GeraExcel(oExcel, oGrid)

	Local aArea		:= GetArea()
	Local aColunas	:= {}
	Local aLinha	:= {}
	Local nCont		:= 1
	Local cFilPro 	:= ""
	Local cCajuri 	:= ""
	Local nCmpsAud	:= 1
	Local nQtdCmpPro:= 1	
	Local nQtdCmpAud:= 0
	Local xContMar1 := Nil
	Local xContMar2 := Nil
	Local aGarantias:= {}
	Local aDespesa	:= {}
	Local aColGar	:= {}
	Local aColDes	:= {}
	Local cTabSql	:= ""
	Local aRetorno	:= {}
	Local nRegistros:= 0
	
	oGrid:SetIncMeter(1, STR0063)	//"Selecionando registros"

	//Cria aba e tabela	
	oExcel:AddWorkSheet(cAba)
	oExcel:AddTable(cAba, cDescTab)
	
	//Carrega campos e cria colunas do processo e auditados
	aColunas   := CarCampos(@oExcel)
	
	//Retorna Garantias e Despesas por colunas e cria as colunas no oExcel	
	aGarantias := ObjGarDes("NT2", @oExcel, @aColGar)
	aDespesa   := ObjGarDes("NT3", @oExcel, @aColDes)
	
	//Retorna dados principais da auditoria Processos\Objetos auditados
	aRetorno   := DadosAudit(aColunas)
	nRegistros := aRetorno[1]  
	cTabSql    := aRetorno[2]
	
	oGrid:SetIncMeter(1, STR0064)	//"Preenche planilha"
	
	oGrid:SetMaxMeter(nRegistros, 2, STR0081)	//"Comparando "
	oGrid:SetIncMeter(2, STR0081)				//"Comparando "
	
	//Campos complementares gravados
	DbSelectArea("O0C")
	O0C->( DbSetOrder(1) )	//O0C_FILIAL+DTOS(O0C_MARCA)+O0C_ENTAUD+O0C_CODAUD+O0C_CMPFOR	
	
	//------------------------------------
	//Gera linhas
	//------------------------------------
	While !(cTabSql)->( Eof() )
	
		cFilPro	:= &(cTabSql + "->NSZ_FILIAL")
		cCajuri	:= &(cTabSql + "->NSZ_COD")
		
		//Inclui campos do processo
		IncCmpsPro(@aLinha, aColunas[PROCESSO], cTabSql)
		
		//Atualiza Situação Atual		
		SitAtual(@aLinha, aColunas, cTabSql)
	
		//Inclui campos auditados do processo
		IncCmpsAud(@aLinha, aColunas[AUDPROCESS], cTabSql)
		
		//Inclui campos complementares auditados
		IncCmpsCom(@aLinha, aColunas[AUDCOMPLE], cFilPro, cCajuri)
		
		//Inclui campos auditados do objeto
		IncCmpsAud(@aLinha, aColunas[AUDOBJETO], cTabSql, .T.)		

		//Carrega colunas das garantias
		aLinha := IncCmpsVal(@aLinha, @aGarantias, aColGar, cFilPro, cCajuri)
		
		//Carrega colunas das despesas
		aLinha := IncCmpsVal(@aLinha, @aDespesa	 , aColDes, cFilPro, cCajuri)
		
		//Gera linha no excel
		oExcel:AddRow(cAba, cDescTab, aClone(aLinha))
		aSize(aLinha,0)
		
		oGrid:SetIncMeter(2, STR0081)	//"Comparando "
		
		(cTabSql)->( DbSkip() )
	EndDo
	(cTabSql)->( DbCloseArea() )
	
	aSize(aColunas	, 0)
	aSize(aLinha  	, 0)
	aSize(aGarantias, 0)
	aSize(aDespesa	, 0)
	aSize(aColGar	, 0)
	aSize(aColDes	, 0)
	aSize(aRetorno	, 0)
	
	//Grava arquivo
	oGrid:SetIncMeter(1, STR0065)		//"Grava arquivo"
	oGrid:SetMaxMeter(1, 2, STR0082)	//"Salvando e Abrindo arquivo"
	GrvArquivo(oExcel)

	RestArea(aArea)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CarCampos()
Carrega os campos que seram apresentados no excel.

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CarCampos(oExcel)

	Local aRetorno	 := {}
	Local aCmpProces := {}
	Local aCmpAudPro := {}
	Local aCmpsCompl := {}
	Local aCmpAudObj := {}	
	Local Aux		 := {}
	Local aCampos	 := {}
	Local cCampo  	 := ""
	Local cCmpQuery	 := ""	
	Local cTitulo 	 := ""
	Local nAlign  	 := 2	//1-Left, 2-Center, 3-Right 
	Local nFormat 	 := 1	//1-General, 2-Number, 3-Monetário, 4-DateTime
	Local lTotal  	 := .F.	//Indica se a coluna deve ser totalizada - será sempre .F. porque a linha do processo pode se repetir, por causa da quantidade de objetos por processo
	Local lAuditado	 := .F.	//Define se deve ser criada 2 colunas para cada campo, uma para cada marca
	Local nCont		 := 0
	Local nTipo		 := 0
	Local cTipo		 := ""
	Local aAux 		 := {}
	
	/*
		Campo
		Titulo
		Tipo
		Mascara
		Query do campo
	*/
	
	//Campos do processo
	Aadd(aCmpProces, {"NSZ_FILIAL" 		, STR0010, "C" , ""								, ""	})				//"Filial"	
	Aadd(aCmpProces, {"NSZ_COD"			, STR0011, "C" , ""								, ""	})				//"Assunto Jurídico"
	Aadd(aCmpProces, {"NYB_DESC"		, STR0012, "C" , ""								, ""	})				//"Tipo Assunto Jurídico"
	Aadd(aCmpProces, {"SIT_ATUAL"		, STR0069, "C" , ""								, "'" + STR0070 + "'"})	//"Situação Atual"		 "Andamento Estoque"	
	Aadd(aCmpProces, {"A1_NOME"			, STR0013, "C" , ""								, ""	})				//"Cliente"
	Aadd(aCmpProces, {"NSZ_NUMCAS"		, STR0014, "C" , ""								, ""	})				//"Caso"
	Aadd(aCmpProces, {"POLO_EMPRE"		, STR0015, "C" , ""								, "(CASE WHEN RTRIM(LTRIM(UPPER(SA1.A1_NOME))) = RTRIM(LTRIM(UPPER(NSZ_PATIVO))) THEN '" + STR0059 + "' ELSE '" + STR0060 + "' END)"})	//"Polo Empresa"	//"Polo Ativo"	//"Polo Passivo"
	Aadd(aCmpProces, {"NSZ_PATIVO"		, STR0016, "C" , ""								, ""	})	//"Polo Ativo"
	Aadd(aCmpProces, {"NSZ_PPASSI"		, STR0017, "C" , ""								, ""	})	//"Polo Passivo"
	Aadd(aCmpProces, {"NUQ_ESTADO"		, STR0019, "C" , ""								, ""	})	//"Estado"
	Aadd(aCmpProces, {"NQ6_DESC"		, STR0020, "C" , ""								, ""	})	//"Comarca"
	Aadd(aCmpProces, {"NQC_DESC"		, STR0021, "C" , ""								, ""	})	//"Foro"
	Aadd(aCmpProces, {"NQE_DESC"		, STR0029, "C" , ""								, ""	})	//"Vara"
	Aadd(aCmpProces, {"NUQ_NUMPRO"		, STR0030, "C" , "@R XXXXXXX-XX.XXXX.X.XX.XXXX"	, ""	})	//"Processo"
	Aadd(aCmpProces, {"A2_NOME"			, STR0087, "C" , ""								, ""	})	//"Escritório Credenciado"
	Aadd(aCmpProces, {"NSZ_DTINCL"		, STR0031, "D" , ""								, ""	})	//"Inclusão"
	Aadd(aCmpProces, {"NQ1_DESC"		, STR0032, "C" , ""								, ""	})	//"Natureza"
	Aadd(aCmpProces, {"NSZ_DETALH"		, STR0033, "M" , ""								, RetCmpMemo("NSZ_DETALH")})	//"Detalhe"	- apenas para forçar o retorno na query	
	Aadd(aCmpProces, {"NQU_DESC"		, STR0034, "C" , ""								, ""	})						//"Ação"
	Aadd(aCmpProces, {"NSZ_VLCAUS"		, STR0035, "N" , ""								, ""	})						//"Valor Causa"
	Aadd(aCmpProces, {"NSZ_VACAUS"		, STR0036, "N" , ""								, ""	})						//"Valor Causa Atualizado"
	
	//Campos complementares não auditados
	aAux := J112aCmpCo("2")
	
	For nCont:= 1 To Len(Aux)
	
		cCampo 	  := AllTrim(aAux[nCont][1])
		cTipo  	  := JurX3Info(cCampo, "X3_TIPO")
		cCmpQuery := ""
		
		If cTipo == "M"
			cCmpQuery := RetCmpMemo(cCampo)
		EndIf
	
		Aadd(aCmpProces, {cCampo, AllTrim(aAux[nCont][3]), cTipo, "", cCmpQuery})
	Next nCont
	
	//Campos auditados processo
	//Apelido dos campos deve ter no maximo 7 caracteres, porque ira incluir (M1_ ou M2_)
	Aadd(aCmpAudPro, {"A1NOME"	, STR0037, "C" , ""	, "A1_NOME"		})	//"Cliente Auditado"
	Aadd(aCmpAudPro, {"CTTDESC"	, STR0038, "C" , ""	, "CTT_DESC01"	})	//Centro de Custo
	Aadd(aCmpAudPro, {"NRBDESC"	, STR0039, "C" , ""	, "NRB_DESC"	})	//Área
	Aadd(aCmpAudPro, {"NRLDESC"	, STR0040, "C" , ""	, "NRL_DESC"	})	//Sub-Área
	Aadd(aCmpAudPro, {"DTPROV"	, STR0041, "D" , ""	, "O0F_DTPROV"	})	//Data Provisão
	Aadd(aCmpAudPro, {"CTOSIMB"	, STR0042, "C" , ""	, "CTO_SIMB"	})	//Moeda provisão
	Aadd(aCmpAudPro, {"VLPROV"	, STR0043, "N" , ""	, "O0F_VLPROV"	})	//Provável
	Aadd(aCmpAudPro, {"VAPROV"	, STR0044, "N" , ""	, "O0F_VAPROV"	})	//Provável Atualizado
	Aadd(aCmpAudPro, {"VLPRPO"	, STR0045, "N" , ""	, "O0F_VLPRPO"	})	//Possível
	Aadd(aCmpAudPro, {"VLPPOA"	, STR0046, "N" , ""	, "O0F_VLPPOA"	})	//Possível Atualizado
	Aadd(aCmpAudPro, {"VLPRRE"	, STR0047, "N" , ""	, "O0F_VLPRRE"	})	//Remoto
	Aadd(aCmpAudPro, {"VLPREA"	, STR0048, "N" , ""	, "O0F_VLPREA"	})	//Remoto Atualizado
	Aadd(aCmpAudPro, {"VCPROV"	, STR0049, "N" , ""	, "O0F_VCPROV"	})	//Correção Provável
	Aadd(aCmpAudPro, {"VJPROV"	, STR0050, "N" , ""	, "O0F_VJPROV"	})	//Juros Provável
	Aadd(aCmpAudPro, {"VLFINA"	, STR0051, "N" , ""	, "O0F_VLFINA"	})	//Valor Final
	Aadd(aCmpAudPro, {"VAFINA"	, STR0052, "N" , ""	, "O0F_VAFINA"	})	//Valor Final Atualizado
	Aadd(aCmpAudPro, {"DTULAT"	, STR0053, "D" , ""	, "O0F_DTULAT"	})	//Última Atualização
	Aadd(aCmpAudPro, {"SITUAC"	, STR0054, "C" , ""	, "(CASE WHEN O0F_SITUAC = '1' THEN '" + STR0061 + "' ELSE '" + STR0062 + "' END)"})	//Situação	//"Em andamento"	//"Encerrado"
	Aadd(aCmpAudPro, {"DTENCE"	, STR0055, "D" , ""	, "O0F_DTENCE"	})	//Encerramento
	Aadd(aCmpAudPro, {"DTREAB"	, STR0056, "D" , ""	, "O0F_DTREAB"	})	//Reabertura
	Aadd(aCmpAudPro, {"NQIDESC"	, STR0057, "C" , ""	, "NQI_DESC"	})	//Motivo Encerramento	
	Aadd(aCmpAudPro, {"DETENC"	, STR0058, "M" , ""	, RetCmpMemo("O0F_DETENC")})	//Detalhe Encerramento - apenas para forçar o retorno na query
	
	//Campos auditados objetos
	//Apelido dos campos deve ter no maximo 7 caracteres, porque ira incluir (M1_ ou M2_)	
	Aadd(aCmpAudObj, {"NSPDESC"	, STR0083, "C" , ""	, "NSP_DESC"	})	//"Tipo Objeto"
	Aadd(aCmpAudObj, {"NQ7DESC"	, STR0084, "C" , ""	, "NQ7_DESC"	})	//"Risco Objeto"
	Aadd(aCmpAudObj, {"PEINVL"	, STR0088, "C" , ""	, "(CASE WHEN O0G_PEINVL = '1' THEN '" + STR0092 + "' ELSE '" + STR0093 + "' END)"	})	//"Objeto Inestimável"	//"Sim"	//"Não"
	Aadd(aCmpAudObj, {"PEVLR"	, STR0085, "N" , ""	, "O0G_PEVLR"	})	//"Valor Objeto"
	Aadd(aCmpAudObj, {"PEVLRA"	, STR0086, "N" , ""	, "O0G_PEVLRA"	})	//"Valor Atualizado Objeto"
	Aadd(aCmpAudObj, {"INECON"	, STR0089, "C" , ""	, "(CASE WHEN O0G_INECON = '1' THEN '" + STR0092 + "' ELSE '" + STR0093 + "' END)"	})	//"Contigência Inestimável"	//"Sim"	//"Não"
	Aadd(aCmpAudObj, {"VLCONT"	, STR0090, "N" , ""	, "O0G_VLCONT"	})	//"Valor Contigência"
	Aadd(aCmpAudObj, {"VLCONA"	, STR0091, "N" , ""	, "O0G_VLCONA"	})	//"Valor Atualizado Contigência"
		
	//Campos complementares auditados
	aAux := CmpsComple()
	
	For nCont:= 1 To Len(aAux)
		
		cCampo 	  := AllTrim(aAux[nCont][1])
		cTipo  	  := JurX3Info(cCampo, "X3_TIPO")
		cTipo	  := IIF(Empty(cTipo), "C", cTipo)
		cCmpQuery := ""
		
		If cTipo == "M"
			cCmpQuery := RetCmpMemo(cCampo)
		EndIf
	
		Aadd(aCmpsCompl, {cCampo, AllTrim(aAux[nCont][2]), cTipo, "", cCmpQuery})
	Next nCont
	
	//Criar colunas no Excel
	aAux := {}
	Aadd(aAux, {aCmpProces, .F.}) 
	Aadd(aAux, {aCmpAudPro, .T.})
	Aadd(aAux, {aCmpsCompl, .T.})
	Aadd(aAux, {aCmpAudObj, .T.})

	For nTipo:= 1 To Len(aAux)
		
		aCampos   := aAux[nTipo][1]
		lAuditado := aAux[nTipo][2]
	
		For nCont:= 1 To Len(aCampos)
	
			cTitulo := aCampos[nCont][TITULO]
	
			//1-General, 2-Number, 3-Monetário, 4-DateTime		
			Do Case
				Case aCampos[nCont][TIPO] $ "C|M"
					nFormat := 1
					nAlign  := IIF(aCampos[nCont][TIPO] == "M", 1, 2)	//1-Left, 2-Center, 3-Right
				Case aCampos[nCont][TIPO] $ "N"
					nFormat := 3
					nAlign  := 1	//1-Left, 2-Center, 3-Right
				Case aCampos[nCont][TIPO] $ "D"
					nFormat := 4
					nAlign  := 2	//1-Left, 2-Center, 3-Right
			End Case
			
			If lAuditado
				oExcel:AddColumn(cAba, cDescTab, cTitulo + " " + DtoC(MV_PAR01), nAlign, nFormat, lTotal)	//1ª Marca
				oExcel:AddColumn(cAba, cDescTab, cTitulo + " " + DtoC(MV_PAR02), nAlign, nFormat, lTotal)	//2ª Marca
			Else
				oExcel:AddColumn(cAba, cDescTab, cTitulo, nAlign, nFormat, lTotal)
			EndIf
		Next nCont
	Next nTipo
	
	Aadd(aRetorno, aClone(aCmpProces)) 
	Aadd(aRetorno, aClone(aCmpAudPro))
	Aadd(aRetorno, aClone(aCmpsCompl))
	Aadd(aRetorno, aClone(aCmpAudObj))
	
	aSize(aCmpProces, 0) 
	aSize(aCmpAudPro, 0)
	aSize(aCmpsCompl, 0)
	aSize(aCmpAudObj, 0)
	aSize(Aux		, 0) 
	aSize(aCampos	, 0)

Return aRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} RetCmpMemo()
Retorna a query que sera executada para retonar o valor do campo memo

@author  Rafael Tenorio da Costa
@since 	 01/02/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RetCmpMemo(cCampo)

	Local cCampoQry := ""
	Local cBanco 	:= Upper( TcGetDb() )
	Local cQuant 	:= cValToChar(500)
	
	Do  Case
		Case cBanco == "ORACLE"
			cCampoQry := "TO_CHAR(SUBSTR(" + cCampo + ", 1, " + cQuant + "))"
		Case cBanco == "MSSQL"
			cCampoQry := "CAST(" + cCampo + " AS VARCHAR(" + cQuant + "))"
		Case cBanco == "DB2"
			cCampoQry := "CAST(SUBSTR(" + cCampo + ", 1, " + cQuant + ") AS VARCHAR(" + cQuant + "))"
	End Case		

Return cCampoQry

//-------------------------------------------------------------------
/*/{Protheus.doc} ObjGarDes()
Retorna os valores dos Objetos, Garantias e Despesas por tipo

@author  Rafael Tenorio da Costa
@since 	 13/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ObjGarDes(cTabela, oExcel, aColVal)

	Local aArea 	:= GetArea()
	Local cSql		:= ""
	Local aSql		:= {}
	Local aCampos	:= {}
	Local cTipo		:= ""
	Local cTitulo 	:= ""
	Local nCont		:= 1

	Do Case
	
		Case cTabela == "NSY"
		
			aCampos := {"O0G_FILPRO", "O0G_CAJURI", "O0G_MARCA", "O0G_CPEVLR", "NSP_DESC", "O0G_PEVLR", "O0G_PEVLRA"}
		
			cSql := " SELECT O0G_FILPRO, O0G_CAJURI, O0G_MARCA, O0G_CPEVLR, NSP_DESC, SUM(O0G_PEVLR) O0G_PEVLR, SUM(O0G_PEVLRA) O0G_PEVLRA"
			cSql += " FROM " + RetSqlName("O0G") + " O0G LEFT JOIN " + RetSqlName("NSP") + " NSP" 
			cSql += 	" ON NSP_FILIAL = '" + xFilial("NSP") + "' AND O0G_CPEVLR = NSP_COD AND NSP.D_E_L_E_T_ = ' '"
			cSql += " WHERE O0G_FILIAL = '" + xFilial("O0G") + "' AND"  
			cSql += 	 " (O0G_MARCA = '" + DtoS(MV_PAR01) + "' OR O0G_MARCA = '" + DtoS(MV_PAR02) + "') AND"
			cSql += 	 " (O0G_PEVLR > 0 OR O0G_PEVLRA > 0) AND"
			cSql += 	 " O0G.D_E_L_E_T_ = ' '"
			cSql += " GROUP BY O0G_FILPRO, O0G_CAJURI, O0G_MARCA, O0G_CPEVLR, NSP_DESC"		
		
		Case cTabela == "NT2"
		
			aCampos := {"O0H_FILPRO", "O0H_CAJURI", "O0H_MARCA", "O0H_CTPGAR", "NQW_DESC", "O0H_VALOR", "O0H_VLRATU"}
		
			cSql := " SELECT O0H_FILPRO, O0H_CAJURI, O0H_MARCA, O0H_CTPGAR, NQW_DESC, SUM(O0H_VALOR) O0H_VALOR, SUM(O0H_VLRATU) O0H_VLRATU"
			cSql += " FROM " + RetSqlName("O0H") + " O0H LEFT JOIN " + RetSqlName("NQW") + " NQW" 
			cSql += 	" ON NQW_FILIAL = '" + xFilial("NQW") + "' AND O0H_CTPGAR = NQW_COD AND NQW.D_E_L_E_T_ = ' '"
			cSql += " WHERE O0H_FILIAL = '" + xFilial("O0H") + "' AND"  
			cSql += 	 " (O0H_MARCA = '" + DtoS(MV_PAR01) + "' OR O0H_MARCA = '" + DtoS(MV_PAR02) + "') AND"
			cSql += 	 " (O0H_VALOR > 0 OR O0H_VLRATU > 0) AND"
			cSql += 	 " O0H.D_E_L_E_T_ = ' '"
			cSql += " GROUP BY O0H_FILPRO, O0H_CAJURI, O0H_MARCA, O0H_CTPGAR, NQW_DESC"
		
		Case cTabela == "NT3"
		
			aCampos := {"O0I_FILPRO", "O0I_CAJURI", "O0I_MARCA", "O0I_CTPDES", "NSR_DESC", "O0I_VALOR", "O0I_VALOR"}
		
			cSql := " SELECT O0I_FILPRO, O0I_CAJURI, O0I_MARCA, O0I_CTPDES, NSR_DESC, SUM(O0I_VALOR) O0I_VALOR, SUM(O0I_VALOR) O0I_VALOR"
			cSql += " FROM " + RetSqlName("O0I") + " O0I LEFT JOIN " + RetSqlName("NSR") + " NSR" 
			cSql += 	" ON NSR_FILIAL = '" + xFilial("NSR") + "' AND O0I_CTPDES = NSR_COD AND NSR.D_E_L_E_T_ = ' '"
			cSql += " WHERE O0I_FILIAL = '" + xFilial("O0I") + "' AND"  
			cSql += 	 " (O0I_MARCA = '" + DtoS(MV_PAR01) + "' OR O0I_MARCA = '" + DtoS(MV_PAR02) + "') AND"
			cSql += 	 " O0I_VALOR > 0 AND"
			cSql += 	 " O0I.D_E_L_E_T_ = ' '"
			cSql += " GROUP BY O0I_FILPRO, O0I_CAJURI, O0I_MARCA, O0I_CTPDES, NSR_DESC"		
		
	End Case
	
	aSql := JurSQL(cSql, aCampos)
	
	//Cria colunas
	For nCont:= 1 To Len(aSql)
	
		cTipo	:= aSql[nCont][4]			//Tipo Objeto, Garantia, Despesa
		cTitulo := AllTrim(aSql[nCont][5])	//Descricao do Tipo 
	
		If Ascan(aColVal, {|x| x[1] == cTipo}) == 0
		
			Aadd(aColVal, {cTipo, cTitulo})
		
			oExcel:AddColumn(cAba, cDescTab, cTitulo + " " + DtoC(MV_PAR01), 1, 3, .T.)	//1ª Marca
			oExcel:AddColumn(cAba, cDescTab, cTitulo + " " + DtoC(MV_PAR02), 1, 3, .T.)	//2ª Marca
		EndIf	
	Next nCont
	
	RestArea(aArea)

Return aSql

//-------------------------------------------------------------------
/*/{Protheus.doc} IncCmpsPro
Inclui campos do processo na linha.

@author  Rafael Tenorio da Costa
@since 	 18/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IncCmpsPro(aLinha, aCmpProces, cTabSql)

	Local nCmpsPro   := 1
	Local xConteudo  := ""
	Local nQtdCmpPro := Len(aCmpProces)

	//Campos do processo
	For nCmpsPro:=1 To nQtdCmpPro
	
		xConteudo := &(cTabSql + "->" + aCmpProces[nCmpsPro][CAMPO])

		xConteudo := TrataCampo(xConteudo, aCmpProces[nCmpsPro])
			
		Aadd(aLinha, xConteudo)
	Next nCmpsPro

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} SitAtual
Inclui campos do processo na linha.

@author  Rafael Tenorio da Costa
@since 	 18/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function	SitAtual(aLinha, aColunas, cTabSql) 

	Local nPosSitAtu := 0
	Local aCmpProces := aColunas[PROCESSO]
	Local cSituacao1 := ""
	Local cSituacao2 := ""
	Local cDtReab2	 := ""
	Local cSitAtual  := ""
	
	nPosSitAtu := aScan(aCmpProces, {|x| x[CAMPO] == "SIT_ATUAL"})
	
	If nPosSitAtu > 0
	
		cSituacao1 := AllTrim( Upper( &(cTabSql + "->M1_SITUAC") ) )
		cSituacao2 := AllTrim( Upper( &(cTabSql + "->M2_SITUAC") ) )
		cDtReab2   := AllTrim( Upper( &(cTabSql + "->M2_DTREAB") ) )
	
		Do Case
			Case Empty(cSituacao1) .And. cSituacao2 == "EM ANDAMENTO" .And. Empty(cDtReab2)
				cSitAtual := STR0071	//Caso Novo
			Case (cSituacao1 == "ENCERRADO" .Or. !Empty(cDtReab2)) .And. cSituacao2 == "EM ANDAMENTO"
				cSitAtual := STR0022	//Caso Reaberto
			Case cSituacao1 == "ENCERRADO" .Or. cSituacao2 == "ENCERRADO"
				cSitAtual := STR0018	//Encerrado no Mês
			OTherWise
				cSitAtual := STR0070	//Andamento Estoque
		End Case
		
		//Atualiza situação atual
		aLinha[nPosSitAtu] := cSitAtual
	EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} IncCmpsAud
Inclui campos auditados na linha.

@author  Rafael Tenorio da Costa
@since 	 18/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IncCmpsAud(aLinha, aColCmpAud, cTabSql)

	Local nCmpsAud   := 1
	Local xContMar1  := ""
	Local xContMar2  := ""
	Local nQtdCmpAud := Len(aColCmpAud)

	//Campos auditados
	For nCmpsAud:=1 To nQtdCmpAud
	
		xContMar1 := &(cTabSql + "->M1_" + aColCmpAud[nCmpsAud][CAMPO])
		xContMar2 := &(cTabSql + "->M2_" + aColCmpAud[nCmpsAud][CAMPO])
		
		xContMar1 := TrataCampo(xContMar1, aColCmpAud[nCmpsAud])
		xContMar2 := TrataCampo(xContMar2, aColCmpAud[nCmpsAud])
		
		Aadd(aLinha, xContMar1)
		Aadd(aLinha, xContMar2)
	Next nCmpsAud

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CmpsComple()
Retorna os valores dos Objetos, Garantias e Despesas por tipo

@author  Rafael Tenorio da Costa
@since 	 13/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CmpsComple()

	Local aArea	:= GetArea()
	Local cSql	:= "" 
		
	cSql := " SELECT O0C_CMPFOR, O0B_TITULO"
	cSql += " FROM " + RetSqlName("O0C") + " O0C INNER JOIN " + RetSqlName("O0B") + " O0B"
	cSql += 	" ON O0B_FILIAL = '" + xFilial("O0B") + "' AND (O0C_CMPFOR = O0B_CAMPO OR O0C_CMPFOR = O0B_FORMUL)"
	cSql += " WHERE O0C_FILIAL = '" + xFilial("O0C") + "'"
	cSql += 	" AND (O0C_MARCA = '" + DtoS(MV_PAR01) + "' OR O0C_MARCA = '" + DtoS(MV_PAR02) + "')"
	cSql += 	" AND O0C.D_E_L_E_T_ = ' '"
	cSql += 	" AND O0B.D_E_L_E_T_ = ' '"
	cSql += " GROUP BY O0C_CMPFOR, O0B_TITULO"
	
	aSql := JurSQL(cSql, "*")
	
	RestArea(aArea)
	
Return aSql

//-------------------------------------------------------------------
/*/{Protheus.doc} DadosAudit()
Retorna dados principais da auditoria Processos\Objetos auditados

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DadosAudit(aColunas)

	Local cTabSql 	:= GetNextAlias()
	Local cSql	  	:= ""
	Local cSqlQtd	:= "SELECT COUNT(1) QTD FROM ( "
	Local nQuant	:= 0
	
	//Monta query principal
	cSql := "SELECT * FROM"
	  
		cSql += " ( SELECT * FROM"
		
			//Query com dados da auditoria por marca1
			cSql += " ( "
			cSql += SqlAuditor("M1", MV_PAR01, aColunas)
			cSql += " ) MARCA1"
			
		cSql += " FULL JOIN"
			
			//Query com dados da auditoria por marca2
			cSql += " ( "
			cSql += SqlAuditor("M2", MV_PAR02, aColunas)
			cSql += " ) MARCA2"
			
		cSql += " ON M1_O0F_FILPRO = M2_O0F_FILPRO AND M1_O0F_CAJURI = M2_O0F_CAJURI AND M1_O0G_COD = M2_O0G_COD"
			
		cSql += ") AUDITADOS"
		
	cSql += " LEFT JOIN"
		
	  	//Query com dados do processo
		cSql += " ( " 
		cSql += SqlProcess( aColunas[PROCESSO] )
		cSql += " ) PROCESSO"		

	cSql += " ON (M1_O0F_FILPRO = NSZ_FILIAL AND M1_O0F_CAJURI = NSZ_COD) OR (M2_O0F_FILPRO = NSZ_FILIAL AND M2_O0F_CAJURI = NSZ_COD)"
	
	//Executa query para retornar a quantidade
	cSqlQtd := cSqlQtd + cSql + " ) QUANTIDADE"
	cSqlQtd := ChangeQuery(cSqlQtd)
	DbUseArea(.T., "TOPCONN", TcGenQry(,,cSqlQtd), cTabSql, .F., .T.)
	
	If !(cTabSql)->( Eof() )
		nQuant := (cTabSql)->QTD
	EndIf
	(cTabSql)->( DbCloseArea() )
	
	//Executa query principal	
	cSql += " ORDER BY NSZ_FILIAL, NSZ_COD"
	cSql := ChangeQuery(cSql)
	DbUseArea(.T., "TOPCONN", TcGenQry(,,cSql), cTabSql, .F., .T.)
	
Return {nQuant, cTabSql}

//-------------------------------------------------------------------
/*/{Protheus.doc} SqlProcess()
Retorna a query com dados retirados do processo 

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SqlProcess(aCmpProces)

	Local cSql	  := ""
	Local cCampos := ""
	Local nCont	  := 1
	
	//Carrega campos do processo
	For nCont:=1 To Len(aCmpProces)
		cCampos += aCmpProces[nCont][QUERYCAMPO] + " " + aCmpProces[nCont][CAMPO] + ", "
	Next nCont
	cCampos := SubStr(cCampos, 1, Len(cCampos) - 2)
	
	cSql := " SELECT " + cCampos
		 
 	//Auditoria x Processo
	cSql += " FROM " + RetSqlName("NSZ") + " NSZ"
		
	//Tipo de Assunto jurídico
	cSql += " LEFT JOIN " + RetSqlName("NYB") + " NYB"
	cSql += 	" ON NYB_FILIAL = '" + xFilial("NYB") + "' AND NSZ_TIPOAS = NYB_COD AND NYB.D_E_L_E_T_ = ' '"
	
	//Cliente
	cSql += " LEFT JOIN " + RetSqlName("SA1") + " SA1"
	cSql += 	" ON A1_FILIAL = '" + xFilial("SA1") + "' AND NSZ_CCLIEN = A1_COD AND NSZ_LCLIEN = A1_LOJA AND SA1.D_E_L_E_T_ = ' '"
	
	//Instancias
	cSql += " LEFT JOIN " + RetSqlName("NUQ") + " NUQ"
	cSql += 	" ON NSZ_FILIAL = NUQ_FILIAL AND NSZ_COD = NUQ_CAJURI AND NUQ_INSATU = '1' AND NUQ.D_E_L_E_T_ = ' '"
	
	//Comarca
	cSql += " LEFT JOIN " + RetSqlName("NQ6") + " NQ6"
	cSql += 	" ON NQ6_FILIAL = '" + xFilial("NQ6") + "' AND NUQ_CCOMAR = NQ6_COD AND NQ6.D_E_L_E_T_ = ' '"
	
	//Foro
	cSql += " LEFT JOIN " + RetSqlName("NQC") + " NQC"
	cSql += 	" ON NQC_FILIAL = '" + xFilial("NQC") + "' AND NUQ_CCOMAR = NQC_CCOMAR AND NUQ_CLOC2N = NQC_COD AND NQC.D_E_L_E_T_ = ' '"
	
	//Vara
	cSql += " LEFT JOIN " + RetSqlName("NQE") + " NQE"
	cSql += 	" ON NQ6_FILIAL = '" + xFilial("NQE") + "' AND NUQ_CLOC2N = NQE_CLOC2N AND NUQ_CLOC3N = NQE_COD AND NQE.D_E_L_E_T_ = ' '"
	
	//Fornecedor \ Escritorio Credenciado
	cSql += " LEFT JOIN " + RetSqlName("SA2") + " SA2"
	cSql += 	" ON A2_FILIAL = '" + xFilial("SA2") + "' AND NUQ_CCORRE = A2_COD AND NUQ_LCORRE = A2_LOJA AND SA2.D_E_L_E_T_ = ' '"
	
	//Natureza
	cSql += " LEFT JOIN " + RetSqlName("NQ1") + " NQ1"
	cSql += 	" ON NQ1_FILIAL = '" + xFilial("NQ1") + "' AND NUQ_CNATUR = NQ1_COD AND NQ1.D_E_L_E_T_ = ' '"
	
	//Tipo da ação
	cSql += " LEFT JOIN " + RetSqlName("NQU") + " NQU"
	cSql += 	" ON NQU_FILIAL = '" + xFilial("NQU") + "' AND NUQ_CTIPAC = NQU_COD AND NQU.D_E_L_E_T_ = ' '"
	
	cSql += " WHERE NSZ.D_E_L_E_T_ = ' '"
	
Return cSql

//-------------------------------------------------------------------
/*/{Protheus.doc} SqlAuditor()
Retorna a query de auditoria por marca com informações dos Campos auditados e Objetos

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SqlAuditor(cMarca, dMarca, aColunas)

	Local cSql	  	 := ""
	Local cCampos 	 := ""
	Local nCont	   	 := 1
	Local aCmpAudPro := aColunas[AUDPROCESS]
	Local aCmpAudObj := aColunas[AUDOBJETO]
	
	//Inclui os campos chave utilizados no ON do FULL JOIN
	cCampos := "ISNULL(O0F_FILPRO, '') " + cMarca + "_O0F_FILPRO, " 
	cCampos += "ISNULL(O0F_CAJURI, '') " + cMarca + "_O0F_CAJURI, "
	cCampos += "ISNULL(O0G_COD	 , '') " + cMarca + "_O0G_COD, "
	
	//Carrega campos do processo auditados inclui identificador de cada marca no nome
	For nCont:=1 To Len(aCmpAudPro)
		cCampos += aCmpAudPro[nCont][QUERYCAMPO] + " " + cMarca + "_" + aCmpAudPro[nCont][CAMPO] + ", "
	Next nCont
	
	//Carrega campos do objeto auditados inclui identificador de cada marca no nome
	For nCont:=1 To Len(aCmpAudObj)
		cCampos += aCmpAudObj[nCont][QUERYCAMPO] + " " + cMarca + "_" + aCmpAudObj[nCont][CAMPO] + ", "
	Next nCont
	cCampos := SubStr(cCampos, 1, Len(cCampos) - 2)
	
	cSql := " SELECT " + cCampos
		 
 	//Auditoria de Processo
	cSql += " FROM " + RetSqlName("O0F") + " O0F"
	
 	//Auditoria de Objeto
	cSql += " LEFT JOIN " + RetSqlName("O0G") + " O0G"
	cSql += 	" ON O0F_FILIAL = O0G_FILIAL AND O0F_MARCA = O0G_MARCA AND O0F_FILPRO = O0G_FILPRO AND O0F_CAJURI = O0G_CAJURI AND O0G.D_E_L_E_T_ = ' '"	
	
	//Cliente auditado
	cSql += " LEFT JOIN " + RetSqlName("SA1") + " SA1"
	cSql += 	" ON A1_FILIAL = '" + xFilial("SA1") + "' AND O0F_CCLIEN = A1_COD AND O0F_LCLIEN = A1_LOJA AND SA1.D_E_L_E_T_ = ' '"
	
	//Area juridica
	cSql += " LEFT JOIN " + RetSqlName("NRB") + " NRB"
	cSql += 	" ON NRB_FILIAL = '" + xFilial("NRB") + "' AND O0F_CAREAJ = NRB_COD AND NRB.D_E_L_E_T_ = ' '"
	
	//Sub Area juridica
	cSql += " LEFT JOIN " + RetSqlName("NRL") + " NRL"
	cSql += 	" ON NRL_FILIAL = '" + xFilial("NRL") + "' AND O0F_CAREAJ = NRL_CAREA AND O0F_CSUBAR = NRL_COD AND NRL.D_E_L_E_T_ = ' '"
	
	//Centro de custo
	cSql += " LEFT JOIN " + RetSqlName("CTT") + " CTT"
	cSql += 	" ON " + IIF( Empty( xFilial("CTT") ), "CTT_FILIAL = '" + xFilial("CTT") + "'", "O0F_FILPRO = CTT_FILIAL" ) + " AND"  
	cSql +=			" O0F_CCUSTO = CTT_CUSTO AND CTT.D_E_L_E_T_ = ' '"
	
	//Moeda
	cSql += " LEFT JOIN " + RetSqlName("CTO") + " CTO"
	cSql += 	" ON O0F_FILPRO = CTO_FILIAL AND O0F_CMOPRO = CTO_MOEDA AND CTO.D_E_L_E_T_ = ' '"
	
	//Motivo do Encerramento
	cSql += " LEFT JOIN " + RetSqlName("NQI") + " NQI"
	cSql += 	" ON NQI_FILIAL = '" + xFilial("NQI") + "' AND O0F_CMOENC = NQI_COD AND NQI.D_E_L_E_T_ = ' '"
	
	//Tipo do Objeto
	cSql += " LEFT JOIN " + RetSqlName("NSP") + " NSP"
	cSql += 	" ON NSP_FILIAL = '" + xFilial("NSP") + "' AND O0G_CPEVLR = NSP_COD AND NSP.D_E_L_E_T_ = ' '"
	
	//Prognóstico do Objeto
	cSql += " LEFT JOIN " + RetSqlName("NQ7") + " NQ7"
	cSql += 	" ON NQ7_FILIAL = '" + xFilial("NQ7") + "' AND O0G_CPROG = NQ7_COD AND NQ7.D_E_L_E_T_ = ' '"
	
	cSql += " WHERE "
	cSql += 	" O0F_FILIAL = '" + xFilial("O0F") + "' AND "
	cSql += 	" O0F_MARCA  = '" + DtoS(dMarca) + "' AND "
	cSql += 	" O0F.D_E_L_E_T_ = ' '"
	
Return cSql

//-------------------------------------------------------------------
/*/{Protheus.doc} TrataCampo()
Formata o campo para a apresentação no arquivo

@author  Rafael Tenorio da Costa
@since 	 16/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TrataCampo(xConteudo, aCampo)

	Local cTipo	   := aCampo[TIPO]
	Local cMascara := aCampo[MASCARA]
	
	Do Case
	
		//Caractere ou Memo
		Case cTipo $ "C|M"
			xConteudo := AllTrim(xConteudo)
			
			If !Empty(cMascara)
				xConteudo := TransForm(xConteudo, cMascara)
			EndIf
		
		//Numero
		Case cTipo == "N"
			xConteudo := IIF(Empty(xConteudo), 0, xConteudo)
		
		//4-DateTime
		OtherWise
			xConteudo := StoD(xConteudo)
		
	End Case

Return xConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} IncCmpsCom
Inclui campos complementares auditados na linha.

@author  Rafael Tenorio da Costa
@since 	 18/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IncCmpsCom(aLinha, aColCmpCom, cFilPro, cCajuri)

	Local nCmpsCom   := 1
	Local cChaveO0F  := ""
	Local xContMar1  := ""
	Local xContMar2	 := ""
	Local nQtdCmpCom := Len(aColCmpCom)		
	Local nTamChv 	 := TamSx3("O0C_CHVAUD")[1]
	
	O0C->( DbSetOrder(1) )	//O0C_FILIAL+DTOS(O0C_MARCA)+O0C_ENTAUD+O0C_CODAUD+O0C_CMPFOR
	
	//Campos complementares
	For nCmpsCom:=1 To nQtdCmpCom
	
		xContMar1 := ""
		xContMar2 := ""
		
		cChaveO0F := PadR(xFilial("O0F") + DTOS(MV_PAR01) + cFilPro + cCajuri, nTamChv)
		If O0C->( DbSeek(xFilial("O0F") + DTOS(MV_PAR01) + "O0F" + cChaveO0F + aColCmpCom[nCmpsCom][CAMPO]) )	//O0C_FILIAL+DTOS(O0C_MARCA)+O0C_ENTAUD+O0C_CHVAUD+O0C_CMPFOR
			xContMar1 := AllTrim(O0C->O0C_VALOR) 
		EndIf
		
		cChaveO0F := PadR(xFilial("O0F") + DTOS(MV_PAR02) + cFilPro + cCajuri, nTamChv) 
		If O0C->( DbSeek(xFilial("O0F") + DTOS(MV_PAR02) + "O0F" + cChaveO0F + aColCmpCom[nCmpsCom][CAMPO]) )	//O0C_FILIAL+DTOS(O0C_MARCA)+O0C_ENTAUD+O0C_CHVAUD+O0C_CMPFOR
			xContMar2 := AllTrim(O0C->O0C_VALOR) 
		EndIf			
		
		xContMar1 := TrataCampo(xContMar1, aColCmpCom[nCmpsCom])
		xContMar2 := TrataCampo(xContMar2, aColCmpCom[nCmpsCom])
		
		Aadd(aLinha, xContMar1)
		Aadd(aLinha, xContMar2)
	Next nCmpsCom
		
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} IncCmpsVal()
Inclui campos de valores objetos, garantias e despesas na linha.

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IncCmpsVal(aLinha, aValores, aColVal, cFilPro, cCajuri)

	Local nCont 	:= 1
	Local nMarca	:= 1
	Local aMarcas	:= {DtoS(MV_PAR01), DtoS(MV_PAR02)}
	Local sMarca	:= ""
	Local cTipoVal	:= ""
	Local xConteudo := "-"
	Local nPosVal	:= 0
	
	/*DEFINIÇÃO aValores \ aGarantias \ aDespesa
		Filial
		Cajuri
		Marca
		Código do Tipo
		Descrição do Tipo
		Valor
		Valor Atualizado
	*/
	
	For nCont:=1 To Len(aColVal)
	
		For nMarca:=1 To Len(aMarcas)
		
			nPosVal	 := 0
			xConteudo:= 0
			sMarca	 := aMarcas[nMarca]
			cTipoVal := aColVal[nCont][1]
		
			//Procura o tipo do valor por marca e processo
			nPosVal := Ascan(aValores, {|x| x[1] == cFilPro .And. x[2] == cCajuri .And. x[3] == sMarca .And. x[4] == cTipoVal})
			
			If nPosVal > 0
				xConteudo := aValores[nPosVal][7]

				aDel(aValores , nPosVal)
				aSize(aValores, Len(aValores) - 1)
			EndIf
		
			Aadd(aLinha, xConteudo)
		Next nMarca
		
	Next nCont
	
	aSize(aMarcas, 0)
	
Return aLinha

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvArquivo()
Grava arquivo.

@author  Rafael Tenorio da Costa
@since 	 09/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvArquivo(oExcel)

	Local cDirTemp  := "\SPOOL\" 								//Caminho onde o arquivo será gerado no servidor
	Local cArqTmp 	:= STR0008 + "_" + JurTimeStamp(1) + ".xls"	//"Auditoria"
	Local cExtens 	:= STR0068 + " XLS | *.xls"					//"Arquivo
	Local lHtml   	:= ( GetRemoteType() == 5 )					//Valida se o ambiente é SmartClientHtml
	Local cArq	  	:= ""
	Local cDirDest	:= ""

	If !ExistDir(cDirTemp)
		JurMsgErro( I18n(STR0067, {cDirTemp}) ) //"Pasta #1 não encontrada, não será possível gerar o arquivo"
	Else

		//Salva arquivo na pasta temporaria	
		oExcel:Activate()
		oExcel:GetXmlFile(cDirTemp + cArqTmp)
		
		//Escolha o local para salvar o arquivo
		If !lHtml
			While Empty(cArq)
				cArq := cGetFile(cExtens, STR0066, , 'C:\', .F., nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE), .F.)	//"Escolha o local para salvar o arquivo"	
			EndDo	
		ElseIF lHtml
			cArq := cDirTemp + cArqTmp
		Endif
		 
		cArq     := StrTran(cArq + ".xls", ".xls.xls", ".xls")	
		cDirDest := SubStr(cArq, 1, Rat("\", cArq))
		
		//Se não for html, copia para o sistema de arquivos local do usuário
		If !lHtml
			CpyS2T(cDirTemp + cArqTmp, cDirDest)
			FRename(cDirDest + cArqTmp, cArq) 
		Endif
		
		//Abre arquivo local ou envia para download quando smartclienthtml
		J112AbreArq(cArq, STR0008)	//"Auditoria"
		
		//Apaga arquivo temporario
		FErase(cDirTemp + cArqTmp)
	EndIf

Return Nil