/*
Funcao      : UI081679
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos de Nota na tabela de despesas (SWD)
Autor       : Nilson César C. Filho
Data/Hora   : 06/08/2010 - 11:00hrs
Revisao     : 23/12/2010 - Inclusão de gravação no Menu
Obs.        : 
*/

*----------------------*
User Function UI081679(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI081679(o)}},;
                       {EIC,{|o|UATUMENU(o)}}  }
   oUpd:cTitulo    := "Nota fiscal de despesas"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina de Despesas do Desembaraço (EICDI505) para a geração e escrituração de notas fiscais. Desta forma, é possível gerar e estornar notas para cada despesa lançada, podendo também agrupá-las em uma mesma nota, caso possuam o mesmo conteúdo nos campos 'Fornecedor' (WD_FORN), 'Loja' (WD_LOJA) e “Espécie” (WD_ESPECIE) e todas as notas geradas serão escrituradas no módulo de Compras (SIGACOM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI081679(o)
*-------------------------*

    //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"      ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"            ,"X3_DESCSPA"               ,"X3_DESCENG"            ,"X3_PICTURE"    ,"X3_VALID"                                       ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_NIVEL" ,"X3_RESERV"              ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{'SWD'        ,'47'       ,'WD_B1_COD'  ,'C'       ,AVSX3("B1_COD",3) ,0            ,'Codigo'       ,'Codigo'       ,'Product'     ,'Codigo do Produto'     ,'Codigo del Producto'      ,'Product Code'          ,'@!'            ,'ExistCpo("SB1")'                                ,TODOS_MODULOS  ,''          ,'PRT'  ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,'030'       ,''          ,'S'        ,''          ,''         ,'S'        ,'N'        ,'N'       ,         })
   Aadd(o:aSX3,{'SWD'        ,'48'       ,'WD_DOC'     ,'C'       ,AVSX3("F1_DOC",3) ,0            ,'Numero'       ,'Num. de Doc.' ,'Invoice'     ,'Numero do documento'   ,'Numero de documento'      ,'Invoice Number'        ,'@!'            ,''                                               ,TODOS_MODULOS  ,''          ,''     ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''		      ,''   	   ,''  	                       ,''  	    ,''   	     ,''		   ,''		   ,''		    ,'018'	     ,''		  ,'S'		  ,''		   ,''		   ,'N'		   ,'N'		   ,'N'		  ,         })
   Aadd(o:aSX3,{'SWD'        ,'49'       ,'WD_SERIE'   ,'C'       ,3                 ,0            ,'Serie'        ,'Serie'        ,'Series'      ,'Serie do Documento'    ,'Serie del Documento'      ,'Document Series'       ,'@!'            ,''                                               ,TODOS_MODULOS  ,''          ,''     ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''		      ,''   	   ,''   	                       ,''  		,''    	     ,''		   ,''		   ,''		    ,''		     ,''		  ,'S'		  ,''		   ,''		   ,'N'		   ,'N'		   ,'N'		  ,         })
   Aadd(o:aSX3,{'SWD'        ,'50'       ,'WD_ESPECIE' ,'C'       ,5                 ,0            ,'Espec.Docum.' ,'Especie Doc.' ,'Document Ty.','Espécie do Documento'  ,'Especie del Documento'    ,'Type of Document'      ,'@!'            ,'Vazio() .or. ExistCpo("SX5","42"+M->WD_ESPECIE)',TODOS_MODULOS  ,''          ,'42'   ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,''          ,''          ,'S'        ,''          ,''         ,'N'        ,'N'        ,'N'       ,         })
   Aadd(o:aSX3,{'SWD'        ,'51'       ,'WD_EMISSAO' ,'D'       ,8                 ,0            ,'DT Emissao'   ,'Fch Emision'  ,'Issue Date'  ,'Data de Emissao da NF' ,'Fecha de Emisi¾n Factura' ,'Invoice Issue Date'    ,'@D'            ,''                                               ,TODOS_MODULOS  ,'ddatabase' ,''     ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,''          ,''          ,'S'        ,''          ,''         ,'N'        ,'N'        ,'N'       ,         })
   Aadd(o:aSX3,{'SWD'        ,'52'       ,'WD_B1_QTDE' ,'N'       ,9                 ,0            ,'Quantidade'   ,'Quantidade'   ,'Quantidade'  ,'Quantidade'            ,'Quantidade'               ,'Quantidade'            ,'@E 999,999,999',''                                               ,TODOS_MODULOS  ,''          ,''     ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,''          ,''          ,'S'        ,''          ,''         ,'N'        ,'N'        ,'N'       ,         })
   Aadd(o:aSX3,{'SWD'        ,'53'       ,'WD_TIPONFD' ,'C'       ,1                 ,0            ,'Tipo NF Desp' ,'Tipo NF Desp' ,'Tipo NF Desp','Tipo da NF de Despesas','Tipo da NF de Despesas'   ,'Tipo da NF de Despesas','@!'            ,'Pertence("NDIPBC")'                             ,TODOS_MODULOS  ,''          ,''     ,1          ,''                       ,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''		      ,''   	   ,'N=Normal;C=Compl. Preço/Frete',''  		,''    	     ,''		   ,''		   ,''		    ,''		     ,''		  ,'S'		  ,''		   ,''		   ,'N'		   ,'N'		   ,'N'		  ,         })
   Aadd(o:aSX3,{'SYB'        ,'62'       ,'YB_PRODUTO' ,'C'       ,AVSX3("B1_COD",3) ,0            ,'Cod.Produto'  ,'Cod.Produto'  ,'Cod.Produto' ,'Codigo do Produto'     ,'Codigo del Producto'      ,'Product Code'          ,'@!'            ,'ExistCpo("SB1")'                                ,TODOS_MODULOS  ,''          ,'PRT'  ,1          ,NOME+TIPO+TAM+DEC+OBRIGAT,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,'030'       ,''          ,'S'        ,''          ,''         ,'S'        ,'N'        ,'N'       ,         })
   Aadd(o:aSX3,{'SYB'        ,'63'       ,'YB_ESPECIE' ,'C'       ,5                 ,0            ,'Espec.Docum.' ,'Especie Doc.' ,'Document Ty.','Espécie do Documento'  ,'Especie del Documento'    ,'Type of Document'      ,'@!'            ,'Vazio() .or. ExistCpo("SX5","42"+M->YB_ESPECIE)',TODOS_MODULOS  ,''          ,'42'   ,1          ,NOME+TIPO+TAM+DEC+OBRIGAT,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,''          ,''          ,'S'        ,''          ,''         ,'N'        ,'N'        ,'N'       ,         }) 
  
  ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   //             "X1_GRUPO" ,"X1_ORDEM"      ,"X1_PERGUNT"  ,"X1_PERSPA"   ,"X1_PERENG"   ,"X1_VARIAVL","X1_TIPO","X1_TAMANHO"      ,"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"
     aAdd(o:aSX1,{"EICDI158" ,"01"            ,"Processo"    ,"Processo"    ,"Processo"    ,"MV_CH1"    ,"C"      ,AVSX3("W6_HAWB",3),0           ,0          ,"G"     ,          ,"MV_PAR01",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SW6"  ,         ,           ,         ,"@!"        ,        })
     aAdd(o:aSX1,{"EICDI158" ,"02"            ,"Processo de" ,"Processo de" ,"Processo de" ,"MV_CH2"    ,"D"      ,8                 ,0           ,0          ,"G"     ,          ,"MV_PAR02",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,"@D"        ,        })
     aAdd(o:aSX1,{"EICDI158" ,"03"            ,"Processo Ate","Processo Ate","Processo Ate","MV_CH3"    ,"D"      ,8                 ,0           ,0          ,"G"     ,          ,"MV_PAR03",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,"@D"        ,        })
     aAdd(o:aSX1,{"EICDI158" ,"04"            ,"Despesa de"  ,"Despesa de"  ,"Despesa de"  ,"MV_CH4"    ,"C"      ,3                 ,0           ,0          ,"G"     ,          ,"MV_PAR04",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SYB"  ,         ,           ,         ,"@R 9.99"   ,        })
     aAdd(o:aSX1,{"EICDI158" ,"05"            ,"Despesa Ate" ,"Despesa Ate" ,"Despesa Ate" ,"MV_CH5"    ,"C"      ,3                 ,0           ,0          ,"G"     ,          ,"MV_PAR05",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SYB"  ,         ,           ,         ,"@R 9.99"   ,        })
     aAdd(o:aSX1,{"EICDI158" ,"06"            ,"Fornecedor"  ,"Fornecedor"  ,"Fornecedor"  ,"MV_CH6"    ,"C"      ,AVSX3("A2_COD",3) ,0           ,0          ,"G"     ,          ,"MV_PAR06",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SA2"  ,         ,"001"      ,         ,"@!"        ,        })

   
   ///////////////////////////////////                                                                                                                                                                                                                                                                                                                                                                                            
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**

      Aadd(o:aHelpProb, {"WD_B1_COD",{'Codigo do Produto'}})  
      Aadd(o:aHelpSol,  {"WD_B1_COD",{'Informe um código de produto cadastrado' ,; 
                                     'que será considerado na nota fiscal de.' ,;
                                     'despesa. Este código é necessário para'  ,;
                                     'validação do serviço que gerou a despesa',;
                                     'como um produto cadastrado'}}) 
      
      Aadd(o:aHelpProb ,{"WD_DOC",{'Numero do documento'}})
      Aadd(o:aHelpSol,  {"WD_DOC",{'Número da Nota Fiscal'}})
                                       
      Aadd(o:aHelpProb, {"WD_SERIE",{'Serie do Documento'}})  
      Aadd(o:aHelpSol,  {"WD_SERIE",{'Informe a série da nota fiscal da despesa'}})
                                     
      Aadd(o:aHelpProb, {"WD_ESPECIE",{'Espécie do Documento'}})  
      Aadd(o:aHelpSol,  {"WD_ESPECIE",{'Informe a especie da nota fiscal'}}) 
                                     
      Aadd(o:aHelpProb, {"WD_EMISSAO",{'Data de Emissao da NF da despesa'}})  
      Aadd(o:aHelpSol,  {"WD_EMISSAO",{'Informe a data de emissão da'    ,; 
                                       'nota fiscal de despesa'}})
                                       
      Aadd(o:aHelpProb, {"WD_B1_QTDE",{'Quantidade do Produto'}})  
      Aadd(o:aHelpSol,  {"WD_B1_QTDE",{'Informe a quantidade do produto cadas-',; 
                                       'trado que será considerado na nota    ',;
                                       'fiscal de despesa.'   }})         
                                       
      Aadd(o:aHelpProb, {"YB_PRODUTO",{'Código do Produto'}})  
      Aadd(o:aHelpSol,  {"YB_PRODUTO",{'Informe um código de produto cadastrado' ,; 
                                       'que será considerado na nota fiscal de.' ,;
                                       'despesa. Este código é necessário para'  ,;
                                       'validação do serviço que gerou a despesa',;
                                       'como um produto cadastrado'}})
        
      Aadd(o:aHelpProb, {"WD_TIPONFD",{'Tipo da Nota Fiscal de Despesas'}})  
      Aadd(o:aHelpSol,  {"WD_TIPONFD",{'Informe o tipo da NF de Despesas.'}})            
                                     
      Aadd(o:aHelpProb, {"YB_ESPECIE",{'Espécie do Documento'}})  
      Aadd(o:aHelpSol,  {"YB_ESPECIE",{'Informe a espécie de nota fiscal para esta',; 
                                       'despesa'}}) 
                                       
      Aadd(o:aHelpProb, {"AVG0005376",{'Despesa não pode ser alterada pois está',;
                                       'Incluída em Nota Fiscal gerada'}})  
      Aadd(o:aHelpSol,  {"AVG0005376",{'Efetue o estorno da Nota Fiscal de',; 
                                       'despesas'}}) 
                                       
      Aadd(o:aHelpProb, {"AVG0005377",{'Despesa não pode ser excluída pois está',;
                                       'Incluída em Nota Fiscal gerada'}})  
      Aadd(o:aHelpSol,  {"AVG0005377",{'Efetue o estorno da Nota Fiscal de',; 
                                       'despesas'}}) 
                                       
      Aadd(o:aHelpProb, {"AVG0005378",{'Notas Fiscais de despesas não podem ser' ,;
                                       'geradas pois parâmetro de integração com',;
                                       'o módulo de Compras (MV_EASY) está '     ,;
                                       'desligado.'                                }})  
      Aadd(o:aHelpSol,  {"AVG0005378",{'Ative o parâmetro no configurador'}})     
      
      
      Aadd(o:aHelpProb, {"AVG0005379",{'Campos da Nota Fiscal de Despesas não',;
                                       'estão configurados na base de dados'    }})  
      Aadd(o:aHelpSol,  {"AVG0005379",{'Execute o update para a criação dos ',;
                                       'campos'}})                                                                                                                                 

Return o:cTexto 

*--------------------------*
Static Function UATUMENU(o) 
*--------------------------*

Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cMenu      := ""
Local lAtu       := .F.

Begin Sequence

   //cRet  := ""
   cModulo := "sigaeic" //Importação

   //Seleciona o arquivo de menu a ser alterado.
   cFile := cModulo + ".xnu"
   hFile := fOpen(cFile,FO_READWRITE)

   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif

   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)

   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   ProcRegua(nSize)
   //carrega o arquivo.
   Do While nLidos < nSize
      IncProc("Carregando arquivo: " + Alltrim(cFile))
      nLidos += o:LerLinha(hFile,@cLine,nSize)
      IF Empty(cLine)
         Loop
      Endif
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   If aScan(aMenu,{|e| Upper('<Title lang="pt">NF de Despesas</Title>') $ Upper(StrTran(e,CHR(9),""))}) == 0
      nPos := aScan(aMenu,{|e| Upper('<Title lang="en">Darf/Gare/Exempt.</Title>') $ Upper(StrTran(e,CHR(9),""))})-1
      nPosFim   := aScan(aMenu,{|e| Upper('</MenuItem>') $ Upper(StrTran(e,CHR(9),""))},nPos+1)
      
      cNovaOpcao := '			<MenuItem Status="Enable">'+Chr(13)+Chr(10)+;
                    '				<Title lang="pt">NF de Despesas</Title>'+Chr(13)+Chr(10)+;
                    '				<Title lang="es">NF de Despesas</Title>'+Chr(13)+Chr(10)+;
                    '				<Title lang="en">NF de Despesas</Title>'+Chr(13)+Chr(10)+;
                    '				<Function>EICDI158</Function>'+Chr(13)+Chr(10)+;
                    '				<Type>1</Type>'+Chr(13)+Chr(10)+;
                    '				<Access>xxxxxxxxxx</Access>'+Chr(13)+Chr(10)+;
                    '				<Module>17</Module>'+Chr(13)+Chr(10)+;
                    '				<Owner>0</Owner>'+Chr(13)+Chr(10)+;
                    '			</MenuItem>'+Chr(13)+Chr(10)
      
      aAdd(aMenu,NIL)
      aIns(aMenu,nPosFim+1)
      aMenu[nPosFim+1] := cNovaOpcao      
      
      lAtu := .T.
   EndIf
  
   If !lAtu
      Break
   EndIf
   
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   hFile2 := FCreate(cFile,0)
   ProcRegua(len(aMenu))
   For nInc := 1 to Len(aMenu)
      IncProc("Atualizando Menu" + AllTrim(cModulo) + "... ")      
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  
   fClose(hFile2)         
End Sequence

If lAtu
   o:cTexto += "Menu do módulo " + AllTrim(cModulo) + " atualizado." + ENTER
EndIf

nOpc := 1
PerguntAtu(nOpc)

Return o:cTexto   
