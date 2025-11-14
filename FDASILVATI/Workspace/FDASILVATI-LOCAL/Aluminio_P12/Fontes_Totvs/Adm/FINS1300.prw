#Include 'Protheus.ch'
Static lCposIRBx := !Empty( SA2->( FieldPos( "A2_CALCIRF" ) ) ) .And. ;
					!Empty( SE2->( FieldPos( "E2_VRETIRF" ) ) ) .And. !Empty( SE2->( FieldPos( "E2_PRETIRF" ) ) ) .And. ;
					!Empty( SE5->( FieldPos( "E5_VRETIRF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETIRF" ) ) )
					
Static lSeqBX := SE2->( FieldPos( "E2_SEQBX"   ) ) > 0					 

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³FINS1300 ³ Autor ³ Karen Honda           ³ Data ³02/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Geracao do evento 1300 Pagamentos diversos do e-social.     ³±± 
±±³          ³Serão enviados os titulos TXs de IR baixados                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ FINS1300()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ e-social                                                   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

/*Aguardando definição do RH para os parametros recebidos*/
Function FINS1300(cMesAno, aFiliais)
Local cQuery := ""
Local lSemFilial := .F.
Local cFilEnv := ""
Local cMVIRNAT	:= Eval({|| SuperGetMv("MV_IRF",.T.,"IRF")})
Local cAliasQry := GetNextAlias()
Local cChave := ""
Local dDataAnt := cToD("  /  /    ")
Local aTitulos := {}
//idebeneficiario
Local cCodRet := ""
Local cTipoBenef := ""
Local cCGC := ""
//dados nao residentes
Local cNomeBenef := ""
Local cPaisRes := ""
Local cLogra := ""
Local cNumLogra := ""
Local cComplem := ""
Local cBairro := ""
Local cCidade := ""
Local cCep := ""
Local cIndNIF := ""
Local cNIFBenef := ""
Local cTpRend := ""
Local cFormaTrib := ""
Local lNaoResidente := .T.

//dados pagto
Local dDtPagto
Local nVlrRendimento := 0
Local nVlrIRRF := 0

//dados pagto PF
Local cIndSuspEx := ""
Local cIndDecTerc := ""
Local cIndPerRef := ""
Local cPerRefPagto := ""
Local nTotVlrRend := 0


//Define data inicio e fim do perido
Local cDataIni := DTOS(FirstDay(ctod("01/"+Substr(cMesAno,1,2) + "/" +  Substr(cMesAno,3,4) ) ))
Local cDataFim := DTOS(LastDay(ctod("01/"+Substr(cMesAno,1,2) + "/" +  Substr(cMesAno,3,4) )))

//utilizadas no model
Local aChave := {}
Local nOpc := 3
Local aIncons := {}
Local oModel 
Local cCmpsNoUpd := ""
Local lJaGravouCabec := .F.
Local lJaCRXDelet := .F.
Local lJaCU7Delet := .F. 
Local lJaCU8Delet := .F.
Local lJaCRZDelet := .F.
Local nCRZ := 0
Local nCRX := 0
Local nCU7 := 0
Local nCU8 := 0

Local ni:= 0
Local nK:= 0
Local lLast := .F.
Local nTamLayout := 0 
Local lSemFilSA2 := .F.
Local lOracle := "ORACLE"$Upper(TCGetDB())
Local cFiliais := ""

If FWModeAccess("SE2",1)=="C" .AND. FWModeAccess("SE2",2)=="C" .AND. FWModeAccess("SE2",3)=="C"
	lSemFilial:=.T.
EndIf

If FWModeAccess("SA2",1)=="E" 
	nTamLayout += Len(FWSM0Layout(,1)) 	
EndIf

If FWModeAccess("SA2",2)=="E" 
	nTamLayout += Len(FWSM0Layout(,2)) 	
EndIf

If FWModeAccess("SA2",3)=="E" 
	nTamLayout += Len(FWSM0Layout(,3)) 	
EndIf
If nTamLayout == 0
	lSemFilSA2 := .T.
EndIf	

For nK := 1 to Len(aFiliais)
	//VErifica as filiais filhas
	For ni := 1 to Len(aFiliais[nK][3])	
		cFiliais += "'"+xFilial("SE2", aFiliais[nK][3][ni])+"'"
		If ni < Len(aFiliais[nK][3])
			cFiliais += ","
		EndIf
	Next ni	
	
	cFilEnv := aFiliais[nK][2]
	//Query para buscar os titulos TX de IR que foram pagos no periodo informado que tenham cod rend + relacionamento com o titulo Pai e fornecedor
	cQuery := "SELECT SE5.E5_VALOR VALORPG, SE5.E5_DATA DATAPG,TX.E2_CODRET,TX.E2_IRRF,TX.E2_VRETIRF, " 
	cQuery += "TX.E2_FORNECE FORNECETX, TX.E2_LOJA LOJATX, TX.E2_FILORIG, " 
	If lSeqBX
		cQuery += "TX.E2_SEQBX,"
	EndIf	
	cQuery += "TX.E2_PARCIR, TX.E2_PARCINS, TX.E2_BAIXA, TX.E2_SALDO, TX.E2_NATUREZ, TX.E2_TITPAI,"
	cQuery += "TIT.E2_PREFIXO,TIT.E2_NUM,TIT.E2_PARCELA,TIT.E2_TIPO,TIT.E2_FORNECE,TIT.E2_LOJA,TIT.E2_VALOR VALORTIT, TIT.E2_BASEIRF, TIT.E2_FORNECE, TIT.E2_LOJA,"
	cQuery += "SA2.A2_NOME, SA2.A2_TIPO,SA2.A2_CGC, SA2.A2_PAIS,SA2.A2_END,SA2.A2_NR_END, SA2.A2_COMPLEM,SA2.A2_BAIRRO, SA2.A2_MUN, SA2.A2_CEP,"
	If lCposIRBx
		cQuery += "A2_CALCIRF,"
	EndIf	
	//BENEFICIARIO EXTERIOR
	cQuery += "SA2.A2_NEMPR, SA2.A2_NIFEX, SA2.A2_PAISEX,SA2.A2_LOGEX,SA2.A2_NUMEX, SA2.A2_COMPLR, SA2.A2_TPREX,SA2.A2_TRBEX,SA2.A2_BAIEX,SA2.A2_POSEX,SA2.A2_CIDEX, SA2.A2_ESTEX,"
	//PROCESSO JUDICIAL
	cQuery += "TX.E2_NUMPRO "
	cQuery += "FROM " + RetSqlName("SE5") + " SE5 INNER JOIN " + RetSqlName("SE2") + " TX ON ( "
	cQuery += "TX.E2_FILIAL = SE5.E5_FILIAL AND "
	cQuery += "TX.E2_PREFIXO = SE5.E5_PREFIXO AND "
	cQuery += "TX.E2_NUM =  SE5.E5_NUMERO AND "
	cQuery += "TX.E2_TIPO=  SE5.E5_TIPO AND "
	cQuery += "TX.E2_PARCELA =  SE5.E5_PARCELA ) "
	cQuery += "LEFT JOIN " + RetSqlName("SE2") + " TIT ON( " 
	cQuery += "TX.E2_FILIAL = TIT.E2_FILIAL AND " 
	cQuery += "( (TX.E2_TITPAI <> '' AND TX.E2_TITPAI = TIT.E2_PREFIXO + TIT.E2_NUM + TIT.E2_PARCELA + TIT.E2_TIPO + TIT.E2_FORNECE + TIT.E2_LOJA) OR " 
	cQuery += "(TX.E2_TITPAI = '' AND TX.E2_PREFIXO = TIT.E2_PREFIXO AND TX.E2_NUM = TIT.E2_NUM AND TX.E2_PARCELA = TIT.E2_PARCIR  )) ) " 
	cQuery += "INNER JOIN " + RetSqlName("SA2") + " SA2 ON ( "
	If !lSemFilSA2
		if lOracle
			cQuery += " SA2.A2_FILIAL = SUBSTR(TX.E2_FILORIG,1," + Str(nTamLayout) + ") AND "                      
		else	
			cQuery += " SA2.A2_FILIAL = SUBSTRING(TX.E2_FILORIG,1," + Str(nTamLayout) + ") AND "                      
		endif
	EndIf
	cQuery += "TIT.E2_FORNECE = SA2.A2_COD AND TIT.E2_LOJA = SA2.A2_LOJA) "
	cQuery += "WHERE " 
	If !lSemFilial 
		cQuery += " TX.E2_FILIAL IN (" +  cFiliais + ") AND "
		cQuery += " SE5.E5_FILIAL  IN (" +  cFiliais + ") AND "
	EndIf	
	cQuery += "SE5.E5_SITUACA <> 'C' AND "
	cQuery += "SE5.E5_TIPODOC IN ('BA','CP','VL') AND "
	cQuery += "SE5.E5_RECPAG = 'P' AND "
	cQuery += "TX.E2_NATUREZ = '" + &cMVIRNAT +"' AND "
	cQuery += "TX.E2_TIPO = ('TX ') AND "
	cQuery += "TX.E2_CODRET <> '' AND "
	cQuery += "TX.E2_DIRF IN ('1','S') AND "
	cQuery += "SE5.D_E_L_E_T_=' ' AND "
	cQuery += "TX.D_E_L_E_T_=' ' AND "
	cQuery += "TIT.D_E_L_E_T_=' ' AND "
	cQuery += "SA2.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY SA2.A2_CGC,TX.E2_CODRET,SE5.E5_DATA "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	
	If .T. /* substituir pela função do TAF onde irá verificar se existe o evento de Abertura*/
		While (cAliasQry)->(!Eof()) .or. lLast
	
			If !Empty(cChave) .And. cChave <> (cAliasQry)->(A2_CGC+ E2_CODRET)
				nOpc := 3
				aChave := {}
				aAdd( aChave, {"C", "CRW_INDAPU" ,"1" , .T. } )
				aAdd( aChave, {"C", "CRW_PERAPU",cMesAno, .T. } )
				aAdd( aChave, {"C", "CRW_IDREND",FGetIdInt("codRendimento", "", cCodRet ), .T. } ) /* TAF irá disponibilizar a funcao de auto inclusao, aguardar*/
				aAdd( aChave, {"C", "CRW_TPINSC",cTipoBenef, .T. } )
				aAdd( aChave, {"C", "CRW_NRINSC",cCGC, .T. } )
				
				//Funcao para validar se a operacao desejada pode ser realizada
				If FTafVldOpe( "CRW", 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, "TAFA285", cCmpsNoUpd )
					If nOpc <> 5
						oModel:LoadValue( "MODEL_CRW", "CRW_FILIAL", cFilEnv ) 
						oModel:LoadValue( "MODEL_CRW", "CRW_INDAPU", "1") //codRendimento
						oModel:LoadValue( "MODEL_CRW", "CRW_PERAPU", cMesAno) //tpInscBeneficiario
						oModel:LoadValue( "MODEL_CRW", "CRW_IDREND", FGetIdInt("codRendimento", "", cCodRet )) //codRendimento /* TAF irá disponibilizar a funcao de auto inclusao, aguardar*/
						oModel:LoadValue( "MODEL_CRW", "CRW_TPINSC", cTipoBenef) //tpInscBeneficiario
						oModel:LoadValue( "MODEL_CRW", "CRW_NRINSC", cCGC) //nrInscBeneficiario
						oModel:LoadValue( "MODEL_CRW", "CRW_NOMEBE", cNomeBenef) //nomeBeneficiario
						oModel:LoadValue( "MODEL_CRW", "CRW_IDPAIS", FGetIdInt("paisResidencia", "",Val(cPaisRes))) //paisResidencia 
						oModel:LoadValue( "MODEL_CRW", "CRW_LOGRAD", cLogra) //descLogradouro
						oModel:LoadValue( "MODEL_CRW", "CRW_NUMERO", cNumLogra) //nrLogradouro
						oModel:LoadValue( "MODEL_CRW", "CRW_COMPLE", cComplem)//complemento
						oModel:LoadValue( "MODEL_CRW", "CRW_BAIRRO", cBairro) //bairro
						oModel:LoadValue( "MODEL_CRW", "CRW_DCODMU", cCidade) //nomeCidade
						oModel:LoadValue( "MODEL_CRW", "CRW_CEP", cCep) //codPostal
						If lNaoResidente
							oModel:LoadValue( "MODEL_CRW", "CRW_TPNIF", cIndNIF) //indNIF
							oModel:LoadValue( "MODEL_CRW", "CRW_NIF", cNIFBenef) //nifBeneficiario
						EndIf
							
						If !lNaoResidente
							If cTipoBenef == "2"
								
								//³INICIO CRX- <pagtoBPF>           ³
								nCRX := 1
								//Deleta as linhas existentes se for alteracao
								If nOpc == 4 .And. !lJaCRXDelet
									lJaCRXDelet := .T.
									For nCRX := 1 to oModel:GetModel( 'MODEL_CRX' ):Length()
										oModel:GetModel( 'MODEL_CRX' ):GoLine(nCRX)
										oModel:GetModel( 'MODEL_CRX' ):DeleteLine()
									Next nCRX
								EndIf
								For ni := 1 to Len(aTitulos)
									//Alimenta o modelo CRX
									If nOpc == 4 .Or. nCRX > 1
										// Informa que a linha está válida para que seja incluída uma nova linha
										oModel:GetModel( "MODEL_CRX" ):LVALID := .T.
								
										// Inclui uma linha a cada volta do laço
										oModel:GetModel( "MODEL_CRX" ):AddLine()
									EndIf
							
									// Grava dados no model
									oModel:LoadValue( "MODEL_CRX", "CRX_DATA"  , STOD(aTitulos[ni][1]) ) //dtPagto
									oModel:LoadValue( "MODEL_CRX", "CRX_EXISUS", cIndSuspEx )//indSuspExigibilidade
									oModel:LoadValue( "MODEL_CRX", "CRX_DECTER", cIndDecTerc ) //indDecTerceiro
									oModel:LoadValue( "MODEL_CRX", "CRX_VLRRTR", aTitulos[ni][2] ) //vlrRendTributavel
									oModel:LoadValue( "MODEL_CRX", "CRX_VLRIRR", aTitulos[ni][3] ) //vlrIRRF
									oModel:LoadValue( "MODEL_CRX", "CRX_CODIGO", Strzero(nCRX,2))
									nCRX++
									If cCodRet $ "0561|0588"
										
										//³INICIO CRZ - <detCompetencia>        ³
										nCRZ := 1
											
										//Deleta as linhas existentes se for alteracao
										If nOpc == 4 .And. !lJaCRZDeleta
											lJaCRZDelet := .T.
											For nCRZ := 1 to oModel:GetModel( 'MODEL_CRZ' ):Length()
												oModel:GetModel( 'MODEL_CRZ' ):GoLine(nCRZ)
												oModel:GetModel( 'MODEL_CRZ' ):DeleteLine()
											Next nCRZ
										EndIf
										
										//Alimenta o modelo CRZ
										If nOpc == 4 .Or. nCRZ > 1
											// Informa que a linha está válida para que seja incluída uma nova linha
											oModel:GetModel( "MODEL_CRZ" ):LVALID := .T.
												
											// Inclui uma linha a cada volta do laço
											oModel:GetModel( "MODEL_CRZ" ):AddLine()
										EndIf
											
										oModel:LoadValue( "MODEL_CRZ", "CRZ_PERREF" , cIndPerRef ) //indPerReferencia
										oModel:LoadValue( "MODEL_CRZ", "CRZ_REFER" , cPerRefPagto ) //perRefPAgto
										oModel:LoadValue( "MODEL_CRZ", "CRZ_RENTRI" , nTotVlrRend ) //vlrRendTributavel
									EndIf			
								Next Ni					
							Else
									
								//³INICIO CU7 - <pagtoBPJ>          ³
								If nCU7 == 0
									nCU7 := 1
								EndIf	
		
								//Deleta as linhas existentes se for alteracao
								If nOpc == 4 .And. !lJaCU7Delet
									lJaCU7Delet := .T.
									For nCU7 := 1 to oModel:GetModel( 'MODEL_CU7' ):Length()
										oModel:GetModel( 'MODEL_CU7' ):GoLine(nCU7)
										oModel:GetModel( 'MODEL_CU7' ):DeleteLine()
									Next nCU7
								EndIf
		
								For ni := 1 to Len(aTitulos)
											
									//Alimenta o modelo CU7
									If nOpc == 4 .Or. nCU7 > 1
										// Informa que a linha está válida para que seja incluída uma nova linha
										oModel:GetModel( "MODEL_CU7" ):LVALID := .T.
													
										// Inclui uma linha a cada volta do laço
										oModel:GetModel( "MODEL_CU7" ):AddLine()
									EndIf
												
									oModel:LoadValue( "MODEL_CU7", "CU7_DTPGTO", STOD(aTitulos[ni][1]))//dtpagto
									oModel:LoadValue( "MODEL_CU7", "CU7_VLRPGT", aTitulos[ni][2] )//vlrRendTributavel
									oModel:LoadValue( "MODEL_CU7", "CU7_VLRIRR", aTitulos[ni][3] ) //vlrIRRF
									nCU7 ++
								Next Ni	
							EndIf
						Else
							//³INICIO CU8 - <pagtoNaoResidente> ³
							nCU8 := 1
							//Deleta as linhas existentes se for alteracao
							If nOpc == 4 .And. !lJaCU8Delet
								lJaCU8Delet := .T.
								For nCU8 := 1 to oModel:GetModel( 'MODEL_CU8' ):Length()
									oModel:GetModel( 'MODEL_CU8' ):GoLine(nCU8)
									oModel:GetModel( 'MODEL_CU8' ):DeleteLine()
								Next nCU8
							EndIf
							For ni := 1 to Len(aTitulos)
								//Alimenta o modelo CU8
								If nOpc == 4 .Or. nCU8 > 1
									// Informa que a linha está válida para que seja incluída uma nova linha
									oModel:GetModel( "MODEL_CU8" ):LVALID := .T.
								
									// Inclui uma linha a cada volta do laço
									oModel:GetModel( "MODEL_CU8" ):AddLine()
								EndIf
								
								oModel:LoadValue( "MODEL_CU8", "CU8_DTPGTO", STOD(aTitulos[ni][1]) ) //dtPagto
								oModel:LoadValue( "MODEL_CU8", "CU8_IDTPRE", FGetIdInt( "tpRendimento","",cTpRend)) //tpRendimento /* TAF irá disponibilizar a funcao de auto inclusao, aguardar*/
								oModel:LoadValue( "MODEL_CU8", "CU8_IDFTRI", FGetIdInt( "formaTributacao","",cFormaTrib)) //formaTributacao /* TAF irá disponibilizar a funcao de auto inclusao, aguardar*/
								oModel:LoadValue( "MODEL_CU8", "CU8_VLRPGT", aTitulos[ni][2] ) //vlrPago
								oModel:LoadValue( "MODEL_CU8", "CU8_VLRIRR", aTitulos[ni][3] ) //vlrIRRF
								nCU8 ++
							Next ni	
						EndIf
					EndIf
					FWFormCommit( oModel )
					lRet := .T.
					
					oModel:DeActivate()
				Else
					MsgStop("Não foi possível realizar a geração do Evento 1300! Erro:"+OemToAnsi(aIncons[1]) ,"Erro")	
				EndIf
						
			
				//Mudou o beneficiario ou o codigo de retencao
				cChave := (cAliasQry)->(A2_CGC+ E2_CODRET)
				cCodRet := ""
				cTipoBenef := ""
				cCGC := ""
				//dados nao residentes
				cNomeBenef := ""
				cPaisRes := ""
				cLogra := ""
				cNumLogra := ""
				cComplem := ""
				cBairro := ""
				cCidade := ""
				cCep := ""
				cIndNIF := ""
				cNIFBenef := ""
				cTpRend := ""
				cFormaTrib := ""
				lNaoResidente := .T.
				
				//dados pagto
				dDtPagto := CTOD("  /  /    ")
				nVlrRendimento := 0
				nVlrIRRF := 0
				
				//dados pagto PF
				cIndSuspEx := ""
				cIndDecTerc := ""
				cIndPerRef := ""
				cPerRefPagto := ""
				nTotVlrRend := 0
						
				lJaGravouCabec := .F.
				lJaCRXDelet := .F.
				lJaCU7Delet := .F. 
				lJaCU8Delet := .F.
				lJaCRZDelet := .F.
				aTitulos := {}
				
				nCU7 := 0
						
				If lLast
					Exit
				EndIf	
								
			EndIf
					
					
			cChave := 	(cAliasQry)->(A2_CGC+ E2_CODRET)
			cTipoBenef := If((cAliasQry)->A2_TIPO == "J","1","2") // 1-PJ 2-PF
			cCGC  := (cAliasQry)->A2_CGC //CGC
			cCodRet  := (cAliasQry)->E2_CODRET // Cod Rendimento
							
			//verifica se beneficiario é não residente
			If !Empty((cAliasQry)->A2_PAISEX)
				lNaoResidente := .T.
				cNomeBenef := (cAliasQry)->A2_NOME
				cPaisRes  := (cAliasQry)->A2_PAISEX
				cLogra  := (cAliasQry)->A2_LOGEX
				cNumLogra  := (cAliasQry)->A2_NUMEX
				cComplem  := (cAliasQry)->A2_COMPLR
				cBairro  := (cAliasQry)->A2_BAIEX
				cCidade  := (cAliasQry)->A2_CIDEX
				cCep  := (cAliasQry)->A2_POSEX
				If !Empty((cAliasQry)->A2_NIFEX)
					cIndNIF := "1"
				Else	
					cIndNIF := "2"
				EndIf
				cNIFBenef := Alltrim((cAliasQry)->A2_NIFEX)
			Else
				lNaoResidente := .F.	
				cNomeBenef  := (cAliasQry)->A2_NOME
				cPaisRes  := (cAliasQry)->A2_PAIS
				cLogra  := (cAliasQry)->A2_END
				cNumLogra  := (cAliasQry)->A2_NR_END
				cComplem  := (cAliasQry)->A2_COMPLEM
				cBairro  := (cAliasQry)->A2_BAIRRO
				cCidade  := (cAliasQry)->A2_MUN
				cCep  := (cAliasQry)->A2_CEP
			EndIf
						
			If !lNaoResidente
				//pagtoBPF - pagamento a pessoa fisica	
				If cTipoBenef == "2"
					dDtPagto := (cAliasQry)->DATAPG
					/*Verificar se validacao abaixo será feita, pois não é possivel saber se trata de 13 salario*/
					If cCodRet $ "0561|0588|3208|3223|3533|3540|3556|3579|3277|5204|5936|9385|1895|5928"
						cIndSuspEx := "S"
					Else	
						cIndSuspEx := "N"
					EndIf
					If cCodRet $ "0561|0588|3533|3540|5565|5936|1895"
						cIndDecTerc := "S"
					Else
						cIndDecTerc := "N"
					EndIf
					If (cAliasQry)->A2_CALCIRF	== "2" //IR na baixa
						//buscar valor da baixa parcial
						
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Posiciono na baixa que gerou o TX.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
						SE5->(DbSetOrder(7))
						SE5->(DbSeek(xFilial("SE5",(cAliasQry)->E2_FILORIG)+(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+Iif(lSeqBX,(cAliasQry)->E2_SEQBX, "")))

						While !SE5->(Eof()) .AND. SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == ;
							(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
							
						    //Posiciono no movimento de baixa do titulo pai, caso exista por exemplo um DC (desconto) com a mesma chave do titulo pai
							If AllTrim(SE5->E5_TIPODOC) $ "BA/PA/VL"
						    	Exit
							Endif
							SE5->(dbSkip())
						EndDo
						nVlrRendimento := SE5->E5_BASEIRF
					Else	
						nVlrRendimento := (cAliasQry)->E2_BASEIRF
					EndIf
					nVlrIRRF := (cAliasQry)->VALORPG	
					If cCodRet $ "0561|0588"
						//detCompetencia
						cIndPerRef := IIf(cIndDecTerc == "S","2","1")
						cPerRefPagto := IIf(cIndPerRef=="1",cMesAno,Substr(cMesAno,3,4) )
						nTotVlrRend += nVlrRendimento
					EndIf	
				Else //pagtoBPJ - pagamento a pessoa Juridica
					dDtPagto := (cAliasQry)->DATAPG
					If (cAliasQry)->A2_CALCIRF	== "2" //IR na baixa
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Posiciono na baixa que gerou o TX.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
						SE5->(DbSetOrder(7))
						SE5->(DbSeek(xFilial("SE5",(cAliasQry)->E2_FILORIG)+(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+(cAliasQry)->E2_SEQBX))

						While !SE5->(Eof()) .AND. SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == ;
							(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
							
						    //Posiciono no movimento de baixa do titulo pai, caso exista por exemplo um DC (desconto) com a mesma chave do titulo pai
							If AllTrim(SE5->E5_TIPODOC) $ "BA/PA/VL"
						    	Exit
							Endif
							SE5->(dbSkip())
						EndDo
						nVlrRendimento := SE5->E5_BASEIRF	
																	
					Else	
						nVlrRendimento := (cAliasQry)->E2_BASEIRF
					EndIf
					nVlrIRRF := (cAliasQry)->VALORPG
				EndIf
							
			Else // pagtoNaoResidente
				dDtPagto := (cAliasQry)->DATAPG
				If (cAliasQry)->A2_CALCIRF	== "2" //IR na baixa
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Posiciono na baixa que gerou o TX.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
					SE5->(DbSetOrder(7))
					SE5->(DbSeek(xFilial("SE5",(cAliasQry)->E2_FILORIG)+(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+(cAliasQry)->E2_SEQBX))

					While !SE5->(Eof()) .AND. SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == ;
						(cAliasQry)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
							
					    //Posiciono no movimento de baixa do titulo pai, caso exista por exemplo um DC (desconto) com a mesma chave do titulo pai
						If AllTrim(SE5->E5_TIPODOC) $ "BA/PA/VL"
					    	Exit
						Endif
						SE5->(dbSkip())
					EndDo
					
					nVlrRendimento := SE5->E5_BASEIRF
				Else	
					nVlrRendimento := (cAliasQry)->E2_BASEIRF
				EndIf
				nVlrIRRF := (cAliasQry)->VALORPG
				cTpRend :=	(cAliasQry)->A2_TPREX
				cFormaTrib := 	(cAliasQry)->A2_TRBEX
			EndIf
			//acumula retenção pela data de pagamento
			If (nPos := Ascan(aTitulos,  {|x| x[1]= dDtPagto } )) == 0
				aAdd(aTitulos,{dDtPagto, nVlrRendimento, nVlrIRRF})
			Else
				aTitulos[nPos][2] += nVlrRendimento
				aTitulos[nPos][3] += nVlrIRRF
			EndIf	
		
			(cAliasQry)->(DBSkip())
			//garante a gravação do ultimo registro				
			If (cAliasQry)->(Eof()) 
				lLast := .T.
			EndIf
	
		EndDo
	Else
		MsgStop("Não foi possível realizar a geração do Evento 1300!Não existe evento de Abertura (S-1100) para a filial: "+cFilEnv,"Erro")
	EndIf	
	(cAliasQry)->(DbCloseArea())
	//Se SE2 totalmente compartilhada, somente executa 1x
	If lSemFilial
		Exit
	EndIf	
Next nK	

aTitulos := Asize(aTitulos,0)
/*Verificar com RH qual deverá ser o retorno*/
Return
