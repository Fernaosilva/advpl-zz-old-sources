#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include 'PLSRDIR.ch'


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDIR

Relatório de Idade de Saldos a Receber - Função inicial com o Pergunte e as instruções SQL de pesquisa:
CT2 -> CV3 -> BM1 -> SE1 ou FI7
@author Renan Martins
@since 01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDIR()

Pergunte("PLSRDIPR",.T.)

//Criado para o usuário acompanhar visualmente o andamento do resultado em tela
Processa( {|| PLSRDIRR (MV_PAR01)}, STR0001) //

Return



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDIRR

Relatório de Idade de Saldos a Receber - Função inicial com o Pergunte e as instruções SQL de pesquisa:
CT2 -> CV3 -> BM1 -> SE1 ou FI7
@author Renan Martins
@since 01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDIRR(dData)
Local aPIFPRE	:= {}
Local aPIFPOS	:= {}
Local aPJPRE	:= {}
Local aPJPOS	:= {}
Local aCRAB	:= {}
Local aPBES	:= {}
Local aCROP	:= {}
Local aOCOP	:= {}
Local aOCNRP	:= {}
Local aDadGer	:= {}
Local aPDDGer	:= {}
//Lógica dos Arrays: 1ª PF Pré / 2ª PF Pós / 3ª PJ Pré / 4ª PJ Pós / 5ª Créditos a Receber / 6ª Partic. Benef. Sinistros/
//7ª Créditos de Operadoras / 8ª Outros Créditos Operações / 9ª Outros Créditos Não Relacionados com Planos
Local aCntPDD	:= {{'123111091', '123121091'}, {'123112091', '123122091'}, {'123111092', '123121092'},;
					{'123112092', '123122092'}, {'123111093', '123111094', '123112093', '123112094', '123121093', '123121094', '123122093', '123122094'},;
					{'123311019', '123312019', '123321019', '123322019'}, {'123411091', '123412091', '123421091', '123422091'},;
					{'123911019', '123911089', '123912089', '123921019', '123921089', '123922089'},;
					{'124119019', '124119029', '124119089', '124129019', '124129029', '124129089'}}
Local cSql		:= ""
Local cCntTmp	:= ""
Local cFilCV3	:= xFilial("CV3")
Local cFilCT2	:= xFilial("CT2")
Local cFilBM1	:= xFilial("BM1")
Local cRNCV3	:= RetSqlName("CV3")
Local cRNCT2	:= RetSqlName("CT2")
Local cRNBM1	:= RetSqlName("BM1")
Local nI		:= 0
Local nJ		:= 0


ProcRegua(10)

//==================================================================================================
// Planos Pessoa Física
//==================================================================================================
	//Query para Planos Individuais/Familiares Mensalidades (Pessoa Física)
	// -> Pré-estabelecido : Somatório do saldo das contas: 123111011 + 123121011
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123111011', '123121011') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aPIFPRE := PlsBM1BVl (cSql, "PIFPRE", dData)
	IncProc()	
	
	
	//Query para Planos Individuais/Familiares Mensalidades (Pessoa Física)
	// -> Pós-estabelecido : Somatório do saldo das contas: 123112011 + 123122011
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3 
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123112011', '123122011') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 	
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aPIFPOS := PlsBM1BVl (cSql, "PIFPOS", dData)
	IncProc()
	

//==================================================================================================
// Planos Pessoa Jurídica
//==================================================================================================	
	//Query para Planos Coletivos Faturas (Pessoa Jurídica)
	// -> Pré-estabelecido : Somatório do saldo das contas: 123111012 + 123121012
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123111012', '123121012') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aPJPRE := PlsBM1BVl (cSql, "PJPRE", dData)
	IncProc()	
	
	
	//Query para Planos Coletivos Faturas (Pessoa Jurídica)
	// -> Pós-estabelecido : Somatório do saldo das contas: 123112012 + 123122012
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123112012', '123122012') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aPJPOS := PlsBM1BVl (cSql, "PJPOS", dData)
	IncProc()
	

//==================================================================================================
// Créditos a Receber de Administradoras de Benefícios
//==================================================================================================	
	// ->Somatório do saldo das contas: 123111013 + 123111014 + 123112013 + 123112014 + 123121013 + 123121014 + 123122013 + 123122014
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123111013', '123111014', '123112013', '123112014', '123121013', '123121014', '123122013', '123122014') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aCRAB := PlsBM1BVl (cSql, "CRAB", dData)
	IncProc()
	

//==================================================================================================
// Participação dos Beneficiários em Eventos/Sinistros
//==================================================================================================	
	// ->Somatório do saldo das contas: 123311011 + 123312011 + 123321011 + 123322011
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('123311011', '123312011', '123321011', '123322011') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aPBES := PlsBM1BVl (cSql, "PBES", dData)
	IncProc()
	

//==================================================================================================
// Créditos Operadoras 
//==================================================================================================	
	// ->Somatório do saldo das contas: 1234 - (123411091 + 123412091 + 123421091 + 123422091)
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,4) = '1234' "
	cSql += " AND SUBSTRING(CT2_DEBITO,1,9) NOT IN ('123411091', '123412091', '123421091', '123422091')"
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aCROP := PlsBM1BVl (cSql, "CROP", dData)
	IncProc()
	

//==================================================================================================
// Outros Créditos de Operações com Planos 
//==================================================================================================	
	// ->Somatório do saldo das contas: 1239 - (123911019+123911089+123912089+123921019+123921089+123922089)
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,4) = '1239' "
	cSql += " AND SUBSTRING(CT2_DEBITO,1,9) NOT IN ('123911019', '123911089', '123912089', '123921019', '123921089', '123922089') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aOCOP := PlsBM1BVl (cSql, "OCOP", dData)
	IncProc()
	

//==================================================================================================
// Outros Créditos Não Relacionados com Planos
//==================================================================================================	
	// ->Somatório do saldo das contas: 124119011 + 124119021 + 124119022 + 124119088 + 124129011 + 124129021 + 124129022 + 124129088
	cSql := " SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT, R_E_C_N_O_, BM1_VALOR, 'BM1' TABORI " 
	cSql += " FROM " + cRNBM1 + " 
	cSql += " WHERE BM1_FILIAL = '" + cFilBM1 + "' AND R_E_C_N_O_ IN ( SELECT CV3_RECORI FROM " + cRNCV3
	cSql += " WHERE CV3_FILIAL = '" + cFilCV3 + "' AND CV3_RECDES IN (Select CAST(R_E_C_N_O_ AS CHAR(17)) FROM " + cRNCT2
	cSql += " WHERE CT2_FILIAL = '" + cFilCT2 + "' AND SUBSTRING(CT2_DEBITO,1,9) IN ('124119011', '124119021', '124119022', '124119088', '124129011', '124129021', '124129022', '124129088') "
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '') 
	cSql += " AND CV3_TABORI = 'BM1' "  
	cSql += " AND CV3_DTSEQ <= '" + DtoS(dData) + "' AND " + cRNCV3 + ".D_E_L_E_T_ = '') " 
	cSql += " AND " + cRNBM1 + ".D_E_L_E_T_ = '' "
	aOCNRP := PlsBM1BVl (cSql, "OCNRP", dData)		
	IncProc()
	

//==================================================================================================
//  PPSC - Provisão para Perdas Sobre Créditos
//==================================================================================================
	//Como pegamos apenas pela conta e valor, sem necessidade de classificação, será agrupada e divida em arrays.
	// -> Pessoa Física - Pré: PPSC- Somatório do saldo das contas: 123111091 + 123121091
	// -> Pessoa Física - Pós: PPSC- Somatório do saldo das contas: 123112091 + 123122091
	// -> Pessoa Jurídica - Pré: PPSC- Somatório do saldo das contas: 123111092 + 123121092
	// -> Pessoa Jurídica - Pós: PPSC- Somatório do saldo das contas: 123112092 + 123122092
	// -> Créditos a Receber de Administração de Benefícios: PPSC- Somatório do saldo das contas: 123111093 + 123111094 + 123112093 + 123112094 + 123121093 + 123121094 + 123122093 + 123122094
	// -> Participação dos Beneficiários em Eventos/Sinistros: PPSC- Somatório do saldo das contas: 123311019 + 123312019 + 123321019 + 123322019
	// -> Créditos Operadoras: PPSC- Somatório do saldo das contas: 123411091 + 123412091 + 123421091 + 123422091
	// -> Outros Créditos de Operações com Planos: PPSC- Somatório do saldo das contas: 123911019 + 123911089 + 123912089 + 123921019 + 123921089 + 123922089
	// -> Outros Créditos Não Relacionados com Planos: PPSC- Somatório do saldo das contas: 124119019 + 124119029 + 124119089 + 124129019 + 124129029 + 124129089
	
	For nI := 1 To Len(aCntPDD)
		For nJ := 1 to Len (aCntPDD[nI])
			cCntTmp += "'" + aCntPDD[nI, nJ] + "',"
		Next
	Next	 
	
	cCntTmp := LEFT(cCntTmp, LEN(cCntTmp)-1)

	cSql := " SELECT SUM(CT2_VALOR) TOTALPDD, CT2_DEBITO FROM " + cRNCT2
	cSql += " INNER JOIN " + cRNCV3 
	cSql += " ON CV3_RECDES = " + cRNCT2 + ".R_E_C_N_O_ "
	cSql += " WHERE CV3_DTSEQ <= '" + DtoS(dData) + "'"  
	cSql += " AND CV3_TABORI = 'BM1' AND SUBSTRING(CT2_DEBITO,1,9) IN (" + cCntTmp + ")"
	cSql += " AND " + cRNCT2 + ".D_E_L_E_T_ = '' AND " + cRNCV3 + ".D_E_L_E_T_ = '' "
	cSql += " GROUP BY  CT2_DEBITO "
	aPDDGer := PlsVrPDD(cSql, aCntPDD)
	IncProc()	
	
	
Aadd(aDadGer, aPIFPRE)
Aadd(aDadGer, aPIFPOS)
Aadd(aDadGer, aPJPRE)
Aadd(aDadGer, aPJPOS)
Aadd(aDadGer, aCRAB)
Aadd(aDadGer, aPBES)
Aadd(aDadGer, aCROP)
Aadd(aDadGer, aOCOP)
Aadd(aDadGer, aOCNRP)

//Imprimir relatório com os dados
PLSRDIRELT(aDadGer,aPDDGer)					

Return



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsBM1BVl

Verifico se os títulos encontrados na BM1 estão na SE1 ou FI7 - se renegociados - e a data de vencimento
real destes títulos, para montar o quadro
@author Renan Martins
@since 01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PlsBM1BVl (cSql, cTipo, dDataRef)
Local aResult		:= {}
Local aResFi7		:= {}
Local aAreaG		:= GetArea()
Local aAreaBM1	:= BM1->(GetArea())
Local aAreaFI7	:= FI7->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())	
Local cChaveP		:= ""
Local cControl	:= ""
Local nVencendo	:= 0
Local nVenc1a30	:= 0
Local nvenc31a60	:= 0
Local nVenc61a90	:= 0
Local nVenc90		:= 0
Local nQtDias		:= 0
Local nI			:= 0
Local nVlParc		:= 0
Local nTotVal		:= 0

//Recebo o Sql e converto para a base corrento com ChangeQuery
cSql := ChangeQuery(cSql)

//Verifico se existe alias aberto. Se sim, finalizo.
If Select("PlsBM1") > 0
	PlsBM1->(DbCloseArea())
EndIf

TCQUERY cSql New Alias "PlsBM1"
			
DbSelectArea( "PlsBM1" )
PlsBM1->(DbGoTop())
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se tem títulos negociados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
SE1->(DbSetOrder(1)) //E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_                                                            
FI7->(DbSetOrder(1)) //FI7_FILIAL, FI7_PRFORI, FI7_NUMORI, FI7_PARORI, FI7_TIPORI, FI7_CLIORI, FI7_LOJORI, R_E_C_N_O_, D_E_L_E_T_
BM1->(DbSetOrder(4)) //BM1_FILIAL+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_CODTIP

While PlsBM1->(!Eof())
					
		//Monto a chave de pesquisa com os dados da BM1 encontrada
		cChaveP := PlsBM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT) 
		
		//Verifico se o titulo foi negociado, pesquisando na FI7. Se sim, pego os dados para pesquisa e evito que repita para o mesmo título
		If cControl <> cChaveP
			aResFi7 := {}
			If FI7->( DbSeek(xFilial("FI7") + cChaveP) ) .And. (FI7->FI7_DATA <= dDataRef) //importa o título até a data de refer~encia informada. Se houve negociação posterior a data informada, não pode ser considerada.
				While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7") + cChaveP
					aAdd(aResFi7, FI7->(FI7_PRFDES + FI7_NUMDES + FI7_PARDES + FI7_TIPDES))
					FI7->(DbSkip())
				EndDo	
			EndIf
		EndIf	
			
		
		//Pegar dados da SE1, de acordo com a chave de pesquisa encontrada
		If (Empty(aResFi7))
			If ( SE1->(DbSeek(xFilial("SE1") + cChaveP)) ) 	
				nSaldo	:= SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,dDataRef,SE1->E1_LOJA,,Nil,1)
				If (nSaldo > 0) //Indica que o título ainda não tinha sido pago até o momento da data de referência.
					nQtDias := DateDiffDay( dDataRef, SE1->E1_VENCREA  )
					//Se Venc. real maior que a data base, já sabemos que é a vencer
					If (SE1->E1_VENCREA >= dDataRef )
						nVencendo 	+= 	PlsBM1->(BM1_VALOR)
					Elseif nQtDias <= 30
						nVenc1a30	+= PlsBM1->(BM1_VALOR)
					ElseIf nQtDias <= 60
						nVenc31a60	+= PlsBM1->(BM1_VALOR)
					ElseIf nQtDias <= 90
						nVenc61a90	+= PlsBM1->(BM1_VALOR)
					Elseif nQtDias > 90	
						nVenc90	+= PlsBM1->(BM1_VALOR)
					EndIf	
				EndIf
			EndIf
		Else
			For nI := 1 TO Len(aResFi7)
				If ( SE1->(DbSeek(xFilial("SE1") + aResFi7[nI]))) 
					nSaldo	:= SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,dDataRef,SE1->E1_LOJA,,Nil,1)
					If (nSaldo > 0)  //Indica que o título ainda não tinha sido pago até o momento da data de referência.
						//Se achar SE1, não preciso verificar composição na BM1, pois é o título integral
						If ( (cTipo <> "OCNRP") .Or. (cTipo == "OCNRP" .And. PlsBM1->(TABORI) == "BM1") ) 
							//Para saber o valor original da BM1 pertencente a conta e seu valor
							BM1->(DbGoTo(PlsBM1->(R_E_C_N_O_)))
					
							//Ratear o valor da BM1 original com o valor total do título
							nVlParc := PLRETVLRBM1(cChaveP)
						EndIf	
						
						//Pego a diferença de dias entre a data de referência e a data de vencimento real
						nQtDias := DateDiffDay( dDataRef, SE1->E1_VENCREA  ) 
						
						//Se Venc. real maior que a data base, já sabemos que é a vencer
						If (SE1->E1_VENCREA >= dDataRef )
							nVencendo 	+= 	Round(nVlParc, 2)
						Elseif nQtDias <= 30
							nVenc1a30	+= Round(nVlParc, 2)
						ElseIf nQtDias <= 60
							nVenc31a60	+= Round(nVlParc, 2)
						ElseIf nQtDias <= 90
							nVenc61a90	+= Round(nVlParc, 2)
						Elseif nQtDias > 90	
							nVenc90	+= Round(nVlParc, 2)
						EndIf
					EndIf	
				EndIf	
			Next
		EndIf 		
	cControl := PlsBM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)
	PlsBM1->(DbSkip())	
EndDo

//Somo todos os valores e armazeno no array
nTotVal := (nVencendo + nVenc1a30 + nVenc31a60 + nVenc61a90 + nVenc90)	

//Array com a resposta dos períodos e total
aResult := {nVencendo, nVenc1a30, nVenc31a60, nVenc61a90, nVenc90, nTotVal}

//Fechar área
PlsBM1->(DbCloseArea())

//Retornar Area ao alias utilizados
RestArea(aAreaBM1)
RestArea(aAreaFI7)
RestArea(aAreaSE1)
RestArea(aAreaG)

Return aResult



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsVrPDD

Execução da query para verificar os títulos em PDD
@author Renan Martins
@since 02/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PlsVrPDD (cSql, aDadPDD)
Local aResult 	:= {}
Local aDadTmp		:= {}
Local lNext		:= .F.
Local nI			:= 0
Local nJ			:= 0

//Recebo o Sql e converto para a base corrento com ChangeQuery
cSql := ChangeQuery(cSql)

//Verifico se existe alias aberto. Se sim, finalizo.
If Select("PlsVPDD") > 0
	PlsVPDD->(DbCloseArea())
EndIf

TCQUERY cSql New Alias "PlsVPDD"
			
DbSelectArea( "PlsVPDD" )
PlsVPDD->(DbGoTop())

//Crio as posições no array de acordo com o Len do aDadPDD
For nI := 1 To Len(aDadPDD)
	aAdd(aDadTmp, {0})
Next

//aResult := PlsVPDD->TOTALPDD	
//Ao encontrar o valor da query em algum agrupamento do PPD, realiza a soma e vai para o próximo
//pois os valores das contas não se repetem em nenhum outro agrupamento. Logo, como a query está agrupada,
//basta achar em qual local e depois, seguir para o próximo registro, pois não teremos mais essa sequencia em outros arrays.
While PlsVPDD->(!Eof())
	lNext	:= .F.	
	For nI := 1 To Len(aDadPDD)
		For nJ := 1 to Len (aDadPDD[nI])
			If ( AllTrim(aDadPDD[nI, nJ]) $ Alltrim(PlsVPDD->(CT2_DEBITO)) )
				aDadTmp[nI,1] += PlsVPDD->(TOTALPDD)
				lNext := .T.
				Exit
			EndIf
		Next	
		If lNext
			Exit
		Endif
	Next
	
	PlsVPDD->(DbSkip())
EndDo

//Fechar área
PlsVPDD->(DbCloseArea())

aResult := aDadTmp

Return aResult
