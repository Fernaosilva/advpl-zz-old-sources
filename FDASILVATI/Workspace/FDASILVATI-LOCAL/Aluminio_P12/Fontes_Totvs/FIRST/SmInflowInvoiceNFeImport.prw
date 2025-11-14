#Include 'Protheus.ch'
#Include 'RESTFUL.ch'
#Include 'ISAMQry.ch'

WSRESTFUL SmInflowInvoiceNFeImport DESCRIPTION "API para importação de NFe de entrada" PATH "/first/api/v1/SmInflowInvoiceNFeImport" MODULE "002"
WSDATA model as string
WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Retorna informações de legenda de um resource" ; //"Cria um novo recurso (Role)"
				PATH ""
				

END WSRESTFUL


/*
Json esperado:
{
	"Content": "Conteúdo do xml em base64",
	"Personid": "(obrigatório) Id da pessoa a qual emissora do documento. Caso a nfe possua o CNPJ/CPF do emissor, a pessoa indicada aqui deverá ter o mesmo CNPJ/CPF",
	"Carrierid": "Id da transportadora. Se não informado, o Sistema buscará por uma transportadora que o CNPJ seja igual ao indicado na NFe. Este campo só será usado caso haja indicação de transportadora na NFe",
	"Products": [ //OBS: Esta propriedade serva para fazer o de-para entre nfe e Sistema. Caso não seja informada, o Sistema tentará fazer a associação baseado no cadastro de produto x fornecedor. Se informado, o Sistema associará e atualizará o cadastro de produto x fornecedor. Um erro será retornado caso haja qualquer divergência entre o que já está cadastrado e o que estiver informado neste parâmetro
		{
			"nfeProductId": "id do produto indicado na NFe",
			"productId": "id do produto esperado no Sistema"
		},
		...
	]
}
*/
WSMETHOD POST WSREST SmInflowInvoiceNFeImport

Return SmActionREST(self, "", {|| SM2M040("SF1",, 9) }, .T. /*Não Precisa do conteudo/corpo*/)

Function _NFIMPTST()
Local oDados := Array(#)
Local oErr
Local cXml
Private ____xDados := oDados

//O arquivo tem que existir para o teste ser válido
cXml := File2Str("C:\temp\xmlnfe\importa.xml")

If Empty(cXml)
	Alert("arquivo C:\temp\xmlnfe\importa.xml não existe ou está em branco!")
EndIf

cXml := Encode64(cXml)

oDados[#"content"] := cXml

TRY
	SM2M040("SF1",, 9)
CATCH TO oerr
	//É para dar erro porque o personId está vazio
	MsgInfo(oerr:Description)
ENDTRY

//Preencher com código que exista na base e que não bata com o cnpj do xml
//oDados[#"personId"] := "" 
//TRY
//	SM2M040("SF1",, 9)
//CATCH TO oerr
//	//É para dar erro porque o cnpj da pessoa indicada no personid não bate com o da base
//	MsgInfo(oerr:Description)
//ENDTRY


//Preencher com código que exista na base e que bata com o cnpj do xml
//oDados[#"personId"] := "" 
//TRY
//	SM2M040("SF1",, 9)
//CATCH TO oerr
//	//Pode dar erro de transportadora, dependendo do XML
//	MsgInfo(oerr:Description)
//ENDTRY

//Para os testes abaixo, é importante garantir que todas as intrações anteriores vão dar problema
//Preencher com código que exista na base e que bata com o cnpj do xml
//oDados[#"personId"] := "" 
//TRY
//	SM2M040("SF1",, 9)
//CATCH TO oerr
//	//Pode dar erro de transportadora, dependendo do XML
//	MsgInfo(oerr:Description)
//ENDTRY