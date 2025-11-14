#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

#DEFINE LOG_AUDITORIA_NOVO_AUTORIZADOR "auditoria_novo_autorizador.log"

WSRESTFUL WsPls DESCRIPTION "Servico REST para o software de gestão SIGAPLS" FORMAT APPLICATION_JSON
        
    WSMETHOD POST grvAuditoria DESCRIPTION "POST para gravar uma guia em auditoria";
        WSsyntax "grvAuditoria";
        PATH "grvAuditoria" PRODUCES APPLICATION_JSON   
    
END WSRESTFUL


WSMETHOD POST grvAuditoria WSSERVICE WsPls
    
    Local cJson := self:getContent()
    Local JParser := JSonParser():New()
    Local hMapAtend := nil
    Local oAtend := nil
    Local cGuia := ""

    JParser:setJson(cJson)
    hMapAtend := JParser:parseJson()

    PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] WSPLS GRVAUDITORIA: SERVIÇO DE LOG INICIO PROCESSAMENTO ",LOG_AUDITORIA_NOVO_AUTORIZADOR)

    if JParser:isJsonValid()
        if "consultaGuia" $ cJson
            oAtend := AutConsulta():New(hMapAtend)
            cGuia := "GUIA DE CONSULTA"
        elseif "sadtSolicitacaoGuia" $ cJson
            oAtend := AutExame():New(hMapAtend)
            cGuia := "GUIA DE SP/SADT"
        endIf

        oAtend:insert()
        
        Self:SetResponse('{"complete": true }')
        PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] WSPLS GRVAUDITORIA: " + cGuia + " GRAVADA  ",LOG_AUDITORIA_NOVO_AUTORIZADOR)
    else
        Self:SetResponse('{"msgError": "JSON Inválido", "complete": false }')
        PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] WSPLS GRVAUDITORIA: JSON INVÁLIDO (" + cJson + ")",LOG_AUDITORIA_NOVO_AUTORIZADOR)
    endIf

Return .T.
