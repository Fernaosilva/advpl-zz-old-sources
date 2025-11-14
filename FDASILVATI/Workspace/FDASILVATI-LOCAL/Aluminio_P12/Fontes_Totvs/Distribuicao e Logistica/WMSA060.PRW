#include 'WMSA060.CH'  

#DEFINE WMSA06001 "WMSA06001"
#DEFINE WMSA06002 "WMSA06002"

Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)
//---------------------------------------------------------------------------
/*/{Protheus.doc} WMSA060
Cadastro de Local

Local e o endereco externo ao galpao do armazem, pode ser
o patio ou uma doca,e utilizado para o devido
posicionamento do veiculo durante sua movimentacao
para carregar ou descarregar produtos
@author Equipe ABPL
@since 05/12/2000
@version 2.0
/*/
//---------------------------------------------------------------------------
Function WMSA060()
	If !AMiIn(39,42) //-- Somente autorizado para OMS e WMS
		Return Nil
	EndIf
	
	AxCadastro('DC9',OemToAnsi(STR0001),'WMSA060DEL()') // Cadastro de Locais
Return NIL

/*---------------------------------------------------------------------------
---WMSA060DEL
---Trata a delecao de Locais Externos
---Equipe ABPL 05/12/2000
---------------------------------------------------------------------------*/
Function WMSA060DEL()
Local aAreaAnt   := GetArea()
Local aAreaDCA   := DCA->(GetArea())
Local aAreaDCC   := DCC->(GetArea())
Local lRes       := .F.

	DCA->(dbSetOrder(1))
	DCC->(dbSetOrder(1))
	If DCA->(dbSeek(xFilial('DCA')+DC9->DC9_LOCAL, .F.))
		WmsMessage(STR0002,WMSA06001) //Não foi possível excluir o local, pois o mesmo é utilizado no cadastro de movimentaçao de veículos.
	ElseIf DCC->(dbSeek(xFilial('DCC')+DC9->DC9_ESTFIS+DC9->DC9_LOCAL, .F.))
		WmsMessage(STR0003,WMSA06002) //Não foi possível excluir o local, pois o mesmo possui cargas associadas.
	Else
		lRes := .T.
	EndIf
	
	RestArea(aAreaDCC)
	RestArea(aAreaDCA)
	RestArea(aAreaAnt)
Return lRes