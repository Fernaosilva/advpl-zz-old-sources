#Include "PROTHEUS.CH"
#Include "STDNFCE.CH"
#Define _AUTORIZADA "0"
#Define _REJEITADA "1"
#Define _CANCELADA "2"
#Define _INUTILIZADA "3"
#Define _DENEGADA "4"
#Define _CONSULTA "5"
#Define _OUTROS "6"
#Define _LOTE "7"



Static aStatus := NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} STDNFCdSt
Retorna o Status da NFce
@param cCodStatus		Código do Status
@param cMensagem		Mensagem de Retorno
@author  Varejo
@version P11.8
@since   11/02/2016
@return  cRet						Código do Retorno Protheus
@obs
@sample STDNFCdSt(cCodStatus, cMensagem)
/*/
//-------------------------------------------------------------------
Function STDNFCdSt(cCodStatus, cMensagem)
Local cRet := "" //Código do Retorno Protheus
local nPos := 0 //Retorno

Default cCodStatus := ""
Default cMensagem := ""


If aStatus == NIL
	aStatus := Array(17)
	//aFill(aStatus, {})
	aStatus[1] := {"100","100",STR0001,  _AUTORIZADA}//Autorizado o uso da NF-e"      
	aStatus[2] := {"101","101",STR0002, _CANCELADA}//"Cancelamento de NF-e homologado"
	aStatus[3] := {"102","102",STR0003, _INUTILIZADA} //"Inutilização de número homologado"
	aStatus[4] := {"103","103",STR0004,  _OUTROS} //"Lote recebido com sucesso"
	aStatus[5] := {"104","104",STR0005, _LOTE}//"Lote processado"
	aStatus[6] := {"105","105",STR0006, _LOTE}//"Lote em processamento"
	aStatus[7] := {"106","106",STR0007, _OUTROS} //"Lote não localizado"
	aStatus[8] := {"107","107",STR0008, _OUTROS}//"Serviço em Operação"
	aStatus[9] := {"108","108",STR0009, _OUTROS}//"Serviço Paralisado Momentaneamente (curto prazo)"
	aStatus[10] := {"109","109",STR0010, _OUTROS} //"Serviço Paralisado sem Previsão"
	aStatus[11] := {"110","110",STR0011,  _DENEGADA}//"Uso Denegado"
	aStatus[12] := {"111","111",STR0012,  _CONSULTA}//"Consulta cadastro com uma ocorrência"
	aStatus[13] := {"112","112",STR0013,  _CONSULTA}//"Consulta cadastro com mais de uma ocorrência"
	aStatus[14] := {"201","299",STR0014,  _REJEITADA}//"Rejeitada"
	aStatus[15] := {"301","301", STR0015, _DENEGADA} //"Denegada"
	aStatus[16] := {"401","796",STR0014, _REJEITADA} //"Rejeitada"
	aStatus[17] := {"999","999", STR0016, _DENEGADA} //"Outros"	
	
EndIf


If ( nPos := aScan(aStatus, { |x| x[1] >= cCodStatus .and. x[2] <= cCodStatus  } ) ) > 0	
	cRet := aStatus[nPos, 4]
	cMensagem := aStatus[nPos, 3]
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STDNFCdSt
Retorna as vendas confirme o status
@param cCodStatus		Código do Status
@author  Varejo
@version P11.8
@since   11/02/2016
@return  aOrc				Orçamentos onde
[1] - Recno
[2] - Numero do Orçamento
[3] - Numero do Documento Fiscal
[4] - Serie do Documento Fiscal
[5] - Protocolo da nfce
@obs
@sample STDNFCSt(cSitua)
/*/
//-------------------------------------------------------------------
Function STDNFCSt(cSitua)
Local aOrc  := {} //Array de Orçamento
Local aSL1 := SL1->(GetArea()) //WorkArea SL1
Local cFil := xFilial("SL1") //Filial SL1
Local lProt := SL1->(FieldPos("L1_PRONFCE")) > 0 //Protocolo NFCe

SL1->(DbSetOrder(9)) //L1_FILIAL+L1_SITUA+L1_PDV+L1_DOC   

// Procura registro conforme o status
SL1->(DbSeek(cFil+cSitua))
Do While !SL1->(Eof()) .AND. SL1->(L1_FILIAL + L1_SITUA) == cFil+cSitua
	aAdd(aOrc, { SL1->(Recno()), SL1->(L1_NUM), SL1->L1_DOC, SL1->L1_SERIE,IIf(lProt,SL1->L1_PRONFCE ,"") })
	SL1->(DbSkip(1))
EndDo

RestArea(aSL1)

Return aOrc

//-------------------------------------------------------------------
/*/{Protheus.doc} STDNFCdSt
Atualiza o L1_SITUA e o numero do protocolo
@param nRegistro Recno da Tabela
@param cSitua Situação
@param cProtNFCe Protocolo
@author  Varejo
@version P11.8
@since   11/02/2016
@obs
@sample STDNFCEGSt(nRegistro, cSitua, cProtNFCe)	
/*/
//-------------------------------------------------------------------
Function STDNFCEGSt(nRegistro, cSitua, cProtNFCe)		

Default nRegistro := 0 
Default cSitua := ""
Default cProtNFCe := ""

If nRegistro > 0 .AND. !Empty(cSitua)
	SL1->(DbGoto(nRegistro))
	RecLock("SL1", .f.)
	SL1->L1_SITUA := cSitua
	If !Empty(cProtNFCe) .AND. SL1->(FieldPos("L1_PRONFCE")) > 0
		SL1->L1_PRONFCE := cProtNFCe
	EndIf
	SL1->(MsUnlock())
EndIf

Return

