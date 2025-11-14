#INCLUDE  "PROTHEUS.CH" 
#INCLUDE  "GFPXFUN.CH" 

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
/*/{Protheus.doc} fcRoteiros()
Função que retorna os Roteiros conforme os tipos passados como parametros
@return		cRoteiros
@author	    Fabricio Amaro
@since		17/01/2014
@version	P11.8
/*/
//cTipos = Tipos de Roteiros que deseja filtrar
//cNot   = Códigos dos tipos que deseja desconsiderar
//------------------------------------------------------------------------------
Function fcRoteiros(cTipos,cNot,cRot)
	Local aArea     := GetArea()
	Local cRoteiros := ""
	Local nCont     := 0
	Default cTipos  := "1*2*7"  //FOLHA - ADIANTAMENTO - OUTROS
	Default cNot    := ""
	dbSelectArea("SRY")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		If SRY->RY_TIPO $ cTipos .AND. !(SRY->RY_CALCULO $ cNot) .AND. If( Empty(cRot), .T. , (SRY->RY_CALCULO $ cRot) )  
			cRoteiros += If(nCont>0,"/","") + SRY->RY_CALCULO
			nCont++ 
		EndIf
		dbSkip()	
	EndDo
	RestArea( aArea )
Return cRoteiros


//------------------------------------------------------------------------------
/*/{Protheus.doc} fDeleteSRC()
Apaga fisicamente os registros do SRC (Arq.Movimento Mes)
@return		Nil
@author	    Ademar Fernandes
@since		13/06/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function fDeleteSRC(cFil, cMat, cProc, cPer, cSem, cRot)

	Local cAliasSRC := InitSqlName("SRC")
	Local cQuery := ""
	
	cQuery += "DELETE FROM " + cAliasSRC + " "
	cQuery += "WHERE RC_FILIAL  = '" + cFil + "'"
	cQuery += "  AND RC_MAT     = '" + cMat + "'"
	cQuery += "  AND RC_PROCES  = '" + cProc + "'"
	cQuery += "  AND RC_PERIODO = '" + cPer  + "'" 
	cQuery += "  AND RC_SEMANA  = '" + cSem  + "'"
	cQuery += "  AND RC_ROTEIR  = '" + cRot  + "'"
			
	TcSqlExec(cQuery)
	TcRefresh(cAliasSRC)
	dbCommit()
Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} FRILRET()
Funcao que retorna os Servidores com direito a Designacoes, Exercicio Cumulativo, etc
@return		
@author	    Ademar Fernandes
@since		26/06/2014
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function FRILRET( dIni, dFim )
	Local aArea     := GetArea()
	Local cQuery	:= ""
	Local aRet 		:= {}
	
	Default dIni	:= dDataDe  // DA INICIAL DO PERIODO, CARREGADO PELA FORMULA CARGARCH
	Default dFim  	:= dDataAte // DA FINAL   DO PERIODO, CARREGADO PELA FORMULA CARGARCH

	cQuery := " SELECT * FROM " + RETSQLNAME("RIL") + " RIL "
	cQuery += " WHERE RIL_FILIAL = '"+ SRA->RA_FILIAL +"' "
	cQuery += "		AND RIL_MAT  = '"+ SRA->RA_MAT    +"' "
	cQuery += " 	AND ( RIL_INICIO <= '"+ DTOS(dFim) 	+"' AND "
	cQuery += " 		( RIL_FINAL = '"+ Space(08)  	+"' OR "
	cQuery += " 		  RIL_FINAL >= '"+ DTOS(dIni)  	+"') ) "
	cQuery += " 	AND RIL.D_E_L_E_T_ = ' ' "
	
	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
	dbSelectArea("TRB")
	While !Eof()
		Aadd(aRet,{ TRB->RIL_DESIGN, STOD(TRB->RIL_INICIO), STOD(TRB->RIL_FINAL) })
		dbSkip()
	EndDo
	TRB->( dbCloseArea() )
	RestArea( aArea )
Return(aRet)


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} fGetFalDev
Busca as Faltas e Devoluções ocorridas num período específico
Função utilizada na rotina de Fechamento, Certidão Funcional e Relatório de Progressão Funcional
@protected 
@sample		fGetFalDev(cRaFilial,cRaMat,dInicio,dFinal,aAPdFaltas,aAPdDevols,lSintetico,aTmpBru,lAnoCiv)
@param		cRaFilial	- Filial a ser pesquisada
			cRaMat		- Matrícula do Servidor a ser pesquisado
			dInicio		- Data de Início do periodo a ser pesquisado
			dFinal		- Data final do período a ser pesquisado
			aAPdFaltas	- Array das Faltas verba a verba apuradas para retornar por referência
			aAPdDevols	- Array das Devoluções verba a verba apuradas para retornar por referência
			lSintetico	- .T. = Sintético / .F. = Analítico
						  Se .T., então retorna o líquido de faltas menos devoluções.
						  Se .F., então retorna os arrays de Faltas e Devoluções.
			aTmpBru		- Array com os anos a serem pesquisados
			lAnoCiv		- .T. = Pesquisa ano civil, de 01/01 a 31/12 / .F. = Pesquisa pela data solicitada.
						  Este parâmetro respeita o dia limite, conforme parâmetro MV_VDDFADE
			dDtFim		- Data Final do Período RCH em curso
			dDtaIni		= Data Início do Período RCH em curso
@return		nLiqFal		- Se lSintetico = .T.
			{aFaltas, aDevols} - Se lSintetico = .F.
@author        Tania Bronzeri
@since         09/01/2014
@version       P11 
/*/
//---------------------------------------------------------------------------------------
Function fGetFalDev(cRaFilial,cRaMat,dInicio,dFinal,aAPdFaltas,aAPdDevols,lSintetico,aTmpBru,lAnoCiv,dDtFim,dDtaIni)
Local aFaltas		:= {}
Local aDevols		:= {}
Local nLiqFal		:= 0      

Local cPD0054	  	:= AllTrim(fGetCodFol("0054"))	//Faltas I//
Local cPD0242	  	:= AllTrim(fGetCodFol("0242"))	//Faltas II
Local cPD1364	  	:= AllTrim(fGetCodFol("1364"))	//Faltas III
Local cPD1365	  	:= AllTrim(fGetCodFol("1365"))	//Faltas IV
Local cPD0244	  	:= AllTrim(fGetCodFol("0244"))	//Dev.Faltas I
Local cPD1363	  	:= AllTrim(fGetCodFol("1363"))	//Dev.Faltas II
Local cPD1366	  	:= AllTrim(fGetCodFol("1366"))	//Dev.Faltas III
Local cPD1367	  	:= AllTrim(fGetCodFol("1367"))	//Dev.Faltas IV   
Local aPdFaltas		:= {cPD0054,cPD0242,cPD1364,cPD1365}
Local aPdDevols		:= {cPD0244,cPD1363,cPD1366,cPD1367}
Local cFalPds		:= cPD0054 + "/" + cPD0242 + "/" + cPD1364 + "/" + cPD1365
Local cDevPds		:= cPD0244 + "/" + cPD1363 + "/" + cPD1366 + "/" + cPD1367
Local uRetorno		
Local nX,nY,nValor,nQtd	:= 0

Default aAPdFaltas	:= {}
Default aAPdDevols	:= {}
Default aTmpBru     := {}
Default lSintetico	:= .F.
Default lAnoCiv		:= .T.
Default dDtFim		:= dDatabase 
Default dDtaIni		:= SRA->RA_ADMISSA

If lAnoCiv
	For nX:= 1 to Len(aTmpBru) 
		For nY:= 1 to Len(aPdFaltas)
			fBuscaAcm(aPdFaltas[nY],,cTod("01/01/"+aTmpBru[nX][1]),cTod("31/12/"+aTmpBru[nX][1]),"H",@nValor,@nQtd,NIL,.F.,.F.)
			aAdd(aFaltas,{aTmpBru[nX][1], aPdFaltas[nY], ABS(nQtd)})	//Ano, verba, quantidade de faltas
			nLiqFal += ABS(nQtd)
		Next
		For nY:= 1 to Len(aPdDevols)
			fBuscaAcm(aPdDevols[nY],,cTod("01/01/"+aTmpBru[nX][1]),cTod("31/12/"+aTmpBru[nX][1]),"H",@nValor,@nQtd,NIL,.F.,.F.)
			aAdd(aDevols,{aTmpBru[nX][1], aPdDevols[nY], ABS(nQtd)})	//Ano, verba, quantidade de devoluções
			nLiqFal -= ABS(nQtd)
		Next	
	Next                              	
	uRetorno	:= Iif(lSintetico,nLiqFal,{aFaltas, aDevols})
Else 
	aFaltas		:= fBuscaAcm(cFalPds,,dInicio,dFinal,"H",nValor,nQtd,Nil,.T.,.F.,.T.)	//Verba, Horas, Valor, Datarq (AnoMes)
	aDevols		:= fBuscaAcm(cDevPds,,dInicio,dDtFim,"H",nValor,nQtd,Nil,.T.,.F.,.T.)	//Verba, Horas, Valor, Referência (AnoMes)
	If dInicio <= dDtaFim .And. dFinal >= dDtaIni
		fTemFalMes(@aFaltas,aPdFaltas)
	EndIf
	If dInicio <= dDtaFim .And. dDtFim >= dDtaIni
		fTemDevMes(@aDevols,aPdDevols)
	EndIf
	uRetorno	:= {aFaltas, aDevols}
EndIf
	
Return uRetorno  

        
//------------------------------------------------------------------------------
/*/{Protheus.doc} fBuscaSal1()
Função que retorna o valor do Salario com base na SR3 da data passada no parametro 
@return		nSalario
@author	    Fabricio Amaro
@since		31/10/2013
@version	P11.8
/*/
// dData = Data de Referencia para a pesquisa
// cFil = Filial e cMat = Matricula <== Passar somente se a SRA não estiver posicionada na função que a chamou
// Existe no padrão a função fBuscaFunc, porém, ela retorna o valor do ultimo dia do período, 
// e não da data passada no parametro.
//------------------------------------------------------------------------------
Function fBuscaSal1(dData,cFil,cMat,lSalComis,nSubstituto)
	Local aArea     := GetArea()
	Local nSalario
	
	Default dData := dDataBase
	Default cFil  := ""
	Default cMat  := ""
	Default lSalComis  := .F.
	Default nSubstituto:= 0	//-Salario do Substituto
	
	If Empty(cFil)
		cFil  := SRA->RA_FILIAL
		cMat  := SRA->RA_MAT
	EndIf
	
	cQryTmp := " SELECT R3_VALOR,R3_CSALAR,R3_DATA,R3_SEQ,R3_TPSBCOM,R3_PERCCOM "
	cQryTmp += " FROM " + RETSQLNAME("SR3")
	cQryTmp += " WHERE R3_FILIAL 	= '" + cFil + "' "
	cQryTmp += " AND R3_MAT 		= '" + cMat + "' "
	cQryTmp += " AND R3_DATA 	    <= '"+ dtos(dData) +"' "
	cQryTmp += " AND R3_VALOR > 0 "
	cQryTmp += " AND D_E_L_E_T_ = ' ' "
	cQryTmp += " ORDER BY R3_DATA DESC, R3_SEQ DESC "
	
	//EXECUTA A SELECAO DE DADOS
	cQryTmp := ChangeQuery(cQryTmp)
	If Select("XSR3") > 0
		XSR3->(DbCloseArea())
	EndIf
	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQryTmp), 'XSR3', .F., .T. )
	If !XSR3->(Eof())
		If lSalComis .And. XSR3->R3_CSALAR > 0
			/*
			R3_TPSBCOM = 1 ( Diferenca dos Subsidios )
			R3_TPSBCOM = 2 ( Percentual sobre Subsidio do Comissionado )
			*/
			If nSubstituto > 0 .And. XSR3->R3_TPSBCOM == "2"
				nSalario := Round((XSR3->R3_CSALAR * XSR3->R3_PERCCOM / 100), MSDECIMAIS(1))
			Else
				nSalario := XSR3->R3_CSALAR
			EndIf
		Else
			nSalario := XSR3->R3_VALOR
		EndIf
	Else
		If !Empty(cFil) //Caso o Funcionáro não esteja posicionado, o parametro deve ser passado
			dbSelectArea("SRA")
			dbSetOrder(1)
			dbSeek(cFil+cMat)
		EndIf
		nSalario := SRA->RA_SALARIO
	EndIf
	XSR3->(DbCloseArea())
	RestArea( aArea )
Return nSalario


//------------------------------------------------------------------------------
/*/{Protheus.doc} CategSR7()
Função que retorna um Array com base no Histórico de Funções - SR7 e Alterações de Departamentos - SRE 
	1 - Categoria
	2 - Data inicial
	3 - Data Final
	4 - Numero de dias
	5 - Função
	6 - Cargo
	7 - Departamento (com base na SRE)
	8 - Salario (com base na SR3)
	9 - Faltas <== Quando executado pela função fPropFal()
	10 - Dev. Faltas <== Quando executado pela função fPropFal()
Parametros recebidos:
		 	[1]- cFil 		= Filial
		  	[2]- cMat 		= Matricula
		  	[3]- dIni	 	= Periodo Inicial de Pesquisa
		  	[4]- dFim	 	= Periodo Final de Pesquisa
		  	[5]- lIniMes 	= .T. Indica se deve considerar o 1o dia do mes do dIni 	| .F. Considera a mesma data 
		  	[6]- lFimMes	= .T. Indica se deve considerar o ultimo dia do mes do dFim | .F. Considera a mesma data
@return		A
@author	    Fabricio Amaro
@since		30/10/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function CategSR7(cFil,cMat,dIni,dFim,lIniMes,lFimMes)
	Local aArea     := GetArea()
	Local aPerCat	:= {}
	Local cCat  	:= ""
	Local dData 	:= Stod("")
	Local lAdmMes 	:= .F.		
	Local cFuncao	:= ""
	Local cCargo	:= ""
	Local aDepto 	:= {}

	Default cFil 	 := ""
	Default cMat 	 := ""
	Default dIni     := FirstDay(dDataBase)
	Default dFim     := LastDay(dDataBase)
	Default lIniMes  := .T.
	Default lFimMes  := .T.
	
	//Posiciona no funcionario
	dbSelectArea("SRA")
	dbSetOrder(1)
	dbSeek(cFil+cMat)
	
	//SE A COMPETENCIA NAO FOR O MESMO DA ADMISSÃO
	If !(MesAno(SRA->RA_ADMISSA) == MesAno(dIni))
	
		//PRIMEIRO PESQUISO QUAL A CATEGORIA ANTES DA DATA PARAMETRIZADA
		cQryTmp := " SELECT R7_CATFUNC,R7_FUNCAO,R7_CARGO FROM " + RETSQLNAME("SR7")
		cQryTmp += " WHERE R7_FILIAL = '" + cFil + "' "
		cQryTmp += " AND R7_MAT 	 = '" + cMat + "' "
		cQryTmp += " AND R7_DATA 	 < '" + dtos(dIni) + "' "
		cQryTmp += " AND D_E_L_E_T_ = ' ' "
		cQryTmp += " ORDER BY R7_DATA DESC, R7_SEQ DESC "
		
		//EXECUTA A SELEÇÃO DE DADOS 		
		cQryTmp := ChangeQuery(cQryTmp)
		If Select("XSR7") > 0
			XSR7->(DbCloseArea())
		EndIf
		dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQryTmp), 'XSR7', .F., .T. )
		
		If !XSR7->(Eof())
			cCat  	:= XSR7->R7_CATFUNC
			cFuncao	:= XSR7->R7_FUNCAO
			cCargo	:= XSR7->R7_CARGO
			dData 	:= If(lIniMes,firstday(dIni),dIni)		
		Else  //SE NÃO ENCONTROU NADA, PEGA A CATEGORIA ATUAL DA SRA
			cCat  	:= SRA->RA_CATFUNC
			cFuncao	:= SRA->RA_CODFUNC
			cCargo	:= SRA->RA_CARGO	
			dData 	:= If(lIniMes,FirstDay(dIni),dIni) //SRA->RA_ADMISSA
		EndIf
		XSR7->(DbCloseArea())

	Else //SE FOR O MESMO DA ADMISSÃO, PEGA A PROPRIA ADMISSÃO
		cCat  	:= SRA->RA_CATFUNC
		dData 	:= SRA->RA_ADMISSA
		cFuncao	:= SRA->RA_CODFUNC
		cCargo	:= SRA->RA_CARGO
		lAdmMes := .T.
	EndIf

	cQryTmp := " SELECT DISTINCT R7_CATFUNC,R7_DATA,R7_FUNCAO,R7_CARGO,R7_SEQ " 
	cQryTmp += " FROM " + RETSQLNAME("SR7") + " SR7 "
	cQryTmp += " WHERE R7_FILIAL = '" + cFil + "' "
	cQryTmp += " AND R7_MAT 	 = '" + cMat + "' "
	cQryTmp += " AND R7_DATA 	>= '" + dtos(dIni)  + "' "
	cQryTmp += " AND R7_DATA 	<= '" + dtos(dFim) + "' "
	cQryTmp += " AND D_E_L_E_T_ = ' ' "
	cQryTmp += " ORDER BY R7_DATA,R7_SEQ "
	
	//EXECUTA A SELEÇÃO DE DADOS 		
	cQryTmp := ChangeQuery(cQryTmp)
	If Select("XSR7") > 0
		XSR7->(DbCloseArea())
	EndIf
	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQryTmp), 'XSR7', .F., .T. )
	If !XSR7->(Eof())
		
		If !(cCat == XSR7->R7_CATFUNC)  //SE NÃO FOR DA MESMA CATEGORIA, ARMAZENA
			aDepto   := PesqSRE(dData)
			nSalario := fBuscaSal1(dData,cFil,cMat)  //NÃO FOI POSSIVEL USAR A FUNÇÃO FBUSCASAL POIS ELE RETORNA O SALARIO DO ULTIMO DIA DO PERIODO PASSADO NA DATA 
			AADD(aPerCat,{cCat,dData,stod(XSR7->R7_DATA)-1,stod(XSR7->R7_DATA) - dData,cFuncao,cCargo,aDepto[1][2],nSalario,0,0})
			cCat  	:= XSR7->R7_CATFUNC
			cFuncao	:= XSR7->R7_FUNCAO
			cCargo	:= XSR7->R7_CARGO
			dData 	:= stod(XSR7->R7_DATA)
		EndIf
		If !XSR7->(Eof())
			While !XSR7->(Eof())
				dbSkip()
				
				If !(cCat == XSR7->R7_CATFUNC)
					If Empty(XSR7->R7_DATA)
						dDataFim := If(lFimMes,LastDay(dFim),dFim)
					Else
						dDataFim := STOD(XSR7->R7_DATA) - 1
					EndIf
					
					aDepto := PesqSRE(dData)
					nSalario := fBuscaSal1(dData,cFil,cMat)  
					AADD(aPerCat,{cCat,dData,dDataFim,dDataFim - dData+1,cFuncao,cCargo,aDepto[1][2],nSalario,0,0})
					dData := dDataFim+1
				EndIf
				cCat  	:= XSR7->R7_CATFUNC
				cFuncao	:= XSR7->R7_FUNCAO
				cCargo	:= XSR7->R7_CARGO
			EndDo
		Else
			aDepto 	 := PesqSRE(dData)
			nSalario := fBuscaSal1(dData,cFil,cMat)
			dDataFim := If(lFimMes,LastDay(dFim),dFim)
			AADD(aPerCat,{cCat,dData,dDataFim,dDataFim - dData+1,cFuncao,cCargo,aDepto[1][2],nSalario,0,0})
		EndIf
	Else
		dDataFim := If(lFimMes,LastDay(dFim),dFim)
		dData	 := If( lAdmMes , dData , If(lIniMes,FirstDay(dIni),dIni) )
		aDepto 	 := PesqSRE(dData)
		nSalario := fBuscaSal1(dData,cFil,cMat)
		AADD(aPerCat,{cCat,dData,dDataFim,dDataFim - dData+1,cFuncao,cCargo,aDepto[1][2],nSalario,0,0})
	EndIf
	XSR7->(DbCloseArea())

	RestArea( aArea )
Return aPerCat


//------------------------------------------------------------------------------
/*/{Protheus.doc} fPropFal()
Função que adiciona no Array aPerCat, originado da função CategSR7, os dias de Faltas
e Devolução de Faltas, proporcionalizando conforme os dias da categoria
@return		aPerCat
@author	    Fabricio Amaro
@since		07/11/2013
@version	P11.8
/*/
//aPerCat    := Array originado na função CategSR7
//nFaltas    := Total de dias de FALTAS
//nDevFaltas := Total de dias de Devolução de Faltas
//------------------------------------------------------------------------------
Function fPropFal(aPerCat,nFaltas,nDevFaltas)
	Local i 		:= 0
	Local nDiasTot 	:= 0
	Local nFalProp	:= 0
	Local nDFalProp	:= 0
	
	Local nFalTot	:= 0
	Local nDFalTot	:= 0
	
	//Primeiro verifico o total de dias 
	For i := 1 to Len(aPerCat)
		nDiasTot += aPerCat[i][4]
	Next

	//Agora com o total de dias, efetua a proporcionalização
	For i := 1 to Len(aPerCat)
		nPerc 	 := Round( (aPerCat[i][4] / nDiasTot) * 100 , 2)
		
		//SEMPRE CALCULA A FALTA INTEIRA
		nFalProp  := Int(nFaltas    * (nPerc/100)) 
		nDFalProp := Int(nDevFaltas * (nPerc/100))

		nFalTot		+= nFalProp
		nDFalTot	+= nDFalProp
		
		If i == Len(aPerCat)  //SE FOR O ULTIMO REGISTRO, SOMA O RESTANTE DA FALTA (DECIMAIS)
			nFalProp  += nFaltas 	- nFalTot
			nDFalProp += nDevFaltas - nDFalTot 
		EndIf
		
		//ALTERA O ARRAY COM AS FALTAS E DEVOLUÇÕES
		aPerCat[i][9]  := nFalProp
		aPerCat[i][10] := nDFalProp
		
	Next
	
Return aPerCat


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} fTemFalMes
Busca as Faltas ocorridas no período corrente
@sample		fTemFalMes(aFaltas)
@param		aFaltas	- carregada com as faltas da SRC
@return		aFaltas - devolve por referência
@author		Tania Bronzeri
@since      03/04/2014
@version    P11.9 
/*/
//---------------------------------------------------------------------------------------
Function fTemFalMes(aFaltas,aPdFaltas)
Local aAreaSRC	:= GetArea()         
Local nF		:= 0
Local nIdx		:= 0
Local cKey		:= ""
Local lRotei	:= Iif(Empty(cRoteiro),.F.,.T.)
                     
If lRotei
	nIdx	:= RetOrder("SRC","RC_FILIAL+RC_PD+RC_PROCES+RC_PERIODO+RC_ROTEIR+RC_MAT")
Else
	nIdx	:= RetOrder("SRC","RC_FILIAL+RC_MAT+RC_PD+RC_ROTEIR+DTOS(RC_DATA)")
EndIf

DbSelectArea("SRC")
DbSetOrder(nIdx)	
For nF := 1 to Len(aPdFaltas)
	If lRotei
		cKey	:= SRA->RA_FILIAL + aPdFaltas[nF] + cProces + cPeriodo + cRoteiro + SRA->RA_MAT
	Else
		cKey	:= SRA->RA_FILIAL + SRA->RA_MAT + aPdFaltas[nF] 
	EndIf
	If DbSeek(cKey)
		If lRotei
			While !Eof() .And. (SRC->RC_FILIAL + SRC->RC_PD + SRC->RC_PROCES + SRC->RC_PERIODO + SRC->RC_ROTEIR + SRC->RC_MAT) = cKey
				aAdd(aFaltas, {aPdFaltas[nF],SRC->RC_HORAS,0,SRC->RC_PERIODO})
				SRC->(DbSkip())
			EndDo
		Else
			While !Eof() .And. (SRC->RC_FILIAL + SRC->RC_MAT + SRC->RC_PD) = cKey
				aAdd(aFaltas, {aPdFaltas[nF],SRC->RC_HORAS,0,SRC->RC_PERIODO})
				SRC->(DbSkip())
			EndDo
		EndIf
	EndIf	
Next nF

RestArea(aAreaSRC)   
Return Nil


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} fTemDevMes
Busca as devoluções de faltas ocorridas no período corrente
@sample		fTemDevMes(aDevols)
@param		aDevols	- carregada com as devoluções da SRC
@return		aDevols - devolve por referência
@author		Tania Bronzeri
@since      03/04/2014
@version    P11.9 
/*/
//---------------------------------------------------------------------------------------
Function fTemDevMes(aDevols,aPdDevols)
Local aAreaSRC	:= GetArea()         
Local nD		:= 0
Local nIdx		:= 0
Local cKey		:= ""
Local lRotei	:= Iif(Empty(cRoteiro),.F.,.T.)

If lRotei
	nIdx	:= RetOrder("SRC","RC_FILIAL+RC_PD+RC_PROCES+RC_PERIODO+RC_ROTEIR+RC_MAT")
Else
	nIdx	:= RetOrder("SRC","RC_FILIAL+RC_MAT+RC_PD+RC_ROTEIR+DTOS(RC_DATA)")
EndIf
    
DbSelectArea("SRC")
DbSetOrder(nIdx)	
For nD := 1 to Len(aPdDevols)
	If lRotei
		cKey	:= SRA->RA_FILIAL + aPdDevols[nD] + cProces + cPeriodo + cRoteiro + SRA->RA_MAT
	Else
		cKey	:= SRA->RA_FILIAL + SRA->RA_MAT + aPdDevols[nD] 
	EndIf
	If DbSeek(cKey)
		If lRotei
			While !Eof() .And. (SRC->RC_FILIAL + SRC->RC_PD + SRC->RC_PROCES + SRC->RC_PERIODO + SRC->RC_ROTEIR + SRC->RC_MAT) = cKey
				aAdd(aDevols, {aPdDevols[nD],SRC->RC_HORAS,0,AnoMes(SRC->RC_DTREF)})
				SRC->(DbSkip())
			EndDo
		Else
			While !Eof() .And. (SRC->RC_FILIAL + SRC->RC_MAT + SRC->RC_PD) = cKey
				aAdd(aDevols, {aPdDevols[nD],SRC->RC_HORAS,0,AnoMes(SRC->RC_DTREF)})
				SRC->(DbSkip())
			EndDo
		EndIf
	EndIf
Next nD

RestArea(aAreaSRC)   
Return Nil


//------------------------------------------------------------------------------
/*/{Protheus.doc} PesqSRE()
Função que retorna um Array com o conteúdo da Transferencia - SRE com base na data informada
Entende-se que o funcionário - SRA esteja posicionado 
	1 - Centro de Custo
	2 - Departamento
	3 - Posto
	4 - Processo
	5 - Data da Transferencia
@return		C
@author	    Fabricio Amaro
@since		30/10/2013
@version	P11.8
/*/
// dData = Data de Referencia para a pesquisa
// cFil = Filial e cMat = Matricula <== Passar somente se a SRA não estiver posicionada na função que a chamou 
//------------------------------------------------------------------------------
Function PesqSRE(dData,cFil,cMat)
	Local aArea     := GetArea()
	Local aTransf	:= {}
	
	Default dData := dDataBase
	Default cFil  := ""
	Default cMat  := ""
	
	cSelect := If( "MSSQL" $ AllTrim(Upper(TcGetDb())) .Or. AllTrim(Upper(TcGetDb())) == 'SYBASE' , " SELECT TOP 1 ", " SELECT " )
	cOracle := If( "ORACLE" $ AllTrim(Upper(TcGetDb())) , " AND ROWNUM <= 1 " , " " )
	cDB2 	:= If( "DB2" $ AllTrim(Upper(TcGetDb())) , " FETCH FIRST 1 ROWS ONLY " , " "  )
	
	cQryTmp := " "+cSelect+" RE_DATA,RE_DEPTOP,RE_CCP,RE_POSTOP,RE_PROCESP FROM " + RETSQLNAME("SRE")
	cQryTmp += " WHERE RE_FILIALP 	= '"+SRA->RA_FILIAL+"' "
	cQryTmp += " AND RE_MATP 		= '"+SRA->RA_MAT+"' "
	cQryTmp += " AND RE_DATA 	   <= '"+ dtos(dData) +"' "
	cQryTmp += " AND D_E_L_E_T_ = ' ' " + cOracle
	cQryTmp += " ORDER BY RE_DATA DESC " + cDB2 

	//EXECUTA A SELEÇÃO DE DADOS 		
	cQryTmp := ChangeQuery(cQryTmp)
	If Select("XSRE") > 0
		XSRE->(DbCloseArea())
	EndIf
	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQryTmp), 'XSRE', .F., .T. )
	If !XSRE->(Eof())
		AADD(aTransf,{XSRE->RE_CCP,XSRE->RE_DEPTOP,XSRE->RE_POSTOP,XSRE->RE_PROCESP,XSRE->RE_DATA})
	Else
		If !Empty(cFil) //Caso o Funcionáro não esteja posicionado, o parametro deve ser passado
			dbSelectArea("SRA")
			dbSetOrder(1)
			dbSeek(cFil+cMat)
		EndIf
		AADD(aTransf,{SRA->RA_CC,SRA->RA_DEPTO,SRA->RA_POSTO,SRA->RA_PROCES,SRA->RA_ADMISSA})
	EndIf
	XSRE->(DbCloseArea())
	RestArea( aArea )
Return aTransf

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fGetFolmes   ³Autor³ IP RH GSP              ³Data³18/03/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Retornar .Ano/Mes do periodo aberto                         ³
³          ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Function fGetFolmes(cFilRCH,cProcesso,cRoteiro)
Local cRet := ""
Local aPerAtual := {}

DEFAULT cFilRCH 	:= xFilial( "RCH" )
DEFAULT cProcesso	:= SRA->RA_PROCES
DEFAULT cRoteiro	:= "FOL"

fGetPerAtual( @aPerAtual,cFilRCH,cProcesso,cRoteiro )

If Len(aPerAtual) > 0
	cRet := aPerAtual[1,5]+aPerAtual[1,4] 	//RCH_ANO+RCH_MES
EndIf

Return(cRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fUsaGFP      ³Autor³ IP RH GSP              ³Data³07/07/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Verifica se utiliza o modulo de Gestao de Folha Publica     ³
³          ³ (SIGAGFP)                                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Function fUsaGFP()
If cPaisLoc == 'BRA' .and. SuperGetMv("MV_SIGAGFP", NIL, "1") == "2" // Modulo Gestao de Folha Publica 1=Nao; 2=Sim
	Return(.t.)
EndIf
Return(.f.)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fBoxGFP      ³Autor³ IP RH GSP              ³Data³07/07/2015³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Monta o X3_CBOX do campo passado como parametro            ³
³          ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Function fBoxGFP(cCampo)
Local cOpcBox	:= ''
Default cCampo 	:= ''

If alltrim(cCampo) == 'RF_STATUS'
	cOpcBox += if( fUsaGFP(), STR0001, STR0002 ) //'0=Em aquisicao;1=Ativo;2=Prescrito;3=Pago;4=Cancelado;5=Retificado' ###	'1=Ativo;2=Prescrito;3=Pago'
Endif

Return(cOpcBox)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ VerDissSRD ³ Autor ³ Marcos Pereira        ³ Data ³ 08/09/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ verifica na SRD se o funcionario possui registro no periodo    ³±±
±±³          ³ funcao executada pela formula S_VERIFDIS)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM691                                                    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function VerDissSRD()
Local aArea		:= getArea() 
Local aSRD 		:= SRD->(getArea())
Local lRet 		:= .t.
Local cPerCalc 	:= GETPERIODCALC()
Local cNumPgCal := GETNUMPGCALC()
Local cProcCalc := GetProcesCalc()

SRD->(dbsetorder(5))
If !(SRD->(dbseek( SRA->(RA_FILIAL+RA_MAT) + cProcCalc + c__Roteiro + cPerCalc + cNumPgCal )))
	lRet := .f.
EndIf

RestArea(aSRD)
RestArea(aArea)
Return(lRet)

