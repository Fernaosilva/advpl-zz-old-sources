#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Function BIXTpSaldo( aParameter )
	BIXTpSaldo():BIXTpSaldo( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
As informações são visualizadas pela classificação dos saldos, identificando 
os movimentos orçamentários contabilizados dentro do contexto Previsto x 
Realizado x Simulado x Empenhado x etc., definido pelo gestor do orçamento.

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Class BIXTpSaldo from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTpSaldo() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------  
Method New() class BIXTpSaldo
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpSaldo
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpSaldo 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHT_TPSALD" , "C", 32, 0, FK, "AL2" } )
	aAdd( aFields, {"HHT_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HHT_DESC"   , "C", 80, 0} )
	aAdd( aFields, {"HHT_GRPCOD" , "C", 10, 0} )
	aAdd( aFields, {"HHT_GRUPO"  , "C", 80, 0} )
	
	aAdd( aIndexes, {"HHT_TPSALD"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXTpSaldo( aParameter ) class BIXTpSaldo
	::BIXProcess( aParameter,, "HHT" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpSaldo 
	Local aGrupos := retGrupos()       
	Local lOk := .F.
	Local nX

	AL2->( DBSetOrder(1) )
	
	If ( AL2->( DBSeek( xFilial("AL2") ) ) )
		While ( ! AL2->( EoF() ) .And. AL2->AL2_FILIAL == xFilial("AL2") )
			(cAlias)->( DBAppend() )

			(cAlias)->AL2_TPSALD  := AL2->AL2_TPSALD
			(cAlias)->HHT_CODIGO  := AL2->AL2_TPSALD
			(cAlias)->HHT_DESC    := AL2->AL2_DESCRI   
			
			For nX := 1 To Len(aGrupos)
				If aScan(aGrupos[nX][2] , AllTrim(AL2->AL2_TPSALD ) ) <> 0
					(cAlias)->HHT_GRPCOD  := aGrupos[nX][3]
					(cAlias)->HHT_GRUPO   := aGrupos[nX][1] 
					lOk := .T.
				EndIf
			Next nX 
			
			If !lOk
				(cAlias)->HHT_GRPCOD  := DESC_EMPTY
				(cAlias)->HHT_GRUPO   := DESC_EMPTY
			EndIf 
			
			AL2->( dbSkip() )
		EndDo
	EndIf	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Recupera as informações do parâmetro PARM_GRPSLD. 
@return aRet Informações configuradas no parâmetro PARM_GRPSLD.

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Static Function RetGrupos()
	Local aGrupos := BIXParInfo( PARM_GRPSLD,,,, .T. ) 
	Local aRet    := {}
	Local aAux    := {}    
	Local aAux2   := {}
	Local aItens  := {}
	Local nX, nY            
	
	For nX := 1 To Len(aGrupos)
		aAux   := StrTokArr( aGrupos[nX][3] , ";")   
		aAux2  := {} 
		aItens := {}
		aAdd( aAux2 , aAux[1] )    
		For nY := 2 to Len(aAux)
			aAdd( aItens , AllTrim(aAux[nY]) )
		Next nY                            
		aAdd( aAux2 , aItens )
		aAdd( aAux2 , StrZero( nX , 10 ) )
		aAdd( aRet  , aAux2 )
	Next nX		
Return aRet