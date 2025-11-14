#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'REPORT.CH'
#INCLUDE 'GPER990.CH'

/*/{Protheus.doc} GPER990
 Relatório de Quadro de Férias:
 Esse relatório foi baseado no relatório RHU3300 do Logix como parte
 do projeto de Convergência 
@author philipe.pompeu
@since 24/10/2016
@version P11
@return ${return}, ${return_description}
/*/
Function GPER990()
	Local	aArea 	:= GetArea()
	Local	oReport:= Nil
		
	oReport := ReportDef()
	
	if(oReport <> Nil)	 
		oReport:PrintDialog()
	endIf
	
	oReport := Nil
	RestArea(aArea)
Return Nil

/*/{Protheus.doc} ReportDef
	Definicao do objeto TReport utilizado p/ impressao
@author philipe.pompeu
@since 28/10/2016
@version P11
@return oReport, objeto da classe TReport
/*/
Static Function ReportDef()	
	Local oReport	:= Nil	
	Local oSecCab		:= Nil	
	Local cRptTitle	:= OemToAnsi(STR0001) //"Relatório de Estabilidade"
	Local cRptDescr	:= OemToAnsi(STR0002) //"Este programa emite a Impressão do Relatório de Estabilidade."
	Local aOrderBy	:= {}
	Local cNomePerg	:=	"GPER990"
	Local cMyAlias	:= GetNextAlias()	
	
	aAdd(aOrderBy, OemToAnsi(STR0003))//'1 - Matrícula + Data'
	
	AjustaSX1(cNomePerg)

	Pergunte(cNomePerg,.F.)
	
	DEFINE REPORT oReport NAME "GPER990" TITLE cRptTitle PARAMETER cNomePerg ACTION {|oReport| PrintReport(oReport,cNomePerg,cMyAlias)} DESCRIPTION cRptDescr	/*TOTAL IN COLUMN*/
	
	DEFINE SECTION oSecCab OF oReport 	TITLE cRptTitle TABLES "SRA","SRH","SRF" /*TOTAL IN COLUMN*/ ORDERS aOrderBy
		DEFINE CELL NAME "RA_FILIAL" 	OF 	oSecCab ALIAS "SRA" Block {||(cMyAlias)->RA_FILIAL}		
		DEFINE CELL NAME "RA_MAT" 		OF 	oSecCab ALIAS "SRA" SIZE 10 Block {||(cMyAlias)->RA_MAT}
		DEFINE CELL NAME "RA_NOME" 		OF 	oSecCab ALIAS "SRA"  Block {||(cMyAlias)->RA_NOME}
		DEFINE CELL NAME "RA_ADMISSA" 	OF 	oSecCab ALIAS "SRA" SIZE 10  Block {||SToD((cMyAlias)->RA_ADMISSA)}
		DEFINE CELL NAME "TIPO" 			OF 	oSecCab SIZE 8 Block {||GetTipo((cMyAlias)->TIPO,(cMyAlias)->TABELA)} Title OemToAnsi(STR0011)
		DEFINE CELL NAME "INICIO" 		OF 	oSecCab TITLE OemToAnsi(STR0004) SIZE 10 Block {||SToD((cMyAlias)->INICIO)}
		DEFINE CELL NAME "TERMINO" 		OF 	oSecCab TITLE OemToAnsi(STR0005) SIZE 10 Block {||SToD((cMyAlias)->TERMINO)}		
		DEFINE CELL NAME "DIAS" 			OF 	oSecCab TITLE OemToAnsi(STR0006) Block {||Transform((cMyAlias)->DIAS,'@E 99.9')}
		DEFINE CELL NAME "ABONO" 		OF 	oSecCab TITLE OemToAnsi(STR0007) Block {||Transform((cMyAlias)->ABONO,'@E 99.9')}
		DEFINE CELL NAME "FALTAS" 		OF 	oSecCab TITLE OemToAnsi(STR0008) Block {||Transform((cMyAlias)->FALTAS,'@E 99.9')}
		DEFINE CELL NAME "PERC13" 		OF 	oSecCab SIZE 5 TITLE OemToAnsi('%13') Block {||Transform((cMyAlias)->PERC13,'@E 99.9')}
		
		DEFINE CELL NAME "INIFER" 		OF 	oSecCab TITLE OemToAnsi(STR0009) SIZE 10 Block {||SToD((cMyAlias)->INIFER)}
		DEFINE CELL NAME "FIMFER" 		OF 	oSecCab TITLE OemToAnsi(STR0010) SIZE 10 Block {||SToD((cMyAlias)->FIMFER)}	
		
	oReport:SetLandscape()		
	oReport:DisableOrientation()				
Return oReport

/*/{Protheus.doc} PrintReport
	Realiza a impressão do relatório
@author PHILIPE.POMPEU
@since 23/06/2016
@version P11
@param oReport, objeto, instância da classe TReport
@param cNomePerg, caractere, Nome do Pergunte
@param cMyAlias, caractere, Alias utilizado p/ consulta
@return nil, valor nulo
/*/
Static Function PrintReport(oReport, cNomePerg, cMyAlias)
	Local oSecFil	:= oReport:Section(1)
	Local nCount  := 0
	Local nDiasVenc := 0
	Local nDiasProp := 0
	Local nDiasFalta:= 0 
	Local nDiasAntec:= 0
	Local cAnoMes	:= ''
	Local dDataRef := CtoD('//')
	Local aRestBlock := {}
	Local cQuebra	:= ''
	Local dFimPerAq:= CtoD('//')
	Local aArea	:= SRF->(GetArea())
	Local lThinLine	:= .T.
	Default cMyAlias	:= GetNextAlias()	
			
	dDataRef := IIF(Type('MV_PAR04') == 'D',MV_PAR04, Date())
	
	BEGIN REPORT QUERY oSecFil
		DbUseArea(.T., "TOPCONN", TCGenQry(,,GetQuery(cNomePerg)), cMyAlias, .F., .T.)
	END REPORT QUERY oSecFil
	
	DbSelectArea(cMyAlias)
	Count To nCount
	
	oReport:SetMeter(nCount)  
	
	SRA->(dbSetOrder(1))
	nCount := 0
	(cMyAlias)->(dbGoTop())
	while ( (cMyAlias)->(!Eof()) )
		oReport:IncMeter()		
		
		if(cQuebra != (cMyAlias)->(RA_FILIAL + RA_MAT))
			cQuebra := (cMyAlias)->(RA_FILIAL + RA_MAT)
			if(nCount > 0 .And. lThinLine)
				oReport:ThinLine()
			else
				nCount++
			endIf
			oSecFil:Cell("RA_FILIAL"):Show()
			oSecFil:Cell("RA_MAT"):Show()
			oSecFil:Cell("RA_NOME"):Show()
			oSecFil:Cell("RA_ADMISSA"):Show()
		else
			oSecFil:Cell("RA_FILIAL"):Hide()
			oSecFil:Cell("RA_MAT"):Hide()
			oSecFil:Cell("RA_NOME"):Hide()
			oSecFil:Cell("RA_ADMISSA"):Hide()
		endIf		
		
		/*Caso o sistema pule um registro e mesmo ocorrendo a quebra 
		não deva imprimir uma linha(ThinLine) nova.*/
		lThinLine := .F.
		if((cMyAlias)->TABELA == 'SRH')
			oSecFil:Init()
			
			if(Len(aRestBlock) > 0)
				/*Restaura os codeblocks das celulas
				(que foram modificados por algum registro SRF).*/
				RestCells(aRestBlock, oSecFil:aCell)
			endIf
			
			oSecFil:PrintLine(.T.)
			lThinLine := .T.	
		elseIf((cMyAlias)->TABELA == 'SRF')
			dFimPerAq := StoD((cMyAlias)->INICIO)			
			dFimPerAq := fCalcFimAq(dFimPerAq)
			
			if(dFimPerAq <= dDataRef)
				
				/*Calculo dos Dias de Ferias Vencidas e a Vencer*/			
				SRF->(DbGoto((cMyAlias)->RECNO))				
				
				/*E preciso posicionar na SRA porque a funcao Calc_Fer tem dependencia.*/
				if(SRA->(dbSeek(SRF->(RF_FILIAL + RF_MAT))))
					oSecFil:Init()
					lThinLine := .T.	
					
					nDiasVenc := 0
					nDiasProp := 0
					nDiasFalta:= SRF->RF_DFALVAT 
					nDiasAntec:= SRF->RF_DFERANT 
					TabFaltas(@nDiasFalta)
					
					Calc_Fer(SRF->RF_DATABAS,dDataRef,@nDiasVenc,@nDiasProp)				
													
					if(Len(aRestBlock) == 0)				
						/*Salva os codeblocks que foram configurados no ReportDef*/
						aRestBlock := GetCelBloc(oSecFil:aCell)			
					endIf
					/*Deduz dos dias vencidos(ex. 30 dias) os dias pagos(ex. 15 dias).*/
					nDiasVenc -= nDiasAntec
					
					oSecFil:Cell("DIAS"):SetBlock({|| Transform(nDiasVenc,IIF(nDiasVenc > 99,'@E 999','@E 99.9'))})
					oSecFil:Cell("FALTAS"):SetBlock({|| Transform(nDiasFalta,IIF(nDiasFalta > 99,'@E 999','@E 99.9'))})
					
					
					oSecFil:Cell("TERMINO"):SetBlock({||dFimPerAq})
					oSecFil:Cell("TIPO"):SetBlock({||GetTipo(0, 'SRF', nDiasVenc)})		
					
					oSecFil:PrintLine(.T.)				
				endIf			
			endIf			
		endIf				
		(cMyAlias)->(dbSkip())
	EndDo
	
	RestArea(aArea)
	aSize(aRestBlock,0)
	aSize(aArea,0)
Return Nil

/*/{Protheus.doc} AjustaSX1
	Cria o grupo de Perguntas necessário para o funcionamento da rotina GPER970
@author PHILIPE.POMPEU
@since 23/06/2016
@version P11
@param cPerg, caractere, nome do grupo
@return Nil, valor nulo
/*/
Static Function AjustaSX1(cPerg)
	Local aArea	:= SX1->(GetArea())
	Local cLastX1	:= '10' //Sempre que se criar uma nova pergunta, atualizar.
	Local aHelp	:= {}
	
	SX1->(DbSetOrder(1))	
	if(SX1->(DbSeek(cPerg + Space(3) + cLastX1))) /*Se já existe, retorna imediatamente, evitando processamento desnecessário.*/
		Return
	endIf
		
	//     cGrupo cOrdem  	cPergunt                 	cPerSpa                  	cPerEng                    	cVar     	cTipo	nTamanho   					nDecimal  nPresel		cGSC	cValid       	   						cF3   		cGrpSx 	cPyme 	cVar01     	cDef01 			cDefSpa1	cDefEng1	cCnt01			cDef02		cDefSpa2	cDefEng2	cDef03	cDefSpa3 	cDefEng3	cDef04	cDefSpa4 	cDefEng4 	cDef05 cDefSpa5 cDefEng5	aHelpPor 	aHelpEng	aHelpSpa	cHelp
	PutSx1(cPerg	,"01"		,"Filial ?"                 ,"¿Sucursal ?"              ,"Branch ?"                 ,"MV_CH1"	,"C"	,FWGETTAMFILIAL				,00			,00			,"R"   ,""                 					,"XM0"   	,"033"    	,"S"  	,"MV_PAR01" 	,""    			,""       	,""       	,"RA_FILIAL"  ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHFILIAL.")	
	PutSx1(cPerg	,"02"		,"Matrícula ?"              ,"¿Matricula ?"             ,"Registration ?"           ,"MV_CH2"	,"C"	,TamSx3("RA_MAT")[1]			,00			,00			,"R"   ,""                 					,"SRA"		,""       	,"S"   ,"MV_PAR02"	,""    			,""      	,""       	,"RA_MAT"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHMATRIC.")	
	PutSx1(cPerg	,"03"		,"Data De?"              	,"¿Data De?"             	,"Date From?"					,"MV_CH3"	,"D"	,8								,00			,00			,"G"   ,""                 					,""			,""       	,"S"   ,"MV_PAR03"	,""   				,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHDTINI.")	
	PutSx1(cPerg	,"04"		,"Data Até?"              	,"¿Data Até?"            	,"Date To?"					,"MV_CH4"	,"D"	,8								,00			,00			,"G"   ,""                 					,""			,""       	,"S"   ,"MV_PAR04"	,""    			,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHDTFIM.")	
	PutSx1(cPerg	,"05"		,"Departamento ?"           ,"¿Departamento ?"        	,"Departament?"           	,"MV_CH5"	,"C"	,TamSx3("RA_DEPTO")[1]		,00			,00			,"R"   ,""                 					,"SQB"		,""       	,"S"   ,"MV_PAR05"	,""    			,""      	,""       	,"RA_DEPTO"   ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHDEPTO.")	
	PutSx1(cPerg	,"06"		,"Cargo ?"              		,"¿Cargo ?"             	 	,"Role?"           			,"MV_CH6"	,"C"	,TamSx3("R7_CARGO")[1]		,00			,00			,"R"   ,""                 					,"SRJ"		,""       	,"S"   ,"MV_PAR06"	,""    			,""      	,""       	,"RA_CARGO"	,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHFUNCD.")	
	PutSx1(cPerg	,"07"		,"Situação ?" 				, "?Situacion ?"			 	,"Status ?" 					,"MV_CH7" ,"C" 	,5 								,00 		,00 		,"G" 	,"fSituacao"							,""			,"" 		,"S" 	,"MV_PAR07" 	,"" 				,"" 		,"" 		,"" 			,"" 		,"" 		,""			,"" 	,"" 		,"" 		,""		,""	  		,""			,""		,"" 		,""	  	,{}	   	,{}		,{}  	,".RHSITUA.")
	PutSx1(cPerg	,"08"		,"Centro de Custo?"			,"¿Centro de Costo?"		 	,"Cost Center?"				,"MV_CH8" ,"C"	,99								,00			,00			,"R"	,""										,"CTT"		,""			,"S"	,"MV_PAR08"	,""					,""			,""			,"RA_CC"		,""			,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHCCUSTO.")
	PutSx1(cPerg	,"09"		,"Categorias?"				,"¿Categorias?"		 	 	,"Categories?"				,"MV_CH9" ,"C"	,99								,00			,00			,"G"	,"fCategoria()"						,""			,""			,"S"	,"MV_PAR09"	,""					,""			,""			,""				,""			,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}		,{}		,{}		,".RHCATEG.")
	
	aAdd(aHelp,'Quitadas=Apenas Férias já pagas')
	aAdd(aHelp,'Vencidas=Apenas Férias Vencidas')
	aAdd(aHelp,'Ambas=Não faz distinção e traz todas as férias')
	
	PutSx1(cPerg	,"10"		,"Tipo Férias?"				,"¿Tipo Férias?"		 	 	,"Tipo Férias?"				,"MV_CHA" ,"C"	,1								,00			,00			,"C"	,""										,""			,""			,"S"	,"MV_PAR10"	,"Vencidas"		,""			,""			,""				,"Quitadas"		,""			,""			,"Ambas"		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp	,aHelp		,"")	
	
	RestArea(aArea)
	aSize(aHelp,0)
	aHelp := Nil
	aSize(aArea,0)
	aArea := Nil	
Return nil

/*/{Protheus.doc} GetCelBloc
	Retorna todos os blocos de código de dado conjunto de células(TCell)
@author philipe.pompeu
@since 24/10/2016
@version P11
@param aCells, vetor, vetor de objetos TCell
@return aBlocks, vetor com os codeblocks executados 
/*/
Static Function GetCelBloc(aCells)
	Local aBlocks := {}	
	aEval(aCells, {|x| aAdd(aBlocks,{x:cName,x:uValue})})	
Return aBlocks

/*/{Protheus.doc} RestCells
 Dados os codeblocks <aBlocks> restaura os seus valores em <aCells>
@author PHILIPE.POMPEU
@since 24/10/2016
@version P11
@param aBlocks, vetor, vetor retornado pela função <GetCelBloc>
@param aCells, vetor, vetor com objetos TCell
@return Nil, valor nulo
/*/
Static Function RestCells(aBlocks, aCells)
	Local nI := 0
	Local nPos:= 0
	
	for nI:= 1 to Len(aCells)
		nPos := aScan(aBlocks,{|x|x[1] == aCells[nI]:cName})		
		if(nPos > 0 .And. (aCells[nI]:uValue != aBlocks[nPos,2]))
			aCells[nI]:uValue := aBlocks[nPos,2]
		endIf
	next nI
Return

/*/{Protheus.doc} GetQuery
	Funcao responsavel pelo retorno da consulta utilizada pelo relatorio.
	Separei a geracao da consulta numa funcao por ser uma consulta complexa,
	iria poluir demais a funcao responsavel pela impressao propriamente dita do
	relatorio.
@author PHILIPE.POMPEU
@since 28/10/2016
@version P11
@param cNomePerg, caracter, nome da pergunta
@return cQuery, consulta SQL
/*/
Static Function GetQuery(cNomePerg)
	Local cQuery := ''
	Local cWhere := ''
	Local aFiltros:={}
	Local cOrderBy	:= "RA_FILIAL,RA_MAT, TABELA DESC, INICIO"
	Local cDatasSRF	:= ''
	Local cDatasSRH	:= ''
	Local dDtAte := dDtDe := CtoD('//')	
	Local nI := 0
	Local cParam := ''
	Local nTipo := 3
	
	/*Gera expressoes SQL.*/
	MakeSqlExpr(cNomePerg)
	for nI:= 1 to 10
		cParam := StrZero(nI,2)
		Do Case
			Case (nI == 3) /*Data De*/
				dDtDe := MV_PAR03
			Case (nI == 4) /*Data Até*/
				dDtAte:= MV_PAR04 
			Case (nI == 7) /*Situações*/
				aAdd(aFiltros,"(RA_SITFOLH IN (" + fSqlIn(MV_PAR07,1) + "))")
			Case (nI == 9) /*Categorias*/
				MV_PAR09 := StrTran(MV_PAR09, '*')
				aAdd(aFiltros,"(RA_CATFUNC IN (" + fSqlIn(MV_PAR09,1) + "))")
			Case (nI == 10) /*Tipos das Férias*/
				nTipo := MV_PAR10
			OtherWise /*Todos os demais...*/
				if(Len(AllTrim(&('MV_PAR' + cParam ))) > 0)
					aAdd(aFiltros,&('MV_PAR' + cParam ))				
				endIf	
		EndCase
	next nI
		
	for nI:= 1 to Len(aFiltros)
		if(nI == 1)
			cWhere := ' WHERE '		
		endIf
		cWhere += aFiltros[nI]
		if(nI < Len(aFiltros))
			cWhere += ' AND '	
		endIf	
	next nI		
	
	/*Se for diferente de APENAS vencidas!*/
	if(nTipo != 1)
		cQuery += "SELECT RA_FILIAL,RA_MAT, 'SRH' AS TABELA,RA_NOME, RA_ADMISSA,RH_DATABAS AS INICIO,RH_DBASEAT AS TERMINO, " 
		cQuery += "RH_DFERIAS AS DIAS,RH_DABONPE AS ABONO, RH_DFALTAS AS FALTAS, RH_DATAINI AS INIFER,RH_DATAFIM AS FIMFER, SRH.R_E_C_N_O_ AS RECNO "
		
		cQuery +=', ' + QryFerDob() + ' AS TIPO, RH_PERC13S AS PERC13 '
		
		cQuery += "FROM " + RetSqlName("SRA") + " SRA "
		cQuery += "INNER JOIN "+ RetSqlName("SRH") + " SRH ON(RH_FILIAL = RA_FILIAL AND RH_MAT = RA_MAT AND SRH.D_E_L_E_T_ = '')"
		if(!Empty(cWhere))		
			cQuery += cWhere
			if(!Empty(dDtDe) .And. !Empty(dDtAte))		
				cQuery += " AND (RH_DBASEAT  BETWEEN '"+ DtoS(dDtDe) +"' AND '"+ DtoS(dDtAte) +"')"
			endIf
		endIf		
	endIf
	
	/*Apenas se for AMBAS*/
	if(nTipo == 3)		
		cQuery += " UNION "	
	endIf
	
	/*Se for diferente de APENAS quitadas.*/
	if(nTipo != 2)		
		cQuery += " SELECT RA_FILIAL,RA_MAT, 'SRF' AS TABELA, RA_NOME, RA_ADMISSA,RF_DATABAS AS INICIO,'' AS TERMINO, " 
		cQuery += " 0 AS DIAS,0 AS ABONO, 0 AS FALTAS, '' AS INIFER,'' AS FIMFER, SRF.R_E_C_N_O_ AS RECNO, 0 as TIPO"
		cQuery += " , RF_PERC13S AS PERC13" 
		cQuery += " FROM "+ RetSqlName("SRA")+" SRA "
		cQuery += " INNER JOIN "+ RetSqlName("SRF")+" SRF ON(RF_FILIAL = RA_FILIAL AND RF_MAT = RA_MAT AND SRF.D_E_L_E_T_ = '')"
		if(!Empty(cWhere))		
			cQuery += cWhere			
		endIf
	endIf
		
	cQuery += " ORDER BY " + cOrderBy
		
	cQuery	:= ChangeQuery(cQuery)
Return cQuery

/*/{Protheus.doc} QryFerDob
	Retorna a consulta utilizada para saber se ha ferias dobradas na <SRR>
	de determinado registro da <SRH>
@author PHILIPE.POMPEU
@since 28/10/2016
@version P11
@return ${return}, ${return_description}
/*/
Static Function QryFerDob()
	Local cSubQuery := ''
	Local cRVFerDob := ''
	
	if(Type('aCodFol') == 'U' .Or. !Len(aCodFol) > 0)
		Private aCodFol := {}
		fp_CodFol( @aCodFol , xFilial("SRV"), .F., .F. )
	endIf
		
	/*Obtem o código da verba cujo identificador é de Férias em Dobro*/
	cRVFerDob := aCodFol[224,1]
	cSubQuery := "(SELECT COUNT(RR_PD) "
	cSubQuery += "FROM " + RetSqlName('SRR') + " SRR WHERE "
	cSubQuery += "RR_FILIAL = RH_FILIAL AND RR_MAT = RH_MAT AND SRR.D_E_L_E_T_ = ' '"
	cSubQuery += "AND RR_TIPO3 = 'F' AND RR_DATA = RH_DTRECIB AND RR_PD ='"+cRVFerDob+"')"  

Return cSubQuery

/*/{Protheus.doc} GetTipo
	Funcao retorna uma descricao para o tipo de ferias(QUITADA, VENCIDA ou à Vencer)
@author philipe.pompeu
@since 28/10/2016
@version P11
@param nFerDobro, numérico, >0 significa que há ferias em dobro
@param cTabela, caractere, SRF(Periodo Aquisitivo atual) ou SRH(Periodos aquisitivos fechados)
@param nDiasVenc, numérico, numero de dias vencidos
@return cResult, descricao do tipo
/*/
Static Function GetTipo(nFerDobro, cTabela, nDiasVenc)
	Local cResult := ''
	Default nDiasVenc := 0
	Default nFerDobro := 0
	
	if(cTabela == 'SRH')
		if(nFerDobro > 0)
			cResult := OemToAnsi(STR0012) /*DOBRO*/
		else
			cResult := OemToAnsi(STR0015)//NORMAL
		endIf
	elseIf(cTabela == 'SRF')
		if(nDiasVenc > 0)
			cResult := OemToAnsi(STR0013)//VENCIDA
		else
			cResult := OemToAnsi(STR0014)//À VENCER
		endIf
	endIf
Return cResult