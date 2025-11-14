#INCLUDE "Protheus.ch"
/*
Funcao      : UI076100
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SWH
Autor       : SVG - Saimon Vinicius Gava		
Data/Hora   : 18/08/2008
Revisao     :
Obs.        :
*/
User Function UI076100()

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
       On Init If(lHistorico,(Processa({|lEnd| EDCProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EDCProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : PLB - Pedro Baroni
Data/Hora   : 13/12/2006
Revisao     :
Obs.        :
*/

Static Function EDCProc(lEnd)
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
			 nModulo := 50 //SIGAEDC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
             //³Atualiza os indices.³
             IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			 cTexto += EDCAtuSIX()
			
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
Funcao      : EDCAtuSIX
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Funcao de processamento da gravacao do SIX - Indices
Autor       : PLB - Pedro Baroni
Data/Hora   : 13/12/2006
Revisao     :
Obs.        :
*/

Static Function EDCAtuSIX()
Local cTexto    := ''
Local lSix      := .F.

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
If SIX->(DBSEEK("SWH"+"1")) .AND. SIX->CHAVE <> "WH_FILIAL+WH_PO_NUM+STR(WH_NR_CONT,4,0)+WH_DESPESA"
   RecLock("SIX",.F.)
   SIX->CHAVE:="WH_FILIAL+WH_PO_NUM+STR(WH_NR_CONT,4,0)+WH_DESPESA"
   SIX->(MSUNLOCK())
   lSix      := .T.
EndIf

DBSelectArea("SX3")
SX3->(DBSETORDER(2))
If SX3->(DBSEEK("WH_NR_CONT"))
   If AVSX3("WH_NR_CONT",3) <> 4
      RecLock("SX3",.F.)
      X3_TAMANHO := 4
      SX3->(MSUNLOCK())
      aAdd(aArqUpd,"SWH")
      cTexto += "Campo atualizado com sucesso  : WH_NR_CONT "+CHR(10)
   EndIf
EndIf

If lSix
	cTexto += "Índices atualizados  : SWH "+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : PLB - Pedro Baroni
Data/Hora   : 13/12/2006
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