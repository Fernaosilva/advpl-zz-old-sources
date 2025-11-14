#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UIRMAPA()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação do pergunte EICRMAPA - Mapa de Importação
Autor       : Saimon Vinicius Gava
Data/Hora   : 18/11/2009
Revisao     :
Obs.        :
*/
User Function UIRMAPA()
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
         SM0->(DbGoTo(aSM0[nCont,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nCont,2] + ENTER //Empresa[2]
         cLog += AtuSx1(oProcess)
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
Funcao      : AtuSX1 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação do pergunte EICRMAPA - Mapa de Importação
Autor       : Saimon Vinicius Gava
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSx1(oProcess)
Local cTexto := "",lSemAtu := .F.
Local nCont, aSX1:= {}

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT        , X1_PERSPA         , X1_PERENG         , X1_TIPO,X1_VAR01, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC)
AAdd(aSX1,{"EICRMAPA", "01"    , "Importador " , "Importador "      , "Importador"      , "C"    ,"mv_par01", AvSx3("YT_COD_IMP", AV_TAMANHO),           , "SYT", ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA", "02"    , "Fornecedor " , "Fornecedor "      , "Fornecedor "     , "C"    ,"mv_par02" ,AvSx3("A2_COD", AV_TAMANHO)    ,           , "SA2", ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA",  "03"    , "Moeda "      , "Moeda "           , "Moeda "          , "C"    ,"mv_par03" ,AvSx3("YF_MOEDA", AV_TAMANHO)  ,           , "SYF", ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA",  "04"    , "Pedido "     , "Pedido "          , "Pedido "         , "C"    ,"mv_par04" ,AvSx3("W2_PO_NUM", AV_TAMANHO) ,           , "SW2", ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA",  "05"    , "Produto "    , "Produto "         , "Produto "        , "C"    ,"mv_par05" ,AvSx3("B1_COD", AV_TAMANHO)    ,           , "SB1", ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA",  "06"    , "Período de:" , "Período de:"      , "Período "        , "D"    ,"mv_par06" ,0                              ,          , ""    , ""                         , "G"   })
AAdd(aSX1,{"EICRMAPA",  "07"    , "Período até:", "Período até:"     , "Período até:"    , "D"    ,"mv_par07" ,0                              ,          , ""    , ""                         , "G"   })

SX1->(DBSetOrder(1))

oProcess:SetRegua2(Len(aSX1))
   
For nCont:= 1 to Len(aSX1)
   oProcess:IncRegua2("Atualizando o dicionário SX1")  
   
   lInclui:= !SX1->(DBSeek(AvKey(aSx1[nCont][1], "X1_GRUPO") + aSx1[nCont][2]))
   SX1->(RecLock("SX1",lInclui))
 
   SX1->X1_GRUPO:= aSx1[nCont][1]
   SX1->X1_ORDEM:= aSx1[nCont][2]
   SX1->X1_PERGUNT:= aSx1[nCont][3]
   SX1->X1_PERSPA:= aSx1[nCont][4]
   SX1->X1_PERENG:= aSx1[nCont][5]
   SX1->X1_TIPO:= aSx1[nCont][6]
   SX1->X1_VAR01:= aSx1[nCont][7]
   SX1->X1_TAMANHO:= aSx1[nCont][8]
   SX1->X1_DECIMAL:= aSx1[nCont][9]
   SX1->X1_F3:= aSx1[nCont][10]
   SX1->X1_PICTURE:= aSx1[nCont][11]
   SX1->X1_GSC:= aSx1[nCont][12]

   SX1->(MSUnLock())      

Next 
For nCont:= 1 to Len(aSX1)
   If !SX1->(DBSeek(AvKey(aSx1[nCont][1], "X1_GRUPO") + aSx1[nCont][2]))
      cTexto += "Não foi Possivel a atualização, contate o suporte. " 
      lSemAtu := .T.
   EndIf
Next
If !lSemAtu
   cTexto += "Pergunte atualizado com sucesso: " + aSX1[1][1]+ chr(10)+ chr(13)
EndIf
   
Return cTexto

