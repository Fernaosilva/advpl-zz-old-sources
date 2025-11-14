#INCLUDE "Protheus.ch"
/*
Funcao      : UE054732
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizações do Dicionário SX3 e SX7
Autor       : Adriane Sayuri Kamiya
Data/Hora   : 16/08/2007 - 17:00
Revisao     :
Obs.        :
*/
User Function UE054732() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						       //"Correções do Dicionário SX3".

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
       On Init If(lHistorico,(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EECProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Julio de Paula Paz
Data/Hora   : 18/12/2006 - 14:05
Revisao     :
Obs.        :
*/

Static Function EECProc(lEnd)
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
			 nModulo := 29 //SIGAEEC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuSX3()
			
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
Funcao      : EECAtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Julio de Paula Paz
Data/Hora   : 22/03/2007 - 09:00
Revisao     :
Obs.        :
*/

Static Function EECAtuSX3()
Local cTexto         := ''

dbSelectArea("SX3") 
SX3->(DbSetOrder(2))

If SX3->(DbSeek("EE7_CODBOL")) //Cod. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'NaoVazio() .And. ExistCpo("SX5","YP"+M->EE7_CODBOL)'
   SX3->X3_F3    := 'YP'
   SX3->(MSUNLOCK())
   cTexto += "O campo EE7_CODBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EE7_CODBOL não encontrado" +CHR(13)+CHR(10)
EndIf	
     
If SX3->(DbSeek("EE7_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'POSICIONE("SX5",1,XFILIAL("SX5")+"YP"+M->EE7_CODBOL,"X5_DESCRI")'
   SX3->(MSUNLOCK())
   cTexto += "O campo EE7_DSCBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EE7_DSCBOL não encontrado" +CHR(13)+CHR(10)
EndIf	                     

If SX3->(DbSeek("EY4_CODBOL")) // Cod. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_VALID := 'ExistCpo("SX5","YP"+ M->EY4_CODBOL) .or. Vazio()' 
   SX3->X3_F3    := 'YP'
   SX3->(MSUNLOCK())
   cTexto += "O campo EY4_CODBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EY4_CODBOL não encontrado" +CHR(13)+CHR(10)
EndIf	
            
If SX3->(DbSeek("EY4_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'IF(INCLUI," ",(TABELA("YP",EY4->EY4_CODBOL)))'
   SX3->(MSUNLOCK())
   cTexto += "O campo EY4_DSCBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EY4_DSCBOL não encontrado" +CHR(13)+CHR(10)
EndIf  

If SX3->(DbSeek("EX7_DSCBOL")) //Desc. Bolsa
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'Tabela("YP",M->EX7_CODBOL)' 
   SX3->X3_INIBRW  := 'Tabela("YP",EX7->EX7_CODBOL)'
   SX3->(MSUNLOCK())
   cTexto += "O campo EX7_DSCBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EX7_DSCBOL não encontrado" +CHR(13)+CHR(10)
EndIf  

If SX3->(DbSeek("EY8_CODMOT")) // Cod. Motivo
   RecLock("SX3", .F.)
   SX3->X3_F3    := 'YO'
   SX3->(MSUNLOCK())
   cTexto += "O campo EY8_CODMOT foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EY8_CODMOT não encontrado" +CHR(13)+CHR(10)
EndIf	
            
If SX3->(DbSeek("EY8_DSCMOT")) //Desc. Motivo
   RecLock("SX3", .F.)
   SX3->X3_RELACAO := 'If(!Empty(M->EY8_CODMOT), Tabela("YO",M->EY8_CODMOT),"")'
   SX3->(MSUNLOCK())
   cTexto += "O campo EY8_DSCMOT foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O campo EY8_DSCMOT não encontrado" +CHR(13)+CHR(10)
EndIf  
       
dbSelectArea("SX7") 
SX7->(DbSetOrder(1))
If SX7->(DbSeek("EE7_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SX5")+"YP"+M->EE7_CODBOL' 
   SX7->(MSUNLOCK())
   cTexto += "O gatilho do campo EE7_CODBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O gatilho do campo EE7_CODBOL não encontrado" +CHR(13)+CHR(10)
EndIf  

If SX7->(DbSeek("EY4_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_REGRA := 'IF(!Empty(M->EY4_CODBOL), Tabela("YP" ,M->EY4_CODBOL),"")' 
   SX7->(MSUNLOCK())
   cTexto += "O gatilho do campo EY4_CODBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O gatilho do campo EY4_CODBOL não encontrado" +CHR(13)+CHR(10)
EndIf  
                                                   
If SX7->(DbSeek("EX7_CODBOL"+"001")) //Desc. Bolsa
   RecLock("SX7", .F.)
   SX7->X7_CHAVE := 'xFilial("SX5")+"YP"+EX7_CODBOL' 
   SX7->(MSUNLOCK())
   cTexto += "O gatilho do campo EX7_CODBOL foi atualizado." +CHR(13)+CHR(10)
Else
   cTexto += "O gatilho do campo EX7_CODBOL não encontrado" +CHR(13)+CHR(10)
EndIf     


dbSelectArea("SX5") 
SX5->(DbSetOrder(1))
If SX5->(DbSeek(xFilial("SX5")+"Z1"+"01"))
   RecLock("SX5", .F.)
   SX5->X5_TABELA := 'YO' 
   SX5->(MSUNLOCK())
   cTexto += "A tabela Z1 - chave 01 foi atualizada." +CHR(13)+CHR(10)
Else
   cTexto += "A tabela Z1 - chave 01 não foi encontrada" +CHR(13)+CHR(10)
EndIf  
                                       
                                       
dbSelectArea("SX5") 
SX5->(DbSetOrder(1))
If SX5->(DbSeek(xFilial("SX5")+"Z1"+"02"))
   RecLock("SX5", .F.)
   SX5->X5_TABELA := 'YO' 
   SX5->(MSUNLOCK())
   cTexto += "A tabela Z1 - chave 02 foi atualizada." +CHR(13)+CHR(10)
Else
   cTexto += "A tabela Z1 - chave 02 não foi encontrada" +CHR(13)+CHR(10)
EndIf  
                                            

If SX5->(DbSeek(xFilial("SX5")+"ZB"+"BMF")) 
   RecLock("SX5", .F.)
   SX5->X5_TABELA := 'YP' 
   SX5->(MSUNLOCK())
   cTexto += "A tabela ZB - chave BMF foi atualizada." +CHR(13)+CHR(10)
Else
   cTexto += "A tabela ZB - chave BMF não foi encontrada" +CHR(13)+CHR(10)
EndIf  


If SX5->(DbSeek(xFilial("SX5")+"ZB"+"LON")) 
   RecLock("SX5", .F.)
   SX5->X5_TABELA := 'YP' 
   SX5->(MSUNLOCK())
   cTexto += "A tabela ZB - chave LON foi atualizada." +CHR(13)+CHR(10)
Else
   cTexto += "A tabela ZB - chave LON não foi encontrada" +CHR(13)+CHR(10)
EndIf  


If SX5->(DbSeek(xFilial("SX5")+"ZB"+"NY")) 
   RecLock("SX5", .F.)
   SX5->X5_TABELA := 'YP' 
   SX5->(MSUNLOCK())
   cTexto += "A tabela ZB - chave NY foi atualizada." +CHR(13)+CHR(10)
Else
   cTexto += "A tabela ZB - chave NY não foi encontrada" +CHR(13)+CHR(10)
EndIf  

Return cTexto

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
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
