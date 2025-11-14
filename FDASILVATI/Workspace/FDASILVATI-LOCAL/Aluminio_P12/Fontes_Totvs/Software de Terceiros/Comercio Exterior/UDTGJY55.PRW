#INCLUDE "AVERAGE.CH"

/*
Funcao      : UDTGJY55
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criar campos na tabela de Itens a importar referente a DI Original,
              Carregar na base de dados as DI`s Originais referente ao item a importar
Autor       : Allan Oliveira Monteiro
Data/Hora   : 23/03/2012 - 9:30
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDTGJY55(o)
*----------------------*
Private oProcessa
oProcessa := MsNewProcess():New({|| AtuDIOriginal() },"Atualizando dados DI´s Originais...","",.T.) 

If FindFunction("AVUpdate01")
   oUpd          	:= AVUpdate01():New()
   oUpd:aChamados	:= { {EDC, {|o| UDTGJY55(o)}} }
   oUpd:cTitulo   := "Atualização das DI´s Originais"
   oUpd:cDescricao:= "Implementou-se adequações para que sejam carregadas as DI´s originais dos itens a importar do Ato Concessório de Isenção."
   If MsgYesNo("Deseja Atualizar a base de dados para carregar as DI´s/Adições Originais","Aviso")
      oUpd:aDados		:= { {|| oProcessa:Activate( ) } }
   EndIf
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UDTGJY55(o)
*-------------------------*
   //Criação de Parâmetros
   o:TableStruct('SX6',{'X6_FIL','X6_VAR','X6_TIPO','X6_DESCRIC','X6_DSCSPA','X6_DSCENG','X6_DESC1','X6_DSCSPA1','X6_DSCENG1','X6_DESC2','X6_DSCSPA2','X6_DSCENG2','X6_CONTEUD','X6_CONTSPA','X6_CONTENG','X6_PROPRI','X6_PYME','X6_VALID','X6_INIT','X6_DEFPOR','X6_DEFSPA','X6_DEFENG'})
   o:TableData('SX6',{,'MV_EDC0010','L','Define se o Código do Item devem ser impresso no','Define se o Código do Item devem ser impresso no','Define se o Código do Item devem ser impresso no','RID (Relatório de Importação de Drawback) e no RED','RID (Relatório de Importação de Drawback) e no RED','RID (Relatório de Importação de Drawback) e no RED','(Relatório de Exportação de Drawback).','(Relatório de Exportação de Drawback).','(Relatório de Exportação de Drawback).','.F.','.F.','.F.','S','S',,,,,})

    /////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////   
   o:TableStruct("SX3"  ,{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"          ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"    ,"X3_TITENG"          ,"X3_DESCRIC"                ,"X3_DESCSPA"                    ,"X3_DESCENG"               ,"X3_PICTURE"                 ,"X3_VALID"  ,"X3_USADO"     ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"    ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"              ,"X3_CBOXSPA" ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"})
   o:TableData("SX3"    ,{"ED2"       ,"60"      ,"ED2_PDANT"         , "C"      , 13          , 0           , "Ped. Ant."    , "Ped. Ant."   ,"Ped. Ant."          , "Pedido Anterior "         ,"Pedido Anterior "              ,"Pedido Anterior "         , ""                          ,""          ,NAO_USADO      ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , ""         ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })
   o:TableData("SX3"    ,{"ED2"       ,"61"      ,"ED2_SEQANT"        , "C"      , 5           , 0           , "Seq. Ant."    , "Seq. Ant."   ,"Seq. Ant."          , "Sequencia Anterior "      ,"Sequencia Anterior "           ,"Sequencia Anterior "      , ""                          ,""          ,NAO_USADO      ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , ""         ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })
   o:TableData("SX3"    ,{"ED2"       ,"62"      ,"ED2_SLDANT"        , "N"      , 15          , 5           , "Saldo Ant."   , "Saldo Ant."  ,"Saldo Ant."         , "Saldo Anterior do Ped."   ,"Saldo Anterior do Ped."        ,"Saldo Anterior do Ped."   , "@E 999,999,999.99999"      ,""          ,NAO_USADO      ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , ""         ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })   
   o:TableData("SX3"    ,{"ED2"       ,"63"      ,"ED2_SEQIT"         , "C"      , 5           , 0           , "Seq. Item"    , "Seq. Item"   ,"Seq. Item"          , "Sequencia do Item na ED2" ,"Sequencia do Item na ED2"      ,"Sequencia do Item na ED2" , "9999"                      ,""          ,NAO_USADO      ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , ""         ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })      
   o:TableData("SX3"    ,{"ED2"       ,"64"      ,"ED2_DI_ORI"        , "C"      , 10          , 0           , "Nrº DI Ori"   , "Nrº DI Ori"  ,"Nrº DI Ori"         , "Numero DI Original"       ,"Numero DI Original"            ,"Numero DI Original"       , "@R 99/9999999-9"           ,""          ,TODOS_MODULOS  ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , "S"        ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })   
   o:TableData("SX3"    ,{"ED2"       ,"65"      ,"ED2_ADANT"         , "C"      , 3           , 0           , "Adicao Ori."  , "Adicao Ori." ,"Adicao Ori."        , "Adicao Original "         ,"Adicao Original "              ,"Adicao Original "         , "999"                       ,""          ,TODOS_MODULOS  ,""               ,""      ,0          ,NOME+ORDEM+USO ,""         ,""           ,""          , "S"        ,""          , ""         , ""          , ""         , ""                    , ""          , ""            ,""           , ""       , ""         ,""          , ""         ,""         , ""         , ""        ,           ,            ,           })      
   o:TableData("SX3"    ,{"ED2"       ,          ,"ED2_PERCPE"        ,          ,             ,             , "Perc. Perda"  , "Perc. Perda" ,"Perc. Perda"        ,                            ,                                ,                           ,                             ,            ,               ,                 ,        ,           ,               ,           ,             ,            ,            ,            ,            ,             ,            ,                       ,             ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           })      
      
   //Criação de Perguntes
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT"                   ,"X1_PERSPA"                    ,"X1_PERENG"                   ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO"      ,"X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   o:TableData("SX1"  ,{"PA150"     ,"01"        ,"Buscar DI/Adicao Original?"   ,"Buscar DI/Adicao Original?"   ,"Buscar DI/Adicao Original?"  ,"MV_CH1"    ,"C"       , 1                , 0          , 0          ,"C"     ,""        ,"MV_PAR01","1 - Não" ,""          ,""          ,""        ,""        ,"2 - Sim" ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""     ,""       ,""         ,""       ,""          ,""        })     
   
   //Criação de Índices
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                                                ,"DESCRICAO"                                                                ,"DESCSPA"                                                               ,"DESCENG"                                                               ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" })
   o:TableData("SIX"  ,{'ED2'    , '9'    , 'ED2_FILIAL + ED2_PD + ED2_SEQIT'                                                                     , 'Pedido Drawback + Sequencia Item'                                        , 'Pedido Drawback + Sequencia Item'                                     , 'Pedido Drawback + Sequencia Item'                                     , 'S'     , ''  , ''        , 'S'       })
   o:TableData("SIX"  ,{'ED2'    , 'A'    , 'ED2_FILIAL+ED2_PD+ED2_DI_NUM+ED2_HAWB+ED2_INVOIC+ED2_PO_NUM+ED2_POSICA+ED2_PGI_NU+ED2_RE'            , 'Pedido+ DI +Processo + Invoice + No. do P.O. + Posicao + No. PLI + RE'   , 'Pedido+ DI +Processo + Invoice + No. do P.O. + Posicao + No. PLI + RE', 'Pedido+ DI +Processo + Invoice + No. do P.O. + Posicao + No. PLI + RE', 'S'     , ''  , ''        , 'S'       })
   
   //*** Inclusao
   Aadd(o:aHelpProb,{"ED2_PDANT"   ,{"Pedido de Drawback anterior."}})
   Aadd(o:aHelpProb,{"ED2_SEQANT"  ,{"Sequencia anterior."}})
   Aadd(o:aHelpProb,{"ED2_ADANT"   ,{"Adicao Original."}})  
   Aadd(o:aHelpProb,{"ED2_SLDANT"  ,{"Saldo do Pedido de Drawback Anterior."}}) 
   Aadd(o:aHelpProb,{"ED2_SEQIT"   ,{"Sequencia do Item para controle da tabela de Itens a Importar."}}) 
   Aadd(o:aHelpProb,{"ED2_DI_ORI"  ,{"DI Original, onde houve recolhimento dos impostos."}})


Return NIL

*----------------------------------*
Static Function AtuDIOriginal() 
*----------------------------------*
Local cQuery  
Local oProcseq := MsNewProcess():New({|| AtuED2SeqIt(@oProcseq)  },"Atualizando Sequencia dos Itens a Importar...","",.T.) 
Private cNomArq1
Private aPedDraw := {}  

ChkFile("ED2")

Begin Transaction

oProcseq:Activate( ) 


cQuery := "Select ED0_PD,(Select COUNT(*) From " + RetSQLName("ED2")  
cQuery += " ED2 Where ED0.ED0_PD = ED2.ED2_PD and ED2.D_E_L_E_T_ != '*' and ED2.ED2_FILIAL = '"+ xFilial("ED2") +"') AS ED2COUNT From " + RetSQLName("ED0")   
cQuery += " ED0 where ED0.ED0_MODAL  = '2'  AND ED0.D_E_L_E_T_ != '*' AND ED0.ED0_FILIAL = '" + xFilial("ED0") + "' ORDER BY ED0.ED0_PD "
cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"TRB", .F., .F. ) 

TRB->(DbGoTop()) 

Begin Sequence

oProcessa:SetRegua1(TRB->(RecCount()))

While TRB->(!EOF())

   oProcessa:IncRegua1("Atualizando Ped. Drawback: " + AllTRIM(TRB->ED0_PD)) 
   
   oProcessa:SetRegua2(TRB->ED2COUNT)
   
   //Processa o Ato  
   ProcessED2(TRB->ED0_PD)

TRB->(DbSkip())
EndDo 

End Sequence

TRB->( dbCloseArea() )   


End Transaction

Return
                            
*-----------------------------------------------*
Function ProcessED2(cPedDraw)
*-----------------------------------------------*
Local nRecED2 
Local aDadosED2:= {}, aRetDI := {}, aDIChave := {} 
Local lRet := .T.
Local i 



If  Type("aPedDraw") == "A"  .And. ASCAN(aPedDraw,{|x|  x == cPedDraw}) > 0
   Return
EndIf

ED2->(DbSetOrder(10))//ED2_FILIAL+ED2_PD+ED2_DI_NUM+ED2_HAWB+ED2_INVOIC+ED2_PO_NUM+ED2_POSICA+ED2_PGI_NU+ED2_RE
If ED2->(DbSeek(xFilial("ED2") + AVKEY(cPedDraw,"ED2_PD")))
      
      AADD(aPedDraw,cPedDraw)
      oProcessa:IncRegua2("Atualizando o Item: " + AllTRIM(ED2->ED2_ITEM) + " com Seq. It: " + AllTRIM(ED2->ED2_SEQIT))  
      While xFilial("ED2") == ED2->ED2_FILIAL .And. cPedDraw == ED2->ED2_PD 
      
         nRecED2 := ED2->(Recno())
      
                  
         If !Empty(ED2->ED2_DI_ORI) 
            ED2->(DbSkip())
            Loop
         EndIf 
               
         //Função que busca as chaves das DI`s anteriores
         aRetDI  := AC400FindKeyDI("ED2",.F.)
         lRet    := aRetDI[1][1]
         aDIChave:= aRetDI[1][2]   
         
         If !lRet
            MsgInfo("Para execução completa do update as tabelas devem estar em modo exclusivo seu utilização.") 
            Break
         EndIf
         
         //Se nao tiver preenchido as proprias DI`s e adicoes sao originais
         If Empty(aDIChave)
            IF ED2->(RecLock("ED2",.F.))
               ED2->ED2_DI_ORI := ED2->ED2_DI_NUM
               ED2->ED2_ADANT  := ED2->ED2_ADICAO            
            ED2->(MsUnlock())  
            EndIf 
         Else
            For i := 1 To ED2->(FCount())
               AADD(aDadosED2,ED2->&(FieldName(i)) )
            Next i
            
            //Atualiza DI`s, Adicoes e Saldos / Se Necessario efetua as Quebras
            AC400DIOri(aDIChave,"ED2",aDadosED2)
         EndIf
      
         ED2->(DbGoto(nRecED2))
         
      ProcessMessage()    
         
      ED2->(DbSkip())
      EndDo
EndIf  



*-------------------------------------*
Static Function AtuED2SeqIt(oProcseq)
*-------------------------------------*
Local cSeqIt, cPedDraw, cQuery
Local nRecED2 
Local bWhile


cQuery := "Select ED0_PD,ED0_MODAL ,(Select COUNT(*) From " + RetSQLName("ED2")  
cQuery += " ED2 Where ED0.ED0_PD = ED2.ED2_PD and ED2.D_E_L_E_T_ != '*' and ED2.ED2_FILIAL = '"+ xFilial("ED2") +"') AS ED2COUNT From " + RetSQLName("ED0")   
cQuery += " ED0 where ED0.D_E_L_E_T_ != '*' AND ED0.ED0_FILIAL = '" + xFilial("ED0") + "' ORDER BY ED0.ED0_PD "
cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F. ) 

QRY->(DbGoTop()) 

oProcseq:SetRegua1(QRY->(RecCount()))

While QRY->(!EOF()) 

   oProcseq:IncRegua1("Atualizando Ped. Drawback: " + AllTRIM(QRY->ED0_PD))
   
   oProcseq:SetRegua2(QRY->ED2COUNT) 
   
   ED2->(DbSetOrder(9)) //ED2_FILIAL + ED2_PD + ED2_SEQIT 
   ED2->(AVSeekLast(xFilial("ED2")+QRY->ED0_PD))
   If Empty(ED2->ED2_SEQIT)
      bWhile := {|| ED2->(DbSeek(xFilial("ED2") + QRY->ED0_PD + AVKEY("","ED2_SEQIT") )) }
      cSeqIt := "00001" 
      ED2->(DbSetOrder(9)) //ED2_FILIAL + ED2_PD + ED2_SEQIT
   Else
      bWhile := {|| ED2->(!EOF()) .And. xFilial("ED2") == ED2->ED2_FILIAL  .And. QRY->ED0_PD == ED2->ED2_PD } 
      cSeqIt := SOMAIT(ED2->ED2_SEQIT)
      ED2->(DbSetOrder(1)) //ED2_FILIAL + ED2_PD + ED2_ITEM
      ED2->(DbSeek(xFilial("ED2") + QRY->ED0_PD ))
   EndIf


   While Eval(bWhile) 
   
      oProcseq:IncRegua2("Atualizando o Item: " + AllTRIM(ED2->ED2_ITEM))
           
      If ED2->(RecLock("ED2", .F.))
         If Empty(ED2->ED2_SEQIT)  
            ED2->ED2_SEQIT := cSeqIt
            cSeqIt := SOMAIT(ED2->ED2_SEQIT)
            lSeqIt := .F. 
         EndIF
         If QRY->ED0_MODAL == "2" //Isenção
            ED2->ED2_SLDANT := ED2->ED2_QTDNCM 
            ED2->ED2_DI_ORI := "" 
         EndIF
         ED2->(MsUnLock())
      EndIf
      
   ED2->(DbSkip())
   EndDo 

QRY->(DbSkip())   
EndDo  


QRY->(DbCloseArea())

Return

