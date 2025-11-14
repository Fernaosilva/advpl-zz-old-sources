#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static IsRest := .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} AGRRestModel

Publicação dos modelos que devem ficar disponíveis no REST.
Vide classe FwRestModel.

@author Bruno Coelho da Silva
@since 09/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Class AGRRestModel From FwRestModel
	Method Activate()
    Method DeActivate()
EndClass

Method Activate() Class AGRRestModel
    IsRest := .T.
Return _Super:Activate()

Method DeActivate() Class AGRRestModel
    IsRest := .F.
Return _Super:DeActivate()

Function AGRIsRest()
Return IsRest 

/* Publicação dos modelos que são disponibilizados no REST */
PUBLISH MODEL REST NAME AGRA601 SOURCE AGRA601 RESOURCE OBJECT AGRRestModel //Cadastro de fardões