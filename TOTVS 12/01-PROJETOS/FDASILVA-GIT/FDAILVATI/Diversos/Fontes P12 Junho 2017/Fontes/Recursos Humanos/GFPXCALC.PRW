#INCLUDE  "PROTHEUS.CH" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ FNC			 ³  Motivo da Alteracao 					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Perei³01/07/15³PCREQ-5342      ³Inclusao fonte							³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/



//------------------------------------------------------------------------------
/*/{Protheus.doc} fDPagMes()
Função que retorna os dias a serem pagos pela empresa, dentro do AnoMes passado
no parametro
@return		nDias
@author	    Fabricio Amaro
@since		07/11/2013
@version	P11.8
/*/
//Sempre deve ser passado a data de/ate completa, e a função se encarrega de analisar os
//dias a pagar do AnoMes
//dDataDe  := Data inicial para analise
//dDataAte := Data final para analise
//nDPagar  := Dias a pagar pela empresa
//cAnosMes := AnoMes para analise, onde será retornado os dias a pagar dentro desse MesAno
//------------------------------------------------------------------------------
Function fDPagMes(dDataDe, dDataAte, nDPagar, cAnoMes, nDiasMes)
	Local nDias 	 := 0
	Local nDiasSobra := 0
	
	Default nDiasMes := 30
	
	If MesAno(dDataAte) < cAnoMes  //SE A DATAATE FOR MENOR QUE O MESANO, RETORNA ZERO
		Return 0
	EndIf

	If MesAno(dDataDe) == cAnoMes
	
		dIniMes		:= dDataDe
		nDiasSobra	:= nDPagar
		
		If nDiasSobra <= 0
			If MesAno(dDataAte) > cAnoMes
				dDtFim := LastDay(dIniMes)  //SE FOR, PEGA O ULTIMO DIA DO ANOMES
			Else
				dDtFim := dDataAte  //SE NAO FOR, PEGA O PROPRIO DDATAATE
			EndIf
			If Day(dDtFim) > nDiasMes
				dDtFim := STOD(SubStr(DTOS(dDtFim),1,6)+StrZero(nDiasMes,2))
			EndIf
			
			nDiasSobra := (dDtFim - dIniMes) + 1
	    EndIf
	    
	ElseIf MesAno(dDataDe) < cAnoMes
		
		dIniMes := STOD(cAnoMes+"01")  //Armazena o 1o dia do mes
		
		//PRIMEIRO VERIFICO QUANTOS DIAS JÁ FORAM PAGOS
		UltDMesAnt	:= dIniMes - 1 ////PEGO O ULTIMO DIA DO MES ANTERIOR  
		nDiasAnt 	:= (UltDMesAnt - dDataDe)+1  //verifica quantos dias foram trabalhados no mes anterior
		nDiasSobra 	:= nDPagar - nDiasAnt  //retira os dias a pagar

		If nDiasSobra <= 0  //SE NÃO SOBROU DIAS, RETORNA ZERO POIS NÃO TEM NADA A PAGAR
			Return 0
		EndIf
	EndIf
		
	//AGORA VERIFICO SE O MES DO DDATAATE É MAIOR QUE O ANOMES
	If MesAno(dDataAte) > cAnoMes
		dDtFim := LastDay(dIniMes)  //SE FOR, PEGA O ULTIMO DIA DO ANOMES
	Else
		dDtFim := dDataAte  //SE NAO FOR, PEGA O PROPRIO DDATAATE
	EndIf
	If Day(dDtFim) > nDiasMes
		dDtFim := STOD(SubStr(DTOS(dDtFim),1,6)+StrZero(nDiasMes,2))
	EndIf
	
	//SE A SOMA DO 1o DIA + DIASSOBRA FOR MENOR OU IGUAL AO DATAFIM 
	If ( dIniMes + (nDiasSobra-1) ) <= dDtFim
		Return nDiasSobra  //RETORNA OS DIASSOBRA MESMO
	Else
		Return( (dDtFim - dIniMes) + 1 ) //RETORNA OS DIAS DO MES TODO
	EndIf
Return nDias


//------------------------------------------------------------------------------
/*/{Protheus.doc} PerComis()
Função que retorna o periodo em comissionamento do servidor/membro
@return		aRet
@author	    Fabricio Amaro
@since		17/02/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function PerComis(cFil,cMat,dIni,dFim,dAnt,cTRB,cTPs)
	Local aArea	:= GetArea()
	Local aRet	:= {}
	Local nD004 := nD005 := nVl004 := nVl005 := nCont := 0
	Local lSai	:= .F.
	
	Default dAnt := ""
	Default cTRB := "TRB"
	Default cTPs := "'NOM','EXO'"

	cQuery := " SELECT * FROM " + RETSQLNAME("SR3") + " SR3 "
	cQuery += " INNER JOIN " + RETSQLNAME("SR7") + " SR7 ON R7_FILIAL = R3_FILIAL AND R7_MAT = R3_MAT AND SR7.D_E_L_E_T_ = ' ' AND R7_TIPO = R3_TIPO AND R7_DATA = R3_DATA "
	cQuery += " WHERE 	  R3_FILIAL = '"+ cFil +"' "
	cQuery += " 	AND   R3_MAT	= '"+ cMat +"' "
	If Empty(dAnt)
		cQuery += " AND   R3_DATA  >= '"+ DTOS(dIni) +"' "
		cQuery += " AND   R3_DATA  <= '"+ DTOS(dFim) +"' "
		cQuery += " AND   R3_TIPO IN ("+cTPs+") " //NOM-EM COMISSIONAMENTO | EXO-VOLTA PARA CARGO NORMAL
	Else
		cQuery += " AND   R3_DATA  < '"+ DTOS(dAnt) +"' "
		cQuery += " AND   R3_TIPO IN ("+cTPs+") "
	EndIf
	cQuery += " AND   SR3.D_E_L_E_T_  =  ' ' "
	cQuery += " ORDER BY R3_DATA , R3_SEQ " + If( Empty(dAnt) , "" , " DESC ")
	
	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),cTRB, .F., .T.)
	dbSelectArea(cTRB)
	If !Eof()
		If (R3_TIPO == "EXO" .OR. SRA->RA_CATFUNC == "6" ) .AND. Empty(dAnt)//SE O 1o REGISTRO FOR UM RETORNO, PRECISA SABER O REGISTRO ANTERIOR
			aRet := PerComis(cFil,cMat,dIni,dFim,dIni,"CTRB1",If( SRA->RA_CATFUNC=="6","'001','NOM'","'EXO'"))
		EndIf
		While !Eof() .AND. !lSai  
			nCont++

			//Busca o salario de efetivo e comissionado para a data da folha em calculo
			//O aRet retorna os periodos em que houve comissionamento que abrangem o periodo em calculo da Folha, porem
			//as informacoes de salarios e tabelas tem que refletir o que esta vigente no periodo em calculo.
			//Exemplo: 
			//  - comissionamento pode ter iniciado em Fev/2014
			//  - em Jun/2014 houve uma acao salarial mudando o Nivel do cargo Efetivo
			//  - ao calcular a folha de Out/2014, o aRet terá informacao de que o comissionamento inicio eem Fev/2014, porém o salario
			//    salario a ser passado devera ser o vigente em Out/2014 para que gera a Diferenca de CNE corretamente.
			dData := dIni
			cTabela := cNivel := cFaixa := cTabCom := cNivelCom := cFaixaCom := ""
			lDataRef := .t.
			nSalEfe := R3_VALOR
			nSalCom := R3_CSALAR
			fBuscaTab(@dData,@cTabela, @cNivel,@cFaixa,@cTabCom ,@cNivelCom ,@cFaixaCom ,@lDataRef, @nSalEfe, @nSalCom )


			Aadd(aRet,{	StoD(R3_DATA),;	//-01
						R3_TIPO,;		//-02
						nSalEfe,;		//-03
						cTabela,;		//-04*
						cNivel,;		//-05*
						cFaixa,;		//-06
						R7_CATFUNC,;	//-07
						R7_ECAFUNC,;	//-08
						0,;				//-09
						nSalCom,;		//-10
						R3_TPSBCOM,;	//-11
						R3_PERCCOM,;	//-12
						0,;				//-13
						cTabCom,;		//-14*
						cNivelCom,;		//-15*
						cFaixaCom;		//-16*
						})
			If !(Empty(dAnt))
				lSai := .T.
			EndIf
			
			If Len(aRet) > 1
				aRet[Len(aRet)-1][9] := STOD(R3_DATA) - If( aRet[Len(aRet)-1][1] < dDataDe , dDataDe , aRet[Len(aRet)-1][1] )
			EndIf
			IF aRet[Len(aRet)][9] == 0 .AND. nCont == 1//CASO NÃO TENHA ENCONTRADO A DATA ANTERIOR, FAZ O CALCULO DOS DIAS
				aRet[Len(aRet)][9] := STOD(R3_DATA) - dDataDe
			EndIf

			dbSkip()
		EndDo
	EndIf
	&(cTRB)->( dbCloseArea() )
	
	//SE NO PERIODO NÃO TEM NADA, PEGA O ULTIMO - CASO NÃO RETORNE NADA, INDICA QUE NUNCA ESTEVE EM COMISSIONAMENTO
	If Len(aRet) == 0 .AND. Empty(dAnt)
		aRet := PerComis(cFil,cMat,dIni,dFim,dIni,"CTRB1","'NOM','EXO'")
	EndIf
	
	//SE TEM APENAS 1 REGISTRO, CONSIDERA O MES INTEIRO 30 DIAS
	If Len(aRet) == 1
		aRet[1][9] := 30
	//SE TEM MAIS DE 1, CONTA OS DIAS ATÉ O FINAL DO PERIODO
	ElseIf Len(aRet) > 1
		aRet[Len(aRet)][9] := (dDataAte - aRet[Len(aRet)][1]) + 1
	EndIf
	
	RestArea( aArea )
	
Return aRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} fMedServi()
Função que retorna o valor da MÉDIA ou o Array com as verbas conforme a data inicial e final passada no parametro
@return		nValor e aRet
@author	    Fabricio Amaro
@since		17/01/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function fMedServi(dInicio,dFinal,aVerbasAcu,cRoteiros,cTpMed,nMesesMedia)
	Local aArea      := GetArea()
	Local nVlMedia	 := 0
	Local nVlMedTot  := 0
	Local nValor	 := 0
	Local i			 := 0
	Local aRet 		 := {}
	
	Default nMesesMedia := (DateDiffMonth(dInicio,dFinal) + 1) //numero de meses entre a data inicio e fim, caso não seja informado na passagem de parametro
	Default cRoteiros  	:= fcRoteiros()
	Default cTpMed	   	:= "RV_MEDFER == 'S '"
	Default aVerbasAcu 	:= FBUSCAACM(NIL, cTpMed, DINICIO, DFINAL, "V", , ,cRoteiros,.T.)
	
	For i := 1 To Len(aVerbasAcu)
		cTipoVerba := Posicione("SRV",1,XFILIAL("SRV") + aVerbasAcu[i][1],"RV_TIPO")
		cDescVerba := SRV->RV_DESC
		If cTipoVerba $ "D"
			nValor := aVerbasAcu[i][2] * (SRA->RA_SALARIO / 30)
		ElseIf cTipoVerba $ "H"
			nValor := aVerbasAcu[i][2] * (SRA->RA_SALARIO / SRA->RA_HRSMES)
		Else
			nValor := aVerbasAcu[i][3]
		EndIf

		nVlMedia  := (nValor / nMesesMedia) //Efetua a média 
		nVlMedTot += nVlMedia 		
		Aadd(aRet,{aVerbasAcu[i][1],cDescVerba,cTipoVerba,aVerbasAcu[i][2],aVerbasAcu[i][3],aVerbasAcu[i][4],nValor, nVlMedia ,nMesesMedia })
	Next
	RestArea( aArea )
Return {nVlMedTot,aRet}


//------------------------------------------------------------------------------
/*/{Protheus.doc} CALCREDJOR()
Funcao que carrega a tabela SPF - Trocas de Turno e calcula o valor da reducao de jornada de trabalho
Essa funcao foi criada para ser usado em Formulas para o Roteiro de Calculo
@return		Array com 2 posicoes, sendo nReduz com o valor total, e aRet com os dias e jornadas
@author	    Fabricio Amaro
@since		07/01/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function CALCREDJOR()
	Local aArea     := GetArea()
	Local aRet 		:= {}
	Local dIni 		:= dDataDe  // DA INICIAL DO PERIODO, CARREGADO PELA FORMULA CARGARCH
	Local dFim  	:= dDataAte // DA FINAL   DO PERIODO, CARREGADO PELA FORMULA CARGARCH
	Local nCont 	:= 0
	Local nReduz := nDias35H := nDias30H := nVl35H := nVl30H := 0
	Local nDtIni := 0
	Local nDtFim := 0
	
	If cTipoRot $ "5*6"	//1a. e 2a. Parc. 13o.Salario
		dIni := CTOD("01/01/" +ALLTRIM(STR(YEAR(DDATAREF))))
	EndIf
	
	cQuery := " SELECT * FROM " + RETSQLNAME("SPF")
	cQuery += " WHERE PF_FILIAL  = '"+ SRA->RA_FILIAL +"' "
	cQuery += " AND   PF_MAT     = '"+ SRA->RA_MAT    +"' "
	cQuery += " AND   PF_DATA   <= '"+ DTOS(dFim)  +"' "
	cQuery += " AND   PF_JORNADE <> PF_JORNAPA "
	cQuery += " AND   D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY PF_DATA "

	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
	dbSelectArea("TRB")
	dbGoTop()
	//-Se nao encontrar registro no SPF, verifica direto no SRA
	If EOF()
		If SRA->RA_JORNRED > 0 .And. !(SRA->RA_HRSEMAN = SRA->RA_JORNRED)
			//			 DATA  JORNADA DE    DIAS DE     JORNADA PARA DIAS PARA  VALOR REDUCAO
			Aadd(aRet, {dIni, SRA->RA_HRSEMAN,   0, SRA->RA_JORNRED,       0,      0        })
		EndIf
	EndIf
	
	While TRB->(!EOF())
		//			    DATA		        JORNADA DE	  DIAS DE     JORNADA PARA	  DIAS PARA   VALOR REDUCAO
		Aadd(aRet, {stod(TRB->PF_DATA), TRB->PF_JORNADE,    0   , TRB->PF_JORNAPA,     0     ,       0       })
		dbSkip()
	EndDo   
	TRB->( dbCloseArea() )
	
	For nCont := 1 to Len(aRet)
	
		If nCont < Len(aRet) .And. (ANOMES(aRet[nCont][1]) < cANOMES) .And. (ANOMES(aRet[nCont+1][1]) <= cANOMES)
			Loop
		EndIf
		
		//PRIMEIRO CONTA OS 'DIAS DE'
		If nCont == 1
			aRet[nCont][3] := ( aRet[nCont][1] - dIni )
		Else 
			aRet[nCont][3] := ( aRet[nCont][1] - IIF((aRet[nCont-1][1]<dIni), dIni,aRet[nCont-1][1]) )
		EndIf
		
		//AGORA CONTA OS 'DIAS ATE'
		If nCont < Len(aRet)
			If P_DIASMES == "S"
				If (ANOMES(aRet[nCont][1]) == cANOMES)
					nDtIni := DAY(aRet[nCont][1])	//-DAY(dIni)
				Else
					nDtIni := DAY(dIni)
				EndIf
				nDtFim := DAY(aRet[nCont+1,1])
				
				If !(ANOMES(aRet[nCont][1]) == ANOMES(aRet[nCont+1,1]))
					aRet[nCont][5] := ( dFim - aRet[nCont][1] ) + 1
					If aRet[nCont][5] > 30
						aRet[nCont][5] := 30
					EndIf
				Else
					IF (( SUBSTR(CANOMES,5,2) == "02" .AND. ;
						((VAL(SUBSTR(CANOMES,1,4)) % 4 > 0 .AND. nDtFim = 28) .OR. (VAL(SUBSTR(CANOMES,1,4)) % 4 = 0 .AND. nDtFim = 29) )))
						nDtFim := 30
					EndIF
					IF ( !(SUBSTR(CANOMES,5,2) == "02") .AND. nDtFim > 30 )
						nDtFim := 30
					EndIF
					aRet[nCont][5] := ( nDtFim - Day(aRet[nCont][1]) ) + 1
				EndIf
				If cTipoRot $ "5*6"	//1a. e 2a. Parc. 13o.Salario
					aRet[nCont][5] := 30
				EndIf
			Else
				aRet[nCont][5] := ( aRet[nCont+1,1] - aRet[nCont][1])
			EndIf
		Else
			If P_DIASMES == "S"
				If (ANOMES(aRet[nCont][1]) == cANOMES)
					nDtIni := DAY(aRet[nCont][1])	
				Else
					nDtIni := DAY(dIni)
				EndIf
				nDtFim := DAY(dFim)
				
				If !(ANOMES(dIni) == ANOMES(dFim))
					aRet[nCont][5] := ( dFim - aRet[nCont][1] ) + 1
					If aRet[nCont][5] > 30
						aRet[nCont][5] := 30
					EndIf
				Else
					IF (( SUBSTR(CANOMES,5,2) == "02" .AND. ;
						((VAL(SUBSTR(CANOMES,1,4)) % 4 > 0 .AND. nDtFim = 28) .OR. (VAL(SUBSTR(CANOMES,1,4)) % 4 = 0 .AND. nDtFim = 29) )))
						nDtFim := 30
					EndIF
					IF ( !(SUBSTR(CANOMES,5,2) == "02") .AND. nDtFim > 30 )
						nDtFim := 30
					EndIF
					aRet[nCont][5] := ( nDtFim - nDtIni ) + 1
				EndIf
				If cTipoRot $ "5*6"	//1a. e 2a. Parc. 13o.Salario
					aRet[nCont][5] := 30
				EndIf
			Else
				aRet[nCont][5] := ( dFim - aRet[nCont][1] ) + 1  //SE FOR A ULTIMA LINHA, SOMA 1 NO DIA
			EndIf
		EndIf
		
		//CASO A JORNADA "PARA" SEJA NOVAMENTE A MESMA DO PADRAO, EM CASO DE MAIS DE 1 LINHA, TEM QUE ZERAR PARA NAO CALCULAR NOVAMENTE
		If ( aRet[nCont][4] == NHORSEM) .AND. nCont > 1
			aRet[nCont][5] := 0
		EndIf 
		
		//AGORA CALCULA O VALOR DA REDUCAO
		//PRIMEIRO VERIFICA QUAL A HORA E O DIA PARA A BASE DO CALCULO
		If aRet[nCont][4] == NHORSEM
			nHoras  := aRet[nCont][2]  
			nDias	:= aRet[nCont][3]
		Else
			nHoras  := aRet[nCont][4]  
			nDias	:= aRet[nCont][5]
			If nHoras == 35
				nDias35H += nDias
			ElseIf nHoras == 30
				nDias30H += nDias
			EndIf
		EndIf

		NRJORN1SAL 		:= Round(( ( SALMES - 	 ( ( SALMES    * nHoras ) / NHORSEM )) / 30 ) * nDias,2)
		NRJORN2SAL 		:= Round(( ( NSALCOMIS - ( ( NSALCOMIS * nHoras ) / NHORSEM )) / 30 ) * nDias,2)
		aRet[nCont][6] 	:= Round(( ( NSALCOMIS - ( ( NSALCOMIS * nHoras ) / NHORSEM )) / 30 ) * nDias,2)
		If nHoras == 35
			nVl35H += aRet[nCont][6]
		ElseIf nHoras == 30
			nVl30H += aRet[nCont][6]
		EndIf
		 
		nReduz += aRet[nCont][6]
	Next nCont
	
	RestArea( aArea )
Return {nReduz,aRet,nDias35H,nVl35H,nDias30H,nVl30H}


//------------------------------------------------------------------------------
/*/{Protheus.doc} FABOPERMA()
Função que verifica se existe o direito ao pagamento do Abono Permanencia
Essa função foi criada para ser usado em Fórmulas para o Roteiro de Cálculo
@return		nVlINSS		
@author	    Fabricio Amaro
@since		13/01/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function FABOPERMA()
	Local aRet		:= {}
	Local cQuery	:= ""
	Local aArea     := GetArea()
	Local nVlRet	:= 0
	Local nDiasRet 	:= 0
	Local dIni 		:= dDataDe  // DA INICIAL DO PERIODO, CARREGADO PELA FORMULA CARGARCH
	Local dFim  	:= dDataAte // DA FINAL   DO PERIODO, CARREGADO PELA FORMULA CARGARCH
	
	Local cDtFolMes := fGetFolmes()
	
	cDtFolMes := cDtFolMes+"31"

	cQuery := " SELECT * FROM " + RETSQLNAME("RIJ")
	cQuery += " WHERE RIJ_FILIAL = '"+ SRA->RA_FILIAL +"' "
	cQuery += " AND RIJ_MAT =  '"+ SRA->RA_MAT +"' "
	cQuery += " AND RIJ_DINDIR <= '"+ cDtFolMes +"' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY RIJ_DINDIR "
	
	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
	dbSelectArea("TRB")
	If !Eof()
		//-INSS
		FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("0064"))
		nVlRet 	 := FO_GETVAL(@&cObjeto,cCpoValor)
		//-INSS Ferias
		FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("0065"))
		nVlRet 	 += FO_GETVAL(@&cObjeto,cCpoValor)
		//-INSS 13.Salario
		FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("0070"))
		nVlRet 	 += FO_GETVAL(@&cObjeto,cCpoValor)
		//-Previdencia Propria Desconto - RPPS
		FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("1374"))
		nVlRet 	 += FO_GETVAL(@&cObjeto,cCpoValor)
		//-Prev. Propria Desconto 13o. - RPPS
		FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("1382"))
		nVlRet 	 += FO_GETVAL(@&cObjeto,cCpoValor)
		If nVlRet == 0
			FO_SEEK(@&cObjeto,cCpoPd,FGETCODFOL("1372"))
			nVlRet 	 := FO_GETVAL(@&cObjeto,cCpoValor)
		EndIf
		nDiasRet := (dFim - ( If( TRB->RIJ_DINDIR > DTOS(dIni) .AND. TRB->RIJ_DINDIR <= DTOS(dFim) ,TRB->RIJ_DINDIR , dIni) )) + 1
	EndIf
	
	If nVlRet > 0 .OR. TRB->RIJ_VALRET > 0
		aRet := {nVlRet,;				//01-Valor total de INSS do mes a devolver
				 nDiasRet,;				//02-Dias a serem pagos
				 STOD(TRB->RIJ_PAGTO),;	//03-Data Inicio de Pagto do Retroativo
				 TRB->RIJ_VALRET,;		//04-Valor total do INSS Retroativo
				 TRB->RIJ_PARCEL}		//05-Nr.Parcelas a pagar
	EndIf
	
	TRB->( dbCloseArea() )
	RestArea( aArea )
Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCalcPenMPº Autor ³ Equipe IP-RH GSP   º Data ³ 01/07/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao utilizada via Formula de Calculo - S_FCALCPEN       º±±
±±º          ³ -> Realiza o Calculo da Pensao Alimenticia                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus Versao 11.90                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fCalcPenMP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local DDATAPGTO := GetValType('D')
Local CPENSOUT	:= GetValType('C')
Local APENSOUT	:= GetValType('A')
Local NVALBASE	:= GetValType('N')
Local NVALINSS	:= GetValType('N')
Local NNRSLMIN	:= GetValType('N')
Local NVALFIXO	:= GetValType('N')
Local NVLPENS131 := GetValType('N')
Local NPOSROT	:= GetValType('N')
Local NPOSIR	:= GetValType('N')
Local NPOSX		:= GetValType('N')
Local N_PERCPENSAO := GetValType('N')
Local N_VALFIXO := GetValType('N')
Local N_NRSLMIN := GetValType('N')
Local CROTVERBA := GetValType('C')
Local CVBBASEP	:= GetValType('C')
Local CVB131	:= GetValType('C')
Local CVBPLR	:= GetValType('C')
Local CVBADT	:= GetValType('C')
Local CCODPENADT := GetValType('C')
Local C_VBBASEP	:= GetValType('C')
Local DDTINIPG	:= GetValType('D')
Local DDTFIMPG	:= GetValType('D')
Local LCADPENSAO := GetValType('L')
Local LUSARIR	:= GetValType('L')
Local L_CALSLLIQ := GetValType('L')
Local LCALSLBRU := GetValType('L')
Local LDTPEN	:= GetValType('L')
Local APDIR		:= GetValType('A')
Local NINDPROP	:= GetValType('N')
Local NINDPROPANT := GetValType('N')
Local C_PENSAO	:= GetValType('C')
Local CMVPROPENS := GetValType('C')
Local CMVPENSOUT := GetValType('C')
Local N2PENSAO	:= GetValType('N')
Local NVLPRIPAR := GetValType('N')
Local LOK		:= GetValType('L')
Local NY		:= 0
Local nQ		:= 0

Begin Sequence

	VERIFICAID({"66","9","71","67","172","22","173"})
	
	NPERCPENSAO	:= 0
	DDATACALC	:= DDATAATE
	CTIPO		:= IF(CTIPO == NIL, SPACE(3), CTIPO)
	CTIPOPENS	:= C__ROTEIRO
	CPENSAO		:= ""
	DDATAPGTO	:= DDATA_PGTO
	LCALSLBRU	:= LDTPEN := .F.
	ACODBENEF	:= APDIR :={}
	NINDPROP	:= NINDPROPANT := 1
	C_PENSAO	:= " "
	cMVPROPENS	:= GETMV( "MV_PROPENS",, "N" )
	cPensOUT	:= GETMV( "MV_PENSOUT",, "N" )
	aPensOUT	:= {}
	NVALBASE	:= NLIQTEMP := NVALINSS := NVALIR := NNRSLMIN := NVALFIXO := NVALPENSAO := NVLPENS131 := NPOSROT := NPOSIR := NX := NVAL_PEAL := NPOSX := N_PERCPENSAO := N_VALFIXO:= N_NRSLMIN := 0
	CROTVERBA	:= CVBBASEP := CVB131 := CVBPLR := CVBADT := CCODPENADT := C_VBBASEP := DDTINIPG := DDTFIMPG:= ""
	LCALSLLIQ	:= LCADPENSAO := LUSARIR := L_CALSLLIQ := .T.
	LCARRBENEF	:= IF(LCARRBENEF == NIL, .T., LCARRBENEF )
	CSITFOLHA	:= IF( EMPTY(CSITFOLHA), SRA->RA_SITFOLH, CSITFOLHA)
	CFILIALCOR	:= IF(CFILIALCOR == NIL, SRA->RA_FILIAL, CFILIALCOR )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define as verbas da Pensao                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ( CTIPOROT=="1" )
		CIR:=FGETCODFOL("0066")
	EndIF
	
	IF ( CTIPOROT=="2" )
		CIR:=FGETCODFOL("0009")
	EndIF
	
	IF ( CTIPOROT=="6" )
		CIR:=FGETCODFOL("0071")
	EndIF
	
	IF ( CTIPOROT=="4" )
		DDATAPGTO:=GETMEMVAR("RG_DATAHOM")
		CTIPOPENS:=IF( EMPTY(CTIPO), "FOL", CTIPO )
		
		IF ( CTIPOPENS=="FOL" )
			CIR:=FGETCODFOL("0066")
		EndIF
		
		IF ( CTIPOPENS=="FER" )
			CIR:=FGETCODFOL("0067")
		EndIF
		
		IF ( CTIPOPENS=="132" )
			CIR:=FGETCODFOL("0071")
		EndIF
	EndIF
	
	IF ( CTIPOROT=="3" )
		DDATAPGTO:=GETMEMVAR("RH_DTRECIB")
		CIR:=FGETCODFOL("0067")
	EndIF
	
	IF ( CTIPOROT ==  "9" )
		CIR:=FGETCODFOL("0066")
		CTIPOPENS:="FOL"
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define os dias proporcionais                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ( CTIPOROT$"1|4|9" )
		NINDPROP := ( MIN( DIASTRAB, 30 ) / 30 )
	EndIF
	
	IF ( CTIPOROT=="3" )
		NINDPROP := ( IIF (GETMEMVAR("RH_DFERIAS") > 0,MIN(GETMEMVAR("RH_DFERIAS"),30),30) / 30 )
	EndIF
	
	IF ( CTIPOROT=="2" )
		NINDPROP := ( MIN( DIASTB, 30 ) / 30 )
	EndIF
	
	IF ( CTIPOROT$"5|6" )
		NINDPROP := ( MIN( NAVOS, 12 ) / 12 )
	EndIF
	
	NINDPROPANT := NINDPROP
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega os Beneficiarios a serem calculados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ( LCARRBENEF==.T. )
		FBUSCADBENEF( @ACODBENEF, CTIPOPENS , , , , , DDATAATE)
	EndIF
	
	IF ( LEN(ACODBENEF)==0 )
		IF ( LEN(APENSAO)>0 )
			NX:=1
			
			While ( NX <= LEN(APENSAO) )
				IF ( LEN(APENSAO[NX]) == 6 )
					
					C_PENSAO	:=IF(VALTYPE(APENSAO[NX,1]) == VALTYPE(CPENSAO),APENSAO[NX,1],CPENSAO)
					N_PERCPENSAO:=IF(VALTYPE(APENSAO[NX,2]) == VALTYPE(NPERCPENSAO),APENSAO[NX,2],NPERCPENSAO)
					N_VALFIXO	:=IF(VALTYPE(APENSAO[NX,3]) == VALTYPE(NVALFIXO),APENSAO[NX,3],NVALFIXO)
					N_NRSLMIN	:=IF(VALTYPE(APENSAO[NX,4]) == VALTYPE(NNRSLMIN),APENSAO[NX,4],NNRSLMIN)
					C_VBBASEP	:=IF(VALTYPE(APENSAO[NX,5]) == VALTYPE(CVBBASEP),APENSAO[NX,5],CVBBASEP)
					L_CALSLLIQ	:=IF(VALTYPE(APENSAO[NX,6]) == VALTYPE(LCALSLLIQ),APENSAO[NX,6],LCALSLLIQ)
					
					AADD(ACODBENEF, { C_PENSAO, N_PERCPENSAO, N_VALFIXO, N_NRSLMIN, C_VBBASEP, L_CALSLLIQ, FGETCODFOL("0172") , CVBPLR, "", "", "", "", "", "", "", "", "", "" })
				EndIF
				
				NX:=NX+1
			EndDo
		EndIF
		
		IF ( LEN(APENSAO) == 0 )
			AADD(ACODBENEF, { CPENSAO, NPERCPENSAO, NVALFIXO, NNRSLMIN, CVBBASEP, LCALSLLIQ, FGETCODFOL("0172") , CVBPLR, "", "", "", "", "", "", "", "", "", "" })
		EndIF
		
		LCADPENSAO:=.F.
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Roda o Looping nos Beneficiarios                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NCNT1:=1
	While ( NCNT1 <=  LEN(ACODBENEF) )
	
		lGravou := .F.
		
		IF ( LEN (ACODBENEF[NCNT1]) > 16 )
			DDTFIMPG := ACODBENEF[NCNT1,18]
			DDTINIPG := ACODBENEF[NCNT1,17]
			LDTPEN:=.T.
		EndIF
		
		IF ( (EMPTY(DDTFIMPG) .OR. DDTFIMPG > DDATADE ) .AND. (!EMPTY(DDTINIPG) .AND. DDTINIPG < DDATAATE) .OR. !LDTPEN )
			
			NINDPROP	:= NINDPROPANT
			CPENSAO		:= IF( CTIPO == "DFE", ACODBENEF[NCNT1,13], ACODBENEF[NCNT1,1] )
			NPERCPENSAO := ACODBENEF[NCNT1,2]
			NVALFIXO    := ACODBENEF[NCNT1,3]
			NNRSLMIN    := ACODBENEF[NCNT1,4]
			CVBBASEP    := ACODBENEF[NCNT1,5]
			LCALSLLIQ   := ACODBENEF[NCNT1,6]
			CVB131      := ACODBENEF[NCNT1,7]
			CVBPLR      := ACODBENEF[NCNT1,8]
			CVBADT      := ACODBENEF[NCNT1,14]
			CROTVERBA   := ACODBENEF[NCNT1,16]
			
			IF ( CMVPROPENS=="N" )
				
				IF ( NVALFIXO > 0 .OR. NNRSLMIN > 0 )
					
					IF ( CTIPOROT=="1" )
						
						NINDPROP := 1
						
						IF (( CSITFOLHA == "F" ).AND.( ( NPOSROT := AT( "FER", CROTVERBA ) ) > 0 ))
							
							IF (( !EMPTY( SUBSTR( CROTVERBA, NPOSROT + 3, 3 ) ) ).AND.( FO_SEEK(@&COBJETO, CCPOPD, SUBSTR( CROTVERBA, NPOSROT + 3, 3 ) ) ))
								NINDPROP := 0
							EndIF
						EndIF
					EndIF
					
					IF ( CTIPOROT$"3|4|5|6" )
						NINDPROP := 1
					EndIF
				EndIF
			EndIF
			/*
			IF (( CTIPOROT=="5" ).AND.( ( NVALFIXO > 0 .OR. NNRSLMIN > 0 ) ))
				
				IF ( !EMPTY(CPENSAO) .AND. !EMPTY(CVB131) )
					NINDPROP:=NINDPROP * NPERCENTUA
				EndIF
			EndIF
			*/
			IF ( NNRSLMIN > 0 .AND. CTIPO == "DFE" )
				NINDPROP := FDIFPENSAOSM( NNRSLMIN, .F., .T.)
			EndIF
			
			IF (( EMPTY(CPENSAO) ).OR.( (NPERCPENSAO == 0 .AND. NVALFIXO == 0 .AND. NNRSLMIN == 0) ).OR.( ( ( NVALFIXO > 0 .OR. NNRSLMIN > 0 ) .AND. NINDPROP == 0 ) ))
				NCNT1:=NCNT1+1
				Loop
			EndIF
			
			IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO}, {CPENSAO, CNUMPAG} ) )
				NCNT1:=NCNT1+1
				Loop
			EndIF
			
			LUSARIR:=( EMPTY(CVBBASEP) .OR. CIR $ CVBBASEP )
			
			IF ( ( SRA->RA_TIPOPGT = "S" ) )
				
				IF ( !( ( POSSRV( FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S" .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) == CNUMPAG .AND. !FO_DELETED(@&COBJETO) ) ) )
					Break
				EndIF
			EndIF
			
			NVALIR := 0.00
			
			IF ( LUSARIR==.T. )
				IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , {CIR, CNUMPAG} ) )
					NVALIR:=FO_GETVAL(@&COBJETO, CCPOVALOR )
				EndIF
			EndIF
			
			NVALBASE   := 0.00
			
			NVALPENSAO := 0.00
			
			NLIQTEMP   := 0.00
			
			IF ( NVALFIXO>0 )
				
				NVALPENSAO := (NVALFIXO * NINDPROP)
				
			NVLPENS131 := NVALPENSAO	
			
			IF ( (NVLPENS131 > 0) .And. !Empty(CVB131) .And. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CVB131, "I"}) )
			FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA} , { CVB131, NVLPENS131, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO} )
				lGravou := .T.
			EndIF

			EndIF
			
			IF ( NNRSLMIN>0 )
				
				NVALPENSAO:=NOROUND(VAL_SALMIN * NNRSLMIN, 2) * NINDPROP
				
				NVLPENS131 := NOROUND( ((VAL_SALMIN * NNRSLMIN) * GETMEMVAR("RH_PERC13S" ) ) / 100 , 2 )
				
				NVLPENS131:= NOROUND( (NVLPENS131 * NPERCPENSAO / 100),2)
				
				IF ( (NVLPENS131 > 0) .And. !Empty(CVB131) .And. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CVB131, "I"}) )
					FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA} , { CVB131, NVLPENS131, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO} )
					lGravou := .T.
				EndIF

			EndIF
			
			IF ( NVALFIXO <= 0 .AND. NNRSLMIN <= 0 )
				
				IF ( CTIPOROT=="2" )
					1:=1
				EndIF
				
				IF ( CTIPOROT=="5" )
					
					IF ( LCADPENSAO==.T. )
						
						FO_GOTOP(@&COBJETO)
						
						While ( ! FO_EOF(@&COBJETO ) )
							IF (( !FO_DELETED(@&COBJETO) ).AND.( ( FO_GETVAL(@&COBJETO, CCPOPD ) $  CVBBASEP  .OR. EMPTY(CVBBASEP) ) ))
								
								IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S"  .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG )
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
										NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
									EndIF
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
										NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
									EndIF
								EndIF
							EndIF
							
							FO_SKIP(@&COBJETO)
						EndDo
					EndIF
					
					IF ( LCADPENSAO==.F. )
						IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , { FGETCODFOL("0022") , CNUMPAG } ) )
							NVALBASE:=FO_GETVAL(@&COBJETO , CCPOVALOR )
						EndIF
					EndIF
					
					NVALBASE += SALARIO
				EndIF
				
				IF ( CTIPOROT$"1|9" )
					
					IF ( CTIPO=="DFE" )
						
						FO_GOTOP(@&COBJETO)
						
						While ( !FO_EOF(@&COBJETO ) )
							IF ( !FO_DELETED(@&COBJETO) )
								
								IF (( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S" ).AND.( FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG ))
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
										NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
									EndIF
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
										NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
									EndIF
								EndIF
							EndIF
							
							FO_SKIP(@&COBJETO)
						EndDo
					EndIF
					
					IF ( CTIPO<>"DFE" )
						
						FO_GOTOP(@&COBJETO)
						
						While ( !FO_EOF(@&COBJETO ) )
							IF ( !FO_DELETED(@&COBJETO) .AND. ( FO_GETVAL(@&COBJETO, CCPOPD )  $ CVBBASEP  .OR. EMPTY(CVBBASEP) ) )
								
								IF ( CPAISLOC<>"URU" )
									
									IF (( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S" ).AND.( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD) , SRA->RA_FILIAL, "RV_REFFER" )  $ " *N" ).AND.( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REF13" ) $ " *N" .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG ))
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
											NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
											NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
									EndIF
								EndIF
							EndIF
							
							FO_SKIP(@&COBJETO)
						EndDo
					EndIF
				EndIF
				
				IF ( CTIPOROT=="4" )
					
					FO_GOTOP(@&COBJETO)
					
					While ( !FO_EOF(@&COBJETO) )
						IF ( !FO_DELETED(@&COBJETO) .AND. (FO_GETVAL(@&COBJETO, CCPOPD )  $ CVBBASEP  .OR. EMPTY(CVBBASEP) ) )
							
							IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S" )
								
								IF ( CTIPOPENS == "FER" )
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REFFER" )  == "S"  .AND.  POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REF13" ) $ " *N" .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG )
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
											NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)											
										EndIF
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
											NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
									EndIF
								EndIF
								
								IF ( CTIPOPENS == "132" )
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REFFER" )  $ " *N"  .AND.  POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REF13" ) == "S"    .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO)$ "  *"+CNUMPAG )
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
											NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
											NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
									EndIF
								EndIF
								
								IF ( !(CTIPOPENS $  "FER|132") )
									
									IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REFFER" )  $ " *N" .AND.  POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_REF13" ) $ " *N"    .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG )
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
											NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
										
										IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
											NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
										EndIF
									EndIF
								EndIF
							EndIF
						EndIF
						
						FO_SKIP(@&COBJETO)
					EndDo
				EndIF
				
				IF ( !( CTIPOROT $ "1|2|4|5|9" ) )
					
					FO_GOTOP(@&COBJETO)
					
					While ( ! FO_EOF(@&COBJETO ) )
						IF ( !FO_DELETED(@&COBJETO) .AND. (FO_GETVAL(@&COBJETO, CCPOPD ) $  CVBBASEP  .OR.  EMPTY(CVBBASEP) ) )
							
							IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_PENSAO" ) == "S"  .AND. FO_GETVAL(@&COBJETO,CCPONPAGTO) $ "  *"+CNUMPAG )
								
								IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "1|3" )
									NVALBASE+=FO_GETVAL(@&COBJETO, CCPOVALOR)
								EndIF
								
								IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
									NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
								EndIF
							EndIF
						EndIF
						
						FO_SKIP(@&COBJETO)
					EndDo
					
					IF ( CTIPOROT=="3" )
						
						IF (( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO}, {FGETCODFOL("0022") , CNUMPAG } ) ).AND.( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD) , SRA->RA_FILIAL , "RV_PENSAO" ) ==  "S" ))
							
							NVALBASE-=FO_GETVAL(@&COBJETO , CCPOVALOR)
							
							NVLPENS131:=NOROUND((( FO_GETVAL(@&COBJETO, CCPOVALOR) * NPERCPENSAO) / 100 ) , 2 )
							
							IF ( (NVLPENS131 > 0) .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CVB131, "I"}) )
								FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA} , { CVB131, NVLPENS131, NPERCPENSAO, CNUMPAG , "V", DDATAPGTO} )
							EndIF
						EndIF
					EndIF
				EndIF
				
				NVALBASE := IF(NVALBASE < 0 ,0, NVALBASE )
				NLIQTEMP := NOROUND(NVALBASE,2)
			EndIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calculo sobre o Liquido                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF ( NVALFIXO == 0 .AND. NNRSLMIN == 0 )
				
				NVALPENSAO := NOROUND( ( ( ( NLIQTEMP - NVALIR )  * NPERCPENSAO ) / 100 ) , 2 )
				
				IF ( (NVALPENSAO > 0) .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CPENSAO, "I"}) )
					FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA} , {CPENSAO, NVALPENSAO, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO} )
				EndIF
				
				NY := 1
				
				While ( NY = 1 )
				
					S_FCIR()
					S_GRAVAIR()
					IF ( LUSARIR==.T. )
						
						NVALIR := 0
						
						IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , {CIR, CNUMPAG} ) )
							NVALIR:=FO_GETVAL(@&COBJETO, CCPOVALOR )
						EndIF
					EndIF
					
					N2PENSAO := NOROUND( ( ( ( NLIQTEMP - NVALIR )  * NPERCPENSAO ) / 100 ) , 2 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica a diferenca entre o valor da Pensao e do IRRF              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF ( LOK := ((NVALPENSAO - N2PENSAO) < 0.01) )
						NY += 1
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Salva a pensao pra regravar no final                                ³
						//³ cPensOUT := SUPERGETMV("MV_DIASPER",,"N")                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cPensOUT == "N"	//-Uma pensao nao incide pra outra
							IF ( FO_SEEK(@&COBJETO,{ CCPOPD, CCPONPAGTO } , { CPENSAO, CNUMPAG} ) )
								FO_DELETE(@&COBJETO)
							EndIF
							aAdd(aPensOUT, {CPENSAO, NVALPENSAO, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO})
						EndIF
					EndIF
					
					IF ( !LOK .AND. (N2PENSAO > 0) .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CPENSAO, "I"}) )
						
						NVALPENSAO := N2PENSAO
						
						IF ( FO_SEEK(@&COBJETO,{ CCPOPD, CCPONPAGTO } , { CPENSAO, CNUMPAG} ) )
							FO_DELETE(@&COBJETO)
						EndIF
						
						FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA}, {CPENSAO, NVALPENSAO, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO} )
					EndIF
					
					IF ( FO_SEEK(@&COBJETO,{ CCPOPD, CCPONPAGTO } , { FGETCODFOL("0015"), CNUMPAG} ) )	//-Base de IRRF
						FO_DELETE(@&COBJETO)
					EndIF
					
					IF ( FO_SEEK(@&COBJETO,{ CCPOPD, CCPONPAGTO } , { FGETCODFOL("0066"), CNUMPAG} ) )	//-Descto IRRF Folha
						FO_DELETE(@&COBJETO)
					EndIF
					
				EndDo
			EndIF
			
			IF ( NNRSLMIN > 0 )
				NVALPENSAO := NOROUND((NVALPENSAO * NPERCPENSAO / 100),2)
			EndIF
			
			IF ( !lGravou .AND. !LCALSLLIQ .AND. (NVALPENSAO > 0) .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CPENSAO, "I"}) )
				IF ( CTIPO == "DFE" )
					NVALPENSAO := FDIFPENSAOSM( NNRSLMIN, .T., .T. )
				EndIF
				IF NVALPENSAO > 0 .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {CPENSAO, "I"})
					FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA}, {CPENSAO, NVALPENSAO, NPERCPENSAO, CNUMPAG, "V", DDATAPGTO} )
				EndIF
			EndIF
			
			IF ( (CTIPOROT == "5" .AND. CPAISLOC <> "URU" ) .OR.  (CTIPOROT == "2" .AND. !LCADPENSAO) .OR. NVALFIXO > 0 .OR. NNRSLMIN > 0 )
				NCNT1:=NCNT1+1
				Loop
			EndIF
			
			IF ( LUSARIR==.F. )
				NCNT1:=NCNT1+1
				Loop
			EndIF
			
			LCALSLBRU  := .F.
			
			IF ( !LCALSLLIQ )
				NVALPENSAO := 0
				S_CALC_PEN()
			EndIF
		EndIF
		
		NCNT1:=NCNT1+1
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava as Pensoes calculadas pelo Liquido.                           ³
	//³ cPensOUT := SUPERGETMV("MV_DIASPER",,"N")                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LEN(aPensOUT) > 0
		For nQ := 1 TO LEN(aPensOUT)
		
			If aPensOUT[nQ,2] > 0
				FO_ADD( @&COBJETO, {CCPOPD, CCPOVALOR, CCPOHORAS, CCPONPAGTO, CCPOTIPO1, CCPODATA},;
						{aPensOUT[nQ,1], aPensOUT[nQ,2], aPensOUT[nQ,3], aPensOUT[nQ,4], aPensOUT[nQ,5], aPensOUT[nQ,6]} )
			EndIf
		Next nQ
	EndIf
	
	IF (( CTIPOROT=="6" ).OR.( (CTIPOROT == "4" .AND. CTIPO == "132") ))
		
		NCNT1:=1
		
		While ( NCNT1<=LEN(ACODBENEF) )
			CPENSAO:=ACODBENEF[NCNT1,1]
			CVB131:=ACODBENEF[NCNT1,7]
			
			IF ( LEN (ACODBENEF[NCNT1]) > 16 )
				DDTFIMPG := ACODBENEF[NCNT1,18]
				DDTINIPG := ACODBENEF[NCNT1,17]
				LDTPEN:=.T.
			EndIF
			
			IF ( (EMPTY(DDTFIMPG) .OR. DDTFIMPG > DDATADE ) .AND. (!EMPTY(DDTINIPG) .AND. DDTINIPG < DDATAATE) .OR. !LDTPEN )
				
				IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO}, {CVB131, CNUMPAG} ) )
					
					NVLPRIPAR:=FO_GETVAL(@&COBJETO, CCPOVALOR)
					
					IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , {CPENSAO, CNUMPAG } ) )
						FO_SETVAL(@&COBJETO, CCPOVALOR, NOROUND(FO_GETVAL(@&COBJETO, CCPOVALOR) - NVLPRIPAR, 2 )  )
					EndIF
				EndIF
				
				IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , {CPENSAO , CNUMPAG} ) )
					IF ( FO_GETVAL(@&COBJETO, CCPOVALOR)<0 )
						FO_SETVAL(@&COBJETO, CCPOVALOR, 0 )
					EndIF
				EndIF
				
				IF ( FO_SEEK(@&COBJETO, {CCPOPD, CCPONPAGTO} , {CVB131, CNUMPAG} ) )
					FO_SETVAL(@&COBJETO, CCPOVALOR, 0)
				EndIF
			EndIF
			
			NCNT1:=NCNT1 + 1
			
			IF ( POSSRV(FO_GETVAL(@&COBJETO, CCPOPD), SRA->RA_FILIAL, "RV_TIPOCOD" ) $ "2|4" )
				NVALBASE-=FO_GETVAL(@&COBJETO, CCPOVALOR)
			EndIF
		EndDo
		
		IF ( (NVLPRIPAR > 0) .AND. !FO_SEEK(@&COBJETO, {CCPOPD, CCPOTIPO2}, {FGETCODFOL("0173"), "I"}) )
			FO_ADD(@&COBJETO, {CCPOPD, CCPOVALOR} , { FGETCODFOL("0173"), NVLPRIPAR} )
		EndIF
	EndIF
	
End Sequence
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fSeek0126 º Autor ³ Equipe IP-RH GSP   º Data ³ 09/09/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca as verbas de Liquido de Rescisao no Mesmo Mes        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus Versao 11.90                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fSeek0126(dDem, cPer, cSem)
	Local aArea     := GetArea()
	Local cQuery	:= ""
	Local nRet 		:= 0
	
	Default dDem	:= SRA->RA_DEMISSA
	Default cPer  	:= GETPERIODCALC()
	Default cSem  	:= GETNUMPGCALC()
	
	cQuery := " SELECT SRR.* FROM " + RETSQLNAME("SRG") + " SRG "
	cQuery += " INNER JOIN " + RETSQLNAME("SRR") + " SRR ON SRR.D_E_L_E_T_ = ' ' "
	cQuery += " AND RR_FILIAL = RG_FILIAL AND RR_MAT = RG_MAT "
	cQuery += " WHERE SRG.D_E_L_E_T_ = ' ' "
	cQuery += " AND RG_FILIAL = '"+ SRA->RA_FILIAL +"' "
	cQuery += " AND RG_MAT = '"+ SRA->RA_MAT +"' "
	cQuery += " AND RG_DATADEM = '"+ DTOS(dDem) +"' "
	cQuery += " AND RG_PERIODO = '"+ cPer +"' "
	cQuery += " AND RG_SEMANA < '"+ cSem +"' "
	cQuery += " AND RR_PD = '"+ fGetCodFol("0126") +"' "
	
	If Select("TRB0126") > 0
		TRB0126->(DbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB0126", .F., .T.)
	dbSelectArea("TRB0126")
	While !Eof()
		nRet += TRB0126->RR_VALOR
		dbSkip()
	EndDo
	TRB0126->( dbCloseArea() )
	RestArea( aArea )
Return(nRet)
