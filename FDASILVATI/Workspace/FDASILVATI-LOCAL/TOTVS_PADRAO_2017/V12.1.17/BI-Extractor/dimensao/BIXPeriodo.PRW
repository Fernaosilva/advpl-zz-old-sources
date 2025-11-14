#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Função de acesso ao extrator.

@author  BI TEAM
@version P11 
@since   14/06/2010
/*/
//-------------------------------------------------------------------             
Function BIXPeriodo( aParameter )
	BIXPeriodo():BIXPeriodo( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Visualiza as informações por período de tempo. As divisões de período 
podem ser Ano, Semestre, Trimestre, Mês e Data. 

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXPeriodo from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPeriodo() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXPeriodo
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPeriodo
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------
Method BIXNoSXTable() class BIXPeriodo
    Local aFields   := {}
    Local aIndexes 	:= {}

    //---------------------------------------------------------
	// A Estrutura da tabela de período não segue o modelo padrão das outras dimensões.
	// A Tabela período não contém os campos _ISTCIA, _LINPRO, _GRPEMP, _CDUNEG e _CDEMPR. 
	//---------------------------------------------------------
	::BIXSetStruct(.F.)

	aAdd( aFields, {"HK2_DATA" 	, "D", 8 , 0, UK} )
	aAdd( aFields, {"HK2_ANO"  	, "N", 4 , 0} )
	aAdd( aFields, {"HK2_SMESTR", "C", 12, 0} )
	aAdd( aFields, {"HK2_TRIMST", "C", 13, 0} )
	aAdd( aFields, {"HK2_MES"	, "N", 4 , 0} )
	aAdd( aFields, {"HK2_NOMEMS", "C", 12, 0} )
	aAdd( aFields, {"HK2_DIA"	, "N", 4 , 0} )
	aAdd( aFields, {"HK2_DIASEM", "N", 4 , 0} )
	aAdd( aFields, {"HK2_SEMNOM", "C", 13, 0} )

	aAdd( aIndexes, {"HK2_DATA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Método responsável por definir os parâmetros extração.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXPeriodo(aParameter) class BIXPeriodo
	Local nDtDec 	:= 0
	Local nDtInc 	:= 0
	Local dDataDe 	:= Stod( aParameter[1] )
	Local dDataAte 	:= Stod( aParameter[2] )
	
	//-------------------------------------------------------
	// Decremento da data Inicial (padrão 10)
	//-------------------------------------------------------
	nDtDec := SuperGetMv( "MV_BIXPERI", , 10 ) 
	//-------------------------------------------------------	
	// Incremento da data Final (padrão 10)
	//-------------------------------------------------------
	nDtInc := SuperGetMv( "MV_BIXPERF", , 10 ) 

	aParameter[1] := DtoS( firstDay( StoD( AllTrim( Str( Year( dDataDe ) - nDtDec ) ) + "0101" ) ) )
	aParameter[2] := DtoS( lastDay( StoD( AllTrim( Str( Year( dDataAte ) + nDtInc ) ) + "0101" ) ) )

	::BIXProcess(aParameter,, "HK2")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados.

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.

@author  BI TEAM
@version P11 
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPeriodo
	Local dDataIncr	:= StoD(cDataDe)
	Local dData		:= StoD(cDataAte)
	Local nMes		:= 0

	While dDataIncr <= dData
		(cAlias)->( dbAppend() )

		(cAlias)->HK2_DATA := dDataIncr
   		(cAlias)->HK2_ANO := Year(dDataIncr)

	   	nMes := Month(dDataIncr)

	   	If nMes < 7
			(cAlias)->HK2_SMESTR := "1"	//1º Semestre
	   	Else
			(cAlias)->HK2_SMESTR := "2"	//2º Semestre
	   	EndIf

	   	Do Case
	   		Case nMes > 0 .And. nMes < 4
				(cAlias)->HK2_TRIMST := "1"	//1º Trimestre
	   		Case nMes > 3 .And. nMes < 7
				(cAlias)->HK2_TRIMST := "2"	//2º Trimestre
	   		Case nMes > 6 .And. nMes < 10
				(cAlias)->HK2_TRIMST := "3"	//3º Trimestre
	   		Case nMes > 9 .And. nMes < 13
				(cAlias)->HK2_TRIMST := "4"	//4º Trimestre
	   	EndCase

		(cAlias)->HK2_MES := nMes
		(cAlias)->HK2_NOMEMS 	:= CMonth(dDataIncr)
		(cAlias)->HK2_DIA 		:= Day(dDataIncr)
		(cAlias)->HK2_DIASEM 	:= Dow(dDataIncr)
		(cAlias)->HK2_SEMNOM 	:= CDow(dDataIncr)

		dDataIncr++
	EndDo
Return