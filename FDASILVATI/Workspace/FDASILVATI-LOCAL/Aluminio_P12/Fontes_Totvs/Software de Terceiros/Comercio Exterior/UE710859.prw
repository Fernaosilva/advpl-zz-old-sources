# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE710859()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Permitir a alteração da quantidade de casas decimais nos campos EE5_CCOM, EE5_LLARG e EE5_HALT
              da tabela EE5 - redefinição no dicionário de dados (SX3)
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 16/10/08 11:30
Revisao     :
Obs.        :
*/
User Function UE710859()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno

Begin Sequence
   lExecuta := MsgYesNo("Deseja efetuar a atualização do dicionário de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup do dicionário de dados antes de executar esta rotina, para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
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
Objetivos   : Aplicar a atualização em todas as empresas
Autor       : 
Data/Hora   : 
*/

Static Function UpdEmpresas(oProcess)
Local cLog := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nEmpresa
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (empresas) no array
   If OpenSm0Ex()
	  SM0->(DbGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO }) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
		 EndIf
		 SM0->(DbSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
   
      For nEmpresa := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nEmpresa,2])
         SM0->(DbGoTo(aSM0[nEmpresa,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         cLog += "Atualizações para a Empresa " + aSM0[nEmpresa,2] + ENTER
         //chamando as funções AtuSX3 e AtuSX7
         If Len(cLog) == Len(cLog += AtuSX3(oProcess) + AtuSX7(oProcess))
            cLog += "Não há atualização para a Empresa" + aSM0[nEmpresa,2] + ENTER
         EndIf

         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização " + ENTER + cLog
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
Data/Hora   : 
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
Parametros  : 
Retorno     : cTexto: Log com as atualizações realizadas
Objetivos   : Alterar as propriedades do campo no dicionário de dados, permitindo a manipulação da quantidade
              de casas decimais nos campos EE5_CCOM, EE5_LLARG e EE5_HALT
              da tabela EE5 - redefinição no dicionário de dados (SX3)
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 16/10/08 12:00
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
Local cTexto:= ""
Local cReserv :="" //recebe o conteúdo atual do X3_RESERV
Local aCampos:= {"EE5_CCOM", "EE5_LLARG", "EE5_HALT", "EE5_DIMENS"} // campos que a função alterará a propriedade
Local nCont

oProcess:SetRegua2(Len(aCampos))

SX3->(DbSetOrder(2))

For nCont:= 1 to Len(aCampos)
   oProcess:IncRegua2("Atualizando os campos do dicionário de dados.")
   If SX3->(DbSeek(IncSpace (aCampos[nCont], 10, .F.)))
      cReserv:= SX3->X3_RESERV
      // Alterando apenas as permissões para manipular o tamanho e as decimais.
      //                     uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
      cReserv :=   Reservado(cReserv,      ,        ,        ,  .T.  ,  .T.  ,         ,        ,        ) 
      SX3->(RecLock("SX3", .F.))
      SX3->X3_RESERV:= cReserv
      SX3->(MsUnlock())
      cTexto+= "O registro " + aCampos[nCont] + " foi atualizado com sucesso." + ENTER
   Else 
      cTexto+= "Erro na atualização do registro " + aCampos[nCont] + "." + ENTER
   EndIf
Next

Return cTexto       
           
/*
Funcao      : AtuSX7()
Parametros  : 
Retorno     : cTexto: Log com as atualizações realizadas
Objetivos   : Alterar os gatilhos dos campos EE5_CCOM, EE5_LLARG e EE5_HALT, para o correto preenchimento do campo
              EE5_DIMENS
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 16/10/08 12:00
Revisao     :
Obs.        :
*/
Function AtuSx7(oProcess)
Local cTexto := ""
Local nCont, nInc, nQtdSeq:= 3
Local aCampos:= {"EE5_CCOM", "EE5_LLARG", "EE5_HALT"} // campos que devem ser atualizados
Local cSeq

SX7->(DbSetOrder(1)) 
oProcess:SetRegua2(Len(aCampos) + 1)

For nCont:= 1 to nQtdSeq //quantidade de sequências que devem ser atualizadas
oProcess:IncRegua2("Atualizando os gatilhos.")
   For nInc:= 1 to Len(aCampos) //para os N campos do dicionário declarados na função

      cSeq:= StrZero(nCont, 3)  
      Do Case
         Case nCont == 1
            If SX7->(DbSeek(IncSpace(aCampos[nInc], 10, .F.)+cSeq))
               SX7->(RecLock("SX7", .F.))
               SX7->X7_REGRA := "IF(M->EE5_CCOM # 0,ALLTRIM(STR(M->EE5_CCOM))+'c X ','c X ')"
               SX7->(MsUnlock())

               cTexto += "O gatilho " + aCampos[nInc] + " sequência " + cSeq + " foi atualizado com sucesso." + ENTER
            Else
               cTexto += "Não foi possível atualizar o gatilho " + aCampos[nInc] + " sequência" + cSeq + ENTER
            EndIf      
         
         Case nCont == 2
            If SX7->(DbSeek(IncSpace(aCampos[nInc], 10, .F.)+cSeq))
               SX7->(RecLock("SX7", .F.))
               SX7->X7_REGRA := "ALLTRIM(M->EE5_DIMENS)+IF(M->EE5_LLARG # 0,' '+ALLTRIM(STR(M->EE5_LLARG))+'l X ',' l X ')"
               SX7->(MsUnlock())

               cTexto += "O gatilho " + aCampos[nInc] + " sequência " + cSeq + " foi atualizado com sucesso." + ENTER
            Else
               cTexto += "Não foi possível atualizar o gatilho " + aCampos[nInc] + " sequência" + cSeq + ENTER
            EndIf                  
         Case nCont == 3
            If SX7->(DbSeek(IncSpace(aCampos[nInc], 10, .F.)+cSeq))
               SX7->(RecLock("SX7", .F.))
               SX7->X7_REGRA := "ALLTRIM(M->EE5_DIMENS)+IF(M->EE5_HALT  # 0,' ' + ALLTRIM(STR(M->EE5_HALT))+'a',' a')"
               SX7->(MsUnlock())               
               
               cTexto += "O gatilho " + aCampos[nInc] + " sequência " + cSeq + " foi atualizado com sucesso." + ENTER
            Else
               cTexto += "Não foi possível atualizar o gatilho " + aCampos[nInc] + " sequência" + cSeq + ENTER
            EndIf
                   
      EndCase   
   Next
Next
  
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