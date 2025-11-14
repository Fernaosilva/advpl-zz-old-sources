#INCLUDE "Protheus.ch"
#include "EEC.CH"
#include "EECRDM.CH"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024

/*
Funcao      : UF071111
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização de dicionário para manutenção de contratos (EFF)
Autor       : Caio César Henrique
Data/Hora   : 12/05/2008 - 16:00
Revisao     :
Obs.        :
*/
User Function UF071111() 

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
       On Init If(lHistorico,((Processa({|lEnd| EFFProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.)) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence
	   
Return

/*
Funcao      : EFFProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
Revisao     :
Obs.        :
*/

Static Function EFFProc(lEnd)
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
			 nModulo := 30 //SIGAEFF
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
Autor       : Caio César Henrique
Data/Hora   : 12/05/2008 - 16:00
Revisao     :
Obs.        :
*/

Static Function EECAtuSX3()

Local i,j        := 0    
Local aSX7       := {}
Local aSX7Estrut := {}                      
Local cTexto     := ''  
Local lSX7		 := .F.

Begin Sequence

SX3->(DbSetOrder(2))

   If SX3->(DBSeek("EF1_EXPORT"))  
      RecLock("SX3",.F.)
      SX3->X3_VALID := 'ExistCpo("SA2",M->EF1_EXPORT)'
      SX3->(MSUnLock())
      cTexto += "Campo EF1_EXPORT foi atualizado com sucesso."+CHR(13)+CHR(10)
   EndIf
                             
   If SX3->(DBSeek("EF1_LOJA"))  
      RecLock("SX3",.F.)
      SX3->X3_RELACAO := ""
      SX3->(MSUnLock())
      cTexto += "Campo EF1_LOJA foi atualizado com sucesso."+CHR(13)+CHR(10)
   EndIf   
   
   aSX7Estrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE",;
         	      "X7_CONDIC","X7_PROPRI"} 
         	      
   SX7->(DbSetOrder(1))      	      
         	      
   If !SX7->(DbSeek("EF1_EXPORT"+"002"))         	      

   Aadd(aSX7,{"EF1_EXPORT",;                               //CAMPO
              "002",;		            			       //SEQUENCIA
			  'IF(EMPTY(M->EF1_EXPORT),"",SA2->A2_LOJA)',; //REGRA
			  "EF1_LOJA",;   		                       //CONTRA-DOMINIO
		      "P",;			                               //TIPO
			  "S",;							               //SEEK
			  "SA2",;                                      //ALIAS
			  1,;	                                       //ORDEM
			  'xFilial("SA2")+M->EF1_EXPORT',;             //CHAVE
			  "",;                                         //CONDIÇÂO
			  "S"})                                        //PROPRI                    
         
   ProcRegua(Len(aSX7))

   SX7->(DbSetOrder(1))	

   For i:= 1 To Len(aSX7)
       If !Empty(aSX7[i][1])
		  If SX7->(dbSeek(aSX7[i,1]))
		     lSX7	:= .T.
			 RecLock("SX7",.T.)
			 For j:=1 To Len(aSX7[i])
				 If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != NIL
					FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Gatilhos...") //
		  Endif
	   EndIf
   Next i
      
      cTexto += "Gatilho sequência 002 do campo EF1_EXPORT criado com sucesso."+CHR(13)+CHR(10)
   Else 
      cTexto += "Gatilho sequência 002 do campo EF1_EXPORT já existe na base."+CHR(13)+CHR(10)			  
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