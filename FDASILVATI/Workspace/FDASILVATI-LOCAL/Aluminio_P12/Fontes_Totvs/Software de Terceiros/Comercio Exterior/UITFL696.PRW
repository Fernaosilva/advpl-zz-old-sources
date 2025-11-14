/*
Funcao      : UITFL696
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITFL696(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITFL696(o)}} }
   oUpd:cTitulo := "Registro de Majoração do COFINS na Importação"
   oUpd:cDescricao := "Tratamento de controle de % de COFINS majorado," +; 
                      "visando atender à MP 563/2012, publicada no DOU de 04/04/2012, onde em seu Art 43º,"+;
                      "altera a lei 10.865/2004 em seu Art 8º, acrescendo em um valor % a "+;
                      "tributação do COFINS para a lista de produtos classificados conforme"+;
                      "anexo único da MP 563/2012.Desta forma, é possível controlar o % "+;
                      "majorado do COFINS pra NCMs cadastradas para importação, a aplicação do regime "+;
                      "por importador e o tipo de calculo a ser aplicado ao processo. "+;
                      "Ao emitir a NFE, será considerado o % de COFINS "+; 
                      "acrescido do % majorado para o calculo do imposto, de acordo com o calculo "+;
                      "escolhido, sendo possível visualizar o % e o valor majorados, que serão "+;
                      "destacados nos campos 'Vl. M. COFINS' (WN_VLCOFM) e '% M. COFINS' (WN_ALCOFM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITFL696(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYD"       ,"48"      ,"YD_MAJ_COF","N"      ,6           ,2           ,"% M. COFINS"   ,"% M. Cofins"   ,"% M. Cofins"   ,"% Majorado Cofins"    ,"% Majorado Cofins"    ,"% Majorado Cofins"    , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYT"       ,"39"      ,"YT_MJCOF"  ,"C"      ,1           ,0           ,"Al.M. COFINS?" ,"Al. M. Cofins?","Al. M. Cofins?","Al. Majorada Cofins?" ,"Al. Majorada Cofins?" ,"Al. Majorada Cofins?" , ""             ,"Pertence('1,2')"   ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"1=Sim;2=Não"                           ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"C6"      ,"WN_VLCOFM" ,"N"      ,9           ,2           ,"Vl. M.COFINS"  ,"Vl. M. Cofins" ,"Vl. M. Cofins" ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"C7"      ,"WN_ALCOFM" ,"N"      ,6           ,2           ,"% M. COFINS"   ,"% M. Cofins"   ,"% M. Cofins"   ,"% Majorado Cofins"    ,"% Majorado Cofins"    ,"% Majorado Cofins"    , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWZ"       ,"24"      ,"WZ_TPCMCOF","C"      ,1           ,0           ,"Tipo Calc."    ,"Tipo Calc."    ,"Tipo Calc."    ,"Tipo de Calculo"      ,"Tipo de Calculo"      ,"Tipo de Calculo"      , ""             ,"Pertence('1,2,3')" ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"1=Padrão;2=Calculado;3=Não Calculado"  ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWZ"       ,"25"      ,"WZ_ALCOFM" ,"N"      ,6           ,2           ,"% M. COFINS"   ,"% M. Cofins"   ,"% M. Cofins"   ,"% Majorado Cofins"    ,"% Majorado Cofins"    ,"% Majorado Cofins"    , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,"M->WZ_TPCMCOF == '2'"  ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIJ"       ,"L6"      ,"EIJ_ALCOFM","N"      ,6           ,2           ,"% M. COFINS"   ,"% M. Cofins"   ,"% M. Cofins"   ,"% Majorado Cofins"    ,"% Majorado Cofins"    ,"% Majorado Cofins"    , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"7"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW8"       ,"91"      ,"W8_VLCOFM" ,"N"      ,9           ,2           ,"Vl. M.COFINS"  ,"Vl. M. Cofins" ,"Vl. M. Cofins" ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EI2"       ,"90"      ,"EI2_VLCOFM","N"      ,9           ,2           ,"Vl. M.COFINS"  ,"Vl. M. Cofins" ,"Vl. M. Cofins" ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"Vl. Majorado Cofins"  ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   
   aAdd(o:aHelpProb,{"YD_MAJ_COF",{"Este campo irá armazenar o percentual ",;
                                "de Cofins Majorado que será acrescido ",;
								"na alíquota do COFINS"}})
   
   aAdd(o:aHelpProb,{"YT_MJCOF"  ,{"Este campo identifica se o ",;
								   "importador utilizará ou o não ",;
								   "a majoração do COFINS. Se o campo ",;
								   "estiver preenchido como 'SIM' o ",;
                                   "sistema irá considerar a ",; 
								   "porcentagem majorada informada na ",;
								   "N.C.M ou no C.F.O. para calcular ",; 
								   "o COFINS. Caso esteja preenchido igual ",;
								   "a 'NÃO' o sistema não irá considerar ",;
								   "o valor majorado."}})
    
   aAdd(o:aHelpProb,{"WN_VLCOFM" ,{"Neste campo será apresentado ",;
								   "o valor do COFINS Majorado"}})
   
   aAdd(o:aHelpProb,{"WN_ALCOFM" ,{"Neste campo será apresentado ",;
								   "o percentual do COFINS Majorado"}})     
   
   aAdd(o:aHelpProb,{"WZ_TPCMCOF",{"Este campo determina que tipo ",;
								   "de calculo que será usado ",;
								   "para o COFINS Majorado. ",;
								   "1 = Padrão: O sistema irá ",;
								   "verificar se o campo Al.M.COFINS? ",;
								   "(YT_MJCOF) está igual a Sim. ",; 
								   "Em caso positivo será considerado ",;
								   "o valor do COFINS majorado ",;
								   "cadastrado no campo % M. COFINS ",;
								   "(YD_MAJ_COF) no cadastro da ",;
								   "N.C.M., em caso negativo o sistema ",;
								   "não irá considerar a alíquota ",; 
								   "majorada do COFINS. ",; 
								   "2 = Calculado: O sistema irá ",;
								   "considerar as informações do COFINS ",;
								   "majorado cadastrado no campo ",; 
								   "% M. COFINS (WZ_ALCOFM) no C.F.O. ",;
								   "3 = Não Calculado: O sistema ",;
								   "não irá considerar a alíquota majorada ",; 
								   "do COFINS"}})
   
   aAdd(o:aHelpProb,{"WZ_ALCOFM" ,{"Este campo deverá ser preenchido ",;
								   "com o percentual do COFINS Majorado ",;
								   "caso o campo '% M. COFINS' (WZ_ALCOFM) ",;
								   "esteja com a opção '2=Calculado' ",;
								   "pois esse será o valor acrescido ",;
								   "na alíquota do COFINS"}}) 
                                   
   aAdd(o:aHelpProb,{"EIJ_ALCOFM",{"Neste campo deverá ser informado ",;
                                  "o percentual de COFINS Majorado que ",;
                                  "será acrescido na alíquota do COFINS. ",;
                                  "Este valor deve ser acrescentado ",; 
                                  "manualmente no campo na alíquota do ",; 
                                  "COFINS no campo 'Ad. Val COF'(EIJ_ALACOF)"}})
   
   aAdd(o:aHelpProb,{"W8_VLCOFM" ,{"Valor do Cofins Majorado"}})
   
   aAdd(o:aHelpProb,{"EI2_VLCOFM",{"Valor do Cofins Majorado"}}) 
   
Return