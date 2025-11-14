/*
Funcao      : UITFUBE0
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITFUBE0(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFUBE0(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Reducao de ICMS na Nota Fiscal de Transferencia" 
   
   oUpd:cDescricao := "Implementou-se no módulo Easy Import Control, na rotina de Nota Fiscal de Transferência "+CHR(13)+CHR(10)+;
                      "(Importação por Conta e Ordem onde a empresa é adquirente com ERP TOTV`S) o cálculo da  "+CHR(13)+CHR(10)+;
                      "base do imposto IPI com ICMS reduzido por carga tributária equivalente. Desta forma, o  "+CHR(13)+CHR(10)+;
                      "sistema contempla o disposto na Instrução Normativa 069/10 de Santa Catarina"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFUBE0(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                         ,"X6_DESC1"                                                 ,"X6_DSCSPA1"                                                 ,"X6_DSCENG1"                                                 ,"X6_DESC2"                                   ,"X6_DSCSPA2"                                   ,"X6_DSCENG2"                                   ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{""         ,"MV_EIC0018" ,"L"      ,"Indica se deve ser considerado o ICMS Reduzido na","Indica se deve ser considerado o ICMS Reduzido na","Indica se deve ser considerado o ICMS Reduzido na" ,"base de clculo do IPI na Nota Fiscal de Transfere"        ,"base de clculo do IPI na Nota Fiscal de Transfere"          ,"base de clculo do IPI na Nota Fiscal de Transfere"          ,"ncia da Importção por Conta e Ordem"        ,"ncia da Importção por Conta e Ordem"          ,"ncia da Importção por Conta e Ordem"          ,".F."       ,".F."       ,".F."       ,".T."      ,".F."    })
   
Return o:cTexto