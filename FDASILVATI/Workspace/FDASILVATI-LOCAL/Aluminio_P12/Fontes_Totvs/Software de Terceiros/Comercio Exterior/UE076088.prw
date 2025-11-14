#INCLUDE "Protheus.ch"
/*
Funcao      : UE076088
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizações do Dicionário SXB.
Autor       : Anderson Soares Toledo
Data/Hora   : 29/09/08
Revisao     :
Obs.        :
*/
User Function UE076088() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						       //"Alteração da Consulta Padrão EDO".

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Deleted On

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
			 nModulo := 17 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuSXB()
			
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
Funcao      : EECAtuSxB
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Julio de Paula Paz
Data/Hora   : 22/03/2007 - 09:00
Revisao     :
Obs.        :
*/

Static Function EECAtuSXB()
Local cTexto         := ''

SXB->(dbSetOrder(1))
IF !SXB->(DBSEEK("FABLOJ"))
//XB_ALIAS XB_TIPO	XB_SEQ	XB_COLUNA	XB_DESCRI	XB_DESCSPA	XB_DESCENG		XB_CONTEM
//SA2			4		03		01			CNPJ/CPF	CNPJ/CPF	CNPJ / CPF		A2_CGC
//SA2			4		03		02			Nome		Nombre		Name			Substr(A2_NOME,1,30)

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "1"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "DB"	
      SXB->XB_DESCRI  := "Fornecedor"	
      SXB->XB_DESCSPA := "Fornecedor"
      SXB->XB_DESCENG := "Fornecedor"		
      SXB->XB_CONTEM  := "SA2" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "2"
      SXB->XB_SEQ	  := "03"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "" 
   MsUnlock("SXB")

//SA2			3		01		01			CadastraNovoIncluyeNuevoAdd New			01
   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "A2_COD" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "A2_LOJA" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "Substr(A2_NOME,1,30)" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := "Código"	
      SXB->XB_DESCSPA := "Código"
      SXB->XB_DESCENG := "Código"		
      SXB->XB_CONTEM  := "A2_COD" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := "Loja"	
      SXB->XB_DESCSPA := "Loja"
      SXB->XB_DESCENG := "Loja"		
      SXB->XB_CONTEM  := "A2_LOJA" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "4"
      SXB->XB_SEQ	  := "02"
      SXB->XB_COLUNA  := "03"	
      SXB->XB_DESCRI  := "Nome"	
      SXB->XB_DESCSPA := "Nome"
      SXB->XB_DESCENG := "Nome"		
      SXB->XB_CONTEM  := "Substr(A2_NOME,1,30)" 
   MsUnlock("SXB")

   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "5"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "01"	
      SXB->XB_DESCRI  := ""	
      SXB->XB_DESCSPA := ""
      SXB->XB_DESCENG := ""		
      SXB->XB_CONTEM  := "SA2->A2_COD" 
   MsUnlock("SXB")   
   
   RecLock("SXB",.T.)
      SXB->XB_ALIAS   := "FABLOJ"
      SXB->XB_TIPO	  := "5"
      SXB->XB_SEQ	  := "01"
      SXB->XB_COLUNA  := "02"	
      SXB->XB_DESCRI  := ""	
      SXB->XB_DESCSPA := ""
      SXB->XB_DESCENG := ""		
      SXB->XB_CONTEM  := "SA2->A2_LOJA" 
   MsUnlock("SXB")

   cTexto += "Consulta padrao FABLOJ foi criada com sucesso."  
Else
   cTexto += "Consulta padrao FABLOJ já existe." 
ENDIF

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
