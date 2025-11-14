#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Function BIXDeposito( aParameter )
	BIXDeposito():BIXDeposito( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Visualiza as informações por código ou descrição do depósito. 
Depósito é o local físico onde são armazenados itens diversos 
(matérias-primas, componentes, produtos acabados).

@author  BI TEAM
@version P11 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
Class BIXDeposito from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDeposito() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXDeposito
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDeposito
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDeposito 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJD_DEPOSI" , "C", 32, 0, FK, "SB2"} )
	aAdd( aFields, {"HJD_CODIGO" , "C", 15, 0} )
	aAdd( aFields, {"HJD_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJD_DEPOSI"} )  
Return { aFields, aIndexes }


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Construtor do extrator para a dimensão Depósito do Projeto Extrator TOTVS B.I.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
method BIXDeposito( aParameter ) class BIXDeposito
	::BIXProcess( aParameter,, "HJD" )
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P11 
@since   06/08/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDeposito
	Local cDescri	 := ""
	Local aArmazen	 := {}

	#IFDEF SPANISH
		cDescri := GetSx3Cache("B2_LOCAL","X3_TITSPA")
	#ELSE
		#IFDEF ENGLISH
			cDescri := GetSx3Cache("B2_LOCAL","X3_TITENG")
		#ELSE 
			cDescri := GetSx3Cache("B2_LOCAL","X3_TITULO")
		#ENDIF
	#ENDIF	
 	cDescri := alltrim(cDescri) + " "
	
	SB2->( dbSetOrder(1) )
	SB2->( dbSeek(xFilial("SB2")) )
	While SB2->(! EoF() ) .And. SB2->B2_FILIAL == xFilial("SB2")
	   if !empty(SB2->B2_LOCAL) .and. aScan(aArmazen,{|x| x == SB2->B2_LOCAL}) == 0
	   		aAdd(aArmazen,SB2->B2_LOCAL)
			(cAlias)->( dbAppend() )

			(cAlias)->B2_COD	:= ''
			(cAlias)->B2_LOCAL	:= SB2->B2_LOCAL
			
			(cAlias)->HJD_CODIGO:= SB2->B2_LOCAL
			(cAlias)->HJD_DESC	:= cDescri + SB2->B2_LOCAL
		endif
		SB2->( dbSkip() )
	EndDo
return