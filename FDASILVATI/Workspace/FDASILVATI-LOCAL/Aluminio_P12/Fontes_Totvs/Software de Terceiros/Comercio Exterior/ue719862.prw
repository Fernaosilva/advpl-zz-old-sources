# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE719862()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização do campo EE6_NOMEAC
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 19/05/2009
Revisao     :
Obs.        :
*/
User Function UE719862()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private aArqUpd	 := {}
Private __cInterNet := Nil //uso interno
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
Objetivos   : Atualização dos campos TES e CFOP na tabela de Embarque (EE9), de acordo com as informações
              da tabela de pedidos (EE8).
              Atualiza todas as filiais da Empresa
Autor       : 
Data/Hora   : 09/10/2008
*/

Static Function UpdEmpresas(oProcess)
Local cLog := "", cEmpresa := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nCont:= 0
Local nX   := 0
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
         SM0->(DbGoTo(aSM0[nCont,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando a função AcertaTES
         cLog += "Update para a Empresa " + aSM0[nCont,2] + ENTER //Empresa[2]
         cLog += AtuSx3(oProcess)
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
Funcao      : AtuSX3 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX3
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
Local cTexto := ""
Local nCont, nPos, aSX3:= {}
Local cUsado:= ""

SX3->(DBSetOrder(2))

If SX3->(DBSeek("EE6_BANDEI"))
   For nCont:= 1 To SX3->(FCount())
     If "X3_USADO" $ SX3->(FieldName(nCont))
	    cUsado:= SX3->(FieldGet(FieldPos(FieldName(nCont))))
 	 EndIf
 	 If "X3_RESERV" $ SX3->(FieldName(nCont))
 	    cReserv:= SX3->(FieldGet(FieldPos(FieldName(nCont))))
 	 EndIf
   Next
EndIf

//         "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"       ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
AAdd(aSX3,{"EE6"        ,"38"       ,"EE6_NOMEAC","D"       , 8           ,0            ,"Nomeacao"     ,"Nominacion"   ,"Nomination"   ,"Nomeacao"                 ,"Nominacion"               ,"Nomination"               ,""           ,""         ,cUsado           ,""           ,""      , 1         , cReserv    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,"2"        ,"N"      })
 
oProcess:SetRegua2(Len(aSX3) + 1)
oProcess:IncRegua2("Atualizando...")

For nCont:= 1 to Len(aSX3)
   oProcess:IncRegua2("Atualizando o campo " + AllTrim(aSx3[nCont][3]))  
   
   lInclui:= !SX3->(DBSeek(aSx3[nCont][3])) 
   RecLock("SX3", lInclui)
   For nPos:= 1 To SX3->(FCount()) 
      If nPos > Len(aSx3[nCont])
         Exit
      EndIf
      SX3->(FieldPut(nPos,aSX3[nCont][nPos]))      
   Next 
   SX3->(MSUnLock())      
   
   aAdd(aArqUpd,aSX3[nCont][1])

   If lInclui
      cTexto += "Campo incluido com sucesso: " + aSX3[nCont][3]+ chr(10)+ chr(13)
   Else
      cTexto += "Campo atualizado com sucesso: " + aSX3[nCont][3]+ chr(10)+ chr(13)
   EndIf
Next

Return cTexto