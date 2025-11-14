/*/{Protheus.doc} buscaCEP
	Rotina que consome a API do VIACEP para buscar dados do endereço do cliente ou fornecedor

    api: http://viacep.com.br/ws/

@author Rodrigo Bighetti
@since 14/05/19
@version 1.0
@return Nil
/*/

#include "protheus.ch"
#include "totvs.ch"

user function buscaCEP(cTipo,cCep)
    local aArea := GetArea()

    local cUrl  := "http://viacep.com.br/ws/"

    local oJson 
    local oRest 

    local cJson := ""
    local cPath := ""

    default cCep := "00000000"

    /* usado para tratar os dados retornados */
    oJson := JsonObject():new()   

    /* responsavel por consumir dados da API */
    oRest := FwRest():New(cUrl)   

    cPath := cCep + '/json'
    oRest:setPath(cPath)

    /* testa a conexão com a api */
    if oRest:get()
        /* converte para UTF8 padrão protheus */
        cJson := DecodeUtf8(oRest:getResult())

        /* carrega o objeto com os dados do json */
        oJson:FromJson(cJson)

        if cTipo == "C" /* é cliente */
            /* Atribui aos campos do sistema o retorno da API */
            M->A1_END       := oJson['logradouro']
            M->A1_BAIRRO    := oJson['bairro']
            M->A1_MUN       := oJson['localidade']
            M->A1_EST       := oJson['uf']

        else /* é fornecedor */
            /* Atribui aos campos do sistema o retorno da API */
            M->A2_END       := oJson['logradouro']
            M->A2_BAIRRO    := oJson['bairro']
            M->A2_MUN       := oJson['localidade']
            M->A2_EST       := oJson['uf']
        endIf
    else
        MsgStop(oRest:getLastError())
    endif   

    restArea(aArea)
return &(ReadVar())