#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   12/09/2012
/*/
//-------------------------------------------------------------------
Function BIXMicrorregiao( aParameter )
	BIXMicrorregiao():BIXMicrorregiao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
As informações são visualizadas pela Microrregião que são subdivisões 
de uma região comercial.

@author  BI TEAM
@version P12 
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Class BIXMicrorregiao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMicrorregiao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXMicrorregiao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMicrorregiao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMicrorregiao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGB_MICREG" , "C", 32, 0, FK, "SA1"} )
	aAdd( aFields, {"HGB_CODIGO" , "C", 12, 0} )
	aAdd( aFields, {"HGB_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGB_MICREG"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMicrorregiao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   30/07/2010
/*/
//-------------------------------------------------------------------
Method BIXMicrorregiao( aParameter ) class BIXMicrorregiao
	::BIXProcess( aParameter,, "HGB" )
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
@since   12/09/2012
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXMicrorregiao
	Local cDescription	:= ""
	Local cTemp			:= ""
	Local aRegion 		:= {}

	//-------------------------------------------------------------------
	// Recupera a descrição do campo de acordo com o idioma. 
	//-------------------------------------------------------------------
	#IFDEF SPANISH
		cDescription := GetSx3Cache("A1_REGIAO","X3_TITSPA")
	#ELSE
		#IFDEF ENGLISH
			cDescription := GetSx3Cache("A1_REGIAO","X3_TITENG")
		#ELSE 
			cDescription := GetSx3Cache("A1_REGIAO","X3_TITULO")
		#ENDIF
	#ENDIF	
	
	//-------------------------------------------------------------------
	// Recupera os dados do fluxo principal da dimensão. 
	//-------------------------------------------------------------------
	cTemp := BIXMainFlow()
		
	While ! (cTemp)->( EoF() ) 
		//-------------------------------------------------------------------
		// Verifica o histórico das regiões processadas. 
		//-------------------------------------------------------------------		   
	   If ( aScan( aRegion, {|x| x == (cTemp)->A1_REGIAO} ) == 0 )
			(cAlias)->( DBAppend() )

			(cAlias)->A1_COD		:= (cTemp)->A1_REGIAO
			(cAlias)->A1_LOJA		:= ""
			(cAlias)->HGB_CODIGO 	:= (cTemp)->A1_REGIAO
			(cAlias)->HGB_DESC   	:= AllTrim( cDescription ) + " " + (cTemp)->A1_REGIAO
			
			//-------------------------------------------------------------------
			// Incrementa o histórico das regiões processadas. 
			//-------------------------------------------------------------------	
			aAdd( aRegion, (cTemp)->A1_REGIAO )
		Endif
		(cTemp)->( DBSkip() )
	EndDo
	(cTemp)->( DBCloseArea() )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de microrregião.

@return cTemp, caracter, Alias temporário.

@author  Valdiney V GOMES
@version P12
@since   04/11/2016 
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( )
	Local cFlow		:= ""  
	Local cTemp 	:= GetNextAlias()  

	cFlow += " SELECT" 
	cFlow += " 		SA1.A1_REGIAO"
	cFlow += " 	FROM " + RetSQLName("SA1") + " SA1" 
	cFlow += " 	WHERE " 
	cFlow += "		SA1.A1_FILIAL = '" + xFilial("SA1") + "'"           
	cFlow += "		AND" 
	cFlow += "		SA1.A1_REGIAO <> ' '" 	
	cFlow += "		AND" 
	cFlow += "	   	SA1.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma o DML. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )      	
Return cTemp 