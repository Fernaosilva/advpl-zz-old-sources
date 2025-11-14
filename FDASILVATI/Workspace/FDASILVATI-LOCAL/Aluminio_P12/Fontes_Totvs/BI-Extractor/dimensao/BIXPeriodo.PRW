#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Extrator para a dimensão Periodo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXPeriodo(aParam)
	
	// processa a tabela de Periodo
	BIXPeriodo():BIXPeriodo(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Classe do extrator para a dimensão Periodo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPeriodo from BIXProcess
	
	method BIXPeriodo() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodo
Construtor do extrator para a dimensão Periodo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPeriodo(aParam) class BIXPeriodo

	Local nDtDec := 0
	Local nDtInc := 0
	Local dDataDe := Stod( aParam[1] )
	Local dDataAte := Stod( aParam[2] )

	//decremento da data Inicial (padrão 10)
	nDtDec := SuperGetMv( "MV_BIXPERI", , 10 ) 

	//incremento da data Final (padrão 10)
	nDtInc := SuperGetMv( "MV_BIXPERF", , 10 ) 

	aParam[1] := dtos( firstDay( StoD( alltrim( str( year( dDataDe ) - nDtDec ) ) + "0101" ) ) )
	aParam[2] := dtos( lastDay( StoD( alltrim( str( year( dDataAte ) + nDtInc ) ) + "0101" ) ) )

	::BIXProcess(aParam, nil, "HK2")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   23/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPeriodo

	Local dDataIncr
	Local dData
	Local nMes

	dDataIncr 	:= StoD(cDataDe)
	dData 		:= StoD(cDataAte)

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

		(cAlias)->HK2_NOMEMS := CMonth(dDataIncr)

		(cAlias)->HK2_DIA := Day(dDataIncr)

		(cAlias)->HK2_DIASEM := Dow(dDataIncr)

		(cAlias)->HK2_SEMNOM := CDow(dDataIncr)

		dDataIncr++

	EndDo

return