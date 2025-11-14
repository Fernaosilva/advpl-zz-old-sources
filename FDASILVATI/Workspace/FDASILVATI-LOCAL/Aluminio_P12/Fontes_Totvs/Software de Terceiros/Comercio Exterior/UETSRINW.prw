#Include 'Protheus.ch'
#Define ENTER CHR(13)+CHR(10)
/*
Funcao      : UETSRINW
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 22/06/2015 :: 14:42
*/
*----------------------*
User Function UETSRINW(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETSRINW(o)}} }
   oUpd:cTitulo     := "Ajustes nos campos do cadastro de Fornecedor/Fabricante para a Integração NovoEx."
   oUpd:cDescricao  := "Criação do campo UF Ficticia (A2_UFFIC) para a rotina de cadastro de Exportadores/Fornecedores/Fabricantes (EECAC115)." + ENTER +;
                       "Este campo foi criado para atender a uma alteração no XML Schema para integração do NOVOEX. A versão vigente da integração não "+;
                       "valida mais o campo UF do Fabricante como 'EX' (Estrangeiro), e sim com o conteudo do campo UF Ficticia." +;
                       "Desta forma, ao informar o conteúdo 'EX' no campo Estado (A2_EST), o sistema habilita o campo UF Ficticia (A2_UFFIC) para informar a opção desejada."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETSRINW(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE","X3_VALID","X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                                         ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"               ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SA2"       ,"I2"      ,"A2_UFFIC"  ,"C"      ,2           ,0           ,"UF Ficticia","UF Ficticia","UF Ficticia","UF Ficticia","UF Ficticia","UF Ficticia",""          ,""        ,TODOS_MODULOS,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"ND=Não Declarado;RE=Reexportação;CB=Consumo de Bordo;MN=Mercadoria Nacionalizada",""          ,""          ,""          ,"M->A2_EST == 'EX'"     ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                                                       ,"SOLUCAO"})
   o:TableData("HELP"   ,{"A2_UFFIC","Unidade Federativa Ficticia, para casos em que a UF informada seja Exterior. Este campo será utilizado na integração com o NOVOEX." ,""       })
   
Return NIL