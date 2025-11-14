/*
Funcao      : UTFLIL1
Objetivos   : Exclusão das rotinas Inform. Carta Remessa e Carta Remessa do módulo de Importação
Autor       : Diogo Felipe dos Santos
Data/Hora   : 24/07/12 - 15:35
*/
*----------------------*
User Function UTFLIL1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UTFLIL1(o)}} }     
   oUpd:cTitulo    := "Exclusão das rotinas Inform. Carta Remessa e Carta Remessa do módulo de Importação"
   oUpd:cDescricao := "Este Update exclui os menus de Inform. Carta Remessa e Carta Remessa do módulo de Importação, já que estas rotinas são exclusivas do módulo de Exportação"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UTFLIL1(o)
*-------------------------*
             
   //Estrutura padrao:   MODULO    ,FUNÇÃO      ,CAMINHO                   ,FUNÇÃO SUPERIOR, TITULO PORT.        ,TITULO ESP.         ,TITULO ENG.          ,TIPO,TABELAS,ACCESS      ,OWNER
   o:DelTableData("MENU",{"SIGAEIC","EI200CADIN",{"Atualizações","Tabelas"},               ,{"Inform. Carta Reme","Inform. Carta Rem.","Rem.letter Inform."},"1" ,{}     ,"xxxxxxxxxx","0" }) 
   o:DelTableData("MENU",{"SIGAEIC","EI200INTIT",{"Atualizações","Tabelas"},               ,{"Carta Remessa"     ,"Carta Envio"       ,"Rem.letter"        },"1" ,{}     ,"xxxxxxxxxx","0" }) 
   
Return Nil