#include 'protheus.ch'
#include 'parmtype.ch'
#define ENTER CHR(13)+CHR(10)
/*
Funcao      : UITVVQA4
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/08/2016 :: 09:41
*/
*----------------------*
User Function UITVVQA4(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVVQA4(o)}} }
   oUpd:cTitulo     := "Criação de Campo Necessidade (WT_DTNECES) na Rotina de Cotação de Preços (EICQC400)."
   oUpd:cDescricao  := "Implementado ajuste para que a quebra de produtos na rotina de Cotação de Preços seja realizada corretamente, conforme configuração do parametro MV_EIC0052." + ENTER +;
                       "Desta maneira, foi criado um campo Necessidade (WT_DTNECES)  na tabela SWT (Detalhamento da Cotação de Preços) que comporá a chave de seleção de fornecedores por itens, " +;
                       "evitando a duplicidade de informações exibidas na tela da rotina."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVVQA4(o)
*-------------------------*

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                           ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"},1)
   o:TableData("SIX"  ,{"SWT"    ,"1"     ,"WT_FILIAL+WT_NR_CONC+WT_COD_I+WT_FORN+WT_FORLOJ+DTOS(WT_DTNECES)","Cotacao + Codigo Item + Cod. Forn. + Loja Fo. + Dt.Neces"  ,"Cotacao + Codigo Item + Cod. Forn. + Loja Fo. + Dt.Neces"  ,"Cotacao + Codigo Item + Cod. Forn. + Loja Fo. + Dt.Neces"  ,"S"      ,""   ,""         ,""        })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE","X3_VALID"     ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"      ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWT"       ,"24"      ,"WT_DTNECES","D"      ,8           ,0           ,"Necessidade","Necessidade","Necessidade","Necessidade","Necessidade","Necessidade",""          ,"QC210VAL('5')",TODOS_MODULOS ,""          ,""     ,0         ,NOME           ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,"QC210VAL('6')",""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"            ,"SOLUCAO"})
   o:TableData("HELP"   ,{"WT_DTNECES","Data da Necessidade" ,""       })
   
Return NIL