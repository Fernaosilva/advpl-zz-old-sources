#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE_NFD()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Função para criação da tabela EXD, seus campos índices.
              Atualização do campo EEM_TIPONF.
              Atualizações para necessárias para os tratamentos de nota fiscal de 
              devolução quando usado o fluxo alternativo de integração do SigaEEC
              com o faturamento (EECFLAGS("INTEMB"))
Autor       : Wilsimar Fabrício da Silva
Data        : Julho/2009
Revisao     :
Obs.        :
*/
User Function UE_NFD()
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
Local nCont:= 0
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO}) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
   
      For nCont := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont,2]) //Empresa[2]
         SM0->(DBGoTo(aSM0[nCont,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nCont,2] + ENTER //Empresa[2]
         cLog += AtuSIX(oProcess)
         cLog += AtuSX2(oProcess)
         cLog += AtuSX3(oProcess)
         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO When .F. Size 200,145 Of oDlg Pixel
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
Objetivos   : Função para criação de índices
Autor       : 
Data/Hora   : 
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

   //           "INDICE" ,"ORDEM" ,"CHAVE"                                                                     ,"DESCRICAO"   ,"DESCSPA"     ,"DESCENG"     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   cDesc:= "Embarque+Sequencia+Item+Pedido+ItemPV"
   Aadd(aSX, {"EXD"    ,"1"     ,"EXD_FILIAL + EXD_PREEMB + EXD_SEQEMB + EXD_ITEM + EXD_PEDFAT + EXD_ITEMPV" ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,""        })

   cDesc:= "Embarque+Pedido
   Aadd(aSX, {"EXD"    ,"2"     ,"EXD_FILIAL + EXD_PREEMB + EXD_PEDFAT                                     " ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,""        })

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
Funcao      : AtuSX2(oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação de tabelas
Autor       : 
Data/Hora   : 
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

   cDesc:= "Pedidos de vendas adicionais"  
   //         "X2_CHAVE","X2_PATH","X2_ARQUIVO"                 ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                                                  ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX,{"EXD"     ,"\DATA\" ,"EXD" + SM0->M0_CODIGO + "0" ,cDesc                      ,cDesc                      ,cDesc                      ,""          ,"E"       ,0          ,""       ,"EXD_FILIAL + EXD_PREEMB + EXD_SEQEMB + EXD_ITEM + EXD_PEDFAT + EXD_ITEMPV" ,"N"       , 29         })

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
         SX2->(FieldPut(nCont2, aSX[nCont][nCont2]))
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
Funcao      : AtuSX3(oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação de campos
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
Local aSX:= {}
Local cTexto := "",;
      cReserv:= "",;
      cUsado:= ""
Local nCont,;
      nCont2
Local lInclui
Local cRegua2a:= "Criando o campo ",;
      cRegua2b:= "Atualizando o campo "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}


Begin Sequence

   SX3->(DBSetOrder(2))
   
   If EEC->(DBSeek("EEC_FILIAL"))
      cReserv:= SX3->X3_RESERV
      cUsado:= SX3->X3_USADO
   EndIf

   //         "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"          ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                           ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"EXD"        ,"01"       ,"EXD_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial do Sistema"   , "Filial"                  ,"Filial"                   ,"Filial"              , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"02"       ,"EXD_PREEMB" ,"C"       ,20           ,0            ,"Prep.Embarq." ,"Prep.Embarq." ,"Ship.Prepar."        , "Preparacao embarque"     ,"Preparacion embarque"     ,"Shipment Preparation", ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"03"       ,"EXD_SEQEMB" ,"C"       ,6            ,0            ,"Seq.Embarq."  ,"Sec.Embarq."  ,"Shipment Seq"        , "Ordem de embarque"       ,"Orden del embarque"       ,"Shipment Order"      , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"04"       ,"EXD_ITEM"   ,"C"       ,6            ,0            ,"Item"         ,"item"         ,"Item"                , "Item"                    ,"Item"                     ,"Item"                , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"05"       ,"EXD_PEDFAT" ,"C"       ,6            ,0            ,"Num. Pedido"  ,"Nro Pedido"   ,"Order Number"        , "Numero do Pedido"        ,"Numero del Pedido"        ,"Order Number"        , ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EXD"        ,"06"       ,"EXD_ITEMPV" ,"C"       ,2            ,0            ,"Item do PV"   ,"Item do PV"   ,"Item do PV"          , "Numero do Item no Pedido","Numero del Item del Pedid","Item Number in Order", ""          ,""          ,cUsado    ,""               ,""      ,0          ,cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })

   AAdd(aSX,{"EEM"        ,           ,"EEM_TIPONF" ,          ,             ,             ,               ,               ,                      ,                           ,                           ,                      ,             ,            ,          ,                 ,        ,           ,           ,           ,             ,            ,            ,            ,            ,            ,            ,"1=Saida;2=Complementar;3=Credito;4=Despesa;5=Devolução","1=Salida;2=Complementar;3=Credito;4=Despesa;5=Devolução","1=Outflow;2=Complement;3=Credit;4=Despesa;5=Devolução",             ,          ,            ,            ,               ,        ,            ,           ,           ,            ,           ,         })

   oProcess:SetRegua2(Len(aSX))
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
      
      SX3->(MsUnlock())

      If lInclui
         cTexto += "Campo incluído com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Campo atualizado com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next

End Sequence
Return cTexto