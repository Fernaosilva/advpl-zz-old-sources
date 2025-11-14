#INCLUDE "Average.ch"
/*
Funcao      : UITQIEVX
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de paramentro para novo tratamento de NFT Filha para o Conta e Ordem
Autor       : Laercio G Souza Jr
Data/Hora   : 22/10/2014
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITQIEVX(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITQIEVX(o)   }}}  
   oUpd:cTitulo   := "Conta e Ordem quando Cliente é o Adquirente"
   oUpd:cDescricao:= "Implementou-se melhoria na rotina de Conta e Ordem (EICCO100) para permitir a geração de Nota Fiscal de Transferencia Filha, permitindo o faturamento parcial dos itens em momentos diferentes."
   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

                                	

*-------------------------*
Static Function UITQIEVX(o)
*-------------------------*
Local cFilSX6 :=XFILIAL("SX6") 
  
                
      //Criação de Parâmetros//
      //          "X6_FILIAL","X6_VAR"    ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                            ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"                                            ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"
      aADD(o:aSX6,{cFilSX6   ,"MV_NFT_FLH","L"       ,"Se for .T. gera NFT Filha ou .F. gera NFT Total"    ,""          ,""          ,""                                                    ,""           ,""           ,""                                                    ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""        ,""       ,""         ,""         ,""}) 
                
      //Criação de Campos//
	  //          "X3_ARQUIVO" ,"X3_ORDEM","X3_CAMPO"  ,"X3_TIPO"    ,"X3_TAMANHO"        ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"   ,"X3_VALID"   ,"X3_USADO"   ,"X3_RELACAO","X3_F3" ,"X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA","X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW","X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"      
      AADD(o:aSx3,{"EIW"       ,"33"      ,"EIW_POSORI","C"          ,04                  ,0            ,"Pos.Original","Pos.Original","Pos.Original","Posicao Original Item","Posicao Original Item","Posicao Original Item","@!"           ,""           ,""           ,""          ,""      ,0         ,""         ,""        ,""          ,""         ,"N"        ,"N"        ,"R"         ,""          ,""          ,""        ,""          ,""           ,""           ,""        ,""         ,""          ,""          ,"N"       ,""          ,""         ,"N"        ,"N"         ,"N"        ,""})
	  
	  //Criação de Help//
	  o:TableData('HELP',{'EIW_POSORI','Grava a posição original do item gravado no dicionário SW8',''})

Return nil