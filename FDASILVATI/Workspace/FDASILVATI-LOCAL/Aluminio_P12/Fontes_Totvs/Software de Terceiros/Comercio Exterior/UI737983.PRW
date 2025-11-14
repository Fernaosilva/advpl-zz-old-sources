/*
Funcao      : UI737983
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 31/01/2012
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI737983(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI737983(o)}} }
   oUpd:cTitulo    := "Criação do campo EIF_SEQUEN"
   oUpd:cDescricao := "Este Update implementa no módulo Easy Import Control (SIGAEIC), a criação do campo Sequência (EIF_SEQUEN) para permitir a inclusão de semelhantes documentos para despacho no mesmo processo de desembaraço."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI737983(o)
*-------------------------*

   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO"                                           ,"X2_PYME","X2_MODULO"})
   o:TableData("SX2"  ,{"EIF"     ,"\DATA\" ,"EIF"+SM0->M0_CODIGO+"0" ,"Documentos para Despacho" ,"Documentos para Envio"    ,"Documents for Dispatch"   ,""         ,"E"      ,0         ,""      ,"EIF_FILIAL+EIF_HAWB+EIF_CODIGO+EIF_DOCTO+EIF_SEQUEN","N"      ,17       })

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                              ,"DESCRICAO"                                     ,"DESCSPA"                                       ,"DESCENG"                                       })
   o:TableData("SIX"  ,{"EIF"    ,"1"     ,"EIF_FILIAL+EIF_HAWB+EIF_CODIGO+EIF_DOCTO+EIF_SEQUEN","Processo + Tipo Docto. + Documento + Sequencia","Processo + Tipo Docto. + Documento + Sequencia","Process + Doct. Type + Document + Sequence"})

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO"    ,"X3_RELACAO"                     ,"X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EIF"       ,"05"      ,"EIF_SEQUEN","C"      ,4           ,0           ,"Sequência","Sequência","Sequência" ,"Sequência" ,"Sequência" ,"Sequência" , ""         ,""        ,TODOS_MODULOS ,"DI500GrvCpoVisual('EIF_SEQUEN')",""     ,1         ,           ,""        ,""          ,""         ,"N"        ,"V"         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                        })
   o:TableData("SXB"  ,{"SJL"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"WORK->WKTEC == SJL->JL_NCM  .And. EVAL(bAtributo)"})   
 
Return 