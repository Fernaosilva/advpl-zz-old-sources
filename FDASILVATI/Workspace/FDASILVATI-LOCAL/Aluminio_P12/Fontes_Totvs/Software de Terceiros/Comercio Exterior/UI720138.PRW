#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UI720138()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Inclusão no novo campo nos itens da S.I., para utilização na ordenação dos mesmos
Autor       : Caio César Henrique
Data/Hora   : 22/07/2009
Revisao     :
Obs.        :
*/

User Function UI720138()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet := Nil  //uso interno
Private aArqUpd := {"SW1"}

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
Local nX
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
         nModulo := 17 //SIGAEIC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nCont,2] + ENTER //Empresa[2]
         cLog += AtuSX3(oProcess)
         cLog += ENTER             
         
            __SetX31Mode(.F.)
			   For nX := 1 To Len(aArqUpd)
			      IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			         If Select(aArqUpd[nx])>0
					    dbSelecTArea(aArqUpd[nx])
					    dbCloseArea()
				     EndIf
				     X31UpdTable(aArqUpd[nx])
				     If __GetX31Error()
					    Alert(__GetX31Trace())
				        Aviso("Atencao","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+;
				        aArqUpd[nx] +;
					    ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2) 
					     
				        cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
			         EndIf
   			   Next nX
         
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
Local nLastRec := 0
Local nOrdem, nOrd   := 0
Local nFim           := 0 


Begin Sequence
   
  /* DbSelectArea("SX2")   
   SX2->(DbSetOrder(1))
     If SX2->(DbSeek(Avkey("SW1","X2_CHAVE")))   
        SX3->(DbSetOrder(1))
        If SX3->(DbSeek(AvKey("SW1","X3_ARQUIVO")))
           Do While SX3->(!EOF()) .and. SX3->X3_ARQUIVO == "SW1" 
              nLastRec := nLastRec + 1
              SX3->(DbSkip())
           EndDo         
        EndIf   
     EndIf 
  */
      
SX3->(DBSetOrder(2))
If SX3->(DBSeek("W1_POSIT"))
   RecLock("SX3",.F.)
   SX3->(DBDELETE())
   MSUNLOCK()
EndIf 
SX3->(DBSetOrder(1))
SX3->( AvSeekLast("SW1") )
nFim :=Val(Sx3->X3_ORDEM)
SX3->(DBSetOrder(2))
SX3->(DBSeek("W1_COD_I"))
nOrd := Val(SX3->X3_ORDEM) 
nLastRec := nOrd
SX3->(DBSetOrder(1))
SX3->(DBSeek("SW1"+STUFF(ALLTRIM(STR(NORD)),0,0,"0")))
   For nOrdem:= nOrd+1 to nFim+1
      SX3->(RECLOCK("SX3",.F.))
      SX3->X3_ORDEM := If(nOrdem<10,STUFF(ALLTRIM(STR(nOrdem)),0,0,"0"),Alltrim(Str(nOrdem)))
      SX3->(MSUNLOCK())
      SX3->(DBSKIP())
   Next nOrdem 
   
      SX3->(DBSetOrder(2))
   
      If SX3->(DBSeek("W1_FABR"))
         cReserv:= SX3->X3_RESERV
         cUsado:= SX3->X3_USADO
      EndIf   
   
      
   
   //        "X3_ARQUIVO" ,"X3_ORDEM"                           ,"X3_CAMPO" ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"          ,"X3_TITSPA"          ,"X3_TITENG"      ,"X3_DESCRIC"                        ,"X3_DESCSPA"                        ,"X3_DESCENG"                   ,"X3_PICTURE"   ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"      ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                               ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                           ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"SW1"        ,STUFF(ALLTRIM(STR(NLASTREC)),0,0,"0"),"W1_POSIT" ,"C"       ,4            ,0            ,"Posicao Item"       ,"Posicao Item"       ,"Posicao Item"   , "Posicao Item SI"                  ,"Posicao Item SI"                   ,"Posicao Item SI"              , "@!"          ,""          ,cUsado    ,"SI400NUMPOITEM()",""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"V"          ,"R"          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   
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
