/*
Funcao      : UETDXONP
Parametros  : Objeto de update PAI
Objetivos   : Criação de campo na tabela EXL
Autor       : Diogo Felipe dos Santos	
Data/Hora   : 08/11/11 - 14:50
*/
*----------------------*
User Function UETDXONP(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETDXONP(o)}} }
   oUpd:cTitulo    := "Inclusão do campo EXL_AVRBDS"
   oUpd:cDescricao := "Este Update implementa a melhoria na rotina de Embarque (EECAE100) com a criação do campo Dt Avrb DSE (EXL_AVRBDS), para que seja possível incluir a Data de Averbação quando for efetuada exportação simplificada."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETDXONP(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"               ,"X3_DESCSPA"                ,"X3_DESCENG"                      ,"X3_PICTURE" ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EXL"       ,"A1"      ,"EXL_AVRBDS","D"      ,8           ,0           ,"Dt Avrb DSE" ,"Dt Avrb DSE" ,"Dt Avrb DSE" ,"Data de Averbação da DSE" ,"Fecha de la anotación DSE" ,"Date of registration of the DSE" , "@!"        ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,USO         ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"2"        ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   
   aAdd(o:aHelpProb,{"EXL_AVRBDS",{"Data de Averbação da Declaração Simplificada de Exportação (DSE)."}})    

   
