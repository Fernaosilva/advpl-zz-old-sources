#INCLUDE "Protheus.ch"
#include "EEC.CH"
#include "EECRDM.CH"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB2 CHR(9)+CHR(9)
#define TAB3 CHR(9)+CHR(9)+CHR(9)
#define TAB4 CHR(9)+CHR(9)+CHR(9)+CHR(9)
/*
Funcao      : UE078614
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização de gatilho para campos de preço na exportação de café.
Autor       : Eduardo C. Romanini
Data/Hora   : 20/08/2009 - 14:30
Revisao     :
Obs.        :
*/
*----------------------*
User Function UE078614()
*----------------------*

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
       On Init If(lHistorico,((Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.)) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EECProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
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
			 cTexto += EECAtuDic()
			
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
Funcao      : EECAtuDic
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da atualização dos campos de Preço para café.
Autor       : Eduardo C. Romanini
Data/Hora   : 20/08/2009 - 14:30
Revisao     :
Obs.        :
*/
*-------------------------*
Static Function EECAtuDic()
*-------------------------*
Local cTexto  := ""
Local cValid  := ""

Local aPrecos := {}

Local nInc    := 0
Local nPos    := 0

Begin Sequence
 
   aPrecos := {"EE8_UNPRC","EE8_PRECO","EE8_PRECO2","EE8_PRECO3","EE8_PRECO4","EE8_PRECO5",;
               "EE9_UNPRC","EE9_PRECO","EE9_PRECO2","EE9_PRECO3","EE9_PRECO4","EE9_PRECO5"}   
   
   SX7->(DbSetOrder(1))
   SX3->(DbSetOrder(2))

   For nInc:=1 To Len(aPrecos)
      
      //////////////////////////
      //Atualização do gatilho//
      //////////////////////////
      If SX7->(DbSeek(aPrecos[nInc]))
         While SX7->(!EOF() .and. AllTrim(SX7->X7_CAMPO) == AllTrim(aPrecos[nInc])) 
         
            /////////////////////////////////////////////////////////
            //Verifica se o contra dominio é um dos campos de preço// 
            /////////////////////////////////////////////////////////
            nPos := aScan(aPrecos,AllTrim(SX7->X7_CDOMIN))
            If nPos > 0
                SX7->(RecLock("SX7",.F.))
                SX7->(DbDelete())
                SX7->(MsUnlock())   

                cTexto += "O gatilho entre o campo " + AllTrim(aPrecos[nInc]) +" e o campo " +;
                          AllTrim(SX7->X7_CDOMIN) + " foi deletado." + ENTER
            EndIf
            
            SX7->(DbSkip())
         EndDo
      EndIf
      
      //////////////////////////
      //Atualização dos campos//
      //////////////////////////
      If SX3->(DbSeek(aPrecos[nInc]))
      
         If !("AP104GATPRECO" $ Upper(SX3->X3_VALID))
            SX3->(RecLock("SX3",.F.))
 
            cValid := AllTrim(SX3->X3_VALID)
            If Empty(cValid)
               cValid := "Ap104GatPreco()"
            Else
               cValid += " .and. Ap104GatPreco()"
            EndIf
            
            SX3->X3_VALID := cValid
            SX3->(MsUnlock())

            cTexto += "A validação do campo " + AllTrim(aPrecos[nInc]) +" foi atualizada." + ENTER
         EndIf
      EndIf
      
   Next

   If Empty(cTexto)
      cTexto := "Não foram necessárias atualizações no dicionário de dados."
   EndIf
 
End Sequence

Return cTexto

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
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
                   
*---------------------------------------------*
