/*
Funcao      : UITUW104
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do campo W6_TOT_PROC
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 30/03/2016 :: 11:32
*/
*--------------------------*
User Function UITUW104(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITUW104(o)}} }
   oUpd:cTitulo     := "Criação do campo Total Processo (W6_TOT_PRO)"
   oUpd:cDescricao  := "Este update consiste na criação do campo Total Processo (W6_TOT_PRO), para exibir o valor total do processo (Valor Invoice + Despesas) ma rotina de Desembaraço (EICDI500)."
                  
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function UITUW104(o)
*-----------------------------*

  o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_TITULO"     ,"X3_DESCRICAO" },2)
  o:TableData("SX3"  ,{"W6_FOB_GER"  ,"Total Invoic"  ,"Total Invoice"})
  
  o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"      ,"X3_TITSPA"      ,"X3_TITENG"         ,"X3_DESCRIC"           ,"X3_DESCSPA"         ,"X3_DESCENG"        ,"X3_PICTURE"             ,"X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO"                                                                        ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA" ,"X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
  o:TableData("SX3"  ,{"SW6"        ,""         ,"W6_TOT_PRO"  ,"N"       ,15           ,2            ,"Total Processo" ,"Total Processo" ,"Total Processo"    ,"Total do Processo"    ,"Total do Processo"  ,"Total do Processo" ,"@E 999,999,999,999.99"  ,""          ,TODOS_MODULOS ,"M->(W6_VLMLEMN+W6_INLAND+W6_PACKING+W6_FRETEIN+W6_VLSEGMN+W6_OUTDESP-W6_DESCONT)"  ,""      ,1          ,""              ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""       ,""           ,""          ,""          ,""       ,""          ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })
  
  o:TableData("HELP"   ,{"W6_TOT_PRO","Total invoice + Despesas Internacionais",""})
  
Return NIL