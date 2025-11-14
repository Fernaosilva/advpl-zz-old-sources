#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} ProductUpdateTax
Serviço REST para execução da rotina "Alt.Impostos" (M2A010Prc), existente
no botão de "Ações Relacionadas" do "Cadastro de Produtos"

@sample POST: http://localhost:8085/first/api/v1/ProductUpdateTax
		{
			initProduct		: "00011",	
			endProduct		: "00011",
			initGroupProd	: "",
			endGroupProd	: "ZZZZ",
			initNCM 		: "",
			endNCM          : "ZZZZZZZZZZ",
			updIcm          : True,
			updIpi          : True,
			updPis          : True,
			updIss          : True,
			updIns          : True,
			updSSai         : True,
			updSEnt         : True,
			updCof          : True,
			updIrf          : False,
			updCsl          : False,
			updRPis	        : False,
			updRCof         : False,
			IcmValue	    : 2,
			IpiValue	    : 2,
			PisValue    	: 2,
			IssValue    	: 2,
			SEntValue 	   	: 2,
			SSaiValue  	  	: 2,
			CofValue  	   	: 2,
			InsValue  	   	: 2,
			IrfValue   	  	: 2,
			CslValue   	  	: 2,
			RPisValue 	   	: 2,
			RCofValue  	  	: 2
		}
		
@author		Jonatas Martins
@since 		22/12/2015
/*/
//==============================================================================
WSRESTFUL ProductUpdateTax DESCRIPTION "Altera Impostos" PATH "/first/api/v1/ProductUpdateTax" MODULE "000" 

WSDATA idUrlParam	as string

WSMETHOD GET DESCRIPTION "Metodo Consulta do Pergunte de Atualiza Impostos" PATH "" ;
				PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Metodo Altera Impostos" PATH "";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

//==============================================================================
// PERGUNTE (CONSULTA PERGUNTE M2A011) 
//	(Mv_Par01) Produto de?
//	(Mv_Par02) Produto Até?
//	(Mv_Par03) Grupo de?
//	(Mv_Par04) Grupo Até?
//	(Mv_Par05) NCM de?
//	(Mv_Par06) NCM Até?
//==============================================================================
WSMETHOD GET PATHPARAM idUrlParam WSREST ProductUpdateTax
Return SmActionREST(self, "", {|| M2A010PTax() }, .F. /*Nao precisa do conteudo)*/)

//==============================================================================
//	ATUALIZA PREÇO DE VENDA (ALTERAÇÃO)
//==============================================================================
WSMETHOD POST WSREST ProductUpdateTax
Return SmActionREST(self, "", {|| SM2A010( 11 ) }, .T. /*Precisa do conteudo/corpo*/)

//==============================================================================
