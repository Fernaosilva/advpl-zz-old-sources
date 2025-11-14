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
	Local oError			:=	ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr( 10 )+ Obj:Description ) } )
	Local cREG 			:= "CR10" + cInscEst
	Local cStrTxt 		:= ""
	Local ni 				:= 0
	Local nx 				:= 0
	Local cTxtSys  		:= CriaTrab( , .F. ) + ".TXT"
	Local nHandle    		:= MsFCreate( cTxtSys )
	Local cAnoMesRef 		:= ""
	Local nValor			:= 0
	Local cRegistro 		:= ""
	Local cOperac			:= ""
	Local cIdCompl		:= "" //Identificação do complemento de EMpresa
	Local nVlrCont1  		:= 0 // Valor_Contábil_1
	Local nVlrBase1  		:= 0 // BaseCálculo_1
	Local nVlrCont2  		:= 0 // Valor_Contábil_2
	Local nVlrBase2  		:= 0 // BaseCálculo_2
	Local nImposto   		:= 0 // Imposto
	Local nOutros    		:= 0 // Outros
	Local nVlIcmsST  		:= 0 // ICMSCobradoST
	Local nPetrEnerg 		:= 0 // PetróleoEnergia
	Local nOutroProd 		:= 0 // Outros Produtos
	Local nVlCont    		:= 0 // Vlr Contabil
	Local nValDoc			:= 0 // Vlr doc
	Local nBase      		:= 0 // Base de Calculo
	Local cCFOP	   		:= ""// CFOP
	Local nSbtuto    		:= 0 // ImpRetSubstitutoST
	Local nSbtuido   		:= 0 // ImpRetSubstituído
	Local nIsentoNT  		:= 0 // IsentasNãoTrib
	Local nOutroImp  		:= 0 // OutrosImp
	Local cNumDoc    		:= ""
	Local cMunGIa    		:= ""
	Local cCNPJDest  		:= ""
	Local cDtDoc     		:= ""
	Local cEstado    		:= ""
	Local cAliasQry  		:= GetNextAlias()
	Local cAliasQry1 		:= GetNextAlias()
	Local lFound     		:= .T.
	Local cStrTxt2		:= ""
	Local aRegCR10		:= {}
	Local aRegCR14		:= {}
	Local aRegCR18		:= {}
	Local nQtd10			:= 0
	Local nQtd14			:= 0
	Local aMungia			:= {}
	
	/*-------------------------------------------------------------------------------
	Tratamento para verificação da existência do campo C20_UF para o caso de notas de 
	entrada, com UF divergente do fornecedor origem DSERTAF2-1177/DSERTAF2-1134
	-------------------------------------------------------------------------------*/

If !TAFColumnPos( "C20_UF" ) 
	Aviso( "Dicionário Incompatível", TafAmbInvMsg(), { "Encerrar" }, 3 ) //+ Chr(13) + Chr(10) + "Deve-se aplicar o diferencial de dicionário referente aos chamados DSERTAF2-1177/ DSERTAF2-1134", { "Encerrar" }, 2 ) //##"Dicionário Incompatível" ##"Encerrar"
	Final()
ElseIf !TAFColumnPos( "C1H_CONTRI" ) 
	Aviso( "Dicionário Incompatível", TafAmbInvMsg(), { "Encerrar" }, 3 ) //+ Chr(13) + Chr(10) + "Deve-se aplicar o diferencial de dicionário referente aos chamados DSERTAF2-2708/ DSERTAF2-1134", { "Encerrar" }, 2 ) //##"Dicionário Incompatível" ##"Encerrar"
	Final()
Else 
	/*-------------------------------------------------------------------------------
	Tratamento para exibição de mensagem para o usuário final, caso ocorra erro
	durante o processamento
	-------------------------------------------------------------------------------*/
	/*	Criação de um vetor para alimentar os municipio que devem ser tratados diferente para o 
		registro CR14
	*/
	AADD(aMungia,{'00001','GUAJARA MIRIM'			,'23','RO'})
	AADD(aMungia,{'00105','BRASILEIA'				,'01','AC'})
	AADD(aMungia,{'00107','CRUZEIRO DO SUL'		,'01','AC'})
	AADD(aMungia,{'00255','MANAUS'					,'04','AM'})
	AADD(aMungia,{'00307','BONFIM'					,'24','RR'})
	AADD(aMungia,{'00605','MACAPA'					,'03','AP'})
	AADD(aMungia,{'00615','SANTANA'					,'03','AP'})
	AADD(aMungia,{'09841','PRESIDENTE FIGUEIREDO'	,'04','AM'})
	AADD(aMungia,{'09843','RIO PRETO DA EVA'		,'04','AM'})
	AADD(aMungia,{'09847','TABATINGA'				,'04','AM'})
	AADD(aMungia,{'99998','EPITACIOLANDIA'			,'01','AC'})
	AADD(aMungia,{'00301','BOA VISTA'				,'24','RR'})
	AADD(aMungia,{'99999','PACARAIMA'				,'24','RR'})
			
			
	Begin Sequence
	
		cAnoMesRef := Alltrim(aWizard[1][11]) + Alltrim(aWizard[1][9])

		QryCR10(cAnoMesRef,cAliasQry)

		(cAliasQry)->(dbgotop())
		dbSelectArea("C09")
		C09->(dbSetOrder(3))

		While ( cAliasQry )->( !Eof() )
			cStrTxt    := ""

			If ( cAliasQry )->REGISTRO == "CR10"
				nQtd10++

				cRegistro := ( cAliasQry )->REGISTRO
				cCFOP     := ( cAliasQry )->CFOP
				nVlCont   := 0
				nBase     := 0
				nIsentoNT := 0
				nOutros   := 0
				
				While ( cAliasQry )->( !Eof() ) .and. ( cAliasQry )->CFOP == cCFOP .AND. ( cAliasQry )->REGISTRO == cRegistro

					nVlCont   += ( cAliasQry )->VLOPE
					nBase     += ( cAliasQry )->BASE
					nIsentoNT += ( cAliasQry )->ISENTO + ( cAliasQry )->VLNT
					nOutros   += ( cAliasQry )->OUTROS

					If ( cAliasQry )->CODTRI == '000004'
						nSbtuto   += ( cAliasQry )->IMPOSTO_RET
					Elseif ( cAliasQry )->CODTRI == '000017' 
						nSbtuido  += ( cAliasQry )->IMPOSTO_RET
					Endif

					nImposto  += ( cAliasQry )->IMPOSTO

					( cAliasQry )->( dbSkip())

				End

				/*-------------------------------------------------------------------------------
				Aplica a regra do validador na obtenção do valor de Outros Impostos
				-------------------------------------------------------------------------------*/
				nOutroImp	:=	( nVlCont - ( nBase + nIsentoNT + nOutros + nSbtuto + nSbtuido) )
				
				If nOutroImp < 0
					nOutroImp:= 0
				Endif 

				AADD(aRegCR10,{	Padr(cCFOP,6,"0"),;																		// CFOPs
									xConvGIA(nVlCont,15),;																	// Valor Contabil
									xConvGIA(nBase,15),;																		// BaseCálculo
									xConvGIA(nImposto,15),;																	// Imposto
									xConvGIA(nIsentoNT,15),;																	// IsentasNãoTrib
									xConvGIA(nOutros,15),;			    						   						   	// Outras
									Replicate("0",15),;								    		   						   	// ImpostoRetidoST
									xConvGIA(nSbtuto,15),;																   	// ImpRetSubstitutoST
									xConvGIA(nSbtuido,15),;																	// ImpRetSubstituído
									xConvGIA(nOutroImp,15),;																	// OutrosImpostos
									'0000'})																					// QTD CR14
			Endif

			If ( cAliasQry )->REGISTRO == "CR14" 

				cCFOP     := ( cAliasQry )->CFOP
				
				While cCFOP == ( cAliasQry )->CFOP .and. ( cAliasQry )->REGISTRO == "CR14"

					/*-------------------------------------------------------------------------------
					Zero as variáveis
					-------------------------------------------------------------------------------*/
					nImposto  := 0
					nOutros   := 0
					cEstado   := Alltrim(( cAliasQry )->ESTADO)
					nVlIcmsST := 0
					nOutroProd:= 0
					nVlrCont2 := 0
					nVlrBase2 := 0
					nVlrCont1 := 0
					nVlrBase1 := 0
					nPetrEnerg:= 0

					While ( cAliasQry )->( !Eof() ) .and. ( cAliasQry )->REGISTRO == "CR14" .and. cEstado == Alltrim(( cAliasQry )->ESTADO)
						
						If LEFT( ( cAliasQry )->CFOP,1 )=="2" .OR.( cAliasQry )->CONTRI == '1' 
							nVlrCont1 += ( cAliasQry )->VLOPE
							nVlrBase1 += ( cAliasQry )->BASE  	//Base de Calculo de Contribuinte

						Elseif ( cAliasQry )->CFOP $ ("6107/6108/5307/6307") .OR. "ISENT" $ Upper( ( cAliasQry )->IE ) .OR.;
								( empty( ( cAliasQry )->IE ) .and. ALLTRIM(( cAliasQry )->RAMO) <> '4' .And. ;
								LEFT( ( cAliasQry )->CFOP,1 )=="6" ) .OR. ( cAliasQry )->CONTRI == '2'

							/*-------------------------------------------------------------------------------
							Não Contribuinte
							-------------------------------------------------------------------------------*/
							nVlrCont2 += ( cAliasQry )->VLOPE
							nVlrBase2 += ( cAliasQry )->BASE
						Else
							
							/*-------------------------------------------------------------------------------
							Contribuinte
							-------------------------------------------------------------------------------*/
							nVlrCont1 += ( cAliasQry )->VLOPE
							nVlrBase1 += ( cAliasQry )->BASE
						Endif

						nImposto  += ( cAliasQry )->IMPOSTO
						nOutros   += ( cAliasQry )->OUTROS

						If (SubStr ((cAliasQry)->CFOP, 1, 1)$"56")
							If (((Val ((cAliasQry)->CFOP)>=5401) .And. (Val ((cAliasQry)->CFOP)<=5449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=5651) .And. (Val ((cAliasQry)->CFOP)<=5699)) .Or.;
									((Val ((cAliasQry)->CFOP)>=6401) .And. (Val ((cAliasQry)->CFOP)<=6449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=6651) .And. (Val ((cAliasQry)->CFOP)<=6699)) .Or.;
									((Val ((cAliasQry)->CFOP)==5360)) .Or.;
									((Val ((cAliasQry)->CFOP)==6360)) .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="59").Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="69"))

								If !((cAliasQry)->CFOP $ ('6107|6109|6110|6119'))
									nVlIcmsST  += ( cAliasQry )->IMPOSTO_RET
								Endif

							EndIf

						ElseIf ( SubStr( (cAliasQry)->CFOP,1, 1 )$"12")
							If (((Val ((cAliasQry)->CFOP)<>1360) .And. (Val ((cAliasQry)->CFOP)>=1401) .And. (Val ((cAliasQry)->CFOP)<=1449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=1651) .And. (Val ((cAliasQry)->CFOP)<=1699)) .Or.;
									((Val ((cAliasQry)->CFOP)>=2401) .And. (Val ((cAliasQry)->CFOP)<=2449)) .Or.;
									((Val ((cAliasQry)->CFOP)>=2651) .And. (Val ((cAliasQry)->CFOP)<=2699)) .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="19") .Or.;
									(SubStr ((cAliasQry)->CFOP, 1, 2)=="29"))

								nOutroProd	+=	(cAliasQry)->IMPOSTO_RET							//Outros produtos quando Substituicao Tributaria
							EndIf
						EndIf

						If Val( ( cAliasQry )->CFOP )>=2251 .And. Val( ( cAliasQry )->CFOP )<=2257 .OR. 	Val( ( cAliasQry )->CFOP )>=2651 .And. Val( ( cAliasQry )->CFOP )<=2653
							nPetrEnerg += ( cAliasQry )->IMPOSTO
						Endif

						( cAliasQry )->( dbSkip() )
					End 
																									
					AADD(aRegCR14,{	cEstado,;													      					// UF
										xConvGIA(nVlrCont1,15),;  			    					   				 	// Valor_Contábil_1
										xConvGIA(nVlrBase1,15),; 						    		   				  	// BaseCálculo_1
										xConvGIA(nVlrCont2,15),; 			    					   					// Valor_Contábil_2
										xConvGIA(nVlrBase2,15),;  						    		   				  	// BaseCálculo_2
										xConvGIA(nImposto,15),;			    					  						// Imposto
										xConvGIA(nOutros,15),;							    		  			       // Outros
										xConvGIA(nVlIcmsST,15),;			    				     				   		// ICMSCobradoST
										xConvGIA(nPetrEnerg,15),;						    		   				   	// PetróleoEnergia
										xConvGIA(nOutroProd,15),;													   	// Outros Produtos
										'00000'})
				EndDo
			Endif

			IF ( cAliasQry )->REGISTRO == "CR18"

				cEstado  := Alltrim(( cAliasQry )->ESTADO)

				While cEstado == ( cAliasQry )->ESTADO .And. ( cAliasQry )->REGISTRO == "CR18"
					 
					cCNPJDest:= ( cAliasQry )->CNPJ
					cDtDoc   := ( cAliasQry )->DTES
					cNumDoc  := ( cAliasQry )->NUMDOC
					nValDoc  := 0
					cMungia  := ( cAliasQry )->MUNGIA

					While ( cAliasQry )->(!EOF()) .And. cNumDoc == ( cAliasQry )->NUMDOC

						nValDoc += ( cAliasQry )->VLOPE

						( cAliasQry )->( dbSkip() )
					EndDo
					
					If ( nPos := aScan( aMungia, { |x| AllTrim( x[1] ) == Alltrim(cMungia) } ) ) > 0
							AADD(aRegCR18,{	PADL(right(alltrim(cNumDoc),9),9,"0"),;			// NF
										cDtDoc,;							  			    			// Data
										xConvGIA(nValDoc,15),; 										// Valor
										cCNPJDest,;							   						// CNPJDest
										cMunGIa})										    			// MunicípioDest							
					  
					Endif
				Enddo
				
				aRegCR14[Len(aRegCR14)][11] := "1" + STRZERO(Len(aRegCR18),4)

			EndIF

			If Len(aRegCR14) > 0
			
				QryCR14(cAnoMesRef,@cAliasQry1,cCFOP)
				(cAliasQry1)->(dbgotop())
				While ( cAliasQry1 )->( !Eof() )
					nQtd14 := nQtd14+1 
					( cAliasQry1 )->( dbSkip() )
				Enddo
				 (cAliasQry1)->(dbclosearea())
				aRegCR10[1][11]:=STRZERO(nQtd14,4)
				nQtd14 := 0
			Endif

			/*-------------------------------------------------------------------------------
			Gereando string do CR=10
			-------------------------------------------------------------------------------*/
			if len(aRegCR10) > 0
				cStrTxt += "10"
				For ni:=1 to 11
					cStrTxt += aRegCR10[1][ni]
				next
				cStrTxt += CRLF
			Endif
			/*-------------------------------------------------------------------------------
			Gereando string do CR=14
			-------------------------------------------------------------------------------*/
			if len(aRegCR14) > 0
				aSort(aRegCR14,,, { |x, y| x[1] < y[1] })//Acrescentado um order by para que os itens venham na ordem correta para geração do arquivo
				For ni:=1 to len(aRegCR14)
					cStrTxt += "14"
					For nx := 1 to 11
						cStrTxt += aRegCR14[ni][nx]
					Next
					cStrTxt += CRLF
				next
			Endif
			/*-------------------------------------------------------------------------------
			Gereando string do CR=18
			-------------------------------------------------------------------------------*/
			if len(aRegCR18) > 0 
				//aSort(aRegCR18,,, { |x, y| x[1] < y[1] })//Acrescentado um order by para que os itens venham na ordem correta para geração do arquivo
				For ni:=1 to len(aRegCR18)
					cStrTxt += "18"
					For nx := 1 to 5
						cStrTxt += aRegCR18[ni][nx]
					Next
					cStrTxt += CRLF
				next
			Endif
			/*-------------------------------------------------------------------------------
			Limpo as variáveis
			-------------------------------------------------------------------------------*/
			nValor     := 0
			nVlrCont1  := 0 // Valor_Contábil_1
			nVlrBase1  := 0 // BaseCálculo_1
			nVlrCont2  := 0 // Valor_Contábil_2
			nVlrBase2  := 0 // BaseCálculo_2
			nImposto   := 0 // Imposto
			nOutros    := 0 // Outros
			nVlIcmsST  := 0 // ICMSCobradoST
			nPetrEnerg := 0 // PetróleoEnergia
			nOutroProd := 0 // Outros Produtos
			nVlCont    := 0 // Vlr Contabil
			nBase      := 0 // Base de Calculo
			cCFOP	    := ""// CFOP
			nSbtuto    := 0 // ImpRetSubstitutoST
			nSbtuido   := 0 // ImpRetSubstituído
			nIsentoNT  := 0 // IsentasNãoTrib
			nSbtuto    := 0 // ImpRetSubstitutoST
			nSbtuido   := 0 // ImpRetSubstituído
			nOutroImp  := 0 // OutrosImp
			aRegCR10   := {}
			aRegCR14   := {}
			aRegCR18   := {}

			WrtStrTxt( nHandle, cStrTxt )
		End

		( cAliasQry )->( dbCloseArea())

		cStrTxt	:= "QTD" + STRZERO(nQtd10,4)
		WrtStrTxt( nHandle, cStrTxt )

		GerTxtGIA( nHandle, cTXTSys, cReg )

	Recover
		lFound := .F.
	End Sequence

	/*-------------------------------------------------------------------------------
	Tratamento para ocorrência de erros durante o processamento
	-------------------------------------------------------------------------------*/
	ErrorBlock( oError )

	If !lFound

		/*-------------------------------------------------------------------------------
		Status 9 -
		Indica ocorrência de erro no processamento
		-------------------------------------------------------------------------------*/
		PutGlbValue( cJobAux , "9" )
		GlbUnlock()

	Else
		/*-------------------------------------------------------------------------------
		Status 1 -
		Indica que o bloco foi encerrado corretamente para processamento Multi Thread
		-------------------------------------------------------------------------------*/
		PutGlbValue( cJobAux , "1" )
		GlbUnlock()
	EndIf
Endif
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

Static Function QryCR10(cAnoMesRef,cAliasQry)
	Local cSelect   	:= ""
	Local cWhere    	:= ""
	Local cFrom     	:= ""
	Local cSelect2  	:= ""
	Local cWhere2   	:= ""
	Local cFrom2    	:= ""
	Local cSelect3  	:= ""
	Local cWhere3   	:= ""
	Local cFrom3    	:= ""
	Local cSelect4  	:= ""
	Local cWhere4   	:= ""
	Local cFrom4    	:= ""
	Local cGroupBy  	:= ""
	Local cGroupBy10	:= ""
	Local cGroupBy14	:= ""
	Local cGroupBy18	:= ""
	Local cOrdeBy   	:= ""
	Local cSelectC10	:= ""
	Local cFromC10  	:= ""
	Local cWhereC10 	:= ""
	Local cSelectC11	:= ""
	Local cFromC11  	:= ""
	Local cWhereC11 	:= ""
	Local cGroupBy11	:= ""
	Local cSelect14  	:= ""
	Local cWhere14   	:= ""
	Local cGroupB14	:= ""
	Local cFrom14    	:= ""	
	Local cCmpRamo	:= iif( TAFColumnPos( "C1H_RAMO" ) , "C1H_RAMO" , "''" )
	Local dDtiniRef 	:= Firstday(stod(cAnoMesRef+'01'),1)
	Local dDtFimRef 	:= Lastday(stod(cAnoMesRef+'01'),0)

	/*-------------------------------------------------------------------------------
	CR10
	-------------------------------------------------------------------------------*/

	cSelect := " 'CR10' REGISTRO, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' OR (C2F.C2F_CODTRI = '000004' AND C20.C20_TPDOC = '000003') THEN C2F.C2F_VLOPE ELSE 0 END) VLOPE, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_BASE 			END) BASE, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VALOR 			END) IMPOSTO, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLISEN 			END) ISENTO, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLNT  			END) VLNT, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOUTR 			END) OUTROS, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_BASE 	ELSE 0 END)  BASE_RET, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_VALOR	ELSE 0 END)  IMPOSTO_RET, "
	cSelect += " SUM(CASE WHEN C2F.C2F_CODTRI = '000003' THEN C2F.C2F_VALOR	ELSE 0 END)  IMP_DIF_ALIQ , "
	cSelect += " '' ESTADO,  C0Y.C0Y_CODIGO CFOP, '' CNPJ, '' IE,  ' ' MUNGIA,'' NUMDOC, '' DTES, C1F.C1F_IEST SUBSTITUTO,"
	cSelect += " '' RAMO, C2F.C2F_CODTRI CODTRI, C1H.C1H_CONTRI CONTRI "

	cFrom   := RetSqlName("C2F") + " C2F "
	cFrom	 += " INNER JOIN " + RetSqlName("C20") + " C20 ON C2F.C2F_FILIAL = C20.C20_FILIAL           AND C2F.C2F_CHVNF = C20.C20_CHVNF  AND C20.C20_DTES >= '"+ dtos( dDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( dDtFimRef ) + "' AND C20.D_E_L_E_T_='' "
	cFrom   += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H_ID        = C20.C20_CODPAR AND C1H.D_E_L_E_T_='' "
	cFrom   += " LEFT JOIN "  + RetSqlName("C1E") + " C1E ON C1E.C1E_FILTAF = '" + xFilial("C1E") + "' AND C1E.C1E_ATIVO = '1'            AND C1E.D_E_L_E_T_ = '' "
	cFrom   += " LEFT JOIN "  + RetSqlName("C1F") + " C1F ON C1F.C1F_FILIAL = C1E.C1E_FILIAL           AND C1F.C1F_ID    = C1E.C1E_ID     AND C1F.C1F_UFST = C1H.C1H_UF AND C1F.C1F_ATIVO = '1' AND C1F.D_E_L_E_T_ = '' "
	cFrom   += " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID    = C2F.C2F_CFOP   AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6933') AND C0Y.D_E_L_E_T_ ='' "

	cWhere  := " C2F.C2F_FILIAL = '" + xFilial("C2F") + "' AND C2F.D_E_L_E_T_ = ''  AND C2F.C2F_CODTRI IN ('000002','000003','000004','000017') "
	cWhere	 += " AND C20.C20_DTES >= '" + Dtos(dDtiniRef) + "' AND C20.C20_DTES <= '" + Dtos(dDtFimRef) + "' AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') " //RETIRADA DAS NOTAS CANCELADAS 
	cWhere	 += " AND C0Y.C0Y_CODIGO NOT IN ('1602','1605','5602','5605')" //acrescentado o CFOP 5927 a partir de 01/01/2016

	cGroupBy:= " C0Y.C0Y_CODIGO, C1F.C1F_IEST, C2F.C2F_CODTRI, C1H.C1H_CONTRI "


	/*-------------------------------------------------------------------------------
	Selecionando as notas fiscais de transferencias de crédito/debito
	Para as notas fiscais de transferencias de crédito eu executo um
	select no item da nota C30, pois esse tipo de nota não possui C2F
	-------------------------------------------------------------------------------*/
	cSelectC10	:= " DISTINCT 'CR10' REGISTRO, SUM(C30.C30_TOTAL) VLOPE, 0 BASE, 0 IMPOSTO, 0 ISENTO,  0 VLNT, 0 OUTROS, 0 BASE_RET,  0 IMPOSTO_RET, "
	cSelectC10	+= " 0 IMP_DIF_ALIQ, '' ESTADO,  C0Y.C0Y_CODIGO CFOP, '' CNPJ, '' IE,  ' ' MUNGIA,'' NUMDOC,'' DTES, '' SUBSTITUTO, '' RAMO,'' CODTRI, '' CONTRI "

	cFromC10	:= RetSqlName("C20") + " C20 "
	cFromC10	+= " INNER JOIN " + RetSqlName('C30') + " C30 ON C30.C30_FILIAL = C20.C20_FILIAL AND C30.C30_CHVNF = C20.C20_CHVNF "
	cFromC10	+= " INNER JOIN " + RetSqlName('C0Y') + " C0Y ON C0Y.C0Y_FILIAL = '        ' AND C0Y.C0Y_ID = C30.C30_CFOP "
	cFromC10	+= "									   AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6933') AND C0Y.D_E_L_E_T_ = '' "

	cWhereC10	:= " C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.D_E_L_E_T_ = '' AND C0Y.C0Y_CODIGO IN ('5603','6603','1603','2603','1601','5601') "
	cWhereC10	+= " AND C20.C20_DTES >= '" + Dtos(dDtiniRef+9) + "' AND C20.C20_DTES <= '" + Dtos(dDtFimRef+9) + "' AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') " //RETIRADA DAS NOTAS CANCELADAS E INUTILIZADAS

	cGroupBy10:= " C0Y.C0Y_CODIGO"
	
	/*-------------------------------------------------------------------------------
	Selecionando as notas fiscais de Complemento de IPI
	-------------------------------------------------------------------------------*/
	cSelectC11	:= " DISTINCT 'CR10' REGISTRO, SUM(C30.C30_TOTAL) VLOPE, 0 BASE, 0 IMPOSTO, 0 ISENTO,  0 VLNT, 0 OUTROS, 0 BASE_RET,  0 IMPOSTO_RET, "
	cSelectC11	+= " 0 IMP_DIF_ALIQ, '' ESTADO,  C0Y.C0Y_CODIGO CFOP, '' CNPJ, '' IE,  ' ' MUNGIA,'' NUMDOC,'' DTES, '' SUBSTITUTO, '' RAMO,'' CODTRI, '' CONTRI "

	cFromC11	:= RetSqlName("C20") + " C20 "
	cFromC11	+= " INNER JOIN " + RetSqlName('C30') + " C30 ON C30.C30_FILIAL = C20.C20_FILIAL AND C30.C30_CHVNF = C20.C20_CHVNF "
	cFromC11	+= " INNER JOIN " + RetSqlName('C0Y') + " C0Y ON C0Y.C0Y_FILIAL = '        ' AND C0Y.C0Y_ID = C30.C30_CFOP AND C0Y.D_E_L_E_T_ ='' "
	cFromC11	+= "									   AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6933') AND C0Y.D_E_L_E_T_ = '' "

	cWhereC11	:= " C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.D_E_L_E_T_ = '' "
	cWhereC11	+= " AND C20.C20_DTES >= '" + Dtos(dDtiniRef+9) + "' AND C20.C20_DTES <= '" + Dtos(dDtFimRef+9) + "' "
	cWhereC11	+= " AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') " //RETIRADA DAS NOTAS CANCELADAS E INUTILIZADAS
	cWhereC11	+= " AND C20_TPDOC = '000004' "
	
	cGroupBy11:= " C0Y.C0Y_CODIGO"

	/*-------------------------------------------------------------------------------
	CR14
	-------------------------------------------------------------------------------*/
	cSelect2:= " DISTINCT 'CR14' REGISTRO, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOPE 			END) VLOPE, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_BASE 			END) BASE,  "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VALOR 			END) IMPOSTO,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLISEN 			END) ISENTO,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLNT  			END) VLNT,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOUTR 			END) OUTROS, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_BASE 	ELSE 0 END)  BASE_RET,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_VALOR	ELSE 0 END)  IMPOSTO_RET,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000003' THEN C2F.C2F_VALOR	ELSE 0 END)  IMP_DIF_ALIQ ,"
	cSelect2+= " C09.C09_CUFGIA ESTADO,  "
	cSelect2+= " C0Y.C0Y_CODIGO CFOP, "
	cSelect2+= " '' CNPJ 	, '' IE,  "
	cSelect2+= " '' MUNGIA	, '' NUMDOC, "
	cSelect2+= " '' DTES, '' SUBSTITUTO, " + cCmpRamo + " RAMO, '' CODTRI, C1H.C1H_CONTRI CONTRI "

	cFrom2  := RetSqlName("C2F") + " C2F"
	cFrom2  += " INNER JOIN " + RetSqlName("C20") + " C20 ON C20.C20_FILIAL = C2F.C2F_FILIAL           AND C20.C20_CHVNF = C2F.C2F_CHVNF  AND C20.C20_DTES >= '"+ dtos( dDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( dDtFimRef ) + "' AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006')  AND C20.D_E_L_E_T_='' "
	cFrom2  += " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID    = C2F.C2F_CFOP   AND ( ( C0Y.C0Y_CODIGO >= '6000' AND C0Y.C0Y_CODIGO <= '6999' ) OR ( C0Y.C0Y_CODIGO >= '2000'  AND C0Y.C0Y_CODIGO <= '2999') ) "
	cFrom2	 += "									    AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6933') AND C0Y.D_E_L_E_T_ = '' " 
	cFrom2  += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' "
	cFrom2  += " INNER JOIN " + RetSqlName("C09") + " C09 ON C09.C09_FILIAL = '" + xFilial("C09") + "' AND C09.C09_ID    = C20.C20_UF  	 AND C09_CUFGIA NOT IN ('09','11','26') AND C09.D_E_L_E_T_ <> '*' "
	cFrom2  += " INNER JOIN " + RetSqlName("C07") + " C07 ON C07.C07_FILIAL = '" + xFilial("C07") + "' AND C07.C07_UF    = C1H.C1H_UF 	 AND C07.C07_ID = C1H.C1H_CODMUN        AND C07.D_E_L_E_T_ <> '*' "
	
	cWhere2 := " C2F.C2F_FILIAL = '" + xFilial("C2F")  + "' "
	cWhere2 += " AND C2F.C2F_CODTRI IN ('000002','000003','000004','000017') " //RETIRADA DAS NOTAS CANCELADAS/INUTILIZADAS/DENEGADAS
	cWhere2 += " AND C2F.D_E_L_E_T_ = '' " 

	cGroupBy14:= " C0Y.C0Y_CODIGO, C09.C09_CUFGIA " + iif( cCmpRamo == "''" , "",",C1H.C1H_RAMO" ) + ", C1H.C1H_CONTRI "


	/*-------------------------------------------------------------------------------
	CR14 - COMPLEMENTO DE IPI
	-------------------------------------------------------------------------------*/
	cSelect14:= " DISTINCT 'CR14' REGISTRO, "
	cSelect14+= " SUM(C30.C30_TOTAL) VLOPE, "
	cSelect14+= " 0 BASE, 0 IMPOSTO, 0 ISENTO, 0 VLNT, 0 OUTROS, "
	cSelect14+= " 0 BASE_RET, 0 IMPOSTO_RET, 0 IMP_DIF_ALIQ, "
	cSelect14+= " C09.C09_CUFGIA ESTADO, C0Y.C0Y_CODIGO CFOP, '' CNPJ, "
	cSelect14+= " '' IE, ' ' MUNGIA, '' NUMDOC, '' DTES, '' SUBSTITUTO, "
	cSelect14+= " '' RAMO, '' CODTRI, C1H.C1H_CONTRI CONTRI "
	
	cFrom14  := RetSqlName("C20") + " C20 "

	cFrom14 += " INNER JOIN " + RetSqlName('C30') + " C30 ON C30.C30_FILIAL = '" + xFilial("C30") + "' AND C30.C30_FILIAL = C20.C20_FILIAL AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_ ='' " 
	cFrom14 += " INNER JOIN " + RetSqlName('C0Y') + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID = C30.C30_CFOP       AND C0Y.D_E_L_E_T_ ='' "
	cFrom14 += " INNER JOIN " + RetSqlName("C09") + " C09 ON C09.C09_FILIAL = '" + xFilial("C09") + "' AND C09.C09_ID = C20.C20_UF         AND C09_CUFGIA NOT IN ('09','11','26') AND C09.D_E_L_E_T_ <> '*' "
	cFrom14 += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID = C20.C20_CODPAR     AND C1H.D_E_L_E_T_ = '' "
	
	cWhere14 := " C20.C20_DTES >= '"+ dtos( dDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( dDtFimRef ) + "' "
	cWhere14 += " AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') "
	cWhere14 += " AND C20_TPDOC = '000004' "

	cGroupB14:= "C0Y.C0Y_CODIGO, C09.C09_CUFGIA, C1H.C1H_CONTRI "
	/*-------------------------------------------------------------------------------
	CR18
	-------------------------------------------------------------------------------*/
	cSelect3 := " DISTINCT 'CR18' REGISTRO,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOPE 			END) VLOPE,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_BASE 			END) BASE, "
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VALOR 			END) IMPOSTO,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLISEN 		END) ISENTO, "
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLNT  			END) VLNT, "
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOUTR 		END) OUTROS,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_BASE 	ELSE 0 END)  BASE_RET,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_VALOR	ELSE 0 END)  IMPOSTO_RET,"
	cSelect3 += " SUM(CASE WHEN C2F.C2F_CODTRI = '000003' THEN C2F.C2F_VALOR	ELSE 0 END)  IMP_DIF_ALIQ ,"
	cSelect3 += " C09.C09_CUFGIA ESTADO,  C0Y.C0Y_CODIGO CFOP, C1H.C1H_CNPJ CNPJ, '' IE,  C07.C07_MUNGIA MUNGIA,  C20.C20_NUMDOC NUMDOC, C20.C20_DTES DTES, '' SUBSTITUTO, '' RAMO, '' CODTRI, C1H.C1H_CONTRI CONTRI "

	cFrom3	:= RetSqlName("C20") + " C20 "
	cFrom3	+= "INNER JOIN " + RetSqlName("C2F") + " C2F ON C20.C20_FILIAL = C2F.C2F_FILIAL 				AND C20.C20_CHVNF = C2F.C2F_CHVNF  AND C2F.C2F_CODTRI IN ('000002','000003','000004') AND C2F.D_E_L_E_T_ <> '*' "
	cFrom3	+= "INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "'  AND C0Y.C0Y_ID    = C2F.C2F_CFOP   AND C0Y.C0Y_CODIGO >= '5101' AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6107','6108','6933') AND C0Y.D_E_L_E_T_ <> '*'  "
	cFrom3	+= "INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "'	AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.C1H_UF IN ('000001','000003','000004','000022','000023','000024') AND C1H.C1H_PPES = '2' AND C1H.D_E_L_E_T_ <> '*' "
	cFrom3 += "INNER JOIN " + RetSqlName("C09") + " C09 ON C09.C09_FILIAL = '" + xFilial("C09") + "'  AND C09.C09_ID    = C1H.C1H_UF  	AND C09.C09_CUFGIA IN ('01','03','04','23','24') AND C09.D_E_L_E_T_ <> '*' "
	cFrom3 += "INNER JOIN " + RetSqlName("C07") + " C07 ON C07.C07_FILIAL = '" + xFilial("C07") + "'  AND C07.C07_UF    = C1H.C1H_UF 	   	AND C07.C07_ID = C1H.C1H_CODMUN AND C07.C07_MUNGIA <> '' AND C07.D_E_L_E_T_ <> '*' "

	cWhere3   := " C20.C20_FILIAL = '" + xFilial("C20") + "' AND C20.C20_DTES >= '" + dTos( dDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( dDtFimRef ) + "' "
	cWhere3   += " AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') "
	cWhere3   += " AND C20.C20_INDOPE ='1' AND C20.D_E_L_E_T_='' "
	
	cGroupBy18:= " C20.C20_NUMDOC,C20.C20_DTES,C0Y.C0Y_CODIGO,C09.C09_CUFGIA,C1H_CNPJ,C07.C07_MUNGIA, C1H.C1H_CONTRI "
	
	cOrderBy  := " CFOP, ESTADO, REGISTRO, NUMDOC ASC "

	cSelect  		:= "%" + cSelect  	+ "%"
	cFrom    		:= "%" + cFrom    	+ "%"
	cWhere   		:= "%" + cWhere   	+ "%"
	cGroupBy 		:= "%" + cGroupBy 	+ "%"

	cSelectC10 	:= "%" + cSelectC10  + "%"
	cFromC10   	:= "%" + cFromC10    + "%"
	cWhereC10  	:= "%" + cWhereC10   + "%"
	cGroupBy10 	:= "%" + cGroupBy10	+ "%"

	cSelectC11 	:= "%" + cSelectC11  + "%"
	cFromC11   	:= "%" + cFromC11    + "%"
	cWhereC11  	:= "%" + cWhereC11   + "%"
	cGroupBy11 	:= "%" + cGroupBy11	+ "%"

	cSelect2   	:= "%" + cSelect2 	+ "%"
	cFrom2     	:= "%" + cFrom2   	+ "%"
	cWhere2    	:= "%" + cWhere2  	+ "%"
	cGroupBy14 	:= "%" + cGroupBy14	+ "%"
	
	cSelect14  	:= "%" + cSelect14	+ "%"
	cFrom14    	:= "%" + cFrom14  	+ "%"
	cWhere14   	:= "%" + cWhere14 	+ "%"
	cGroupB14  	:= "%" + cGroupB14 	+ "%"	

	cSelect3   	:= "%" + cSelect3 	+ "%"
	cFrom3     	:= "%" + cFrom3   	+ "%"
	cWhere3    	:= "%" + cWhere3  	+ "%"
	cGroupBy18 	:= "%" + cGroupBy18 + "%"

	cOrderBy   	:= "%" + cOrderBy 	+ "%"

	BeginSql Alias cAliasQry
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%EXP:cWhere%
		GROUP BY
			%Exp:cGroupBy%

		UNION

		SELECT
			%Exp:cSelectC10%
		FROM
			%Exp:cFromC10%
		WHERE
			%EXP:cWhereC10%
		GROUP BY
			%Exp:cGroupBy10%

		UNION

		SELECT
			%Exp:cSelectC11%
		FROM
			%Exp:cFromC11%
		WHERE
			%EXP:cWhereC11%
		GROUP BY
			%Exp:cGroupBy11%
		UNION

		SELECT
			%Exp:cSelect2%
		FROM
			%Exp:cFrom2%
		WHERE
			%EXP:cWhere2%
		GROUP BY
			%Exp:cGroupBy14%
		
		UNION

		SELECT
			%Exp:cSelect14%
		FROM
			%Exp:cFrom14%
		WHERE
			%EXP:cWhere14%
		GROUP BY
			%Exp:cGroupB14%

		UNION

		SELECT
			%Exp:cSelect3%
		FROM
			%Exp:cFrom3%
		WHERE
			%EXP:cWhere3%
		GROUP BY
			%Exp:cGroupBy18%

		ORDER BY
			%Exp:cOrderBy%
	EndSql
Return



Static Function QryCR14(cAnoMesRef,cAliasQry1,cCfop)

	Local cSelect2  	:= ""
	Local cWhere2   	:= ""
	Local cFrom2    	:= ""
	Local cGroupBy14	:= ""
	Local cOrdeBy   	:= ""
	Local cSelectC10	:= ""
	Local cFromC10  	:= ""
	Local cWhereC10 	:= ""
	Local cCmpRamo	:= iif( TAFColumnPos( "C1H_RAMO" ) , "C1H_RAMO" , "''" )
	Local dDtiniRef 	:= Firstday(stod(cAnoMesRef+'01'),1)
	Local dDtFimRef 	:= Lastday(stod(cAnoMesRef+'01'),0)


	/*-------------------------------------------------------------------------------
	CR14
	-------------------------------------------------------------------------------*/
	cSelect2:= " DISTINCT 'CR14' REGISTRO, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOPE 			END) VLOPE, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_BASE 			END) BASE,  "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VALOR 			END) IMPOSTO,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLISEN 			END) ISENTO,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLNT  			END) VLNT,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000002' THEN C2F.C2F_VLOUTR 			END) OUTROS, "
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_BASE 	ELSE 0 END)  BASE_RET,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000004' OR C2F.C2F_CODTRI = '000017' THEN C2F.C2F_VALOR	ELSE 0 END)  IMPOSTO_RET,"
	cSelect2+= " SUM(CASE WHEN C2F.C2F_CODTRI = '000003' THEN C2F.C2F_VALOR	ELSE 0 END)  IMP_DIF_ALIQ ,"
	cSelect2+= " C09.C09_CUFGIA ESTADO,  "
	cSelect2+= " C0Y.C0Y_CODIGO CFOP, "
	cSelect2+= " '' CNPJ 	, '' IE,  "
	cSelect2+= " '' MUNGIA	, '' NUMDOC, "
	cSelect2+= " '' DTES, '' SUBSTITUTO, " + cCmpRamo + " RAMO, '' CODTRI "

	cFrom2  := RetSqlName("C2F") + " C2F"
	cFrom2  += " INNER JOIN " + RetSqlName("C20") + " C20 ON C20.C20_FILIAL = C2F.C2F_FILIAL           AND C20.C20_CHVNF = C2F.C2F_CHVNF  AND C20.C20_DTES >= '"+ dtos( dDtiniRef ) + "' AND C20.C20_DTES <= '" + dtos( dDtFimRef ) + "' AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006')  AND C20.D_E_L_E_T_='' "
	cFrom2  += " INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID    = C2F.C2F_CFOP   AND ( ( C0Y.C0Y_CODIGO >= '6000' AND C0Y.C0Y_CODIGO <= '6999' ) OR ( C0Y.C0Y_CODIGO >= '2000'  AND C0Y.C0Y_CODIGO <= '2999') ) AND C0Y.C0Y_CODIGO ='" + cCfop + "' "
	cFrom2  += "                                         AND C0Y.C0Y_CODIGO NOT IN ('1933','2933','5933','6933') AND C0Y.D_E_L_E_T_ = '' "
	cFrom2  += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' "
	cFrom2  += " INNER JOIN " + RetSqlName("C09") + " C09 ON C09.C09_FILIAL = '" + xFilial("C09") + "' AND C09.C09_ID    = C20.C20_UF  	 AND C09_CUFGIA NOT IN ('09','11','26') AND C09.D_E_L_E_T_ <> '*' "
	cFrom2  += " INNER JOIN " + RetSqlName("C07") + " C07 ON C07.C07_FILIAL = '" + xFilial("C07") + "' AND C07.C07_UF    = C1H.C1H_UF 	 AND C07.C07_ID = C1H.C1H_CODMUN        AND C07.D_E_L_E_T_ <> '*' "
	
	cWhere2 := " C2F.C2F_FILIAL = '" + xFilial("C2F")  + "' "
	cWhere2 += " AND C2F.C2F_CODTRI IN ('000002','000003','000004','000017') " //RETIRADA DAS NOTAS CANCELADAS/INUTILIZADAS/DENEGADAS
	cWhere2 += " AND C2F.D_E_L_E_T_ = '' " 

	cGroupBy14:= " C0Y.C0Y_CODIGO, C09.C09_CUFGIA " + iif( cCmpRamo == "''" , "",",C1H.C1H_RAMO" ) + " "
	
	cOrderBy  := " CFOP, ESTADO, REGISTRO, NUMDOC ASC "

	cSelect2   	:= "%" + cSelect2 	+ "%"
	cFrom2     	:= "%" + cFrom2   	+ "%"
	cWhere2    	:= "%" + cWhere2  	+ "%"
	cGroupBy14 	:= "%" + cGroupBy14	+ "%"

	cOrderBy   	:= "%" + cOrderBy 	+ "%"

	BeginSql Alias cAliasQry1

		SELECT
			%Exp:cSelect2%
		FROM
			%Exp:cFrom2%
		WHERE
			%EXP:cWhere2%
		GROUP BY
			%Exp:cGroupBy14%

		ORDER BY
			%Exp:cOrderBy%
	EndSql
Return