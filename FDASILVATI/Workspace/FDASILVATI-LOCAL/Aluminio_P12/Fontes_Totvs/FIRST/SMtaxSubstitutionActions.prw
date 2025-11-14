#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} taxSubstitutionActions
Criação de serviço REST para funções de ações Relacionadas na
rotina de Substutição Tributária.  

@sample POST: http://localhost:8085/first/api/v1/taxSubstitutionActions
		{
			initProduct		: "00011",
			endProduct		: "000120",
			initGroupProd	: "",
			endGroupProd	: "ZZZZ",
			initNCM			: "",
			endNCM			: "ZZZZZZZZZZ",
			type			: 1,
			originState		: "SP",
			destinationState: "RJ",
			optanteOfSimple	: 1,
			value			: 0,
			MVAvalue		: 100,
			discount		: 0,
			TESgroup		: ""
		}
		
@sample	PUT: http://localhost:8085/first/api/v1/taxSubstitutionActions
		{
			initProduct		: "00011",
			endProduct		: "00011",
			initGroupProd	: "",
			endGroupProd	: "ZZZZ",
			initNCM			: "",
			endNCM			: "ZZZZZZZZZZ",
			type			: 1,
			originState		: "SP",
			destinationState: "RJ",
			optanteOfSimple	: 1,
			MVAvalue		: 201
		}

@author		Jonatas Martins
@since 		22/12/2015
/*/
//==============================================================================
WSRESTFUL taxSubstitutionActions DESCRIPTION "Ações Relacionadas Substutição Tributária" PATH "/first/api/v1/taxSubstitutionActions" MODULE "000" 

WSDATA idUrlParam	as string

WSMETHOD POST DESCRIPTION "Metodo Acelera Inclusão" PATH "";
		PRODUCES APPLICATION_JSON
		
WSMETHOD PUT DESCRIPTION "Metodo Atualiza MVA" PATH "";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

//==============================================================================
//	ACELERA INCLUSÃO (INCLUSÃO)
//==============================================================================
WSMETHOD POST WSREST taxSubstitutionActions
Return SmActionREST(self, "", {|| M2A170PROD() }, .T. /*Precisa do conteudo/corpo*/)

//==============================================================================
//	ATUALIZA MVA (ALTERAÇÃO)
//==============================================================================
WSMETHOD PUT WSREST taxSubstitutionActions
Return SmActionREST(self, "", {|| M2A170UPDT() }, .T. /*Precisa do conteudo/corpo*/)

//==============================================================================
