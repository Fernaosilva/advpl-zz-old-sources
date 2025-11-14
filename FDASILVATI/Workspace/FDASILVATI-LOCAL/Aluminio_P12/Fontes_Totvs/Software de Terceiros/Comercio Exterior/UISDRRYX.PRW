/*
Funcao      : UISDRRYX
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão do campo de ICMS para PIS/COFINS na N.c.m
Autor       : Nilson
Data/Hora   : 14/06/2011 
Revisão     :
*/

*----------------------*
User Function UISDRRYX(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*  
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UISDRRYX(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "ICMS de PIS/COFINS na N.c.m"
   oUpd:cDescricao := "Este update consiste na criação do campo ”%IcmsPIS/COF” (YD_ICMSPC) no cadastro de N.c.m (SYD) a ser utilizado na rotina de “desembaraço” (EICDI154) visando definir a alíquota de ICMS utilizada para compor a base de cálculo dos impostos de PIS e COFINS por N.c.m ."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDRRYX(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   //////////////////////
   //Criação de Campos // (SWN)                                                                                                                    
   //////////////////////     
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                    ,"X3_DESCSPA"                    ,"X3_DESCENG"                    ,"X3_PICTURE"            ,"X3_VALID" ,"X3_USADO"    ,"X3_RELACAO"         ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"            ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"  ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SYD"        ,"42"       ,"YD_ICMS_PC" ,"N"       ,06           ,2            ,"%IcmsPIS/COF"  ,"%IcmsPIS/COF"  ,"%IcmsPIS/COF"  , "Aliq.ICMS para PIS/COFINS"    ,"Aliq.ICMS para PIS/COFINS"     ,"Aliq.ICMS para PIS/COFINS"     ,"@E 999.99"             ,""         ,TODOS_MODULOS ,""                   ,""      ,1          ,TAM+DEC+ORDEM+USO      ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,""         ,""             ,""             ,""           ,""        ,""          ,""          ,"2"         ,"N"        ,            ,           ,           ,            ,           ,         })
                                                                                                                
   ///////////////////////////////////
   //Carregamento do Help de Campos //
   /////////////////////////////////// 
   
   Aadd(o:aHelpProb,  {"YD_ICMS_PC",{'Alíquota de ICMS utilizada para calcular',;
                                     'a base dos impostos de PIS/COFINS da ' ,;
                                     'N.c.m'}})         
   
  
Return o:cTexto 
