// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcValSetValues - Validação do conteudo dentro de um conjunto de dados
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcVSVa.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValSetValues
Definição da classe para validação de conteúdo dentro de um conjunto de caracteres

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class mvcValSetValues from MVCValidator
	data DataSet as property
  
	method mvcValSetValues(aoField) constructor
	method _endmvcValSetValues()
	method _new() constructor

	method doExecute()
	method addOption(acValue, acText)
	method getText(acValue)
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcValSetValues
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method mvcValSetValues(aoField, aaSet) class mvcValSetValues

  paramtype 0 var aoField as object 
  paramtype 1 var aaSet as array optional default {}

  ::MVCValidator(aoField)
  aAdd(::FClassesName, "MVCVALSETVALUES")
   
 ::FDataSet := aClone(aaSet)

 ::FErrorMsg := STR0001 //"Valor não pertence ao conjunto de dados válido."
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endmvcValSetValues()
Finaliza uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method _endmvcValSetValues() class mvcValSetValues
   
  ::FDataSet := nil
  ::_endMVCValidator()

return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doExecute
Executa a validação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class mvcValSetValues
  local xValue := ::getValue()
  local lRet := .T., nLen, nInd
  
  if valType(xValue) == "C"
    xValue := trim(xValue)
  endif
    
  lRet := ascan(::FDataset, { |x| x[1] == xValue } ) > 0 
    
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addOption
Adiciona opções a lista.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method addOption(acValue, acText) class mvcValSetValues

  paramtype 0 var acValue as character 
  paramtype 1 var acText as character 

  aAdd(::FDataset, { acValue, acText } )
    
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getText
Recupera o texto associado a um valor.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getText(acValue) class mvcValSetValues
  local cRet := "", nPos
  
  paramtype 0 var acValue as character 

  nPos := ascan(::FDataset, { |x| x[1] == acValue } )
  if nPos > 0
    cRet := ::FDataset[nPos]
  endif
    
return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDataSet
Define a coleção de valores válidos

@param		aaDataset Lista de valores válidos
@author		0000 - BI TEAM            
@version	P11 
@since		11/09/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method setDataSet( aaDataset ) class mvcValSetValues
	paramtype 0 var aaDataset as array

	::FDataset := aaDataset
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDataSet
Recupera a coleção de valores válidos

@return		aDataset Lista de valores válidos
@author		0000 - BI TEAM            
@version	P11 
@since		11/09/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getDataSet() class mvcValSetValues
return ::FDataset

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class mvcValSetValues

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcValSetValues()

  if .f.
    _mvcValSetValues()
  endif  

return

