#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXCOLABORADOR.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXColaborador( aParameter )
	BIXColaborador():BIXColaborador( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Visualiza as informações por código/matricula ou nome do Colaborador.

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXColaborador from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXColaborador() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXColaborador
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXColaborador
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXColaborador 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJM_COLABR", "C", 32, 0, FK, "SRA"} )	
	aAdd( aFields, {"HJM_CODIGO", "C", 10, 0} )	
	aAdd( aFields, {"HJM_PNECES", "C", 01, 0} )		
	aAdd( aFields, {"HJM_GENERO", "C", 01, 0} )	
	aAdd( aFields, {"HJM_DSGNRO", "C", 50, 0} )		
	aAdd( aFields, {"HJM_RACA"	, "N", 04, 0} )
	aAdd( aFields, {"HJM_DSRACA", "C", 50, 0} )
	aAdd( aFields, {"HJM_DTNASC", "D", 08, 0} )	
	aAdd( aFields, {"HJM_DESLIG", "C", 01, 0} )		
	aAdd( aFields, {"HJM_PRSERV", "C", 01, 0} )	
	aAdd( aFields, {"HJM_EXTERN", "C", 01, 0} )	
	aAdd( aFields, {"HJM_EXTEMP", "C", 100, 0} )	
	aAdd( aFields, {"HJM_NOME"	, "C", 120, 0} )	
	
	aAdd( aIndexes, {"HJM_COLABR"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXColaborador
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXColaborador( aParameter ) class BIXColaborador
	::BIXProcess( aParameter,, "HJM" )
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
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXColaborador
	SRA->( dbSetOrder(1) )	
	
	If( SRA->( DBSeek(xFilial("SRA") ) ) )
		While ( ! SRA->( EoF() ) .And. SRA->RA_FILIAL == xFilial("SRA") )
			(cAlias)->( DBAppend() )
			
			(cAlias)->RA_MAT		:= SRA->RA_MAT
			(cAlias)->HJM_CODIGO	:= SRA->RA_MAT
			(cAlias)->HJM_PNECES	:= SRA->RA_DEFIFIS
			(cAlias)->HJM_GENERO	:= SRA->RA_SEXO
			(cAlias)->HJM_DTNASC	:= SRA->RA_NASC
			(cAlias)->HJM_NOME		:= SRA->RA_NOME
			(cAlias)->HJM_EXTERN	:= DESC_EMPTY
			(cAlias)->HJM_EXTEMP	:= DESC_EMPTY
			(cAlias)->HJM_DSGNRO	:= If( SRA->RA_SEXO == "F", STR0001, STR0002) //"Feminino"###"Masculino"
			(cAlias)->HJM_DESLIG	:= If( ! Empty( SRA->RA_DEMISSA ) .And. SRA->RA_SITFOLH == "D", "T", "F" )
			(cAlias)->HJM_PRSERV	:= If( SRA->RA_CATFUNC == "A", "S", "N" ) 
			
			Do Case
		   		Case SRA->RA_RACACOR == "1" 
		   			(cAlias)->HJM_DSRACA := STR0003 // "Indigena"
		   			(cAlias)->HJM_RACA	 := 1
		   		Case SRA->RA_RACACOR == "2" 
		   			(cAlias)->HJM_DSRACA := STR0004 // "Branca"
		   			(cAlias)->HJM_RACA	 := 2
		   		Case SRA->RA_RACACOR == "4" 
		   			(cAlias)->HJM_DSRACA := STR0005 // "Negra"
		   			(cAlias)->HJM_RACA	 := 4
		   		Case SRA->RA_RACACOR == "6" 
		   			(cAlias)->HJM_DSRACA := STR0006 // "Amarela"
		   			(cAlias)->HJM_RACA	 := 6			
		   		Case SRA->RA_RACACOR == "8" 
		   			(cAlias)->HJM_DSRACA := STR0007 // "Parda"
		   			(cAlias)->HJM_RACA	 := 8
		   		Otherwise
		   			(cAlias)->HJM_DSRACA := STR0008 // "Nao Informado"
		   			(cAlias)->HJM_RACA	 := 9
		   	EndCase
	
			SRA->( dbSkip() )
		Enddo	
	EndIf
return