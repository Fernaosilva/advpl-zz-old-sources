/*
Funcao      : UISDIINI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
              Correção do texto de help (F1) do campo W2_NUM_PO
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDIINI(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDIINI(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Ajuste no Help (F1) do campo Nº PO (W2_PO_NUM)"
   oUpd:cDescricao := "Este Update implementa ajustes no dicionário SX3 atualizando o texto exibido ao acionar a tecla F1 sobre o campo 'Nº PO' (W2_PO_NUM) na manutenção do Purchase Order (EICPO400)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDIINI(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*


   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   AAdd(o:aHelpProb,{"W2_PO_NUM",{"Informe o número deste pedido de compra","(purchase order).","Para ativar a numeração automática do","PO, utilize o parâmetro MV_NRPO, via",'"Configurador".'}})

   //Return cTexto - Pode ser retornado texto para o log do update.
   
Return NIL