#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)



/*
Funcao      : UDINTEGR
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : O Drawback Integrado permite a suspensão de impostos dos insumos adquiridos no mercado interno e no mercado externo
              para utilização em produto destinado a exportação
Autor       : Allan Oliveira Monteiro
Data/Hora   : 14/10/10
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDINTEGR(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDINTEGR(o)}}, {EDC,{|o|AtuaED0(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Regime de Suspensão Integrado"
   oUpd:cDescricao := "Este update implementa a rotina 'Compras Nacionais (EDCNF400)' que tem por objetivo controlar os saldos do 'Ato Concessório (EDCAC400)' quando estiver sob regime de Suspensão. Efetuará a baixa dos saldos no Ato Concessório, caso algum item for registrado como Compra Nacional."                    
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf



Return .T.

*-------------------------*
Static Function AtuaED0(o) 
*-------------------------*

Begin Sequence

   SX3->(DbSetOrder(2))                                                                                 
   If SX3->(DBSeek("ED0_STATUS"))
      If SX3->X3_ORDEM == "07"
         Break
      Else
         If SX3->(Reclock("SX3",.f.)) 
            SX3->X3_ORDEM := "07"	
         SX3->( MSUnlock() )
         EndIf  
      EndIf
   EndIf
   

   SX3->(DbSetOrder(1))                                                                                 
   SX3->(DBSeek("ED0"))                                                                                  
   While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ED0"
     If SX3->X3_CAMPO <> "ED0_MODAL"  .And. SX3->X3_CAMPO <> "ED0_STATUS" .And. Val(SX3->X3_ORDEM) > 6
        If SX3->(Reclock("SX3",.f.)) 
           SX3->X3_ORDEM := SOMAIT(SX3->X3_ORDEM)	
        SX3->( MSUnlock() )
        EndIf
     EndIf                                                  
   SX3->(dbSkip())
   Enddo


   
End Sequence               

Return Nil 


*-------------------------*
Static Function UDINTEGR(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   /*** Atualização do Menu ***/
   AtuMenuEDC()
   

   //////////////////////
   //Criação de Indices//
   //////////////////////
   
   //             "INDICE" ,"ORDEM" ,"CHAVE"                                          ,"DESCRICAO"                                                            ,"DESCSPA"                                                            ,"DESCENG"                                                             ,"PROPRI" ,"F3"         ,"NICKNAME" ,"SHOWPESQ" 
     Aadd(o:aSIX,{"ED8"    ,"5"     ,"ED8_FILIAL+ED8_PEDIDO+ED8_POSDI"                ,"Pedido + Posicao"                                                     ,"Pedido + Posicao"                                                   ,"Pedido + Posicao"                                                    ,"U"      ,""           ,""         ,"S"        })
     Aadd(o:aSIX,{"ED8"    ,"6"     ,"ED8_FILIAL+ED8_NF+ED8_SERIE"                    ,"Nota Fiscal + Serie"                                                  ,"Nota Fiscal + Serie"                                                ,"Nota Fiscal + Serie"                                                 ,"U"      ,""           ,""         ,"S"        })

   
   
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"       ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                            ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE"              ,"X3_VALID"                                 ,"X3_USADO"   ,"X3_RELACAO"                                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"           ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"                                                   ,"X3_INIBRW"                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
     Aadd(o:aSX3,{"ED2"        ,'52'       ,'ED2_IMPORT'     ,'C'       ,01           ,0            ,'Item Import.' ,               ,                      ,'Item importado'                        ,               ,                ,                          ,'!Vazio()'                                 ,TODOS_MODULOS,'"S"'                                                       ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,'S=Item Importado;N=Item Nacional'                    ,               ,              ,             ,"nOpc == 3"                                                 ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })    
     
     Aadd(o:aSX3,{"ED2"        ,"53"       ,"ED2_NF"         ,"C"       ,09           ,0            ,"Nota Fiscal"  ,"Factural"     ,"Invoice"             ,"Nota Fiscal"                           ,"Nota Fiscal"  ,"Nota Fiscal"   ,"@!"                      ,""                                         ,TODOS_MODULOS,""                                                          ,""      ,1          ,NOME+ORDEM+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""                                                    ,""             ,""            ,""           ,""                                                          ,""                                                             ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })    
     Aadd(o:aSX3,{"ED2"        ,"54"       ,"ED2_SERIE"      ,"C"       ,03           ,0            ,"Serie"        ,"Serie"        ,"Serie"               ,"Serie"                                 ,"Serie"        ,"Serie"         ,"@!"                      ,""                                         ,TODOS_MODULOS,""                                                          ,""      ,1          ,NOME+ORDEM+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""                                                    ,""             ,""            ,""           ,""                                                          ,""                                                             ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })         
     Aadd(o:aSX3,{"ED2"        ,"55"       ,"ED2_FORN"       ,"C"       ,06           ,0            ,"Fornecedor"   ,"Fornecedor"   ,"Fornecedor"          ,"Fornecedor"                            ,"Fornecedor"   ,"Fornecedor"    ,""                        ,""                                         ,TODOS_MODULOS,""                                                          ,"AVE005",1          ,NOME+ORDEM+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""                                                    ,""             ,""            ,""           ,""                                                          ,""                                                             ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })              
     Aadd(o:aSX3,{"ED2"        ,"56"       ,"ED2_LOJA"       ,"C"       ,02           ,0            ,"Loja"         ,"Loja"         ,"Loja"                ,"Loja"                                  ,"Loja"         ,"Loja"          ,""                        ,""                                         ,TODOS_MODULOS,""                                                          ,""      ,1          ,NOME+ORDEM+USO        ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""                                                    ,""             ,""            ,""           ,""                                                          ,""                                                             ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })         
     
     Aadd(o:aSX3,{"ED8"        ,'54'       ,'ED8_FORN'       ,'C'       ,06           ,0            ,'Fornecedor'   ,               ,                      ,'Fornecedor do Insumo'                  ,               ,                ,                          ,'!Vazio() .And. CE400VALID("ED8_FORN")'    ,TODOS_MODULOS,                                                            ,'AVE005',1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc == 3"                                                 ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"ED8"        ,'55'       ,'ED8_LOJA'       ,'C'       ,02           ,0            ,'Loja'         ,               ,                      ,'Loja do Insumo'                        ,               ,                ,                          ,'!Vazio() .And. CE400VALID("ED8_LOJA")'    ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc == 3"                                                 ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"ED8"        ,'56'       ,'ED8_NMFORN'     ,'C'       ,40           ,0            ,'Desc. Forn.'  ,               ,                      ,'Descrição do Fornecedor'               ,               ,                ,                          ,''                                         ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'V'         ,'V'         ,             ,            ,                                                      ,               ,              ,             ,                                                            ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           ,         })     
     Aadd(o:aSX3,{"ED8"        ,'07'       ,'ED8_PEDIDO'     ,'C'       ,15           ,0            ,'Pedido'       ,               ,                      ,'Nro. Do Pedido'                        ,               ,                ,                          ,'!Vazio()'                                 ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc == 3"                                                 ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           ,         })
     Aadd(o:aSX3,{"ED0"        ,'68'       ,'ED0_INTEGR'     ,'C'       ,01           ,0            ,'Integrado?'   ,               ,                      ,'Indica se é Drawback Integrado'        ,               ,                ,                          ,'!Vazio()'                                 ,TODOS_MODULOS,'If(M->ED0_MODAL == "1", "S", "N")'                         ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,'S=Sim;N=Não'                                         ,               ,              ,             ,'nOpc == 3 .And. M->ED0_MODAL == "1" .And. lED0Int'         ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })
     

    //Alteração
                //"X3_ARQUIVO" ,"X3_ORDEM"   ,"X3_CAMPO"       ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                            ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE"              ,"X3_VALID"                                                ,"X3_USADO"   ,"X3_RELACAO"                                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"           ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"                                     ,"X3_INIBRW"                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
     Aadd(o:aSX3,{"ED8"        ,'08'         ,'ED8_POSDI'      ,          ,             ,             ,'Posicao'      ,               ,                      ,'Posicao para DI ou para Pedido'        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })     
     Aadd(o:aSX3,{"ED8"        ,'30'         ,'ED8_SEQSIS'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,TODOS_MODULOS,                                                            ,''      ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,"4"         ,           ,            ,           ,           ,            ,           ,         })     
     Aadd(o:aSX3,{"ED8"        ,'26'         ,'ED8_NF'         ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,'CE400VALID("ED8_NF")'                                    ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })      
     Aadd(o:aSX3,{"ED8"        ,'29'         ,'ED8_AC'         ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,'CE400VALID("ED8_AC")'                                    ,TODOS_MODULOS,                                                            ,"ED4B"  ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })       
     Aadd(o:aSX3,{"ED8"        ,'21'         ,'ED8_MOEDA'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,'If(IsInCallStack("EDCNF400"),.F.,.T.)'       ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })          
     Aadd(o:aSX3,{"ED8"        ,'22'         ,'ED8_TX_MOE'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,'If(IsInCallStack("EDCNF400"),.F.,.T.)'       ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })          
     
     Aadd(o:aSX3,{"ED9"        ,'20'         ,'ED9_AC'         ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,           ,NOME+ORDEM+USO        ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })          

     Aadd(o:aSX3,{"ED0"        ,'04'         ,'ED0_IMPORT'     ,          ,             ,             ,'Beneficiária' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })             
     Aadd(o:aSX3,{"ED0"        ,'05'         ,'ED0_DESCIM'     ,          ,             ,             ,'Descr. Benef' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })             
     Aadd(o:aSX3,{"ED0"        ,'61'         ,'ED0_ELETRO'     ,          ,             ,             ,'Ctr.Siscomex' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })             
     Aadd(o:aSX3,{"ED0"        ,'07'         ,'ED0_STATUS'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,'Pertence("0123456") .And. AC400Valid("ED0_STATUS")'      ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,'58'         ,'ED0_DEFERI'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ1'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ2'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ3'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ4'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ5'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ6'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ7'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ8'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ9'      ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ10'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ11'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ12'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ13'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ14'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ15'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ16'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ17'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ18'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ19'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
     Aadd(o:aSX3,{"ED0"        ,             ,'ED0_CNPJ20'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,"N"         ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })              
    

     Aadd(o:aSX3,{"ED1"        ,'07'         ,'ED1_QTD'        ,          ,             ,             ,'Qtd. UM.Est.' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED1"        ,'09'         ,'ED1_PRCUNI'     ,          ,             ,             ,'Prc. Un. US$' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
    
     Aadd(o:aSX3,{"ED2"        ,'11'         ,'ED2_QTD'        ,          ,             ,             ,'Qtd. Necess.' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED2"        ,'13'         ,'ED2_PRCUNI'     ,          ,             ,             ,'Prc. Un. US$' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED2"        ,'20'         ,'ED2_CAMB'       ,          ,             ,             ,'Cob. Cambial' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED2"        ,'35'         ,'ED2_QTDNCM'     ,          ,             ,             ,'Qtd. UM.NCM'  ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED2"        ,'18'         ,'ED2_QTDCAL'     ,          ,             ,             ,'Qtd.Drawback' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                 
     Aadd(o:aSX3,{"ED2"        ,'16'         ,'ED2_PERCPE'     ,          ,             ,             ,               ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,"S"          ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                      
     
     Aadd(o:aSX3,{"ED4"        ,'09'         ,'ED4_QTD'        ,          ,             ,             ,'Qtd. Necess.' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                      
     Aadd(o:aSX3,{"ED4"        ,'10'         ,'ED4_QTDCAL'     ,          ,             ,             ,'Qtd.Drawback' ,               ,                      ,                                        ,               ,                ,                          ,                                                          ,             ,                                                            ,        ,1          ,                      ,           ,             ,            ,            ,            ,            ,             ,            ,                                                      ,               ,              ,             ,                                              ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           ,         })                      
                                                            
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
    //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"             ,"XB_DESCSPA"          ,"X5_DESCENG"          ,"XB_CONTEM"           ,"WB_WCONTEM"
   Aadd(o:aSXB,{ "ED4A"     , "1"      ,"01"     ,"DB"        ,"Atos Concessorio"     ,""                    ,""                    ,"ED4"                  ,             })
   Aadd(o:aSXB,{ "ED4A"     , "2"      ,"01"     ,"02"        ,"Ato Concessorio"      ,""                    ,""                    ,""                     ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"01"        ,"Ato Concessorio"      ,""                    ,""                    ,"ED4_AC"               ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"02"        ,"Item"                 ,""                    ,""                    ,"ED4_ITEM"             ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"03"        ,"Seq. A.C."            ,""                    ,""                    ,"ED4_SEQSIS"           ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"04"        ,"NCM"                  ,""                    ,""                    ,"ED4_NCM"              ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"05"        ,"Data de Validade"     ,""                    ,""                    ,"ED4_DT_VAL"           ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"06"        ,"Saldo quantidade L.I" ,""                    ,""                    ,"ED4_QT_LI"            ,             })
   Aadd(o:aSXB,{ "ED4A"     , "4"      ,"01"     ,"07"        ,"Saldo Valor L.I"      ,""                    ,""                    ,"ED4_VL_LI"            ,             })
   Aadd(o:aSXB,{ "ED4A"     , "5"      ,"01"     ,""          ,""                     ,""                    ,""                    ,"ED4->ED4_AC"          ,             })
   Aadd(o:aSXB,{ "ED4A"     , "5"      ,"02"     ,""          ,""                     ,""                    ,""                    ,"ED4->ED4_SEQSIS"      ,             })  
   
   //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"             ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"            ,"WB_WCONTEM"
   Aadd(o:aSXB,{ "ED4B"     , "1"      ,"01"     ,"RE"        ,"Atos Concessorio"     ,""                    ,""                    ,"ED4"                  ,             })
   Aadd(o:aSXB,{ "ED4B"     , "2"      ,"01"     ,"01"        ,""                     ,""                    ,""                    ,"EDCF3ED4()"           ,             })
   Aadd(o:aSXB,{ "ED4B"     , "5"      ,"01"     ,""          ,""                     ,""                    ,""                    ,"ED4->ED4_AC"          ,             })
   Aadd(o:aSXB,{ "ED4B"     , "5"      ,"02"     ,""          ,""                     ,""                    ,""                    ,"ED4->ED4_SEQSIS"      ,             })

                                     	

   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   //            "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                                                ,"X7_CDOMIN"    ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                              , "X7_CONDIC"                                      ,"X7_PROPRI
    Aadd(o:aSx7,{"ED2_PERCPE" ,"001"        ,"Min(M->ED2_PERCPE,5)"                                                    ,"ED2_PERCAP"   ,"P"      , "N"      , ""        , ""        , ""                                      , ""                                               ,  "S"     })
    Aadd(o:aSx7,{"ED8_COD_I"  ,"006"        ,'M->ED8_UMNCM := Posicione("SYD",1,xFilial("SYD")+M->ED8_NCM,"YD_UNID")'  ,"ED8_UMNCM"    ,"P"      , "N"      , ""        , ""        , ""                                      , ""                                               ,  "S"     })
    Aadd(o:aSx7,{"ED8_COD_I"  ,"007"        ,'M->ED8_PESO := Posicione("SB1",1,xFilial("SB1")+M->ED8_COD_I,"B1_PESO")' ,"ED8_PESO"     ,"P"      , "N"      , ""        , ""        , ""                                      , ""                                               ,  "S"     })   

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb,{"ED2_IMPORT",{"Indica se o insumo é importado ","ou adquirido no mercado interno"}}) 
      Aadd(o:aHelpSol ,{"ED2_IMPORT",{"Indica se o insumo é importado ","ou adquirido no mercado interno"}}) 
      
      Aadd(o:aHelpProb,{"ED8_FORN",{"Código do Fornecedor ", "do insumo"}}) 
      Aadd(o:aHelpSol ,{"ED8_FORN",{"Código do Fornecedor ", "do insumo"}})
      
      Aadd(o:aHelpProb,{"ED8_LOJA",{"Loja do Fornecedor do insumo"}}) 
      Aadd(o:aHelpSol ,{"ED8_LOJA",{"Loja do Fornecedor do insumo"}})
      
      Aadd(o:aHelpProb,{"ED8_PEDIDO",{"Nro. Do Pedido feito ao","  Fornecedor do Insumo"}}) 
      Aadd(o:aHelpSol ,{"ED8_PEDIDO",{"Nro. Do Pedido feito ao","  Fornecedor do Insumo"}}) 
      
      Aadd(o:aHelpProb,{"ED0_INTEGR",{"Indica se o Drawback", " é Suspensao Integrado"}}) 
      Aadd(o:aHelpSol ,{"ED0_INTEGR",{"Indica se o Drawback", " é Suspensao Integrado", ", ou seja, permite aquisicao de"," insumos no Mercado Interno"," com beneficio."}})
      
      Aadd(o:aHelpProb,{"ED8_POSDI",{"Posição da DI ou Pedido."}}) 
      Aadd(o:aHelpSol ,{"ED8_POSDI",{"Posição da DI ou Pedido."}})
      
      Aadd(o:aHelpProb,{"ED2_NF"   ,{"Nro. da Nota Fiscal" }}) 
      Aadd(o:aHelpProb,{"ED2_SERIE",{"Série da Nota Fiscal"}})       
      Aadd(o:aHelpProb,{"ED2_FORN" ,{"Código do Fornecedor"}})       
      Aadd(o:aHelpProb,{"ED2_LOJA" ,{"Loja do Fornecedor"  }})      

Return NIL   


*---------------------------*
Static Function AtuMenuEDC()
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0 
Local cRet       := ""
Local cNewMenu   := ""
Local nPosFim, nPos
Local lAtu := .F. 
Local i, aMenuNew := {}

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaedc" //Drawback

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)

   cNewMenu := {}
   
   /******    Submenu Compras Nacionais    ******/
   /*AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Compras Nacionais</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCNF400</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>50</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EDCNF400</Function>","<Function>EDCMN400</Function>",aNewMenu,@cRet,"Compras Nacionais")*/
   
   
   If aScan(aMenu,{|e| Upper('<Title lang="pt">Compras Nacionais</Title>') $ Upper(StrTran(e,CHR(9),""))}) == 0
      nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Manutencao de Di´s</Title>') $ Upper(StrTran(e,CHR(9),""))})-1
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      cNewMenu :=   TA2+'<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="pt">Compras Nacionais</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="es">Compras Nacionais</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Title lang="en">Compras Nacionais</Title>'+Chr(13)+Chr(10)+;
                    TAB+'<Function>EDCNF400</Function>'+Chr(13)+Chr(10)+;
                    TAB+'<Type>1</Type>'+Chr(13)+Chr(10)+;
                    TAB+'<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                    TAB+'<Module>50</Module>'+Chr(13)+Chr(10)+;
                    TA2+'</MenuItem>'+Chr(13)+Chr(10)
      
      aAdd(aMenu,NIL)
      aIns(aMenu,nPosFim+1)
      aMenu[nPosFim+1] := cNewMenu  
      
      cNewMenu := ""     
      
      lAtu := .T.
   EndIf
   
   
   If (nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Carta de Di</Title>') $ Upper(StrTran(e,CHR(9),""))})-1) > 0
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      For i := nPos to nPosFim
         AADD(aMenuNew,aMenu[nPos])
         ADEL(aMenu,nPos)
      Next i
      
      If (nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Ext. Anterioridade</Title>') $ Upper(StrTran(e,CHR(9),""))})-1) > 0 
         nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
   
         For i := 1 to Len(aMenuNew)
            nPosFim++
            aIns(aMenu,nPosFim)
            aMenu[nPosFim] := aMenuNew[i]
         Next i 
         
         aMenuNew:= {} 
         
      EndIf
      
      lAtu := .T.
   EndIf 
   
   If (nPos := aScan(aMenu,{|e| Upper('<Function>EDCCE400</Function>') $ Upper(StrTran(e,CHR(9),""))})-4) > 0
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      For i := nPos to nPosFim
         ADEL(aMenu,nPos)
         ASIZE(aMenu,Len(aMenu) - 1)
      Next i 
      
      
      If (nPos := aScan(aMenu,{|e| Upper('<Title lang="pt">Manutencao de Di´s</Title>') $ Upper(StrTran(e,CHR(9),""))})-2) > 0 
        
         cNewMenu :=   TA2+'<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                       TAB+'<Title lang="pt">RE`s Externos</Title>'+Chr(13)+Chr(10)+;
                       TAB+'<Title lang="es">RE`s Externos</Title>'+Chr(13)+Chr(10)+;
                       TAB+'<Title lang="en">RE`s Externos</Title>'+Chr(13)+Chr(10)+;
                       TAB+'<Function>EDCRE400</Function>'+Chr(13)+Chr(10)+;
                       TAB+'<Type>1</Type>'+Chr(13)+Chr(10)+;
                       TAB+'<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                       TAB+'<Module>50</Module>'+Chr(13)+Chr(10)+;
                       TA2+'</MenuItem>'+Chr(13)+Chr(10)
   
          aAdd(aMenu,NIL)
          aIns(aMenu,nPos+1)
          aMenu[nPos+1] := cNewMenu 
         
         cNewMenu := {}
      EndIf
      
      lAtu := .T.
   EndIf 
   
   
  
   If !lAtu
      Break
   EndIf
   
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaedc atualizado." + ENTER
EndIf

Return cRet

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF

/**=====================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr)
*=====================================================================*
Local nPos, i

Begin Sequence

   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      If nPos > 0
         While nPos <= Len(aMenu) .And. !("</MENU>" $ Upper(aMenu[nPos]))
            ++nPos
         EndDo
         For i := 1 To Len(aNewMenu)
            aAdd(aMenu, Nil)
            aIns(aMenu, nPos+i)
            aMenu[nPos+i] := aNewMenu[i]
         Next
      Else
         cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
         cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
      EndIf
   EndIf

End Sequence

Return */
