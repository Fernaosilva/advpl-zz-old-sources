/*
Funcao      : UI080554
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Saimon Gava
Data/Hora   : 18/02/2010
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI080554(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UI080554(o)}} }
   oUpd:cTitulo     := "Criação do Campo WB_CHAVE no Controle de Câmbio"
   oUpd:cDescricao  := "Este Update implementa a criação do campo na tabela SWB denominado de WB_CHAVE no dicionário de dados, onde tem principal objetivo, auxiliar tratamentos interno do sistema armazenando chaves de busca. Será utilizado na rotina de Controle de Cambio(EICAP100), onde irá armazenar a chave de títulos INV nos títulos PA conforme forem sendo utilizados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI080554(o)
*-------------------------*


   SX3->( AvSeekLast("SWB") )
   nFim :=Val(Sx3->X3_ORDEM)
   nFim := nFim + 1
   //             "X3_ARQUIVO" ,"X3_ORDEM"         ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
     Aadd(o:aSX3,{"SWB"        ,AllTrim(Str(nFim)) ,"WB_CHAVE"   ,"C"       ,60            ,0            ,"Chave"       ,"Chave"        ,"Chave"               , "Chave"     ,"Chave"       ,"Chave"        , ""          ,""             , EIC   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
      
Return NIL