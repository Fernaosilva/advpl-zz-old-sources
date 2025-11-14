#Include "Fileio.ch"
#Include "Average.ch"                          
#Define ENTER CHR(10)+CHR(13)
/*
Funcao      : UI717840
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação do Parâmetro MV_GERFILH
Autor       : Caio César Henrique
Data/Hora   : 06/04/09 
Revisao     :
Obs.        :
*/

User Function UI717840()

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
               cLog += AtuSX6(oProcess)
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
Funcao      : AtuSX6(oProcess)
Parametros  : nFilial
Retorno     : 
Objetivos   : Criação do Parâmetro MV_GERFILH
Autor       : Caio César Henrique
Data/Hora   : 06/04/09
Revisao     :
Obs.        :
*/

Static Function AtuSX6(oProcess)

Local lEncontra := .F. 
cLog := ''

SX6->(DbSetOrder(1)) 

lEncontra := SX6->(DbSeek(AvKey(xFilial("SX6"),"X6_FIL")+AvKey("MV_GERFILH","X6_VAR")))  
oProcess:SetRegua2(4)
oProcess:IncRegua2("Iniciando Processamento...") 
Sleep(500)

If lEncontra                 
oProcess:IncRegua2("Parâmetro MV_GERFILH encontrado!")
Sleep(500)
Else 
oProcess:IncRegua2("Parâmetro MV_GERFILH não existe!")
Sleep(500)
EndIf 

If !lEncontra 
   oProcess:IncRegua2("Criando Parâmetro MV_GERFILH...");Sleep(500)
   RecLock("SX6",.T.) 
   SX6->X6_FIL     := xFilial("SX6")
   SX6->X6_VAR     := "MV_GERFILH"
   SX6->X6_TIPO    := "C"
   SX6->X6_DESCRIC := "Controle de Parcelas no Cambio"
   SX6->X6_DESC1   := "'S' mantem validacao Padrao"
   SX6->X6_DESC2   := "'N' utiliza nova validacao"
   SX6->X6_CONTEUD := "S"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "S"
   SX6->(MsUnlock())
   cLog += "Parâmetro MV_GERFILH criado com Sucesso" +CHR(13)+CHR(10)  
Else
   oProcess:IncRegua2("Parâmetro já existe na base");Sleep(500) 
   cLog += "Parâmetro MV_GERFILH já existe na base" +CHR(13)+CHR(10)    
EndIf      

oProcess:IncRegua2("Concluindo processamento...")
Sleep(500)

Return cLog