#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UI720138()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Inclusão no novo campo peso líquido no PO
Autor       : Caio César Henrique
Data/Hora   : 22/07/2009
Revisao     : Raphael Rodrigues Ventura - 05/12/2012 - Criação de Boletim Tecnico (Versão M11)
Obs.        :
*/

User Function UI720027()
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
//Private aArqUpd	 := {"SW6","SW8","SWN","EIX"}
Private aArqUpd	 := {"SW3"}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Deleted On

   lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos dicionários e da Base de Dados antes da atualização, para eventuais falhas de atualização.", "Atenção")
   lEmpenho	:= .F.
   lAtuMnu		:= .F.
   /*WFS 18/11/2008
   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
   */
   
   If lHistorico
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
         oProcess := MsNewProcess():New({|| UPDEmpresas(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf
   
End Sequence
	   
Return

/*
Funcao      : UpdEmpresas(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : 
Autor       : 
Data/Hora   : 
*/

Static Function UpdEmpresas(oProcess)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

Begin Sequence
   ProcRegua(1)
   IncProc("Verificando integridade dos dicionários....")
   If ( lOpen := MyOpenSm0Ex() )

      dbSelectArea("SM0")
	  dbGotop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		 EndIf			
		 dbSkip()
	  EndDo	
      
	  oProcess:SetRegua1(Len(aRecnoSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)             
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
		     oProcess:IncRegua1("Atualizando a empresa " + SM0->M0_CODIGO + " " + SM0->M0_NOME ) //Empresa[2] + Filial[3]	     
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 nModulo := 17 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 //ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 //IncProc("Analisando Dicionario de Dados...")
             cTexto += AtuSX3(oProcess)
			 oProcess:SetRegua2(Len(aArqUpd)+1)
 			 //ProcRegua(Len(aArqUpd))
			 __SetX31Mode(.F.)
			 For nX := 1 To Len(aArqUpd)
			     //IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			     oProcess:IncRegua2("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				 If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				 EndIf
				 X31UpdTable(aArqUpd[nx])
				 If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				 EndIf
			 Next nX		
			 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
			Define MsDialog oDlg Title "Atualizacao concluida." From 3,0 to 340,417 Pixel

			@ 5,5 Get oMemo  Var cTexto MEMO Size 200,145 Of oDlg Pixel
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont

			Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
			Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			Activate MsDialog oDlg Center	
		 EndIf 
		
	  EndIf
		
   EndIf 	
End Sequence

Return(.T.)

/*
Funcao      : OpenSM0Ex
Parametros  : 
Retorno     : lOpen
Objetivos   : Abertura da tabela SM0 (SigaMat)
Autor       : 
Data/Hora   : 09/10/2008
*/

Static Function MyOpenSM0Ex()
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

Begin Sequence
   
   DbSelectArea("SX2")   
   SX2->(DbSetOrder(1))
     If SX2->(DbSeek(Avkey("SW3","X2_CHAVE")))   
        SX3->(DbSetOrder(1))
        If SX3->(DbSeek(AvKey("SW3","X3_ARQUIVO")))
           Do While SX3->(!EOF()) .and. SX3->X3_ARQUIVO == "SW3" 
              nLastRec := nLastRec + 1
              SX3->(DbSkip())
           EndDo         
        EndIf   
     EndIf 

     SX3->(DBSetOrder(2))
   
      If SX3->(DBSeek("W3_POSICAO"))
         cReserv:= SX3->X3_RESERV   
      EndIf   
      If SX3->(DBSeek("W3_PO_NUM"))   
         cUsado:= SX3->X3_USADO
      EndIf   
   
   //         "X3_ARQUIVO" ,"X3_ORDEM"                ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"          ,"X3_TITSPA"          ,"X3_TITENG"           ,"X3_DESCRIC"        ,"X3_DESCSPA"               ,"X3_DESCENG"                     ,"X3_PICTURE"         ,"X3_VALID"  ,"X3_USADO","X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV","X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                              ,"X3_CBOXSPA"                                             ,"X3_CBOXENG"                                           ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX,{"SW3"         ,Alltrim(Str(nLastRec + 1)),"W3_PESOL "  ,"N"       ,13           ,6            ,"Peso Liq Uni"       ,"Peso Liq Uni"       , "Peso Liq Uni"       ,"Peso Liquido Unit" ,"Peso Liquido Unit"        ,"Peso Liquido Unit"              , "@E 999,999.999999" ,""          ,cUsado    ,""               ,""      ,1          ,cReserv    ,""         ,""           ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                                                      ,""                                                       ,""                                                     ,""           ,""        ,""          ,""          ,""             ,""      ,""          ,""         ,""         ,""          ,""         ,""       })
   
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