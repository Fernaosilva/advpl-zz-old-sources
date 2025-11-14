#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} ProductUpdateSalePrice
Serviço REST para execução da rotina "Alt.prc.Venda" (M2A010Prc), existente
no botão de "Ações Relacionadas" do "Cadastro de Produtos"

@sample POST: http://localhost:8085/first/api/v1/ProductUpdateSalePrice
		{
			initProduct		: "00011",	
			endProduct		: "00011",
			initGroupProd	: "",
			endGroupProd	: "ZZZZ",
			priceType		: 1,
			arithmeticOperation : 2,
			optionValueType: 2,
			value 	: 10
		}
		
@author		Jonatas Martins
@since 		22/12/2015
/*/
//==============================================================================
WSRESTFUL ProductUpdateSalePrice DESCRIPTION "Altera Preço de Venda" PATH "/first/api/v1/ProductUpdateSalePrice" MODULE "000" 

WSDATA idUrlParam	as string

WSMETHOD GET DESCRIPTION "Metodo Consulta do Pergunte de Atualiza Prc. Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Metodo Altera preço de venda" PATH "";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

//==============================================================================
// PERGUNTE (CONSULTA PERGUNTE M2A010) 
// (Mv_Par01) Produto Inicial ?
// (Mv_Par02) Produto Final ?
// (Mv_Par03) Grupo Inicial ?
// (Mv_Par04) Grupo Final ?
// (Mv_Par05) Alt. Tipos de Preços ?	1=Todos/2=Padrão/3=Promocional/4=Preferêncial
// (Mv_Par06) Tipo de Alteração ? 		1=Acréscimo/2=Descréscimo
// (Mv_Par07) Forma de Alteração ? 		1=Percentual/2=Valor
// (Mv_Par08) Numerário (Valor)
//==============================================================================
WSMETHOD GET PATHPARAM idUrlParam WSREST ProductUpdateSalePrice
Return SmActionREST(self, "", {|| M2A010PSPrice() }, .F. /*Nao precisa do conteudo)*/)

//==============================================================================
//	ATUALIZA PREÇO DE VENDA (ALTERAÇÃO)
//==============================================================================
WSMETHOD POST WSREST ProductUpdateSalePrice
Return SmActionREST(self, "", {|| SM2A010( 8 ) }, .T. /*Precisa do conteudo/corpo*/)

//==============================================================================
