/*
Funcao      : UI009028
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Jean Victor Rocha
Data/Hora   : 29/04/2010
Revisao     : 
Obs.        : Atualizaçao dos campos que são responsaveis por taxas do sistema, compatibilizando a picture para nao ser digitado 
              mais de 6 casas decimais, conforme Banco Central.
*/

*------------------------*
User Function UI009028(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o| UI009028(o)}} }
   oUpd:cTitulo    :=  "Atualização de Picture dos campos no Desembaraço"
   oUpd:cDescricao := "Este Update implementa algumas alterações para adequar as Pictures dos campos referentes a taxa no dicionário, permitindo a digitação de 6 (seis) casas decimais no campo disponível na rotina de Desembaraço para atender ao tamanho especificado pelo Banco Central."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI009028(o)
*-------------------------*
Local i
Local aCpos := {}
Local cPicture := "@E 999,999.999999" //Definiçao de Picture com 6 casas decimais.                

aCpos := {"EC2_TX_DI" , "EC2_TX_USD", "ECB_TX_CTB", "ECB_TX_EXP", "ECG_ULT_TX", "ED1_TX_MOE", "ED1_TX_USS", "ED2_TX_FR" , "ED2_TX_MOE", "ED2_TX_SE" ,; 
          "ED2_TX_USS", "ED8_TX_FR" , "ED8_TX_MOE", "ED8_TX_SE" , "ED8_TX_USS", "ED9_TX_MOE", "ED9_TX_USS", "EDG_TX_MOE", "EEC_MRGNSC", "EEM_TXFRET",;
          "EEM_TXOUDE", "EEM_TXSEGU", "EEM_TXTB"  , "EEY_COMAGP", "EEY_COMAGV", "EF1_TX_ANT", "EF1_TX_CTB", "EF2_TX_DIA", "EF2_TX_FIX", "EF2_TX_VAR",;
          "EF3_TX_CON", "EF3_TX_MOE", "EF6_TX_VIN", "EF8_TAXA"  , "EI4_TX_CAM", "EI4_TX_DES", "EID_TAXA"  , "EIJ_TX_FOB", "EIJ_TX_FRE", "EIJ_TX_SEG",;
          "EZZ_TX_FOB", "W2_TX_CAM" , "W2_TX_DESP", "W6_TX_FRET", "W6_TX_SEG" , "W6_TX_US_D", "W6_TX_FOB" , "W9_TX_FOB" , "WB_CA_TX"  ;          
          }
          
For i:=1 to len(aCpos)
   //           "X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"   
   Aadd(o:aSX3,{            ,          , aCpos[i] ,         ,            ,            ,           ,           ,           ,            ,            ,            ,cPicture    ,            ,            ,                 ,        ,          ,,         ,           ,          ,         ,          ,          ,          ,          ,        ,             ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         })
Next i

Return NIL