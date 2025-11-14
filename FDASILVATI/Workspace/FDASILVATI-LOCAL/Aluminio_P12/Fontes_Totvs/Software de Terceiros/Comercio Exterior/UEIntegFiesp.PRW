#Include "Average.ch"
#Include "Fileio.ch" 

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9) 
#define TA1 CHR(9)+CHR(9)

/*
Funcao      : UEIntegFiesp()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : 
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 29/10/2009
Revisao     :
Obs.        :
*/
User Function UEIntegFiesp()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet := Nil  //uso interno
Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
         oProcess := MsNewProcess():New({|| UpdEmpresas(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf

End Sequence

Return Nil

/*
Funcao      : UpdEmpresas(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : 
Autor       : 
Data/Hora   : 
*/

Static Function UpdEmpresas(oProcess)
Local cLog := "", cEmpresa := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nCont := 0,;
      nCont2:= 0,;
      nPos  := 0
Local aArqUpd:= {"SAH", "SB1", "SYA", "EEI", "E09", "E10", "EXN", "E11"}
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
      While SM0->(!Eof())
  	     If (nPos:= aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO})) == 0
            AAdd(aSM0, SM0->({Recno(), M0_CODIGO, {{Recno(), M0_CODFIL}}}))
         Else
            If aScan(aSM0[nPos][3],{|y| y[2] == SM0->M0_CODFIL}) == 0
               AAdd(aSm0[nPos][3], {RecNo(), SM0->M0_CODFIL})
            EndIf
         EndIf
		 SM0->(DBSkip())
	  EndDo

	  oProcess:SetRegua1(Len(aSM0) + 2)
	  oProcess:IncRegua1("Atualizando...")
   
      For nCont := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont,2]) //Empresa[2]
         SM0->(DBGoTo(aSM0[nCont][1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando as funções para atualização dos dicionários
         cLog += "Update para a Empresa " + aSM0[nCont][2] + ENTER //Empresa[2]
         cLog += AtuSx1(oProcess)
         cLog += AtuSx2(oProcess)
         cLog += AtuSx3(oProcess)
         cLog += AtuSIX(oProcess)
         cLog += AtuSXB(oProcess)

         //Atualização da estrutura da tabela
         oProcess:SetRegua2(Len(aArqUpd))
         oProcess:IncRegua2("Atualizando a estrutura das tabelas")
         __SetX31Mode(.F.)
         For nCont2:= 1 To Len(aArqUpd)

            oProcess:IncRegua2("Atualizando a estrutura da tabela " + aArqUpd[nCont])

            If Select(aArqUpd[nCont2]) > 0
               DBSelectArea(aArqUpd[nCont2])
               DBCloseArea()
            EndIf

			X31UpdTable(aArqUpd[nCont2])

            If __GetX31Error()
               Alert(__GetX31Trace())
               MsgInfo("Ocorreu um erro desconhecido durante a atualizacao da tabela " + aArqUpd[nCont2] +;
                       ". Verifique a integridade do dicionario e da tabela.", "Atenção")
               cLog += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela " + aArqUpd[nCont2] + ENTER
            EndIf
         Next

         RpcClearEnv()
         
         If !OpenSm0Ex()
            Break
         EndIf

         //Atualizando a tabela SAH com os códigos FIESP para as unidades de medidas
         For nCont2:= 1 To Len(aSM0[nCont][3])

            oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont][2] + " filial " + ;
                                aSM0[nCont][3][nCont2][2] + " de " + aSM0[nCont][3][Len(aSM0[nCont][3])][2])

            SM0->(DBGoTo(aSM0[nCont][3][nCont2][1]))

            RpcSetType(2)
            RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/filial informada

            cLog += ENTER
            cLog += "Atualização da tabela SAH para a empresa " + aSM0[nCont][2] + " filial " + aSM0[nCont][3][nCont2][2] + ENTER
            cLog += AtuSAH(oProcess)
            cLog += ENTER
            cLog += "Atualização da tabela EEI para a empresa " + aSM0[nCont][2] + " filial " + aSM0[nCont][3][nCont2][2] + ENTER
            cLog += AtuEEI(oProcess)
            cLog += ENTER
            cLog += "Atualização da tabela SYA para a empresa " + aSM0[nCont][2] + " filial " + aSM0[nCont][3][nCont2][2] + ENTER
            cLog += AtuSYA(oProcess)
            cLog += ENTER
            cLog += "Atualização da tabela E11 para a empresa " + aSM0[nCont][2] + " filial " + aSM0[nCont][3][nCont2][2] + ENTER
            cLog += AtuE11(oProcess)
            cLog += ENTER
            cLog += "Atualização da tabela EXN para a empresa " + aSM0[nCont][2] + " filial " + aSM0[nCont][3][nCont2][2] + ENTER
            cLog += AtuEXN(oProcess)
            RpcClearEnv()
   
            If !OpenSm0Ex()
               Break
            EndIf
         Next
         
      Next 
      
      //Atualização dos Menus
      cLog+= AtuMenuFIESP()

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO When .T. Size 200,145 Of oDlg Pixel
      oMemo:bRClicked := {||AllwaysTrue()}
      oMemo:oFont:=oFont
   
      Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
      Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cLog))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
   
      Activate MsDialog oDlg Center	
   EndIf

End Sequence

Return

/*
Funcao      : OpenSM0Ex
Parametros  : 
Retorno     : lOpen
Objetivos   : Abertura da tabela SM0 (SigaMat)
Autor       : 
Data/Hora   : 09/10/2008
*/

Static Function OpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0 
   
   If !(lOpen := Select("SM0") > 0)
      For nLoop := 1 To 20
          DbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	     If Select("SM0") > 0
            lOpen := .T.
            DbSetIndex("SIGAMAT.IND")
		    DbSelectArea("SM0")
		    Exit
         EndIf
         Sleep(500)
      Next nLoop
      If !lOpen
         Aviso("Atenção", "Não foi possível a abertura da tabela de empresas de forma exclusiva.", {"Sair"}, 2)
         Final("A atualização não foi executada.")
      EndIf
   EndIf

Return lOpen

/*
Funcao      : AtuSIX (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para a criação de índices
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 11/11/2009 
Revisao     :
Obs.        :
*/

Static Function AtuSIX(oProcess)
Local aSX:= {}
Local cTexto := "",;
      cDesc:= ""
Local nCont,;
      nCont2
Local lInclui
Local cRegua2a:= "Criando o índice ",;
      cRegua2b:= "Atualizando o índice "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}


Begin Sequence

   //          "INDICE","ORDEM" ,"CHAVE"                                            ,"DESCRICAO"   ,"DESCSPA"     ,"DESCENG"     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   cDesc:= "Status + Tipo"
   AAdd(aSX, {"E09"    ,"1"     ,"E09_FILIAL + E09_STATUS + E09_TIPO"               ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })

   cDesc:= "Arquivo + Embarque + Status"
   AAdd(aSX, {"E09"    ,"2"     ,"E09_FILIAL + E09_ARQUIV + E09_PREEMB + E09_STATUS",cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })

   cDesc:= "Declaração"
   AAdd(aSX, {"E10"    ,"1"     ,"E10_FILIAL + E10_DECLPR"                          ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })

   cDesc:= "Produto + Validade"
   AAdd(aSX, {"E10"    ,"2"     ,"E10_FILIAL + E10_COD_I + DtoS(E10_VLDECL)"        ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })

   cDesc:= "Acordo Comercial"
   AAdd(aSX, {"E11"    ,"1"     ,"E11_FILIAL + E11_CODACO"                          ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })

   cDesc:= "Acordo Com. + País"
   AAdd(aSX, {"EXN"    ,"2"     ,"EXN_FILIAL + EXN_ACORDO + EXN_PAIS"               ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })



   SIX->(DBSetOrder(1))

   oProcess:SetRegua2(Len(aSX))
   oProcess:IncRegua2("Atualizando o dicionário SIX")

   For nCont:= 1 To Len(aSX)
      lInclui:= !SIX->(DBSeek(aSX[nCont][1] + aSX[nCont][2]))
      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX[nCont][1] + aSX[nCont][2]))

      SIX->(RecLock("SIX", lInclui))

      For nCont2:= 1 To SIX->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         SIX->(FieldPut(nCont2, aSX[nCont][nCont2]))
      Next

      SIX->(MsUnlock())

      If lInclui
         cTexto += "Índice incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Índice atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence

Return cTexto

/*
Funcao      : AtuSX1()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação de perguntas
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSx1(oProcess)
Local cTexto := ""
Local nCont, aSX1:= {}

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT         , X1_PERSPA          , X1_PERENG          , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC, X1_DEF01, X1_DEFSPA1, X1_DEFENG1, X1_DEF02   , X1_DEFSPA2 , X1_DEFENG2 , X1_DEF03   , X1_DEFSPA3  , X1_DEFENG3  , X1_VALID                                )
AAdd(aSX1,{"EI100A", "01"    , "Embarque nº:"     , "Embarque nº:"     , "Embarque nº:"     , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   ,         ,           ,           ,            ,            ,            ,            ,             ,             , 'NaoVazio() .And. ExistCpo("EEC")'     })

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT         , X1_PERSPA          , X1_PERENG          , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC, X1_DEF01, X1_DEFSPA1, X1_DEFENG1, X1_DEF02    , X1_DEFSPA2  , X1_DEFENG2  , X1_DEF03   , X1_DEFSPA3  , X1_DEFENG3  , X1_VALID                             )
AAdd(aSX1,{"EI100B", "01"    , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "C"    , 6                              ,           , ""   , ""                         , "C"   , "NCM"   , "NCM"     , "NCM"     , "NALADI"    , "NALADI"    , "NALADI"    , ""         , ""          , ""          ,""                                   })
AAdd(aSX1,{"EI100B", "02"    , "Peso/ Quantidade?", "Peso/ Quantidade?", "Peso/ Quantidade?", "C"    , 5                              ,           , ""   , ""                         , "C"   , "Peso"  , "Peso"    , "Peso"    , "Quantidade", "Quantidade", "Quantidade", ""         , ""          , ""          ,""                                   })

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT         , X1_PERSPA          , X1_PERENG          , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC, X1_DEF01, X1_DEFSPA1, X1_DEFENG1, X1_DEF02, X1_DEFSPA2, X1_DEFENG2, X1_DEF03   , X1_DEFSPA3  , X1_DEFENG3  , X1_VALID                                     )
AAdd(aSX1,{"EI100C", "01"    , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "C"    , 6                              ,           , ""   , ""                         , "C"   , "NCM"   , "NCM"     , "NCM"     , "NALADI", "NALADI"  , "NALADI"  , ""         , ""          , ""          ,""                                           })

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT         , X1_PERSPA          , X1_PERENG          , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC, X1_DEF01, X1_DEFSPA1, X1_DEFENG1, X1_DEF02   , X1_DEFSPA2 , X1_DEFENG2 , X1_DEF03   , X1_DEFSPA3  , X1_DEFENG3  , X1_VALID                                )
AAdd(aSX1,{"EI100D", "01"    , "Embarque nº:"     , "Embarque nº:"     , "Embarque nº:"     , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   ,         ,           ,           ,            ,            ,            ,            ,             ,             , 'NaoVazio() .And. ExistCpo("EEC")'     })
AAdd(aSX1,{"EI100D", "02"    , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "NCM ou NALADI?"   , "C"    , 6                              ,           , ""   , ""                         , "C"   , "NCM"   , "NCM"     , "NCM"     , "NALADI"   , "NALADI"   , "NALADI"   , ""         , ""          , ""          ,""                                      })



SX1->(DBSetOrder(1))

oProcess:SetRegua2(Len(aSX1) + 1)
   
For nCont:= 1 to Len(aSX1)
   oProcess:IncRegua2("Atualizando o dicionário SX1")  
   
   lInclui:= !SX1->(DBSeek(AvKey(aSx1[nCont][1], "X1_GRUPO") + aSx1[nCont][2]))
   SX1->(RecLock("SX1",lInclui))
 
   SX1->X1_GRUPO  := aSx1[nCont][01]
   SX1->X1_ORDEM  := aSx1[nCont][02]
   SX1->X1_PERGUNT:= aSx1[nCont][03]
   SX1->X1_PERSPA := aSx1[nCont][04]
   SX1->X1_PERENG := aSx1[nCont][05]
   SX1->X1_TIPO   := aSx1[nCont][06]
   SX1->X1_TAMANHO:= aSx1[nCont][07]
   SX1->X1_DECIMAL:= aSx1[nCont][08]
   SX1->X1_F3     := aSx1[nCont][09]
   SX1->X1_PICTURE:= aSx1[nCont][10]
   SX1->X1_GSC    := aSx1[nCont][11]
   SX1->X1_DEF01  := aSx1[nCont][12]
   SX1->X1_DEFSPA1:= aSx1[nCont][13]
   SX1->X1_DEFENG1:= aSx1[nCont][14]
   SX1->X1_DEF02  := aSx1[nCont][15]
   SX1->X1_DEFSPA2:= aSx1[nCont][16]
   SX1->X1_DEFENG2:= aSx1[nCont][17]
   SX1->X1_DEF03  := aSx1[nCont][18]
   SX1->X1_DEFSPA3:= aSx1[nCont][19]
   SX1->X1_DEFENG3:= aSx1[nCont][20]
   SX1->X1_VALID  := aSx1[nCont][21]

   SX1->(MSUnLock())
   If lInclui
      cTexto += "Pergunte incluido com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   Else
      cTexto += "Pergunte atualizado com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   EndIf
Next

Return cTexto

/*
Funcao      : AtuSX2(oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação/ atualização de tabelas
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 11/11/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX2(oProcess)
Local aSX:= {}
Local cTexto := "",;
      cDesc:= ""
Local nCont,;
      nCont2
Local lInclui
Local cRegua2a:= "Criando a tabela ",;
      cRegua2b:= "Atualizando a tabela "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}


Begin Sequence

   cDesc:= "Histórico de Integração FIESP"
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                 ,"X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO" , "X2_MODOUN",  "X2_MODOEMP" ,"X2_DELET" , "X2_TTS", "X2_UNICO"                                   , "X2_PYME", "X2_MODULO"
   AAdd(aSX, {"E09"     ,"\DATA\" ,"E09" + SM0->M0_CODIGO + "0" ,cDesc    , cDesc       , cDesc       , ""         , "E"       ,"E"         ,"E"            , 0         , ""      , "E09_FILIAL+E09_ARQUIV+E09_DATACR+E09_HORACR", "N"      , 29         })

   cDesc:= "Declaração de produtos FIESP"
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                 ,"X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO" , "X2_MODOUN",  "X2_MODOEMP" , "X2_DELET", "X2_TTS", "X2_UNICO"                                   , "X2_PYME", "X2_MODULO"
   AAdd(aSX, {"E10"     ,"\DATA\" ,"E10" + SM0->M0_CODIGO + "0" ,cDesc    , cDesc       , cDesc       , ""         , "C"       ,"C"         ,"C"            , 0         , ""      , "E10_FILIAL+E10_DECLPR"                      , "N"      , 29         })

   cDesc:= "Acordo Comercial"
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                 ,"X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO" , "X2_MODOUN",  "X2_MODOEMP" , "X2_DELET", "X2_TTS", "X2_UNICO"                                   , "X2_PYME", "X2_MODULO"
   AAdd(aSX, {"E11"     ,"\DATA\" ,"E11" + SM0->M0_CODIGO + "0" ,cDesc    , cDesc       , cDesc       , ""         , "C"       ,"C"         ,"C"            , 0         , ""      , "E11_FILIAL+E11_CODACO"                      , "N"      , 29         })

   cDesc:= "PRODUTO X NORMA/ ACORDO X PAIS"
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                  ,"X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO" , "X2_MODOUN",  "X2_MODOEMP" , "X2_DELET", "X2_TTS", "X2_UNICO"                                   , "X2_PYME", "X2_MODULO"
   AAdd(aSX, {"EXN"     ,"\DATA\" , "EXN" + SM0->M0_CODIGO + "0" ,cDesc    , cDesc       , cDesc       ,            , "C"       ,"C"         ,"C"            , 0         ,         ,                                              ,          ,            })


   SX2->(DBSetOrder(1))

   oProcess:SetRegua2(Len(aSX))
   oProcess:IncRegua2("Atualizando o dicionário SX2")  
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX2->(DBSeek(AvKey(aSX[nCont][1], "X2_CHAVE")))
      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX[nCont][1]))
      
      SX2->(RecLock("SX2", lInclui))
   
      For nCont2:= 1 To SX2->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         If aSX[nCont][nCont2] <> Nil
            SX2->(FieldPut(nCont2, aSX[nCont][nCont2]))
         EndIf
      Next 
      
      SX2->(MsUnlock())

      If lInclui
         cTexto += "Tabela incluída com sucesso: " + aSX[nCont][1] + chr(13) + chr(10)
      Else
         cTexto += "Tabela atualizada com sucesso: " + aSX[nCont][1] + chr(13) + chr(10)
      EndIf
   Next

End Sequence
Return cTexto

/*
Funcao      : AtuSX3()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação de campos
Autor       : Wilsimar Fabrício da Silva 
Data/Hora   : 04/11/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
Local aSX  := {},;
      aHelp:= {}
Local cTexto    := "",;
      cReserv   := "",;
      cReservObr:= "",;
      cUsadBrow := "",; //browse
      cUsado    := "",; //usado
      cNaoUsado := ""
Local nCont,;
      nCont2,;
      nPos
Local lInclui
Local cRegua2a:= "Criando o campo ",;
      cRegua2b:= "Atualizando o campo "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}


Begin Sequence

   SX3->(DBSetOrder(2))

   SX3->(DBSeek("EEC_FILIAL"))
   cNaoUsado:= SX3->X3_USADO
   cReserv  := SX3->X3_RESERV

   SX3->(DBSeek("EEC_PEDREF"))
   cUsado:= SX3->X3_USADO

   SX3->(DBSeek("AH_COD_SIS"))
   cUsadBrow:= SX3->X3_USADO

   //                  uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv   := Reservado(cReserv,  .T. ,  .F.   ,  .F.   ,  .F.  ,  .F.  ,  .T.    ,  .F.   ,  .F.   )
   cReservObr:= Reservado(cReserv,  .T. ,  .F.   ,  .F.   ,  .F.  ,  .F.  ,  .T.    ,  .T.   ,  .F.   )

      
   //Atualização da tabela SAH
   //        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"                ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"SAH"        ,"11"       ,"AH_COD_CO"  ,"C"       ,3            ,0            ,"Cód C.Origem","Cód C.Origem","Cód C.Origem", "Cód. Certif. Origem FIESP","Cód. Certif. Origem FIESP","Cód. Certif. Origem FIESP", "999"       ,""          ,cUsadBrow ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   //Help
   AAdd(aHelp,{"AH_COD_CO", {"Código da unidade de medida na tabela de"," certificados de origem Fiesp (http://","www.certificado.fiesp.com.br/ajuda/","Unidades.asp)"}})


   //Atualização da tabela SB1
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID" , "X3_USADO", "X3_RELACAO"                 , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"SB1"        , "J3"      , "B1_CODPROC", "C"      , 06          , 0           , "Cód.desc.pro", "Cód.desc.pro", "Cód.desc.pro"     , "Cód. Desc. Processo Prod.", "Cód. Desc. Processo Prod.", "Cód. Desc. Processo Prod.", "999999"           , ""         , cNaoUsado , ""                           , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,"A"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"SB1"        , "J4"      , "B1_VM_PROC", "M"      , 48          , 0           , "Desc.Process", "Desc.Process", "Desc.Process"     , "Desc. Processo Produtivo" , "Desc. Processo Produtivo" , "Desc. Processo Produtivo" , ""                 , ""         , cUsado    , "E_MSMM(SB1->B1_CODPROC, 48)", ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"V"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"SB1"        , "J5"      , "B1_VLCIF"  , "N"      , 12          , 3           , "Valor CIF"   , "Valor CIF"   , "Valor CIF"        , "Valor CIF do insumo"      , "Valor CIF do insumo"      , "Valor CIF do insumo"      , "@E 99,999,999.999", ""         , cUsado    , ""                           , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   //Help
   AAdd(aHelp,{"B1_VM_PROC", {"Descrição do processo produtivo, ","utilizado para a realização da ","declaração do produto - integração com ","a Fiesp - COOL"}})
   AAdd(aHelp,{"B1_VLCIF"  , {"Valor CIF do insumo, deve ser informado ", "para a geração do arquivo de integração ","da declaração do produto Fiesp - COOL"}})


   //Atualização da tabela SYA
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID" , "X3_USADO", "X3_RELACAO"                 , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"SYA"        , "18"      , "YA_CODFIES", "C"      , 03          , 0           , "Código Fiesp", "Código Fiesp", "Código Fiesp"     , "Código para integ. Fiesp" , "Código para integ. Fiesp" , "Código para integ. Fiesp" , "999"              , ""         , cUsadBrow , ""                           , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   //Help
   AAdd(aHelp,{"YA_CODFIES", {"Código do país usado para a declaração ", "do produto e do certificado de origem no", " sistema Fiesp - COOL"}})


   //Atualização da tabela EEI
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID" , "X3_USADO", "X3_RELACAO"                 , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"EEI"        , "12"      , "EEI_ACCOME", "C"      , 02          , 0           , "Acordo Com." , "Acordo Com."  , "Acordo Com."     , "Cód. Acordo Comercial"    , "Cód. Acordo Comercial"    , "Cód. Acordo Comercial"    , ""                 , ""         , cUsadBrow , ""                           , "EECE11", 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   //Help
   AAdd(aHelp,{"EEI_ACCOME", {"Acordo comercial ao qual a norma de ","origem está vinculada"}})

   
   //Criação da tabela para armazenar o histórico de geração dos arquivos 
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"              , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE", "X3_VALID" , "X3_USADO", "X3_RELACAO"   , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"E09"        , "01"      , "E09_FILIAL", "C"      , FWSizeFilial(), 0           , "Filial"      , "Filial"      , "Filial"           , "Filial"                  , "Filial"                   , "Filial"                   , ""          , ""         , cNaoUsado , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "02"      , "E09_ARQUIV", "C"      , 20            , 0           , "Arquivo Int.", "Arquivo Int.", "Arquivo Int."     , "Arquivo de integração"   , "Arquivo de integração"    , "Arquivo de Integração"    , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "03"      , "E09_TIPO"  , "C"      , 2             , 0           , "Tipo"        , "Tipo"        , "Tipo"             , "Tipo de integração"      , "Tipo de integração"       , "Tipo de integração"       , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "04"      , "E09_STATUS", "C"      , 1             , 0           , "Status"      , "Status"      , "Status"           , "Status do arquivo"       , "Status do arquivo"        , "Status do arquivo"        , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "05"      , "E09_PREEMB", "C"      , 20            , 0           , "Prep.Embarq.", "Prep.Embarq.", "Ship.Prepar."     , "Preparacao embarque"     , "Preparacion embarque"     , "Shipment Preparation"     , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "06"      , "E09_USUACR", "C"      , 25            , 0           , "Usuário"     , "Usuário"     , "Usuário"          , "Usuário que gerou o arq.", "Usuário que gerou o arq." , "Usuário que gerou o arq." , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "07"      , "E09_DATACR", "D"      , 8             , 0           , "Data Geração", "Data Geração", "Data Geração"     , "Data de geração do arq." , "Data de geração do arq."  , "Data de geração do arq."  , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "08"      , "E09_HORACR", "C"      , 8             , 0           , "Hora Geração", "Hora Geração", "Hora Geração"     , "Hora da geração do arq." , "Hora da geração do arq."  , "Hora da geração do arq."  , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "09"      , "E09_USUAEN", "C"      , 25            , 0           , "Usuário"     , "Usuário"     , "Usuário"          , "Usuário que enviou arq." , "Usuário que enviou arq."  , "Usuário que enviou arq."  , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "10"      , "E09_DATAEN", "D"      , 8             , 0           , "Data Envio"  , "Data Envio"  , "Data Envio"       , "Data de envio do arquivo", "Data de envio do arquivo" , "Data de envio do arquivo" , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "11"      , "E09_HORAEN", "C"      , 8             , 0           , "Hora Envio"  , "Hora Envio"  , "Hora Envio"       , "Hora de envio do arquivo", "Hora de envio do arquivo" , "Hora de envio do arquivo" , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E09"        , "12"      , "E09_OBSERV", "C"      , 200           , 0           , "Observação"  , "Observação"  , "Observação"       , "Observação pós-envio"    , "Observação pós-envio"     , "Observação pós-envio"     , ""          , ""         , cUsado    , ""             , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,""          ,"R"         ,""          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   //Help
   AAdd(aHelp,{"E09_ARQUIV", {"Nome do arquivo gerado para a integração"," com a Fiesp - COOL"}})
   AAdd(aHelp,{"E09_TIPO"  , {"Indica se é a Declaração do Produto ou ","Fatura Comercial/ Certificado de Origem"}})
   AAdd(aHelp,{"E09_STATUS", {"Status de envio do arquivo"}})


   //Criação da tabela para armazenar o código da declaração do produto 
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO"               , "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID"                      , "X3_USADO", "X3_RELACAO"                     , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"E10"        , "01"      , "E10_FILIAL", "C"      , FWSizeFilial()             , 0           , "Filial"      , "Filial"      , "Filial"           , "Filial"                   , "Filial"                   , "Filial"                   , ""                 , ""                              , cNaoUsado , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "02"      , "E10_COD_I" , "C"      , AvSx3("B1_COD", AV_TAMANHO), 0           , "Código Item" , "Código Item" , "Código Item"      , "Código do produto"        , "Código do produto"        , "Código do produto"        , "@!"               , 'ExistCpo("SB1", M->E10_COD_I)' , cUsadBrow , ""                               , "EB1"   , 1         , cReservObr , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,"030"       ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "03"      , "E10_DECLPR", "C"      , 10                         , 0           , "Declaração"  , "Declaração"  , "Declaração"       , "Cód.declaração do produto", "Cód.declaração do produto", "Cód.declaração do produto", "@!"               , 'ExistChav("E10")'              , cUsadBrow , 'GetSxEnum("E10", "E10_DECLPR")' , ""      , 1         , cReservObr , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "04"      , "E10_VLDECL", "D"      , 8                          , 0           , "Valid. Decl.", "Valid. Decl.", "Valid. Decl."     , "Validade da declaração"   , "Validade da declaração"   , "Validade da declaração"   , "@D"               , "EI100ValidDt()"                , cUsadBrow , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "05"      , "E10_CHVE09", "C"      , 40                         , 0           , "Chave E09"   , "Chave E09"   , "Chave E09"        , "Chave do arquivo gerado"  , "Chave do arquivo gerado"  , "Chave do arquivo gerado"  , ""                 , ""                              , cUsadBrow , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "06"      , "E10_USRENC", "C"      , 25                         , 0           , "Encer. por:" , "Encer. por:" , "Encer. por:"      , "Encerrado por:"           , "Encerrado por:"           , "Encerrado por:"           , ""                 , ""                              , cUsado    , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "07"      , "E10_DTENC" , "D"      , 8                          , 0           , "Data encer.:", "Data encer.:", "Data encer.:"     , "Data de encerramento"     , "Data de encerramento"     , "Data de encerramento"     , ""                 , ""                              , cUsado    , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "08"      , "E10_HRENC" , "C"      , 8                          , 0           , "Hora encer.:", "Hora encer.:", "Hora encer.:"     , "Hora de encerramento"     , "Hora de encerramento"     , "Hora de encerramento"     , ""                 , ""                              , cUsado    , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E10"        , "09"      , "E10_VLREAL", "D"      , 8                          , 0           , "Valid. Real" , "Valid. Real" , "Valid. Real"      , "Validade Real"            , "Validade Real"            , "Validade Real"            , ""                 , ""                              , cUsado    , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,"V"         ,"R"         ,"N"          ,""          ,""       ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })

   //Help
   AAdd(aHelp,{"E10_DECLPR", {"Código da Declaração do Produto. O ","sistema irá sugerir um porém poderá ser"," alterado. É único para cada produto e ","deve ser substituído após o vencimento."}})
   AAdd(aHelp,{"E10_VLDECL", {"Validade da declaração. Após esta data, ","deve ser gerada a inclusão de uma nova"," declaração para o produto."}})
   AAdd(aHelp,{"E10_CHVE09", {"Chave composta pelo primeiro arquivo ","gerado mais o número do embarque"}})
   AAdd(aHelp,{"E10_USRENC", {"Usuário que encerrou a utilização da ","declaração do produto."}})
   AAdd(aHelp,{"E10_DTENC" , {"Data de encerramento da utilização da"," declaração do produto."}})
   AAdd(aHelp,{"E10_HRENC" , {"Hora de encerramento da utilização da"," declaração do produto."}})
   AAdd(aHelp,{"E10_VLREAL", {"Validade da declaração do produto antes ","do encerramento da utilização do código."}})


   //Criação da tabela para armazenar acordo comercial
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO"               , "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID"                       , "X3_USADO", "X3_RELACAO"                     , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                               ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"E11"        , "01"      , "E11_FILIAL", "C"      , FWSizeFilial()             , 0           , "Filial"      , "Filial"      , "Filial"           , "Filial"                   , "Filial"                   , "Filial"                   , ""                 , ""                               , cNaoUsado , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"N"         ,""          ,"R"         ,"N"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E11"        , "02"      , "E11_CODACO", "C"      , 2                          , 0           , "Cód. Acord." , "Cód. Acord." , "Cód. Acord."      , "Cód. Acordo Comercial"    , "Cód. Acordo Comercial"    , "Cód. Acordo Comercial"    , "@!"               , 'ExistChav("E11")'               , cUsadBrow , ""                               , ""      , 1         , cReservObr , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E11"        , "03"      , "E11_DESRED", "C"      , 20                         , 0           , "Desc. Reduz.", "Desc. Reduz.", "Desc. Reduz."     , "Desc. reduz. Acordo Com." , "Desc. reduz. Acordo Com." , "Desc. reduz. Acordo Com." , "@!"               , ""                               , cUsadBrow , ""                               , ""      , 1         , cReservObr , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"S"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E11"        , "04"      , "E11_DESCRI", "C"      , 60                         , 0           , "Desc. Acord.", "Desc. Acord.", "Desc. Acord."     , "Desc. Acordo Comercial"   , "Desc. Acordo Comercial"   , "Desc. Acordo Comercial"   , "@!"               , ""                               , cUsadBrow , ""                               , ""      , 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                        ,""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX, {"E11"        , "05"      , "E11_DOBRIG", "C"      , 1                          , 0           , "Decl. Obrig.", "Decl. Obrig.", "Decl. Obrig."     , "Declaração Obrigatória"   , "Declaração Obrigatória"   , "Declaração Obrigatória"   , "@!"               , "NaoVazio() .And. Pertence('12')", cUsadBrow , ""                               , ""      , 1         , cReservObr , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,"1=Sim; 2=Não","1=Sim; 2=Não","1=Sim; 2=Não",""           ,""        ,'If(E11->E11_DOBRIG == "1", "Sim", "Não")',""          ,""          ,""         ,""          ,""         ,""         ,""          ,""         ,""       })

   //Help
   AAdd(aHelp,{"E11_CODACO", {"Código do acordo comercial, conforme a ", "tabela Fiesp."}})
   AAdd(aHelp,{"E11_DOBRIG", {"Deve ser informado se o acordo comercial"," obriga a declaração do produto antes de"," realizar a integração do certificado ","de origem com a Fiesp - COOL."}})

   //Criação da campo para amarração do acordo comercial com o país
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO"               , "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID"                       , "X3_USADO", "X3_RELACAO"                     , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                              ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"EXN"        , "07"      , "EXN_ACORDO", "C"      , 2                          , 0           , "Acord. Com." , "Acord. Com." , "Acord. Com."      , "Acordo Comercial"         , "Acordo Comercial"         , "Acordo Comercial"         , "@!"               , 'ExistCpo("E11", M->EXN_ACORDO)' , cUsadBrow , ""                               , "EECE11", 1         , cReserv    , ""        , ""          , ""          ,"S"         ,"A"         ,"R"         ,"N"          ,""          ,""            ,""            ,""            ,""           ,""        ,""                                       ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   
   //LRS - 28/10/2016
   //          "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO"  , "X3_TIPO", "X3_TAMANHO"               , "X3_DECIMAL", "X3_TITULO"   , "X3_TITSPA"   , "X3_TITENG"        , "X3_DESCRIC"               , "X3_DESCSPA"               , "X3_DESCENG"               , "X3_PICTURE"       , "X3_VALID"                       , "X3_USADO", "X3_RELACAO"                     , "X3_F3" , "X3_NIVEL", "X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                              ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"EYJ"        , "99"      , "EYJ_CODFIE", "C"      , 20                         , 0           , "Cod.FIESP"   ,"Cod.FIESP"    ,"Cod.FIESP"         ,"Cod.FIESP"                 ,"Cod.FIESP"                 ,"Cod.FIESP"                 ,                    ,                                  , cUsado    ,                              ,         ,           ,           ,            ,             ,             ,            ,"A"         ,"R"         ,             ,            ,              ,              ,              ,            ,           ,                                         ,            ,               ,        ,            ,           ,           ,            ,           ,         }) 


   oProcess:SetRegua2(Len(aSX) + 1)
   oProcess:IncRegua2("Atualizando o dicionário SX3")  
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX3->(DBSeek(AvKey(aSX[nCont][3], "X3_CAMPO")))
      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX[nCont][3]))
      
      SX3->(RecLock("SX3", lInclui))
   
      For nCont2:= 1 To SX3->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         //Se é inclusão, preenche todos os campos.
         If lInclui
            SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
         Else
            //Se é atualização, preeche os campos informados
            If !Empty(aSX[nCont][nCont2])
               SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
            EndIf
         EndIf         
      Next 

      //Inclusão do Help
      If (nPos:= AScan(aHelp,{|x| x[1] == aSX[nCont][3]})) > 0
         PutHelp("P" + aHelp[nPos][1], aHelp[nPos][2], aHelp[nPos][2], aHelp[nPos][2], lInclui)
      EndIf

      SX3->(MsUnlock())

      If lInclui
         cTexto += "Campo incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Campo atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence
Return cTexto

/*
Funcao      : AtuE11 ()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Inclusão da tabela de acordos comerciais para os certificados de origem Fiesp
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 09/12/2009
Revisao     :
Obs.        :
*/

Static Function AtuE11(oProcess)
Local cTexto := "" 
Local lInclui, nInc, nCont, aE11:= {}
Local cRegua2a:= "Incluindo dados na tabela E11 - registro ",;
      cRegua2b:= "Atualizando dados na tabela E11 - registro "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}


   /*If (Select("E11") == 0 .And. !ChkFile("E11"))
      Break
   EndIf*/

Begin Sequence

   /* Fontes (11/12/2009):
      http://www.desenvolvimento.gov.br/sitio/interna/interna.php?area=5&menu=405
      http://www.certificado.fiesp.com.br/ajuda/Acordos.asp
      http://www.aladi.org/nsfaladi/temasacdos.nsf/b83c6b854d6de75c0325767a004ef369/7728948d98fd16d00325706c00642de1?OpenDocument */

   //          E11_FILIAL, E11_CODACO, E11_DESRED           , E11_DESCRI                                   , E11_DOBRIG
   AAdd(aE11, { xFilial("E11")     , "14"      , "ACE-14"             , "Acordo de Complementação Econômica nº 14"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "18"      , "ACE-18"             , "Acordo de Complementação Econômica nº 18"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "35"      , "ACE-35"             , "Acordo de Complementação Econômica nº 35"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "36"      , "ACE-36"             , "Acordo de Complementação Econômica nº 36"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "53"      , "ACE-53"             , "Acordo de Complementação Econômica nº 53"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "55"      , "ACE-55"             , "Acordo de Complementação Econômica nº 55"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "58"      , "ACE-58"             , "Acordo de Complementação Econômica nº 58"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "59"      , "ACE-59"             , "Acordo de Complementação Econômica nº 59"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "62"      , "ACE-62"             , "Acordo de Complementação Econômica nº 62"   , "1"})
   AAdd(aE11, { xFilial("E11")     , "A3"      , "ACE-14 - Automotivo", "Acordo de Complementação Econômica" +;
                                                           " Automotivo nº14"                              , "1"})
   AAdd(aE11, { xFilial("E11")     , "AC"      , "ACP-Mercosul-Índia" , "Acordo de Comércio Preferencial "+;
                                                           "Mercosul-Índia"                                , "1"})
   AAdd(aE11, { xFilial("E11")     , "AG"      , "AAP.AG/2"           , "Acordo de alcance parcial - sementes"       , "1"})
   AAdd(aE11, { xFilial("E11")     , "AN"      , "ANEXO III"          , "ANEXO III"                                  , "1"})
   AAdd(aE11, { xFilial("E11")     , "AU"      , "AAP.CE 14.35"       , "AAP.CE 14.35"                               , "1"})
   AAdd(aE11, { xFilial("E11")     , "CO"      , "COMUM"              , "Certificado de Origem Comum"                , "2"})
   AAdd(aE11, { xFilial("E11")     , "CP"      , "CAP 52-55"          , "Capítulo 52-55 ( Brasil X Peru )"           , "2"})
   AAdd(aE11, { xFilial("E11")     , "GT"      , "GATT"               , "General Agrement on Tarifs and Trade"       , "2"})
   AAdd(aE11, { xFilial("E11")     , "PT"      , "AAR/PTR04"          , "Preferências Tarifárias Regional nº 04"     , "1"})
   AAdd(aE11, { xFilial("E11")     , "SG"      , "SGPC"               , "Sistema Global de Preferências Comerciais" +;
                                                           " entre Países em desenvolvimento"              , "2"})
   AAdd(aE11, { xFilial("E11")     , "U2"      , "ACE-02 - Automotivo", "Acordo de Complementação Econômica" +;
                                                           " Automotivo nº02"                              , "1"})
   AAdd(aE11, { xFilial("E11")     , "02"      , "ACE-02"             , "Acordo de Complementação Econômica nº 02"   , "1"})


   //AAdd(aE11, { "  "     , "38"      , "AAP.A25 TM 38"      , "1"}) inativo
   //AAdd(aE11, { "  "     , "43"      , "ACE43"              , "1"}) inativo

   oProcess:SetRegua2(Len(aE11) + 1)
   oProcess:IncRegua2("Atualizando os registros da tabela E11")

   E11->(DBSetOrder(1))

   For nInc:= 1 To Len(aE11)
      lInclui:= !E11->(DBSeek(xFilial("E11") + AvKey(aE11[nInc][2], "E11_CODACO")))
      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aE11[nInc][2]))

      E11->(RecLock("E11", lInclui))
      For nCont:= 1 To E11->(FCount())
         If nCont > Len(aE11[nInc])
            Exit
         EndIf
         If aE11[nInc][nCont] <> Nil
            E11->(FieldPut(nCont, aE11[nInc][nCont]))
         EndIf
      Next
      E11->(MsUnlock())

      If lInclui
         cTexto += "Registro incluido com sucesso: tabela " + aE11[nInc][2] + " chave " + aE11[nInc][3] + chr(13)+ chr(10)
      Else
         cTexto += "Registro atualizado com sucesso: tabela " + aE11[nInc][2] + " chave " + aE11[nInc][3] + chr(13)+ chr(10)
      EndIf
   Next

End Sequence
Return cTexto

/*
Funcao      : AtuSAH()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para atualização da tabela SAH com o código da unidade de medida utilizado durante a integração
              do certificado de origem FIESP
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 04/11/2009
Revisao     :
Obs.        :
*/

Static Function AtuSAH(oProcess)
Local aSAH  := {}
Local cTexto:= ""
Local nCont

Begin Sequence

   /*If (Select("SAH") == 0 .And. !ChkFile("SAH"))
      Break
   EndIf*/


   /* Tabela de códigos de unidade de medidas FIESP disponibilizada no link
      http://www.certificado.fiesp.com.br/ajuda/Unidades.asp */
   
   //Criação do array com a chave e o código FIESP correspondente
   //         "AH_UNIMED, "AH_COD_CO"
   AAdd(aSAH, {"BD"     , "65"})
   AAdd(aSAH, {"CC"     , "16"})
   AAdd(aSAH, {"CM"     , "17"})
   AAdd(aSAH, {"CT"     , "47"})
   AAdd(aSAH, {"CX"     , "13"})
   AAdd(aSAH, {"DZ"     , "39"})
   AAdd(aSAH, {"FL"     , "76"})
   AAdd(aSAH, {"FT"     , "87"})
   AAdd(aSAH, {"G"      , "18"})
   AAdd(aSAH, {"GL"     , "64"})
   AAdd(aSAH, {"JG"     , "50"})
   AAdd(aSAH, {"KG"     , "14"})
   AAdd(aSAH, {"L"      , "10"})
   AAdd(aSAH, {"LB"     , "60"})
   AAdd(aSAH, {"LT"     , "73"})
   AAdd(aSAH, {"M2"     ,  "1"})
   AAdd(aSAH, {"M3"     , "24"})
   AAdd(aSAH, {"ML"     , "26"})
   AAdd(aSAH, {"MM"     , "28"})
   AAdd(aSAH, {"MT"     , "98"})
   AAdd(aSAH, {"P"      , "31"})
   AAdd(aSAH, {"PC"     ,  "4"})
   AAdd(aSAH, {"TL"     , "66"})
   AAdd(aSAH, {"UN"     ,  "7"})
   AAdd(aSAH, {"YD"     , "58"})

   SAH->(DBSetOrder(1)) //AH_FILIAL + AH_UNIMED

   oProcess:SetRegua2(Len(aSAH) + 1)
   oProcess:IncRegua2("Atualizando os registros da tabela SAH")
   
   For nCont:= 1 To Len(aSAH)

      oProcess:IncRegua2("Atualizando o registro " + aSAH[nCont][1])

      If SAH->(DBSeek(xFilial() + AvKey(aSAH[nCont][1], "AH_UNIMED"))) .And. Empty(SAH->AH_COD_CO)
      
         SAH->(RecLock("SAH", .F.))
         SAH->AH_COD_CO:= aSAH[nCont][2]
         SAH->(MsUnlock())

         cTexto += "A unidade de medida " + aSAH[nCont][1] + " foi atualizada com o código FIESP " + aSAH[nCont][2] + ENTER
      Else
         cTexto += "A unidade de medida " + aSAH[nCont][1] + " foi já possui o código FIESP correspondente" + ENTER
      EndIf
   Next

End Sequence
Return cTexto



/*
Funcao      : Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)
Parametros  : uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso
Retorno     : cReserv
Objetivos   : Redefinição das propriedades do campo SX3_RESERV
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)

Local cReserv    := ""  ,;
      cReservAx1 := ""  ,;
      cReservAx2 := ""  ,;
      cChar      := ""
 
Default lAtiva    := .T.
Default lAltNome  := .F.
Default lAltTipo  := .F.
Default lAltTam   := .F.
Default lAltDec   := .F.
Default lAltOrdem := .F.
Default lObrigat  := .F.
Default lAltUso   := .F.
    
cReservAx1 := Left(Bin2Str(uReserv),16)

If lAtiva
   cChar := "x"
Else
   cChar := " "
EndIf

cReservAx2 += SubStr(cReservAx1,1,1)
cReservAx2 += IIF(lAltNome,  cChar, SubStr(cReservAx1,2,1))
cReservAx2 += IIF(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
cReservAx2 += IIF(lAltTam,   cChar, SubStr(cReservAx1,4,1))
cReservAx2 += IIF(lAltDec,   cChar, SubStr(cReservAx1,5,1))
cReservAx2 += SubStr(cReservAx1,6,1)
cReservAx2 += IIF(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
cReservAx2 += IIF(lObrigat,  cChar, SubStr(cReservAx1,8,1))
cReservAx2 += SubStr(cReservAx1,9,1)
cReservAx2 += IIF(lAltUso,   cChar, SubStr(cReservAx1,10,1))
cReservAx2 += SubStr(cReservAx1,11,6)
   
cReservAx2 := Left(FirstBitOff(cReservAx2),8)
cReserv := X3Reserv(cReservAx2)

Return cReserv

/*
Funcao      : AtuEEI()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para atualização da tabela EEI com os códigos das normas de origem, para a integração
              com a Fiesp.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 02/12/2009
Revisao     :
Obs.        :
*/

Static Function AtuEEI(oProcess)
Local aEEI  := {}
Local cTexto:= ""
Local nCont

Begin Sequence

   /*If (Select("EEI") == 0 .And. !ChkFile("EEI"))
      Break
   EndIf*/

   /* Acordo AAR/PTR04
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=PT 
              EEI_COD , EEI_VM_DES                                                         ,EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"005"  , 'Capítulo I, artigo 1º,Letra "a" da Res. 252 (texto consolidado' +;
                                                     ' e ordenado da resolução 78 e afins)', "PT"     , "2"})
   AAdd(aEEI, {"006"  , 'Capítulo I, artigo 1º, Letra "b" da Resolução 252 (texto ' +;
                                          'consolidado e ordenado da resolução 78 e afins)', "PT"     , "2"})
   AAdd(aEEI, {"007"  , 'Capítulo I, artigo 1º,Letra "c" da Res. 252 (texto ' +;
                                          'consolidado e ordenado da resolução 78 e afins)', "PT"     , "2"})
   AAdd(aEEI, {"008"  , 'Capítulo I, artigo 1º, Letra "d" da Resolução 252 (texto ' +;
                                          'consolidado e ordenado da resolução 78 e afins)', "PT"     , "2"})
   AAdd(aEEI, {"009"  , 'Capítulo I, artigo 1º, Letra "e" da Resolução 252 (texto ' +;
                                          'consolidado e ordenado da resolução 78 e afins)', "PT"     , "2"})
   AAdd(aEEI, {"010"  , 'Capítulo I, artigo 2º da Resolução 252 (texto consolidado' +; 
                                                      'e ordenado da resolução 78 e afins)', "PT"     , "2"})

   /* Acordo ACE02
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=02
               EEI_COD, EEI_VM_DES                                       , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"036"  , 'Anexo 3º, Capítulo I, Artigo 1º, letra "i"'     , "02"      , "2"})
   AAdd(aEEI, {"037"  , 'Anexo 3º, Capítulo I, Artigo 1º, letra "ii"'    , "02"      , "2"})
   AAdd(aEEI, {"038"  , 'Anexo 3º, Capítulo I, Artigo 1º, letra "iii", a', "02"      , "2"})
   AAdd(aEEI, {"039"  , 'Anexo 3º, Capítulo I, Artigo 1º, letra "iii", b', "02"      , "2"})
   AAdd(aEEI, {"040"  , 'Anexo 3º, Capítulo I, Artigo 1º, apêndice II'   , "02"      , "2"})
              

   /* Acordo ACE02 - Automotivo
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=U2
               EEI_COD, EEI_VM_DES                                                                , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"259"  , '68º PROTOCOLO ADICIONAL AO ACE Nº 02, ARTIGO 10'                         , "U2"      , "2"})
   AAdd(aEEI, {"260"  , 'XLIV Protocolo Adicional ao ACE 18 - Capítulo III - Artigo 3º - Inciso b', "U2"      , "2"})
   AAdd(aEEI, {"261"  , 'XLIV Protocolo Adicional ao ACE 18 - Capítulo III - Artigo 3º - Inciso c', "U2"      , "2"})
   AAdd(aEEI, {"262"  , 'XLIV Protocolo Adicional ao ACE 18 - Capítulo III - Artigo 3º - Inciso d', "U2"      , "2"})
   AAdd(aEEI, {"263"  , 'XLIV Protocolo Adicional ao ACE 18 - Capítulo III - Artigo 3º - Inciso e', "U2"      , "2"})

   /* Acordo ACE14
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=14
               EEI_COD,  EEI_VM_DES                                , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"041"  , 'Anexo V, Capítulo I, Artigo 1º, letra "a"', "14"      , "2"})
   AAdd(aEEI, {"042"  , 'Anexo V, Capítulo I, Artigo 1º, letra "b"', "14"      , "2"})
   AAdd(aEEI, {"043"  , 'Anexo V, Capítulo I, Artigo 1º, letra "c"', "14"      , "2"})
   AAdd(aEEI, {"044"  , 'Anexo V, Capítulo I, Artigo 1º, letra "d"', "14"      , "2"})
   AAdd(aEEI, {"045"  , 'Anexo V, Capítulo I, Artigo 1º, letra "e"', "14"      , "2"})
   AAdd(aEEI, {"046"  , 'Anexo V, Artigo 2º'                       , "14"      , "2"})
   AAdd(aEEI, {"047"  , 'Anexo VI, Artigo 6º'                      , "14"      , "2"})
   AAdd(aEEI, {"048"  , 'Anexo VII, Artigo 8º'                     , "14"      , "2"})
   AAdd(aEEI, {"049"  , 'Anexo VIII, Capítulo III, Artigo 14º'     , "14"      , "2"})
   AAdd(aEEI, {"050"  , 'Anexo IX, Artigo 7º'                      , "14"      , "2"})

   /* Acordo ACE18
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=18
               EEI_COD,  EEI_VM_DES                                                      , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"219"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso a)', "18"      , "2"})
   AAdd(aEEI, {"220"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso b)', "18"      , "2"})
   AAdd(aEEI, {"221"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso c)', "18"      , "2"})
   AAdd(aEEI, {"222"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso d)', "18"      , "2"})
   AAdd(aEEI, {"223"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso e)', "18"      , "2"})
   AAdd(aEEI, {"224"  , 'XLIV Protocolo Adicional - Capítulo III - Artigo 3º - Inciso f)', "18"      , "2"})
   AAdd(aEEI, {"225"  , 'XLIV Protocolo Adicional - ANEXO I'                             , "18"      , "2"})

   /* Acordo ACE35
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=35
               EEI_COD,  EEI_VM_DES                                                  , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"051"  , 'Anexo 13, Artigo 3º, nº 01'                                 , "35"      , "2"})
   AAdd(aEEI, {"052"  , 'Anexo 13, Artigo 3º, nº 02'                                 , "35"      , "2"})
   AAdd(aEEI, {"053"  , 'Anexo 13, Artigo 3º, nº 03'                                 , "35"      , "2"})
   AAdd(aEEI, {"054"  , 'Anexo 13, Artigo 3º, nº 04'                                 , "35"      , "2"})
   AAdd(aEEI, {"055"  , 'Anexo 13, Artigo 3º, nº 05'                                 , "35"      , "2"})
   AAdd(aEEI, {"056"  , 'Anexo 13, Artigo 3º, nº 06, Parágrafo 1'                    , "35"      , "2"})
   AAdd(aEEI, {"057"  , 'Anexo 13, Artigo 3º, Apêndice nº 1, (A)'                    , "35"      , "2"})
   AAdd(aEEI, {"058"  , 'Anexo 13, Artigo 3º, nº 06, Parágrafo 1, Apêndice nº 1, (B)', "35"      , "2"})
   AAdd(aEEI, {"059"  , 'Anexo 13, Artigo 3º, nº 07'                                 , "35"      , "2"})
   AAdd(aEEI, {"060"  , 'Anexo 13, Artigo 3º, nº 08'                                 , "35"      , "2"})
   AAdd(aEEI, {"061"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 01'                  , "35"      , "2"})
   AAdd(aEEI, {"062"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 02'                  , "35"      , "2"})
   AAdd(aEEI, {"063"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 03'                  , "35"      , "2"})
   AAdd(aEEI, {"064"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 04'                  , "35"      , "2"})
   AAdd(aEEI, {"065"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 05'                  , "35"      , "2"})
   AAdd(aEEI, {"066"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 06'                  , "35"      , "2"})
   AAdd(aEEI, {"067"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 07'                  , "35"      , "2"})
   AAdd(aEEI, {"068"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 08'                  , "35"      , "2"})
   AAdd(aEEI, {"069"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 09'                  , "35"      , "2"})
   AAdd(aEEI, {"070"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 10'                  , "35"      , "2"})
   AAdd(aEEI, {"071"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 11'                  , "35"      , "2"})
   AAdd(aEEI, {"072"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 12'                  , "35"      , "2"})
   AAdd(aEEI, {"073"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 13'                  , "35"      , "2"})
   AAdd(aEEI, {"074"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 14'                  , "35"      , "2"})
   AAdd(aEEI, {"075"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 15'                  , "35"      , "2"})
   AAdd(aEEI, {"076"  , 'Anexo 13, Artigo 4, Apêndice nº 03, nº 16'                  , "35"      , "2"})
   AAdd(aEEI, {"077"  , 'Sexto Protocolo Adicional ao ACE Nº 35'                     , "35"      , "2"})
   AAdd(aEEI, {"078"  , 'Anexo 13, Artigo 3º, nº 10, Apêndice nº 1 (C)'              , "35"      , "2"})
   AAdd(aEEI, {"079"  , 'Anexo 13, Artigo 3º, Parágrafo 10º do ACE 35'               , "35"      , "2"})

   /* Acordo ACE36
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=36
               EEI_COD,  EEI_VM_DES                                     , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"080"  , 'Anexo 9, Artigo 3, item 1, letra a'            , "36"      , "2"})
   AAdd(aEEI, {"081"  , 'Anexo 9, Artigo 3, item 1, letra b'            , "36"      , "2"})
   AAdd(aEEI, {"082"  , 'Anexo 9, Artigo 3, item 1, letra c'            , "36"      , "2"})
   AAdd(aEEI, {"083"  , 'Anexo 9, Artigo 3, item 1, letra d'            , "36"      , "2"})
   AAdd(aEEI, {"084"  , 'Anexo 9, Artigo 3, item 1, letra e'            , "36"      , "2"})
   AAdd(aEEI, {"085"  , 'Anexo 9, Artigo 3, item 1, letra f'            , "36"      , "2"})
   AAdd(aEEI, {"086"  , 'Anexo 9, Artigo 3, item 1, letra g'            , "36"      , "2"})
   AAdd(aEEI, {"087"  , 'Anexo 9, Artigo 3, item 1, letra h'            , "36"      , "2"})
   AAdd(aEEI, {"088"  , 'Anexo 9, Artigo 3, item 1, letra i'            , "36"      , "2"})
   AAdd(aEEI, {"089"  , 'Anexo 9, Artigo 3, item 1, letra j, apêndice 1', "36"      , "2"})

   /* Acordo ACE58
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=58
               EEI_COD, EEI_VM_DES                      , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"204"  , 'Anexo V, Artigo 3, letra a)'   , "58"      , "2"})
   AAdd(aEEI, {"205"  , 'Anexo V, Artigo 3, letra b)'   , "58"      , "2"})
   AAdd(aEEI, {"206"  , 'Anexo V, Artigo 3, letra c)'   , "58"      , "2"})
   AAdd(aEEI, {"207"  , 'Anexo V, Artigo 3, letra d)'   , "58"      , "2"})
   AAdd(aEEI, {"208"  , 'Anexo V, Artigo 3, letra e)'   , "58"      , "2"})
   AAdd(aEEI, {"209"  , 'Anexo V, Artigo 3, letra f)'   , "58"      , "2"})
   AAdd(aEEI, {"210"  , 'Anexo V, Artigo 3, letra g)'   , "58"      , "2"})
   AAdd(aEEI, {"211"  , 'Anexo V, Artigo 3, letra h)'   , "58"      , "2"})
   AAdd(aEEI, {"212"  , 'Anexo V, Artigo 3, letra i)'   , "58"      , "2"})
   AAdd(aEEI, {"213"  , 'Anexo V, Artigo 4, letra a)'   , "58"      , "2"})
   AAdd(aEEI, {"214"  , 'Anexo V, Artigo 4, letra b)'   , "58"      , "2"})
   AAdd(aEEI, {"215"  , 'Anexo V, Artigo 4, letra c)'   , "58"      , "2"})
   AAdd(aEEI, {"216"  , 'Anexo V, Artigo 5, apêndice 1.', "58"      , "2"})
   AAdd(aEEI, {"217"  , 'Anexo V, Artigo 2, letra a)'   , "58"      , "2"})
   AAdd(aEEI, {"218"  , 'Anexo V, Artigo 2, letra c)'   , "58"      , "2"})

   /* Acordo ACE43 - Inativo
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=43
               EEI_COD, EEI_VM_DES                                          , EEI_ACCOME
   AAdd(aEEI, {"090"  , 'Anexo III, Capítulo I, artigo 1º, Letra "a"'       , "43"})
   AAdd(aEEI, {"091"  , 'Anexo III, Capítulo I, artigo 1º, Letra "b" - (i)' , "43"})
   AAdd(aEEI, {"092"  , 'Anexo III, Capítulo I, artigo 1º, Letra "b"- (ii)' , "43"})
   AAdd(aEEI, {"093"  , 'Anexo III, Capítulo I, artigo 1º, Letra "b"- (iii)', "43"})
   AAdd(aEEI, {"094"  , 'Anexo III, Capítulo I, artigo 1º, Letra "c"'       , "43"})
   AAdd(aEEI, {"095"  , 'Anexo III, Capítulo I, artigo 1º, Letra "d"'       , "43"}) */

   /* Acordo ACE53
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=53
               EEI_COD, EEI_VM_DES                               , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"096"  , 'Capítulo IV, Artigo IV-5, Letra a, i'   , "53"      , "2"})
   AAdd(aEEI, {"097"  , 'Capítulo IV, Artigo IV-5, Letra a, ii'  , "53"      , "2"})
   AAdd(aEEI, {"098"  , 'Capítulo IV, Artigo IV-5, Letra a, iii' , "53"      , "2"})
   AAdd(aEEI, {"099"  , 'Capítulo IV, Artigo IV-5, Letra a, iv'  , "53"      , "2"})
   AAdd(aEEI, {"100"  , 'Capítulo IV, Artigo IV-5, Letra a, v'   , "53"      , "2"})
   AAdd(aEEI, {"101"  , 'Capítulo IV, Artigo IV-5, Letra a, vi'  , "53"      , "2"})
   AAdd(aEEI, {"102"  , 'Capítulo IV, Artigo IV-5, Letra a, vii' , "53"      , "2"})
   AAdd(aEEI, {"103"  , 'Capítulo IV, Artigo IV-5, Letra a, viii', "53"      , "2"})
   AAdd(aEEI, {"104"  , 'Capítulo IV, Artigo IV-5, Letra a, ix'  , "53"      , "2"})
   AAdd(aEEI, {"105"  , 'Capítulo IV, Artigo IV-5, Letra b'      , "53"      , "2"})
   AAdd(aEEI, {"106"  , 'Capítulo IV, Artigo IV-5, Letra c'      , "53"      , "2"})

   /* Acordo ACE55
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=55
               EEI_COD,  EEI_VM_DES                        , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"107"  , 'Artigo 5º, Parágrafo 1, Letra "a"', "55"      , "2"})
   AAdd(aEEI, {"108"  , 'Artigo 5º, Parágrafo 1, Letra "b"', "55"      , "2"})
   AAdd(aEEI, {"109"  , 'Artigo 5º, Parágrafo 1, Letra "c"', "55"      , "2"})
   AAdd(aEEI, {"110"  , 'Artigo 5º, Parágrafo 1, Letra "d"', "55"      , "2"})
   AAdd(aEEI, {"111"  , 'Artigo 5º, Parágrafo 2'           , "55"      , "2"})
   AAdd(aEEI, {"112"  , 'Artigo 5º, Parágrafo 3'           , "55"      , "2"})
   AAdd(aEEI, {"113"  , 'Artigo 5º, Parágrafo 4'           , "55"      , "2"})
   AAdd(aEEI, {"115"  , 'Artigo 6º, Parágrafo 3'           , "55"      , "2"})
   AAdd(aEEI, {"116"  , 'Artigo 6º, Parágrafo 5'           , "55"      , "2"})
   AAdd(aEEI, {"117"  , 'Artigo 15'                        , "55"      , "2"})
   AAdd(aEEI, {"194"  , 'Artigo 6º, parágrafo 2'           , "55"      , "2"})

   /* Acordo AAP.CE 14.35 
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=AU
               EEI_COD, EEI_VM_DES                                                        , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"165"  , 'XXXV Protocolo adicional ao Acordo de Complementação Econômica' +;
                                                          ' nº 14, Título III, artigo 17.', "AU"      , "2"})
   AAdd(aEEI, {"226"  , 'XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO' +;
                                                                        ' 3º- INCISO b);' , "AU"      , "2"})
   AAdd(aEEI, {"227"  , 'XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO' +;
                                                                        ' 3º- INCISO c);' , "AU"      , "2"})
   AAdd(aEEI, {"228"  , 'XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO' +;
                                                                        ' 3º- INCISO d);' , "AU"      , "2"})
   AAdd(aEEI, {"229"  , 'XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO' +;
                                                                        ' 3º- INCISO e);' , "AU"      , "2"})

   /* Acordo Anexo III
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=AN
               EEI_COD, EEI_VM_DES  , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"125"  , "A"         , "AN"      , "2"})
   AAdd(aEEI, {"126"  , "B"         , "AN"      , "2"})
   AAdd(aEEI, {"127"  , "C"         , "AN"      , "2"})
   AAdd(aEEI, {"128"  , "D"         , "AN"      , "2"})
   AAdd(aEEI, {"129"  , "E"         , "AN"      , "2"})
   AAdd(aEEI, {"130"  , "F"         , "AN"      , "2"})

   /* Acordo GATT
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=GT
               EEI_COD, EEI_VM_DES       , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"131"  , "P"              , "GT"      , "2"})
   AAdd(aEEI, {"132"  , "Y LESS THAN 50%", "GT"      , "2"})
   AAdd(aEEI, {"133"  , "Y LESS THAN 45%", "GT"      , "2"})
   AAdd(aEEI, {"134"  , "Y LESS THAN 40%", "GT"      , "2"})
   AAdd(aEEI, {"135"  , "Y LESS THAN 35%", "GT"      , "2"})
   AAdd(aEEI, {"136"  , "Y LESS THAN 30%", "GT"      , "2"})
   AAdd(aEEI, {"137"  , "Y LESS THAN 25%", "GT"      , "2"})
   AAdd(aEEI, {"138"  , "Y LESS THAN 20%", "GT"      , "2"})
   AAdd(aEEI, {"139"  , "Y LESS THAN 15%", "GT"      , "2"})
   AAdd(aEEI, {"140"  , "Y LESS THAN 10%", "GT"      , "2"})
   AAdd(aEEI, {"141"  , "Y LESS THAN 05%", "GT"      , "2"})

   /* Acordo SGPC
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=SG
               EEI_COD,EEI_VM_DES, EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"142"  , "`A`"    , "SG"      , "2"})
   AAdd(aEEI, {"143"  , "`B` 50%", "SG"      , "2"})
   AAdd(aEEI, {"144"  , "`B` 45%", "SG"      , "2"})
   AAdd(aEEI, {"145"  , "`B` 40%", "SG"      , "2"})
   AAdd(aEEI, {"146"  , "`B` 35%", "SG"      , "2"})
   AAdd(aEEI, {"147"  , "`B` 30%", "SG"      , "2"})
   AAdd(aEEI, {"148"  , "`B` 25%", "SG"      , "2"})
   AAdd(aEEI, {"149"  , "`B` 20%", "SG"      , "2"})
   AAdd(aEEI, {"150"  , "`B` 15%", "SG"      , "2"})
   AAdd(aEEI, {"151"  , "`B` 10%", "SG"      , "2"})
   AAdd(aEEI, {"152"  , "`B` 05%", "SG"      , "2"})
   AAdd(aEEI, {"153"  , "`C` 60%", "SG"      , "2"})
   AAdd(aEEI, {"154"  , "`C` 55%", "SG"      , "2"})
   AAdd(aEEI, {"155"  , "`C` 50%", "SG"      , "2"})
   AAdd(aEEI, {"156"  , "`C` 45%", "SG"      , "2"})
   AAdd(aEEI, {"157"  , "`C` 40%", "SG"      , "2"})
   AAdd(aEEI, {"158"  , "`C` 35%", "SG"      , "2"})
   AAdd(aEEI, {"159"  , "`C` 30%", "SG"      , "2"})
   AAdd(aEEI, {"160"  , "`C` 25%", "SG"      , "2"})
   AAdd(aEEI, {"161"  , "`C` 20%", "SG"      , "2"})
   AAdd(aEEI, {"162"  , "`C` 15%", "SG"      , "2"})
   AAdd(aEEI, {"163"  , "`C` 10%", "SG"      , "2"})
   AAdd(aEEI, {"164"  , "`C` 05%", "SG"      , "2"})
   AAdd(aEEI, {"193"  , "`D`"    , "SG"      , "2"})

   /* Acordo ACE59
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=59
               EEI_COD,  EEI_VM_DES                               , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"172"  , "Anexo IV, Artigo 3, Letra a)"            , "59"      , "2"})
   AAdd(aEEI, {"173"  , "Anexo IV, Artigo 3, Letra b)"            , "59"      , "2"})
   AAdd(aEEI, {"174"  , "Anexo IV, Artigo 3, Letra c)"            , "59"      , "2"})
   AAdd(aEEI, {"175"  , "Anexo IV, Artigo 3, Letra d)"            , "59"      , "2"})
   AAdd(aEEI, {"176"  , "Anexo IV, Artigo 3, Letra e)"            , "59"      , "2"})
   AAdd(aEEI, {"177"  , "Anexo IV, Artigo 3, Letra f)"            , "59"      , "2"})
   AAdd(aEEI, {"178"  , "Anexo IV, Artigo 3, Letra g)"            , "59"      , "2"})
   AAdd(aEEI, {"179"  , "Anexo IV, Artigo 3, Letra h)"            , "59"      , "2"})
   AAdd(aEEI, {"180"  , "Anexo IV, Artigo 3, Letra i)"            , "59"      , "2"})
   AAdd(aEEI, {"181"  , "Anexo IV, Artigo 4, Letra a)"            , "59"      , "2"})
   AAdd(aEEI, {"182"  , "Anexo IV, Artigo 4, Letra b)"            , "59"      , "2"})
   AAdd(aEEI, {"183"  , "Anexo IV, Artigo 4, Letra c)"            , "59"      , "2"})
   AAdd(aEEI, {"184"  , "Anexo IV, Apêndice 2, Artigo 5, Letra a)", "59"      , "2"})
   AAdd(aEEI, {"185"  , "Anexo IV, Apêndice 2, Artigo 5, Letra b)", "59"      , "2"})
   AAdd(aEEI, {"186"  , "Anexo IV, Apêndice 2, Artigo 5, Letra c)", "59"      , "2"})
   AAdd(aEEI, {"187"  , "Anexo IV, Apêndice 2, Artigo 5, Letra d)", "59"      , "2"})
   AAdd(aEEI, {"188"  , "Anexo IV, Apêndice 2, Artigo 2."         , "59"      , "2"})
   AAdd(aEEI, {"189"  , "Anexo IV, Artigo 5, Apêndice 3.4."       , "59"      , "2"})
   AAdd(aEEI, {"190"  , "Anexo IV, Artigo 5, Apêndice 3.5."       , "59"      , "2"})
   AAdd(aEEI, {"191"  , "Anexo IV, Artigo 5, Apêndice 3.6."       , "59"      , "2"})

   /* Acordo ACE62
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=62
               EEI_COD,  EEI_VM_DES                               , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"236"  , "CAPÍTULO III - ARTIGO 4 - INCISO a)"     , "62"      , "2"})
   AAdd(aEEI, {"237"  , "CAPÍTULO III - ARTIGO 4 - INCISO b)"     , "62"      , "2"})
   AAdd(aEEI, {"238"  , "CAPÍTULO III - ARTIGO 4 - INCISO c)"     , "62"      , "2"})
   AAdd(aEEI, {"239"  , "CAPÍTULO III - ARTIGO 4 - INCISO d)"     , "62"      , "2"})
   AAdd(aEEI, {"240"  , "CAPÍTULO III - ARTIGO 4 - INCISO e)"     , "62"      , "2"})
   AAdd(aEEI, {"241"  , "CAPÍTULO III - ARTIGO 4 - INCISO f)"     , "62"      , "2"})
   AAdd(aEEI, {"242"  , "CAPÍTULO III - ARTIGO 4 - INCISO g)"     , "62"      , "2"})

   /* Acordo ACE14 Automotivo
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=A3
               EEI_COD,  EEI_VM_DES                                                                 , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"253"  , "XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO 3º- INCISO c)", "A3"      , "2"})
   AAdd(aEEI, {"255"  , "XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO 3º- INCISO b)", "A3"      , "2"})
   AAdd(aEEI, {"256"  , "XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO 3º- INCISO e)", "A3"      , "2"})
   AAdd(aEEI, {"257"  , "XLIV Protocolo Adicional ao ACE Nº 18, CAPÍTULO III - ARTIGO 3º- INCISO d)", "A3"      , "2"})
   AAdd(aEEI, {"258"  , "Trigésimo Oitavo Protocolo Adicional ao Acordo de Complementação" + ;
                                                        " Econômica nº 14 - Título III - Artigo 16 ", "A3"      , "2"})

   /*  Normas de Origem - ACP-Mercosul-Índia 
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=AC
               EEI_COD,  EEI_VM_DES, EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"264"  , "`A´ "     , "AC"      , "2"})
   AAdd(aEEI, {"265"  , "`B´(05%)" , "AC"      , "2"})
   AAdd(aEEI, {"266"  , "`B´(10%)" , "AC"      , "2"})
   AAdd(aEEI, {"267"  , "`B´(15%)" , "AC"      , "2"})
   AAdd(aEEI, {"268"  , "`B´(20%)" , "AC"      , "2"})
   AAdd(aEEI, {"269"  , "`B´(25%)" , "AC"      , "2"})
   AAdd(aEEI, {"270"  , "`B´(30%)" , "AC"      , "2"})
   AAdd(aEEI, {"271"  , "`B´(35%)" , "AC"      , "2"})
   AAdd(aEEI, {"272"  , "`B´(40%)" , "AC"      , "2"})
   AAdd(aEEI, {"273"  , "`C´(05%)" , "AC"      , "2"})
   AAdd(aEEI, {"274"  , "`C´(10%)" , "AC"      , "2"})
   AAdd(aEEI, {"275"  , "`C´(15%)" , "AC"      , "2"})
   AAdd(aEEI, {"276"  , "`C´(20%)" , "AC"      , "2"})
   AAdd(aEEI, {"277"  , "`C´(25%)" , "AC"      , "2"})
   AAdd(aEEI, {"278"  , "`C´(30%)" , "AC"      , "2"})
   AAdd(aEEI, {"279"  , "`C´(35%)" , "AC"      , "2"})
   AAdd(aEEI, {"280"  , "`C´(40%)" , "AC"      , "2"})
   AAdd(aEEI, {"281"  , "`C´(45%)" , "AC"      , "2"})
   AAdd(aEEI, {"282"  , "`C´(50%)" , "AC"      , "2"})
   AAdd(aEEI, {"283"  , "`C´(55%)" , "AC"      , "2"})
   AAdd(aEEI, {"284"  , "`C´(60%)" , "AC"      , "2"})

   /*  Normas de Origem - AAP.AG/2
      http://www.certificado.fiesp.com.br/ajuda/compl_manual.asp?Acordo=AG
               EEI_COD,  EEI_VM_DES                                                                , EEI_ACCOME, EEI_PROIB */
   AAdd(aEEI, {"243"  , 'Capítulo I, artigo 1º,Letra "a" da Res. 252 (texto consolidado e' +;
                                                             ' ordenado da resolução 78 e afins)'  , "AG"      , "2"})
   AAdd(aEEI, {"244"  , 'Capítulo I, artigo 1º, Letra "b" da Resolução 252 (texto consolidado e ' +;
                                                          'ordenado da resolução 78 e afins)'      , "AG"      , "2"})
   AAdd(aEEI, {"245"  , 'Capítulo I, artigo 1º,Letra "c" da Res. 252 (texto consolidado e' +;
                                                         ' ordenado da resolução 78 e afins)'      , "AG"      , "2"})
   AAdd(aEEI, {"246"  , 'Capítulo I, artigo 1º, Letra "d" da Resolução 252 (texto consolidado' +;
                                                       ' e ordenado da resolução 78 e afins)'      , "AG"      , "2"})
   AAdd(aEEI, {"247"  , 'Capítulo I, artigo 1º, Letra "e" da Resolução 252 (texto consolidado' +;
                                                       ' e ordenado da resolução 78 e afins)'      , "AG"      , "2"})
   AAdd(aEEI, {"248"  , 'Capítulo I, artigo 2º da Resolução 252 (texto consolidado e ordenado' +;
                                                                  ' da resolução 78 e afins)'      , "AG"      , "2"})

   oProcess:SetRegua2(Len(aEEI) + 1)
   oProcess:IncRegua2("Atualizando os registros da tabela EEI")
   
   EEI->(DBSetOrder(1)) //EEI_FILIAL + EEI_COD
   For nCont:= 1 To Len(aEEI)

      oProcess:IncRegua2("Incluindo a norma de origem " + aEEI[nCont][1])

      If !EEI->(DBSeek(xFilial() + AvKey(aEEI[nCont][1], "EEI_COD")))
      
         EEI->(RecLock("EEI", .T.))

         EEI->EEI_FILIAL:= xFilial("EEI") 
         EEI->EEI_COD   := aEEI[nCont][1]
         EEI->EEI_ACCOME:= aEEI[nCont][3]
         EEI->EEI_PROIB := aEEI[nCont][4]
         MSMM(EEI->EEI_DESC, AvSx3("EEI_VM_DES", AV_TAMANHO),, aEEI[nCont][2], 1,,, "EEI", "EEI_DESC")

         EEI->(MsUnlock())

         cTexto += "A norma de origem " + aEEI[nCont][1] + " foi incluída com sucesso" + ENTER
      Else
         EEI->(RecLock("EEI", .F.))
         EEI->EEI_ACCOME:= aEEI[nCont][3]
         EEI->EEI_PROIB := aEEI[nCont][4]
         EEI->(MsUnlock())
         cTexto += "A norma de origem " + aEEI[nCont][1] + " foi atualizada com sucesso" + ENTER
      EndIf
   Next

End Sequence
Return cTexto


/*
Funcao      : AtuSYA()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para atualização da tabela SYA com os códigos dos países conforme a tabela disponibilizada
              pela Fiesp.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 03/12/2009
Revisao     :
Obs.        :
*/

Static Function AtuSYA(oProcess)
Local aSya  := {}
Local cTexto:= ""
Local nCont

Begin Sequence

   /*If (Select("SYA") == 0 .And. !ChkFile("SYA"))
      Break
   EndIf*/

   /* Tabela de países Fiesp
      http://www.certificado.fiesp.com.br/ajuda/Relacao_Paises.asp
              YA_CODGI, YA_CODFIES */
   AAdd(aSya, {"013"  , "011"})
   AAdd(aSya, {"017"  , "013"})
   AAdd(aSya, {"023"  , "014"})
   AAdd(aSya, {"031"  , "040"})
   AAdd(aSya, {"037"  , "015"})
   AAdd(aSya, {"040"  , "016"})
   AAdd(aSya, {"041"  , "017"})
   AAdd(aSya, {"043"  , "018"})
   AAdd(aSya, {"047"  , "019"})
   AAdd(aSya, {"053"  , "020"})
   AAdd(aSya, {"059"  , "021"})
   AAdd(aSya, {"063"  , "002"})
   AAdd(aSya, {"064"  , "022"})
   AAdd(aSya, {"065"  , "023"})
   AAdd(aSya, {"069"  , "024"})
   AAdd(aSya, {"072"  , "025"})
   AAdd(aSya, {"073"  , "026"})
   AAdd(aSya, {"077"  , "027"})
   AAdd(aSya, {"080"  , "028"})
   AAdd(aSya, {"081"  , "029"})
   AAdd(aSya, {"083"  , "030"})
   AAdd(aSya, {"085"  , "031"})
   AAdd(aSya, {"087"  , "032"})
   AAdd(aSya, {"088"  , "033"})
   AAdd(aSya, {"090"  , "035"})
   AAdd(aSya, {"093"  , "151"})
   AAdd(aSya, {"097"  , "009"})
   AAdd(aSya, {"098"  , "036"})
   AAdd(aSya, {"101"  , "037"})
   AAdd(aSya, {"105"  , "001"})
//   AAdd(aSya, {"106"  , ""}) //fretado para o brasil
   AAdd(aSya, {"108"  , "038"})
   AAdd(aSya, {"111"  , "039"})
   AAdd(aSya, {"115"  , "041"})
   AAdd(aSya, {"119"  , "042"})
   AAdd(aSya, {"127"  , "043"})
   AAdd(aSya, {"137"  , "049"})
   AAdd(aSya, {"141"  , "045"})
   AAdd(aSya, {"145"  , "044"})
   AAdd(aSya, {"149"  , "046"})
   AAdd(aSya, {"150"  , "121"})
   AAdd(aSya, {"151"  , "047"})
   AAdd(aSya, {"153"  , "050"})
   AAdd(aSya, {"154"  , "048"})
   AAdd(aSya, {"158"  , "010"})
   AAdd(aSya, {"160"  , "052"})
   AAdd(aSya, {"161"  , "086"})
   AAdd(aSya, {"163"  , "053"})
   AAdd(aSya, {"165"  , "056"})
   AAdd(aSya, {"169"  , "057"})
   AAdd(aSya, {"173"  , "058"})
   AAdd(aSya, {"177"  , "059"})
   AAdd(aSya, {"183"  , "061"})
   AAdd(aSya, {"187"  , "062"})
   AAdd(aSya, {"190"  , "063"})
   AAdd(aSya, {"193"  , "064"})
   AAdd(aSya, {"195"  , "067"})
   AAdd(aSya, {"196"  , "065"})
   AAdd(aSya, {"198"  , "066"})
   AAdd(aSya, {"199"  , "068"})
   AAdd(aSya, {"229"  , "034"})
   AAdd(aSya, {"232"  , "070"})
   AAdd(aSya, {"235"  , "072"})
   AAdd(aSya, {"239"  , "076"})
   AAdd(aSya, {"240"  , "073"})
   AAdd(aSya, {"244"  , "075"})
   AAdd(aSya, {"245"  , "006"})
   AAdd(aSya, {"246"  , "078"})
   AAdd(aSya, {"247"  , "077"})
   AAdd(aSya, {"249"  , "005"})
   AAdd(aSya, {"251"  , "079"})
   AAdd(aSya, {"253"  , "080"})
   AAdd(aSya, {"255"  , "081"})
   AAdd(aSya, {"259"  , "082"})
   AAdd(aSya, {"267"  , "084"})
   AAdd(aSya, {"271"  , "085"})
   AAdd(aSya, {"275"  , "087"})
   AAdd(aSya, {"281"  , "088"})
   AAdd(aSya, {"285"  , "089"})
   AAdd(aSya, {"289"  , "090"})
   AAdd(aSya, {"291"  , "091"})
   AAdd(aSya, {"293"  , "092"})
   AAdd(aSya, {"297"  , "093"})
   AAdd(aSya, {"301"  , "094"})
   AAdd(aSya, {"305"  , "095"})
   AAdd(aSya, {"309"  , "096"})
//   AAdd(aSya, {"310"  , ""}) //BURKINA FASSO - existe outro cadastro como BURKINA FASO
   AAdd(aSya, {"313"  , "097"})
   AAdd(aSya, {"317"  , "098"})
   AAdd(aSya, {"325"  , "100"})
   AAdd(aSya, {"329"  , "101"})
   AAdd(aSya, {"331"  , "103"})
   AAdd(aSya, {"334"  , "102"})
   AAdd(aSya, {"337"  , "099"})
   AAdd(aSya, {"341"  , "104"})
   AAdd(aSya, {"345"  , "105"})
   AAdd(aSya, {"351"  , "106"})
   AAdd(aSya, {"355"  , "107"})
   AAdd(aSya, {"357"  , "108"})
//   AAdd(aSya, {"358"  , ""}) //existe outro cadastro como Iemen apenas
   AAdd(aSya, {"359"  , "143"})
   AAdd(aSya, {"361"  , "110"})
   AAdd(aSya, {"365"  , "111"})
   AAdd(aSya, {"369"  , "113"})
   AAdd(aSya, {"372"  , "112"})
//   AAdd(aSya, {"375"  , ""}) //Irlanda do Norte ou Sul?
   AAdd(aSya, {"379"  , "115"})
   AAdd(aSya, {"383"  , "116"})
   AAdd(aSya, {"386"  , "117"})
   AAdd(aSya, {"388"  , "118"})
   AAdd(aSya, {"391"  , "119"})
   AAdd(aSya, {"396"  , "122"})
   AAdd(aSya, {"399"  , "120"})
   AAdd(aSya, {"403"  , "123"})
   AAdd(aSya, {"411"  , "124"})
   AAdd(aSya, {"420"  , "125"})
   AAdd(aSya, {"423"  , "126"})
   AAdd(aSya, {"426"  , "127"})
   AAdd(aSya, {"427"  , "128"})
   AAdd(aSya, {"431"  , "129"})
   AAdd(aSya, {"434"  , "130"})
   AAdd(aSya, {"438"  , "131"})
   AAdd(aSya, {"440"  , "132"})
   AAdd(aSya, {"442"  , "133"})
   AAdd(aSya, {"445"  , "134"})
   AAdd(aSya, {"447"  , "135"})
   AAdd(aSya, {"449"  , "136"})
   AAdd(aSya, {"450"  , "137"})
   AAdd(aSya, {"452"  , "109"})
   AAdd(aSya, {"455"  , "138"})
   AAdd(aSya, {"458"  , "139"})
   AAdd(aSya, {"461"  , "140"})
   AAdd(aSya, {"464"  , "141"})
   AAdd(aSya, {"467"  , "142"})
   AAdd(aSya, {"472"  , "144"})
   AAdd(aSya, {"474"  , "145"})
   AAdd(aSya, {"476"  , "146"})
   AAdd(aSya, {"477"  , "147"})
   AAdd(aSya, {"485"  , "148"})
   AAdd(aSya, {"488"  , "149"})
   AAdd(aSya, {"490"  , "153"})
   AAdd(aSya, {"493"  , "150"})
   AAdd(aSya, {"494"  , "155"})
   AAdd(aSya, {"495"  , "156"})
   AAdd(aSya, {"497"  , "157"})
   AAdd(aSya, {"499"  , "152"})
   AAdd(aSya, {"501"  , "158"})
   AAdd(aSya, {"505"  , "154"})
   AAdd(aSya, {"507"  , "159"})
   AAdd(aSya, {"508"  , "160"})
   AAdd(aSya, {"511"  , "054"})
   AAdd(aSya, {"517"  , "161"})
   AAdd(aSya, {"521"  , "162"})
   AAdd(aSya, {"525"  , "163"})
   AAdd(aSya, {"528"  , "164"})
   AAdd(aSya, {"531"  , "165"})
   AAdd(aSya, {"535"  , "166"})
   AAdd(aSya, {"538"  , "167"})
   AAdd(aSya, {"542"  , "168"})
   AAdd(aSya, {"545"  , "176"})
   AAdd(aSya, {"548"  , "169"})
   AAdd(aSya, {"551"  , "233"})
   AAdd(aSya, {"556"  , "170"})
   AAdd(aSya, {"566"  , "172"})
   AAdd(aSya, {"573"  , "173"})
   AAdd(aSya, {"575"  , "174"})
   AAdd(aSya, {"576"  , "177"})
   AAdd(aSya, {"580"  , "175"})
   AAdd(aSya, {"583"  , "176"})
   AAdd(aSya, {"586"  , "004"})
   AAdd(aSya, {"589"  , "178"})
   AAdd(aSya, {"593"  , "179"})
   AAdd(aSya, {"599"  , "180"})
   AAdd(aSya, {"603"  , "181"})
   AAdd(aSya, {"607"  , "007"})
   AAdd(aSya, {"611"  , "182"})
   AAdd(aSya, {"623"  , "183"})
   AAdd(aSya, {"625"  , "184"})
   AAdd(aSya, {"628"  , "185"})
   AAdd(aSya, {"640"  , "186"})
   AAdd(aSya, {"647"  , "187"})
   AAdd(aSya, {"660"  , "188"})
   AAdd(aSya, {"665"  , "242"})
   AAdd(aSya, {"670"  , "189"})
   AAdd(aSya, {"675"  , "190"})
   AAdd(aSya, {"676"  , "191"})
   AAdd(aSya, {"677"  , "194"})
   AAdd(aSya, {"678"  , "193"})
   AAdd(aSya, {"685"  , "192"})
   AAdd(aSya, {"687"  , "074"})
   AAdd(aSya, {"690"  , "195"})
   AAdd(aSya, {"691"  , "196"})
   AAdd(aSya, {"695"  , "200"})
   AAdd(aSya, {"697"  , "197"})
   AAdd(aSya, {"700"  , "201"})
   AAdd(aSya, {"705"  , "203"})
   AAdd(aSya, {"710"  , "198"})
   AAdd(aSya, {"715"  , "199"})
   AAdd(aSya, {"720"  , "202"})
   AAdd(aSya, {"728"  , "204"})
   AAdd(aSya, {"731"  , "206"})
   AAdd(aSya, {"735"  , "205"})
   AAdd(aSya, {"741"  , "055"})
   AAdd(aSya, {"744"  , "207"})
   AAdd(aSya, {"748"  , "208"})
   AAdd(aSya, {"750"  , "209"})
   AAdd(aSya, {"754"  , "210"})
   AAdd(aSya, {"756"  , "012"})
   AAdd(aSya, {"759"  , "211"})
   AAdd(aSya, {"764"  , "212"})
   AAdd(aSya, {"767"  , "213"})
   AAdd(aSya, {"770"  , "214"})
   AAdd(aSya, {"772"  , "215"})
   AAdd(aSya, {"776"  , "216"})
   AAdd(aSya, {"780"  , "217"})
   AAdd(aSya, {"782"  , "219"})
   AAdd(aSya, {"783"  , "071"})
   AAdd(aSya, {"788"  , "051"})
//   AAdd(aSya, {"790"  , ""}) //Tchecoslovaquia
   AAdd(aSya, {"791"  , "218"})
   AAdd(aSya, {"795"  , "220"})
   AAdd(aSya, {"800"  , "221"})
   AAdd(aSya, {"805"  , "223"})
   AAdd(aSya, {"810"  , "222"})
   AAdd(aSya, {"815"  , "224"})
   AAdd(aSya, {"820"  , "225"})
   AAdd(aSya, {"823"  , "226"})
   AAdd(aSya, {"824"  , "227"})
   AAdd(aSya, {"827"  , "228"})
   AAdd(aSya, {"828"  , "229"})
   AAdd(aSya, {"831"  , "230"})
   AAdd(aSya, {"833"  , "231"})
   AAdd(aSya, {"840"  , "302"})
   AAdd(aSya, {"845"  , "003"})
   AAdd(aSya, {"847"  , "232"})
   AAdd(aSya, {"848"  , "234"})
   AAdd(aSya, {"850"  , "235"})
   AAdd(aSya, {"858"  , "236"})
   AAdd(aSya, {"863"  , "237"})
   AAdd(aSya, {"866"  , "238"})
   AAdd(aSya, {"870"  , "083"})
   AAdd(aSya, {"873"  , "239"})
   AAdd(aSya, {"875"  , "240"})
   AAdd(aSya, {"888"  , "060"})
   AAdd(aSya, {"890"  , "241"})
   AAdd(aSya, {"895"  , "243"})


   oProcess:SetRegua2(Len(aSya) + 1)
   oProcess:IncRegua2("Atualizando os registros da tabela SYA")

   SYA->(DBSetOrder(1)) //YA_FILIAL + YA_CODGI
   For nCont:= 1 To Len(aSya)

      oProcess:IncRegua2("Incluindo o código Fiesp " + aSya[nCont][2] + " para o país " + aSya[nCont][1])

      If SYA->(DBSeek(xFilial() + AvKey(aSya[nCont][1], "YA_CODGI")))

         SYA->(RecLock("SYA", .F.))
         SYA->YA_CODFIES:= aSya[nCont][2]
         SYA->(MsUnlock())

         cTexto += "O registro " + aSya[nCont][1] + " foi atualizado com a informação " + aSya[nCont][2] +;
                   " referente a tabela Fiesp." + ENTER
      Else
         cTexto += "O registro " + aSya[nCont][1] + " não foi encontrado." + ENTER
      EndIf
   Next

End Sequence
Return cTexto



/*
Funcao      : AtuSXB()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Criação da consulta padrão para retornar o código do acordo comercial.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 09/12/2009
Revisao     :
Obs.        :
*/

Static Function AtuSXB(oProcess)
Local aSXBEstrut:= {},;
      aSXB      := {}
Local cTexto    := ""
Local lInclui
Local nCont,;
      nInc

Begin Sequence

   aSXBEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "X5_DESCENG", "XB_CONTEM"}

   AAdd(aSXB, {"EECE11" ,;                               //Alias
               "1" ,;                                    //Tipo
               "01",;                                    //Sequência
               "DB",;                                    //Coluna
               "Acordo Comercial",;                      //Descrição
               "Acordo Comercial",;                      //Desc. Espanhol
               "Acordo Comercial",;                      //Desc. Inglês
               "E11"})                                   //Contém
             
   AAdd(aSXB, {"EECE11" ,;                               //Alias
               "2" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "01",;                                    //Coluna
               "Acordo Comercial",;                      //Descrição
               "Acordo Comercial",;                      //Desc. Espanhol
               "Acordo Comercial",;                      //Desc. Inglês
               ""})                                      //Contém

   AAdd(aSXB, {"EECE11" ,;                               //Alias
               "4" ,;                                    //Tipo
               "01",;                                    //Sequência 
               "01",;                                    //Coluna
               "Cód. Acord.",;                           //Descrição
               "Cód. Acord.",;                           //Desc. Espanhol
               "Cód. Acord.",;                           //Desc. Inglês
               "E11_CODACO"})                            //Contém

   AAdd(aSXB, {"EECE11" ,;                               //Alias
               "4" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "02",;                                    //Coluna
               "Desc. Acord.",;                          //Descrição
               "Desc. Acord.",;                          //Desc. Espanhol
               "Desc. Acord.",;                          //Desc. Inglês
               "E11_DESRED"})                            //Contém

   AAdd(aSXB, {"EECE11" ,;                               //Alias
               "5" ,;                                    //Tipo  
               "01",;                                    //Sequência 
               "",;                                      //Coluna
               "",;                                      //Descrição
               "",;                                      //Desc. Espanhol
               "",;                                      //Desc. Inglês
               "E11->E11_CODACO"})                       //Contém

                                                                                                                            
   oProcess:SetRegua2(Len(aSXB) + 1)
   oProcess:IncRegua2("Atualizando o dicionário SXB")

   SXB->(DBSetOrder(1))

   For nCont:= 1 To Len(aSXB)

      oProcess:IncRegua2("Atualizando o dicionário SXB")

      lInclui:= !SXB->(DBSeek(AvKey(aSXB[nCont][1], "XB_ALIAS") + AvKey(aSXB[nCont][2], "XB_TIPO") + ;
                              AvKey(aSXB[nCont][3], "XB_SEQ"  ) + AvKey(aSXB[nCont][4], "XB_COLUNA")))

      SXB->(RecLock("SXB", lInclui))

   	  For nInc:= 1 To Len(aSXB[nCont])
         If SXB->(FieldPos(aSXBEstrut[nInc])) > 0 .And. aSXB[nCont][nInc] <> Nil
            SXB->(FieldPut(FieldPos(aSXBEstrut[nInc]), aSXB[nCont][nInc]))
         EndIf
      Next

      SXB->(MsUnlock())

   Next

   If lInclui
      cTexto += "A consulta padrão EECE11 foi incluída com sucesso." + ENTER
   Else
      cTexto += "A consulta padrão EECE11 foi atualizada com sucesso." + ENTER
   EndIf 

End Sequence

Return cTexto


/*
Funcao      : AtuEXN ()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Inclusão do relacionamento entre os acordos comerciais e os países - tabela EXN
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 11/12/2009
Revisao     :
Obs.        :
*/

Static Function AtuEXN(oProcess)
Local cTexto := "" 
Local lInclui, nInc, nCont, aEXN:= {}
Local cRegua2a:= "Incluindo dados na tabela EXN - registro ",;
      cRegua2b:= "Atualizando dados na tabela EXN - registro "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}

/* Fontes (11/12/2009):
   http://www.desenvolvimento.gov.br/sitio/interna/interna.php?area=5&menu=405
   http://www.certificado.fiesp.com.br/ajuda/Acordos.asp
   http://www.aladi.org/nsfaladi/temasacdos.nsf/b83c6b854d6de75c0325767a004ef369/7728948d98fd16d00325706c00642de1?OpenDocument */

Begin Sequence

   /*If (Select("EXN") == 0 .And. !ChkFile("EXN"))
      Break
   EndIf*/

   //    EXN_ACORDO, EXN_PAIS
   //PT
   AAdd(aEXN, {"PT", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"PT", "097"}) //	BOLIVIA                  
   AAdd(aEXN, {"PT", "158"}) //	CHILE                    
   AAdd(aEXN, {"PT", "169"}) //	COLOMBIA                 
   AAdd(aEXN, {"PT", "199"}) //	CUBA                     
   AAdd(aEXN, {"PT", "239"}) //	EQUADOR                  
   AAdd(aEXN, {"PT", "493"}) //	MEXICO                   
   AAdd(aEXN, {"PT", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"PT", "589"}) //	PERU                     
   AAdd(aEXN, {"PT", "845"}) //	URUGUAI                  
   AAdd(aEXN, {"PT", "850"}) //	VENEZUELA                
   //AG
   AAdd(aEXN, {"AG", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"AG", "097"}) //	BOLIVIA                  
   AAdd(aEXN, {"AG", "105"}) //	BRASIL                   
   AAdd(aEXN, {"AG", "158"}) //	CHILE                    
   AAdd(aEXN, {"AG", "169"}) //	COLOMBIA                 
   AAdd(aEXN, {"AG", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"AG", "589"}) //	PERU                     
   AAdd(aEXN, {"AG", "845"}) //	URUGUAI                  
   //38
   AAdd(aEXN, {"38", "105"}) //	BRASIL                   
   AAdd(aEXN, {"38", "337"}) //	GUIANA                   
   //AC
   AAdd(aEXN, {"AC", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"AC", "361"}) //	INDIA                    
   AAdd(aEXN, {"AC", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"AC", "845"}) //	URUGUAI                  
   //U2
   AAdd(aEXN, {"U2", "105"}) //	BRASIL                   
   AAdd(aEXN, {"U2", "845"}) //	URUGUAI                  
   //14
   AAdd(aEXN, {"14", "063"}) //	ARGENTINA                
   //A3
   AAdd(aEXN, {"A3", "063"}) //	ARGENTINA                
   //35
   AAdd(aEXN, {"35", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"35", "158"}) //	CHILE                    
   AAdd(aEXN, {"35", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"35", "845"}) //	URUGUAI                  
   //36
   AAdd(aEXN, {"36", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"36", "097"}) //	BOLIVIA                  
   AAdd(aEXN, {"36", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"36", "845"}) //	URUGUAI                  
   //43
   AAdd(aEXN, {"43", "199"}) //	CUBA                     
   //53
   AAdd(aEXN, {"53", "493"}) //	MEXICO                   
   //55
   AAdd(aEXN, {"55", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"55", "493"}) //	MEXICO                   
   AAdd(aEXN, {"55", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"55", "845"}) //	URUGUAI                  
   //59
   AAdd(aEXN, {"59", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"59", "169"}) //	COLOMBIA                 
   AAdd(aEXN, {"59", "239"}) //	EQUADOR                  
   AAdd(aEXN, {"59", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"59", "845"}) //	URUGUAI                  
   AAdd(aEXN, {"59", "850"}) //	VENEZUELA                
   //18
   AAdd(aEXN, {"18", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"18", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"18", "845"}) //	URUGUAI                  
   //39
   AAdd(aEXN, {"39", "589"}) //	PERU                     
   //58
   AAdd(aEXN, {"58", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"58", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"58", "589"}) //	PERU                     
   AAdd(aEXN, {"58", "845"}) //	URUGUAI                  
   //62
   AAdd(aEXN, {"62", "063"}) //	ARGENTINA                
   AAdd(aEXN, {"62", "199"}) //	CUBA                     
   AAdd(aEXN, {"62", "586"}) //	PARAGUAI                 
   AAdd(aEXN, {"62", "845"}) //	URUGUAI                  
   //CP
   AAdd(aEXN, {"CP", "589"}) //	PERU                     

   oProcess:SetRegua2(Len(aEXN) + 1)
   oProcess:IncRegua2("Atualizando os registros da tabela E11")

   EXN->(DBSetOrder(2)) //EXN_FILIAL + EXN_ACORDO + EXN_PAIS

   For nInc:= 1 To Len(aEXN)

      lInclui:= !EXN->(DBSeek(xFilial("EXN") + AvKey(aEXN[nInc][1], "EXN_ACORDO") +;
                              AvKey(aEXN[nInc][2], "EXN_PAIS")))

      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aEXN[nInc][1]) + " - " + AllTrim(aEXN[nInc][2]))

      EXN->(RecLock("EXN", lInclui))

      EXN->EXN_ACORDO:= aEXN[nInc][1]
      EXN->EXN_PAIS  := aEXN[nInc][2]

      EXN->(MsUnlock())

      If lInclui
         cTexto += "Registro incluido com sucesso: acordo comercial " + aEXN[nInc][1] + " país " + aEXN[nInc][2] + ENTER
      Else
         cTexto += "Registro atualizado com sucesso: acordo comercial " + aEXN[nInc][1] + " país " + aEXN[nInc][2] + ENTER
      EndIf
   Next

End Sequence
Return cTexto 


*---------------------------*
Static Function AtuMenuFIESP()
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
   
   
   cModulo := "sigaeec" //Exportação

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
   AAdd(aNewMenu,TA2+'<Title lang="pt">Fiesp</Title>')
   AAdd(aNewMenu,TA2+'<Title lang="es">Fiesp</Title>') 
   AAdd(aNewMenu,TA2+'<Title lang="en">Fiesp</Title>')
   
   /******    Submenu Integração COOL    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Integração COOL</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="es">Integração COOL</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="en">Integração COOL</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECEI100</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>E09</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   AAdd(aNewMenu,TA1+'</Menu>')
   AddMenu(@aMenu,"<Function>EECEI100</Function>","<Function>EECSI40A</Function>",aNewMenu,@cRet,"Fiesp") 
   
   aNewMenu := {}
   
   /******    Submenu Declaração de Produtos    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Declaração de Produtos</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="es">Declaração de Produtos</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="en">Declaração de Produtos</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECEI101</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>E10</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   AddMenu(@aMenu,"<Function>EECEI101</Function>","<Function>EECAC170A</Function>",aNewMenu,@cRet,"Declaração de Produtos",.F.) 
   
   aNewMenu := {}
   
   /******    Submenu Acordo Comercial    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Acordo Comercial</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="es">Acordo Comercial</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="en">Acordo Comercial</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECEI102</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>E11</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   AddMenu(@aMenu,"<Function>EECEI102</Function>","<Function>EICTC210</Function>",aNewMenu,@cRet,"Acordo Comercial",.F.) 
   
   
   aNewMenu := {}
   
   /******    Submenu Estruturas    ******/
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Estruturas</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="es">Estructuras</Title>')
   AAdd(aNewMenu,TAB + '<Title lang="en">Structures</Title>')
   AAdd(aNewMenu,TAB + '<Function>EDCES400</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>SG1</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   AddMenu(@aMenu,"<Function>EDCES400</Function>","<Function>EECEI101</Function>",aNewMenu,@cRet,"Estruturas",.F.)
   
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   FClose(hFile2)  
                                               	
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

*===========================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr,lMenu)
*============================================================================*
Local nPos, i, cMenu:= ""  
Default lMenu := .T.

Begin Sequence

   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      If nPos > 0 
         If lMenu
            cMenu:="</MENU>"
         Else
            cMenu:="</MENUITEM>"
         EndIf
         While nPos <= Len(aMenu) .And. !( cMenu $ Upper(aMenu[nPos]))
            ++nPos
         EndDo
         For i := 1 To Len(aNewMenu)
            aAdd(aMenu, Nil)
            aIns(aMenu, nPos+i)
            aMenu[nPos+i] := aNewMenu[i]
         Next
         cRet += "Atualizado o menu: " + cDescr + ENTER
      Else
         cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
         cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
      EndIf
   EndIf

End Sequence

Return 
