#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITULMPW
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Update para implementação da Integração Comex Data
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 12/02/2016 :: 12:48
*/
*--------------------------*
User Function UITULMPW(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITULMPW(o)}} }
   oUpd:cTitulo     := "Integração Comex Data QA X Easy Import Control"
   oUpd:cDescricao  := "Implementado melhoria denominada “ComexData QA” (Qualified Access) que possibilita o acesso automático ao portal ComexData a partir da manutenção de NCM, " +; 
                       "de forma a agilizar o acesso ao conteúdo relacionado às NCMs, roteiros de comércio exterior e buscas por legislação. " +;
                       "Para sua utilização é necessário possuir um usuário válido no portal ComexData."

                       
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function UITULMPW(o)
*-----------------------------*

   o:TableData("MENU",{"SIGAEIC","CD100CDQA"     ,{"Consultas"}  ,                ,{"Comex Data QA","Comex Data QA","Comex Data QA"},"1" ,{"EWQ"},"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEIC","CD100CFQA"     ,{"Consultas"}  ,                ,{"Config Comex Data QA","Config Comex Data QA","Config Comex Data QA"},"1" ,{"EWQ"},"xxxxxxxxxx","0"  })
   o:DelTableData("MENU",{"SIGAEIC","CD100Confs" ,{"Consultas"}  ,                ,{"Config Comex Data","Config Comex Data","Config Comex Data"},"1" ,{"EWQ"},"xxxxxxxxxx","0"  })
   
   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                              ,"X6_DESC1" ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0061" ,"L"      ,"Define a integração Comex Data QA X Easy Import Co"      ,"ntrol"    ,""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      })
   
Return NIL