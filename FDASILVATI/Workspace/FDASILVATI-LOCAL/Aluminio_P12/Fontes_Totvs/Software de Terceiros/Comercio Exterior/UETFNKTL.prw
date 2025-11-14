/*
Funcao      : UETFNKTL
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 02/08/2012 - 12:45
Revisao     : 
Obs.        : 
*/
*------------------------*
User Function UETFNKTL(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o| UETFNKTL(o)}} }
   oUpd:cTitulo   := "Melhorias de títulos a Receber da intergração EEC X FIN"
   oUpd:cDescricao:= "Implementou-se dois tratamentos para a integração do módulo Easy Export Control (EEC) com o módulo Financeiro (FIN), são eles:" + ENTER +;
                     "1 - Geração de várias parcelas de títulos a Receber no módulo Financeiro;e"+ ENTER +;
                     "2 - Alteracao da parcela do títulos a Receber do módulo Financeiro permanecendo o mesmo número de título."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETFNKTL(o)
*-------------------------*
Local cTexto := ""

Aadd(o:aHelpProb,{"EEC_TITCAM",{"O Tit. Cam é o número do título a Receber gerado no módulo Financeiro. A informação descrita neste campo é de extrema importancia para todo o processo, pois servirá como informação chave para ligar os processo retrocedentes como o processo de Cambio de exportação ao Título a Receber. Este campo é preenchido automaticamente pelo sistema para isto basta habilitar o parametro MV_AVG0214 via 'Configurador' (SIGACFG)."}})
Aadd(o:aHelpProb,{"EYC_CONDIC",{"O campo condição é onde contem uma condição para a execução do serviço a ser executado pelo EasyLink. Pode ser informados códigos ADVPLs que retornem um tipo lógico. O serviço só será executado caso o retorno deste campo seja igual à .T. (true)"}})
Aadd(o:aHelpProb,{"EYE_FUNCT" ,{"O campo função é onde contem a função a ser executada no serviço a ser executado pelo EasyLink. Pode ser informados códigos ADVPLs que efetuam o serviço configurado."}})

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC"       ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EEC"       ,"XP"      ,"EEC_TITCAM","C"      ,9           ,0           ,"Tit.Cam"  ,""         ,""         ,"Num. Tit. Cambio" ,""          ,""          , ""         ,""        ,TODOS_MODULOS,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
o:TableData("SX3"  ,{"EYC"       ,"09"      ,"EYC_CONDIC","C"      ,100         ,0           ,"Condicao" ,""         ,""         ,"Condicao execucao",""          ,""          , ""         ,""        ,TODOS_MODULOS,""          ,""     ,1         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,""         ,""          ,""         ,         })
o:TableData("SX3"  ,{"EYE"       ,"09"      ,"EYE_FUNCT" ,"C"      ,100         ,0           ,"Função"   ,""         ,""         ,"Função"           ,""          ,""          , "@!"       ,""        ,TODOS_MODULOS,""          ,""     ,1         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,""         ,""          ,""         ,         }) 
	   
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                         ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{"  "       ,"MV_AVG0213" ,"L"      ,"Habilita alteracao de titulos a Receber do modulo" ,""          ,""          ,"Financeiro permanecendo o mesmo numero de titulo.",""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"N"      })
o:TableData("SX6"  ,{"  "       ,"MV_AVG0214" ,"L"      ,"Habilita geracao de varias parcelas de títulos"    ,""          ,""          ,"a receber no modulo Financeiro."                  ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"N"      })

Return cTexto