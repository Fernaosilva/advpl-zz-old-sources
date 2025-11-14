/*
Funcao      : UITQMYYQ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão do campo WZ_TP_CALC
Autor       : Nilson
Data/Hora   : 10/05/2011 - 
Revisão     :
*/
*----------------------*
User Function UITQMYYQ(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UITQMYYQ(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Inclusao do campo WZ_TP_CALC para calculo do IMCS"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina C.F.O (EICOP100) que tem como obejetivo determinar qual opção de calculo para o ICMS o sistema deve realizar na geração da Nota Fiscal."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITQMYYQ(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
*-------------------------*
 
   //////////////////////
   //Criação de Campos // (SWN)                                                                                                                    
   //////////////////////     
   //                   "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"                    ,"X3_DESCSPA"                    ,"X3_DESCENG"                    ,"X3_PICTURE"            ,"X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO"              ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"        ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                                        ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"              ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"    ,"X3_VALID"                 ,"X3_USADO"    ,"X3_RELACAO","X3_F3" ,"X3_NIVEL","X3_RESERV"         ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT","X3_VLDUSER" ,"X3_CBOX"                                                        ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN"                ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL" ,"X3_CHKSQL" ,"X3_IDXSRV" ,"X3_ORTOGRA" ,"X3_IDXFLD" ,"X3_TELA"})
   o:TableData("SX3"  ,{"SWZ"       ,"8"      ,"WZ_TP_CALC" ,"C"      ,1           ,0           ,"Tp.Calc.ICMS"  ,"Tp.Calc.ICMS"  ,"Tp.Calc.ICMS"  ,"Tipo do Calculo de ICMS" ,"Tipo do Calculo de ICMS" ,"Tipo do Calculo de ICMS" ,""              ,"OP100Valid('WZ_TP_CALC')" ,TODOS_MODULOS ,""          ,""      ,1         ,TAM+DEC+OBRIGAT+USO ,""         ,""           ,""          ,"S"         ,"A"         ,"R"          ,""           ,""          ,"1=Aliquota Car.Trib.Equivalente;2=Percentual de Redução;3=Ambos",""           ,""           ,""           ,""                       ,""          ,""          ,""          ,"N"       ,             ,            ,            ,             ,            ,         })
   
   
   ///////////////////////////////////
   //Carregamento do Help de Campos //
   /////////////////////////////////// 
   Aadd(o:aHelpProb,{"WZ_TP_CALC",{"Alíquota Car.Trib.Equivalente quando ",;
                                  "esta opção estiver informada, definirá ",;
                                  "que o campo a ser utilizado no cálculo ",;
                                  "de redução de ICMS será o campo ",;
                                  "'Car.Tr.Eq.'(WZ_RED_CTE). Desta forma, ",;
                                  "o sistema chegará na base reduzida com ",;
                                  "precisão de 8 casas decimais.          ",;
								  "Percentual de Redução -> Quando esta ",;
								  "opção estiver informada, definirá que o ",;
								  "campo a ser utilizado no cálculo de ",;
								  "redução de ICMS será o campo 'Red. B.C.'",;
								  "(WZ_RED_ICM). Desta forma, como o ",;
								  "percentual de base é informado este ",;
								  "possui precisão decimal de 2 casas ",;
								  "(padrão) ou conforme a configuração ",;
								  "de decimal do campo do percentual ",;
								  "de redução 'Red. B.C.'(WZ_RED_ICM).   ",;
								  "Ambos -> Quando esta opção estiver ",;
								  "informada, definirá que os dois campos ",;
								  "de cálculo de redução de ICMS serão ",;
								  "utilizados, ou seja, os campos ",;
								  "'Car.Tr.Eq.'(WZ_RED_CTE) e  ",;
								  "'Red. B.C.'(WZ_RED_ICM). Desta forma, ",;
								  "como o percentual de base é informado, ",;
								  "este possui precisão decimal de 2 casas ",;
								  "(padrão) ou conforme a configuração ",;
								  "decimal do campo do percentual de ",;
								  "redução 'Red. B.C.'(WZ_RED_ICM).",;
								  "Além disto o sistema utiliza o campo ",;
								  "'Car.Tr.Eq.'(WZ_RED_CTE) para embutir ",;
								  "o ICMS reduzido em sua própria base."}})
  
Return
