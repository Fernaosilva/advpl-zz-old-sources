#INCLUDE "BIXDEFS.CH"
           
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMidia
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Function BIXMidia( aParam )
	BIXMidia():BIXMidia( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMidia
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Class BIXMidia from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMidia() CONSTRUCTOR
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
Method New() class BIXMidia
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMidia
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMidia
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMidia
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMidia 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HS6_CANMID"   , "C", 32, 0, FK, "SUH"} )
	aAdd( aFields, {"HS6_CODIGO"   , "C", 10, 0} )
	aAdd( aFields, {"HS6_DESC"     , "C", 55, 0} )

	aAdd( aIndexes, {"HS6_CANMID"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMidia
Visualiza as informações por código e descrição do canal de mídia. Os 
canais de mídia descriminam as formas pelas quais os clientes conheceram a loja.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXMidia(aParam) class BIXMidia
	Self:BIXProcess( aParam, Nil, "HS6" )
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
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMidia
	SUH->( DBSetOrder( 1 ) ) 
	
	If ( SUH->( DBSeek( xFilial( "SUH" ) ) ) )
		While ( SUH->( ! EoF() ) .And. SUH->UH_FILIAL == xFilial( "SUH" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->UH_MIDIA		:= SUH->UH_MIDIA 
			(cAlias)->HS6_CODIGO	:= SUH->UH_MIDIA 
			(cAlias)->HS6_DESC	    := SUH->UH_DESC
			
			SUH->( DBSkip() )
		EndDo
	EndIf	
return