#include 'protheus.ch'
#include 'parmtype.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITVSHKF
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G Souza Jr - LGS
Data/Hora   : 29/07/2016 :: 09:49
*/
*----------------------*
User Function UITVSHKF(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVSHKF(o)}} }
   oUpd:cTitulo     := "Geração do relatório de pré-calculo"
   oUpd:cDescricao  := "Foi implementado a criação do novo parâmetro MV_EIC0065 que tem como finalidade o controle da quantidade de casas decimais que será utilizado na geração do relatório de pré-calculo"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVSHKF(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO", "X3_RESERV"},2)
   o:TableData(  "SX3",{"SWH"       ,"WH_VALOR", TAM+DEC}) 
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                   ,"X6_DSCSPA"                                ,"X6_DSCENG"                               ,"X6_DESC1"                                        ,"X6_DSCSPA1"                              ,"X6_DSCENG1"                                  ,"X6_DESC2"            ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI","X6_PYME"})
   o:TableData(  "SX6",{"  "       ,"MV_EIC0065"  ,"N"      ,"Controla a quantidade de casas decimais para ",                                           ,""                                        ,"os campos númericos do relatório de pré-calculo.",""                                        ,""                                            ,""                    ,""          ,""          ,"2"          ,"2"          ,"2"          ,"S"        ,"S"      })
   
   o:TableStruct("HELP",{"NOME"     ,"PROBLEMA" ,"SOLUCAO"})
   o:TableData  ("HELP",{"EIC01006" ,'O valor informado no parâmetro "MV_EIC0065" não pode ser maior que a quantidade de casas decimais definidas para o campo Valor (WH_VALOR).','Informe um valor menor ou igual ao tamanho de casas decimais do campo "WH_VALOR" para prosseguir.'})
   
Return NIL