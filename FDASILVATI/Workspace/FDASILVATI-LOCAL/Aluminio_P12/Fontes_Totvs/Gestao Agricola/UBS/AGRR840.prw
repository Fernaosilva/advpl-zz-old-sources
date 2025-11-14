#INCLUDE "PROTHEUS.CH"
//#INCLUDE "AGRR840.CH"
#INCLUDE "REPORT.CH"

//--------------------------------------------------------------
/*{Protheus.doc} 
Relatorio Listagem de produção por OP e Data

@Author: Ana Laura Olegini
@Since.: 08/06/2015
@Uso...: Gestão Agricola - UBS
*/
//--------------------------------------------------------------
Function AGRR840()
	Local oReport
	Local cPerg		:= "AGRR840"
	
	Private cSec1Temp := GetNextAlias()	
           
	If FindFunction("TRepInUse") .And. TRepInUse()

		//-- PERGUNTE
		
		If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
		
		    AjustaSX1(cPerg)
		    
		EndIf
			
		If !Pergunte("AGRR840",.T.) //"AGRR840"
			Return
		EndIf

		//-------------------------
		// Interface de impressão       
		//-------------------------
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	EndIf
Return

//--------------------------------------------------------------
/*{Protheus.doc} 
Ajusta os perguntes (SX1)	

@Author: Ana Laura Olegini
@Since.: 08/06/2015
@Uso...: Gestão Agricola - UBS
*/
//--------------------------------------------------------------
Static Function AjustaSX1(cPerg)
	//*** CONTEUDO PRO ARRAY PARA CRIACAO DOS PERGUNTES 
	//X1_PERGUNT#X1_TIPO#X1_TAMANHO#X1_DECIMAL#X1_VALID#X1_F3#X1_GSC#X1_GRPSXG#X1_HELP#X1_IDFIL#X1_DEF01#X1_DEF02#X1_DEF03#X1_DEF04#X1_DEF05#X1_PICTURE#X1_CNT01
	Local aPerg := {{"Lote De:"			,'C', TamSX3("NP9_LOTE")[1]	,0,				,'NP9','G',			  ,'.AGRR8401.' ,,      ,       ,,,,"@!",},;				  				
					{"Lote Até:"		,'C', TamSX3("NP9_LOTE")[1]	,0,				,'NP9','G',			  ,'.AGRR8402.' ,,      ,       ,,,,"@!",},; 	
					{"Produto De:"		,'C', TamSX3("B5_COD")[1]	,0,				,'SB5','G',			  ,'.AGRR8403.' ,,	 	,		,,,,"@!",},; 	
					{"Produto Até:"	    ,'C', TamSX3("B5_COD")[1]	,0,				,'SB5','G',			  ,'.AGRR8404.' ,,      ,       ,,,,"@!",},;				
					{"Grupo De:"		,'C', TamSX3("B1_GRUPO")[1]	,0,				,''	  ,'G',			  ,'.AGRR8405.' ,,      ,       ,,,,"@!",},;		
					{"Grupo Até:"		,'C', TamSX3("B1_GRUPO")[1]	,0,				,''	  ,'G',			  ,'.AGRR8406.' ,,      ,       ,,,,"@!",},; 	
					{"Data De:"			,'D', 8						,0,"NaoVazio()"	,''	  ,'G',			  ,'.AGRR8407.' ,,		,		,,,,	,},; 	
					{"Data Até:"	    ,'D', 8						,0,"NaoVazio()"	,''	  ,'G',			  ,'.AGRR8408.' ,,      ,       ,,,,	,},;
					{"OP De:"			,'C', TamSX3("NP9_OP")[1]	,0,				,''	  ,'G',			  ,'.AGRR8409.' ,,		,		,,,,"@!",},; 	
					{"OP Até:"	    	,'C', TamSX3("NP9_OP")[1]	,0,				,''   ,'G',			  ,'.AGRR84010.',,      ,       ,,,,"@!",},; 
					{"TSI?"				,'N', 1						,0,				,''	  ,'C',			  ,'.AGRR84011.',,"Sim"	,"Não"	,,,,"@9",} }
							 		
	AGRCRIASX1(cPerg,aPerg)	//FUNCAO DO AGRUTIL01
Return

//--------------------------------------------------------------
/*{Protheus.doc} 
Função de definição do layout e formato do relatório	

@Return: oReport (Objeto criado com o formato do relatório)
@Author: Ana Laura Olegini
@Since.: 08/06/2015
@Uso...: Gestão Agricola - UBS
*/
//--------------------------------------------------------------
Static Function ReportDef(cPerg)
	Local oReport	:= NIL
	Local oSec1		:= NIL
	Local oSec2		:= NIL
	Local oSec3		:= NIL
	Local oFunc1	:= Nil
	

	oReport := TReport():New("AGRR840", "Listagem Produção", cPerg, {| oReport | PrintReport( oReport ) }, "Este relatório tem como objetivo imprimir os dados dos contratos de depósito/remessa conforme os paramêtros informados.")
	
	oReport:SetTotalInLine( .f. )
	oReport:SetLandScape()
	
	oSection1 := TRSection():New( oReport, "Lotes", { "NP9" } ) 
	
	// Seção 1
	TRCell():New( oSection1, "NP9_OP"		, cSec1Temp	, , , 15 )
	TRCell():New( oSection1, "NP9_PROD"		, cSec1Temp	, , , 15 )
	TRCell():New( oSection1, "NP9_QUANT"	, cSec1Temp	, , , 15 )
	
	
Return (oReport)

//--------------------------------------------------------------
/*{Protheus.doc} 
Função de definição do layout e formato do relatório	

@Param: oReport (Objeto para manipulação das seções, atributos e dados do relatório) 
@Author: Ana Laura Olegini
@Since.: 08/06/2015
@Uso...: Gestão Agricola - UBS
*/
//--------------------------------------------------------------
Static Function PrintReport(oReport)
	Local oS1	:= oReport:Section(1)

	//Cancela relatorio
	If oReport:Cancel()
		Return( Nil )
	EndIf
	
	oS1:Init()
	
	// Query do relatorio secao 1		
	cQuery := " SELECT NP9_OP, NP9_PROD, NP9_QUANT "
	cQuery +=  " FROM " + RetSqlName("NP9") + " NP9 "
	cQuery += " WHERE NP9_FILIAL 	= '"+ xFilial("NP9")+"' "
	cQuery +=   " AND NP9_LOTE = '2015060201' "
	//cQuery +=   " AND NP9.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery( cQuery ) 			
	If Select(cSec1Temp) <> 0
		(cSec1Temp)->(dbCloseArea())
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cSec1Temp, .F., .T. )
	
	dbSelectArea(cSec1Temp)
	dbGoTop()
	While .Not. (cSec1Temp)->( Eof() )
	
		oS1:PrintLine()
		
		
	
		(cSec1Temp)->( dbSkip() )
	EndDo
	oS1:Finish()	

Return (Nil)