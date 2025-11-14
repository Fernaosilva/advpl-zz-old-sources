#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)



/*
Funcao      : UDTPOCOR
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Permitir o controle dos saldos do Ato Concessório nos casos de devolução, sinistro, destruição ou nacionalização
              de insumos importados sobe regime de Drawback.
Autor       : Allan Oliveira Monteiro
Data/Hora   : 09/09/10
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDTPOCOR(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDTPOCOR(o)}} ,  {EDC,{|o|AtuaSX6(o)}}}//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Inclusão da rotina de Tipo de Ocorrência de Insumos no Drawback"
   oUpd:cDescricao := "Este Update implementa a rotina de Tipo de ocorrências (EDCBA400) caracterizada no menu como “Itens Comprados” que efetua o estorno dos saldos no Ato Concessório (EDCAC400) permitindo o controle dos saldos do mesmo nos casos de devolução, sinistro, destruição ou nacionalização de insumos importados sobe regime de Drawback."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf



Return .T.


*-------------------------*
Static Function AtuaSX6(o)
*-------------------------*
Local cVar := "MV_EDC0008", cTexto := "" 
Local nConteud := "60"


Begin Sequence

   SX6->(DbSetOrder(1))
   If !SX6->(DbSeek(xFilial("SX6")+ AvKey(cVar,"X6_VAR")))
      If SX6->(RecLock("SX6",.T.))
         SX6->X6_FIL     := Space(2)
         SX6->X6_VAR     := "MV_EDC0008"
         SX6->X6_TIPO    := "N"
         SX6->X6_DESCRIC := "Quantidade de dias para baixa de insumos "
         SX6->X6_DESC1   := "do vencimento no Ato Concessório"
         SX6->X6_CONTEUD := nConteud
         SX6->X6_CONTSPA := nConteud
         SX6->X6_CONTENG := nConteud
         SX6->X6_PROPRI  := "S"
         SX6->X6_PYME    := "S"

         cTexto:= "O Parametro "+ cVar+ " foi incluido com sucesso." 
      SX6->(MSUNLOCK())
      EndIf
   EndIf
   
End Sequence 

   
Return cTexto                 

*-------------------------*
Static Function UDTPOCOR(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   /*** Atualização do Menu ***/
   AtuMenuEDC()

   //////////////////////
   //Criação de Indices//
   //////////////////////
   o:TableStruct("SIX",{ "INDICE"   ,"ORDEM"  ,"CHAVE"                                          ,"DESCRICAO"                                                           ,"PROPRI"    ,"F3"         ,"NICKNAME" ,"SHOWPESQ"},1)     
   o:TableData("SIX"  ,{"EDH"       ,"1"      ,"EDH_FILIAL+EDH_TPOCOR+EDH_CODOCO"               ,"Tipo Ocorrência + Cód. Ocorrência"                                   ,"U"         ,"XXX+EDH"    ,""         ,"S"        })
   o:TableData("SIX"  ,{"EDH"       ,"2"      ,"EDH_FILIAL+EDH_AC+EDH_SEQSIS+DTOS(EDH_DTOCOR)"  ,"Ato Concessório + Seqüência de Saldo de Importação + Data Ocorrência","U"         ,"EDJ+E26+XXX",""         ,"S"        })
   

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   //             "X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                           ,"X2_NOMESPA"                        ,"X2_NOMEENG"                        ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                         ,"X2_PYME" ,"X2_MODULO"
   
   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH"   ,"X2_ARQUIVO"                ,"X2_NOME"                           ,"X2_NOMESPA"                        ,"X2_NOMEENG"                        ,"X2_ROTINA" ,"X2_MODO" ,"X2_MODOUN" ,"X2_MODOEMP" , "X2_DELET" ,"X2_TTS" ,"X2_UNICO"                         ,"X2_PYME" ,"X2_MODULO" })
   o:TableData("SX2"  ,{"EDH"     ,"\DATA\"    ,"EDH"+SM0->M0_CODIGO+"0"    ,"Baixas insumos a comprovar"        ,"Baixas insumos a comprovar"        ,"Baixas insumos a comprovar"        ,""          ,"C"       ,"E"         ,"E"          ,0           ,""       ,"EDH_FILIAL+EDH_TPOCOR+EDH_CODOCO" ,"S"       , 50         })
   
   
   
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
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"       ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                            ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE"              ,"X3_VALID"                                 ,"X3_USADO"   ,"X3_RELACAO"                                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"           ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN"            ,"X3_INIBRW"                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"       ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                            ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE"              ,"X3_VALID"                                 ,"X3_USADO"   ,"X3_RELACAO"                                                ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"           ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"             ,"X3_INIBRW"                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"},2)
   o:TableData("SX3"  ,{"EDH"        ,'01'       ,'EDH_FILIAL'     ,'C'       ,02           ,0            ,'Filial'       ,               ,                      ,'Filial do Sistema'                     ,               ,                ,                          ,                                           ,NAO_USADO    ,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,            ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })    
   o:TableData("SX3"  ,{"EDH"        ,'02'       ,'EDH_COD_I'      ,'C'       ,15           ,0            ,'Cód. Item'    ,               ,                      ,'Código do Item'                        ,               ,                ,                          ,'ExistCpo("SB1",M->EDH_COD_I)'             ,TODOS_MODULOS,                                                            ,'SB1'   ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,'S'          ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'03'       ,'EDH_DESC_I'     ,'C'       ,30           ,0            ,'Descr. Item'  ,               ,                      ,'Descrição resumida do Item'            ,               ,                ,                          ,                                           ,TODOS_MODULOS,'Posicione("SB1",1,xFilial("SB1")+M->EDH_COD_I,"B1_DESC")'  ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'V'         ,             ,            ,                                                      ,               ,              ,             ,".F."                 ,'Posicione("SB1",1,xFilial("SB1")+EDH->EDH_COD_I,"B1_DESC")'   ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'04'       ,'EDH_NCM'        ,'C'       ,10           ,0            ,'NCM'          ,               ,                      ,'NCM do Item'                           ,               ,                ,                          ,'ExistCpo("SYD",M->EDH_NCM)'               ,TODOS_MODULOS,                                                            ,'SYD'   ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,'S'          ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'05'       ,'EDH_DESNCM'     ,'C'       ,40           ,0            ,'Descr. NCM'   ,               ,                      ,'Descrição da NCM'                      ,               ,                ,                          ,                                           ,TODOS_MODULOS,'Posicione("SYD",1,xFilial("SYD")+M->EDH_NCM,"YD_DESC_P")'  ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'V'         ,             ,            ,                                                      ,               ,              ,             ,".F."                 ,'Posicione("SYD",1,xFilial("SYD")+EDH->EDH_NCM,"YD_DESC_P")'   ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'06'       ,'EDH_UMNCM'      ,'C'       ,02           ,0            ,'Unid. Medida' ,               ,                      ,'Unidade de Medida da NCM do Item'      ,               ,                ,                          ,'ExistCpo("SAH",M->EDH_UMNCM)'             ,TODOS_MODULOS,'Posicione("SYD",1,xFilial("SYD")+M->EDH_NCM,"YD_UNID")'    ,'SAH'   ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,'S'          ,            ,"N"         ,'A'         ,'V'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,'Posicione("SYD",1,xFilial("SYD")+EDH->EDH_NCM,"YD_UNID")'     ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'07'       ,'EDH_DESCUM'     ,'C'       ,40           ,0            ,'Descr. Unid.' ,               ,                      ,'Descrição da Unidade de Medida da NCM' ,               ,                ,                          ,                                           ,TODOS_MODULOS,'Posicione("SAH",1,xFilial("SAH")+M->EDH_UMNCM,"AH_DESCPO")',        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'V'         ,             ,            ,                                                      ,               ,              ,             ,".F."                 ,'Posicione("SAH",1,xFilial("SAH")+M->EDH_UMNCM,"AH_DESCPO")'   ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'08'       ,'EDH_HAWB'       ,'C'       ,17           ,0            ,'Processo'     ,               ,                      ,'Processo de Importação'                ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,'S'          ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })     
   o:TableData("SX3"  ,{"EDH"        ,'09'       ,'EDH_INVOIC'     ,'C'       ,15           ,0            ,'Invoice'      ,               ,                      ,'Invoice de Importação do Item'         ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })    
   o:TableData("SX3"  ,{"EDH"        ,'10'       ,'EDH_DI_NUM'     ,'C'       ,10           ,0            ,'Nro. DI'      ,               ,                      ,'Numero da DI'                          ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'11'       ,'EDH_DT_DI'      ,'D'       ,08           ,0            ,'Data DI'      ,               ,                      ,'Data da DI'                            ,               ,                ,                          ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'12'       ,'EDH_PGI_NU'     ,'C'       ,10           ,0            ,'No. PLI'      ,               ,                      ,'Numero da PLI'                         ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,'SWP'   ,1          ,NOME+ORDEM+USO        ,           ,'S'          ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'13'       ,'EDH_SEQPLI'     ,'C'       ,03           ,0            ,'Seq. PLI'     ,               ,                      ,'Seq. PLI'                              ,               ,                ,                          ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,".F."                 ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'14'       ,'EDH_LI'         ,'C'       ,10           ,0            ,'Numero LI'    ,               ,                      ,'Nro. LI'                               ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'15'       ,'EDH_FORN'       ,'C'       ,06           ,0            ,'Fornecedor'   ,               ,                      ,'Fornecedor do Item'                    ,               ,                ,                          ,'ExistCpo("SA2",M->EDH_FORN)'              ,TODOS_MODULOS,                                                            ,'SA2'   ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'16'       ,'EDH_LOJA'       ,'C'       ,02           ,0            ,'Loja'         ,               ,                      ,'Loja do Fornecedor do Item'            ,               ,                ,                          ,'ExistCpo("SA2",M->EDH_FORN+M->EDH_LOJA)'  ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'17'       ,'EDH_PO_NUM'     ,'C'       ,15           ,0            ,'Pedido'       ,               ,                      ,'Numero do Pedido do Item'              ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'18'       ,'EDH_POSICA'     ,'C'       ,04           ,0            ,'Posicao'      ,               ,                      ,'Posição do item no Pedido'             ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'19'       ,'EDH_UMPROC'     ,'C'       ,02           ,0            ,'U.M Processo' ,               ,                      ,'Unidade de Med. do Processo'           ,               ,                ,                          ,'ExistCpo("SAH",M->EDH_UMPROC)'            ,TODOS_MODULOS,                                                            ,'SAH'   ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })    
   o:TableData("SX3"  ,{"EDH"        ,'20'       ,'EDH_MOEDA'      ,'C'       ,03           ,0            ,'Moe Processo' ,               ,                      ,'Moeda do Processo'                     ,               ,                ,                          ,'ExistCpo("SYF",M->EDH_MOEDA)'             ,TODOS_MODULOS,                                                            ,'SYF'   ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })       
   o:TableData("SX3"  ,{"EDH"        ,'21'       ,'EDH_PESO'       ,'N'       ,11           ,6            ,'Peso Unit.'   ,               ,                      ,'Peso Unitario do Item'                 ,               ,                ,'@E 9,999.999999'         ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })            
   o:TableData("SX3"  ,{"EDH"        ,'22'       ,'EDH_QTDIMP'     ,'N'       ,15           ,5            ,'Qtd. Compra'  ,               ,                      ,'Quantidade total do item'              ,               ,                ,'@E 999,999,999.99999'    ,'Positivo() .AND. BA400Valid()'            ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'23'       ,'EDH_VALIMP'     ,'N'       ,12           ,2            ,'Valor Compra' ,               ,                      ,'Valor total do item'                   ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo() .AND. BA400Valid()'            ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"1"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'24'       ,'EDH_AC'         ,'C'       ,13           ,0            ,'Ato Concess.' ,               ,                      ,'Numero do Ato Concessório'             ,               ,                ,                          ,'ExistCpo("ED0",M->EDH_AC,2)'              ,TODOS_MODULOS,                                                            ,'EDJ'   ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc = 3"            ,                                                               ,            ,"2"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'25'       ,'EDH_SEQSIS'     ,'C'       ,03           ,0            ,'Seq. Saldo'   ,               ,                      ,'Sequencia de Saldo do Ato Concessório' ,               ,                ,                          ,'ExistCpo("ED4",M->EDH_AC+M->EDH_SEQSIS,2)',TODOS_MODULOS,                                                            ,'E26'   ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc = 3"            ,                                                               ,            ,"2"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'26'       ,'EDH_TPOCOR'     ,'C'       ,01           ,0            ,'Tipo Ocorre.' ,               ,                      ,'Tipo de Ocorrência'                    ,               ,                ,                          ,'Pertence("1234")'                         ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'V'         ,'R'         ,"Ç"          ,            ,"1=Devolução;2=Destruição;3=Sinistro;4=Nacionalização",               ,              ,             ,                      ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'27'       ,'EDH_CODOCO'     ,'C'       ,15           ,0            ,'Cód. Ocorre.' ,               ,                      ,'Código da Ocorrência'                  ,               ,                ,                          ,'!Vazio() .And. BA400Valid()'              ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,"nOpc = 3"            ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'28'       ,'EDH_DTOCOR'     ,'D'       ,08           ,0            ,'Data Ocorre.' ,               ,                      ,'Data da Ocorrência'                    ,               ,                ,                          ,'BA400Valid()'                             ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'29'       ,'EDH_RESOCO'     ,'C'       ,60           ,0            ,'Resumo'       ,               ,                      ,'Descrição resumido da ocorrência'      ,               ,                ,                          ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'30'       ,'EDH_DESCRI'     ,'M'       ,60           ,0            ,'Descrição'    ,               ,                      ,'Descrição'                             ,               ,                ,                          ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'31'       ,'EDH_QTDOCO'     ,'N'       ,15           ,5            ,'Qtd. Ocorre.' ,               ,                      ,'Quantidade envolvida na ocorrência'    ,               ,                ,'@E 999,999,999,999.99999','Positivo() .AND. BA400Valid()'            ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'32'       ,'EDH_VALOCO'     ,'N'       ,12           ,2            ,'Valor Ocor.'  ,               ,                      ,'Valor envolvido na ocorrência'         ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo() .AND. BA400Valid()'            ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"S"         ,'A'         ,'R'         ,"Ç"          ,            ,                                                      ,               ,              ,             ,".F."                 ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'33'       ,'EDH_VALDOL'     ,'N'       ,12           ,2            ,'Vl. FOB US$'  ,               ,                      ,'Valor da Ocorrência em Dolar'          ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,".F."                 ,                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })             
   o:TableData("SX3"  ,{"EDH"        ,'34'       ,'EDH_RE'         ,'C'       ,12           ,0            ,'RE Devolução' ,               ,                      ,'Numero do RE de Devolução'             ,               ,                ,'@R 99/9999999-999'       ,                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '1'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'35'       ,'EDH_II'         ,'N'       ,15           ,2            ,'II Devido'    ,               ,                      ,'Impostos de Importação Devido'         ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'36'       ,'EDH_IPI'        ,'N'       ,15           ,2            ,'IPI Devido'   ,               ,                      ,'IPI Devido'                            ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'37'       ,'EDH_PIS'        ,'N'       ,15           ,2            ,'PIS Devido'   ,               ,                      ,'PIS Devido'                            ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'38'       ,'EDH_COFINS'     ,'N'       ,15           ,2            ,'COFINS Dev.'  ,               ,                      ,'COFINS Devido'                         ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO+OBRIGAT,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'39'       ,'EDH_AFRMM'      ,'N'       ,15           ,2            ,'AFRMM Dev.'   ,               ,                      ,'AFRMM Devido'                          ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'40'       ,'EDH_ICMS'       ,'N'       ,15           ,2            ,'ICMS Devido'  ,               ,                      ,'ICMS Devido'                           ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,"M->EDH_TPOCOR == '4'",                                                               ,            ,"3"         ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDH"        ,'41'       ,'EDH_UMITEM'     ,'C'       ,02           ,0            ,'U.M. Item'    ,               ,                      ,'Unidade de Medida do item'             ,               ,                ,"@!"	                      ,                                           ,NAO_USADO    ,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })     
   o:TableData("SX3"  ,{"EDH"        ,'42'       ,'EDH_QTDEST'     ,'N'       ,15           ,5            ,'Qtd. Estoque' ,               ,                      ,'Qntde de Estoq envolvida na ocorrência',               ,                ,'@E 999,999,999,999.99999','Positivo() .AND. BA400Valid()'            ,NAO_USADO    ,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })     
   o:TableData("SX3"  ,{"EDH"        ,'43'       ,'EDH_QTDNCM'     ,'N'       ,15           ,5            ,'Qtd. NCM'     ,               ,                      ,'Qntde de NCM envolvida na ocorrência'  ,               ,                ,'@E 999,999,999,999.99999','Positivo() .AND. BA400Valid()'            ,NAO_USADO    ,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })     
   o:TableData("SX3"  ,{"EDH"        ,'44'       ,'EDH_VLPROC'     ,'N'       ,12           ,2            ,'Vl Proc US$'  ,               ,                      ,'Valor Total do processo em Dolar'      ,               ,                ,'@E 999,999,999,999.99'   ,'Positivo()'                               ,NAO_USADO    ,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"N"         ,'A'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })             
    
   o:TableData("SX3"  ,{"ED4"        ,'27'       ,'ED4_SQTDEX'     ,'N'       ,15           ,5            ,'Sld.Exportar' ,               ,                      ,'Saldo Qtd. NCM á Exportar'             ,               ,                ,'@E 999,999,999,999.99999',                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'V'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"ED4"        ,'28'       ,'ED4_SNCMEX'     ,'N'       ,15           ,5            ,'Sld. NCM Exp' ,               ,                      ,'Saldo Qtd. NCM á Exportar'             ,               ,                ,'@E 999,999,999,999.99999',                                           ,TODOS_MODULOS,                                                            ,        ,1          ,NOME+ORDEM+USO        ,           ,             ,            ,"S"         ,'V'         ,'R'         ,             ,            ,                                                      ,               ,              ,             ,                      ,                                                               ,            ,            ,           ,            ,           ,           ,            ,           })


   ///////////////////////
   //Criação dos Folders//
   ///////////////////////
   o:TableStruct("SXA",{"XA_ALIAS" ,"XA_ORDEM","XA_DESCRIC"           ,"XA_DESCSPA"           ,"XA_DESCENG"           ,"XA_PROPRI"}) 
   o:TableData("SXA"  ,{"EDH"      ,"1"       ,"Insumo"               ,"Insumo"               ,"Insumo"               ,"S"        })   
   o:TableData("SXA"  ,{"EDH"      ,"2"       ,"Ato Concessório"      ,"Ato Concessório"      ,"Ato Concessório"      ,"S"        })  
   o:TableData("SXA"  ,{"EDH"      ,"3"       ,"Ocorrência"           ,"Ocorrência"           ,"Ocorrência"           ,"S"        })  
   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"                          ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
     //Aadd(o:aSX6,{ "  "       ,"MV_EDC0008" ,"N"       ,"Quantidade de dias para baixa de insumos "     ,             ,             ,"do vencimento no Ato Concessório"  ,""           ,""           ,""          ,""           ,""          ,60            ,60           ,60           ,"S"         ,"S"      })
   
   
   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   //            "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"        ,"X7_CDOMIN"    ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                              , "X7_CONDIC"                                      ,"X7_PROPRI
   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"        ,"X7_CDOMIN"    ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS" ,"X7_ORDEM" ,"X7_CHAVE"                               ,"X7_CONDIC"                                      ,"X7_PROPRI"}) 
   o:TableData("SX7"  ,{"EDH_COD_I"  ,"001"        ,"SB1->B1_POSIPI"  ,"EDH_NCM"      ,"P"      , "S"      , "SB1"     , "1"       , "xfilial('SB1')+M->EDH_COD_I"           , " !Empty(M->EDH_COD_I)"                         ,  "S"      })
   o:TableData("SX7"  ,{"EDH_COD_I"  ,"002"        ,"SB1->B1_DESC"    ,"EDH_DESC_I"   ,"P"      , "S"      , "SB1"     , "1"       , "xfilial('SB1')+M->EDH_COD_I"           , " !Empty(M->EDH_COD_I)"                          ,  "S"     })
   o:TableData("SX7"  ,{"EDH_NCM"    ,"001"        ,"SYD->YD_UNID"    ,"EDH_UMNCM"    ,"P"      , "S"      , "SYD"     , "1"       , "xfilial('SYD')+M->EDH_NCM"             , " !Empty(M->EDH_NCM)"                            ,  "S"     })
   o:TableData("SX7"  ,{"EDH_NCM"    ,"002"        ,"SYD->YD_UNID"    ,"EDH_NCMUN"    ,"P"      , "S"      , "SYD"     , "1"       , "xfilial('SYD')+M->EDH_NCM"             , " !Empty(M->EDH_NCM)"                            ,  "S"     })
   o:TableData("SX7"  ,{"EDH_NCM"    ,"003"        ,"SYD->YD_DESC_P"  ,"EDH_DESNCM"   ,"P"      , "S"      , "SYD"     , "1"       , "xfilial('SYD')+M->EDH_NCM"             , " !Empty(M->EDH_NCM)"                            ,  "S"     })
   o:TableData("SX7"  ,{"EDH_UMNCM"  ,"001"        ,"SAH->AH_DESCPO"  ,"EDH_DESCUM"   ,"P"      , "S"      , "SAH"     , "1"       , "xfilial('SAH')+M->EDH_UMNCM"           , " !Empty(M->EDH_UMNCM)"                          ,  "S"     })
   o:TableData("SX7"  ,{"EDH_PGI_NU" ,"001"        ,"SWP->WP_NR_ALI"  ,"EDH_LI"       ,"P"      , "S"      , "SWP"     , "1"       , "xfilial('SWP')+M->EDH_LI+M->EDH_SEQPLI", "CondOcor()"                                     ,  "S"     })
   o:TableData("SX7"  ,{"EDH_HAWB"   ,"001"        ,"SW6->W6_DI_NUM"  ,"EDH_DI_NUM"   ,"P"      , "S"      , "SW6"     , "1"       , "xfilial('SW6')+M->EDH_HAWB"            , " !Empty(M->EDH_HAWB)"                           ,  "S"     })
   o:TableData("SX7"  ,{"EDH_HAWB"   ,"002"        ,"SW6->W6_DTREG_D" ,"EDH_DT_DI"    ,"P"      , "S"      , "SW6"     , "1"       , "xfilial('SW6')+M->EDH_HAWB"            , " !Empty(M->EDH_HAWB)"                           ,  "S"     })
    
   
   
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
   //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"          ,"X5_DESCENG"          ,"XB_CONTEM"
   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         })
   o:TableData("SXB"  ,{ "EDH"     , "1"      ,"01"     ,"DB"        ,"Baixas insumos"    ,"Itens do embarque"   ,"Itens do embarque"   ,"EDH"                               })
   o:TableData("SXB"  ,{ "EDH"     , "2"      ,"01"     ,"01"        ,"Código"            ,"Prep.embarq. + Seq.e","Prep.embarq. + Seq.e",""                                  })
   o:TableData("SXB"  ,{ "EDH"     , "4"      ,"01"     ,"01"        ,"Código"            ,"Codigo Item"         ,"Codigo Item"         ,"EDH_CODOCO"                        })
   o:TableData("SXB"  ,{ "EDH"     , "4"      ,"01"     ,"02"        ,"Data"              ,"Seq.Embarq."         ,"Seq.Embarq."         ,"EDH_DTOCOR"                        })
   o:TableData("SXB"  ,{ "EDH"     , "4"      ,"01"     ,"03"        ,"Descrição"         ,""                    ,""                    ,"EDH_RESOCO"                        })
   o:TableData("SXB"  ,{ "EDH"     , "4"      ,"01"     ,"04"        ,"Ato Concessório"   ,""                    ,""                    ,"EDH_AC"                            })
   o:TableData("SXB"  ,{ "EDH"     , "4"      ,"01"     ,"05"        ,"Sequencia Saldo"   ,""                    ,""                    ,"EDH_SEQSIS"                        })
   o:TableData("SXB"  ,{ "EDH"     , "5"      ,"01"     ,""          ,""                  ,""                    ,""                    ,"EDH_CODOCO"                        })
  

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb,{"EDH_FILIAL",{"Filial do Sistema"}}) 
      Aadd(o:aHelpSol ,{"EDH_FILIAL",{"Filial do Sistema"}}) 
      
      Aadd(o:aHelpProb,{"EDH_COD_I",{"Código do Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_COD_I",{"Código do Insumo comprado ", "com suspensão de impostos"}})
      
      Aadd(o:aHelpProb,{"EDH_DESC_I",{"Descrição do Insumo"}}) 
      Aadd(o:aHelpSol ,{"EDH_DESC_I",{"Descrição do Insumo"}})
      
      Aadd(o:aHelpProb,{"EDH_NCM",{"NCM do Insumo"}}) 
      Aadd(o:aHelpSol ,{"EDH_NCM",{"NCM do Insumo"}}) 
      
      Aadd(o:aHelpProb,{"EDH_DESNCM",{"Descrição da NCM"}}) 
      Aadd(o:aHelpSol ,{"EDH_DESNCM",{"Descrição da NCM"}})
      
      Aadd(o:aHelpProb,{"EDH_UMNCM",{"Unidade de Medida da NCM" }}) 
      Aadd(o:aHelpSol ,{"EDH_UMNCM",{"Unidade de medida da NCM ","do item que está envolvido"," na ocorrência."}})
      
      Aadd(o:aHelpProb,{"EDH_DESCUM",{"Descrição da Unidade de"," medida da NCM"}}) 
      Aadd(o:aHelpSol ,{"EDH_DESCUM",{"Descrição da Unidade de"," medida da NCM"}})
      
      Aadd(o:aHelpProb,{"EDH_HAWB",{"Numero do Processo", " de Importação"}}) 
      Aadd(o:aHelpSol ,{"EDH_HAWB",{"Numero do Processo", " de Importação"}})
      
      Aadd(o:aHelpProb,{"EDH_INVOIC",{"Invoice de Importação", " do Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_INVOIC",{"Invoice do Processo de", " Importação do Item"}})
      
      Aadd(o:aHelpProb,{"EDH_DI_NUM",{"Numero da DI"}}) 
      Aadd(o:aHelpSol ,{"EDH_DI_NUM",{"Numero da Declaração ", "de Importação"}})
      
      Aadd(o:aHelpProb,{"EDH_DT_DI",{"Data de registro da DI"}}) 
      Aadd(o:aHelpSol ,{"EDH_DT_DI",{"Data de registro da DI"}})
      
      Aadd(o:aHelpProb,{"EDH_PGI_NU",{"Numero da PLI"}}) 
      Aadd(o:aHelpSol ,{"EDH_PGI_NU",{"Numero da PLI"}})
      
      Aadd(o:aHelpProb,{"EDH_SEQPLI",{"Sequencia da PLI"}}) 
      Aadd(o:aHelpSol ,{"EDH_SEQPLI",{"Sequencia da PLI"}})
      
      Aadd(o:aHelpProb,{"EDH_LI",{"Numero da LI"}}) 
      Aadd(o:aHelpSol ,{"EDH_LI",{"Numero da LI"}})                                                  
      
      Aadd(o:aHelpProb,{"EDH_FORN",{"Fornecedor do Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_FORN",{"Fornecedor do Item"}})
      
      Aadd(o:aHelpProb,{"EDH_LOJA",{"Loja do Fornecedor do", " Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_LOJA",{"Loja do Fornecedor do", " Item"}}) 
      
      Aadd(o:aHelpProb,{"EDH_PO_NUM",{"Numero do Pedido", " do Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_PO_NUM",{"Numero do Pedido", " do Item"}})
      
      Aadd(o:aHelpProb,{"EDH_POSICA",{"Posição do item no", " Pedido"}}) 
      Aadd(o:aHelpSol ,{"EDH_POSICA",{"Posição do item no", " Pedido"}})
      
      Aadd(o:aHelpProb,{"EDH_UMPROC",{"Unidade de medida do item "}}) 
      Aadd(o:aHelpSol ,{"EDH_UMPROC",{"Unidade de medida do item ","no processo  em que está", " envolvida na ocorrência."}})  
      
      Aadd(o:aHelpProb,{"EDH_MOEDA",{"Moeda do processo "}}) 
      Aadd(o:aHelpSol ,{"EDH_MOEDA",{"Moeda do processo "}})
      
      Aadd(o:aHelpProb,{"EDH_PESO",{"Peso Unitario do Item"}}) 
      Aadd(o:aHelpSol ,{"EDH_PESO",{"Peso Unitario do Item"}})
      
      Aadd(o:aHelpProb,{"EDH_QTDIMP",{"Quantidade total do item"}}) 
      Aadd(o:aHelpSol ,{"EDH_QTDIMP",{"Quantidade total do "," insumo comprado com ","suspensão de impostos ", "na unidade de medida do processo"}}) 
      
      Aadd(o:aHelpProb,{"EDH_VALIMP",{"Valor total do item"}}) 
      Aadd(o:aHelpSol ,{"EDH_VALIMP",{"Valor total do insumo ","comprado com suspensão"," de impostos ", "na moeda do processo"}}) 
      
      Aadd(o:aHelpProb,{"EDH_AC",{"Numero do Ato Concessório"}}) 
      Aadd(o:aHelpSol ,{"EDH_AC",{"Numero do Ato Concessório"," de Drawback"}}) 
      
      Aadd(o:aHelpProb,{"EDH_SEQSIS",{"Sequencia de Saldo"," do Ato Concessório"}}) 
      Aadd(o:aHelpSol ,{"EDH_SEQSIS",{"Sequencia de Saldo do ","item no Ato Concessório"}}) 
      
      
      Aadd(o:aHelpProb,{"EDH_TPOCOR",{"Tipo de ocorrência"}}) 
      Aadd(o:aHelpSol ,{"EDH_TPOCOR",{"Tipo de ocorrência para"," baixa de saldo de insumo"," a comprovar (adquirido"," com suspensão de impostos",")."  }})  
      
      Aadd(o:aHelpProb,{"EDH_CODOCO",{"Código da Ocorrência"}}) 
      Aadd(o:aHelpSol ,{"EDH_CODOCO",{"Código único para ","identificação da ocorrência."}})
      
      Aadd(o:aHelpProb,{"EDH_DTOCOR",{"Data da Ocorrência"}}) 
      Aadd(o:aHelpSol ,{"EDH_DTOCOR",{"Data da destruição, ","devolução, nacionalização"," ou do sinistro."}})
      
      Aadd(o:aHelpProb,{"EDH_RESOCO",{"Descrição resumido da"," ocorrência" }}) 
      Aadd(o:aHelpSol ,{"EDH_RESOCO",{"Campo para descrição ","resumida da ocorrência."}})
      
      Aadd(o:aHelpProb,{"EDH_DESCRI",{"Descrição" }}) 
      Aadd(o:aHelpSol ,{"EDH_DESCRI",{"Descrição completa da"," ocorrência de baixa de"," saldo de insumo a"," comprovar (adquirido com"," suspensão de impostos)."}}) 
      

      Aadd(o:aHelpProb,{"EDH_QTDOCO",{"Quantidade envolvida ","na ocorrência" }}) 
      Aadd(o:aHelpSol ,{"EDH_QTDOCO",{"Quantidade do item que ","foi destruida, devolvida, ","nacionalizada ou em sinistro."}})
      
      Aadd(o:aHelpProb,{"EDH_VALOCO",{"Valor envolvido na ","ocorrência" }}) 
      Aadd(o:aHelpSol ,{"EDH_VALOCO",{"Valor da quantidade do ","item que foi destruida, ","devolvida, nacionalizada ","ou em sinistro."}})
      
      Aadd(o:aHelpProb,{"EDH_VALDOL",{"Valor da Ocorrência em US$"}}) 
      Aadd(o:aHelpSol ,{"EDH_VALDOL",{"Valor da Ocorrência em US$"}}) 
      
      Aadd(o:aHelpProb,{"EDH_RE",{"Numero do RE de"," Devolução"}}) 
      Aadd(o:aHelpSol ,{"EDH_RE",{"Numero do RE de Devolução"," do Item para o Exterior"}}) 
      
      Aadd(o:aHelpProb,{"EDH_II",{"Impostos de Importação"," Devido"}}) 
      Aadd(o:aHelpSol ,{"EDH_II",{"Impostos de Importação"," devido(sem multa+juros)"}})   
      
      Aadd(o:aHelpProb,{"EDH_IPI",{"IPI devido(sem multa+juros)"}}) 
      Aadd(o:aHelpSol ,{"EDH_IPI",{"IPI devido(sem multa+juros)"}})
      
      Aadd(o:aHelpProb,{"EDH_PIS",{"PIS devido (sem multa+juros)"}}) 
      Aadd(o:aHelpSol ,{"EDH_PIS",{"PIS devido (sem multa+juros)"}})   
      
      Aadd(o:aHelpProb,{"EDH_COFINS",{"COFINS devido","(sem multa+juros)"}}) 
      Aadd(o:aHelpSol ,{"EDH_COFINS",{"COFINS devido","(sem multa+juros)"}})  
      
      Aadd(o:aHelpProb,{"EDH_AFRMM",{"AFRMM devido","(sem multa+juros)"}}) 
      Aadd(o:aHelpSol ,{"EDH_AFRMM",{"AFRMM devido","(sem multa+juros)"}}) 
      
      Aadd(o:aHelpProb,{"EDH_ICMS",{"ICMS devido","(sem multa+juros)"}}) 
      Aadd(o:aHelpSol ,{"EDH_ICMS",{"ICMS devido","(sem multa+juros)"}}) 
      
      Aadd(o:aHelpProb,{"EDH_UMITEM" ,{"Unidade de Medida do item"}})
      Aadd(o:aHelpSol,{"EDH_UMITEM" ,{"Unidade de Medida do item"}})
      //Aadd(o:aHelpProb,{"EDH_UMITEM",{"Unidade de medida de estoque "}}) 
      //Aadd(o:aHelpSol ,{"EDH_UMITEM",{"Unidade de medida de estoque ", "do item em que está envolvido ","na ocorrência."}}) 
      
      Aadd(o:aHelpProb,{"EDH_QTDEST",{"Quantidade do item de Estoque"}}) 
      Aadd(o:aHelpSol ,{"EDH_QTDEST",{"Quantidade do item que foi ", "destruida, devolvida, ","nacionalizada ou em sinistro na"," unidade de medida do item."}}) 
      
      Aadd(o:aHelpProb,{"EDH_QTDNCM",{"Quantidade do item NCM"}}) 
      Aadd(o:aHelpSol ,{"EDH_QTDNCM",{"Quantidade do item que foi ", "destruida, devolvida, ","nacionalizada ou em sinistro na"," unidade de medida da NCM."}})
      
      
      Aadd(o:aHelpProb,{"EDH_VLPROC",{"Valor do Processo em US$"}}) 
      Aadd(o:aHelpSol ,{"EDH_VLPROC",{"Valor do Processo em US$"}})
      
      Aadd(o:aHelpProb,{"ED4_SQTDEX ",{"Saldo Qtd. NCM á Exportar"}}) 
      Aadd(o:aHelpSol ,{"ED4_SQTDEX ",{"Saldo de quantidade do"," insumo já adquirido"," com suspensão de"," impostos para exportação ", "na unidade de medida de Estoque." }})
      
      Aadd(o:aHelpProb,{"ED4_SNCMEX",{"Saldo Qtd. NCM á Exportar"}}) 
      Aadd(o:aHelpSol ,{"ED4_SNCMEX",{"Saldo de quantidade do"," insumo já adquirido"," com suspensão de"," impostos para exportação ", "na unidade de medida da NCM." }})
      
       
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
Local aNewMenu      := ""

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

   aNewMenu := {}
   /******    Menu Principal    ******/
   AAdd(aNewMenu,TA1+'<Menu Status="Enable">')
   AAdd(aNewMenu,TA2+'<Title lang="pt">Itens Comprados</Title>')
   AAdd(aNewMenu,TA2+'<Title lang="es">Itens Comprados</Title>') 
   AAdd(aNewMenu,TA2+'<Title lang="en">Itens Comprados</Title>')
   
   /******    Submenu Devolução    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Devolução</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCBA401</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   //AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>50</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   /******    Submenu Sinistro    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Sinistro</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCBA402</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   //AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>50</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   /******    Submenu Nacionalização    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Nacionalização</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCBA403</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   //AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>50</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
      /******    Submenu Destruição    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Destruição</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCBA404</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   //AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>50</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EDCBA404</Function>","<Function>EECAE100</Function>",aNewMenu,@cRet,"Itens Comprados")
   
  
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

*=====================================================================*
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

Return 
