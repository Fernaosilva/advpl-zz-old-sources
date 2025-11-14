/*
Funcao      : UITFYXO6
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão do campo W3_SLD_ELI para controle de saldo eliminado do PO
Autor       : TAMIRES DAGLIO FERREIRA PIMENTEL
Data/Hora   : 17/10/2012
Obs.        : 
*/                                    

*----------------------*
User Function UITFYXO6(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFYXO6(o)}} }
   oUpd:cTitulo := "Inclusão do campo W3_SLD_ELI"
   oUpd:cDescricao := "Implementou-se a melhoria na rotina de Purchase Order (EICPO400) do módulo SIGAEIC através da criação do campo 'Saldo Eliminado' (W3_SLD_ELI) que irá armazenar a quantidade de saldo eliminado do PO, quando for utilizada a opção 'Elimina Saldo'. O campo será utilizado para histórico do PO e outros tratamentos que necessitam da verificação do saldo eliminado do PO."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFYXO6(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"        ,"X3_DESCSPA"       ,"X3_DESCENG"        ,"X3_PICTURE"           ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW3"       ,"46"      ,"W3_SLD_ELI" ,"N"       ,13          ,3           ,"Sld. Elim."  ,"Sld. Elim."  ,"Sld. Elim."  , "Saldo Eliminado"  ,"Saldo Eliminado"  ,"Saldo Eliminado"   ,"@E 999,999,999.999"   ,""          ,EIC_USADO   ,""           ,""      ,1          ,TAM+DEC+OBRIGAT ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         }) 
       
Return  .T.