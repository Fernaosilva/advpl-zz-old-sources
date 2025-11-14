#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXMSGREJ.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
function BIXItemCont(aParameter)
	BIXItemCont():BIXItemCont(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Visualiza as informações por Item Contábil. Item Contábil é uma 
subdivisão das classes de valor dentro da hierarquia dos custos 
contábeis.

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXItemCont from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXItemCont() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()		
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXItemCont
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXItemCont
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXItemCont 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HG9_ITMCTB" 	, "C", 32, 0, FK, "CTD"} )
	aAdd( aFields, {"HG9_ITMCTP" 	, "C", 32, 0, UK } )
	aAdd( aFields, {"HG9_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HG9_CODPAI"    , "C", 10, 0} )
	aAdd( aFields, {"HG9_DESC"		, "C", 60, 0} ) 
	
	aAdd( aIndexes, {"HG9_ITMCTB"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------

/*/{Protheus.doc} BIXItemCont
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXItemCont(aParameter) class BIXItemCont
	::BIXProcess(aParameter,, "HG9")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXItemCont
	Local aItSup	:= {}
	Local cItSup 	:= ""
	Local cSup		:= ""
	Local nRecno 	:= 0
	Local nCount	:= 0
	
	CTD->( dbSetOrder(1) )
	CTD->( dbSeek(xFilial("CTD")) )
	
	While CTD->(! EoF() ) .And. CTD->CTD_FILIAL == xFilial("CTD")
		(cAlias)->( dbAppend() )

		(cAlias)->CTD_ITEM   := CTD->CTD_ITEM
		(cAlias)->HG9_CODIGO := CTD->CTD_ITEM
		(cAlias)->HG9_DESC   := CTD->CTD_DESC01
		
		cItSup := CTD->CTD_ITSUP // Armazena a conta superior
		nRecno := CTD->( Recno() ) // Guarda o ponteiro do registro na CTD

		CTD->( dbGoTop() )
		
		If CTD->( dbSeek(xFilial("CTD") + cItSup) ) .And. CTD->CTD_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HG9_CODPAI := cItSup
			(cAlias)->HG9_ITMCTP := BIXBEPkOrigem({{"CTD_ITEM", cItSup}}, "CTD")
		Else
			(cAlias)->HG9_ITMCTP :=	BIXBEPkOrigem({{"CTD_ITEM", LK_EMPTY}}, "CTD")
			(cAlias)->HG9_CODPAI := LK_EMPTY
			
			If !Empty(cItSup)
				If aScan(aItSup,{|x| Alltrim(x) == Alltrim(cItSup)}) == 0
					Aadd(aItSup, Alltrim(cItSup))
				EndIf
			EndIf			
		EndIf
		
		CTD->( dbGoTo(nRecno) )
		CTD->( dbSkip() )

	EndDo
	
	For nCount := 1 To Len(aItSup)
		If nCount != 1
			cSup += + ","
		EndIf
		
		cSup += aItSup[nCount] //Acrescenta "," nos códigos.
	Next nCount
	
	If !Empty(cSup)
		BIXLogAdd( EVENT_RUNNING, "HG9",,,,, CHR(9) + STR0100 + AllTrim(cSup) + STR0220 + CHR(9) + STR0221 )//Item Contábil [ ###Item Contábil [###] indicados como superior, na hierarquia de itens contabeis, não são sintéticos
	EndIf
Return