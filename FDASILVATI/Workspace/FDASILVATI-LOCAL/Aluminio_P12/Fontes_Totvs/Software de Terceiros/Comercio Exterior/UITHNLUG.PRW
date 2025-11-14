/*
Funcao      : UITHNLUG
Retorno     : cTexto
Objetivos   : Atualização da tabela SW5 para a inclusão do novo campo W5_FOBUN
Autor       : Fabio Satoru Yamamoto
Data/Hora   : 26/06/2013
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITHNLUG(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHNLUG(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo   := "Ajustes na rotina de P.L.I em modo 'Visual' com a inclusão do campo 'FOB Unitário (W5_FOBUN)"
   oUpd:cDescricao:= "Este compatibilizador tem o objetivo de efetuar ajustes na rotina de P.L.I do módulo Easy Import Control (SIGAEIC) " +;
                     "inserindo o campo FOB Unitário 'W5_FOBUN' que exibira o valor FOB do produto."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHNLUG(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*
Local cTexto

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"            ,"X3_VALID","X3_USADO"    ,"X3_RELACAO"    ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW5"       ,"55"      ,"W5_FOBUN"  ,"N"      ,16          ,5           ,"FOB Unitário","FOB Unitário","FOB Unitário","Valor do FOB Unitário","Valor do FOB Unitário","Valor do FOB Unitário","@E 9,999,999,999.99999",""         ,TODOS_MODULOS ,"GI400CALCFOB()",""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"S"        ,"V"        ,"V"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,"N"      ,            ,           ,           ,            ,           ,         })

   o:TableStruct("HELP",{"NOME"  ,"PROBLEMA"})
   o:TableData("HELP"  ,{"W5_FOBUN" ,"O valor do FOB Unitário é o preço sem as taxas de frete e seguro que estejam inclusos no preço do produto." })   
   
   
Return cTexto 