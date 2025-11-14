/* - Emb/Des
Funcao      : UISDBBD2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UISDBBD2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDBBD2(o)}}  }
   oUpd:cTitulo    := "Ajustes na rotina de Embarque e Desembaraço"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Embarque/Desembaraço (EICDI501/EICDI502) para uma melhor visualização dos índices de buscas dos processos e cadastro de novos registros na consulta padrão “SWZ”. "
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T. 

*-------------------------*
Static Function UISDBBD2(o)
*-------------------------*
  
//           INDICE  ,ORDEM    ,CHAVE                                                                                            ,DESCRICAO                                                             ,DESCSPA                 ,DESCENG                 ,PROPRI    ,F3      ,NICKNAME    ,SHOWPESQ
AADD(o:aSix,{"SW6"   ,"2"      ,"W6_FILIAL+DTOS(W6_DT_DESE)+DTOS(W6_DT)+DTOS(W6_CHEG)+DTOS(W6_DT_EMB)"                           ,"Dt Desembar. + Dt Pagto.Imp +Dt Atracacao + Dt Embarque"             ,                        ,                        ,          ,        ,            ,        })

//CFO
Aadd(o:aSXB,{ "SWZ"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"     ,"Incluye Nuevo"       ,"Add New"             ,'01#OP100INCLUI("SWX",,3)'     ,""                          })

//Nota fiscal
Aadd(o:aSX3,{        ,          ,"F1_CTR_NFC"      ,          ,12           ,              ,      ,      ,   ,      ,      ,       ,          ,           ,   ,               ,      ,          , ,         ,           ,          ,            ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })

Return Nil