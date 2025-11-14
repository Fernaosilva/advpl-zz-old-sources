#Include "Fileio.ch"
#Include "Average.ch"                          
#Define ENTER CHR(10)+CHR(13)
/*
Funcao      : UI076617()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação do novo parâmetro MV_EASYFCA para controle de títulos 
            : provisório no Câmbio quando Pagamento Antecipado
Autor       : Caio César Henrique
Data/Hora   : 27/11/2008
Revisao     :
Obs.        :
*/

User Function UI076617()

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
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] ) //Empresa[2] + Filial[3]
         SM0->(DbGoTo(aSM0[nFilial,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         
         //* Selecão do Módulo. Deixar nopado os módulos não utilizados
         
             nModulo := 17  //SIGAEIC
			 //nModulo := 29  //SIGAEEC
			 //nModulo := 30  //SIGAEFF
			 //nModulo := 31  //SIGAECO
			 //nModulo := 50  //SIGAEDC
         
         cLog += "Update para a Empresa " + aSM0[nFilial,2] + " " + aSM0[nFilial,3] + ENTER //Empresa[2] + Filial[3]
         If cEmpresa <> aSM0[nFilial,2]
            cLog += AtuSX6(oProcess)
         Else
//         cEmpresa := aSM0[nFilial,2]                  
//         If Len(cLog) == Len(cLog += AtuSXB(oProcess))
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
Retorno     : cLog: Log com as atualizações realizadas no gatilho
Objetivos   : Criação do novo parâmetro MV_EASYFCA para controle de títulos 
            : provisório no Câmbio quando Pagamento Antecipado
Autor       : Caio César Henrique
Data/Hora   : 27/11/2008
Revisao     :
Obs.        :
*/

Static Function AtuSX6(oProcess)

Local lExiste := .F.       
Local aEstru  := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC",;
                  "X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
                  "X6_DSCENG1","X6_CONTEUD","X6_CONTSPA","X6_CONTENG",;
                  "X6_PROPRI","X6_PYME"}
                  

cLog := ""

oProcess:SetRegua2(0)
oProcess:IncRegua2("Iniciando processamento...")
Sleep(1000)

SX6->(DbSetOrder(1))

lExiste := SX6->(DbSeek(xFilial("SX6")+"MV_EASYFCA"))   

RecLock("SX6",!lExiste)
SX6->X6_FIL     := ""                                          ;oProcess:SetRegua2(3);oProcess:IncRegua2(aEstru[1]);Sleep(500)
SX6->X6_VAR     := "MV_EASYFCA"                                ;oProcess:SetRegua2(2);oProcess:IncRegua2(aEstru[2]);Sleep(500)
SX6->X6_TIPO    := "C"                                         ;oProcess:SetRegua2(1);oProcess:IncRegua2(aEstru[3]);Sleep(500)
SX6->X6_DESCRIC := "Gera titulos provisorios no Cambio quando" ;oProcess:SetRegua2(3);oProcess:IncRegua2(aEstru[4]);Sleep(500)
SX6->X6_DSCSPA  := "Gera titulos provisorios no Cambio quando" ;oProcess:SetRegua2(2);oProcess:IncRegua2(aEstru[5]);Sleep(500)
SX6->X6_DSCENG  := "Gera titulos provisorios no Cambio quando" ;oProcess:SetRegua2(1);oProcess:IncRegua2(aEstru[6]);Sleep(500)
SX6->X6_DESC1   := "Pagamento Antecipado"                      ;oProcess:SetRegua2(3);oProcess:IncRegua2(aEstru[7]);Sleep(500)
SX6->X6_DSCSPA1 := "Pagamento Antecipado"                      ;oProcess:SetRegua2(2);oProcess:IncRegua2(aEstru[8]);Sleep(500)
SX6->X6_DSCENG1 := "Pagamento Antecipado"                      ;oProcess:SetRegua2(1);oProcess:IncRegua2(aEstru[9]);Sleep(500)
SX6->X6_CONTEUD := "N"								    	   ;oProcess:SetRegua2(3);oProcess:IncRegua2(aEstru[10]);Sleep(500)
SX6->X6_CONTSPA := "N"							    		   ;oProcess:SetRegua2(2);oProcess:IncRegua2(aEstru[11]);Sleep(500)
SX6->X6_CONTENG := "N"				             			   ;oProcess:SetRegua2(1);oProcess:IncRegua2(aEstru[12]);Sleep(500)
SX6->X6_PROPRI  := "S"									       ;oProcess:SetRegua2(2);oProcess:IncRegua2(aEstru[13]);Sleep(500)
SX6->X6_PYME    := "N"										   ;oProcess:SetRegua2(1);oProcess:IncRegua2(aEstru[14]);Sleep(500)
SX6->(MsUnlock())

If lExiste
   oProcess:SetRegua2(0)
   oProcess:IncRegua2("Atualizando Parâmetro...")
   Sleep(2000)
   cLog += "Parâmetro MV_EASYFCA atualizado com Sucesso" +ENTER
Else          
   oProcess:SetRegua2(0)
   oProcess:IncRegua2("Parâmetro não existe...")
   Sleep(2000)                                 
   oProcess:SetRegua2(0)
   oProcess:IncRegua2("Iniciando criaçao do MV_EASYFCA...")
   Sleep(2000) 
   cLog += "Parâmetro MV_EASYFCA criado com Sucesso" +ENTER                               
EndIf   

Return cLog