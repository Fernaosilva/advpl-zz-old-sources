#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"
#INCLUDE "Fileio.ch"

/*
Funcao      : UE101231
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
*/
*----------------------*
User Function UE101231(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE101231(o)}} }
   oUpd:cTitulo    := "Inclusão de campos na Carta Remessa"
   oUpd:cDescricao := "Implementou-se a melhoria na rotina de Carta Remessa (EI200INTIT), incluindo os campos Nome de Cia de Transporte (EXL_NCOMP), "+;
                      "Nome do Navio (EXL_NNAVIO), País de Destino (EXL_PDEST), Descrição de Mercadoria (EXL_DESCM) e Banco (EXL_BANCO) e a criação do novo "+;
					  "Relatório de Carta Remessa (EECEI203.APH) contendo os novos campos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE101231(o)
*-------------------------*
   
   /////////////////////////
   ///Criação dos Indices///                                                                                                                    
   /////////////////////////
  // o:TableStruct("SIX",{"INDICE"  ,"ORDEM" ,"CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI"    ,"F3"        ,"NICKNAME" , "SHOWPESQ"},1)
   /*** Carta Remessa ***/
   
   
   // Campos Carta Remessa no Embarque
   o:TableStruct("SX3", {"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",                                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"    ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  , "X3_RESERV"   ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER", "X3_CBOX"                ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"})
   o:TableData("SX3",   { "EXL"        ,      ,   "EXL_NCOMP"  , "C"          , 35             ,0  ,"Nome CIA Transp.","Nome CIA Transp." ,"Nome CIA Transp." ,"Nome CIA Transp.", "Nome CIA Transp.","Nome CIA Transp."  ,         ,            ,TODOS_MODULOS ,            ,            ,            , TAM+ORDEM+USO ,            ,            ,            ,    "S"     ,            ,            ,            ,            ,                          ,            ,            ,            ,            ,            ,            ,     "6"    ,         })  
   o:TableData("SX3",   { "EXL"        ,      ,   "EXL_NNAVIO" , "C"          , 100            ,0  ,"Nome do Navio","Nome do Navio","Nome do Navio","Nome do Navio", "Nome do Navio","Nome do Navio" ,         ,                                 ,TODOS_MODULOS ,            ,            ,            , TAM+ORDEM+USO ,            ,            ,            ,    "S"     ,            ,            ,            ,            ,                          ,            ,            ,            ,            ,            ,            ,     "6"    ,         })  
   o:TableData("SX3",   { "EXL"        ,      ,   "EXL_PDEST"  , "C"          , 58             ,0  ,"País Destino","País Destino","País Destino","País Destino", "País Destino","País Destino"       ,         ,                                 ,TODOS_MODULOS ,            ,            ,            , TAM+ORDEM+USO ,            ,            ,            ,    "S"     ,            ,            ,            ,            ,                          ,            ,            ,            ,            ,            ,            ,     "6"    ,         })  
   o:TableData("SX3",   { "EXL"        ,      ,   "EXL_DESCM"  , "C"          , 63             ,0  ,"Desc. Mercadoria" ,"Desc. Mercadoria" ,"Desc. Mercadoria" ,"Desc. Mercadoria" , "Desc. Mercadoria" ,"Desc. Mercadoria",         ,           ,TODOS_MODULOS ,            ,            ,            , TAM+ORDEM+USO ,            ,            ,            ,    "S"     ,            ,            ,            ,            ,                          ,            ,            ,            ,            ,            ,            ,     "6"    ,         })  
   o:TableData("SX3",   { "EXL"        ,      ,   "EXL_BANCO"  , "C"          , 15             ,0  ,"Banco" ,"Banco" ,"Banco" ,"Banco" , "Banco" ,"Banco",         ,                                                                             ,TODOS_MODULOS ,            ,            ,            , TAM+ORDEM+USO ,            ,            ,            ,    "S"     ,            ,            ,            ,            , '1=Itaú BBA;2=Citibank'  ,            ,            ,            ,            ,            ,            ,     "6"    ,         }) 
  
   ///////////////////////////
   //// Inclusão de Help  ////
   ///////////////////////////
   
   
   o:TableStruct("HELP",{"NOME"  ,"PROBLEMA"})
   o:TableData("HELP",{"EXL_NCOMP"    ,"Nome da Companhia de Transporte"})
   o:TableData("HELP",{"EXL_NNAVIO"   ,"Nome do Navio"                  })
   o:TableData("HELP",{"EXL_PDEST"    ,"País de Destino"                })
   o:TableData("HELP",{"EXL_DESCM"    ,"Descrição da Mercadoria"        }) 
  
Return 
