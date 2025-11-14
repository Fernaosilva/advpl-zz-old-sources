/*
Funcao      : UAVEFFFIN
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UAVEFFFIN(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EFF,{|o|UAVEFFFIN(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:aDados    := { {|o|CadastraMotivo(o)} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Integração SigaEFF x SigaFIN x SigaCTB"
   oUpd:cDescricao := "Este Update Implementa a melhoria na Integração SigaEFF (Financiamento) com o SigaFIN (Financeiro) para disponibilizar os dados financeiros automaticamente para o módulo Financeiro (SigaFIN), e através deste, refletir os dados também para o módulo de Contabilidade (SigaCTB) Microsiga."   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf

Return .T.

*-------------------------*
Static Function UAVEFFFIN(o)
*-------------------------*
Local i   

//Ajustes no SE5 para ambientes da P10
Aadd(o:aSIX,{"SE5"     ,"E"     ,"E5_FILIAL+E5_NODIA"   ,"Filial+Seq.Diario"                   ,"","",""      ,""   ,""         ,""        })
Aadd(o:aSIX,{"SE5"     ,"F"     ,"E5_FILIAL+E5_PROCTRA" ,"Filial+Proc. Transf"                 ,"","",""      ,""   ,""         ,""        })
aAdd(o:aSX3,{'SE5',,'E5_PROCTRA','C',20,0,'Proc. Transf','Proc. Transf','Proc. Transf','Proc. Transf'     ,'Proc. Transf'     ,'Proc. Transf'     ,,'',TODOS_MODULOS,'',,,,,,,,,,,,,,,,,,,,,,,,,,})

//Inclusao e Alteracoes no SE5 e SA6.
aAdd(o:aSX3,{'SE5',,'E5_ORIGEM' ,'C',08,0,'Origem','Origem','Origem','Origem do movimento bancário, gerado automaticamente pelo sistema','Origem do movimento bancário, gerado automaticamente pelo sistema','Origem do movimento bancário, gerado automaticamente pelo sistema','@!','',NAO_USADO,'',,,TAM,,   ,,'S',,,,,,,,,,,,"1",,,,,,,})
aAdd(o:aSX3,{'SA6',,'A6_CODFOR' ,   ,  , ,        ,        ,        ,                                                                   ,                                                                   ,                                                                   ,    ,  ,EFF_USADO,  ,,,   ,,   ,,   ,,,,,,,,,,,,   ,,,,,,,})
aAdd(o:aSX3,{'SA6',,'A6_LOJFOR' ,   ,  , ,        ,        ,        ,                                                                   ,                                                                   ,                                                                   ,    ,  ,EFF_USADO,  ,,,   ,,   ,,   ,,,,,,,,,,,,   ,,,,,,,})

//Colocar os campos usados do EF1, EF2 e EF3 como usado em todos os módulos.
aTabEFF := {"EF1","EF2","EF3"}
For i := 1 To Len(aTabEFF)
   SX3->(dbSetOrder(1))
   SX3->(dbSeek(aTabEFF[i]))
   Do While SX3->(!EoF() .AND. X3_ARQUIVO = aTabEFF[i])
      
      If X3Uso(SX3->X3_USADO)
         aAdd(o:aSX3,{,,SX3->X3_CAMPO,,,,,,,,,,,,TODOS_MODULOS,,,,,,,,,,,,,,,,,,,,,,,,,,,})
      EndIf
      
      SX3->(dbSkip())
   EndDo
Next i

aAdd(o:aSX3,{'EF1',,'EF1_TITFIN','C',30,0,'Tit.Financ','Tit.Financ','Tit.Financ','Titulo do principal no financeiro no ERP','Titulo para emprestimo no ERP','Titulo para emprestimo no ERP',,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,,,,"1",,,,,,,})
aAdd(o:aSX3,{'EF1',,'EF1_AGENMO',   ,  , ,            ,            ,            ,                           ,                           ,                           ,,  ,             ,  ,     ,,,,   ,,   ,,,,,,,,,' ',,,,,,,,,,})

aAdd(o:aSX3,{'EF3',,'EF3_TITFIN','C',30,0,'Tit.Financ','Tit.Financ','Tit.Financ','Titulo no financeiro ERP' ,'Titulo no financeiro ERP' ,'Titulo no financeiro ERP' ,,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,,,,,,,,,,,})
aAdd(o:aSX3,{'EF3',,'EF3_NUMTIT','C',09,0,'Num.Titulo','Num.Titulo','Num.Titulo','Numero do titulo ERP     ','Numero do titulo ERP     ','Numero do titulo ERP     ',,'',TODOS_MODULOS,'',,,,,,,'S',,'V',,,,,,,,,,,,,,,,,})
aAdd(o:aSX3,{'EF3',,'EF3_PARTIT','C',01,0,'Parcela   ','Parcela   ','Parcela   ','Parcela do titulo ERP    ','Parcela do titulo ERP    ','Parcela do titulo ERP    ',,'',TODOS_MODULOS,'',,,,,,,'S',,'V',,,,,,,,,,,,,,,,,})

aAdd(o:aSX3,{'EF7',,'EF7_NATFIN','C',10,0,'Nat. Fina.','Nat. Fina.','Nat. Fina.','Natu. títulos no SIGAFIN ','Natu. títulos no SIGAFIN ','Natu. títulos no SIGAFIN ',,'',TODOS_MODULOS,'','SED',,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF7',,'EF7_NUMERA','C',2 ,0,'Numerário' ,'Numerário' ,'Numerário' ,'Num. mov. banc. SIGAFIN  ','Num. mov. banc. SIGAFIN  ','Num. mov. banc. SIGAFIN  ',,'',TODOS_MODULOS,'','06',,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN") .AND. M->EF7_TP_FIN == "E"',,,,,,,,,,})
aAdd(o:aSX3,{'EF7',,'EF7_MOTBXI','C',3 ,0,'Mot.Bx.Inv','Mot.Bx.Inv','Mot.Bx.Inv','Mot. baixa inv. vinculada','Mot. baixa inv. vinculada','Mot. baixa inv. vinculada',,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF7',,'EF7_MOTBXP','C',3 ,0,'Mot.Bx.Pri','Mot.Bx.Pri','Mot.Bx.Pri','Mot. baixa principal'     ,'Mot. baixa principal'     ,'Mot. baixa principal'     ,,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF7',,'EF7_MOTBXJ','C',3 ,0,'Mot.Bx.Jur','Mot.Bx.Jur','Mot.Bx.Jur','Mot. baixa juros'         ,'Mot. baixa juros'         ,'Mot. baixa juros'         ,,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF7',,'EF7_TP_FIN',   ,  , ,        ,        ,        ,                                                                   ,                                                                   ,                                                                   ,    ,  ,         ,  ,,,   ,,'S',,   ,,,,,,,,,,,,   ,,,,,,,})

aAdd(o:aSX3,{'EF8',,'EF8_FORN  ','C',6 ,0,'Fornecedor','Fornecedor','Fornecedor','Fornecedor'               ,'Fornecedor'               ,'Fornecedor'               ,,'Vazio() .OR. AvgExistCpo("SA2",M->EF8_FORN,1,{xFilial("SA2")},.F.)',TODOS_MODULOS,'',"SA2",,,,'S',,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF8',,'EF8_LOJA  ','C',2 ,0,'Loja'      ,'Loja'      ,'Loja'      ,'Loja     '                ,'Loja'                     ,'Loja'                     ,,'',TODOS_MODULOS,'',     ,,,,   ,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EF8',,'EF8_TP_REL',   ,  , ,        ,        ,        ,                                                                   ,                                                                   ,                                                                   ,    ,  ,         ,  ,,,   ,,   ,,   ,,,,,'L=Linha de Crédito;F=Financiamento;R=ROF;M=Manutenção',,,,,,,   ,,,,,,,})

aAdd(o:aSX3,{'EC6',,'EC6_NATFIN','C',10,0,'Nat. Fina.','Nat. Fina.','Nat. Fina.','Natureza dos títulos no SIGAFIN'     ,'Natureza dos títulos no SIGAFIN'     ,'Natureza dos títulos no SIGAFIN'     ,,'',TODOS_MODULOS,'','SED',,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EC6',,'EC6_TPTIT' ,'C',3 ,0,'Tipo Fina.','Tipo Fina.','Tipo Fina.','Tipo títulos no SIGAFIN  ','Tipo títulos no SIGAFIN  ','Tipo títulos no SIGAFIN  ',,'',TODOS_MODULOS,'','05' ,,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})
aAdd(o:aSX3,{'EC6',,'EC6_MOTBX ','C',3 ,0,'Mot.Baixa ','Mot.Baixa ','Mot.Baixa ','Mot. baixa no financeiro' ,'Mot. baixa no financeiro' ,'Mot. baixa no financeiro' ,,'',TODOS_MODULOS,'',,,,,,,'S',,,,,,,,,'AvFlags("SIGAEFF_SIGAFIN")',,,,,,,,,,})

//           "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                                                                                            ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"              , "X7_CONDIC"            ,"X7_PROPRI
//Gatilhos novos
Aadd(o:aSx7,{"EF8_FORN"  ,"001"        ,'aCols[n,GDFieldPos("EF8_LOJA")]:=if(Empty(GDFieldGet("EF8_FORN",n)),CriaVar("A2_LOJA"),SA2->A2_LOJA)'                ,"EF8_LOJA"  ,"P"        , "N"     , ""     , ""       , "", "","S"})
Aadd(o:aSx7,{"EF7_TP_FIN","001"        ,"if(M->EF7_TP_FIN == 'I',M->EF7_NUMERA := CriaVar('EF7_NUMERA'),)","EF7_NUMERA","P"        , "N"     , ""     , ""       , "", "AvFlags('SIGAEFF_SIGAFIN')","S"})
Aadd(o:aSx7,{"EF1_NCONMO","001"        ,"If(Empty(M->EF1_NCONMO),'',SA6->A6_NREDUZ)"                      ,"EF1_DES_MO","P"        , "S"     , "SA6"  , "1"      , "xFilial('SA6')+M->EF1_BAN_MO+M->EF1_AGENMO+M->EF1_NCONMO", "","S"})

//Novos tipos de titulo no financeiro
Aadd(o:aSx5, {""            ,"05"        ,"JR0"       ,"Juros                                                  ","Juros                                                  ","Juros                                                  "})
Aadd(o:aSx5, {""            ,"05"        ,"JR1"       ,"Juros Spread                                           ","Juros Spread                                           ","Juros Spread                                           "})
Aadd(o:aSx5, {""            ,"05"        ,"JR2"       ,"Prime                                                  ","Prime                                                  ","Prime                                                  "})
Aadd(o:aSx5, {""            ,"05"        ,"JR3"       ,"Comissao                                               ","Comissao                                               ","Comissao                                               "})

//Novos tipos de numerário no financeiro
Aadd(o:aSx5, {""            ,"06"        ,"PP"       ,"Pré-pagamento                                           ","Pré-pagamento                                          ","Pré-pagamento                                          "})
Aadd(o:aSx5, {""            ,"06"        ,"SC"       ,"Securitização                                           ","Securitização                                          ","Securitização                                          "})
Aadd(o:aSx5, {""            ,"06"        ,"AC"       ,"ACC                                                     ","ACC                                                    ","ACC                                                    "})
Aadd(o:aSx5, {""            ,"06"        ,"CE"       ,"ACE                                                     ","ACE                                                    ","ACE                                                    "})

//Novo parametro para ligar a integracao
aAdd(o:aSX6,{ "  "       ,"MV_EFF_FIN" ,"L","Indica se há integração com mod. financeiro Microsiga","                                            ","                                              " ,""         ,""           ,""           ,""          ,""           ,""           ,".F."          ,".F."          ,".F."          ,""         ,""      ,"" ,"" ,"" ,"" ,""})

//Ajuste em consulta padrao
Aadd(o:aSXB,{"EF2", "6","01",      ,                    ,                    ,                    ,"Empty(EF1->EF1_DT_ENC) .AND. EF1->EF1_TPMODU==cMod", })

aAdd(o:aHelpProb,{"EF1_TITFIN",{"Chave para o titulo no financeiro ERP"}})

aAdd(o:aHelpProb,{'EF3_TITFIN',{"Chave para o titulo no financeiro ERP"}})
aAdd(o:aHelpProb,{'EF3_NUMTIT',{"Numero do titulo no financeiro ERP   "}})
aAdd(o:aHelpProb,{'EF3_PARTIT',{"Parcela do titulo no financeiro ERP  "}})

aAdd(o:aHelpProb,{'EC6_NATFIN',{"Natureza do titulo no financeiro     "}})
aAdd(o:aHelpProb,{'EC6_TPTIT ',{"Tipo do titulo no financeiro         "}})
aAdd(o:aHelpProb,{'EC6_MOTBX ',{"Motivo de baixa no financeiro        "}})

aAdd(o:aHelpProb,{'EF7_NATFIN',{"Natureza do titulo no financeiro     "}})
aAdd(o:aHelpProb,{'EF7_NUMERA',{"Numerário para movimento bancario no ","financeiro    "}})
aAdd(o:aHelpProb,{'EF7_MOTBXI',{"Motivo de baixa para invoices que    ","forem liquidadas vinculadas a esse   ","tipo de contrato"}})
aAdd(o:aHelpProb,{'EF7_MOTBXP',{"Motivo de baixa para o principal que ","for liquidado com esse tipo de       "," contrato"}})
aAdd(o:aHelpProb,{'EF7_MOTBXJ',{"Motivo de baixa para o juros que "    ,"for liquidado com esse tipo de       "," contrato"}})

aAdd(o:aHelpProb,{'FAORIEFF'  ,{"Esse título foi gerado pelo SIGAEFF. ","Não pode sofrer manutenção.          ",""}})
aAdd(o:aHelpSol ,{'FAORIEFF'  ,{"Acesse o módulo Easy Financing e     ","faça a manutenção no contrato.       ",""}})

Return NIL

Static Function CadastraMotivo(o)
Local cTexto := ""
Local cFile, hFile, nSize, nLidos, aTexto, cLine, hFile2, cBuffer
Local i

Begin Sequence

   cFile := "SIGAADV"
   hFile := fOpen(cFile+".MOT",2+16)
   
   IF fError() <> 0
      cTexto += "Não foi possível abrir o arquivo SIGAMAT.MOT"+ENTER
      Break
   Endif

   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   nLidos:= 0
   aTexto:= {}
   cLine := ""
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   ProcRegua(nSize)
   //carrega o arquivo.
   Do While nLidos < nSize
      IncProc("Carregando arquivo: " + Alltrim(cFile+".MOT"))
      nLidos += o:LerLinha(hFile,@cLine,nSize)
      If Empty(cLine)
         Loop
      EndIf
      aAdd(aTexto,cLine)
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   If aScan(aTexto,{|X| Left(X,3) == "FIN"}) == 0
      aAdd(aTexto,"FINFINIMP    PNNN")
      
      //Renomeia o arquivo antigo
      FRename(cFile+".MOT", cFile + "_OLD.MOT")
      
      hFile2 := FCreate(cFile+".MOT",0)
      cBuffer:= ""
      
      ProcRegua(len(aTexto))
      For i := 1 to Len(aTexto)
         IncProc("Atualizando "+cFile+".MOT ... ")
         cBuffer += aTexto[i] + ENTER
      Next

      Fwrite(hFile2,cBuffer,Len(cBuffer))  
      fClose(hFile2)      
   EndIf
   
End Sequence

Return cTexto