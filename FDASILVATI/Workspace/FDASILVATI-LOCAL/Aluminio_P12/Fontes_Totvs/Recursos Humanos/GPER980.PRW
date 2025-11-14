#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'REPORT.CH'
#INCLUDE 'GPER980.CH'

/**********************************************************************************
***********************************************************************************
***********************************************************************************
***Funcão.....: GPER980.PRW    Autor: Leandro Drumond	   :18/08/2016 		    ***
***********************************************************************************
***Descrição..: Imprime o relatório de Histórico de Afastamentos                ***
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

/*/{Protheus.doc} GPER980
	Função responsável pela impressão do relatório de Funcionários por Cargos
@author Leandro Drumond
@since 18/08/2016
@version P11
@return Nil, Valor Nulo
/*/
Function GPER980()
Local	aArea 	:= GetArea()
Local	oReport	:= Nil

oReport := ReportDef()

oReport:PrintDialog()

RestArea(aArea)	

Return Nil

/*/{Protheus.doc} ReportDef
	Define o Objeto da Classe TReport utilizado na impressão do relatório
@author Leandro Drumond
@since 18/08/2016
@version P11
@return oReport, instância da classe TReport
/*/
Static Function ReportDef()	
Local oReport	:= Nil
Local oSecFil	:= Nil
Local oSecCab	:= Nil
Local cRptTitle	:= OemToAnsi(STR0001) //"Relatório de Histórico de Afastamentos"
Local cRptDescr	:= OemToAnsi(STR0002) //"Este programa emite a Impressão do Relatório de Histórico de Afastamentos."
Local aOrderBy	:= {}
Local cNomePerg	:=	"GPER980"
Local cMyAlias	:= GetNextAlias()	

aAdd(aOrderBy, OemToAnsi(STR0003))//'1 - Filial + Matrícula'
aAdd(aOrderBy, OemToAnsi(STR0004))//'2 - Filial + Nome'
aAdd(aOrderBy, OemToAnsi(STR0005))//'3 - Filial + Centro de Custo'

AjustaSX1(cNomePerg)

Pergunte(cNomePerg,.F.)

DEFINE REPORT oReport NAME "GPER980" TITLE cRptTitle PARAMETER cNomePerg ACTION {|oReport| PrintReport(oReport,cNomePerg,cMyAlias)} DESCRIPTION cRptDescr	TOTAL IN COLUMN

DEFINE SECTION oSecFil OF oReport TITLE "Cabeçalho" 	TABLES "SRA" TOTAL IN COLUMN ORDERS aOrderBy
	DEFINE CELL NAME "RA_FILIAL" OF 	oSecFil ALIAS "SRA" SIZE Max(6,Len(xFilial("SRA")))
	DEFINE CELL NAME "RA_MAT" 	 OF 	oSecFil ALIAS "SRA" SIZE 9
	DEFINE CELL NAME "RA_NOME" 	 OF 	oSecFil ALIAS "SRA" SIZE 30
	DEFINE CELL NAME "R8_DATAINI"OF 	oSecFil ALIAS "SR8" SIZE 11
	DEFINE CELL NAME "R8_DATAFIM"OF 	oSecFil ALIAS "SR8" SIZE 11
	DEFINE CELL NAME "MOTIVO"	 OF 	oSecFil BLOCK {|| (cMyAlias)->MOTIVO + " " + FDesc("SX5","30"+(cMyAlias)->MOTIVO,"X5_DESCRI",60)} SIZE 65 TITLE STR0006//"Motivo de Afastamento"	
	DEFINE CELL NAME "RA_CC" 	 OF 	oSecFil BLOCK {|| (cMyAlias)->RA_CC + " " + (cMyAlias)->CTT_DESC01 } SIZE 40
	

DEFINE SECTION oSecCab OF oSecFil 	TITLE 'Itens' TABLES "SRA","SR8" TOTAL IN COLUMN
	DEFINE CELL NAME "RA_FILIAL" 	OF 	oSecCab ALIAS "SRA" TITLE "" SIZE Max(6,Len(xFilial("SRA")))
	DEFINE CELL NAME "RA_MAT" 	 	OF 	oSecCab ALIAS "SRA" TITLE "" SIZE 9
	DEFINE CELL NAME "RA_NOME" 	 	OF 	oSecCab ALIAS "SRA" TITLE "" SIZE 30
	DEFINE CELL NAME "R8_DATAINI" 	OF 	oSecCab ALIAS "SR8" TITLE "" SIZE 11
	DEFINE CELL NAME "R8_DATAFIM"	OF 	oSecCab ALIAS "SR8" TITLE "" SIZE 11
	DEFINE CELL NAME "MOTIVO"		OF 	oSecCab BLOCK {|| (cMyAlias)->MOTIVO + " " + FDesc("SX5","30"+(cMyAlias)->MOTIVO,"X5_DESCRI",60)} SIZE 65 TITLE ""//"Motivo de Afastamento"
	DEFINE CELL NAME "RA_CC" 	 	OF 	oSecCab BLOCK {|| (cMyAlias)->RA_CC + " " + (cMyAlias)->CTT_DESC01 } SIZE 40  TITLE ""

Return oReport

/*/{Protheus.doc} PrintReport
	Realiza a impressão do relatório
@author Leandro Drumond
@since 18/08/2016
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
Local oBreakCC		:= Nil
Local cTitFil		:= ""
Local cTitUniNeg	:= ""
Local cTitEmp		:= ""
Local cJoinCTT		:= ""
Local cCatQuery		:= ""
Local cOrder		:= ""
Local cCategoria	:= MV_PAR03
Local dDataDe		:= MV_PAR05
Local dDataAte		:= MV_PAR06
Local lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gestão Corporativa no Grupo Logado
Local cLayoutGC 	:= ''
Local nStartEmp		:= 0
Local nStartUnN		:= 0
Local nEmpLength	:= 0
Local nUnNLength	:= 0
Local nReg			:= 0
Local nOrdem		:= oSecFil:GetOrder()

If nOrdem == 1
	cOrder := "%SRA.RA_FILIAL,SRA.RA_MAT,SR8.R8_DATAINI%"
ElseIf nOrdem == 2
	cOrder := "%SRA.RA_FILIAL,SRA.RA_NOME,SR8.R8_DATAINI%"
ElseIf nOrdem == 3
	cOrder := "%SRA.RA_FILIAL,SRA.RA_CC,SRA.RA_MAT,SR8.R8_DATAINI%"
EndIf

If lCorpManage
	cLayoutGC 	:= FWSM0Layout(cEmpAnt)
	nStartEmp	:= At("E",cLayoutGC)
	nStartUnN	:= At("U",cLayoutGC)
	nEmpLength	:= Len(FWSM0Layout(cEmpAnt, 1))
	nUnNLength	:= Len(FWSM0Layout(cEmpAnt, 2))	
EndIf	

cCatQuery := ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg        
cCatQuery := "%" + cCatQuery + "%"

cJoinCTT := "%" + FWJoinFilial("CTT", "SRA") + "%"

MakeSqlExpr(cNomePerg)

BEGIN REPORT QUERY oSecFil	

	BeginSql alias cMyAlias		
		SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_CC, R8_DATAINI, R8_DATAFIM, R8_TIPO AS MOTIVO, CTT_DESC01
		FROM %table:SRA% SRA
		INNER JOIN %table:SR8% SR8 ON SR8.%notDel% AND R8_FILIAL = RA_FILIAL AND R8_MAT = RA_MAT
		LEFT JOIN %table:CTT% CTT ON CTT.%notDel% AND %exp:cJoinCTT% AND CTT_CUSTO = RA_CC
		WHERE
		SRA.RA_CATFUNC	IN	(%exp:Upper(cCatQuery)%)	AND
		SR8.R8_DATAINI >= (%exp:DtoS(dDataDe)%) AND
		SR8.R8_DATAINI <= (%exp:DtoS(dDataAte)%) AND
		SRA.%notDel%
		ORDER BY %exp:cOrder%	
	EndSql	

END REPORT QUERY oSecFil PARAM MV_PAR01, MV_PAR02, MV_PAR04

//QUEBRA CENTRO DE CUSTO
If nOrdem == 3
	DEFINE BREAK oBreakCC OF oReport WHEN {|| (cMyAlias)->RA_FILIAL + (cMyAlias)->RA_CC}
	oBreakCC:OnBreak({|x|cTitFil := STR0008 + x, oReport:ThinLine(),oSecFil:SetHeaderSection(.T.)}) //"Total de Afastamentos no Centro de Custos "
	oBreakCC:SetTotalText({||cTitFil})
	oBreakCC:SetTotalInLine(.F.)
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakCC NO END SECTION NO END REPORT	
EndIf

//QUEBRA FILIAL
DEFINE BREAK oBreakFil OF oReport WHEN {|| (cMyAlias)->RA_FILIAL }		
oBreakFil:OnBreak({|x|cTitFil := STR0007 + x, oReport:ThinLine(),oSecFil:SetHeaderSection(.T.)}) //"Total de Afastamentos na Filial "
oBreakFil:SetTotalText({||cTitFil})
oBreakFil:SetTotalInLine(.F.)
DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakFil NO END SECTION NO END REPORT

If(lCorpManage)
	
	//QUEBRA UNIDADE DE NEGÓCIO
	DEFINE BREAK oBreakUni OF oReport WHEN {|| Substr((cMyAlias)->RA_FILIAL, nStartUnN, nUnNLength) }		
	oBreakUni:OnBreak({|x|cTitUniNeg := STR0009 + x, oReport:ThinLine(),oSecFil:SetHeaderSection(.T.)}) //"Total de Afastamentos na Unidade de Negócio "
	oBreakUni:SetTotalText({||cTitUniNeg})
	oBreakUni:SetTotalInLine(.F.)
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT BREAK oBreakUni NO END SECTION NO END REPORT
	
	//QUEBRA EMPRESA
	DEFINE BREAK oBreakEmp OF oReport WHEN {|| Substr((cMyAlias)->RA_FILIAL, nStartEmp, nEmpLength) }		
	oBreakEmp:OnBreak({|x|cTitEmp := STR0010 + x, oReport:ThinLine(),oSecFil:SetHeaderSection(.T.)}) //"Total de Afastamentos na Empresa "
	oBreakEmp:SetTotalText({||cTitEmp})
	oBreakEmp:SetTotalInLine(.F.)
	DEFINE FUNCTION NAME "DA" FROM oSecCab:Cell("RA_MAT")  FUNCTION COUNT	BREAK oBreakEmp NO END SECTION NO END REPORT
		
EndIf

oSecCab:Cell("RA_FILIAL"):HIDE()
oSecCab:Cell("RA_CC"):HIDE()
oSecCab:Cell("RA_MAT"):HIDE()
oSecCab:Cell("RA_NOME"):HIDE()

oSecFil:Cell("R8_DATAINI"):HIDE()
oSecFil:Cell("R8_DATAFIM"):HIDE()
oSecFil:Cell("MOTIVO"):HIDE()

oSecCab:SetParentQuery()
oSecCab:SetParentFilter({|cParam|If((cMyAlias)->RA_FILIAL+(cMyAlias)->RA_MAT == cParam,(oSecFil:SetHeaderSection(.F.),oReport:OnPageBreak({|| oSecFil:SetHeaderSection(.T.),oSecFil:Init(), oSecFil:PrintLine()}),.T.),.F.)},{||(cMyAlias)->RA_FILIAL+(cMyAlias)->RA_MAT})
oSecFil:Print()

Return Nil

/*/{Protheus.doc} AjustaSX1
	Cria o grupo de Perguntas necessário para o funcionamento da rotina GPER950
@author Leandro Drumond
@since 18/08/2016
@version P11
@param cPerg, caractere, nome do grupo
@return Nil, valor nulo
/*/
Static Function AjustaSX1(cPerg)
Local aArea	 := SX1->(GetArea())
Local aHelp1 := {}
Local aHelp2 := {}

SX1->(DbSetOrder(1))	

If(SX1->(DbSeek(cPerg))) /*Se já existe, retorna imediatamente, evitando processamento desnecessário.*/
	Return
EndIf

aHelp1 := { "Informe a data de inicio para consulta",;
   	       " dos afastamentos. "}
   	       
aHelp2 := { "Informe a data final para consulta",;
   	       " dos afastamentos. "}

//     cGrupo cOrdem  	cPergunt                 	cPerSpa                  	cPerEng                    	cVar     	cTipo	nTamanho   					nDecimal  nPresel		cGSC	cValid       	   						cF3   		cGrpSx 	cPyme 	cVar01     	cDef01 cDefSpa1	cDefEng1	cCnt01			cDef02		cDefSpa2	cDefEng2	cDef03	cDefSpa3 	cDefEng3	cDef04	cDefSpa4 	cDefEng4 	cDef05 cDefSpa5 cDefEng5	aHelpPor 	aHelpEng	aHelpSpa	cHelp
PutSx1(cPerg	,"01"		,"Filial ?"                 ,"¿Sucursal ?"              ,"Branch ?"                 ,"MV_CH1"	,"C"	,99				,00			,00			,"R"   ,""                 					,"XM0"   	,"033"    	,"S"  	,"MV_PAR01" 	,""    ,""       	,""       	,"RA_FILIAL"  ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHFILIAL."	)
PutSx1(cPerg	,"02"		,"Matrícula ?"              ,"¿Matricula ?"             ,"Registration ?"           ,"MV_CH2"	,"C"	,99			,00			,00			,"R"   ,""                 					,"SRA"		,""       	,"S"   ,"MV_PAR02"	,""    ,""      	,""       	,"RA_MAT"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHMATRIC."	)
PutSx1(cPerg	,"03"		,"Categorias a Imprimir ?" 	,"¿Categorias a Imprimir ?"             	,"Categories to print ?"					,"MV_CH3"	,"C"	,15								,00			,00			,"G"   ,"fCategoria()"                 					,""			,""       	,"S"   ,"MV_PAR03"	,""    ,""      	,""       	,"ACDEGHIJMPST"    		,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,	,		,		,".RHCATEG."	)
PutSx1(cPerg	,"04"		,"Centro de Custo ?"   ,"¿Centro de Coste ?" ,"Cost Center?","MV_CH4"	,"C"	,99			,00			,00			,"R"   ,""                 					,"CTT"		,""       	,"S"   ,"MV_PAR04"	,""    ,""      	,""       	,"RA_CC"     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,		,		,		,".RHCCUSTO."	)
PutSx1(cPerg	,"05"		,"Data De ?"   ,"¿Fecha De ?" ,"Date From?","MV_CH5"	,"D"	,8			,00			,00			,"G"   ,""                 					,""		,""       	,"S"   ,"MV_PAR05"	,""    ,""      	,""       	,""     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp1,		,		,	)
PutSx1(cPerg	,"06"		,"Data Até ?"   ,"¿Fecha a ?" ,"Date To ?","MV_CH6"	,"D"	,8			,00			,00			,"G"   ,""                 					,""		,""       	,"S"   ,"MV_PAR06"	,""    ,""      	,""       	,""     ,""			,""			,""		 	,""		,""			,""			,""		,""			,""			,""		,""			,""		,aHelp2,		,		,	)

RestArea(aArea)
	
Return Nil