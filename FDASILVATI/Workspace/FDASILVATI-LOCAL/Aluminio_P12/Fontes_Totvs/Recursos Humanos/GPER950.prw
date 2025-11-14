#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'REPORT.CH'
#INCLUDE 'GPER950.CH'

/**********************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: GPER950.PRW    Autor: PHILIPE.POMPEU    Data:07/06/2016 		   ***
***********************************************************************************
***Descrição..: Imprime o relatório de Historico Salarial                       ***
***********************************************************************************
***Uso........:        																   ***
***********************************************************************************
***Parâmetros.:				     									            	   ***
***********************************************************************************
***Retorno....:                                                                 ***
***********************************************************************************
***					Alterações feitas desde a construção inicial       	 		   ***
***********************************************************************************
***RESPONSÁVEL.|DATA....|CÓDIGO|BREVE DESCRIÇÃO DA CORREÇÃO.....................***
***********************************************************************************
***P. Pompeu...|07/06/16|TUTJHR|Melhoria: Criação do Relatório.                 ***
**********************************************************************************/

/*/{Protheus.doc} GPER950
	Função responsável pela impressão do relatório de Histórico Salarial
@author PHILIPE.POMPEU
@since 06/06/2016
@version P11
@return Nil, Valor Nulo
/*/
Function GPER950()
	Local	aArea 	:= GetArea()
	Local	oReport:= Nil
	Private aTpsAltSal := {}
	
	oReport := ReportDef()
	
	if(oReport <> Nil)
		aTpsAltSal := gtTpAltSal()
	 
		oReport:PrintDialog()
	endIf
	
	oReport := Nil
	RestArea(aArea)	
Return Nil

/*/{Protheus.doc} ReportDef
	Define o Objeto da Classe TReport utilizado na impressão do relatório
@author PHILIPE.POMPEU
@since 06/06/2016
@version P11
@return oReport, instância da classe TReport
/*/
Static Function ReportDef()	
	Local oReport	:= Nil
	Local oSecFil	:= Nil
	Local oSecCab		:= Nil
	Local oSecItems	:= Nil
	Local cRptTitle	:= OemToAnsi(STR0001) //"Relatório de Histórico Salarial"
	Local cRptDescr	:= OemToAnsi(STR0002) //"Este programa emite a Impressão do Relatório de Histórico Salarial."
	Local aOrderBy	:= {}
	Local cNomePerg	:=	"GPER950"
	Local cMyAlias	:= GetNextAlias()	
	
	aAdd(aOrderBy, OemToAnsi(STR0003))//'1 - Matrícula + Data'
	aAdd(aOrderBy, OemToAnsi(STR0008))//'2 - Data + Matrícula'	
	
	AjustaSX1(cNomePerg)
	
	Pergunte(cNomePerg,.F.)
	
	DEFINE REPORT oReport NAME "GPER950" TITLE cRptTitle PARAMETER cNomePerg ACTION {|oReport| PrintReport(oReport,cNomePerg,cMyAlias)} DESCRIPTION cRptDescr	TOTAL IN COLUMN

	DEFINE SECTION oSecFil OF oReport TITLE cRptTitle 	TABLES "SR7" TOTAL IN COLUMN ORDERS aOrderBy 
		DEFINE CELL NAME "R7_FILIAL" 	OF 	oSecFil ALIAS "SR7"		
	
	DEFINE SECTION oSecCab OF oSecFil 	TITLE '' TABLES "SR7","SRA","SR3" TOTAL IN COLUMN
		DEFINE CELL NAME "R7_MAT" 	OF 	oSecCab ALIAS "SR7" SIZE 12
		DEFINE CELL NAME "RA_NOME" 	OF 	oSecCab ALIAS "SRA" 
		DEFINE CELL NAME "R7_DATA" 	OF 	oSecCab ALIAS "SR7"  SIZE 15
		DEFINE CELL NAME "R7_TIPO" 	OF 	oSecCab BLOCK {||GetDescTip((cMyAlias)->R7_TIPO)} ALIAS "SR7" SIZE 35
		DEFINE CELL NAME "R7_CATFUNC"	OF 	oSecCab ALIAS "SR7" SIZE 4 TITLE "Cat."
		DEFINE CELL NAME "VLRHR"			OF 	oSecCab BLOCK {||Transform((cMyAlias)->VLRHR,'@E 999.99')} TITLE OemToAnsi(STR0004)
		DEFINE CELL NAME "R3_VALOR" 	OF 	oSecCab ALIAS "SR3" SIZE 15
		DEFINE CELL NAME "R7_CARGO" 	OF 	oSecCab ALIAS "SR7"
		DEFINE CELL NAME "R7_DESCCAR" 	OF 	oSecCab ALIAS "SR7" TITLE ""
		DEFINE CELL NAME "R3_DTCDISS" 	OF 	oSecCab ALIAS "SR3" SIZE 15 
		DEFINE CELL NAME "RA_CBO" 		OF 	oSecCab ALIAS "SRA" TITLE "C.B.O"	
		
Return oReport

/*/{Protheus.doc} PrintReport
	Realiza a impressão do relatório
@author PHILIPE.POMPEU
@since 06/06/2016
@version P11
@param oReport, objeto, instância da classe TReport
@param cNomePerg, caractere, Nome do Pergunte
@param cMyAlias, caractere, Alias utilizado p/ consulta
@return nil, valor nulo
/*/
Static Function PrintReport(oReport, cNomePerg, cMyAlias)
	Local oSecFil		:= oReport:Section(1)
	Local oSecCab		:= oSecFil:Section(1)
	Local nOrderBy	:= oSecFil:GetOrder()
	Local cOrderBy	:= ''
	Local oBreakFil	:= Nil
	Local oBreakUni	:= Nil
	Local oBreakEmp	:= Nil
	Local cTitFil		:= ''
	Local cTitUniNeg	:= ''
	Local cTitEmp		:= ''
	Local cJoin		:= ""	
	Local lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gestão Corporativa no Grupo Logado
	Local cLayoutGC 	:= ''
	Local nStartEmp	:= 0
	Local nStartUnN	:= 0
	Local nEmpLength	:= 0
	Local nUnNLength	:= 0
	Local cDataDeAte	:= ''
	Local cInSitucao	:= ''
	Local cInCategor	:= ''
	Default cMyAlias	:= GetNextAlias()	
	
	If lCorpManage
		cLayoutGC 	:= FWSM0Layout(cEmpAnt)
		nStartEmp	:= At("E",cLayoutGC)
		nStartUnN	:= At("U",cLayoutGC)
		nEmpLength	:= Len(FWSM0Layout(cEmpAnt, 1))
		nUnNLength	:= Len(FWSM0Layout(cEmpAnt, 2))	
	EndIf	
	
	cJoin := "%" + FWJoinFilial("SR3", "SRA") + "%"
	
	if(nOrderBy == 1)
		cOrderBy := "%R7_FILIAL, R7_MAT, R7_DATA%"
	elseIf(nOrderBy == 2)
		cOrderBy := "%R7_FILIAL, R7_DATA, R7_MAT%"
	endIf
	
	MakeSqlExpr(cNomePerg)
	
	cDataDeAte:= "(R7_DATA BETWEEN '"+ DtoS(MV_PAR03) +"' AND '"+ DtoS(MV_PAR04) +"')"	
	 
	if(Len(MV_PAR07) > 0)		
		cInSitucao := "(RA_SITFOLH IN (" + fSqlIn(MV_PAR07,1) + "))"		 
	endIf
	MV_PAR09 := StrTran(MV_PAR09, '*')
	if(Len(MV_PAR09) > 0)		
		cInCategor := "(R7_CATFUNC IN (" + fSqlIn(MV_PAR09,1) + "))"		 
	endIf	
	
	BEGIN REPORT QUERY oSecFil	
	
		BeginSql alias cMyAlias		
			SELECT R7_FILIAL, R7_MAT, RA_NOME, R7_DATA, R7_TIPO, R7_CATFUNC, (R3_VALOR / RA_HRSMES) AS VLRHR,
			R3_VALOR, R7_CARGO, R7_DESCCAR, R3_DTCDISS
			FROM %table:SR7% SR7
			INNER JOIN %table:SRA% SRA ON(SRA.RA_FILIAL = R7_FILIAL AND SRA.%notDel% AND SRA.RA_MAT = R7_MAT)
			INNER JOIN %table:SR3% SR3 ON(%exp:cJoin% AND SR3.%notDel% AND R3_MAT = R7_MAT AND R3_DATA = R7_DATA AND R3_SEQ = R7_SEQ)
			WHERE
			SR7.%notDel%			
			ORDER BY %exp:cOrderBy%		
		EndSql	
	
	END REPORT QUERY oSecFil PARAM MV_PAR01, MV_PAR02, MV_PAR05, MV_PAR06,cDataDeAte,cInSitucao,MV_PAR08,cInCategor
	
	if(lCorpManage)
		
		//QUEBRA FILIAL
		DEFINE BREAK oBreakFil OF oReport WHEN {|| (cMyAlias)->R7_FILIAL }		
		oBreakFil:OnBreak({|x|cTitFil := OemToAnsi(STR0005) +" " + x, oReport:ThinLine()})
		oBreakFil:SetTotalText({||cTitFil})
		oBreakFil:SetTotalInLine(.T.)			
		DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("R7_MAT")  FUNCTION COUNT	BREAK oBreakFil NO END SECTION NO END REPORT		
		DEFINE FUNCTION NAME "DB" FROM oSecCab:Cell("R3_VALOR")FUNCTION SUM	BREAK oBreakFil NO END SECTION NO END REPORT
		
		//QUEBRA UNIDADE DE NEGÓCIO
		DEFINE BREAK oBreakUni OF oReport WHEN {|| Substr((cMyAlias)->R7_FILIAL, nStartUnN, nUnNLength) }		
		oBreakUni:OnBreak({|x|cTitUniNeg := OemToAnsi(STR0006) +" " + x, oReport:ThinLine()})
		oBreakUni:SetTotalText({||cTitUniNeg})
		oBreakUni:SetTotalInLine(.T.)			
		DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("R7_MAT")  FUNCTION COUNT	BREAK oBreakUni NO END SECTION NO END REPORT
		DEFINE FUNCTION NAME "DB" FROM oSecCab:Cell("R3_VALOR")FUNCTION SUM	BREAK oBreakUni NO END SECTION NO END REPORT
		
		//QUEBRA EMPRESA
		DEFINE BREAK oBreakEmp OF oReport WHEN {|| Substr((cMyAlias)->R7_FILIAL, nStartEmp, nEmpLength) }		
		oBreakEmp:OnBreak({|x|cTitEmp := OemToAnsi(STR0007) + " " + x, oReport:ThinLine()})
		oBreakEmp:SetTotalText({||cTitEmp})
		oBreakEmp:SetTotalInLine(.T.)			
		DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("R7_MAT")  FUNCTION COUNT	BREAK oBreakEmp NO END SECTION NO END REPORT
		DEFINE FUNCTION NAME "DB" FROM oSecCab:Cell("R3_VALOR")FUNCTION SUM	BREAK oBreakEmp NO END SECTION NO END REPORT
			
	Else
		DEFINE BREAK oBreakFil OF oReport WHEN {|| (cMyAlias)->R7_FILIAL }		
		oBreakFil:OnBreak({|x|cTitFil := OemToAnsi(STR0005) +" " + x, oReport:ThinLine()})
		oBreakFil:SetTotalText({||cTitFil})
		oBreakFil:SetTotalInLine(.T.)			
		DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("R7_MAT")  FUNCTION COUNT	BREAK oBreakFil NO END SECTION NO END REPORT
		DEFINE FUNCTION NAME "DB" FROM oSecCab:Cell("R3_VALOR")FUNCTION SUM	BREAK oBreakFil NO END SECTION NO END REPORT	
	endIf
	
	oSecCab:SetParentQuery()
	oSecCab:SetParentFilter({|cParam|(cMyAlias)->R7_FILIAL == cParam},{||(cMyAlias)->R7_FILIAL})
	oSecFil:Print()
Return Nil

/*/{Protheus.doc} gtTpAltSal
	Retorna um vetor com os tipos de Alteração Salarial
@author philipe.pompeu
@since 06/06/2016
@version P11
@return aReturn, vetor, contém todos os tipos de Alteração Salarial
/*/
Static Function gtTpAltSal()
	Local aArea	:= GetArea()
	Local cMyAlias:= GetNextAlias()
	Local aResult	:= {}	
	
	BeginSql alias cMyAlias
		SELECT X5_CHAVE, X5_DESCRI
		FROM %table:SX5% SX5
		WHERE X5_FILIAL = %xFilial:SX5% AND X5_TABELA = %exp:'41'% AND %notDel%		  
	EndSql
	
	while ( (cMyAlias)->(!Eof()) )		
		aAdd(aResult,{AllTrim((cMyAlias)->X5_CHAVE), AllTrim((cMyAlias)->X5_DESCRI)})		
		(cMyAlias)->(dbSkip())
	End
	(cMyAlias)->(dbCloseArea())
	
	RestArea(aArea)
Return aResult

/*/{Protheus.doc} GetDescTip
	Retorna a descrição do Tipo de Aumento
@author PHILIPE.POMPEU
@since 06/06/2016
@version P11
@param cTipo, caractere, código
@return cResult, descrição
/*/
Static Function GetDescTip(cTipo)
	Local cResult := ""
	Local nPos		:= 0
	Default cTipo := ""
	
	nPos := aScan(aTpsAltSal,{|x|x[1] == cTipo})
	
	if(nPos > 0)
		cResult := AllTrim(cTipo) + " - " + aTpsAltSal[nPos,2]
	else
		cResult := cTipo
	endIf
	
Return cResult

/*/{Protheus.doc} AjustaSX1
	Cria o grupo de Perguntas necessário para o funcionamento da rotina GPER950
@author PHILIPE.POMPEU
@since 07/06/2016
@version P11
@param cPerg, caractere, nome do grupo
@return Nil, valor nulo
/*/
Static Function AjustaSX1(cPerg)
	Local aArea	:= SX1->(GetArea())
	Local aHelp	:= {}
	Local cLastX1	:= '09' //Sempre que se criar uma nova pergunta, atualizar.
	Default cPerg := "GPER950"
	
	SX1->(DbSetOrder(1))	
	if(SX1->(DbSeek(cPerg + Space(3) + cLastX1))) /*Se já existe, retorna imediatamente, evitando processamento desnecessário.*/
		Return
	endIf
	
	aAdd(aHelp,"Informe as filiais que")
	aAdd(aHelp,"devem ser consideradas no")
	aAdd(aHelp,"filtro.")
	//     cGrupo cOrdem  	cPergunt                 	cPerSpa                  	cPerEng                    	cVar     	cTipo	nTamanho   					nDecimal  nPresel		cGSC	cValid       	   						cF3   		cGrpSx 	cPyme 	cVar01     	cDef01 cDefSpa1	cDefEng1	cCnt01			cDef02		cDefSpa2	cDefEng2	cDef03	cDefSpa3 	cDefEng3	cDef04	cDefSpa4 	cDefEng4 	cDef05 cDefSpa5 cDefEng5	aHelpPor 	aHelpEng	aHelpSpa	cHelp
	PutSx1(cPerg	,"01"		,"Filial ?"                 ,"¿Sucursal ?"              ,"Branch ?"                 ,"MV_CH1"	,"C"	,FWGETTAMFILIAL				,00			,00			,"R"   ,""                 					,"XM0"   	,"033"    	,"S"  	,"MV_PAR01" 	,""    ,""       	,""       	,"RA_FILIAL"  ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)
	
	aHelp := {}
	aAdd(aHelp,"Informe as matrículas que")
	aAdd(aHelp,"devem ser consideradas no")
	aAdd(aHelp,"filtro.")
	PutSx1(cPerg	,"02"		,"Matrícula ?"              ,"¿Matricula ?"             ,"Registration ?"           ,"MV_CH2"	,"C"	,TamSx3("RA_MAT")[1]			,00			,00			,"R"   ,""                 					,"SRA"		,""       	,"S"   ,"MV_PAR02"	,""    ,""      	,""       	,"RA_MAT"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)
	
	aHelp := {}
	aAdd(aHelp,"Informe a data inicial")
	aAdd(aHelp,"que deve ser considerada no")
	aAdd(aHelp,"filtro.")
	PutSx1(cPerg	,"03"		,"Data De?"              	,"¿Data De?"             	,"Date From?"					,"MV_CH3"	,"D"	,8								,00			,00			,"G"   ,""                 					,""			,""       	,"S"   ,"MV_PAR03"	,""    ,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)
	
	aHelp := {}
	aAdd(aHelp,"Informe a data final")
	aAdd(aHelp,"que deve ser considerada no")
	aAdd(aHelp,"filtro.")
	PutSx1(cPerg	,"04"		,"Data Até?"              		,"¿Data Até?"            ,"Date To?"					,"MV_CH4"	,"D"	,8								,00			,00			,"G"   ,""                 					,""			,""       	,"S"   ,"MV_PAR04"	,""    ,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)
	
	aHelp := {}
	aAdd(aHelp,"Informe os departamentos que")
	aAdd(aHelp,"devem ser considerados no")
	aAdd(aHelp,"filtro.")
	PutSx1(cPerg	,"05"		,"Departamento ?"              ,"¿Departamento ?"        ,"Departament?"           	,"MV_CH5"	,"C"	,TamSx3("RA_DEPTO")[1]			,00			,00			,"R"   ,""                 					,"SQB"		,""       	,"S"   ,"MV_PAR05"	,""    ,""      	,""       	,"RA_DEPTO"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)
	
	aHelp := {}
	aAdd(aHelp,"Informe os cargos que")
	aAdd(aHelp,"devem ser considerados no")
	aAdd(aHelp,"filtro.")
	PutSx1(cPerg	,"06"		,"Cargo ?"              			,"¿Cargo ?"             	 ,"Role?"           			,"MV_CH6"	,"C"	,TamSx3("R7_CARGO")[1]			,00			,00			,"R"   ,""                 					,"SRJ"		,""       	,"S"   ,"MV_PAR06"	,""    	,""      	,""       	,"R7_CARGO"	,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp		,aHelp		,aHelp		,""	)	
	PutSx1(cPerg	,"07"		,"Situação ?" 					, "?Situacion ?"			 ,"Status ?" 					,"MV_CH7" ,"C" 	,5 									,00 		,00 		,"G" 	,"fSituacao"							,""			,"" 		,"S" 	,"MV_PAR07" 	,"" 		,"" 		,"" 		,"" 			,"" 		,"" 		,""			,"" 	,"" 		,"" 		,""		,""	  		,""			,""		,"" 		,""	  	,{}	   		,{}			,{}  		,".RHSITUA." )
	PutSx1(cPerg	,"08"		,"Centro de Custo?"				,"¿Centro de Costo?"		 ,"Cost Center?"				,"MV_CH8" ,"C"	,99									,00			,00			,"R"	,""										,"CTT"		,""			,"S"	,"MV_PAR08"	,""			,""			,""			,"RA_CC"		,""			,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}			,{}			,{}			,".RHCCUSTO.")
	PutSx1(cPerg	,"09"		,"Categorias?"					,"¿Categorias?"		 	 ,"Categories?"				,"MV_CH9" ,"C"	,99									,00			,00			,"G"	,"fCategoria()"						,""			,""			,"S"	,"MV_PAR09"	,""			,""			,""			,""				,""			,""			,""			,""		,""			,""			,""		,""			,""			,""		,""			,""		,{}			,{}			,{}			,".RHCATEG.")
	
	RestArea(aArea)
Return nil