#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL Bordero DESCRIPTION "Servico Rest de Bordero" PATH "/first/api/v1/Bordero"  MODULE "001"
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL
	WSDATA model as STRING OPTIONAL

	WSMETHOD POST DESCRIPTION "Metodo Criacao de Bordero" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD GET DESCRIPTION "Metodo Consulta de Bordero" WSSYNTAX "/first/api/v1/Bordero/{id} || /first/api/v1/Bordero?";
		PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "Metodo Exclusao de Bordero" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST Bordero

Return SmActionREST(self, "", { "M260API001", {} }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/Bordero
{
   bankid                   : "MDAxLDAxMjQ0LDAwMDAwNTI2MTc=",
   contract                 : "BANCO DO BRASIL",
   transactioncode          : "01",
   historical               : "Teste de historico",
   operatingdate            : "20151009",
   interestrate             : 50.45,
   accountreceivableids : [
       "MDAwMDA5NjEwLCwyLDAwMDAwMywxLDAxMDE=","MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE="
   ]
}
*/
//------------------------------------------------

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE Bordero

If Len(::aUrlParms) > 0
	::idUrlParam := ::aUrlParms[1]
EndIf

Return SmFApiGet(self, "bordero")

/* Modelo
GET: http://localhost:8087/cnpj/first/api/v1/Bordero
*/
//------------------------------------------------

WSMETHOD DELETE PATHPARAM idUrlParam WSREST Bordero

Return SmActionREST(self, "", { "M260API002", {self:idUrlParam} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
DELETE: http://localhost:8087/cnpj/first/api/v1/Bordero/000012
*/
//------------------------------------------------
//------------------------------------------------

Function SmArrIdTit(cNumBor)

Local aTitulos := {}

Local aArea := GetArea()

DbSelectArea("SEN")
DbSetOrder(3)  //EN_FILIAL+EN_NUMBOR+EN_PESSOA+EN_NUM+EN_PARCELA+EN_TIPO+EN_SERIE+EN_FILORIG

DbSeek(xFilial("SEN") + cNumBor)

Do  While !( Eof() ) .And. (EN_FILIAL+EN_NUMBOR == xFilial("SEN")+cNumBor)

	aadd(aTitulos, SmRestKeyId({'EN_NUM','EN_PARCELA','EN_TIPO','EN_PESSOA','EN_SERIE','EN_FILORIG'}))

	DbSkip()
EndDo

RestArea(aArea)

Return aTitulos

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL AccountReceivableRemoveBordero DESCRIPTION "Servico Rest de Exclusao de Titulo do Bordero" PATH "/first/api/v1/AccountReceivableRemoveBordero"  MODULE "001" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Exclusao de Titulo do Bordero" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Exclusao de Titulo do Bordero" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountReceivableRemoveBordero

Return SmActionREST(self, "accountsReceivable", { "M260Exclui", {} }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST AccountReceivableRemoveBordero

Return SmActionREST(self, "accountsReceivable", { "M260Exclui", {} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountReceivableRemoveBordero/MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE=
*/
//--------------------------------------------------------------------------------------------------------------------------

