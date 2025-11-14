# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE710117()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização dos campos TES e CFOP na tabela de Embarque (EE9), de acordo com as informações
              da tabela de pedidos (EE8)
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 03/10/08 11:00
Revisao     :
Obs.        :
*/
User Function UE710117()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno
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
Objetivos   : Atualização dos campos TES e CFOP na tabela de Embarque (EE9), de acordo com as informações
              da tabela de pedidos (EE8).
              Atualiza todas as filiais da Empresa
Autor       : 
Data/Hora   : 09/10/2008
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
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] ) //Empresa[2] + Filial[3]
         SM0->(DbGoTo(aSM0[nFilial,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29//SIGAEEC
         
         //chamando a função AcertaTES
         cLog += "Update para a Empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] + ENTER //Empresa[2] + Filial[3]
         If cEmpresa <> aSM0[nFilial,2]
            cLog += AtuSx7(nFilial)
         EndIf
         cEmpresa := aSM0[nFilial,2]
         If Len(cLog) == Len(cLog += AcertaTES(oProcess))
            cLog += "Não há atualização para esta Empresa/ Filial" + ENTER
         EndIf
         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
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
Funcao      : AcertaTES(oProcess)
Parametros  : oProcess
Retorno     : cTexto: Log com as atualizações realizadas
Objetivos   : Atualização dos campos TES e CFOP na tabela de Embarque (EE9), de acordo com as informações
              da tabela de pedidos (EE8)
              Tabelas:
                 EEC - Embarque/ CAPA  - ordem 1: EEC_PREEMB
                 EE9 - Embarque/ Detalhes (itens) - ordem 3: EE9_PREEMB + EE9_SEQEMB
                 EE8 - Pedido/ Detalhes (itens) - ordem 1: EE8_PEDIDO + EE8_SEQUEN
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 03/10/08 11:00
Revisao     :
Obs.        :
*/

Static Function AcertaTES(oProcess)
Local cTexto:= ""
Local nRecno := 0, nProc := 0

EE8->(DbSetOrder(1)) //EE8_PEDIDO + EE8_SEQUEN
EE9->(DbSetOrder(3)) //EE9_PREEMB + EE9_SEQEMB
EEC->(DbSetOrder(1)) //EEC_PREEMB

//Posiciona no primeiro registro da filial ativa no login
EEC->(DbGoTop())
If EEC->(DbSeek(xFilial()))
   nRecno := EEC->(Recno())
   EEC->(AvSeekLast(xFilial()))
   nRecno := EEC->(Recno()) - nRecno
   EEC->(DbGoTop())
   EEC->(DbSeek(xFilial()))
EndIf
oProcess:SetRegua2(nRecno+1)
oProcess:IncRegua2("Atualizando processos")

//Buscando os embarques da filial nos itens de embarque
While EEC->(!Eof() .And. EEC_FILIAL == xFilial())
   ++nProc
   oProcess:IncRegua2(StrTran(StrTran("Atualizando processo XXX/YYY", "XXX", AllTrim(Str(nProc))), "YYY", AllTrim(Str(nRecno))))
   
   EE9->(DbSeek((xFilial())+EEC->EEC_PREEMB))

   //Buscando os itens do embarque no pedido pelo número do pedido + seqüência
   While EE9->(!Eof() .And. EE9->EE9_PREEMB == EEC->EEC_PREEMB)
      // se o campo TES não estiver preenchido
      If Empty(EE9->EE9_TES) .And. Empty(EE9->EE9_CF)
         // se conseguir posicionar no registro e o campo não estiver vazio
         If (EE8->(DbSeek((xFilial())+EE9->EE9_PEDIDO+EE9->EE9_SEQUEN))) .And.;
            (!Empty(EE8->(EE8_TES + EE8_CF)))

            EE9->(RecLock("EE9", .F.))
            EE9->EE9_TES:= EE8->(EE8_TES)
            EE9->EE9_CF:= EE8->(EE8_CF)
            EE9->(MsUnlock())
            cTexto += "Registro atualizado: " + AllTrim(EE9->EE9_PREEMB) + "/" + AllTrim(EE9->EE9_SEQEMB) + ;
                      "; TES: " + AllTrim(EE8->EE8_TES) + ", CFOP: " + AllTrim(EE8->EE8_CF) + ENTER
         Else
            cTexto += "Não foram encontradas as informações TES e CFOP para o Embarque ";
                       + AllTrim(EE9->EE9_PREEMB) + "/" + AllTrim(EE9->EE9_SEQEMB) + ;
                       " no item correspondente (pedido " + AllTrim(EE8->EE8_PEDIDO) + ")." + ENTER
         EndIf

         EE9->(DbSkip())
       // se o campo TES estiver preenchido, vai para o próximo registro
       Else 
         EE9->(DbSkip()) 
       EndIf
   EndDo
EEC->(DbSkip())
EndDo

Return cTexto

/*
Funcao      : AtuSx7(nFilial)
Parametros  : nFilial
Retorno     : cLog: Log com as atualizações realizadas no gatilho
Objetivos   : Criação de um gatilho para preenchimento automático do CFOP ao digitar a TES
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 09/10/08 15:30
Revisao     :
Obs.        :
*/

Static Function AtuSx7(nFilial)
cLog := ""

   SX7->(DbSetOrder(1))
   If !SX7->(DbSeek(IncSpace("EE8_TES", 10, .F.)+"001"))
      SX7->(RecLock("SX7", .T.))
      SX7->X7_CAMPO := "EE8_TES"
      SX7->X7_SEQUENC := "001"
      SX7->X7_REGRA := "POSICIONE('SF4', 1,xFilial('SF4')+M->EE8_TES,'F4_CF')"
      SX7->X7_CDOMIN := "EE8_CF"
      SX7->X7_TIPO := "P"
      SX7->X7_SEEK := "N" 
      SX7->X7_ALIAS   := "SF4"
      SX7->X7_ORDEM   := 0 
      SX7->X7_CHAVE   := ""
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI := "S"
      SX7->(MsUnlock())
      
      cLog += "Foi incluido o gatilho 'EE8_TES' para a empresa " + aSM0[nFilial,2] + ENTER //Empresa[2]§
   Else
      cLog += "Não foi necessário incluir o gatilho 'EE8_TES' para a empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] + ENTER //Empresa[2] + Filial[3] 
   EndIf

   SX7->(DbSetOrder(1))
   If !SX7->(DbSeek(IncSpace("EE9_TES", 10, .F.)+"001"))
      SX7->(RecLock("SX7", .T.))
      SX7->X7_CAMPO := "EE9_TES"
      SX7->X7_SEQUENC := "001"
      SX7->X7_REGRA := "POSICIONE('SF4', 1,xFilial('SF4')+M->EE9_TES,'F4_CF')"
      SX7->X7_CDOMIN := "EE9_CF"
      SX7->X7_TIPO := "P"
      SX7->X7_SEEK := "N" 
      SX7->X7_ALIAS   := "SF4"
      SX7->X7_ORDEM   := 0 
      SX7->X7_CHAVE   := ""
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI := "S"
      SX7->(MsUnlock())
      
      cLog += "Foi incluido o gatilho 'EE9_TES' para a empresa " + aSM0[nFilial,2] + ENTER //Empresa[2]§
   Else
      cLog += "Não foi necessário incluir o gatilho 'EE9_TES' para a empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] + ENTER //Empresa[2] + Filial[3] 
   EndIf

Return cLog