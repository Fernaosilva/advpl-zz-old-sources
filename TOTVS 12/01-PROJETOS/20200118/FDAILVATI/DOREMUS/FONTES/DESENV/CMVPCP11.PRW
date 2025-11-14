#include 'protheus.ch'
#include 'parmtype.ch'
/*
================================================================================================
Programa.:              CMVPCP11
Autor....:              Atilio Amarilla
Adaptação:				Fernando Silva
Data.....:              08/08/2019
Descricao / Objetivo:   Integração PROTHEUS - PCP x MES
Doc. Origem:            
Solicitante:            Cliente doremus
Uso......:              
Obs......:              Atualização de Empenho com Lote e Quantidade pesasa (MES). PE MATI681INT
================================================================================================
*/
User Function CMVPCP11(oXml)

	Local aRet	:= {}
	Local aArea	:= GetArea() //ParamIXB
	Local aArea	:= GetArea()
	Local aAreaSD4 := SD4->(GetArea())

    aAdd(aRet, .T.) // Irá executar a rotina padrão
    aAdd(aRet, .T.) // XML importado com sucesso
    aAdd(aRet, " ") // Como não houve erro, o terceiro parâmetro deve estar em branco.

	//Variável oXml é de escopo PRIVATE, definida nos fontes padrão.
	
	
	ConOut("U_CMVPCP11 - "+DTOC(Date()) + " - " + Time())
	If Type("oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfWasteAppointments:_WasteAppointment:_WasteCode:Text") != "U" .And. ;
	   !Empty(oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfWasteAppointments:_WasteAppointment:_WasteCode:Text)
	
	Else //Dados para Localização do Empenho
	cNumOrd	:= oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfSupplyOrders:_SupplyOrder:_ProductionOrderNumber:Text
	cNumOrd	:=	Stuff( Space(TamSX3("D3_OP")[1]) , 1 , Len(cNumOrd) , cNumOrd )
	
	cCodPro	:= 	oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfSupplyOrders:_SupplyOrder:_MaterialCode:Text
	cCodPro	:=	Stuff( Space(TamSX3("D3_COD")[1]) , 1 , Len(cCodPro) , cCodPro )
	
	nQtdEmp := oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfSupplyOrders:_SupplyOrder:_UsedQuantity:Text
	nQtdEmp := Stuff( Space(TamSX3("D3_QUANT")[1]) , 1 , Len(nQtdEmp) , nQtdEmp )
	
	cLotEmp := oXml:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfSupplyOrders:_SupplyOrder:_LotCode:Text
	cLotEmp := Stuff( Space(TamSX3("D3_LOTECTL")[1]) , 1 , Len(cLotEmp) , cLotEmp )
	
	SD4->(DbSetOrder(1)) //Filial + Produto + OP
	SD4->(DBGOTOP())
	
	IF SD4->(DbSeek(xFilial("SD4")+cCodPro+cNumOrd))
	ConOut("RecLock")
	Reclock("SD4",.F.)
	
	SD4->D4_QUANT := val(nQtdEmp)
	SD4->D4_QTDEORI := val(nQtdEmp)
	SD4->D4_LOTECTL := cLotEmp
	
	
	SD4->(MSUNLOCK())
	ConOut("MATI681INT - U_CMVPCP11 - "+cNumOrd+cCodPro+"|"+nQtdEmp+"|"+cLotEmp+"|"+DTOC(Date()) + " - " + Time())
	Else
	ConOut("MATI681INT - U_CMVPCP11 - "+cNumOrd+cCodPro+"|"+nQtdEmp+"|"+cLotEmp+"|"+"Empenho nao Encontrado")
	EndIF
			
	aRet[1] := .F.
EndIf

return aRet
