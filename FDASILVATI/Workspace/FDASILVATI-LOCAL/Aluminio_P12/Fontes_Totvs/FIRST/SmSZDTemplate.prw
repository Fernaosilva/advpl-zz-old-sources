#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZDTemplate
Programa que executa template da tabela SZT - Template de exportação de registros - Integração PDV.

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZDTemplate()
Local aTemplate

If SmCanTemplate("SZD")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SZD", aTemplate)
	Endif
EndIf


Return .T.

Static Function template()
Local aRet       := {}

aAdd(aRet,{'ZD_ORDEM','ZD_CODIGO','ZD_VERSAO','ZD_DESCRI','ZD_STATUS','ZD_TABELA','ZD_WEBSERV','ZD_TIPO','ZD_UMOVID','ZD_INDICE','ZD_INDUMOV','ZD_UBUSCA','ZD_UCONDIC','ZD_UVERID','ZD_UINCLUI','ZD_UALTERA'})
aAdd(aRet,{"010","001","A","Cadastro de Vendedores","1","SA1","agent","1","",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        NS"+'"'+"","SA1->( (A1_UMOVME == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"N"+'"'+") .And. (A1_VEND == "+'"'+"S"+'"'+") )","","agent.xml","agent/<idR>.xml"})
aAdd(aRet,{"020","001","B","Cadastro de Vendedores","1","SA1","agent","1","",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        SS"+'"'+"","SA1->( (A1_UMOVME == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"S"+'"'+") .And. (A1_VEND == "+'"'+"S"+'"'+") )","","agent.xml","agent/<idR>.xml"})
aAdd(aRet,{"030","002","A","Cadastro de Clientes","1","SA1","serviceLocal","1","",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        SN"+'"'+"","SA1->( (A1_UMOVME == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"S"+'"'+") .And. (A1_VEND == "+'"'+"N"+'"'+") )","","serviceLocal.xml","serviceLocal/<idR>.xml"})
aAdd(aRet,{"040","003","A","Cadastro de Produtos","1","SB1","item","1","",1,9,"xFilial("+'"'+"SB1"+'"'+")+"+'"'+"1        "+'"'+"","SB1->( (B1_UMOVME == "+'"'+"1"+'"'+") .And. Empty(B1_MSEXP) )","","item.xml","item/<idR>.xml"})
aAdd(aRet,{"050","004","A","Condicao de Pagamento","1","SE6","customEntityEntry","2","",1,3,"xFilial("+'"'+"SE6"+'"'+")+"+'"'+"1        "+'"'+"","SE6->( (E6_UMOVME == "+'"'+"1"+'"'+") .And. Empty(E6_MSEXP) )","customEntity.xml?alternativeIdentifier=SE6","customEntity/<idE>/customEntityEntry.xml","customEntity/<idE>/customEntityEntry/<idR>.xml"})

Return aRet