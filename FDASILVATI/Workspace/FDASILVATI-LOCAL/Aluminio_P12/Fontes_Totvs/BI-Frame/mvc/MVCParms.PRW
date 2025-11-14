// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : mvcParms - Definição da classe de parametros
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 07.12.09 | BI TEAM           | 
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCParms
Definição da classe de parametros.

@author		BI TEAM
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCParms from MVCObject
	data FParms

	method MVCParms(aValue) constructor
	method _new() constructor
	method _endMVCParms()
	method getCValue()
	method getNValue()
	method getAllParms()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCAParms
Inicializa uma nova instância de definição de parametros.

@author    BI TEAM
@version   P11 
@since	   07/12/2009
@return    Instância do objeto
@param	   Array (chave,valor)	 

/*/
//-------------------------------------------------------------------------------------
method MVCParms(aValue) class MVCParms
	paramtype 0 var aValue as array
  
	::MVCObject()               
  
	aAdd(::FClassesName, "MVCPARMS")
	
	::FParms := aClone(aValue)
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCParms
Finaliza o objeto.

@author		 Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
  ...
/*/
//-------------------------------------------------------------------------------------
method _endMVCParms() class MVCParms

	::FParms := nil
	::_endMVCObject()
  
return
      

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} value
Recupera o parametro retornando uma string

@author    BI TEAM
@version   P11 
@since	   07/12/2009
@return    Valor
@param	   chave (String)

/*/
//-------------------------------------------------------------------------------------
method getCValue(cValue) class MVCParms
	local nPos := 0
	local cRet := nil
	
	nPos := ascan(::FParms, {|x| upper(x[1]) == upper(cValue)})
	if nPos > 0
		cRet := ::FParms[nPos][2]
	endif
return cRet


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} value
Recupera o parametro retornando um valor numerico

@author    BI TEAM
@version   P11 
@since	   07/12/2009
@return    Valor
@param	   chave (String)

/*/
//-------------------------------------------------------------------------------------
method getNValue(cValue) class MVCParms
	local nRet 		:= nil
	local cValue 	:=  ::getCValue(cValue)
	if !isnull(cValue) .and. !empty(cValue)
		nRet := val(cValue)
	endif
return nRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} value
Retorna array com todos os parametros

@author    BI TEAM
@version   P11 
@since	   07/12/2009
@return    Array

/*/
//-------------------------------------------------------------------------------------
method getAllParms() class MVCParms
return ::FParms


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		BI TEAM
@version	P11 
@since		07/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCParms
return


// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCParms()
  if .f.
    _MVCParms()
  endif  
return