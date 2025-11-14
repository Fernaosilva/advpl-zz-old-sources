#include "Ap5Mail.ch"

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : F0100105
// Param  : cRotina
// Return : 
// Ponto Entrada : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 12/05/15 | eduardo.hubsch    | Realiza a validação das operações de menu   | 365934
//          | TOTVS             | para registros que não sejam alvo da        | 
//          |                   | customização                                | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function F0100105(cRotina)
	Local aArea 		:= GetArea()
	Local cQuery		:= ""
	Local cAliasTrb	:= ""
	Local lBloq		:= .F.

	BeginSQL Alias "SDSTMP"
		SELECT SDS.DS_FILIAL, SDS.DS_DOC, SDS.DS_SERIE, SDS.DS_FORNEC, SDS.DS_LOJA, SDS.DS_ARQUIVO, SDS.DS_XANDAM
		FROM %Table:SDS% SDS
		WHERE SDS.DS_OK = %Exp:cMarca% AND SDS.DS_STATUS != 'P' AND SDS.%NotDel%
	EndSQL

	While !SDSTMP->(EOF())
		If  "EXCLUIR" $ Upper(cRotina)
			If !Empty(SDSTMP->DS_XANDAM) .And. !(AllTrim(SDSTMP->DS_XANDAM) $ '1||2|5|6') //--> Realiza exclusão apenas para Pendente Portaria e Rejeitado Almoxarifado. 
				Aviso('Atenção','Não é possível excluir este registro, o XML já está em andamento na rotina específica' + CHR(13) + CHR(10);
				 +'do Almoxarifado ou Recebimento Fiscal.',{'Ok'})	
				lBloq := .T.
				EXIT
			EndIf
		Else
			If AllTrim(SDSTMP->DS_XANDAM) <> ''
				Aviso('Atenção','Não é possível executar esta ação para notas fiscais com tratamento específico.' + CHR(13) + CHR(10);
				 +'Acesse a rotina especifica de Portaria.',{'Ok'})	
				lBloq := .T.
				EXIT
			EndIf
		EndIf
		SDSTMP->(dbSkip())
	End

	SDSTMP->(dbCloseArea())

	RestArea(aArea)

	If !lBloq
		&cRotina
	EndIf


	RestArea(aArea)
Return