#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServTransporte
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXServTransporte( aParam )
	BIXServTransporte():BIXServTransporte( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServTransporte
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXServTransporte from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXServTransporte() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
  
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXServTransporte
Return Self 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServTransporte
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXServTransporte
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServTransporte
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXServTransporte 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HO1_SERTRA"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HO1_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HO1_DESC"   	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HO1_SERTRA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServTransporte
Visualiza as informações pelo tipo do serviço prestado no transporte.
O serviço de transporte caracterizada cada uma das etapas de trabalho 
da transportadora.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXServTransporte(aParam) class BIXServTransporte
	Self:BIXProcess( aParam, Nil, "HO1" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXServTransporte
	Local aTipo := TMSValField( "SERTMS", .F., .F., .F., .T., .F., .T. )
	Local nTipo	:= 1				    
	
	For nTipo := 1 To Len( aTipo )
 		(cAlias)->( dbAppend() )

		(cAlias)->HO1_SERTRA 	:= aTipo[nTipo][1]
		(cAlias)->HO1_CODIGO	:= aTipo[nTipo][1]
		(cAlias)->HO1_DESC 		:= aTipo[nTipo][2]	
	Next nTipo 		
return