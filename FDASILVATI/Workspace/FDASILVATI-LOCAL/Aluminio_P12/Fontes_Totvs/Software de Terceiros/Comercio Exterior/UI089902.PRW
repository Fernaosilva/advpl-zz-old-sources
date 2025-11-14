/*
Funcao      : UI089902
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criar um campo na rotina de desembaraço na aba D.I
Autor       : Flavio D. Ricardo - FDR
Data/Hora   : 28/10/2011 - 10:15hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI089902(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI089902(o)}} }
   oUpd:cTitulo    := "Criação do campo No. DIRE"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Manutenção (EICDI502) com a criação do campo No. DIRE(W6_DIRE) que permite atender ao novo requisito da Nota Fiscal Eletrônica com Currier, quando o processo for Currier o sistema usará este novo campo e não mais o campo No. da DI/DA(W6_ DI_NUM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI089902(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE"       ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"             ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,"K2"      ,"W6_DIRE"  ,"C"      ,12           ,0          ,"No. DIRE"  ,"No. DIRE" ,"No. DIRE"  ,"No. DIRE" ,"No. DIRE"   ,"No. DIRE"  ,"@R 99/999999999-9",""        ,TODOS_MODULOS ,""          ,""     ,0         ,USO            ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,"M->W6_CURRIER == '1'",""         ,""         ,"6"        ,""       ,            ,           ,           ,            ,           ,         })
   
   Aadd(o:aHelpProb,{"W6_DIRE",{"Número do DIRE. Este campo será habilitado quando o processo for do tipo 'Currier'."}}) 
   
Return 