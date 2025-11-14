#include 'protheus.ch'
#include 'parmtype.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UITVRF53
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 18/07/2016 :: 10:38
*/
*----------------------*
User Function UITVRF53(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITVRF53(o)}} }
   oUpd:cTitulo     := "Controle de Geração de títulos provisórios (PR/PRE) no cadastro de Despesas"
   oUpd:cDescricao  := "Implementada melhoria no Cadastro de Despesas (EICA110) para que seja possível definir a geração de títulos provisórios (PR/PRE) para uma despesa especifica." + ENTER +;
                       "Implementada melhoria na Tabela de Pre-Calculo (EICTC210) para que seja possível definir a moeda que será considerada para a geração dos título provisórios (PR/PRE) das despesas."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITVRF53(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"                ,"X3_DESCSPA"               ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"               ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"               ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYB"       ,"73"      ,"YB_GERPRO" ,"C"      ,1           ,0           ,"Gerar Prov.?","Gerar Prov.?","Gerar Prov.?","Gerar Prov.?"              ,"Gerar Prov.?"             ,"Gerar Prov.?"              ,""           ,"EA110Valid()"           ,TODOS_MODULOS ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Somente PR;2=Somente PRE;3=PR e PRE;4=Não gerar"       ,""          ,""          ,""          ,"EA110WHEN('YB_GERPRO')"          ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWF"       ,"06"      ,"WF_IDMOEDA","C"      ,1           ,0           ,"Moeda Titulo","Moeda Titulo","Moeda Titulo","Moeda dos tit.provisorios" ,"Moeda dos tit.provisorios","Moeda dos tit.provisorios" ,"@!"         ,"Pertence('12')"         ,TODOS_MODULOS ,"'1'"       ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Reais;2=Moeda da Despesa" ,"1=Reais;2=Moeda da Despesa" ,"1=Reais;2=Moeda da Despesa" ,""          ,""                      ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                  ,"SOLUCAO"})
   o:TableData("HELP"   ,{"YB_GERPRO" ,"Deseja gerar títulos provisórios para esta despesa?",""       })
   o:TableData("HELP"   ,{"WF_IDMOEDA","Deseja gerar títulos provisórios em Reais ou na Moeda da Despesa?" ,""  })
   o:TableData("HELP"   ,{"EICA11001" ,"Não é possível utilizar a opção para geração de títulos PR pois o parâmetro MV_EASYFPO = N."  ,"Ajustar a opção selecionada ou habilitar o parâmetro MV_EASYFPO."  })
   o:TableData("HELP"   ,{"EICA11002" ,"Não é possível utilizar a opção para geração de títulos PRE pois o parâmetro MV_EASYFDI = N." ,"Ajustar a opção selecionada ou habilitar o parâmetro MV_EASYFDI."  })   
      
Return NIL