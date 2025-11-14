#INCLUDE "Protheus.ch"
/*
Funcao      : UI065896
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizações do Dicionário SX7.
Autor       : Eduardo C. Romanini
Data/Hora   : 06/12/2007 - 11:30
Revisao     :
Obs.        :
*/
User Function UI065896()						 

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Dele On

   lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
   lEmpenho	:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EICProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EICProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Julio de Paula Paz
Data/Hora   : 18/12/2006 - 14:05
Revisao     :
Obs.        :
*/

Static Function EICProc(lEnd)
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
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 nModulo := 17 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuSX7()
			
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
Funcao      : EECAtuSx7
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Apaga os gatilhos para o campo WI_DESP.
              Os gatilhos foram substituidos pela função Valid() do Campo.
Autor       : Eduardo C. Romanini
Data/Hora   : 06/12/2007 - 11:35
Revisao     :
Obs.        :
*/
*--------------------------*
Static Function EECAtuSX7()
*--------------------------*
Local cTexto  := ""
Local aCDomin := {"WI_MOEDA","WI_PERCAPL","WI_DESPBAS","WI_VALOR","WI_QTDDIAS"}
Local aRegra  := {"M->WI_MOEDA:=SYB->YB_MOEDA","M->WI_PERCAPL:=SYB->YB_PERCAPL","M->WI_DESPBAS:=SYB->YB_DESPBAS",;
                  "M->WI_VALOR:=SYB->YB_VALOR","M->WI_QTDDIAS:=SYB->YB_QTDEDIA"}
Local cSeek   := "S"
Local nOrdem  := 1
Local cChave  := "xFilial("+CHR(34)+"SYB"+CHR(34)+")+M->WI_DESP"
Local cAlias  := "SYB"

Local cCDomin := ""
Local nPos    := 0

Begin Sequence

   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))
   If SX7->(DbSeek("WI_DESP"))
      While SX7->(!EOF()) .and. AllTrim(SX7->X7_CAMPO) == "WI_DESP"
         
         cCDomin := Alltrim(SX7->X7_CDOMIN)
         
         nPos := aScan(aCDomin,cCDomin)
         If nPos > 0
            If aRegra[nPos] == Alltrim(SX7->X7_REGRA) .and. cSeek == Alltrim(SX7->X7_SEEK) .and. ;
               nOrdem == SX7->X7_ORDEM .and. cChave == Alltrim(SX7->X7_CHAVE) .and. cAlias == Alltrim(SX7->X7_ALIAS)
            
               SX7->(RecLock("SX7",.F.))
               SX7->(DbDelete())         
               SX7->(MsUnlock())
            
               cTexto += "A sequencia " + SX7->X7_SEQUENC + " de gatilho para o campo WI_DESP foi deletada." + CHR(13) + CHR(10)
            EndIf
         EndIf
      
         SX7->(DbSkip())
      EndDo
   EndIf
   
End Sequence

Return cTexto

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo.
Autor       : Julio de Paula Paz
Data/Hora   : 18/12/2006 - 14:05
Revisao     :
Obs.        :
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

Begin Sequence
   For nLoop := 1 To 20
       dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	   If !Empty( Select( "SM0" ) ) 
	      lOpen := .T. 
		  dbSetIndex("SIGAMAT.IND") 
		  Exit	
	   EndIf
	   Sleep( 500 ) 
   Next nLoop 

   If !lOpen
      Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
   EndIf                                 
End Sequence

Return( lOpen ) 
