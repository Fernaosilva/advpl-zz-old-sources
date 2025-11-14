/*
Funcao      : UI082822
Parametros  : 
Retorno     : 
Objetivos   : Atualização de dicionários e inclusão de índice
Autor       : Diogo Felipe dos Santos
Data/Hora   : 12/08/10 - 17:55
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI082822(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI082822(o)}} }
   oUpd:cTitulo    := "Validação no Cadastro de Registro de Ministério"
   oUpd:cDescricao := "Este Update implementa a alteração da propriedade do 'X3_VALID’ nos campos 'Importador' (YG_IMPORTA), 'Fabricante' (YG_FABRICA), 'Item' (YG_ITEM) e 'Reg. Minist.' (YG_REG_MIN), para que seja possível cadastrar dois itens com mesmo Fabricante e Fornecedor para Ministérios diferentes na criação de Registro Ministério (EICA200)." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI082822(o)
*-------------------------*
     
     
   //           "INDICE" ,"ORDEM" ,"CHAVE"                                               ,"DESCRICAO"                                          ,"DESCSPA"                                                ,"DESCENG"                                                ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(o:aSIX,{"SYG"    ,"2"     ,"YG_FILIAL+YG_IMPORTA+YG_FABRICA+YG_ITEM+YG_REG_MIN"  ,"Importador + Fabricante + Item + Reg. Ministerio"   ,"Importador + Fabricante + Item + Reg. Ministerio"       ,"Importador + Fabricante + Item + Reg. Ministerio"       ,"S"      ,""   ,""         ,"S"        })
                                                                                                                                                                                                                                                                                                                                    
   //           "X3_ARQUIVO" ,"X3_ORDEM"   ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"       ,"X3_TITSPA"      ,"X3_TITENG"    ,"X3_DESCRIC"             ,"X3_DESCSPA"            ,"X3_DESCENG"          ,"X3_PICTURE"   ,"X3_VALID"                                                                                                                ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3"    ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER"  ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"   ,"X3_PYME"  ,"X3_CONDSQL" ,"X3_CHKSQL" ,"X3_IDXSRV" ,"X3_ORTOGRA" ,"X3_IDXFLD" ,"X3_TELA"
   Aadd(o:aSX3,{"SYG"        ,             ,"YG_IMPORTA"  ,          ,             ,             ,                  ,                 ,               ,                         ,                        ,                      ,               ,"ExistCpo('SYT',M->YG_IMPORTA).AND. ExistChav('SYG',M->YG_IMPORTA+M->YG_FABRICA+M->YG_ITEM+M->YG_REG_MIN,2).AND.Ca200Val()"  ,                ,                 ,           ,           ,                ,           ,              ,            ,            ,             ,            ,             ,            ,          ,              ,              ,             ,          ,            ,            ,              ,           ,             ,            ,            ,             ,            ,         })
   Aadd(o:aSX3,{"SYG"        ,             ,"YG_FABRICA"  ,          ,             ,             ,                  ,                 ,               ,                         ,                        ,                      ,               ,"ExistCpo('SA2',M->YG_FABRICA).AND. ExistChav('SYG',M->YG_IMPORTA+M->YG_FABRICA+M->YG_ITEM+M->YG_REG_MIN,2).AND.Ca200Val()"  ,                ,                 ,           ,           ,                ,           ,              ,            ,            ,             ,            ,             ,            ,          ,              ,              ,             ,          ,            ,            ,              ,           ,             ,            ,            ,             ,            ,         })
   Aadd(o:aSX3,{"SYG"        ,             ,"YG_ITEM"     ,          ,             ,             ,                  ,                 ,               ,                         ,                        ,                      ,               ,"ExistCpo('SB1',M->YG_ITEM) .AND. ExistChav('SYG',M->YG_IMPORTA+M->YG_FABRICA+M->YG_ITEM+M->YG_REG_MIN,2)"                   ,                ,                 ,           ,           ,                ,           ,              ,            ,            ,             ,            ,             ,            ,          ,              ,              ,             ,          ,            ,            ,              ,           ,             ,            ,            ,             ,            ,         })
   Aadd(o:aSX3,{"SYG"        ,             ,"YG_REG_MIN"  ,          ,             ,             ,                  ,                 ,               ,                         ,                        ,                      ,               ,"NaoVazio() .AND. ExistCpo('SB1',M->YG_ITEM) .AND. ExistChav('SYG',M->YG_IMPORTA+M->YG_FABRICA+M->YG_ITEM+M->YG_REG_MIN,2)"  ,                ,                 ,           ,           ,                ,           ,              ,            ,            ,             ,            ,             ,            ,          ,              ,              ,             ,          ,            ,            ,              ,           ,             ,            ,            ,             ,            ,         })
                                                                                                                                                                                                                                                                                                                                                                                                                                                               
   //Return cTexto - Pode ser retornado texto para o log do update.
   
Return NIL