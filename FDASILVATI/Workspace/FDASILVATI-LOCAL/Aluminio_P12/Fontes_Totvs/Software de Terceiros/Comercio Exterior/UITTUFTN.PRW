/*
Funcao      : UITTUFTN
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parâmetro MV_EIC0060, que possibilita informar as despesas que serão rateadas
              pela quantidade de adições do processo.
Autor       : WFS
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITTUFTN(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITTUFTN(o)}} }
   oUpd:cTitulo := "Rateio das despesas base de ICMS pela quantidade de adições"
   oUpd:cDescricao := "Disponibilizada a possibilidade de efetuar o rateio das despesas de importação, que fazem parte da base do imposto ICMS, pela quantidade " +;   
   "de adições do processo de desembaraço na geração do documento de entrada. Para isso foi criado o parâmetro MV_EIC0060, onde será possível informar as despesas de importação, base de ICMS, " +;
   "que serão rateadas considerando este critério, tendo este relevância sobre os rateios padrões configurados no cadastro da despesa (por peso ou valor FOB/CIF) na apuração do valor por adição."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITTUFTN(o)
*-------------------------*
Local cTexto:= "Criado parâmetro MV_EIC0060, para que sejam informadas as despesas base de ICMS a serem rateadas pela quantidade de adições."

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                           ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0060" ,"C"      ,"Despesas de importação base de ICMS que serão" ,""         ,           ,"rateadas pela quantidade de adições. Informe os",""          ,""          ,"códigos, com separador. Ex.: 401/405/408..."        ,""          ,""          ,""          ,""          ,""          ,""         ,""       })

Return cTexto