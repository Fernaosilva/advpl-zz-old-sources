#include 'protheus.ch'
#include 'parmtype.ch'
#include 'average.ch'
/*
Funcao      : UITWEBKM
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 23/09/2016 :: 07:53
*/
*----------------------*
User Function UITWEBKM(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITWEBKM(o)}} }
   oUpd:cTitulo     := "Ajuste na rotina de Pre-Calculo"
   oUpd:cDescricao  := "Ajuste na rotina de Pre-Calculo (EICTP251) do modulo Easy Import Control (SIGAEIC) com a criação do campo 'Data Apuração' (WH_DTAPUR)." + ENTER +;
                       "Este campo tem como objetivo armazenar a data de apuração dos valores, para que esta mesma data seja utilizada para a geração do relatório de Pré-Calculo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITWEBKM(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE","X3_VALID","X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWH"       ,"10"      ,"WH_DTAPUR" ,"D"      ,8           ,0           ,"Dt Apuracao","Dt Apuracao","Dt Apuracao","Dt Apuracao","Dt Apuracao","Dt Apuracao",""          ,""        ,TODOS_MODULOS,""          ,""     ,0         ,TAM        ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"     ,"PROBLEMA"                     ,"SOLUCAO"})
   o:TableData("HELP"   ,{"WH_DTAPUR","Data de Apuração dos valores" ,""       })
   
Return NIL