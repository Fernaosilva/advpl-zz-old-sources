#Include "Fileio.ch"
#Include "Average.ch"                          
#Define ENTER CHR(10)+CHR(13)
/*
Funcao      : UI711919()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Acerto dos campos WB_PARCELA e WB_NUMDUP
Autor       : Caio César Henrique
Data/Hora   : 31/10/08 16:00
Revisao     :
Obs.        :
*/

User Function UI711919()

Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno                  
Private lRet := .F.

Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
         oProcess := MsNewProcess():New({|| UpdFiliais(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf

End Sequence

Return Nil

/*
Funcao      : UpdFiliais(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : Atualização das consultas padrão no SXB
              Atualiza todas as filiais da Empresa
Autor       : 
Data/Hora   : 13/10/2008
*/

Static Function UpdFiliais(oProcess)
Local cLog := "", cEmpresa := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nFilial
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex() 
	  SM0->(DbGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2]+x[3] == SM0->M0_CODIGO+SM0->M0_FILIAL }) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO, M0_FILIAL}))
		 EndIf
		 SM0->(DbSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
   
      For nFilial := 1 To Len(aSM0)
         If lRet <> .T.
            oProcess:IncRegua1("Atualizando a empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] ) //Empresa[2] + Filial[3]
            SM0->(DbGoTo(aSM0[nFilial,1]))
            RpcSetType(2)
            RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
            nModulo := 17 //SIGAEIC
         
            cLog += "Update para a Empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] + ENTER //Empresa[2] + Filial[3]
            If cEmpresa <> aSM0[nFilial,2] 
               cLog += AtuSX3(oProcess)
            Else
               cLog += "Não há atualização para esta Empresa/ Filial" + ENTER
            EndIf
            cLog += ENTER

            RpcClearEnv()
            If !OpenSm0Ex()
               Break
            EndIf
         Else
            Exit
         EndIf      
      Next

      cLog := "Log da atualizacao " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO Size 200,145 Of oDlg Pixel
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
Data/Hora   : 13/10/2008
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
Parametros  : nFilial
Retorno     : cLog: Log com as atualizações realizadas no gatilho
Objetivos   : Acerto dos campos WB_PARCELA e WB_NUMDUP
Autor       : Caio César Henrique
Data/Hora   : 31/10/08 16:00
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)

Local cUsado  := ""
Local cReserv := ""
Local nI      := 0 
Local i       := 0       
Local nInc    := 0
Local aCampos := {"WB_PARCELA","WB_NUMDUP"}

cLog := ""                                 

oProcess:SetRegua2(0)
oProcess:IncRegua2("Atualizando campos...")
Sleep(500) 

DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
SX3->(DbSetOrder(2))     

If SX3->(MsSeek("W3_REG_TRI"))
   For nI := 1 To SX3->(FCount())
	  If "X3_RESERV" $ SX3->(FieldName(nI))
		 cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
         cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
   Next
EndIf

For i := 1 To Len(aCampos)
   If SX3->(DbSeek(Avkey(aCampos[i],"X3_CAMPO")))
      RecLock("SX3",.F.)
      SX3->X3_USADO  := cUsado   
      SX3->X3_RESERV := cReserv
      SX3->(MsUnlock())
      cLog += "Campo "+aCampos[i]+" atualizado com Sucesso" +ENTER   
      oProcess:SetRegua2(Len(aCampos)-nInc)   
      oProcess:IncRegua2("Atualizando "+aCampos[i])
      Sleep(500)      
   Else 
      cLog += "Campo "+aCampos[i]+" não existe!!!" +ENTER         
      MsgStop(cLog)       
      lRet := .T.
   EndIf
      nInc = nInc+1 
Next i

Return cLog
