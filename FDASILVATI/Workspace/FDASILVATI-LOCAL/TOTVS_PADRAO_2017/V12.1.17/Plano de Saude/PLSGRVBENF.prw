#Include 'Protheus.ch'
#include "fileio.ch"

//---------------------------------------------------------------------------------------
/*/{Protheus.doc} plsAtuBenf
Retorna array contendo as informações de todos os pacotes da squad de beneficiários que foram aplicados

@author     Rodrigo Morgon
@since      29/08/2017
@version    P12
/*/
//---------------------------------------------------------------------------------------
function plsAtuBenf()

    local aRet      := {}
    
    aAdd(aRet,{"SPRINT 08",findFunction("PLSBSP08")})
    aAdd(aRet,{"SPRINT 09",findFunction("PLSBSP09")})
    aAdd(aRet,{"SPRINT 10",findFunction("PLSBSP10")})
	aAdd(aRet,{"SPRINT 11",findFunction("PLSBSP11")})
	aAdd(aRet,{"SPRINT 12",findFunction("PLSBSP12")})
	aAdd(aRet,{"SPRINT 13",findFunction("PLSBSP13")})
	aAdd(aRet,{"SPRINT 14",findFunction("PLSBSP14")})
	aAdd(aRet,{"SPRINT 15",findFunction("PLSBSP15")})
	aAdd(aRet,{"SPRINT 16",findFunction("PLSBSP16")})
	aAdd(aRet,{"SPRINT 17",findFunction("PLSBSP17")})
	aAdd(aRet,{"SPRINT 18",findFunction("PLSBSP18")})


return aRet