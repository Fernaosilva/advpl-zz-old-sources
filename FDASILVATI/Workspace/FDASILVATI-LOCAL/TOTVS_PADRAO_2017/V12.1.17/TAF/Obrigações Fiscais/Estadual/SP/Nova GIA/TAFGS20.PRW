#Include "Protheus.ch"


//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGS20

Rotina de geração do registro CR=20 da GIA-SP - OCORRENCIA

@Param cCNAE		->	CNAE da Filial que de geração
		cCNPJ   	->	Cnpj da Filial que de geração
		cInscEst  	->	Inscrição Estadual da Filial que de geração
		aWizard	->	Array com as informacoes da Wizard
		cFilSel	->	Filiais selecionadas para o processamento
		cJobAux	->	Responsável pelo controle de término do Bloco - Multi Thread

@Author Paulo V.B. Santana
@Since 27/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Function TAFGS20( aWizard, cFilSel, cJobAux, cInscEst, cCNPJ, cCNAE )
Local oError		:=	ErrorBlock( { |Obj| Alert( "Mensagem de Erro: " + Chr( 10 )+ Obj:Description ) } )

Local cREG 		:= "CR20" + cInscEst
Local cStrTxt 	:= ""
Local cStrTxt20 	:= ""
Local cStrTxt25 	:= ""
Local cStrTxt26 	:= ""
Local cStrTxt27 	:= ""
Local cStrTxt28	:= ""

Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
Local nHandle    := MsFCreate( cTxtSys )
Local cAnoMesRef 	:= Alltrim( aWizard[1][11]) + Alltrim(aWizard[1][9] )
Local cRegTrib	:= Alltrim( Left(aWizard[1][10],2) )

Local cIeSubs    	:= ""
Local cAnoMesIni 	:= Alltrim(aWizard[1][13]) + Alltrim(aWizard[1][12])
Local cMesAnoRef 	:= Alltrim(aWizard[1][9]) + Alltrim(aWizard[1][11])
Local cCodSubi   	:= ""
Local cOperac    	:= ""
Local cCodAut    	:= ""

Local nValor	   	:= 0
Local nValor20   	:= 0
Local nValor25   	:= 0
Local nValor26   	:= 0
Local nValor27   	:= 0
Local nValor28   	:= 0

Local nQtd20     	:= 0 
Local nQtd25     	:= 0
Local nQtd26     	:= 0
Local nQtd27     	:= 0
Local nQtd28     	:= 0

Local cAliasQry  	:= GetNextAlias()
Local cAliasQry25	:= GetNextAlias()
Local cAliasQry26	:= GetNextAlias()
Local cAliasQry27	:= GetNextAlias()
Local cAliasQry28	:= GetNextAlias()

Local cFlegal 	:= "" 
Local cOcorren   	:= ""
Local lFound     	:= .T.
Local cFundLegal 	:= ""
Local cDescri    	:= ""

Local aCR20		:= {}
Local aCR25		:= {}
Local aCR26		:= {}
Local aCR27		:= {}
Local aCR28		:= {}

Local cCodSubIE	:= ""
Local nPosCR25	:= 0
Local cCfop		:= ""

Local i := 0
//Tratamento para exibição de mensagem para o usuário final, caso ocorra erro durante o processamento
Begin Sequence

QryCR20(cAnoMesRef,cFilSel,cAliasQry)
(cAliasQry)->(dbGotop())

While ( cAliasQry )->( !Eof() )

	//nQtd20     := 0
	nQtd25     := 0
	nQtd26     := 0
	nQtd27     := 0
	nQtd28     := 0
	
	cStrTxt 	:= ""
	cStrTxt20 	:= ""
	cStrTxt25 	:= ""
	cStrTxt26 	:= ""
	cStrTxt27 	:= ""
	cStrTxt28	:= ""

	nValor20   := 0
	nValor25   := 0
	nValor26   := 0
	nValor27   := 0
	nValor28   := 0
	
	
	//PrópriaOuST=0 e RegTrib=04 não podem ocorrer em conjunto ou operação '0' para seguintes cfops
	While (( cAliasQry )->( !Eof() ) .And. ( cAliasQry )->OPERAC == '0' ;
	    .And. cRegTrib == '04') .OR.  (( cAliasQry )->OPERAC == '0' ;
		.AND.( cAliasQry )->CODSUBITEM $ ("00201|00203|00204|00702|00703|00205|00701|00715"))
		( cAliasQry )->( dbSkip() )
	End
		
	If ( cAliasQry )->REGISTRO =='CR20'
		nQtd20++
		cCodSubi:= ( cAliasQry )->CODSUBITEM
		cOperac := ( cAliasQry )->OPERAC
		cFundLegal := ( cAliasQry )->FLEGAL
		cDescri    := ( cAliasQry )->DESCRI
		
		IF cCodSubi == ( cAliasQry )->CODSUBITEM .And. cOperac == ( cAliasQry )->OPERAC .AND. ( cAliasQry )->REGISTRO == 'CR20'
			nValor20	+= ( cAliasQry )->VALOR
			//( cAliasQry )->( dbSkip() )
		Endif
		cFlegal := Iif( right(cCodSubi,2)=='99', PADL(cFundLegal,100),Space(100) ) 
		cOcorren:= Iif( right(cCodSubi,2)=='99', PADL(cDescri   ,300),Space(300) )
		
		cStrTxt20	:= "20"
		cStrTxt20	+= cCodSubi
		cStrTxt20	+= xConvGIA(nValor20,15)
		cStrTxt20	+= cOperac
		cStrTxt20	+= cFlegal
		cStrTxt20	+= cOcorren  				
	Endif
	
	If cCodSubi  $ ('00730')
	  cCfop := '1602' 
	ElseIf cCodSubi  $ ('00210')
	  cCfop := '1603' 
	ElseIf cCodSubi  $ ('00219')
	  cCfop := '1605' 
	ElseIf cCodSubi  $ ('00704|00705|00706|00707')
	  cCfop := "'1601','5601'" 
	ElseIf cCodSubi  $ ('00218')
	  cCfop := '5602'  
	ElseIf cCodSubi  $ ('00729')
	  cCfop := '5605'
	ElseIf cCodSubi  $ ('00210')
	  cCfop := "'5603','6603'"
	Endif
	
	If !Empty(cCfop)
		QryCR25(cAnoMesRef,cFilSel,cAliasQry25,cCfop)
		(cAliasQry25)->(dbGotop())
		
		if ( cAliasQry25 )->REGISTRO == 'CR25'
			
			While ( cAliasQry25 )->( !Eof() ) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
				//³IES remetentes CR=25                                                                                           ?
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
				
				nValor25 	:= ( cAliasQry25 )->VALOR
				cIE			:= ( cAliasQry25 )->IE
				
				If Len( aCR25 ) == 0
					If cCodSubi  $ ('00730') .And. (cAliasQry25)->CFOP = '1602' 		
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++			
					ElseIf cCodSubi  $ ('00210') .And. (cAliasQry25)->CFOP = '1603'
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					ElseIf cCodSubi  $ ('00219') .And. (cAliasQry25)->CFOP = '1605'
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					ElseIf cCodSubi  $ ('00704|00705|00706|00707') .And. (cAliasQry25)->CFOP $ ("1601|5601")
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					ElseIf cCodSubi  $ ('00218') .And. (cAliasQry25)->CFOP = '5602'
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++	
					ElseIf cCodSubi  $ ('00729') .And. (cAliasQry25)->CFOP = '5605'
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					ElseIf cCodSubi  $ ('00210') .And. (cAliasQry25)->CFOP $ ("5603|6603")
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					Endif	
				Else
					If (nPosCR25 := aScan( aCR25, { |x| x[ 2 ] == Alltrim(( cAliasQry25 )->IE) } )) > 0 .And. (nPosCR25 := aScan( aCR25, { |x| x[ 3 ] == Alltrim(( cAliasQry25 )->CFOP) } )) > 0
					  	nValor25 += ( cAliasQry25 )->VALOR 
						aCR25[nPosCR25][3]	:= xConvGIA(nValor25,15)
					Else
						aAdd(aCR25,{"25",Substr(cIE,1,12),xConvGIA(nValor25,15),( cAliasQry25 )->CFOP,cCodSubi,.F. } )
						nQtd25++
					Endif
				Endif
							
				( cAliasQry25 )->( dbSkip() )
			Enddo
			
			cIE := ""
				
		Endif
			
		( cAliasQry25 )->( DbCloseArea() )
			
		If ( cAliasQry )->REGISTRO =='CR26'
			cIeSubs:= ( cAliasQry )->IE
			cNF    := Alltrim(( cAliasQry )->NUMDOC)
					
			While 	( cAliasQry )->( !Eof() ) .And. cIeSubs == ( cAliasQry )->IE .And. cNF == Alltrim(( cAliasQry )->NUMDOC) .AND. ( cAliasQry )->REGISTRO == 'CR26'
				nValor26 += ( cAliasQry )->VALOR
				( cAliasQry )->( dbSkip())
				nQtd26++
			End
			If cCodSubi == '00211'
				cNF    := '000000000'
			Endif			
			cStrTxt26:= "26"
			cStrTxt26+= Substr(cIeSubs,1,12)									    		// IE
			cStrTxt26+= iif(Alltrim(cCodSubi) == '00211','000000000',right(cNF,9))	// NF
			cStrTxt26+= cAnoMesIni									    					// DataInicio
			cStrTxt26+= right(Alltrim(cMesAnoRef),4) + Left(Alltrim(cMesAnoRef),2)	// DataFim
			cStrTxt26+= xConvGIA(nValor26,15)  				 				  			// Valor
			//cStrTxt26+= CRLF
		Endif
		If ( cAliasQry )->REGISTRO =='CR27'
			cIeSubs:= ( cAliasQry )->IE 
			cNF    := ( cAliasQry )->NUMDOC 
				
			While 	( cAliasQry )->( !Eof() ) .And. cIeSubs == ( cAliasQry )->IE .And. cNF == ( cAliasQry )->NUMDOC .And. ( cAliasQry )->REGISTRO == 'CR27'
				nValor27 += ( cAliasQry )->VALOR		
				( cAliasQry )->( dbSkip())
				nQtd27++
			End
			cStrTxt27:= "27"
			cStrTxt27+= Substr(cIeSubs,1,12)   								    			// IE
			cStrTxt27+= SubSTR(cNF,1,9)											    			// NF
			cStrTxt27+=  xConvGIA(nValor27,15)						    					   	// Valor
			//cStrTxt27+= CRLF
		
		Endif
		If ( cAliasQry )->REGISTRO =='CR28'
			cCodAut:= ( cAliasQry )->CODAUTORIZA
			While ( cAliasQry )->( !Eof() ) .And. cCodAut == ( cAliasQry )->CODAUTORIZA .AND. ( cAliasQry )->REGISTRO == 'CR28'
				nValor28 += ( cAliasQry )->VALOR		
				( cAliasQry )->( dbSkip())
				nQtd28++		
			End
			cStrTxt28:= "28"
			cStrTxt28+= subSTR(cCodAut,1,12)														// CodAutorizacao
			cStrTxt28+= xConvGIA(nValor28,15)						    	     				   	// Valor
			//cStrTxt28+= CRLF
		
		Endif	
	Endif
	
	If cStrTxt20<>""
		cStrTxt	:= cStrTxt20 + Strzero(nQtd25,4) + Strzero(nQtd26,4) + Strzero(nQtd27,4) + Strzero(nQtd28,4) + CRLF  
	Endif
	
	If nQtd25 > 0
		For i:= 1 to len(aCR25)
			If (nPosCR25 	:= aScan( aCR25, { |x| x[ 5 ] == cCodSubi .And. !(x[6])} )) > 0  	
				cStrTxt25	:= "25"
				cStrTxt25	+= aCR25[nPosCR25][2]
				cStrTxt25	+= aCR25[nPosCR25][3]					
				cStrTxt	+= cStrTxt25 + CRLF			
				aCR25[nPosCR25][6]	:= .T.
			Endif
		Next		
	Endif
	
	IF nQtd26 > 0
		cStrTxt+= cStrTxt26 + CRLF
	Endif
	IF nQtd27 > 0
		cStrTxt+= cStrTxt27 + CRLF
	Endif
	IF nQtd28 > 0
		cStrTxt+= cStrTxt28 + CRLF
	Endif
	
	WrtStrTxt( nHandle, cStrTxt )
	( cAliasQry )->( dbSkip() )
End

cStrTxt:= "QTD" + STRZERO(nQtd20,4)
WrtStrTxt( nHandle, cStrTxt )

GerTxtGIA( nHandle, cTXTSys, cReg)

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

EndIf

Return()


//---------------------------------------------------------------------
/*/{Protheus.doc} QryCR20

Efetua query que busca os registros referentes ao registro CR=20 - 
Ocorrencias e os registros filhos

@Param canoMEsRef-> Ano e mes referencia 
		cFilSel -> Filial selecionada

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function QryCR20(cAnoMesRef,cFilSel,cAliasQry)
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
Local cSelect5  := ""
Local cWhere5   := ""
Local cFrom5    := ""
Local cSelect6  := ""
Local cWhere6   := ""
Local cFrom6    := ""
Local cSelect7  := ""
Local cWhere7   := ""
Local cFrom7    := ""
Local cSelect8  := ""
Local cWhere8   := ""
Local cFrom8    := ""
Local cOrdeBy   := ""
Local cDtiniRef := Dtos(Firstday(stod(cAnoMesRef+'01'),1))
Local cDtFimRef := BuscaDiaUtil(Dtos(Firstday(stod(cAnoMesRef+'01'),1))) 
//Local cDtiniRef := Dtos(Firstday(stod(cAnoMesRef+'01'),1))
//Local cDtFimRef := Dtos(Lastday(stod(cAnoMesRef+'01'),0))

//--------------------------------------------------------------------------
//REGISTRO CR=20												                  ||
//--------------------------------------------------------------------------
cSelect:= " 'CR20' REGISTRO, C3K.C3K_VLRAJU VALOR, CHY.CHY_CODIGO CODSUBITEM,CHY.CHY_DESCRI DESCRI,CHY.CHY_FLEGAL FLEGAL,' ' IE,CHY.CHY_OPERAC OPERAC, ' ' NUMDOC,"
cSelect+= " ' ' UFPART, ' ' CODAUTORIZA "   

cFrom  := RetSqlName("C3K") + " C3K "
cFrom  += " INNER JOIN " + RetSqlName("C3J") + " C3J ON C3J.C3J_FILIAL = C3K.C3K_FILIAL AND C3J.C3J_ID = C3K.C3K_ID AND C3J.C3J_DTINI >= '" + cDtiniRef + "' AND C3J.C3J_DTFIN <= '" + cDtFimRef + "' AND C3J.D_E_L_E_T_ = '' "
cFrom  += " INNER JOIN " + RetSqlName("CHY") + " CHY ON CHY.CHY_FILIAL = '" + xFilial("CHY") + "' AND CHY.CHY_ID = C3K.C3K_IDSUBI AND CHY.D_E_L_E_T_ = '' "  
 
cWhere += " C3K.C3K_FILIAL = '" + xFilial("C3K") + "' AND C3K.D_E_L_E_T_ = '' "
 
cSelect2 := " 'CR20' REGISTRO,C2T.C2T_VLRAJU VALOR,CHY.CHY_CODIGO CODSUBITEM,CHY.CHY_DESCRI DESCRI,CHY.CHY_FLEGAL FLEGAL,' ' IE,CHY.CHY_OPERAC OPERAC,' ' NUMDOC,' ' UFPART,' ' CODAUTORIZA " 

cFrom2   := RetSqlName("C2T") + " C2T "
cFrom2   += " INNER JOIN " + RetSqlName("C2S") + " C2S ON C2S.C2S_FILIAL= '" + xFilial("C2S") + "' AND C2S.C2S_ID = C2T.C2T_ID AND C2S.C2S_DTINI >='" + cDtIniRef + "' AND C2S.C2S_DTFIN <= '" + cDtFimRef + "' AND C2S.D_E_L_E_T_ = '' "
cFrom2   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON C2T.C2T_IDSUBI = CHY.CHY_ID AND CHY.D_E_L_E_T_ = '' "   

cWhere2  += " C2T.C2T_FILIAL = '" + xFilial("C2T") + "' AND C2T.D_E_L_E_T_ = '' "

cSelect3 := " 'CR20' REGISTRO, C2D.C2D_VLICM VALOR, CHY.CHY_CODIGO CODSUBITEM,CHY.CHY_DESCRI DESCRI, CHY.CHY_FLEGAL FLEGAL, C1H.C1H_IE IE, CHY.CHY_OPERAC OPERAC,' ' NUMDOC,' ' UFPART, ' ' CODAUTORIZA " 

cFrom3   := RetSqlName("C20") + " C20 "  
cFrom3   += " INNER JOIN " + RetSqlName("C2D") + " C2D ON C20.C20_FILIAL = C2D.C2D_FILIAL AND C20.C20_CHVNF = C2D.C2D_CHVNF AND C2D.D_E_L_E_T_ ='' " 
cFrom3   += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID = C20.C20_CODPAR AND C1H.D_E_L_E_T_ ='' "  
cFrom3   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON CHY.CHY_FILIAL = '" + xFilial("CHY") + "' AND C2D.C2D_IDSUBI = CHY.CHY_ID AND CHY.D_E_L_E_T_ ='' "  

cWhere3  := " C20.C20_FILIAL= '" + xFilial("C20") + "' AND C20.C20_DTDOC >= '" + cDtIniRef + "' AND C20.C20_DTDOC <= '" + cDtFimRef + "' AND C20.D_E_L_E_T_ = '' "  

//--------------------------------------------------------------------------
//REGISTRO CR=26												           ||
//--------------------------------------------------------------------------
cSelect5 := " 'CR26' REGISTRO, C2D.C2D_VLICM VALOR, CHY.CHY_CODIGO CODSUBITEM, ' ' DESCRI, ' ' FLEGAL, C1F.C1F_IEST IE, CHY.CHY_OPERAC OPERAC, C20.C20_NUMDOC NUMDOC, C1H.C1H_UF UFPART, ' ' CODAUTORIZA "

cFrom5   := RetSqlName("C2D") + " C2D "  
cFrom5   += " INNER JOIN " + RetSqlname("C20") + " C20 ON C2D.C2D_FILIAL = C20.C20_FILIAL AND C2D.C2D_CHVNF = C20.C20_CHVNF AND C20.D_E_L_E_T_ ='' "  
cFrom5   += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C20.C20_CODPAR = C1H.C1H_ID AND C1H.D_E_L_E_T_ ='' "
cFrom5   += " INNER JOIN " + RetSqlName("C1E") + " C1E ON C1E.C1E_FILTAF = '" + xFilial("C1E") + "' AND C1E.D_E_L_E_T_ = '' " 
cFrom5   += " INNER JOIN " + RetSqlName("C1F") + " C1F ON C1E.C1E_FILIAL = C1F.C1F_FILIAL AND C1E.C1E_ID = C1F.C1F_ID AND C1F.C1F_ATIVO = '1' AND C1F.C1F_UFST = C1H.C1H_UF AND C1F.D_E_L_E_T_ =''" 
cFrom5   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON CHY.CHY_FILIAL = '" + xFilial("CHY") + "' AND C2D.C2D_IDSUBI = CHY.CHY_ID AND CHY.CHY_CODIGO IN ('00210','00211') AND CHY.CHY_OPERAC ='0' AND CHY.D_E_L_E_T_ ='' " 

cWhere5  := " C2D.C2D_FILIAL= '" + xFilial("C2D") + "' AND C2D.D_E_L_E_T_ ='' "

//--------------------------------------------------------------------------
//REGISTRO CR=27												           ||
//--------------------------------------------------------------------------
cSelect6 := " 'CR27' REGISTRO, C2D.C2D_VLICM VALOR, CHY.CHY_CODIGO CODSUBITEM, ' ' DESCRI, ' ' FLEGAL, C1H.C1H_IE IE, CHY.CHY_OPERAC OPERAC, C20.C20_NUMDOC NUMDOC, C1H.C1H_UF UFPART, ' ' CODAUTORIZA " 

cFrom6   := RetSqlName("C2D") + " C2D " 
cFrom6   += " INNER JOIN " + RetSqlName("C20") + " C20 ON C2D.C2D_FILIAL = C20.C20_FILIAL AND C2D.C2D_CHVNF = C20.C20_CHVNF AND C20.D_E_L_E_T_ ='' "
cFrom6   += " INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID = C20.C20_CODPAR AND C1H.D_E_L_E_T_ ='' "  
cFrom6   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON CHY.CHY_FILIAL = '" + xFilial("CHY") + "' AND C2D.C2D_IDSUBI = CHY.CHY_ID AND CHY.CHY_CODIGO IN ('00701','00702') AND CHY.CHY_OPERAC ='1' AND CHY.D_E_L_E_T_ ='' "  

cWhere6  := " C2D.C2D_FILIAL= '" + xFilial("C2D") + "' AND C2D.D_E_L_E_T_ ='' "

//--------------------------------------------------------------------------
//REGISTRO CR=28												           ||
//--------------------------------------------------------------------------
cSelect7 := " 'CR28' REGISTRO , T00.T00_VALOR VALOR, CHY.CHY_CODIGO CODSUBITEM, ' ' DESCRI, ' ' FLEGAL, ' ' IE, CHY.CHY_OPERAC OPERAC, ' ' NUMDOC,' ' UFPART, T00.T00_CODIGO CODAUTORIZA "   

cFrom7   := RetSqlName("T00") + " T00 "  
cFrom7   += " LEFT JOIN " + RetSqlName("C2D") + " C2D ON C2D.C2D_CHVNF = T00.T00_CHVNF AND C2D.C2D_ID = T00.T00_ID "
cFrom7   += " AND C2D.C2D_IDSUBI = T00.T00_IDSUBI AND C2D.C2D_FILIAL = T00.T00_FILIAL "
cFrom7   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON C2D.C2D_IDSUBI = CHY.CHY_ID "   

cWhere7  := " CHY.CHY_CODIGO IN ('00220','00221','00740','00741','00223','00744','00745') AND CHY.CHY_OPERAC ='0' AND  C2D.C2D_FILIAL='"+ cFilSel + "' "
cWhere7  += " AND T00.D_E_L_E_T_ ='' AND C2D.D_E_L_E_T_ ='' AND CHY.D_E_L_E_T_ ='' "   

cSelect8 := " 'CR28' REGISTRO, T02.T02_VALOR VALOR, CHY.CHY_CODIGO CODSUBITEM, ' ' DESCRI, ' ' FLEGAL, ' ' IE, CHY.CHY_OPERAC OPERAC, ' ' NUMDOC, ' ' UFPART, T02.T02_CODIGO CODAUTORIZA "  

cFrom8   := RetSqlName("T02") + " T02 "  
cFrom8   += " LEFT JOIN " + RetSqlName("C2T") + " C2T ON C2T.C2T_ID = T02.T02_ID AND C2T.C2T_IDSUBI = T02.T02_IDSUBI AND "
cFrom8   += " C2T.C2T_CODAJU = T02.T02_CODAJU AND C2T.C2T_FILIAL = T02.T02_FILIAL "  
cFrom8   += " INNER JOIN " + RetSqlName("CHY") + " CHY ON C2T.C2T_IDSUBI = CHY.CHY_ID "  

cWhere8  := " CHY.CHY_CODIGO IN ('00220','00221','00740','00741','00223','00744','00745') AND CHY.CHY_OPERAC ='0' AND  C2T.C2T_FILIAL='"+ cFilSel + "' "  
cWhere8  += " AND T02.D_E_L_E_T_ ='' AND CHY.D_E_L_E_T_ ='' AND C2T.D_E_L_E_T_ ='' " 

cOrderBy := " CODSUBITEM, OPERAC, REGISTRO, IE "

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"

cSelect2 := "%" + cSelect2 + "%"
cFrom2   := "%" + cFrom2   + "%"
cWhere2  := "%" + cWhere2  + "%"

cSelect3 := "%" + cSelect3 + "%"
cFrom3   := "%" + cFrom3   + "%"
cWhere3  := "%" + cWhere3  + "%"

cSelect5 := "%" + cSelect5 + "%"
cFrom5   := "%" + cFrom5   + "%"
cWhere5  := "%" + cWhere5  + "%"

cSelect6 := "%" + cSelect6 + "%"
cFrom6   := "%" + cFrom6   + "%"
cWhere6  := "%" + cWhere6  + "%"

cSelect7 := "%" + cSelect7 + "%"
cFrom7   := "%" + cFrom7   + "%"
cWhere7  := "%" + cWhere7  + "%"

cSelect8 := "%" + cSelect8 + "%"
cFrom8   := "%" + cFrom8   + "%"
cWhere8  := "%" + cWhere8  + "%"

cOrderBy := "%" + cOrderBy + "%"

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

	UNION
		
	SELECT
		%Exp:cSelect5%
	FROM
		%Exp:cFrom5%
	WHERE
		%EXP:cWhere5%
	
	UNION
	
	SELECT
		%Exp:cSelect6%
	FROM
		%Exp:cFrom6%
	WHERE
		%EXP:cWhere6%
	
	UNION
		
	SELECT
		%Exp:cSelect7%
	FROM
		%Exp:cFrom7%
	WHERE
		%EXP:cWhere7%
		
	UNION
		
	SELECT
		%Exp:cSelect8%
	FROM
		%Exp:cFrom8%
	WHERE
		%EXP:cWhere8%		
	ORDER BY
	
		%Exp:cOrderBy%
		
EndSql

Return


Static Function QryCR25(cAnoMesRef,cFilSel,cAliasQry25,cCfop)

Local cSelect   := ""
Local cWhere    := ""
Local cFrom     := ""
Local cDtiniRef := Dtos(Firstday(stod(cAnoMesRef+'01'),1)) 
Local cDtFimRef := BuscaDiaUtil(Dtos(Firstday(stod(cAnoMesRef+'01'),1))) 


cSelect:= "'CR25' REGISTRO, C1H.C1H_IE IE, C30.C30_TOTAL VALOR, C0Y.C0Y_CODIGO CFOP "

cFrom  := RetSqlName("C30") + " C30 "
cFrom  += "INNER JOIN " + RetSqlName("C20") + " C20 ON C20.C20_FILIAL = '" + xFilial("C30") + "' AND C20.C20_CHVNF  = C30.C30_CHVNF AND C20.C20_CODSIT NOT IN ('000003','000006') AND C20.D_E_L_E_T_ <> '*' "
cFrom  += "INNER JOIN " + RetSqlName("C1H") + " C1H ON C20.C20_FILIAL = '" + xFilial("C30") + "' AND C20.C20_CODPAR = C1H.C1H_ID    AND C1H.C1H_IE <> ''                          AND C1H.D_E_L_E_T_ <> '*' "
cFrom  += "INNER JOIN " + RetSqlName("C0Y") + " C0Y ON C0Y.C0Y_FILIAL = ''                       AND C0Y.C0Y_ID     = C30.C30_CFOP  AND C0Y.C0Y_CODIGO IN ('"+cCfop+"') AND C0Y.D_E_L_E_T_ <> '*' "
 
cWhere += " C20.C20_DTES >= '" + cDtiniRef + "' AND C20.C20_DTES <= '" + cDtFimRef + "'"

cGroupBy:= "C1H.C1H_IE , C30.C30_TOTAL, C0Y.C0Y_CODIGO "

cOrderBy:= "C0Y.C0Y_CODIGO DESC "

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"
cGroupBy := "%" + cGroupBy + "%"
cOrderBy := "%" + cOrderBy + "%"

BeginSql Alias cAliasQry25
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%EXP:cWhere%
	GROUP BY 		
		%EXP:cGroupBy%
	ORDER BY
		%Exp:cOrderBy%
		
EndSql

Return

Static Function BuscaDiaUtil(cDtFimRef)
Local cDtGia
Local cDia := '09'
Local cMes := SUBSTRING(cDtFimRef,5,2)
Local cAno := SUBSTRING(cDtFimRef,1,4)

If cMes = '12'
   cMes := '01
   cAno := strzero(Val(cAno)+1,4)
Else
   cMes := strzero(Val(cMes)+1,2)
Endif

cDtGia := cAno+cMes+cDia
   
Return(cDtGia)
