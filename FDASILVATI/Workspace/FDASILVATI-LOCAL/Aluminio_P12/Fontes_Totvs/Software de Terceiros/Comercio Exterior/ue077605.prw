#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE077605()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : 
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 19/05/2009
Revisao     :
Obs.        :
*/
User Function UE077605()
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
         cLog += AtuSx6(oProcess)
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
Objetivos   : Função para criação do pergunte SI401A
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSx1(oProcess)
Local cTexto := ""
Local nCont, aSX1:= {}

//         X1_GRUPO, X1_ORDEM, X1_PERGUNT        , X1_PERSPA         , X1_PERENG         , X1_TIPO, X1_TAMANHO                     , X1_DECIMAL, X1_F3, X1_PICTURE                 , X1_GSC)
AAdd(aSX1,{"SI401A", "01"    , "Embarque de:"    , "Embarque de:"    , "Embarque de:"    , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "02"    , "Embarque até:"   , "Embarque até:"   , "Embarque até:"   , "C"    , AvSx3("EEC_PREEMB", AV_TAMANHO),           , "EEC", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "03"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              ,           , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "04"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              ,           , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "05"    , "Nota Fiscal de:" , "Nota Fiscal de:" , "Nota Fiscal de:" , "C"    , AvSx3("EEM_NRNF", AV_TAMANHO)  , 0         , "EEM", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "06"    , "Nota Fiscal até:", "Nota Fiscal até:", "Nota Fiscal até:", "C"    , AvSx3("EEM_NRNF", AV_TAMANHO)  , 0         , "EEM", ""                         , "G"   })
AAdd(aSX1,{"SI401A", "07"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "08"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "09"    , "R.E. de:"        , "R.E. de:"        , "R.E. de:"        , "C"    , AvSx3("EE9_RE", AV_TAMANHO)    , 0         , ""   , AvSx3("EE9_RE", AV_PICTURE), "G"   })
AAdd(aSX1,{"SI401A", "10"    , "R.E. até:"       , "R.E. até:"       , "R.E. até:"       , "C"    , AvSx3("EE9_RE", AV_TAMANHO)    , 0         , ""   , AvSx3("EE9_RE", AV_PICTURE), "G"   })
AAdd(aSX1,{"SI401A", "11"    , "Período de:"     , "Período de:"     , "Período de:"     , "D"    , 0                              , 0         , ""   , ""                         , "G"   })
AAdd(aSX1,{"SI401A", "12"    , "Período até:"    , "Período até:"    , "Período até:"    , "D"    , 0                              , 0         , ""   , ""                         , "G"   })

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
   SX1->X1_TAMANHO:= aSx1[nCont][7]
   SX1->X1_DECIMAL:= aSx1[nCont][8]
   SX1->X1_F3:= aSx1[nCont][9]
   SX1->X1_PICTURE:= aSx1[nCont][10]
   SX1->X1_GSC:= aSx1[nCont][11]

   SX1->(MSUnLock())      
   If lInclui
      cTexto += "Pergunte incluido com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   Else
      cTexto += "Pergunte atualizado com sucesso: " + aSX1[nCont][3]+ chr(10)+ chr(13)
   EndIf
Next

Return cTexto

/*
Funcao      : AtuSX6 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 22/06/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX6(oProcess)
Local cTexto := "" 
Local lInclui, nInc, nCont, aSX6:= {}
Local cRegua2a:= "Criando o parâmetro ",;
      cRegua2b:= "Atualizando o parâmetro "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}

//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0181" , "L"      , "Habilita (T) a rotina de retorno de D.D.E.        ", "Habilita (T) a rotina de retorno de D.D.E.        ", "Habilita (T) a rotina de retorno de D.D.E.        ", "via R.E.                                          ","via R.E.                                          ", "via R.E.                                          ", "                                                  ", "                                                  ", "                                                  ", ".F."        , ".F."        , ".F."      , "S"        , "N"       })

oProcess:SetRegua2(Len(aSX6) + 1)
oProcess:IncRegua2("Atualizando os parâmetros")

For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))
   oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX6[nInc][2]))
   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next

Return cTexto