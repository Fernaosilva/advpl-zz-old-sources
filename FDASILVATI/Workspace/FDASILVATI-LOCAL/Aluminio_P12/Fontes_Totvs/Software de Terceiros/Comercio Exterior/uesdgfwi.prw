/*
Funcao      : UESDGFWI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
              para utilização da quebra da estufagem por OIC.
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UESDGFWI(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UESDGFWI(o)}} }
   oUpd:cTitulo    := "Quebra da Estufagem por OIC"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de 'Estufagem' (EECAE100), para ambientes que realizam exportação de café permitindo que seja utilizado o OIC (Organização internacional de Café) como quebra de embalagem na estufagem, possibilitando visualizar as mercadorias estufadas e não estufadas, container com as mercadorias carregadas, código e quantidade de mercadoria de cada OIC."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESDGFWI(o)
*-------------------------*
   //Tabela de Estufagem
   //Aadd(o:aSX3,{"EYH"        ,"23"       ,"EYH_CHAVE"  ,"C"       ,20           ,0            ,"Chave"        ,               ,                      , "Chave"                   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EYH"        ,"23"       ,"EYH_CHAVE"  ,"C"       ,20           ,0            ,"Chave"        ,               ,                      , "Chave"                   ,                      ,                      , ""          ,""          ,EEC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""           ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"         ,""         ,            ,           ,           ,            ,           ,         })

   //Parametro para quebra da estufagem por OIC
   //Aadd(o:aSX6,{ "  "       ,"MV_AVG0199" ,"L"       ,"Define a quebra da estufagem por OIC"    ,""               ,""             ,""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,""           ,""           ,"S"         ,"S"      ,""        ,""       ,""         ,""         ,""         })
   o:TableData("SX6"  ,{ "  "       ,"MV_AVG0199" ,"L"       ,"Define a quebra da estufagem por OIC"    ,""               ,""             ,""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,""           ,""           ,"S"         ,"S"      ,""        ,""       ,""         ,""         ,""         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_USADO"},2)
   o:TableData("SX3"  ,{"EYH"       ,"04"      ,"EYH_ID"    ,"C"      ,6           ,EEC_USADO})
   
   o:TableData("MENU"   ,{"SIGAEEC","EasyTemplate" ,{"Miscelanea"}                  ,               ,{"Templates"              ,"Templates"              ,"Templates"          }    ,"1"  ,{""             }       ,"xxxxxxxxxx","0"     })
   o:TableData("MENU"   ,{"SIGAEIC","EasyTemplate" ,{"Miscelanea"}                  ,               ,{"Templates"              ,"Templates"              ,"Templates"          }    ,"1"  ,{""             }       ,"xxxxxxxxxx","0"     })


Return NIL
