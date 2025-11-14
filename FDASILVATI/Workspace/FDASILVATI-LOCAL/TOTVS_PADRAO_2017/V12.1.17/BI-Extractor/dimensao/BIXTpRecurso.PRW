#INCLUDE "BIXDEFS.CH"    
#INCLUDE "BIXTPRECURSO.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpRecurso
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpRecurso( aParam )
	BIXTpRecurso():BIXTpRecurso( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpRecurso
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpRecurso from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXTpRecurso() CONSTRUCTOR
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
Method New() class BIXTpRecurso
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpRecurso
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpRecurso
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpRecurso
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpRecurso 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HOP_TIPREC"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HOP_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOP_DESC"    	, "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HOP_TIPREC"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpRecurso
Visualiza as informações pelo código e descrição do status do posto. 
Status do posto classifica o posto quanto ao atendimento dos serviços 
contratados. Exemplo: Posto Coberto, Posto Descoberto, Posto Excedido, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXTpRecurso(aParam) class BIXTpRecurso
	Self:BIXProcess( aParam, Nil, "HOP" )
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
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpRecurso
	Local aRecurso 		:= {}
	Local nRecurso		:= 1	
	
	aAdd( aRecurso, { "01", STR0001 } ) //"Recursos Humanos"	 
	aAdd( aRecurso, { "02", STR0002 } ) //"Locação de Equipamentos"	
	aAdd( aRecurso, { "03", STR0003 } ) //"Material de Implantação"			    
	
	For nRecurso := 1 To Len( aRecurso )
 		(cAlias)->( dbAppend() )

		(cAlias)->HOP_TIPREC 	:= aRecurso[nRecurso][1]
		(cAlias)->HOP_CODIGO 	:= aRecurso[nRecurso][1]
		(cAlias)->HOP_DESC 		:= aRecurso[nRecurso][2]	
	Next nTipo 	
return
