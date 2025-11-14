#Include 'Protheus.ch'
#Include 'RESTFUL.ch'

WSRESTFUL PurchaseOrderAuthorize DESCRIPTION "API para retornar faturamento total (notas nao canceladas)" PATH "/first/api/v1/PurchaseOrderAuthorize" MODULE "002"
WSDATA model as string
WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Retorna informações de legenda de um resource" ; //"Cria um novo recurso (Role)"
				PATH "{idurlParam}"
				

END WSRESTFUL

WSMETHOD POST PATHPARAM idUrlParam WSREST PurchaseOrderAuthorize

Return SmActionREST(self, "purchaseOrder2", {|| SM2M030("SC7",, 8) }, .F. /*Não Precisa do conteudo/corpo*/)