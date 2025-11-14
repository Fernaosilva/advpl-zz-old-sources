/*
Funcao      : UE104437
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : WFS - Wilsimar Fabricio da Silva
Data/Hora   : 29/11/2013
*/
*----------------------*
User Function UE104437(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE104437(o)}} }
   oUpd:cTitulo := "Nova versão do NovoEx (Siscomex Exportação Web)"
   oUpd:cDescricao := "Inclusão de campos para a rotina de Integração NovoEx (EECEI300) para atender às alterações na funcionalidade de transmissão por estrutura própria do arquivo xml. "+;
                      "Essa evolução do sistema possibilitará a alteração em lote de Registros de Exportação que ainda não tenham sido averbados, por meio de transmissão de arquivo por "+;
					  "estrutura própria, da mesma forma como já é feito na inclusão de RE."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE104437(o)
*-------------------------*
  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"     ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EWJ"        ,"EWJ_TIPO","C"         ,1             ,0            ,"Tipo Arq.","Tipo Arq.","Tipo Arq.", "Tipo de arquivo de integração","Tipo de arquivo de integração"    ,"Tipo de arquivo de integração"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })   

Return