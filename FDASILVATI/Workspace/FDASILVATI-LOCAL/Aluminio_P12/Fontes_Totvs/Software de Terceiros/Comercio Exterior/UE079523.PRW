#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE079523()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização da tabela EEA com o registro dos novos certificados de origem.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 14/10/2009
Revisao     :
Obs.        :
*/
User Function UE079523()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet  := Nil //uso interno
Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
         oProcess := MsNewProcess():New({|| UpdFiliais(oProcess) }, "Aguarde...", "Executando atualização", .F.)

      Activate Window oMainWnd On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf

End Sequence

Return Nil

/*
Funcao      : UpdFiliais(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : 
Autor       : 
Data/Hora   : 
*/

Static Function UpdFiliais(oProcess)
Local cLog:= ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nFilial
Private aSM0:= {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
  	     If AScan(aSM0, {|x| x[2] + x[3] == SM0->M0_CODIGO + SM0->M0_CODFIL}) == 0
			AAdd(aSM0, SM0->({RecNo(), M0_CODIGO, M0_CODFIL}))
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
	  
      oProcess:SetRegua2(Len(aSM0) + 1)
      oProcess:IncRegua2("Atualizando a tabela EEA")      
            
      For nFilial:= 1 To Len(aSM0)

         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nFilial][2])
         oProcess:IncRegua2("Atualizando a tabela EEA na filial " + aSM0[nFilial][3])

         SM0->(DBGoTo(aSM0[nFilial][1]))

         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/ filial informada
         nModulo:= 29 //SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
         cLog += AtuEEA(nFilial, oProcess)

         cLog += ENTER

         RpcClearEnv()
         
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(, .F.) + ".log", cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5, 12
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
         @ 5,5 Get oMemo  Var cLog MEMO When .F. Size 200,145 Of oDlg Pixel
         oMemo:bRClicked:= {||AllwaysTrue()}
         oMemo:oFont:= oFont
   
         Define SButton From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel
         Define SButton From 153,145 Type 13 Action (cFile:=cGetFile(cMask, ""), If(cFile = "", .T., MemoWrite(cFile, cLog))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
   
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
Funcao      : AtuEEA()
Parametros  : nFilial
Retorno     : cLog: Log com as atualizações realizadas
Objetivos   : Atualização da tabela EEA com o registro dos novos certificados de origem.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 14/10/2009
Revisao     :
Obs.        :
*/

Static Function AtuEEA(nFilial)
Local cLog := ""
Local cTexto:= ""

Begin Sequence

   


   cTexto:= "Certificado de Origem Brasil/ México ACE53 V5.0"

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA
   
   If EEA->(DBSeek(xFilial() + AVKey("A-143", "EEA_COD") + AVKey("2-Documento", "EEA_TIPDOC")))
      
      cLog += "O documento A-143 já existe para a empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
   Else
      EEA->(RecLock("EEA", .T.))
      EEA->EEA_COD   := "A-143"
      EEA->EEA_FASE  := "3" //Embarque
      EEA->EEA_TIPDOC:= "2-Documento"
      EEA->EEA_TITULO:= "C.O. Brasil/ Mexico (FIEP - COM LAYOUT)"
      EEA->EEA_CLADOC:= "4-Certificado de Origem"
      EEA->EEA_IDIOMA:= "INGLES-INGLES"
      EEA->EEA_ARQUIV:= "PEM80.RPT"
      EEA->EEA_RDMAKE:= 'EXECBLOCK("EECPEM80", .F., .F.)'
      MSMM(EEA->EEA_CODMEM,,, cTexto, INCMEMO,,,"EEA", "EEA_CODMEM")
      EEA->(MsUnlock())

      cLog += "Documento A-143 incluído para a empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
   EndIf                                                  
      
   *-------------------------------------------------------------------------*
     /* DFS - Alteração do conteúdo do campo EEA_ATIVO para 2 = Bloqueado */  
   *-------------------------------------------------------------------------*
    
      
   If EEA->(DBSeek(xFilial() + AVKey("A-110", "EEA_COD"))) //C.O. CHILE (FIEP) (COM LAYOUT)           
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-110" + ENTER                                       
   Endif   
      
   If EEA->(DBSeek(xFilial() + AVKey("A-111", "EEA_COD"))) //C.O. BOLIVIA (FIEP) (COM LAYOUT)     
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-111" + ENTER                                   
   Endif   
   
   If EEA->(DBSeek(xFilial() + AVKey("A-112", "EEA_COD"))) //C.O. ALADI (FIEP) (COM LAYOUT)
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-112" + ENTER                                    
   Endif                                         
      
   If EEA->(DBSeek(xFilial() + AVKey("A-116", "EEA_COD"))) //C.O. MERCOSUL (FIEP) (COM LAYOUT)
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_ATIVO := "2"   
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-116" + ENTER   
   Endif     
   
   *------------------------------------------------------------------------*
      /* DFS - Alteração do conteúdo dos campos EEA_CLADOC e EEA_IDIOMA */
   *------------------------------------------------------------------------*
   
   If EEA->(DBSeek(xFilial() + AVKey("A-130", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-130" + ENTER   
   Endif     
   
   If EEA->(DBSeek(xFilial() + AVKey("A-131", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-131" + ENTER   
   Endif     

   If EEA->(DBSeek(xFilial() + AVKey("A-132", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-132" + ENTER   
   Endif
   
   If EEA->(DBSeek(xFilial() + AVKey("A-133", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-133" + ENTER   
   Endif
      
   If EEA->(DBSeek(xFilial() + AVKey("A-134", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"   
      EEA->EEA_IDIOMA := "INGLES-INGLES"            
      EEA->EEA_TITULO := "C.O MERCOSUL COM. ANDINA - FIEP (COM LAYOUT)"                     
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-134" + ENTER   
   Endif                                     
   
   If EEA->(DBSeek(xFilial() + AVKey("A-135", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-135" + ENTER   
   Endif                                               
   
   If EEA->(DBSeek(xFilial() + AVKey("A-136", "EEA_COD"))) 
      EEA->(RecLock("EEA", .F.))
      EEA->EEA_CLADOC := "4-Certificado de Origem"
      EEA->EEA_IDIOMA := "INGLES-INGLES"                                    
      EEA->(MsUnlock())
      cLog += "Atualização efetuada no documento A-136" + ENTER   
   Endif            
   
End Sequence

Return cLog