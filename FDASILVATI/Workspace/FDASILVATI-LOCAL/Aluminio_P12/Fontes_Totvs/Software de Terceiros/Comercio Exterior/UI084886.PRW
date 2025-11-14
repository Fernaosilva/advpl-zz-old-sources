/*
Funcao      : UI084886
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Bloqueio do campo Currier quando for Alteração
Autor       : Diogo Felipe dos Santos
Data/Hora   : 14/01/11 - 09:19 
Revisao     : 
Obs.        :  
*/

*----------------------*
User Function UI084886(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI084886(o)}} }
   oUpd:cTitulo    := "Alteração no campo Courier (W6_CURRIER) "
   oUpd:cDescricao := "Este Update implementa a alteração da propriedade do 'X3_WHEN’ no campo “Courier” (W6_CURRIER), para que não seja possível alterá-lo após a gravação do Desembaraço (EICDI502)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI084886(o)
*-------------------------*

   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"                     ,"X3_USADO"     ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"      ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN"           ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SW6"          ,"58"       ,"W6_CURRIER" ,"C"       ,1            ,0            ,"Courier"      ,"Courier"      ,"Courier"     , "Courier"    ,"Courier"      ,"Courier"       , "@!"        ,'Vazio() .OR. Pertence("12")'  ,TODOS_MODULOS  ,""               ,""      ,1          ,                ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Nao"   ,"1=Si;2=No"    ,"1=Yes;2=No"   ,""           ,"U_DI500BlqCur()"   ,""          ,""          ,"3"         ,"N"        ,            ,           ,"N"        ,"N"         ,"N"        ,         })
  
Return NIL