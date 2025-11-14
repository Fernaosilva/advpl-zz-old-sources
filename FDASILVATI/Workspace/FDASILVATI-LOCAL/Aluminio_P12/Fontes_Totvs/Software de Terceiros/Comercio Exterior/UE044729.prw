#INCLUDE "Protheus.ch"
/*
Funcao      : UE044729
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizações do Dicionário SX3.
Autor       : Julio de Paula Paz
Data/Hora   : 22/03/2007 - 09:00
Revisao     :
Obs.        :
*/
User Function UE044729() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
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
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cUso, cReserv, cOrdem1, cOrdem2

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEC_DSCMTS"))  // Pega X3_USADO E X3_RESERV.
      cUso := SX3->X3_USADO                       
      cReserv := SX3->X3_RESERV
   Else
      MsgStop("Campo 'EEC_DSCMTS' não localizado no dicionário SX3. As atualizações de dicionário não poderão ser realizadas.","Atenção")
      Break
   EndIf    
	
	// Pega Ultima ordem da tabela EEC	
   SX3->(DbSetOrder(1))	
	SX3->(MsSeek("EEC"+"Z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "EEC"
		cOrdem1  := Soma1(SX3->X3_ORDEM)
   Else
      cOrdem1  := "J0"
	EndIf
	
	// Pega Ultima ordem da tabela EEX
	SX3->(DbSetOrder(1))	
	SX3->(MsSeek("EEX"+"Z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "EEX"
		cOrdem2  := Soma1(SX3->X3_ORDEM)
   Else
      cOrdem2  := "30"
	EndIf   
   
   // Dados para inclusão de novos campos no dicionário SX3
   Aadd(aSX3,{"EEC",;	         //Arquivo
              cOrdem1,;				//Ordem
			     "EEC_PTCROM",;	   //Campo    
			     "C",;	            //Tipo
		        01,;	            //Tamanho
			     0,;				   	//Decimal
			     "CCPTC/CCROM",;    //Titulo
			     "CCPTC/CCROM",;	   //Titulo SPA
			     "CCPTC/CCROM",;	   //Titulo ENG
			     "ME. Amparada CCPTC/CCROM",;  //Descricao
			     "ME. Amparada CCPTC/CCROM",;  //Descricao SPA
			     "ME. Amparada CCPTC/CCROM",;  //Descricao ENG
			     "@!",;					//Picture
			     'Pertence("12")',;	//VALID
			     cUso,;				    	//USADO
			     '"2"',;				//RELACAO
			     ,;						//F3
			     01,;					//NIVEL
			     cReserv,;		    	//RESERV
			     ,;						//CHECK
			     ,;						//TRIGGER
			     "S",;					//PROPRI
			     "N",;					//BROWSE
			     "A",;					//VISUAL
			     "R",;					//CONTEXT
			     "N",;					//OBRIGAT
			     ,;						//VLDUSER
			     "1=Sim;2=Nao",;		//CBOX
			     "1=Si;2=No",;		//CBOX SPA
			     "1=Yes;2=No",;		//CBOX ENG
			     ,;						//PICTVAR
			     "lAltera",;			//WHEN
			     ,;						//INIBRW
			     ,;						//SXG
			     "5",;					//FOLDER			
			     "N"})					//PYME

   Aadd(aSX3,{"EEX",;	         //Arquivo
              cOrdem2,;				//Ordem
			     "EEX_PTCROM",;	   //Campo    
			     "C",;	            //Tipo
		        01,;	            //Tamanho
			     0,;				   	//Decimal
			     "CCPTC/CCROM",;    //Titulo
			     "CCPTC/CCROM",;	   //Titulo SPA
			     "CCPTC/CCROM",;	   //Titulo ENG
			     "ME. Amparada CCPTC/CCROM",;  //Descricao
			     "ME. Amparada CCPTC/CCROM",;  //Descricao SPA
			     "ME. Amparada CCPTC/CCROM",;  //Descricao ENG
			     "@!",;					//Picture
			     'Pertence("12")',;	//VALID
			     cUso,;			    	//USADO
			     '"2"',;				//RELACAO
			     ,;						//F3
			     01,;					//NIVEL
			     cReserv,;		    	//RESERV
			     ,;						//CHECK
			     ,;						//TRIGGER
			     "S",;					//PROPRI
			     "N",;					//BROWSE
			     "A",;					//VISUAL
			     "R",;					//CONTEXT
			     "N",;					//OBRIGAT
			     ,;						//VLDUSER
			     "1=Sim;2=Nao",;		//CBOX
			     "1=Si;2=No",;		//CBOX SPA
			     "1=Yes;2=No",;		//CBOX ENG
			     ,;						//PICTVAR
			     "lAltera",;			//WHEN
			     ,;						//INIBRW
			     ,;						//SXG
			     "1",;					//FOLDER			
			     "N"})					//PYME

   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
          If !dbSeek(aSX3[i,3])
		       lSX3	:= .T.
			    If !(aSX3[i,1]$cAlias)
				    cAlias += aSX3[i,1]+"/"
				    aAdd(aArqUpd,aSX3[i,1])
			    EndIf
			    RecLock("SX3",.T.)
			    For j:=1 To Len(aSX3[i])
				     If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL 
				        FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				     EndIf
			    Next j
			    dbCommit()
			    MsUnLock()
		 	    IncProc("Atualizando Dicionario de Dados...") //
		    EndIf
	    EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
End Sequence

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
