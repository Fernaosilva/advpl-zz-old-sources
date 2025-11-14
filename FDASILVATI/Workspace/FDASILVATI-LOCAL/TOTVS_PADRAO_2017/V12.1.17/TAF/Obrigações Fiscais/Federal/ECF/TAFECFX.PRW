#Include "Protheus.ch"

#Define nCommit 500 //Limite da string a ser confirmada na tabela( Desenvolver tratamento )

//---------------------------------------------------------------------
/*/{Protheus.doc} ECFBLCX

Rotina extratora da informacoes para o Bloco X do ECF

@Param 	cTABCTL	->	Nome da tabela de controle de transações
		aWizard	->	Array com as informacoes da Wizard
		cFilSel	->	Filiais selecionadas para o processamento
		cJobAux	->	Responsável pelo controle de término do Bloco - Multi Thread

@obs Luccas ( 31/03/2016 ): Devido a mudança em relação ao compartilhamento das tabelas
do TAF ( inicialmente todas eram exclusivas, mas o cliente pode optar por ter tabelas
compartilhadas, por exemplo Plano de Contas, Centro de Custo, Itens, etc. ), as rotinas
de geração das obrigações tiveram que ser alteradas ( em algumas situações ) para a
utilização da função xFilial ao invés da variável cFilSel.
O conteúdo desta variável é o mesmo de cFilAnt, pois a ECF não fornece a opção
de ser gerada para várias filiais, ela é gerada a partir da filial logada que
deve ser a Matriz ou SCP.
A variável cFilSel foi mantida no programa de geração do arquivo por compatibilidade
de funções e para preenchimento do campo FILIAL da tabela TAFECF_XX.

@Author Felipe C. Seolin
@Since 21/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Function TAFECFX( cTABCTL, aWizard, cFilSel, cJobAux )

Local oError		:=	ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr( 10 )+ Obj:Description ) } )
Local cBloco		:=	"X"
Local cIndMov		:=	"1"
Local cFil			:=	TurnFilObr( cFilSel )
Local nSeq			:=	2
Local aECFInfo	:=	{ cFil, DToS( aWizard[1,1] ), DToS( aWizard[1,2] ), cBloco }
Local lFound		:=	.T.

//Tratamento para exibição de mensagem para o usuário final, caso ocorra erro durante o processamento
Begin Sequence

	RegX280( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X291" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X292" )
	RegX300( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegX320( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegX340( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X390" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X400" )
	RegX410( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegX420( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegX430( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegX450( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X460" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X470" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X480" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X490" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X500" )
	RegsGener( aECFInfo, @nSeq, aWizard, cFilSel, @cIndMov, "X510" )

	//Executo Registro 001 por ultimo para saber se houve movimento no Bloco
	RegX001( aECFInfo, cIndMov )

Recover
	lFound := .F.

End Sequence

//Tratamento para ocorrência de erros durante o processamento
ErrorBlock( oError )

If !lFound
	//Status 9 - Indica ocorrência de erro no processamento
	PutGlbValue( cJobAux , "9" )
	GlbUnlock()

Else
	//Status 1 - Indica que o bloco foi encerrado corretamente para processamento Multi Thread
	PutGlbValue( cJobAux , "1" )
	GlbUnlock()

	//Altera o Status da tabela de controle para 2, indicando que o bloco foi processado
	xTafCTLObr( "2", cBloco, aWizard, cFilSel,, cTABCTL, "ECF" )
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX001

Rotina para extrair e gravar as informacoes do Registro X001.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 21/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX001( aECFInfo, cIndMov )

Local cDelimit := "|"
Local cStrTxt  := ""

cStrTxt := cDelimit + "X001"	//01 - REG
cStrTxt += cDelimit + cIndMov	//02 - IND_DAD
cStrTxt += cDelimit

FExecSQL( aECFInfo, 1, "X001", cStrTxt )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX280

Rotina para extrair e gravar as informacoes do Registro X280.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 21/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX280( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X280" )

//Registro X280
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X280"											//01 - REG
	cStrTxt += cDelimit + ( cAliasQry )->CFL_CODIGO						//02 - IND_ATIV
	cStrTxt += cDelimit + ( cAliasQry )->CFM_CODIGO						//03 - IND_PROJ
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFK_ATOCON )		//04 - ATO_CONC
	cStrTxt += cDelimit + Dt2Caract( ( cAliasQry )->CFK_VIGINI )		//05 - VIG_INI
	cStrTxt += cDelimit + Dt2Caract( ( cAliasQry )->CFK_VIGFIM )		//06 - VIG_FIM
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X280", cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX300

Rotina para extrair e gravar as informacoes do Registro X300 e seus filhos.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX300( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cTpMetodo := ""
Local cLoop     := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X300" )

//Registro X300
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	If ( cAliasQry )->CAY_TIPMET == "1"
		cTpMetodo := "PVE"
	ElseIf ( cAliasQry )->CAY_TIPMET == "2"
		cTpMetodo := "PVA"
	ElseIf ( cAliasQry )->CAY_TIPMET == "3"
		cTpMetodo := "PVV"
	ElseIf ( cAliasQry )->CAY_TIPMET == "4"
		cTpMetodo := "CAP"
	ElseIf ( cAliasQry )->CAY_TIPMET == "5"
		cTpMetodo := "PECEx"
	Else
		cTpMetodo := ""
	EndIf

	cStrTxt := cDelimit + "X300"												//01 - REG
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CAY_NUMORD )			//02 - NUM_ORDEM
	cStrTxt += cDelimit + ( cAliasQry )->CAY_TIPEXP							//03 - TIP_EXP
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CAY_DESCRI )			//04 - DESC_EXP
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_TOTOPE, 16, 2 )		//05 - TOT_OPER
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->C0A_CODIGO )			//06 - COD_NCM
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_QUANTI, 16, 2 )		//07 - QTDE
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CHJ_CODIGO )			//08 - UNI_MED
	cStrTxt += cDelimit + xFunTrcSN( ( cAliasQry )->CAY_INDOPE )			//09 - IND_OPER
	cStrTxt += cDelimit + cTpMetodo												//10 - TIP_MET
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_VLPAR, 16, 2 )		//11 - VL_PAR
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_VLPRAT, 16, 2 )		//12 - VL_PRAT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_VLAJ, 16, 2 )		//13 - VL_AJ
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_TXJUR, 16, 2 )		//14 - VL_JUR
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_TXJMIN, 16, 2 )		//15 - VL_JUR_MIN
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAY_TXJMAX, 16, 2 )		//16 - VL_JUR_MAX
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CZT_CODIGO )			//17 - COD_CNC
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CZU_CODIGO )			//18 - TIP_MOEDA
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X300", cStrTxt )

	nSeq ++

	cLoop := ( cAliasQry )->(CAY_PERIOD+CAY_NUMORD)

	IF ! Empty(( cAliasQry )->CAZ_NOME)
		//Registro X310
		While ( cAliasQry )->( !Eof() ) .and. ( cAliasQry )->(CAY_PERIOD+CAY_NUMORD) == cLoop
	
			cStrTxt := cDelimit + "X310"												//01 - REG
			cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CAZ_NOME )				//02 - NOME
			cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )			//03 - PAIS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CAZ_VLOPER, 16, 2 )		//04 - VL_OPER
			cStrTxt += cDelimit + ( cAliasQry )->CAZ_CONDPE							//05 - COND_PES
			cStrTxt += cDelimit

			FExecSQL( aECFInfo, nSeq, "X310", cStrTxt )

			nSeq ++

			( cAliasQry )->( DBSkip() )
		EndDo
		
	Else
		( cAliasQry )->( DBSkip() )
	
	Endif

EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX320

Rotina para extrair e gravar as informacoes do Registro X320 e seus filhos.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX320( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cTpMetodo := ""
Local cLoop     := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X320" )

//Registro X320
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	If ( cAliasQry )->CFV_TIPMET == "1"
		cTpMetodo := "PIC00"
	ElseIf ( cAliasQry )->CFV_TIPMET == "2"
		cTpMetodo := "PRL20"
	ElseIf ( cAliasQry )->CFV_TIPMET == "3"
		cTpMetodo := "PRL30"
	ElseIf ( cAliasQry )->CFV_TIPMET == "4"
		cTpMetodo := "PRL40"
	ElseIf ( cAliasQry )->CFV_TIPMET == "5"
		cTpMetodo := "PRL60"
	ElseIf ( cAliasQry )->CFV_TIPMET == "6"
		cTpMetodo := "CPL00"
	ElseIf ( cAliasQry )->CFV_TIPMET == "7"
		cTpMetodo := "PCI00"
	Else
		cTpMetodo := ""
	EndIf

	cStrTxt := cDelimit + "X320"												//01 - REG
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFV_NUMORD )			//02 - NUM_ORD
	cStrTxt += cDelimit + ( cAliasQry )->CFV_TIPEXP							//03 - TIP_IMP
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFV_DESCRI )			//04 - DESC_IMP
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_TOTOPE, 16, 2 )		//05 - TOT_OPER
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->C0A_CODIGO )			//06 - COD_NCM
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_QUANTI, 16, 2 )		//07 - QTDE
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CHJ_CODIGO )			//08 - UNI_MED
	cStrTxt += cDelimit + cTpMetodo												//09 - TIP_MET
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_VLPAR, 16, 2 )		//10 - VL_PAR
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_VLPRAT, 16, 2 )		//11 - VL_PRAT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_VLAJ, 16, 2 )		//12 - VL_AJ
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_TXJUR, 16, 2 )		//13 - VL_JUR
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_TXJMIN, 7, 4 )		//14 - VL_JUR_MIN
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFV_TXJMAX, 7, 4 )		//15 - VL_JUR_MAX
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CZT_CODIGO )			//16 - COD_CNC
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CZU_CODIGO )			//17 - TIP_MOEDA
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X320", cStrTxt )

	nSeq ++

	cLoop := ( cAliasQry )->(CFV_PERIOD+CFV_NUMORD)
	
	IF ! Empty(( cAliasQry )->CFX_NOME)

		//Registro X330
		While ( cAliasQry )->( !Eof() ) .and. ( cAliasQry )->(CFV_PERIOD+CFV_NUMORD) == cLoop
	
			cStrTxt := cDelimit + "X330"												//01 - REG
			cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFX_NOME )				//02 - NOME
			cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )			//03 - PAIS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFX_VLOPER, 16, 2 )		//04 - VL_OPER
			cStrTxt += cDelimit + ( cAliasQry )->CFX_CONDPE							//05 - COND_PES
			cStrTxt += cDelimit
	
			FExecSQL( aECFInfo, nSeq, "X330", cStrTxt )
	
			nSeq ++
	
			( cAliasQry )->( DBSkip() )
		EndDo
	
	Else
		( cAliasQry )->( DBSkip() )
	
	Endif

EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX340

Rotina para extrair e gravar as informacoes do Registro X340 e seus filhos.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX340( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cLoop     := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X340" )

//Registro X340
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X340"											//01 - REG
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFY_RAZSOC )		//02 - RAZ_SOCIAL
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CFY_NIF )			//03 - NIF
	cStrTxt += cDelimit + TAFConType( (cAliasQry )->CFY_INDCTL) 		//04 - IND_CONTROLE
	cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )		//05 - PAIS
	cStrTxt += cDelimit + xFunTrcSN( ( cAliasQry )->CFY_INDREP )		//06 - IND_REPETRO
	cStrTxt += cDelimit + xFunTrcSN( ( cAliasQry )->CFY_INDCON )		//07 - IND_CONSOL
	cStrTxt += cDelimit + TAFConType(( cAliasQry )->CFY_MOTNCO)			//08 - MOT_NAO_CONSOL
	//Campo inserido a partir do Layout 2
	If aWizard[1,5] >= "0002" .and. TAFColumnPos( "CFY_CNPJ" )
		cStrTxt += cDelimit + AllTrim( ( cAliasQry )->CFY_CNPJ )		//09 - CNPJ
	EndIf
	If aWizard[1,5] >= "0002" .and. TAFColumnPos( "CFY_IDMOED" )
		cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CZU_CODIGO )		//10 - MOEDA
	EndIf
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X340", cStrTxt )

	nSeq ++

	cLoop := ( cAliasQry )->CFY_NIF
	
	//Registro X350
	While ( cAliasQry )->( !Eof() ) .and. ( cAliasQry )->CFY_NIF == cLoop
	
		If AllTrim( ( cAliasQry )->REGISTRO ) == "X350" .AND. (! Empty(( cAliasQry )->CFZ_RECLIQ) .OR. ! Empty(( cAliasQry )->CFZ_VLCUST) .OR. ! Empty(( cAliasQry )->CFZ_LUCBRT) .OR. ! Empty(( cAliasQry )->CFZ_RECAUF) .OR. ! Empty(( cAliasQry )->CFZ_RECOPE) .OR. ! Empty(( cAliasQry )->CFZ_DSPFIN) .OR. ! Empty(( cAliasQry )->CFZ_DSPOPE) .OR. ! Empty(( cAliasQry )->CFZ_LUCOPE) .OR. ! Empty(( cAliasQry )->CFZ_RECPAR) .OR. ! Empty(( cAliasQry )->CFZ_RECOUT) .OR. ! Empty(( cAliasQry )->CFZ_DSPOUT) .OR. ! Empty(( cAliasQry )->CFZ_LUCIR)  .OR. ! Empty(( cAliasQry )->CFZ_IMPDEV) .OR. ! Empty(( cAliasQry )->CFZ_LUCPA) .OR. ! Empty(( cAliasQry )->CFZ_LUCANT) .OR. ! Empty(( cAliasQry )->CFZ_IMPARB) .OR. ! Empty(( cAliasQry )->CFZ_LUCAPO)) 
		
			cStrTxt := cDelimit + "X350"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_RECLIQ, 16, 2 )		//02 - REC_LIQ
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_VLCUST, 16, 2 )		//03 - CUSTOS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCBRT, 16, 2 )		//04 - LUC_BRUTO
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_RECAUF, 16, 2 )		//05 - REC_AUFERIDAS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_RECOPE, 16, 2 )		//06 - REC_OUTRAS_OPER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_DSPFIN, 16, 2 )		//07 - DESP_BRASIL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_DSPOPE, 16, 2 )		//08 - DESP_OPER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCOPE, 16, 2 )		//09 - LUC_OPER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_RECPAR, 16, 2 )		//10 - REC_PARTIC
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_RECOUT, 16, 2 )		//11 - REC_OUTRAS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_DSPOUT, 16, 2 )		//12 - DESP_OUTRAS
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCIR, 16, 2 )		//13 - LUC_LIQ_ANT_IR
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_IMPDEV, 16, 2 )		//14 - IMP_DEV
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCPA, 16, 2 )		//15 - LUC_LIQ
			//Campos excluídos a partir do Layout 2
			If aWizard[1,5] == "0001"
				cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCANT, 16, 2 )		//16 - LUC_ARB_ANT_IMP
				cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_IMPARB, 16, 2 )		//17 - IMP_DEV_ARB
				cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFZ_LUCAPO, 16, 2 )		//18 - LUC_ARB_PER_APUR
			EndIf
			cStrTxt += cDelimit

			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )

			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X351" .AND. (! Empty(( cAliasQry )->CHL_RESINV) .OR. ! Empty(( cAliasQry )->CHL_RESPOS) .OR. ! Empty(( cAliasQry )->CHL_RESOPE) .OR. ! Empty(( cAliasQry )->CHL_RESREP) .OR. ! Empty(( cAliasQry )->CHL_RESNEG) .OR. ! Empty(( cAliasQry )->CHL_RESPTB) .OR. ! Empty(( cAliasQry )->CHL_RESPTR) .OR. ! Empty(( cAliasQry )->CHL_IMPPAG) .OR. ! Empty(( cAliasQry )->CHL_IMPPGR) .OR. ! Empty(( cAliasQry )->CHL_IMPREN) .OR. ! Empty(( cAliasQry )->CHL_IMPRER) .OR. ! Empty(( cAliasQry )->CHL_IMPREX)  .OR. ! Empty(( cAliasQry )->CHL_IMPRRE) .OR. ! Empty(( cAliasQry )->CHL_IMPRBR)) 

			cStrTxt := cDelimit + "X351"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESINV, 16, 2 )		//02 - RES_INV_PER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESPOS, 16, 2 )		//03 - RES_INV_PER_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESOPE, 16, 2 )		//04 - RES_ISEN_PETR_PER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESREP, 16, 2 )		//05 - RES_ISEN_PETR_PER_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESNEG, 16, 2 )		//06 - RES_NEG_ACUM
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESPTB, 16, 2 )		//07 - RES_POS_TRIB
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_RESPTR, 16, 2 )		//08 - RES_POS_TRIB_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPPAG, 16, 2 )		//09 - IMP_LUCR
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPPGR, 16, 2 )		//10 - IMP_LUCR_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPREN, 16, 2 )		//11 - IMP_PAG_REND
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPRER, 16, 2 )		//12 - IMP_PAG_REND_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPREX, 16, 2 )		//13 - IMP_RET_EXT
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPRRE, 16, 2 )		//14 - IMP_RET_EXT_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHL_IMPRBR, 16, 2 )		//15 - IMP_RET_BR
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X352" .AND. (! Empty(( cAliasQry )->CHM_RESPER) .OR. ! Empty(( cAliasQry )->CHM_RESPRE) .OR. ! Empty(( cAliasQry )->CHM_LUCDIS) .OR. ! Empty(( cAliasQry )->CHM_LUCDRE)) 

			cStrTxt := cDelimit + "X352"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHM_RESPER, 16, 2 )		//02 - RES_PER
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHM_RESPRE, 16, 2 )		//03 - RES_PER_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHM_LUCDIS, 16, 2 )		//04 - LUC_DISP
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHM_LUCDRE, 16, 2 )		//05 - LUC_DISP_REAL
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X353" .AND. (! Empty(( cAliasQry )->CHN_RESNEG) .OR. ! Empty(( cAliasQry )->CHN_RESNRE) .OR. ! Empty(( cAliasQry )->CHN_SLDNEG) .OR. ! Empty(( cAliasQry )->CHN_SLDNRE))

			cStrTxt := cDelimit + "X353"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHN_RESNEG, 16, 2 )		//02 - RES_NEG_UTIL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHN_RESNRE, 16, 2 )		//03 - RES_NEG_UTIL_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHN_SLDNEG, 16, 2 )		//04 - SALDO_RES_NEG_NAO_UTIL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHN_SLDNRE, 16, 2 )		//05 - SALDO_RES_NEG_NAO_UTIL_REAL
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X354" .AND. (! Empty(( cAliasQry )->CHO_RESNEG) .OR. ! Empty(( cAliasQry )->CHO_RESNRE) .OR. ! Empty(( cAliasQry )->CHO_SLDNEG))

			cStrTxt := cDelimit + "X354"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHO_RESNEG, 16, 2 )		//02 - RES_NEG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHO_RESNRE, 16, 2 )		//03 - RES_NEG_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHO_SLDNEG, 16, 2 )		//04 - SALDO_RES_NEG
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X355"  .AND. (! Empty(( cAliasQry )->CHP_RENPAS) .OR. ! Empty(( cAliasQry )->CHP_RENPRE) .OR. ! Empty(( cAliasQry )->CHP_RENTOT) .OR. ! Empty(( cAliasQry )->CHP_RENTRE) .OR. ! Empty(( cAliasQry )->CHP_RENATV) .OR. ! Empty(( cAliasQry )->CHP_RENARE) .OR. ! Empty(( cAliasQry )->CHP_PERCEN))

			cStrTxt := cDelimit + "X355"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENPAS, 16, 2 )		//02 - REND_PASS_PROP
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENPRE, 16, 2 )		//03 - REND_PASS_PROP_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENTOT, 16, 2 )		//04 - REND_TOTAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENTRE, 16, 2 )		//05 - REND_TOTAL_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENATV, 16, 2 )		//06 - REND_ATIV_PROP
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_RENARE, 16, 2 )		//07 - REND_ATIV_PROP_REAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHP_PERCEN, 16, 2 )		//08 - PERCENTUAL
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		ElseIf AllTrim( ( cAliasQry )->REGISTRO ) == "X356" .AND. (! Empty(( cAliasQry )->CHQ_PERPAR) .OR. ! Empty(( cAliasQry )->CHQ_ATVTOT) .OR. ! Empty(( cAliasQry )->CHQ_PATLIQ))

			cStrTxt := cDelimit + "X356"												//01 - REG
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHQ_PERPAR, 5, 2 )		//02 - PERC_PART
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHQ_ATVTOT, 16, 2 )		//03 - ATIVO_TOTAL
			cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CHQ_PATLIQ, 16, 2 )		//04 - PAT_LIQUIDO
			cStrTxt += cDelimit
			
			FExecSQL( aECFInfo, nSeq, AllTrim( ( cAliasQry )->REGISTRO ), cStrTxt )
	
			nSeq ++

		EndIf

		( cAliasQry )->( DBSkip() )

	EndDo

EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX410

Rotina para extrair e gravar as informacoes do Registro X410.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX410( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X410" )

//Registro X410
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X410"										//01 - REG
	cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )		//02 - PAIS
	cStrTxt += cDelimit + xFunTrcSN( ( cAliasQry )->CG0_HOMEDI )		//03 - IND_HOME_DISP
	cStrTxt += cDelimit + xFunTrcSN( ( cAliasQry )->CG0_SERVDI )		//04 - IND_SERV_DISP
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X410", cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX420

Rotina para extrair e gravar as informacoes do Registro X420.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX420( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X420" )

//Registro X420
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X420"													//01 - REG
	cStrTxt += cDelimit + Iif( ( cAliasQry )->CG2_TIPROY == "1", "R", "P" )		//02 - TIP_ROY
	cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )					//03 - PAIS
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLSW, 16, 2 )				//04 - VL_EXPL_DIR_SW
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLAUT, 16, 2 )				//05 - VL_EXPL_DIR_AUT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLMARC, 16, 2 )				//06 - VL_EXPL_MARCA
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLPAT, 16, 2 )				//07 - VL_EXPL_PAT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLKNOW, 16, 2 )				//08 - VL_EXPL_KNOW
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLFRAN, 16, 2 )				//09 - VL_EXPL_FRANQ
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG2_VLINT, 16, 2 )				//10 - VL_EXPL_INT
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X420", cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX430

Rotina para extrair e gravar as informacoes do Registro X430.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX430( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X430" )

//Registro X430
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X430"											//01 - REG
	cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )			//02 - PAIS
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLASSI, 16, 2 )		//03 - VL_SERV_ASSIST
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLTEC, 16, 2 )		//04 - VL_SERV_SEM_ASSIST
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLEXT, 16, 2 )		//05 - VL_SERV_SEM_ASSIST_EXT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLJUR, 16, 2 )		//06 - VL_JURO
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLDJU, 16, 2 )		//07 - VL_DEMAIS_JUROS
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG3_VLDIVI, 16, 2 )		//08 - VL_DIVID
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X430", cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegX450

Rotina para extrair e gravar as informacoes do Registro X450.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco

@Author Felipe C. Seolin
@Since 22/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegX450( aECFInfo, nSeq, aWizard, cFilSel, cIndMov )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, "X450" )

//Registro X450
While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + "X450"											//01 - REG
	cStrTxt += cDelimit + TAFConvPais( ( cAliasQry )->C08_PAISSX )			//02 - PAIS
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLASSI, 16, 2 )		//03 - VL_SERV_ASSIST
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLTEC, 16, 2 )		//04 - VL_SERV_SEM_ASSIST
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLEXT, 16, 2 )		//05 - VL_SERV_SEM_ASSIST_EXT
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLJPF, 16, 2 )		//06 - VL_JURO_PF
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLJPJ, 16, 2 )		//07 - VL_JURO_PJ
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_VLDJUR, 16, 2 )		//08 - VL_DEMAIS_JUROS
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_DIVIPF, 16, 2 )		//09 - VL_DIVID_PF
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CG5_DIVIPJ, 16, 2 )		//10 - VL_DIVID_PJ
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, "X450", cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} RegsGener

Rotina para extrair e gravar as informacoes dos Registros Genericos do Bloco X.

@Param	aECFInfo -> Informacoes gerais para tabela de controle de transacoes
		nSeq     -> Sequencia de gravacao do Bloco
		aWizard  -> Array com as informacoes da Wizard
		cFilSel  -> Filiais selecionadas para o processamento
		cIndMov  -> Indicador de movimento do bloco
		cReg     -> Registro generico a ser gerado

@Author Felipe C. Seolin
@Since 21/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function RegsGener( aECFInfo, nSeq, aWizard, cFilSel, cIndMov, cReg )

Local cDelimit  := "|"
Local cStrTxt   := ""
Local cAliasQry := GetNextAlias()

ECFQryX( cAliasQry, aWizard, cFilSel, cReg )

While ( cAliasQry )->( !Eof() )

	cIndMov := "0"

	cStrTxt := cDelimit + cReg													//01 - REG
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CH6_CODIGO )			//02 - CODIGO
	cStrTxt += cDelimit + TAFConType( ( cAliasQry )->CH6_DESCRI )			//03 - DESCRICAO
	cStrTxt += cDelimit + Val2Str( ( cAliasQry )->CFT_VALOR, 16, 2 )		//04 - VALOR
	cStrTxt += cDelimit

	FExecSQL( aECFInfo, nSeq, cReg, cStrTxt )

	nSeq ++

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} ECFQryX

Executa as Querys para a extracao do Bloco X do ECF.

@Param cAliasQry -> Alias para gravacao da Query
       aWizard   -> Array com as informacoes da Wizard
       cFilSel   -> Filiais selecionadas para o processamento
       cReg      -> Indica para qual Registro se refere a Query

@Author Felipe C. Seolin
@Since 21/07/2014
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function ECFQryX( cAliasQry, aWizard, cFilSel, cReg )

Local cSelect  := cSelect2 := cSelect3 := cSelect4 := cSelect5 := cSelect6 := cSelect7 := ""
Local cFrom    := cFrom2   := cFrom3   := cFrom4   := cFrom5   := cFrom6   := cFrom7   := ""
Local cWhere   := cWhere2  := cWhere3  := cWhere4  := cWhere5  := cWhere6  := cWhere7  := ""
Local cOrderBy := ""

If cReg == "X280"

	cSelect := "CFL.CFL_CODIGO, CFM.CFM_CODIGO, CFK.CFK_ATOCON, CFK.CFK_VIGINI, CFK.CFK_VIGFIM "

	cFrom := RetSqlName( "CFK" ) + " CFK "

	cFrom += "LEFT JOIN " + RetSqlName( "CFL" ) + " CFL "
	cFrom += "  ON CFL.CFL_FILIAL = '" + xFilial( "CFL" ) + "' "
	cFrom += " AND CFL.CFL_ID = CFK.CFK_IDBENF "
	cFrom += " AND CFL.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CFM" ) + " CFM "
	cFrom += "  ON CFM.CFM_FILIAL = '" + xFilial( "CFM" ) + "' "
	cFrom += " AND CFM.CFM_ID = CFK.CFK_IDINDP "
	cFrom += " AND CFM.D_E_L_E_T_ = '' "

	//cWhere := "    CFK.CFK_FILIAL IN (" + cFilSel + ") "
	cWhere := " CFK.CFK_FILIAL = '" + xFilial( "CFK" ) + "' "
	cWhere += "AND CFK.CFK_PERIOD >= '" + DToS( aWizard[1,1] ) + "' "
	cWhere += "AND CFK.CFK_PERIOD <= '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CFK.D_E_L_E_T_ = '' "

	cOrderBy := "CFK_FILIAL, CFK_VIGINI, CFK_VIGFIM "

ElseIf cReg $ "X300"

	cSelect := "  CAY.CAY_PERIOD, CAY.CAY_NUMORD, CAY.CAY_TIPEXP, CAY.CAY_DESCRI, CAY.CAY_TOTOPE, C0A.C0A_CODIGO, CAY.CAY_QUANTI, CHJ.CHJ_CODIGO, CAY.CAY_INDOPE, CAY.CAY_TIPMET, CAY.CAY_VLPAR, CAY.CAY_VLPRAT, CAY.CAY_VLAJ, CAY.CAY_TXJUR, CAY.CAY_TXJMIN, CAY.CAY_TXJMAX, CZT.CZT_CODIGO, CZU.CZU_CODIGO "
	cSelect += ", CAZ.CAZ_NOME, C08.C08_PAISSX, CAZ.CAZ_VLOPER, CAZ.CAZ_CONDPE "

	cFrom := RetSqlName( "CAY" ) + " CAY "

	cFrom += "LEFT JOIN " + RetSqlName( "CAZ" ) + " CAZ "
	cFrom += "  ON CAZ.CAZ_FILIAL = CAY.CAY_FILIAL "
	cFrom += " AND CAZ.CAZ_ID = CAY.CAY_ID
	cFrom += " AND CAZ.D_E_L_E_T_ = ''

	cFrom += "LEFT JOIN " + RetSqlName( "C0A" ) + " C0A "
	cFrom += "  ON C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' "
	cFrom += " AND C0A.C0A_ID = CAY.CAY_CODNCM "
	cFrom += " AND C0A.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C1J" ) + " C1J "
	cFrom += "  ON C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' "
	cFrom += " AND C1J.C1J_ID = CAY.CAY_UNIDAD "
	cFrom += " AND C1J.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CHJ" ) + " CHJ "
	cFrom += "  ON CHJ.CHJ_FILIAL = '" + xFilial( "CHJ" ) + "' "
	cFrom += " AND CHJ.CHJ_ID = C1J.C1J_IDUMEC "
	cFrom += " AND CHJ.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CZT" ) + " CZT "
	cFrom += "  ON CZT.CZT_FILIAL = '" + xFilial( "CZT" ) + "' "
	cFrom += " AND CZT.CZT_ID = CAY.CAY_IDCNC "
	cFrom += " AND CZT.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom += " AND CZU.CZU_ID = CAY.CAY_IDMOED "
	cFrom += " AND CZU.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CAZ.CAZ_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CAY.CAY_FILIAL IN (" + cFilSel + ") "
	cWhere := " CAY.CAY_FILIAL = '" + xFilial( "CAY" ) + "' "
	cWhere += "AND CAY.CAY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CAY.D_E_L_E_T_ = '' "

	cOrderBy := "CAY_FILIAL, CAY_PERIOD "

ElseIf cReg $ "X320"

	cSelect := "  CFV.CFV_PERIOD, CFV.CFV_NUMORD, CFV.CFV_TIPEXP, CFV.CFV_DESCRI, CFV.CFV_TOTOPE, C0A.C0A_CODIGO, CFV.CFV_QUANTI, CHJ.CHJ_CODIGO, CFV.CFV_TIPMET, CFV.CFV_VLPAR, CFV.CFV_VLPRAT, CFV.CFV_VLAJ, CFV.CFV_TXJUR, CFV.CFV_TXJMIN, CFV.CFV_TXJMAX, CZT.CZT_CODIGO, CZU.CZU_CODIGO "
	cSelect += ", CFX.CFX_NOME, C08.C08_PAISSX, CFX.CFX_VLOPER, CFX.CFX_CONDPE "

	cFrom := RetSqlName( "CFV" ) + " CFV "

	cFrom += "LEFT JOIN " + RetSqlName( "CFX" ) + " CFX "
	cFrom += "  ON CFX.CFX_FILIAL = CFV.CFV_FILIAL "
	cFrom += " AND CFX.CFX_ID = CFV.CFV_ID "
	cFrom += " AND CFX.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C0A" ) + " C0A "
	cFrom += "  ON C0A.C0A_FILIAL = '" + xFilial( "C0A" ) + "' "
	cFrom += " AND C0A.C0A_ID = CFV.CFV_CODNCM "
	cFrom += " AND C0A.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C1J" ) + " C1J "
	cFrom += "  ON C1J.C1J_FILIAL = '" + xFilial( "C1J" ) + "' "
	cFrom += " AND C1J.C1J_ID = CFV.CFV_UNIDAD "
	cFrom += " AND C1J.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CHJ" ) + " CHJ "
	cFrom += "  ON CHJ.CHJ_FILIAL = '" + xFilial( "CHJ" ) + "' "
	cFrom += " AND CHJ.CHJ_ID = C1J.C1J_IDUMEC "
	cFrom += " AND CHJ.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CZT" ) + " CZT "
	cFrom += "  ON CZT.CZT_FILIAL = '" + xFilial( "CZT" ) + "' "
	cFrom += " AND CZT.CZT_ID = CFV.CFV_IDCNC "
	cFrom += " AND CZT.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom += " AND CZU.CZU_ID = CFV.CFV_IDMOED "
	cFrom += " AND CZU.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CFX.CFX_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CFV.CFV_FILIAL IN (" + cFilSel + ") "
	cWhere := " CFV.CFV_FILIAL = '" + xFilial( "CFV" ) + "' "
	cWhere += "AND CFV.CFV_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CFV.D_E_L_E_T_ = '' "

	cOrderBy := "CFV_FILIAL, CFV_PERIOD "

ElseIf cReg $ "X340"

	// ***************************************
	// UNION com informações do Registro X350
	// ***************************************

	cSelect := " 'X350' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect += ", CFY.CFY_CNPJ "
	EndIf
	cSelect += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect += ", CFZ.CFZ_RECLIQ, CFZ.CFZ_VLCUST, CFZ.CFZ_LUCBRT, CFZ.CFZ_RECAUF, CFZ.CFZ_RECOPE, CFZ.CFZ_DSPFIN, CFZ.CFZ_DSPOPE, CFZ.CFZ_LUCOPE, CFZ.CFZ_RECPAR, CFZ.CFZ_RECOUT, CFZ.CFZ_DSPOUT, CFZ.CFZ_LUCIR, CFZ.CFZ_IMPDEV, CFZ.CFZ_LUCPA, CFZ.CFZ_LUCANT, CFZ.CFZ_IMPARB, CFZ.CFZ_LUCAPO "

	//SELECT campos do Registro X351
	cSelect += ", 0 CHL_RESINV, 0 CHL_RESPOS, 0 CHL_RESOPE, 0 CHL_RESREP, 0 CHL_RESNEG, 0 CHL_RESPTB, 0 CHL_RESPTR, 0 CHL_IMPPAG, 0 CHL_IMPPGR, 0 CHL_IMPREN, 0 CHL_IMPRER, 0 CHL_IMPREX, 0 CHL_IMPRRE, 0 CHL_IMPRBR "

	//SELECT campos do Registro X352
	cSelect += ", 0 CHM_RESPER, 0 CHM_RESPRE, 0 CHM_LUCDIS, 0 CHM_LUCDRE "

	//SELECT campos do Registro X353
	cSelect += ", 0 CHN_RESNEG, 0 CHN_RESNRE, 0 CHN_SLDNEG, 0 CHN_SLDNRE "

	//SELECT campos do Registro X354
	cSelect += ", 0 CHO_RESNEG, 0 CHO_RESNRE, 0 CHO_SLDNEG "

	//SELECT campos do Registro X355
	cSelect += ", 0 CHP_RENPAS, 0 CHP_RENPRE, 0 CHP_RENTOT, 0 CHP_RENTRE, 0 CHP_RENATV, 0 CHP_RENARE, 0 CHP_PERCEN "

	//SELECT campos do Registro X356
	cSelect += ", 0 CHQ_PERPAR, 0 CHQ_ATVTOT, 0 CHQ_PATLIQ "

	cFrom := RetSqlName( "CFY" ) + " CFY "

	cFrom += "LEFT JOIN " + RetSqlName( "CFZ" ) + " CFZ "
	cFrom += "  ON CFZ.CFZ_FILIAL = CFY.CFY_FILIAL "
	cFrom += " AND CFZ.CFZ_ID = CFY.CFY_ID "
	cFrom += " AND CFZ.D_E_L_E_T_ = '' "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X351
	// ***************************************

	cSelect2 := " 'X351' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect2 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect2 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect2 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect2 += ", CHL.CHL_RESINV, CHL.CHL_RESPOS, CHL.CHL_RESOPE, CHL.CHL_RESREP, CHL.CHL_RESNEG, CHL.CHL_RESPTB, CHL.CHL_RESPTR, CHL.CHL_IMPPAG, CHL.CHL_IMPPGR, CHL.CHL_IMPREN, CHL.CHL_IMPRER, CHL.CHL_IMPREX, CHL.CHL_IMPRRE, CHL.CHL_IMPRBR "

	//SELECT campos do Registro X352
	cSelect2 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X353
	cSelect2 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X354
	cSelect2 += ", 0, 0, 0 "

	//SELECT campos do Registro X355
	cSelect2 += ", 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X356
	cSelect2 += ", 0, 0, 0 "

	cFrom2 := RetSqlName( "CFY" ) + " CFY "

	cFrom2 += "LEFT JOIN " + RetSqlName( "CHL" ) + " CHL "
	cFrom2 += "  ON CHL.CHL_FILIAL = CFY.CFY_FILIAL "
	cFrom2 += " AND CHL.CHL_ID = CFY.CFY_ID "
	cFrom2 += " AND CHL.D_E_L_E_T_ = '' "

	cFrom2 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom2 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom2 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom2 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom2 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom2 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom2 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom2 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere2 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere2 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere2 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere2 += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X352
	// ***************************************

	cSelect3 := " 'X352' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect3 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect3 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect3 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect3 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X352
	cSelect3 += ", CHM.CHM_RESPER, CHM.CHM_RESPRE, CHM.CHM_LUCDIS, CHM.CHM_LUCDRE "

	//SELECT campos do Registro X353
	cSelect3 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X354
	cSelect3 += ", 0, 0, 0 "

	//SELECT campos do Registro X355
	cSelect3 += ", 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X356
	cSelect3 += ", 0, 0, 0 "

	cFrom3 := RetSqlName( "CFY" ) + " CFY "

	cFrom3 += "LEFT JOIN " + RetSqlName( "CHM" ) + " CHM "
	cFrom3 += "  ON CHM.CHM_FILIAL = CFY.CFY_FILIAL "
	cFrom3 += " AND CHM.CHM_ID = CFY.CFY_ID "
	cFrom3 += " AND CHM.D_E_L_E_T_ = '' "

	cFrom3 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom3 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom3 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom3 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom3 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom3 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom3 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom3 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere3 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere3 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere3 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere3 += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X353
	// ***************************************

	cSelect4 := " 'X353' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect4 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect4 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect4 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect4 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X352
	cSelect4 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X353
	cSelect4 += ", CHN.CHN_RESNEG, CHN.CHN_RESNRE, CHN.CHN_SLDNEG, CHN.CHN_SLDNRE "

	//SELECT campos do Registro X354
	cSelect4 += ", 0, 0, 0 "

	//SELECT campos do Registro X355
	cSelect4 += ", 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X356
	cSelect4 += ", 0, 0, 0 "

	cFrom4 := RetSqlName( "CFY" ) + " CFY "

	cFrom4 += "LEFT JOIN " + RetSqlName( "CHN" ) + " CHN "
	cFrom4 += "  ON CHN.CHN_FILIAL = CFY.CFY_FILIAL "
	cFrom4 += " AND CHN.CHN_ID = CFY.CFY_ID "
	cFrom4 += " AND CHN.D_E_L_E_T_ = '' "

	cFrom4 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom4 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom4 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom4 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom4 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom4 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom4 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom4 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere4 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere4 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere4 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere4 += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X354
	// ***************************************

	cSelect5 := " 'X354' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect5 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect5 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect5 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect5 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X352
	cSelect5 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X353
	cSelect5 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X354
	cSelect5 += ", CHO.CHO_RESNEG, CHO.CHO_RESNRE, CHO.CHO_SLDNEG "

	//SELECT campos do Registro X355
	cSelect5 += ", 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X356
	cSelect5 += ", 0, 0, 0 "

	cFrom5 := RetSqlName( "CFY" ) + " CFY "

	cFrom5 += "LEFT JOIN " + RetSqlName( "CHO" ) + " CHO "
	cFrom5 += "  ON CHO.CHO_FILIAL = CFY.CFY_FILIAL "
	cFrom5 += " AND CHO.CHO_ID = CFY.CFY_ID "
	cFrom5 += " AND CHO.D_E_L_E_T_ = '' "

	cFrom5 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom5 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom5 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom5 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom5 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom5 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom5 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom5 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere5 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere5 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere5 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere5 += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X355
	// ***************************************

	cSelect6 := " 'X355' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect6 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect6 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect6 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect6 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X352
	cSelect6 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X353
	cSelect6 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X354
	cSelect6 += ", 0, 0, 0 "

	//SELECT campos do Registro X355
	cSelect6 += ", CHP.CHP_RENPAS, CHP.CHP_RENPRE, CHP.CHP_RENTOT, CHP.CHP_RENTRE, CHP.CHP_RENATV, CHP.CHP_RENARE, CHP.CHP_PERCEN "

	//SELECT campos do Registro X356
	cSelect6 += ", 0, 0, 0 "

	cFrom6 := RetSqlName( "CFY" ) + " CFY "

	cFrom6 += "LEFT JOIN " + RetSqlName( "CHP" ) + " CHP "
	cFrom6 += "  ON CHP.CHP_FILIAL = CFY.CFY_FILIAL "
	cFrom6 += " AND CHP.CHP_ID = CFY.CFY_ID "
	cFrom6 += " AND CHP.D_E_L_E_T_ = '' "

	cFrom6 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom6 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom6 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom6 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom6 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom6 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom6 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom6 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere6 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere6 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere6 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere6 += "  AND CFY.D_E_L_E_T_ = '' "

	// ***************************************
	// UNION com informações do Registro X356
	// ***************************************

	cSelect7 := " 'X356' REGISTRO, CFY.CFY_RAZSOC, CFY.CFY_NIF CFY_NIF, CFY.CFY_INDCTL, C08.C08_PAISSX, CFY.CFY_INDREP, CFY.CFY_INDCON, CFY.CFY_MOTNCO "
	If TAFColumnPos( "CFY_CNPJ" ) 
		cSelect7 += ", CFY.CFY_CNPJ "
	EndIf
	cSelect7 += ", CZU.CZU_CODIGO "
	//SELECT campos do Registro X350
	cSelect7 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X351
	cSelect7 += ", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X352
	cSelect7 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X353
	cSelect7 += ", 0, 0, 0, 0 "

	//SELECT campos do Registro X354
	cSelect7 += ", 0, 0, 0 "

	//SELECT campos do Registro X355
	cSelect7 += ", 0, 0, 0, 0, 0, 0, 0 "

	//SELECT campos do Registro X356
	cSelect7 += ", CHQ.CHQ_PERPAR, CHQ.CHQ_ATVTOT, CHQ.CHQ_PATLIQ "

	cFrom7 := RetSqlName( "CFY" ) + " CFY "

	cFrom7 += "LEFT JOIN " + RetSqlName( "CHQ" ) + " CHQ "
	cFrom7 += "  ON CHQ.CHQ_FILIAL = CFY.CFY_FILIAL "
	cFrom7 += " AND CHQ.CHQ_ID = CFY.CFY_ID "
	cFrom7 += " AND CHQ.D_E_L_E_T_ = '' "

	cFrom7 += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom7 += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom7 += " AND C08.C08_ID = CFY.CFY_PAIS "
	cFrom7 += " AND C08.D_E_L_E_T_ = '' "
	
	cFrom7 += "LEFT JOIN " + RetSqlName( "CZU" ) + " CZU "
	cFrom7 += "  ON CZU.CZU_FILIAL = '" + xFilial( "CZU" ) + "' "
	cFrom7 += " AND CZU.CZU_ID = CFY.CFY_IDMOED "
	cFrom7 += " AND CZU.D_E_L_E_T_ = '' "

	//cWhere7 := "      CFY.CFY_FILIAL IN (" + cFilSel + ") "
	cWhere7 := " CFY.CFY_FILIAL = '" + xFilial( "CFY" ) + "' "
	cWhere7 += "  AND CFY.CFY_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere7 += "  AND CFY.D_E_L_E_T_ = '' "

	cOrderBy := "CFY_NIF, REGISTRO "

ElseIf cReg $ "X410"

	cSelect := "C08.C08_PAISSX, CG0.CG0_HOMEDI, CG0.CG0_SERVDI "

	cFrom := RetSqlName( "CG0" ) + " CG0 "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CG0.CG0_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CG0.CG0_FILIAL IN (" + cFilSel + ") "
	cWhere := " CG0.CG0_FILIAL = '" + xFilial( "CG0" ) + "' "
	cWhere += "AND CG0.CG0_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CG0.D_E_L_E_T_ = '' "

	cOrderBy := "CG0_FILIAL, CG0_PERIOD "

ElseIf cReg $ "X420"

	cSelect := "CG2.CG2_TIPROY, C08.C08_PAISSX, CG2.CG2_VLSW, CG2.CG2_VLAUT, CG2.CG2_VLMARC, CG2.CG2_VLPAT, CG2.CG2_VLKNOW, CG2.CG2_VLFRAN, CG2.CG2_VLINT "

	cFrom := RetSqlName( "CG2" ) + " CG2 "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CG2.CG2_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CG2.CG2_FILIAL IN (" + cFilSel + ") "
	cWhere := " CG2.CG2_FILIAL = '" + xFilial( "CG2" ) + "' "
	cWhere += "AND CG2.CG2_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CG2.D_E_L_E_T_ = '' "

	cOrderBy := "CG2_FILIAL, CG2_PERIOD "

ElseIf cReg $ "X430"

	cSelect := "C08.C08_PAISSX, CG3.CG3_VLASSI, CG3.CG3_VLTEC, CG3.CG3_VLEXT, CG3.CG3_VLJUR, CG3.CG3_VLDJU, CG3.CG3_VLDIVI "

	cFrom := RetSqlName( "CG3" ) + " CG3 "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CG3.CG3_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CG3.CG3_FILIAL IN (" + cFilSel + ") "
	cWhere := " CG3.CG3_FILIAL = '" + xFilial( "CG3" ) + "' "
	cWhere += "AND CG3.CG3_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CG3.D_E_L_E_T_ = '' "

	cOrderBy := "CG3_FILIAL, CG3_PERIOD "

ElseIf cReg $ "X450"

	cSelect := "C08.C08_PAISSX, CG5.CG5_VLASSI, CG5.CG5_VLTEC, CG5.CG5_VLEXT, CG5.CG5_VLJPF, CG5.CG5_VLJPJ, CG5.CG5_VLDJUR, CG5.CG5_DIVIPF, CG5.CG5_DIVIPJ "

	cFrom := RetSqlName( "CG5" ) + " CG5 "

	cFrom += "LEFT JOIN " + RetSqlName( "C08" ) + " C08 "
	cFrom += "  ON C08.C08_FILIAL = '" + xFilial( "C08" ) + "' "
	cFrom += " AND C08.C08_ID = CG5.CG5_PAIS "
	cFrom += " AND C08.D_E_L_E_T_ = '' "

	//cWhere := "    CG5.CG5_FILIAL IN (" + cFilSel + ") "
	cWhere := " CG5.CG5_FILIAL = '" + xFilial( "CG5" ) + "' "
	cWhere += "AND CG5.CG5_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CG5.D_E_L_E_T_ = '' "

	cOrderBy := "CG5_FILIAL, CG5_PERIOD "

ElseIf cReg $ "X291|X292|X390|X400|X460|X470|X480|X490|X500|X510"

	cSelect := "CH6.CH6_CODIGO, CH6.CH6_DESCRI, CFT.CFT_VALOR "

	cFrom := RetSqlName( "CFT" ) + " CFT "

	cFrom += "INNER JOIN " + RetSqlName( "CFU" ) + " CFU "
	cFrom += "  ON CFU.CFU_FILIAL = '" + xFilial( "CFU" ) + "' "
	cFrom += " AND CFU.CFU_ID = CFT.CFT_IDRECF "
	cFrom += " AND CFU.D_E_L_E_T_ = '' "

	cFrom += "INNER JOIN " + RetSqlName( "CH6" ) + " CH6 "
	cFrom += "   ON CH6.CH6_FILIAL = '" + xFilial( "CH6" ) + "' "
	cFrom += "  AND CH6.CH6_ID = CFT.CFT_IDCODL
	cFrom += "  AND CH6.D_E_L_E_T_ = ''

	//cWhere := "    CFT.CFT_FILIAL IN (" + cFilSel + ") "
	cWhere := " CFT.CFT_FILIAL = '" + xFilial( "CFT" ) + "' "
	cWhere += "AND CFT.CFT_PERIOD BETWEEN '" + DToS( aWizard[1,1] ) + "' AND '" + DToS( aWizard[1,2] ) + "' "
	cWhere += "AND CFU.CFU_CODIGO = '" + cReg + "' "
	cWhere += "AND CFT.D_E_L_E_T_ = '' "

	cOrderBy := "CFT_FILIAL " 
	If cReg $ "X291"
		cOrderBy += ",CH6_CODIGO "
	EndIf 	 
	cOrderBy += ",CFT_PERIOD "
	
EndIf

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"
cOrderBy := "%" + cOrderBy + "%"

cSelect2  := "%" + cSelect2  + "%"
cFrom2    := "%" + cFrom2    + "%"
cWhere2   := "%" + cWhere2   + "%"

cSelect3  := "%" + cSelect3  + "%"
cFrom3    := "%" + cFrom3    + "%"
cWhere3   := "%" + cWhere3   + "%"

cSelect4  := "%" + cSelect4  + "%"
cFrom4    := "%" + cFrom4    + "%"
cWhere4   := "%" + cWhere4   + "%"

cSelect5  := "%" + cSelect5  + "%"
cFrom5    := "%" + cFrom5    + "%"
cWhere5   := "%" + cWhere5   + "%"

cSelect6  := "%" + cSelect6  + "%"
cFrom6    := "%" + cFrom6    + "%"
cWhere6   := "%" + cWhere6   + "%"

cSelect7  := "%" + cSelect7  + "%"
cFrom7    := "%" + cFrom7    + "%"
cWhere7   := "%" + cWhere7   + "%"

If cReg == "X340"
	BeginSql Alias cAliasQry

		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
			
			UNION

		SELECT
			%Exp:cSelect2%
		FROM
			%Exp:cFrom2%
		WHERE
			%Exp:cWhere2%

		UNION

		SELECT
			%Exp:cSelect3%
		FROM
			%Exp:cFrom3%
		WHERE
			%Exp:cWhere3%
			
		UNION

		SELECT
			%Exp:cSelect4%
		FROM
			%Exp:cFrom4%
		WHERE
			%Exp:cWhere4%
						
		UNION

		SELECT
			%Exp:cSelect5%
		FROM
			%Exp:cFrom5%
		WHERE
			%Exp:cWhere5%
			
		UNION

		SELECT
			%Exp:cSelect6%
		FROM
			%Exp:cFrom6%
		WHERE
			%Exp:cWhere6%
		
		UNION

		SELECT
			%Exp:cSelect7%
		FROM
			%Exp:cFrom7%
		WHERE
			%Exp:cWhere7%	
			
		ORDER BY
			%Exp:cOrderBy%

	EndSql

Else
	BeginSql Alias cAliasQry

		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
		ORDER BY
			%Exp:cOrderBy%

	EndSql
Endif

Return()