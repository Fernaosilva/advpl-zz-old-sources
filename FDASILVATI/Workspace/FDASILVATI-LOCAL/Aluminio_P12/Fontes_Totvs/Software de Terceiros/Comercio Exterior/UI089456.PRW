/*
Funcao      : UI089456
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 24/11/11 as 11hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI089456(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI089456(o)}} } 
   oUpd:cTitulo    := "Inclusão do campo EIJ_VLRIPI"
   oUpd:cDescricao := "Este Update implementa no módulo de Importação(SIGAEIC) na rotina de Desembaraço(EICDI502) a criação do campo Valor IPI(EIJ_VLRIPI) que é uma nova quebra de adição para processo com D.I Eletrônica conforme SISCOMEX."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI089456(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"           ,"X3_DESCSPA"            ,"X3_DESCENG"    ,"X3_PICTURE"           ,"X3_VALID"       ,"X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIJ"       ,"L2"      ,"EIJ_VLRIPI","N"      ,15          ,5           ,"Valor IPI","Valor IPI","IPI Value" ,"Valor do IPI Unitário","Valor del IPI Unitário","IPI Unit Value","@E 999,999,999.99999","ExistCpo('EI6')",TODOS_MODULOS,""          ,""     ,1         ,NOME+TAM+USO ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,".F."    ,""         ,""         ,"4"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   Aadd(o:aHelpProb,{"EIJ_VLRIPI",{"Valor do IPI Unitário"}}) 
   
   
Return 