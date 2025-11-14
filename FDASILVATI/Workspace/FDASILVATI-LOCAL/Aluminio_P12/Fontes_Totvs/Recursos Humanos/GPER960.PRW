#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'REPORT.CH'
#INCLUDE 'GPER960.CH'

/**********************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: GPER960.PRW    Autor: Leandro Drumond	   :17/06/2016 		    ***
***********************************************************************************
***Descrição..: Imprime o relatório de Funconário por Cargos                    ***
***********************************************************************************
***Parâmetros.:				    								                ***
***********************************************************************************
***Retorno....:                                                                 ***
***********************************************************************************
***					Alterações feitas desde a construção inicial       	 	    ***
***********************************************************************************
***RESPONSÁVEL.|DATA....|CÓDIGO|BREVE DESCRIÇÃO DA CORREÇÃO.....................***
***********************************************************************************
***         ...|        |      |                                                ***
**********************************************************************************/

/*/{Protheus.doc} GPER960
	Função responsável pela impressão do relatório de Funcionários por Cargos
@author Leandro Drumond
@since 17/06/2016
@version P11
@return Nil, Valor Nulo
/*/
Function GPER960()
Local	aArea 	:= GetArea()
Local	oReport	:= Nil

oReport := ReportDef()

oReport:PrintDialog()

RestArea(aArea)	

Return Nil

/*/{Protheus.doc} ReportDef
	Define o Objeto da Classe TReport utilizado na impressão do relatório
@author Leandro Drumond
@since 16/06/2016
@version P11
@return oReport, instância da classe TReport
/*/
Static Function ReportDef()	
Local oReport	:= Nil
Local oSecFil	:= Nil
Local oSecCab	:= Nil
Local oSecItems	:= Nil
Local cRptTitle	:= OemToAnsi(STR0001) //"Relatório de Funcionários por Cargo"
Local cRptDescr	:= OemToAnsi(STR0002) //"Este programa emite a Impressão do Relatório de Funcionários por Cargo."
Local aOrderBy	:= {}
Local cNomePerg	:=	"GPER960"
Local cMyAlias	:= GetNextAlias()	

aAdd(aOrderBy, OemToAnsi(STR0015))//'1 - Filial + Cargo'
aAdd(aOrderBy, OemToAnsi(STR0004))//'2 - Filial + Nome'
aAdd(aOrderBy, OemToAnsi(STR0013))//'3 - Filial + Matrícula'
aAdd(aOrderBy, OemToAnsi(STR0003))//'4 - Cargo + Filial'
aAdd(aOrderBy, OemToAnsi(STR0016))//'5 - Filial + Centro de Custo'

AjustaSX1(cNomePerg)

Pergunte(cNomePerg,.F.)

DEFINE REPORT oReport NAME "GPER960" TITLE cRptTitle PARAMETER cNomePerg ACTION {|oReport| PrintReport(oReport,cNomePerg,cMyAlias)} DESCRIPTION cRptDescr	TOTAL IN COLUMN

DEFINE SECTION oSecFil OF oReport TITLE cRptTitle 	TABLES "SRA" TOTAL IN COLUMN ORDERS aOrderBy 
	DEFINE CELL NAME "RA_FILIAL" 	OF 	oSecFil ALIAS "SRA"		

DEFINE SECTION oSecCab OF oSecFil 	TITLE '' TABLES "SRA","SR3","SQ3" TOTAL IN COLUMN
	DEFINE CELL NAME "RA_MAT" 		OF 	oSecCab ALIAS "SRA" SIZE 10
	DEFINE CELL NAME "RA_NOME" 		OF 	oSecCab ALIAS "SRA"
	DEFINE CELL NAME "RA_CATFUNC"	OF 	oSecCab ALIAS "SRA" SIZE 6 TITLE STR0005 //"Categ."
	DEFINE CELL NAME "RA_ADMISSA"	OF 	oSecCab ALIAS "SRA" SIZE 10 TITLE STR0022 //"Admissão"
	DEFINE CELL NAME "RA_CARGO"		OF 	oSecCab ALIAS "SRA"
	DEFINE CELL NAME "Q3_DESCSUM" 	OF 	oSecCab ALIAS "SQ3" SIZE 25 TITLE ""
	DEFINE CELL NAME "RJ_CODCBO"	OF 	oSecCab ALIAS "SRJ" TITLE STR0006 //"C.B.O"
	DEFINE CELL NAME "RA_CC" 		OF 	oSecCab ALIAS "SRA" SIZE MAX(10,TamSx3("RA_CC")[1]) TITLE STR0023 //"C. Custo"
	DEFINE CELL NAME "CTT_DESC01" 	OF 	oSecCab ALIAS "CTT" SIZE 25 TITLE ""
	DEFINE CELL NAME "VALANT" 		OF 	oSecCab BLOCK {||Transform((cMyAlias)->VALANT,'@E 999,999.99')} SIZE 10 TITLE STR0007 //"Sal. Ant."
	DEFINE CELL NAME "VLRHR"		OF 	oSecCab BLOCK {||Transform((cMyAlias)->VLRHR,'@E 999.99')} SIZE 9 TITLE STR0008 //Sal. Hora
	DEFINE CELL NAME "RA_SALARIO" 	OF 	oSecCab ALIAS "SRA" SIZE 11 TITLE STR0009 //"Sal. Atual"
		
Return oReport

/*/{Protheus.doc} PrintReport
	Realiza a impressão do relatório
@author Leandro Drumond
@since 17/06/2016
@version P11
@param oReport, objeto, instância da classe TReport
@param cNomePerg, caractere, Nome do Pergunte
@param cMyAlias, caractere, Alias utilizado p/ consulta
@return nil, valor nulo
/*/
Static Function PrintReport(oReport, cNomePerg, cMyAlias)
Local oSecFil		:= oReport:Section(1)
Local oSecCab		:= oSecFil:Section(1)
Local oBreakFil		:= Nil
Local oBreakUni		:= Nil
Local oBreakEmp		:= Nil
Local oBreakSQ3		:= Nil
Local oBreakCC		:= Nil
Local oBreakSQB		:= Nil
Local oBreakRCJ		:= Nil
Local cTitFil		:= ""
Local cTitUniNeg	:= ""
Local cTitEmp		:= ""
Local cJoinSQ3		:= ""
Local cJoinCTT		:= ""
Local cJoinSRJ		:= ""
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cOrder		:= ""
Local cSituacao		:= MV_PAR03
Local cCategoria	:= MV_PAR04	
Local lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gestão Corporativa no Grupo Logado
Local cLayoutGC 	:= ''
Local nStartEmp		:= 0
Local nStartUnN		:= 0
Local nEmpLength	:= 0
Local nUnNLength	:= 0
Local nReg			:= 0
Local nOrdem		:= oSecFil:GetOrder()

If nOrdem == 1
	cOrder := "%SRA.RA_FILIAL,SRA.RA_CARGO,SRA.RA_MAT%"
ElseIf nOrdem == 2
	cOrder := "%SRA.RA_FILIAL,SRA.RA_NOME%"
ElseIf nOrdem == 3
	cOrder := "%SRA.RA_FILIAL,SRA.RA_MAT%"
ElseIf nOrdem == 4
	cOrder := "%SRA.RA_CARGO,SRA.RA_FILIAL,SRA.RA_MAT%"
ElseIf nOrdem == 5
	cOrder := "%SRA.RA_FILIAL,SRA.RA_CC,SRA.RA_MAT%"
EndIf

If lCorpManage
	cLayoutGC 	:= FWSM0Layout(cEmpAnt)
	nStartEmp	:= At("E",cLayoutGC)
	nStartUnN	:= At("U",cLayoutGC)
	nEmpLength	:= Len(FWSM0Layout(cEmpAnt, 1))
	nUnNLength	:= Len(FWSM0Layout(cEmpAnt, 2))	
EndIf	

cJoinSQ3 := "%" + FWJoinFilial("SQ3", "SRA") + "%"
cJoinCTT := "%" + FWJoinFilial("CTT", "SRA") + "%"
cJoinSRJ := "%" + FWJoinFilial("SRJ", "SRA") + "%"

cSitQuery := ""
For nReg:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Endif
Next nReg        
cSitQuery := "%" + cSitQuery + "%"

cCatQuery := ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg        
cCatQuery := "%" + cCatQuery + "%"

MakeSqlExpr(cNomePerg)

BEGIN REPORT QUERY oSecFil	

	BeginSql alias cMyAlias		
		SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_ADMISSA, RA_CATFUNC, (RA_SALARIO / RA_HRSMES) AS VLRHR, RJ_CODCBO,
		MAX(R3_VALOR) AS VALANT, RA_CARGO, RA_SALARIO, Q3_DESCSUM, RA_CC, CTT_DESC01
		FROM %table:SRA% SRA
		LEFT JOIN %table:SR3% SR3 ON SR3.%notDel% AND R3_FILIAL = RA_FILIAL AND R3_MAT = RA_MAT AND R3_VALOR < RA_SALARIO
		LEFT JOIN %table:SQ3% SQ3 ON SQ3.%notDel% AND %exp:cJoinSQ3% AND Q3_CARGO = RA_CARGO
		LEFT JOIN %table:CTT% CTT ON CTT.%notDel% AND %exp:cJoinCTT% AND CTT_CUSTO = RA_CC
		LEFT JOIN %table:SRJ% SRJ ON SRJ.%notDel% AND %exp:cJoinSRJ% AND RJ_FUNCAO = RA_CODFUNC
		WHERE
		SRA.RA_SITFOLH	IN	(%exp:Upper(cSitQuery)%) 	AND
		SRA.RA_CATFUNC	IN	(%exp:Upper(cCatQuery)%)	AND
		SRA.%notDel%
		GROUP BY RA_FILIAL, RA_MAT, RA_NOME, RA_ADMISSA, RA_CATFUNC, RA_CARGO, Q3_DESCSUM, RA_SALARIO, RA_HRSMES, RA_CC, CTT_DESC01, RJ_CODCBO
		ORDER BY %exp:cOrder%	
	EndSql	

END REPORT QUERY oSecFil PARAM MV_PAR01, MV_PAR02, MV_PAR05, MV_PAR06

//QUEBRA CARGOS
If nOrdem == 1 .or. nOrdem == 4
	If nOrdem == 1
		DEFINE BREAK oBreakSQ3 OF oReport WHEN {|| (cMyAlias)->RA_FILIAL + (cMyAlias)->RA_CARGO }
	Else
		DEFINE BREAK oBreakSQ3 OF oReport WHEN {|| (cMyAlias)->RA_CARGO + (cMyAlias)->RA_FILIAL }
	EndIf		
	oBreakSQ3:OnBreak({|x|cTitFil := OemToAnsi(STR0014), oReport:ThinLine()})
	oBreakSQ3:SetTotalText({||cTitFil})
	oBreakSQ3:SetTotalInLine(.F.)			
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakSQ3 NO END SECTION NO END REPORT
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_SALARIO")  FUNCTION SUM BREAK oBreakSQ3 NO END SECTION NO END REPORT
EndIf

//QUEBRA CENTRO DE CUSTO
If nOrdem == 5
	DEFINE BREAK oBreakCC OF oReport WHEN {|| (cMyAlias)->RA_FILIAL + (cMyAlias)->RA_CC}		
	oBreakCC:OnBreak({|x|cTitFil := OemToAnsi(STR0019), oReport:ThinLine()})
	oBreakCC:SetTotalText({||cTitFil})
	oBreakCC:SetTotalInLine(.F.)			
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakCC NO END SECTION NO END REPORT
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_SALARIO")  FUNCTION SUM BREAK oBreakCC NO END SECTION NO END REPORT
EndIf

//QUEBRA FILIAL
DEFINE BREAK oBreakFil OF oReport WHEN {|| (cMyAlias)->RA_FILIAL }		
oBreakFil:OnBreak({|x|cTitFil := OemToAnsi(STR0010) +" " + x, oReport:ThinLine()})
oBreakFil:SetTotalText({||cTitFil})
oBreakFil:SetTotalInLine(.F.)			
DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakFil NO END SECTION NO END REPORT
DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_SALARIO")  FUNCTION SUM BREAK oBreakFil NO END SECTION NO END REPORT

If(lCorpManage)
	
	//QUEBRA UNIDADE DE NEGÓCIO
	DEFINE BREAK oBreakUni OF oReport WHEN {|| Substr((cMyAlias)->RA_FILIAL, nStartUnN, nUnNLength) }		
	oBreakUni:OnBreak({|x|cTitUniNeg := OemToAnsi(STR0011) +" " + x, oReport:ThinLine()})
	oBreakUni:SetTotalText({||cTitUniNeg})
	oBreakUni:SetTotalInLine(.T.)			
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakUni NO END SECTION NO END REPORT
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_SALARIO")  FUNCTION SUM BREAK oBreakUni NO END SECTION NO END REPORT
	
	//QUEBRA EMPRESA
	DEFINE BREAK oBreakEmp OF oReport WHEN {|| Substr((cMyAlias)->RA_FILIAL, nStartEmp, nEmpLength) }		
	oBreakEmp:OnBreak({|x|cTitEmp := OemToAnsi(STR0012) + " " + x, oReport:ThinLine()})
	oBreakEmp:SetTotalText({||cTitEmp})
	oBreakEmp:SetTotalInLine(.T.)			
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT	BREAK oBreakEmp NO END SECTION NO END REPORT
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_SALARIO")  FUNCTION SUM BREAK oBreakEmp NO END SECTION NO END REPORT
		
EndIf

oSecCab:SetParentQuery()
oSecCab:SetParentFilter({|cParam|(cMyAlias)->RA_FILIAL == cParam},{||(cMyAlias)->RA_FILIAL})
oSecFil:Print()

Return Nil

/*/{Protheus.doc} AjustaSX1
	Cria o grupo de Perguntas necessário para o funcionamento da rotina GPER950
@author Leandro Drumond
@since 17/06/2016
@version P11
@param cPerg, caractere, nome do grupo
@return Nil, valor nulo
/*/
Static Function AjustaSX1(cPerg)
Local aArea	:= SX1->(GetArea())

SX1->(DbSetOrder(1))	

If(SX1->(DbSeek(cPerg))) /*Se já existe, retorna imediatamente, evitando processamento desnecessário.*/
	Return
EndIf

//     cGrupo cOrdem  	cPergunt                 	cPerSpa                  	cPerEng                    	cVar     	cTipo	nTamanho   					nDecimal  nPresel		cGSC	cValid       	   						cF3   		cGrpSx 	cPyme 	cVar01     	cDef01 cDefSpa1	cDefEng1	cCnt01			cDef02		cDefSpa2	cDefEng2	cDef03	cDefSpa3 	cDefEng3	cDef04	cDefSpa4 	cDefEng4 	cDef05 cDefSpa5 cDefEng5	aHelpPor 	aHelpEng	aHelpSpa	cHelp
PutSx1(cPerg	,"01"		,"Filial ?"                 ,"¿Sucursal ?"              ,"Branch ?"                 ,"MV_CH1"	,"C"	,99				,00			,00			,"R"   ,""                 					,"XM0"   	,"033"    	,"S"  	,"MV_PAR01" 	,""    ,""       	,""       	,"RA_FILIAL"  ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHFILIAL."	)

PutSx1(cPerg	,"02"		,"Matrícula ?"              ,"¿Matricula ?"             ,"Registration ?"           ,"MV_CH2"	,"C"	,99			,00			,00			,"R"   ,""                 					,"SRA"		,""       	,"S"   ,"MV_PAR02"	,""    ,""      	,""       	,"RA_MAT"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHMATRIC."	)

PutSx1(cPerg	,"03"		,"Situações a Imprimir ?"              		,"¿Situaciones p/ Imprimir ?"            ,"Statuses to print ?"					,"MV_CH3"	,"C"	,5								,00			,00			,"G"   ,"fSituacao()"                 					,""			,""       	,"S"   ,"MV_PAR03"	,""    ,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHSITUA."	)

PutSx1(cPerg	,"04"		,"Categorias a Imprimir ?"              	,"¿Categorias a Imprimir ?"             	,"Categories to print ?"					,"MV_CH4"	,"C"	,15								,00			,00			,"G"   ,"fCategoria()"                 					,""			,""       	,"S"   ,"MV_PAR04"	,""    ,""      	,""       	,""    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,	,		,		,".RHCATEG."	)

PutSx1(cPerg	,"05"		,"Cargo ?"              ,"¿Cargo ?"        ,"Cargo?"           	,"MV_CH5"	,"C"	,99			,00			,00			,"R"   ,""                 					,"SQ3"		,""       	,"S"   ,"MV_PAR05"	,""    ,""      	,""       	,"RA_CARGO"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHCARGO."	)

PutSx1(cPerg	,"06"		,"Centro de Custo ?"   ,"¿Centro de Custo ?" ,"Centro de Custo?","MV_CH6"	,"C"	,99			,00			,00			,"R"   ,""                 					,"CTT"		,""       	,"S"   ,"MV_PAR06"	,""    ,""      	,""       	,"RA_CC"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHCCUSTO."	)

RestArea(aArea)
	
Return Nil