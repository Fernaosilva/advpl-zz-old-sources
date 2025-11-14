#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXMotivoAfastamento( aParameter )
	BIXMotivoAfastamento():BIXMotivoAfastamento( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Visualiza as informações por código ou descrição do motivo de movimentação. 
Representa os motivos dos desligamentos, contratações, afastamentos, 
aumentos salariais e transferências de colaboradores na empresa.

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXMotivoAfastamento from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMotivoAfastamento() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXMotivoAfastamento
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMotivoAfastamento
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMotivoAfastamento 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJS_MOTMOV" , "C", 32, 0, FK, "SX5" } )
	aAdd( aFields, {"HJS_CODIGO" , "C", 60, 0} )
	aAdd( aFields, {"HJS_DESC"   , "C", 55, 0} )
	
	aAdd( aIndexes, {"HJS_MOTMOV"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXMotivoAfastamento( aParameter ) class BIXMotivoAfastamento
	::BIXProcess( aParameter,, "HJS" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMotivoAfastamento
	SX5->( DBSetOrder( 1 ) )
	
	If ( SX5->( DBSeek( xFilial( "SX5" ) + "30") ) )
		While ( ! SX5->( EoF() ) .AND. SX5->X5_TABELA == "30" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HJS_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJS_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf

	SRX->( DBSetOrder( 1 ) )
	
	If ( SRX->( DBSeek( xFilial( "SX5" ) + "32" ) ) )
		While ( ! SRX->( EoF() ) .AND. SRX->RX_TIP == "32" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE	 	:= SRX->RX_COD
			(cAlias)->HJS_CODIGO	:= SRX->RX_COD
			(cAlias)->HJS_DESC		:= SRX->RX_TXT
			
			SRX->( DBSkip() )
		EndDo
	EndIf	
Return 