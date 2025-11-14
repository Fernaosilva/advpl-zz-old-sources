#INCLUDE "Protheus.ch"
/*
Funcao      : UI706161
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 29/07/2008 - 17:47
Revisao     :
Obs.        : 
*/
User Function UI706161()  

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
Autor       : Johann Wilfried Josefy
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
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 29/07/2008 - 17:42
Revisao     :
Obs.        :
*/

Static Function EECAtuSX3()
Local i
Local aCampos  :=  {  {"W1_PRECO"  ,"C7_PRECO"},;
                      {"W3_PRECO"  ,"C7_PRECO"},;
                      {"W5_PRECO"  ,"C7_PRECO"},;
                      {"W7_PRECO"  ,"C7_PRECO"},;
                      {"WE_PRECO"  ,"C7_PRECO"},;
                      {"W8_PRECO"  ,"C7_PRECO"},;
                      {"EIS_PRECO" ,"C7_PRECO"},;
                      {"EI5_PRECO" ,"C7_PRECO"},;
                      {"EI2_PRECO" ,"C7_PRECO"},;
                      {"WN_PRECO"  ,"C7_PRECO"},;
                      {"ED1_PRCUNI","C7_PRECO"},;
                      {"ED2_PRCUNI","C7_PRECO"}  }
                      
Private cTexto := ""               

SX3->(DbSetOrder(2))      
For i:= 1 to Len(aCampos)
   If DecimalDif(aCampos[i][1], aCampos[i][2])
      cTexto += "O campo " + aCampos[i][1] + " foi atualizado com sucesso." + CHR(10) + CHR(13)
   Else
      cTexto += "O campo " + aCampos[i][1] + " não foi alterado." + CHR(10) + CHR(13)
   EndIf   
Next

Return cTexto                               

/*
Funcao      : DecimalDif
Parametros  : cCpo1, cCpo2 
Retorno     : lSx3 = se .T., significa que são diferentes e que foi regravado com o tamanho/decimal/picture do SC7 correspondente
Objetivos   : Verifica se os tamanhos dos campos passados nos parâmetros são diferentes
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 29/07/2008 - 17:41
Revisao     :
Obs.        :
*/
Function DecimalDif(cCampo1,cCampo2)
Local nDecEIC   := 0
Local nDecFIN   := 0   
Local nTamEIC   := 0
Local nTamFIN   := 0
Local cPict1  
Local cPict2
Local aSX3      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lSX3      := .F.
     

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME" ,"X3_CONDSQL","X3_CHKSQL" }


SX3->(DbSetOrder(2))             
If SX3->(DbSeek(cCampo1))
   nTamEIC := SX3->X3_TAMANHO
   nDecEIC := SX3->X3_DECIMAL
   cPict1  := SX3->X3_PICTURE
EndIf

If SX3->(DbSeek(cCampo2))
   nTamFIN := SX3->X3_TAMANHO
   nDecFIN := SX3->X3_DECIMAL
   cPict2  := SX3->X3_PICTURE
EndIf   

If nDecEIC > 0 .And. nDecFIN > 0 .And. (nDecEIC <> nDecFIN) .And. (nDecFIN > nDecEIC)
   If SX3->(MsSeek(cCampo1))         
      Aadd(aSX3,{ SX3->X3_ARQUIVO ,;
                  SX3->X3_ORDEM,;
                  SX3->X3_CAMPO,;
                  SX3->X3_TIPO,;
                  nTamFIN,;
                  nDecFIN,;
                  SX3->X3_TITULO,;
                  SX3->X3_TITSPA,;
                  SX3->X3_TITENG,;
                  SX3->X3_DESCRIC,;
                  SX3->X3_DESCSPA,;
                  SX3->X3_DESCENG,;
                  cPict2,;
                  SX3->X3_VALID,;
                  SX3->X3_USADO,;
                  SX3->X3_RELACAO,;
                  SX3->X3_F3,; 
                  SX3->X3_NIVEL,;
                  SX3->X3_RESERV,;
                  SX3->X3_CHECK,;
                  SX3->X3_TRIGGER,;
                  SX3->X3_PROPRI,;
                  SX3->X3_BROWSE,;
                  SX3->X3_VISUAL,;
                  SX3->X3_CONTEXT,;
                  SX3->X3_OBRIGAT,;
                  SX3->X3_VLDUSER,;
                  SX3->X3_CBOX,;
                  SX3->X3_CBOXSPA,;
                  SX3->X3_CBOXENG,;
                  SX3->X3_PICTVAR,;
                  SX3->X3_WHEN,;
                  SX3->X3_INIBRW,;
                  SX3->X3_GRPSXG,;
                  SX3->X3_FOLDER,;
                  SX3->X3_PYME,;
                  SX3->X3_CONDSQL,;
                  SX3->X3_CHKSQL  })
   Else
      cTexto += "ATENÇÃO: O campo " + cCampo1 + " não está cadastrado no sistema!"      
   EndIf
EndIf
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If SX3->(dbSeek(aSX3[i,3]))
		     lSX3	:= .T.
			 If SX3->(RecLock("SX3",.F.))
   			    For j:=1 To Len(aSX3[i])
				    If SX3->(FieldPos(aEstrut[j]))>0 .And. aSX3[i,j] != NIL
				      	SX3->(FieldPut(SX3->(FieldPos(aEstrut[j])),aSX3[i,j]))
   				    EndIf
			    Next j
			    SX3->(dbCommit())
			    SX3->(MsUnLock())
   			    If !(aSX3[i,1]$cAlias)
				   cAlias += aSX3[i,1]+"/"
				   aAdd(aArqUpd,aSX3[i,1])
			    EndIf
			 EndIf
		 	 IncProc("Atualizando Dicionario de Dados...") 
		  Endif
	   EndIf
   Next i
   

Return lSX3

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
