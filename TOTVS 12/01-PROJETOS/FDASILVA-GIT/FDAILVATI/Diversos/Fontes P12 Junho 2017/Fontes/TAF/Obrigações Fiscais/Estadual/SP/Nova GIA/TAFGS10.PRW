#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGS10

Rotina de geração do registro CR=10 da GIA-SP - DETALHES CFOPs

@Param cCNAE		->	CNAE da Filial que de geração
cCNPJ   	->	Cnpj da Filial que de geração
cInscEst  	->	Inscrição Estadual da Filial que de geração
aWizard	->	Array com as informacoes da Wizard
cFilSel	->	Filiais selecionadas para o processamento
cJobAux	->	Responsável pelo controle de término do Bloco - Multi Thread

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Function TAFGS10( aWizard, cFilSel, cJobAux, cInscEst, cCNPJ, cCNAE )
	Local oError			:=	ErrorBlock( { |Obj| Alert( "Mensagem de Erro: " + Chr( 10 )+ Obj:Description ) } )
	Local cREG 			:= "CR10" + cInscEst
	Local cStrTxt 		:= ""
	Local cStrTxt10 		:= ""
	Local cStrTxt14 		:= ""
	Local cStrTxt18 		:= ""
	Local cTxtSys  		:= CriaTrab( , .F. ) + ".TXT"
	Local nHandle    		:= MsFCreate( cTxtSys )
	Local cAnoMesRef 		:= ""
	Local nValor			:= 0
	Local cRegistro 		:= ""
	Local cOperac			:= ""
	Local cIdCompl		:= "" 	//Identificação do complemento de EMpresa
	Local nVlrCont1  		:= 0 	// Valor_Contábil_1
	Local nVlrBase1  		:= 0 	// BaseCálculo_1
	Local nVlrCont2  		:= 0 	// Valor_Contábil_2
	Local nVlrBase2  		:= 0 	// BaseCálculo_2
	Local nImposto   		:= 0 	// Imposto
	Local nOutros    		:= 0 	// Outros
	Local nVlIcmsST  		:= 0 	// ICMSCobradoST
	Local nPetrEnerg 		:= 0 	// PetróleoEnergia
	Local nOutroProd 		:= 0 	// Outros Produtos
	Local nVlCont    		:= 0 	// Vlr Contabil
	Local nValDoc			:= 0 	// Vlr doc
	Local nBase      		:= 0 	// Base de Calculo
	Local cCFOP	   		:= ""	// CFOP
	Local nQtd14     		:= 0 	// qtd de registro CR=14
	Local nSbtuto    		:= 0 	// ImpRetSubstitutoST
	Local nSbtuido   		:= 0 	// ImpRetSubstituído
	Local nIsentoNT  		:= 0 	// IsentasNãoTrib
	Local nSbtuto    		:= 0 	// ImpRetSubstitutoST
	Local nSbtuido   		:= 0 	// ImpRetSubstituído
	Local nOutroImp  		:= 0 	// OutrosImp
	Local cNumDoc    		:= ""
	Local cMunGIa    		:= ""
	Local cCNPJDest  		:= ""
	Local cDtDoc     		:= ""
	Local cCodTrib   		:= ""
	Local cEstado    		:= ""
	Local cAliasQry  		:= GetNextAlias()
	Local nQtd14     		:= 0
	Local nQtd10     		:= 0
	Local nQtd18     		:= 0
	Local lFound     		:= .T.

	/*---------------------------------------------------------------------------
	Tratamento para exibição de mensagem para o usuário final, caso ocorra erro
	durante o processamento
	---------------------------------------------------------------------------*/
	Begin Sequence
		cAnoMesRef := Alltrim(aWizard[1][11]) + Alltrim(aWizard[1][9])

		QryCR10(cAnoMesRef,cFilSel,cAliasQry)

		While ( cAliasQry )->( !Eof() )

			If ( cAliasQry )->REGISTRO == "CR10"

				nQtd10++
				cRegistro	:= Alltrim(( cAliasQry )->REGISTRO )
				cCFOP    	:= Alltrim(( cAliasQry )->CFOP )
				cCodTrib 	:= Alltrim(( cAliasQry )->CODTRI )
				cNumDoc  	:= Alltrim(( cAliasQry )->NUMDOC )

				nVlCont   := ( cAliasQry )->VLCONT
				nBase     := ( cAliasQry )->BASE
				nIsentoNT := ( cAliasQry )->ISENTO + ( cAliasQry )->VLNT
				nOutros   := ( cAliasQry )->OUTROS

				While ( cAliasQry ) ->CFOP == cCFOP .AND. ( cAliasQry )->REGISTRO == cRegistro  .AND. ( cAliasQry )->( !Eof() )

					If cNumDoc  <> Alltrim(( cAliasQry )->NUMDOC )
						nVlCont   += ( cAliasQry )->VLCONT
						nBase     += ( cAliasQry )->BASE
					Endif

					nIsentoNT += ( cAliasQry )->ISENTO + ( cAliasQry )->VLNT
					nOutros   += ( cAliasQry )->OUTROS

					/*---------------------------------------------------------------------------
					Verifico se o tributo é referente a ICMS-ST
					---------------------------------------------------------------------------*/
					If ( cAliasQry )->CODTRI == '000004'

						If Left(cCFOP,2) $ ("19|29|59|69") .OR. cCFOP $ ("1360|6360|5360") .OR. ;
								( VAL(cCFOP)>=1401 .AND. VAL(cCFOP)<=1449 ) .OR. ;
								( VAL(cCFOP)>=1651 .AND. VAL(cCFOP)<=1699 ) .OR. ;
								( VAL(cCFOP)>=2401 .AND. VAL(cCFOP)<=2449 ) .OR. ;
								( VAL(cCFOP)>=2651 .AND. VAL(cCFOP)<=2699 ) .OR. ;
								( VAL(cCFOP)>=5401 .AND. VAL(cCFOP)<=5449 ) .OR. ;
								( VAL(cCFOP)>=5651 .AND. VAL(cCFOP)<=5699 ) .OR. ;
								( VAL(cCFOP)>=6401 .AND. VAL(cCFOP)<=6449 ) .OR. ;
								( VAL(cCFOP)>=6651 .AND. VAL(cCFOP)<=6699 )

							/*---------------------------------------------------------------------------
							Verifico se existe um IE de substituto cadastrado para o estado referente
							---------------------------------------------------------------------------*/
							If !Empty(( cAliasQry )->SUBSTITUTO)
								nSbtuto   += ( cAliasQry )->IMPOSTO
							Else
								nSbtuido  += ( cAliasQry )->IMPOSTO
							Endif
						Endif

					Elseif ( cAliasQry )->CODTRI == '000002'
						nImposto  += ( cAliasQry )->IMPOSTO
					Else
						nOutroImp += 	( cAliasQry )->IMPOSTO
					Endif

					( cAliasQry )->( DbSkip())
				End

				cStrTxt10	:= "10"
				cStrTxt10	+= Padr(cCFOP,6,"0")							// CFOPs
				cStrTxt10	+= xConvGIA(nVlCont,15)						// Valor Contabil
				cStrTxt10	+= xConvGIA(nBase,15)						// BaseCálculo
				cStrTxt10	+= xConvGIA(nImposto,15)						// Imposto
				cStrTxt10	+= xConvGIA(nIsentoNT,15)					// IsentasNãoTrib
				cStrTxt10	+= xConvGIA(nOutros,15)						// Outras
				cStrTxt10	+= Replicate("0",15)							// ImpostoRetidoST
				cStrTxt10	+= xConvGIA(nSbtuto,15)						// ImpRetSubstitutoST
				cStrTxt10	+= xConvGIA(nSbtuido,15)						// ImpRetSubstituído
				cStrTxt10	+= xConvGIA(nOutroImp,15)					// OutrosImpostos
			Endif

			While ( cAliasQry )->REGISTRO == "CR14"

				/*---------------------------------------------------------------------------
				Zero as variáveis
				---------------------------------------------------------------------------*/
				nImposto  := 0
				nOutros   := 0
				cEstado   := ( cAliasQry )->ESTADO

				While cEstado == ( cAliasQry )->ESTADO .AND. ( cAliasQry )->( !Eof() )

					If ( cAliasQry )->CFOP $ ("6107/6108/5307/6307") .OR. "ISENT" $ Upper( ( cAliasQry )->IE ) .OR. ( empty( ( cAliasQry )->IE ) .and. LEFT( ( cAliasQry )->IE,1 )=="6" )

						/*---------------------------------------------------------------------------
						Não Contribuinte
						---------------------------------------------------------------------------*/
						nVlrCont2 += ( cAliasQry )->VLCONT
						nVlrBase2 += ( cAliasQry )->BASE

					Else

						/*---------------------------------------------------------------------------
						Contribuinte
						---------------------------------------------------------------------------*/
						nVlrCont1 += ( cAliasQry )->VLCONT
						nVlrBase1 += ( cAliasQry )->BASE

					Endif

					nImposto  += ( cAliasQry )->IMPOSTO
					nOutros   += ( cAliasQry )->OUTROS

					IF ( cAliasQry )->CODTRI=='000004'
						If (SubStr ((cAliasQry)->CFOP, 1, 1)$"56")
							If (((Val ((cAliasQry)->CFOP)>=5401) .And. (Val ((cAliasQry)->CFOP)<=5449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=5651) .And. (Val ((cAliasQry)->CFOP)<=5699)) .Or.;
									((Val ((cAliasQry)->CFOP)>=6401) .And. (Val ((cAliasQry)->CFOP)<=6449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=6651) .And. (Val ((cAliasQry)->CFOP)<=6699)) .Or.;
									((Val ((cAliasQry)->CFOP)==5360)) .Or.;
									((Val ((cAliasQry)->CFOP)==6360)) .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="59").Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="69"))

								If Val((cAliasSF3)->F3_CFO)<>6107 .And. Val((cAliasSF3)->F3_CFO)<>6109 .And. Val((cAliasSF3)->F3_CFO)<>6110 .And. Val((cAliasSF3)->F3_CFO)<>6119
									nOutroProd	+=	(cAliasQry)->IMPOSTO							//Outros produtos quando Substituicao Tributaria
								Else
									nVlIcmsST  += ( cAliasQry )->IMPOSTO
								EndIf
							Endif

						ElseIf ( SubStr( (cAliasQry)->CFOP,1, 1 )$"12")
							If (((Val ((cAliasQry)->CFOP)<>1360) .And. (Val ((cAliasQry)->CFOP)>=1401) .And. (Val ((cAliasQry)->CFOP)<=1449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=1651) .And. (Val ((cAliasQry)->CFOP)<=1699)) .Or.;
									((Val ((cAliasQry)->CFOP)>=2401) .And. (Val ((cAliasQry)->CFOP)<=2449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=2651) .And. (Val ((cAliasQry)->CFOP)<=2699)) .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="19") .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="29"))

								nOutroProd	+=	(cAliasQry)->IMPOSTO							//Outros produtos quando Substituicao Tributaria

							Else
								nVlIcmsST  += ( cAliasQry )->IMPOSTO
							EndIf
						EndIf
					Endif

					If Val( ( cAliasQry )->CFOP )>=2251 .And. Val( ( cAliasQry )->CFOP )<=2257 .OR. 	Val( ( cAliasQry )->CFOP )>=2651 .And. Val( ( cAliasQry )->CFOP )<=2653
						nPetrEnerg += ( cAliasQry )->IMPOSTO
					Else
						nPetrEnerg += 0
					Endif

					( cAliasQry )->( dbSkip() )
				End

				DbSelectArea("C09")
				C09->(dbSetOrder(3))

				If C09->(dbSeek(xFilial("C09") + cEstado))
					cEstado   := C09->C09_CUFGIA
				Endif

				cStrTxt14	:= "14"										// Código do registro
				cStrTxt14	+= cEstado										// UF
				cStrTxt14	+= xConvGIA(nVlrCont1,15)					// Valor_Contábil_1
				cStrTxt14	+= xConvGIA(nVlrBase1,15)					// BaseCálculo_1
				cStrTxt14	+= xConvGIA(nVlrCont2,15)					// Valor_Contábil_2
				cStrTxt14	+= xConvGIA(nVlrBase2,15)					// BaseCálculo_2
				cStrTxt14	+= xConvGIA(nImposto,15)						// Imposto
				cStrTxt14	+= xConvGIA(nOutros,15)						// Outros
				cStrTxt14	+= xConvGIA(nVlIcmsST,15)					// ICMSCobradoST
				cStrTxt14	+= xConvGIA(nPetrEnerg,15)					// PetróleoEnergia
				cStrTxt14	+= xConvGIA(nOutroProd,15)					// Outros Produtos

				nQtd14++
			End

			While ( cAliasQry )->REGISTRO == "CR18"

				cNumDoc  := ( cAliasQry )->NUMDOC
				cMunGIa  := ( cAliasQry )->MUNGIA
				cCNPJDest:= ( cAliasQry )->CNPJ
				cDtDoc   := ( cAliasQry )->DTES

				While cNumDoc == ( cAliasQry )->NUMDOC .AND. ( cAliasQry )->(!EOF())

					nValDoc += ( cAliasQry )->VLCONT

					( cAliasQry )->( dbSkip() )
				End

				cStrTxt18	:= "18"
				cStrTxt18	+= PADL(right(alltrim(cNumDoc),9),9,"0")						      			// NF
				cStrTxt18	+= cDtDoc							  			    				   				// Data
				cStrTxt18	+= xConvGIA(nValDoc,15) 										    				// Valor
				cStrTxt18	+= cCNPJDest							   					   						// CNPJDest
				cStrTxt18	+= cMunGIa										    		        				// MunicípioDest
				cStrTxt18	+= CRLF

				nQtd18++
			End

			If cStrTxt10<>""
				cStrTxt  := cStrTxt10 + STRZERO(nQtd14,4) + CRLF
			Endif

			If( nQtd14 > 0 )
				cStrTxt += cStrTxt14

				If  ( nQtd18 > 0 )
					cStrTxt += "1"
				Else
					cStrTxt += "0"
				Endif

				cStrTxt += STRZERO(nQtd18,4) + CRLF
			Endif

			If( nQtd18 > 0 )
				cStrTxt += cStrTxt18
			Endif

			/*---------------------------------------------------------------------------
			Limpo as variáveis
			---------------------------------------------------------------------------*/
			nValor		 	:= 0
			nVlrCont1  	:= 0 // Valor_Contábil_1
			nVlrBase1  	:= 0 // BaseCálculo_1
			nVlrCont2  	:= 0 // Valor_Contábil_2
			nVlrBase2  	:= 0 // BaseCálculo_2
			nImposto   	:= 0 // Imposto
			nOutros    	:= 0 // Outros
			nVlIcmsST  	:= 0 // ICMSCobradoST
			nPetrEnerg 	:= 0 // PetróleoEnergia
			nOutroProd 	:= 0 // Outros Produtos
			nVlCont    	:= 0 // Vlr Contabil
			nBase      	:= 0 // Base de Calculo
			cCFOP	    	:= ""// CFOP
			nQtd14     	:= 0 // qtd de registro CR=14
			nSbtuto    	:= 0 // ImpRetSubstitutoST
			nSbtuido   	:= 0 // ImpRetSubstituído
			nIsentoNT  	:= 0 // IsentasNãoTrib
			nSbtuto    	:= 0 // ImpRetSubstitutoST
			nSbtuido   	:= 0 // ImpRetSubstituído
			nOutroImp  	:= 0 // OutrosImp
			nQtd14     	:= 0
			nQtd18     	:= 0
			cStrTxt10		:= ""
			cStrTxt14		:= ""
			cStrTxt18		:= ""

			WrtStrTxt( nHandle, cStrTxt )
		End

		( cAliasQry )->( dbCloseArea())

		cStrTxt:= "QTD" + STRZERO(nQtd10,4)

		WrtStrTxt( nHandle, cStrTxt )

		GerTxtGIA( nHandle, cTXTSys, cReg )

	Recover
		lFound := .F.
	End Sequence

	/*---------------------------------------------------------------------------
	Tratamento para ocorrência de erros durante o processamento
	---------------------------------------------------------------------------*/
	ErrorBlock( oError )

	If !lFound
		/*---------------------------------------------------------------------------
		Status 9 - Indica ocorrência de erro no processamento
		---------------------------------------------------------------------------*/
		PutGlbValue( cJobAux , "9" )
		GlbUnlock()

	Else
		/*---------------------------------------------------------------------------
		Status 1 -
		Indica que o bloco foi encerrado corretamente para processamento Multi Thread
		---------------------------------------------------------------------------*/
		PutGlbValue( cJobAux , "1" )
		GlbUnlock()
	EndIf
Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} QueryCR10

Efetua query que busca informações referentes ao Registro de CR=10 -
Detalhes de CFOPs e seus respectivos Filhos.

@Param canoMEsRef-> Ano e mes referencia
cFilSel -> Filial selecionada

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function QryCR10(cAnoMesRef,cFilSel,cAliasQry)
	Local cSelect   := ""
	Local cWhere    := ""
	Local cFrom     := ""
	Local cSelect2  := ""
	Local cWhere2   := ""
	Local cFrom2    := ""
	Local cSelect3  := ""
	Local cWhere3   := ""
	Local cFrom3    := ""
	Local cSelect4  := ""
	Local cWhere4   := ""
	Local cFrom4    := ""
	Local cGroupBy  := ""
	Local cOrdeBy   := ""
	Local cDtiniRef := sToD(cAnoMesRef+'01')
	Local cDtFimRef := Lastday(stod(cAnoMesRef+'01'),0)

	/*---------------------------------------------------------------------------
	CR10
	---------------------------------------------------------------------------*/

	cSelect 	:= " 'CR10' REGISTRO, C2F.C2F_BASE BASE, C2F.C2F_VLISEN ISENTO, C2F.C2F_VALOR IMPOSTO, C2F.C2F_VLOUTR OUTROS, C1H.C1H_UF ESTADO, "
	cSelect 	+= " C0Y.C0Y_CODIGO CFOP, C20.C20_VLDOC VLCONT,C2F.C2F_CODTRI CODTRI, C2F.C2F_VLOPE VLOPE,C20.C20_DTES DTES,C1H.C1H_CNPJ CNPJ, C1H.C1H_IE IE, "
	cSelect 	+= " ' ' MUNGIA, C2F.C2F_VLNT VLNT,' ' NUMDOC, C1F.C1F_IEST SUBSTITUTO "

	cFrom   	:= RetSqlName("C2F") + " C2F "
	cFrom		+= " INNER JOIN " + RetSqlName("C20") + " C20 ON C2F.C2F_FILIAL = C20.C20_FILIAL AND C2F.C2F_CHVNF = C20.C20_CHVNF AND C20.C20_DTES >= '"+ dtos( cDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( cDtFimRef ) + "' AND C20.D_E_L_E_T_='' "
	cFrom   	+= " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H_ID = C20.C20_CODPAR AND C1H.D_E_L_E_T_='' "
	cFrom   	+= " LEFT  JOIN " + RetSqlName("C1E") + " C1E ON C1E.C1E_FILTAF = '" + xFilial("C1E") + "' AND C1E.C1E_ATIVO = '1' AND C1E.D_E_L_E_T_ = '' "
	cFrom   	+= " LEFT  JOIN " + RetSqlName("C1F") + " C1F ON C1F.C1F_FILIAL = C1E.C1E_FILIAL AND C1F.C1F_ID = C1E.C1E_ID AND C1F.C1F_UFST = C1H.C1H_UF AND C1F.C1F_ATIVO = '1' AND C1F.D_E_L_E_T_ = '' "
	cFrom   	+= " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C2F.C2F_CFOP AND C0Y.D_E_L_E_T_ ='' "

	cWhere  	:= " C2F.C2F_FILIAL = '" + xFilial("C2F") + "' AND C2F.D_E_L_E_T_ = '' "

	/*---------------------------------------------------------------------------
	CR14
	---------------------------------------------------------------------------*/

	cSelect2	:= " DISTINCT 'CR14' REGISTRO, C2F.C2F_BASE , C2F.C2F_VLISEN ISENTO, C2F.C2F_VALOR IMPOSTO, C2F.C2F_VLOUTR OUTROS, C1H.C1H_UF ESTADO,C0Y.C0Y_CODIGO CFOP, C20.C20_VLDOC VLCONT, C2F.C2F_CODTRI CODTRI,"
	cSelect2	+= " C2F.C2F_VLOPE VLOPE, C20.C20_DTES DTES, ' ' CNPJ,C1H.C1H_IE IE, ' ' MUNGIA, C2F.C2F_VLNT VLNT,' ' NUMDOC, ' ' SUBSTITUTO "

	cFrom2  	:= RetSqlName("C2F") + " C2F"
	cFrom2  	+= " INNER JOIN " + RetSqlName("C20") + " C20 ON C20.C20_FILIAL = C2F.C2F_FILIAL AND C20.C20_CHVNF = C2F.C2F_CHVNF AND C20.C20_DTES >= '"+ dtos( cDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( cDtFimRef ) + "' AND C20.D_E_L_E_T_='' "
	cFrom2  	+= " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C2F.C2F_CFOP AND ( ( C0Y.C0Y_CODIGO >= '6000' AND C0Y.C0Y_CODIGO <= '6999' ) OR ( C0Y.C0Y_CODIGO >= '2000' AND C0Y.C0Y_CODIGO <= '2999') ) AND C0Y.D_E_L_E_T_ = '' "
	cFrom2  	+= " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' "

	cWhere2	:= " C2F.C2F_FILIAL = '" + xFilial("C2F") + "' AND ( C2F.C2F_CODTRI = '000002' OR C2F.C2F_CODTRI = '000004' ) AND C2F.D_E_L_E_T_ = '' "

	/*---------------------------------------------------------------------------
	CR18
	---------------------------------------------------------------------------*/

	cSelect3 	:= " DISTINCT 'CR18' REGISTRO, C2F.C2F_BASE BASE, C2F.C2F_VLISEN ISENTO, C2F.C2F_VALOR IMPOSTO,C2F.C2F_VLOUTR OUTROS, C1H.C1H_UF ESTADO, C0Y.C0Y_CODIGO CFOP, C20.C20_VLDOC VLCONT, C2F.C2F_CODTRI CODTRI, C2F.C2F_VLOPE VLOPE, C20.C20_DTES DTES, "
	cSelect3 	+= " C1H.C1H_CNPJ CNPJ,C1H.C1H_IE IE, C07.C07_MUNGIA MUNGIA,C2F.C2F_VLNT VLNT, C20.C20_NUMDOC NUMDOC, ' ' SUBSTITUTO "

	cFrom3		:= RetSqlName("C20") + " C20 "
	cFrom3		+= " INNER JOIN " + RetSqlName("C2F") + " C2F ON C2F.C2F_FILIAL = C20.C20_FILIAL AND C2F.C2F_CHVNF = C20.C20_CHVNF AND ( C2F.C2F_CODTRI = '000002' OR C2F.C2F_CODTRI = '000004') AND C2F.D_E_L_E_T_=''  "
	cFrom3		+= " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C2F.C2F_CFOP AND C0Y.C0Y_CODIGO <> '6107' AND C0Y.C0Y_CODIGO <> '6108' AND C0Y.D_E_L_E_T_ = '' "
	cFrom3		+= " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID = C20.C20_CODPAR AND C1H.C1H_UF IN ('000001','000003','000004','000022','000023') AND C1H.D_E_L_E_T_ = '' "
	cFrom3		+= " INNER JOIN " + RetSqlName("C07") + " C07 ON C07.C07_FILIAL = '" + xFilial("C07") + "' AND C1H.C1H_UF = C07.C07_UF AND C1H.C1H_CODMUN = C07.C07_ID AND C07.C07_MUNGIA IN ('00001','00105','00107','00255','00307','00605','00615','09841','09843','09847','99998','00301','99999') AND C07.D_E_L_E_T_ = '' "

	cWhere3  	:= " C20.C20_FILIAL = '" + xFilial("C20") + "' AND C20.C20_DTES >= '" + dTos( cDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( cDtFimRef ) + "' AND C20.C20_INDOPE ='1' AND C20.D_E_L_E_T_='' "

	cOrderBy 	:= " CFOP, REGISTRO, ESTADO, CODTRI, NUMDOC "

	cSelect  	:= "%" + cSelect  + "%"
	cFrom    	:= "%" + cFrom    + "%"
	cWhere   	:= "%" + cWhere   + "%"

	cSelect2 	:= "%" + cSelect2 + "%"
	cFrom2   	:= "%" + cFrom2   + "%"
	cWhere2  	:= "%" + cWhere2  + "%"

	cSelect3 	:= "%" + cSelect3 + "%"
	cFrom3   	:= "%" + cFrom3   + "%"
	cWhere3  	:= "%" + cWhere3  + "%"

	cOrderBy 	:= "%" + cOrderBy + "%"

	BeginSql Alias cAliasQry
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%EXP:cWhere%

		UNION

		SELECT
			%Exp:cSelect2%
		FROM
			%Exp:cFrom2%
		WHERE
			%EXP:cWhere2%

		UNION

		SELECT
			%Exp:cSelect3%
		FROM
			%Exp:cFrom3%
		WHERE
			%EXP:cWhere3%

		ORDER BY
			%Exp:cOrderBy%
	EndSql
Return