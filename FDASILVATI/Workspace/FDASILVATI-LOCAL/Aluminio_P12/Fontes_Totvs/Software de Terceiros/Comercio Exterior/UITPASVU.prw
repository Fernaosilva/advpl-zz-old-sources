#Include 'Protheus.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITPASVU
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 09/04/2014 :: 17:36
*/
*----------------------*
User Function UITPASVU(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITPASVU(o)}} }
   oUpd:cTitulo     := "Criação dos Cadastros de Fundamento Legal para PIS e COFINS"
   oUpd:cDescricao  := "Implementado os “Cadastros de Fundamento Legal para PIS e COFINS” (EICFLEGPC) e “Fundamento Legal de Redução de Base "+;
                       "para PIS e COFINS” (EICFREDPC) para o módulo “Easy Import Control” (SIGAEIC)."+ ENTER +;
                       "Estes cadastros permitem ao usuário efetuar a manutenção dos cadastros presentes nas tabelas “Fund Legal P/ PIS x COFINS” "+;
                       "(SJY) e “Fund Legal Red Base PIS/COFINS” (SJZ)."

   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITPASVU(o)
*-------------------------*

   //Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO                           ,FUNÇÃO SUPERIOR, TITULO PORT.      ,TITULO ESP.        ,TITULO ENG.          ,TIPO,TABELAS,ACCESS      ,OWNER
   o:TableData("MENU",{"SIGAEIC","EICFLEGPC",{"Atualizações","Tabelas Siscomex"},"EICSJW"       ,{"Fund.Leg.P/C"    ,"Fund.Leg.P/C"     ,"Fund.Leg.P/C"}      ,"1" ,{"SJY"},"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEIC","EICFREDPC",{"Atualizações","Tabelas Siscomex"},"EICFLEGPC"    ,{"Fund.Leg.Red.P/C","Fund.Leg.Red.P/C" ,"Fund.Leg.Red.P/C"}  ,"1" ,{"SJZ"},"xxxxxxxxxx","0"  })

   o:TableStruct("SX3",{"X3_CAMPO" ,"X3_RESERV","X3_BROWSE"},2)
   o:TableData("SX3"  ,{"JY_CODIGO",OBRIGAT    ,"S"        })
   o:TableData("SX3"  ,{"JY_DESC"  ,OBRIGAT    ,"S"        })
   o:TableData("SX3"  ,{"JZ_CODIGO",OBRIGAT    ,"S"        })
   o:TableData("SX3"  ,{"JZ_DESC"  ,OBRIGAT    ,"S"        })   

Return NIL