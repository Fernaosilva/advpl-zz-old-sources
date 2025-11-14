/*
Funcao      : UITHKKDD
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 11/06/2013 :: 15:08
*/
*----------------------*
User Function UITHKKDD(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHKKDD(o)}} }
   oUpd:cTitulo := "Registro de Majoração do PIS na Importação"
   oUpd:cDescricao := "Tratamento de controle de % de PIS majorado," +; 
                      "visando atender à lei 10.485/2002. Desta forma, é possível controlar o % "+;
                      "majorado do PIS pra NCMs cadastradas para importação, a aplicação do regime "+;
                      "por importador e o tipo de calculo a ser aplicado ao processo. "+;
                      "Ao emitir a NFE, será considerado o % de PIS "+; 
                      "acrescido do % majorado para o calculo do imposto, de acordo com o calculo "+;
                      "escolhido, sendo possível visualizar o % e o valor majorados, que serão "+;
                      "destacados nos campos 'Vl. M. PIS' (WN_VLPISM) e '% M. PIS' (WN_ALPISM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHKKDD(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYD"       ,"49"      ,"YD_MAJ_PIS","N"      ,6           ,2           ,"% M. PIS"      ,"% M. PIS"      ,"% M. PIS"      ,"% Majorado PIS"       ,"% Majorado PIS"    ,"% Majorado PIS"          , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SYT"       ,"40"      ,"YT_MJPIS"  ,"C"      ,1           ,0           ,"Al.M. PIS?"    ,"Al. M. PIS?"   ,"Al. M. PIS?"   ,"Al. Majorada PIS?"    ,"Al. Majorada PIS?" ,"Al. Majorada PIS?"       , ""             ,"Pertence('1,2')"   ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"1=Sim;2=Não"                           ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"C8"      ,"WN_VLPISM" ,"N"      ,9           ,2           ,"Vl. M.PIS"     ,"Vl. M. PIS"    ,"Vl. M. PIS"    ,"Vl. Majorado PIS"     ,"Vl. Majorado PIS"  ,"Vl. Majorado PIS"        ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"C9"      ,"WN_ALPISM" ,"N"      ,6           ,2           ,"% M. PIS"      ,"% M. PIS"      ,"% M. PIS"      ,"% Majorado PIS"       ,"% Majorado PIS"    ,"% Majorado PIS"          , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWZ"       ,"26"      ,"WZ_TPCMPIS","C"      ,1           ,0           ,"Tipo Calc PIS" ,"Tipo Calc PIS" ,"Tipo Calc PIS" ,"Tipo de Calculo PIS"  ,"Tipo de Calculo PIS"  ,"Tipo de Calculo PIS"  , ""             ,"Pertence('1,2,3')" ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,"1=Padrão;2=Calculado;3=Não Calculado"  ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWZ"       ,"27"      ,"WZ_ALPISM" ,"N"      ,6           ,2           ,"% M. PIS"      ,"% M. PIS"      ,"% M. PIS"      ,"% Majorado PIS"       ,"% Majorado PIS"    ,"% Majorado PIS"          , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,"M->WZ_TPCMPIS == '2'"  ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIJ"       ,"L7"      ,"EIJ_ALPISM","N"      ,6           ,2           ,"% M. PIS"      ,"% M. PIS"      ,"% M. PIS"      ,"% Majorado PIS"       ,"% Majorado PIS"    ,"% Majorado PIS"          , "@E 999.99"    ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"7"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW8"       ,"92"      ,"W8_VLPISM" ,"N"      ,9           ,2           ,"Vl. M.PIS"     ,"Vl. M. PIS"    ,"Vl. M. PIS"    ,"Vl. Majorado PIS"     ,"Vl. Majorado PIS"  ,"Vl. Majorado PIS"        ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE"    ,"X3_VALID"          ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                               ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EI2"       ,"91"      ,"EI2_VLPISM","N"      ,9           ,2           ,"Vl. M.PIS"     ,"Vl. M. PIS"    ,"Vl. M. PIS"    ,"Vl. Majorado PIS"     ,"Vl. Majorado PIS"  ,"Vl. Majorado PIS"        ,"@E 999,999.99" ,"Positivo()"        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""                                      ,""          ,""          ,""          ,""                       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   
   aAdd(o:aHelpProb,{"YD_MAJ_PIS",{"Este campo irá armazenar o percentual ",;
                                "de PIS Majorado que será acrescido ",;
								"na alíquota do PIS"}})
   
   aAdd(o:aHelpProb,{"YT_MJPIS"  ,{"Este campo identifica se o ",;
								   "importador utilizará ou o não ",;
								   "a majoração do PIS. Se o campo ",;
								   "estiver preenchido como 'SIM' o ",;
                                   "sistema irá considerar a ",; 
								   "porcentagem majorada informada na ",;
								   "N.C.M ou no C.F.O. para calcular ",; 
								   "o PIS. Caso esteja preenchido igual ",;
								   "a 'NÃO' o sistema não irá considerar ",;
								   "o valor majorado."}})
    
   aAdd(o:aHelpProb,{"WN_VLPISM" ,{"Neste campo será apresentado ",;
								   "o valor do PIS Majorado"}})
   
   aAdd(o:aHelpProb,{"WN_ALPISM" ,{"Neste campo será apresentado ",;
								   "o percentual do PIS Majorado"}})     
   
   aAdd(o:aHelpProb,{"WZ_TPCMPIS",{"Este campo determina que tipo ",;
								   "de calculo que será usado ",;
								   "para o PIS Majorado. ",;
								   "1 = Padrão: O sistema irá ",;
								   "verificar se o campo Al.M.PIS? ",;
								   "(YT_MJPIS) está igual a Sim. ",; 
								   "Em caso positivo será considerado ",;
								   "o valor do PIS majorado ",;
								   "cadastrado no campo % M. PIS ",;
								   "(YD_MAJ_PIS) no cadastro da ",;
								   "N.C.M., em caso negativo o sistema ",;
								   "não irá considerar a alíquota ",; 
								   "majorada do PIS. ",; 
								   "2 = Calculado: O sistema irá ",;
								   "considerar as informações do PIS ",;
								   "majorado cadastrado no campo ",; 
								   "% M. PIS (WZ_ALPISM) no C.F.O. ",;
								   "3 = Não Calculado: O sistema ",;
								   "não irá considerar a alíquota majorada ",; 
								   "do PIS"}})
   
   aAdd(o:aHelpProb,{"WZ_ALPISM" ,{"Este campo deverá ser preenchido ",;
								   "com o percentual do PIS Majorado ",;
								   "caso o campo '% M. PIS' (WZ_ALPISM) ",;
								   "esteja com a opção '2=Calculado' ",;
								   "pois esse será o valor acrescido ",;
								   "na alíquota do PIS"}}) 
                                   
   aAdd(o:aHelpProb,{"EIJ_ALPISM",{"Neste campo deverá ser informado ",;
                                  "o percentual de PIS Majorado que ",;
                                  "será acrescido na alíquota do PIS. ",;
                                  "Este valor deve ser acrescentado ",; 
                                  "manualmente no campo na alíquota do ",; 
                                  "PIS no campo 'Ad. Val PIS'(EIJ_ALAPIS)"}})
   
   aAdd(o:aHelpProb,{"W8_VLPISM" ,{"Valor do PIS Majorado"}})
   
   aAdd(o:aHelpProb,{"EI2_VLPISM",{"Valor do PIS Majorado"}}) 
   
Return