#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViagem
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXViagem( aParam )
	BIXViagem():BIXViagem( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViagem
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXViagem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXViagem() CONSTRUCTOR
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
Method New() class BIXViagem
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViagem
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXViagem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViagem
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXViagem 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HO7_VIAGEM"   , "C", 32, 0, FK, "DTQ"} )
	aAdd( aFields, {"HO7_FILORV"   , "C", 12, 0} )
	aAdd( aFields, {"HO7_CODIGO"   , "C", 10, 0} )

	aAdd( aIndexes, {"HO7_VIAGEM"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViagem
Visualiza as informações pela viagem. A viagem é a identificação de 
cada serviço prestado pela transportado ao cliente.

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
method BIXViagem(aParam) class BIXViagem
	Self:BIXProcess( aParam, Nil, "HO7" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXViagem
	DTQ->( DBSetOrder( 1 ) ) 
	
	If ( DTQ->( DBSeek( xFilial( "DTQ" ) ) ) )
		While ( DTQ->( ! EoF() ) .And. DTQ->DTQ_FILIAL == xFilial( "DTQ" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->DTQ_VIAGEM	:= DTQ->DTQ_VIAGEM
			(cAlias)->HO7_FILORV	:= DTQ->DTQ_FILORI  
			(cAlias)->HO7_CODIGO    := DTQ->DTQ_VIAGEM 
			
			DTQ->( DBSkip() )
		EndDo
	EndIf	
return