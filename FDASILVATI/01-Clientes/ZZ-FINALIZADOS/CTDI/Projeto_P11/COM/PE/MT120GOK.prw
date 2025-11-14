//***************************************************************************************************************************//
// Programa......: MT120G0K.PRW                                                                                              //
// Programador...: HAP - SIGASIS                                                                                             //
// Data Criação..: 20/09/2014                                                                                                //
// Data Alteração: 21/09/2014                                                                                                //
// Descrição.....: Ponto de Entrada no botão do Pedido de Compras --> Grava as informações da OBS conforme padrão do Cliente // 
// Observações...: Alterado o tamanho do campo C7->OBS de 30 para 230 posições                                               //      
//***************************************************************************************************************************//


User Function MT120GOK()

Local cA120Num
Local l120Inclui
Local l120Altera
local l120Deleta

cA120Num	:= ParamIxb[1]
l120Inclui	:= ParamIxb[2]
l120Altera	:= ParamIxb[3]
l120Deleta	:= ParamIxb[4]

/*
If !l120Deleta
   If SC7->(dbSetOrder(1), dbSeek(xFilial("SC7")+cA120Num))
      While SC7->(!Eof()) .And. SC7->C7_FILIAL == xFilial("SC7") .And. SC7->C7_NUM = cA120Num .And. SC7->C7_ITEM == "0001"
         If RecLock("SC7",.f.)
            SC7->C7_OBS := "Somente será aceito a mercadoria se na sua NF constar o No. do respectivo pedido de compras. O arquivo XML deverá ser encaminhado para nfe@ctdi.com / Os pagamentos serão realizados todas as quartas e quintas, exclusivamente."
            MsUnlock()
         Endif
         SC7->(dbSkip(1))
      Enddo
    Endif
Endif 
*/               

Return Nil