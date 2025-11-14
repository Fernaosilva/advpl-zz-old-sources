// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVC
// Fonte  : MVCRuleCustom - Validação de dados
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMvcRCus.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRuleCustom
Definição da classe para validação de dados.

@author    0548 - Alan Cândido
@version   P11 
@since     15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCRuleCustom from MVCRule
  data Cargo as property

  method MVCRuleCustom() constructor
	method _new() constructor

  method doExecute()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCRuleCustom
Inicializa uma nova instancia.

@author    0548 - Alan Cândido
@version   P11 
@since     15/07/2009
@return    Instância do objeto
@paramater aoField, "dono" do objeto
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
method MVCRuleCustom( aoModel, acCode) class MVCRuleCustom

   paramtype 0 var aoModel   as object 
   paramtype 1 var acCode    as character

   ::MVCRule( aoModel )
   aAdd( ::FClassesName, "MVCRULECUSTOM" )

   ::FCargo := &(::prepCode(acCode))

return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} execute
Executa a validação.

@author   0548 - Alan Cândido
@version  P11 
@since    15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method doExecute() class MVCRuleCustom
	local lRet     := .T.
	local cMsgErro := ""
	
	lRet := eval( ::FCargo, ::getModel(), @cMsgErro )
	
	if !lRet
		if !empty(cMsgErro)
			::setErrorMsg(cMsgErro)
		else
			::setErrorMsg(STR0001) //"Falha na validação de regras"
		endif
	endif

return lRet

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
method _new() class MVCRuleCustom

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCRuleCustom()

   if .F.
      _MVCRuleCustom()
   endif  

return