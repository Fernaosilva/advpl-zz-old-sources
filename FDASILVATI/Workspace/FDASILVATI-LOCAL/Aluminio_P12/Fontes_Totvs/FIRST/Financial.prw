//-------------------------------------------------------------------
/*/{Protheus.doc} Financial.prw - Criação de serviço Rest para Ações Relacionadas 
/*                                                     a área financeira
@author Alessandro Figueiredo
@since 08/12/2015
/*/
//-------------------------------------------------------------------

#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

 
//----------------------------------------------------------------------------------------------------

//Manutenção de comissões - Gera Contas a Pagar

//Serviço chamando usa rotina que NÃO precisa de posicionamento
WSRESTFUL AddPaymentBillForComission DESCRIPTION "Gera contas a pagar para manutenção de comissões" PATH "/first/api/v1/AddPaymentBillForComission" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Gera contas a pagar para manutenção de comissões" PATH "";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL

WSMETHOD POST PATHPARAM idUrlParam WSREST AddPaymentBillForComission	


Return SmActionREST(self, "", {|| sm1m130(,6) }, .T.) //EXIGE CORPO DA API


//--------------------------------------------------------------------------------------------

//----------------------------------------------------------------------------------------------------

//Movimentação Bancária - Transferência

//Serviço chamando usa rotina que NÃO precisa de posicionamento
WSRESTFUL bankTransfer DESCRIPTION "Transferência de Valores em Movimentação Bancária" PATH "/first/api/v1/bankTransfer" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Transferência de Valores em Movimentação Bancária" PATH "";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL

WSMETHOD POST PATHPARAM idUrlParam WSREST bankTransfer


Return SmActionREST(self, "", {|| SM1M030(6) }, .T.) //EXIGE CORPO DA API


//--------------------------------------------------------------------------------------------
/*
Exemplo de conteúdo via REST
{
	"sourceBankId": "MDMzLDk5OTksOTk5OTk5OTk5",
	"sourceCategoryId": "05",
	"destinationBankId": "MDAxLDk5OTksOTk5OTk5OQ==",
	"destinationCategoryId": "0101",
	"movementType": "1",
	"value": 100.00,
	"documentClearing": "TRANSF001",
	"creditDate": "20160921"
}
*/