#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE080265()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação de campos e índice na tabela EYY, de modo a adaptar a rotina de notas
              fiscais de remessa com fim específico de exportação ao convênio ICMS 84/2009.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 28/01/2010
Revisao     :
Obs.        :
*/
User Function UE080265()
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
Local aArqUpd:= {"EYY"}
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
      While SM0->(!Eof())
  	     If AScan(aSM0, {|x| x[2] == SM0->M0_CODIGO}) == 0
            AAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
         EndIf
		 SM0->(DBSkip())
	  EndDo

	  oProcess:SetRegua1(Len(aSM0))
	  oProcess:IncRegua1("Atualizando...")
   
      For nCont := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont,2]) //Empresa[2]
         SM0->(DBGoTo(aSM0[nCont][1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando as funções para atualização dos dicionários
         cLog += "Update para a Empresa " + aSM0[nCont][2] + ENTER //Empresa[2]
         cLog += AtuSIX(oProcess)
         cLog += AtuSx3(oProcess)

         //Atualização da estrutura da tabela
         oProcess:SetRegua2(Len(aArqUpd))
         oProcess:IncRegua2("Atualizando a estrutura das tabelas")
         __SetX31Mode(.F.)
         For nCont2:= 1 To Len(aArqUpd)

            oProcess:IncRegua2("Atualizando a estrutura da tabela " + aArqUpd[nCont2])  //TDF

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
      Next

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

   SX3->(DBSeek("EYY_PREEMB"))
   cUsado := SX3->X3_USADO
   cReserv:= SX3->X3_RESERV

   //        "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"         ,"X3_DESCENG"         ,X3_PICTURE" ,"X3_VALID"                   ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"EYY"        ,"11"       ,"EYY_PEDIDO" ,"C"       ,20           ,0            ,"Pedido Exp." ,"Pedido Exp." ,"Pedido Exp." , "Pedido Exportação"  , "Pedido Exportação" , "Pedido Exportação" , ""         ,"AE110ValNfRem('EYY_PEDIDO')",cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EYY"        ,"12"       ,"EYY_SEQUEN" ,"C"       ,6            ,0            ,"Seq. Pedido" ,"Seq. Pedido" ,"Seq. Pedido" , "Sequencia do pedido","Sequencia do pedido","Sequencia do pedido", ""         ,"AE110ValNfRem('EYY_SEQUEN')",cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
   AAdd(aSX,{"EYY"        ,"13"       ,"EYY_FASE"   ,"C"       ,1            ,0            ,"Fase"        ,"Fase"        ,"Fase"        , "Fase que gerou."    ,"Fase que gerou."    ,"Fase que gerou."    , "@!"       ,""                           ,cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""          ,""          ,""           ,""        ,""          ,""          ,""             ,"N"     ,""          ,""         ,""         ,""          ,""         ,""       })
/*   //Help
   AAdd(aHelp,{"EYY", {"Código da unidade de medida na tabela de"," certificados de origem Fiesp (http://","www.certificado.fiesp.com.br/ajuda/","Unidades.asp)"}})*/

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
Funcao      : AtuSIX (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para a criação de índices
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 20/01/2010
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
   cDesc:= "Pedido"
   AAdd(aSX, {"EYY"    ,"2"     ,"EYY_FILIAL + EYY_PEDIDO"                          ,cDesc         ,cDesc         ,cDesc         ,"S"      ,""   ,""         ,"S"       })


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
