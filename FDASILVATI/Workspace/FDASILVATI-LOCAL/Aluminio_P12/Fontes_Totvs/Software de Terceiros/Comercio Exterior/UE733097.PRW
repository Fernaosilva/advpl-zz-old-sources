/*
Funcao      : UE733097
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atulização do HELP, AVG0000633, usado ao tentar alterar, ou excluir uma fatura no EEC
              que tem origem no SIGAFAT
Autor       : Ivo Santana Santos
Data/Hora   : 12/01/2011 - 11:00hrs
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UE733097(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE733097(o)}} }
   oUpd:cTitulo    := "Alteração do help AVG0000633"
   oUpd:cDescricao := "Este Update implementa a alteração do help AVG0000633 na rotina de Notas Fiscais (EECAE101), possibilitando que a mensagem 'Não podem as Notas Fiscais ficarem alte-radas/excluídas no SIGAEEC' fosse alterada para 'As notas fiscais não podem ser alteradas/excluídas no SIGAEEC.' assim visando a melhor compreensão do usuário. O help será exibido ao tentar alterar ou excluir uma fatura que tenha sido gerada no SIGAFAT."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UE733097(o)
*-------------------------*

     
   ///////////////////////////////////                                                                                                                                                                                                                                                                                                                                                                                            
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
   Aadd(o:aHelpProb, {"AVG0000633",{'As notas fiscais não podem ser',;
                                       'alteradas/excluidas no SIGAEEC.' }})  
                                                                                                    

Return o:cTexto 


