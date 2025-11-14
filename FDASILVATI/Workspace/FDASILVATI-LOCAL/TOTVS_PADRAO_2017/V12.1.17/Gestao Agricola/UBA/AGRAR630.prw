#include "protheus.ch"
#include "report.ch"
#include "agrar630.ch"


/** {Protheus.doc} AGRAR630
Romaneio de Classificação

@param: 	Nil
@author: 	Bruna Rocio
@since: 	22/07/2015
@Uso: 		SIGAAGR - Originação de Grãos
 */
Function AGRAR630( )
 
Local aAreaAtu 	:= GetArea() 
Local oReport		:= Nil

Private cPergunta := "AGRAR630"+(SPACE(len(SX1->X1_GRUPO)-9))     
    
If FindFunction("TRepInUse") .And. TRepInUse()

	/**********************************/
	/***    Parâmetros Impressão    ***/
	/**********************************/
	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	
	    AjustaSX1()
	
	EndIf
	//Pergunte(cPergunta,.F.)
	oReport:= ReportDef()
	oReport:PrintDialog()	
	
EndIf

RestArea( aAreaAtu )
Return( Nil )

/** {Protheus.doc} ReportDef
*
@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	05/01/2014
@Uso: 		SIGAAGR - Originação de Grãos
**/

Static Function ReportDef()
Local oReport			:= Nil
Local oSection1		:= Nil
Local oSection2		:= Nil

//Chamada Relatório
oReport := TReport():New("AGRAR630", STR0001, , {| oReport | PrintReport( oReport ) }, STR0002)


//Seção 1 - Relatório
oSection1 := TRSection():New( oReport, STR0001, { "DXJ" } ) //Romaneio de Classificação
oSection1:llinebreak := .t. 
TRCell():New( oSection1, "DXJ_FILIAL"	, "DXJ")
TRCell():New( oSection1, "DXJ_CODIGO"	, "DXJ",            ,     , 10)
TRCell():New( oSection1, "DXJ_TIPO"	, "DXJ",            ,     , 10)
TRCell():New( oSection1, "DXJ_SAFRA"	, "DXJ") 
TRCell():New( oSection1, "DXJ_DATA "	, "DXJ") 
TRCell():New( oSection1, "DXJ_CODCLA"	, "DXJ") 
TRCell():New( oSection1, "DXJ_NOMCLA"	, "DXJ") 
TRCell():New( oSection1, "DXJ_CODCNJ"	, "DXJ")
TRCell():New( oSection1, "DXJ_PRDTOR"	, "DXJ")
TRCell():New( oSection1, "DXJ_LJPRO "	, "DXJ")
TRCell():New( oSection1, "DXJ_NMPDTR"	, "DXJ")
TRCell():New( oSection1, "DXJ_FAZ"	,     "DXJ") 
TRCell():New( oSection1, "DXJ_NMFAZ"	, "DXJ") 
TRCell():New( oSection1, "DXJ_STATUS "	, "DXJ")    
TRCell():New( oSection1, "DXJ_CODUNB"	, "DXJ") 
TRCell():New( oSection1, "DXJ_FRDINI"	, "DXJ")
TRCell():New( oSection1, "DXJ_FRDFIM "	, "DXJ")  

//Seção 2 - Relatório
oSection2 := TRSection():New( oReport, STR0003, { "DXK" } ) //"Itens do Romaneio de Classificação"
TRCell():New( oSection2, "DXK_ETIQ  "	, "DXK")
TRCell():New( oSection2, "DXK_FARDO "	, "DXK") 
TRCell():New( oSection2, "PRENSA    "	, " ", "Prensa", PesqPict('DXI',"DXI_PRENSA"), 06, .f.)
TRCell():New( oSection2, "DXK_DESVAR"	, "DXK", , , 20)
TRCell():New( oSection2, "DXK_TALHAO "	, "DXK") 
TRCell():New( oSection2, "DXK_CLAVIS"	, "DXK") 
TRCell():New( oSection2, "DXK_PSLIQU"	, "DXK")
TRCell():New( oSection2, "DXK_PSBRUT "	, "DXK") 

oBreak1 := TRBreak():New( oSection2, "", STR0004, .f. )//"Total -->"
TRFunction():New(oSection2:aCell[2]	, Nil, "COUNT"	, oBreak1, , , , .f., .f. )
TRFunction():New(oSection2:aCell[7]	, Nil, "SUM"		, oBreak1, , , , .f., .f. )
TRFunction():New(oSection2:aCell[8]	, Nil, "SUM"		, oBreak1, , , , .f., .f. )

Return (oReport)

/** {Protheus.doc} PrintReport

@param: 	Nil
@author: 	Bruna Fagundes Rocio
@since: 	22/07/2015
@Uso: 		SIGAAGR - Originação de Grãos
**/

Static Function PrintReport(oReport)

Local aAreaAtu	:= GetArea()
Local oS1			:= oReport:Section( 1 )
Local oS2			:= oReport:Section( 2 )
Local cUN        := ""  
Local cWhere     := ""
  
If oReport:Cancel()
	Return( Nil )
EndIf

cUN := A655GETUNB( )  

If !Funname() = "AGRA630"	

	cWhere += "  DXJ.DXJ_FILIAL >= '" + MV_PAR01 + "'"
	cWhere += " AND DXJ.DXJ_FILIAL <= '" + MV_PAR02 + "'"
	cWhere += " AND DXJ.DXJ_PRDTOR >= '" + MV_PAR03 + "'"
	cWhere += " AND DXJ.DXJ_PRDTOR <= '" + MV_PAR05 + "'"
	cWhere += " AND DXJ.DXJ_LJPRD  >= '" + MV_PAR04 + "'"
	cWhere += " AND DXJ.DXJ_LJPRD  <= '" + MV_PAR06 + "'"
	cWhere += " AND DXJ.DXJ_SAFRA  >= '" + MV_PAR07 + "'"
	cWhere += " AND DXJ.DXJ_SAFRA  <= '" + MV_PAR08 + "'"
	
	If !Empty(cUN)
		cWhere += " AND DXJ.DXJ_CODUNB = '" + cUN + "' "
	Endif
Else
	
	cWhere += "  DXJ.DXJ_FILIAL = '" + xFilial('DXJ') + "'"
	cWhere += " AND DXJ.DXJ_CODIGO = '" + DXJ->DXJ_CODIGO + "'"
	
	If !Empty(cUN)
		cWhere += " AND DXJ.DXJ_CODUNB = '" + cUN + "' "
	Endif 
Endif
	
cWhere := "%"+cWhere+"%"

oS1:BeginQuery()
oS1:Init()

BeginSql Alias "QryDXJ"
	Select DXJ.*
	FROM %Table:DXJ% DXJ
	WHERE
		DXJ.%NotDel% AND
		%exp:cWhere%
EndSql
oS1:EndQuery()

QryDXJ->(dbGoTop())

oS1:Init()
While .Not. QryDXJ->(Eof())
	
	
	oS1:Cell("DXJ_NOMCLA"):SetValue( Posicione("NNA",1,xFilial("NNA")+QryDXJ->DXJ_CODCLA,"NNA_NOME") )	
	oS1:Cell("DXJ_NMPDTR"):SetValue( Posicione("DX8",1,xFilial("DX8")+QryDXJ->(DXJ_PRDTOR+DXJ_LJPRO),"DX8_NOME") )
	oS1:Cell("DXJ_NMFAZ") :SetValue( Posicione("NN2",2,xFilial("NN2")+QryDXJ->DXJ_FAZ,"NN2_NOME") )
	
	oS1:aCell[16]:SetValue( A630FRDINI(QryDXJ->DXJ_CODIGO) ) //DXJ_FRDINI
	oS1:aCell[17]:SetValue( A630FRDFIM(QryDXJ->DXJ_CODIGO) ) //DXJ_FRDFIM
	
	oS1:PrintLine()
	
	oS2:BeginQuery()
	oS2:Init()

	BeginSql Alias "QryDXK"
		Select *
		FROM %Table:DXK% DXK
		WHERE DXK.%NotDel%
		  AND DXK.DXK_FILIAL = %exp:QryDXJ->DXJ_FILIAL%	
		  AND DXK.DXK_CODROM = %exp:QryDXJ->DXJ_CODIGO%	
	EndSQL
	oS2:EndQuery()
	
	QryDXK->(dbGoTop())
	
	oS2:Init()
	While .Not. QryDXK->(Eof())
				
		oS2:aCell[4]:SetValue( A630BRWVAR(QryDXK->DXK_SAFRA, QryDXK->DXK_CODVAR) )
		oS2:aCell[3]:SetValue( retPrensa(QryDXK->DXK_SAFRA, QryDXK->DXK_ETIQ) )	
		oS2:aCell[5]:SetValue( retTalhao(QryDXK->DXK_SAFRA, QryDXK->DXK_ETIQ) )		
				
		oS2:PrintLine()
		QryDXK->( dbSkip() )
	EndDo
	QryDXK->( dbCloseArea() )
	oS2:Finish()	
	
	QryDXJ->( dbSkip() )
EndDo
QryDXJ->( dbCloseArea() )
oS1:Finish()	

RestArea(aAreaAtu)	
	
Return (.t.)



/** {Protheus.doc} AjustaSX1
Ajusta dicionário de perguntas.

@param: 	Nil
@author: 	Bruna Rocio
@since: 	05/01/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/

Static Function AjustaSX1()
Local sAlias	:= Alias()
Local aRegs		:= {}
Local i			:= 0
Local j			:= 0

dbSelectArea( "SX1" )
dbSetOrder( 1 )

aAdd( aRegs, { cPergunta, "01", OemToAnsi(PadR("Filial de",19)+"?")	, "", "", "mv_cha", "C", TamSX3("DX8_FILIAL")[1], 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0", "" } ) //"Filial de"
aAdd( aRegs, { cPergunta, "02", OemToAnsi(PadR("Filial até",19)+"?")	, "", "", "mv_chb", "C", TamSX3("DX8_FILIAL")[1], 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "XM0", "" } ) //"Filial até"
aAdd( aRegs, { cPergunta, "03", OemToAnsi(PadR("Produtor de",19)+"?")	, "", "", "mv_chc", "C", TamSX3("DX8_CODIGO")[1], 0, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "DX8", "" } ) //"Produtor de"
aAdd( aRegs, { cPergunta, "04", OemToAnsi(PadR("Loja de",19)+"?")	    , "", "", "mv_chd", "C", TamSX3("DX8_LOJA")[1], 0, 0, "G", "", "mv_par04", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } ) //"Loja de"
aAdd( aRegs, { cPergunta, "05", OemToAnsi(PadR("Produtor até",19)+"?"), "", "", "mv_che", "C", TamSX3("DX8_CODIGO")[1], 0, 0, "G", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "DX8", "" } ) //"Produtor até"
aAdd( aRegs, { cPergunta, "06", OemToAnsi(PadR("Loja até",19)+"?")	   , "", "", "mv_chf", "C", TamSX3("DX8_LOJA")[1], 0, 0, "G", "", "mv_par06", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } ) //"Loja até"
aAdd( aRegs, { cPergunta, "07", OemToAnsi(PadR("Safra de",19)+"?")	    , "", "", "mv_chg", "C", TamSX3("NN3_SAFRA")[1], 0, 0, "G", "", "mv_par07", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NN1", "" } ) //"Safra de"
aAdd( aRegs, { cPergunta, "08", OemToAnsi(PadR("Safra até",19)+"?")	, "", "", "mv_chh", "C", TamSX3("NN3_SAFRA")[1], 0, 0, "G", "", "mv_par08", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NN1", "" } ) //"Safra até"


For i :=1 to Len( aRegs )
	If .Not. dbSeek( cPergunta + aRegs[ i, 2 ] )
		RecLock( "SX1", .t. )
		For j := 1 to FCount()
			If j <= Len( aRegs[ i ] )
				FieldPut( j, aRegs[ i, j ] )
			EndIf
		Next
		MsUnlock()
	Endif
Next

dbSelectArea( sAlias )

Return( )


/** -------------------------------------------------------------------------------------
{Protheus.doc} retPrensa
Retorno da Prensa 

@author Bruna Rocio
@since 20/07/2015
@version 1.0
-------------------------------------------------------------------------------------- **/
Static Function retPrensa(  cSafra, cEtiq  )
	Local cPrensa     := ""
	
	dbSelectArea('DXI')
	dbSetOrder(1)
	If dbSeek(xFilial('DXI') +  cSafra + cEtiq)
		
		cPrensa := DXI->DXI_PRENSA
	Endif	
	

Return ( cPrensa )

/** -------------------------------------------------------------------------------------
{Protheus.doc} retTalhao
Retorno do Talhao 

@author Bruna Rocio
@since 20/07/2015
@version 1.0
-------------------------------------------------------------------------------------- **/
Static Function retTalhao(  cSafra, cEtiq  )
	Local cTalhao     := ""
	
	dbSelectArea('DXI')
	dbSetOrder(1)
	If dbSeek(xFilial('DXI') +  cSafra + cEtiq)
	
		//DXL_FILIAL+DXL_CODIGO+DXL_SAFRA+DXL_PRDTOR+DXL_LJPRO+DXL_FAZ        
		dbSelectArea('DXL')
		dbSetOrder(1)
		If dbSeek( xFilial('DXL') + DXI->DXI_FARDAO + cSafra + DXI->DXI_PRDTOR + DXI->DXI_LJPRO + DXI->DXI_FAZ )
			cTalhao := DXL->DXL_TALHAO
		Endif
	Endif	
	
Return ( cTalhao )





