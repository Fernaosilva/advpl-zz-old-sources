/*
Funcao      : UDTFMQJ5
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Allan Oliveira Monteiro  - Update Relatórios Drawback
Data/Hora   : 07/03/2012
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDTFMQJ5(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTFMQJ5(o)}}}//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Relatorios de Saldos e Comprovacao de Insumos"
   oUpd:cDescricao := "Implementada melhoria na leitura dos arquivos gerados pela ferramenta Protheus Report no módulo Drawback (SIGAEDC) para visualização do Relatório de Saldos e do Relatório de Comprovação de Insumos." + CHR(13) + CHR(10) +;
                      "Foi incluído ainda um tratamento para que em caso de gravação de uma das Ocorrências de Drawback (Devolução, Sinistro, Nacionalização e Destruição), essas informações possam ser visualizadas no Relatório de Saldos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf

Return .T.                 

*-------------------------*
Static Function UDTFMQJ5(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   
   
   ///////////////////////////////
   //Criação do Reg. do Pergunte//
   ///////////////////////////////
   
   //**Saldos**  
   o:TableStruct("SX1",{"X1_GRUPO","X1_ORDEM"        ,"X1_PERGUNT"      ,"X1_PERSPA"      ,"X1_PERENG"     ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01"             ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02"              ,"X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03"             ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04"         ,"X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})        
   o:TableData("SX1"  ,{"EDCSA1"  ,"04"              ,"Opcao Desejada ?",                 ,                ,"MV_CH4"    ,"N"       , 1          , 0          , 4          ,"C"     ,""        ,"MV_PAR04","1 - Importacao"       ,""          ,""          ,""        ,""        ,"2 - Compras Nac"       ,""          ,""          ,""        ,""        ,"3 - Exportacao"       ,""          ,""          ,""        ,""        ,"4 - Todos"        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""        ,""     ,""       ,""         ,""       ,""          ,""        }) 


   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                                                                                         , "DESCRICAO"                                                                                                                               ,"PROPRI", "F3", "SHOWPESQ"  })   
   o:TableData("SIX"  ,{"EDD"   ,"2"     ,"EDD_FILIAL+EDD_HAWB+EDD_INVOIC+EDD_PO_NUM+EDD_POSICA+EDD_PGI_NU+EDD_AC+EDD_SEQSII+EDD_PREEMB+EDD_PEDIDO+EDD_SEQUEN+EDD_CODOCO" ,"Proc. Import + Invoice + Ped. Import. + Linha Import + No. PLI + Ato Conc. + Seq. Import. + Proc. Export + Pedido + Sequencia+Cod. Ocorr.","S"     ,""   ,"S"          })    
   o:TableData("SIX"  ,{"EDD"   ,"4"     ,"EDD_FILIAL+EDD_HAWB+EDD_INVOIC+EDD_PO_NUM+EDD_POSICA+EDD_PGI_NU+EDD_AC+EDD_SEQMI+EDD_PREEMB+EDD_PEDIDO+EDD_SEQUEN+EDD_CODOCO" ,"Proc. Import + Invoice + Ped. Import. + Linha Import + No. PLI + Ato Conc. + Seq. Import. + Proc. Export + Pedido + Sequencia+Cod. Ocorr.","S"     , ""  , "S"         })                                                                                
   
   //Tabela EDD - Comprovação de Anterioridade
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"      ,"X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC"              ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"})
   o:TableData("SX3"  ,{"EDD"       ,"26"      ,"EDD_CODOCO" ,"C"      ,15          ,0           ,"Cód. Ocorre."   ,           ,                   , "Código da Ocorrência"   ,            ,            , ""         ,""        ,NAO_USADO ,""          ,""     ,1         ,NOME+ORDEM  ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""        ,""       ,            ,           ,           ,            ,           })
   o:TableData("SX3"  ,{"EDD"       ,"27"      ,"EDD_DESTIN" ,"C"      ,25          ,0           ,"Destino"        ,           ,                   , "Destino Comprovacao"    ,            ,            , ""         ,""        ,NAO_USADO ,""          ,""     ,1         ,NOME+ORDEM  ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""        ,""       ,            ,           ,           ,            ,           })


   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                                                                                                                 ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EDD_CODOCO","Armazena o codigo da Ocorrencia de Drawback (Devolucao, Sinistro, Nacionalizacao, Destruicao) utilizada para comprovacao de anterioridade (Easy Export Control, RE Externo ou Vendas para Exportadores)." ,""       })
   o:TableData("HELP"   ,{"EDD_DESTIN","Armazena o destino da comprovacao de anterioridade. Se foi uma comprovação para Easy Export Control, RE Externo ou Vendas para Exportadores."                                                             ,""       })  
         
   cTexto := AtuaMenu(o)
    
   
Return cTexto

Static Function AtuaMenu(o)

Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local cFuncao    := ""
Local nPos
Local cRet := ""
Local cArq := ""

Begin Sequence
                                                       

   cArq:= "sigaedc.xnu"
      
   hFile := fOpen(cArq,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      Break
   Endif
    
   //Verifica o Tamanho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)
   
   cBuffer  := Space(nSize) // Aloca buffer
   FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
   //Fecha arquivo
   FClose(hFile)
   
   
   //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
   cFuncao    := "EDCSA150"
  
   
   //Verifica se a função que será incluída não existe no menu.
   nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
   cBuffer := StrTran(cBuffer,AllTrim(cFuncao),"EDCSA151")
   
  If nPos > 0
      
      FRename(cArq, "sigaedc_old.xnu")

      hFile2 := FCreate(cArq, 0)
  
      Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
      cRet := "O menu 'Saldos' do módulo SigaEDC foi atualizado com sucesso." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu módulo SigaEDC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence


Return cRet




