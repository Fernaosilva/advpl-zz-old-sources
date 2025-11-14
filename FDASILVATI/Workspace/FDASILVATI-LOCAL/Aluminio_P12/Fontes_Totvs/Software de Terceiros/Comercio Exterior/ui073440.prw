#INCLUDE "Protheus.ch"
/*
Funcao      : UI073440
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Elizabete de Oliveira Brito
Data/Hora   : 21/05/2008
Revisao     :
Obs.        :
*/
User Function UI073440() 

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
Autor       : Elizabete de Oliveira Brito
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
			 cTexto += EICAtuSX3()
			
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
Funcao      : EICAtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Elizabete de Oliveira Brito	
Data/Hora   : 21/05/2008
Revisao     :
Obs.        :
*/
*-------------------------*
Static Function EICAtuSX3()
*-------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local cFolder        := ''
Local nI

Begin Sequence 

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
    
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))
     
   If SX3->(MsSeek("W9_FRETEIN"))
      cOrdem := SX3->X3_ORDEM
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
               
   cOrdem := STRZERO(VAL(cOrdem)+1,2)
   //Criacao de novos campos na tabela SW9
   Aadd(aSX3,{"SW9",;	                //Arquivo
              cOrdem,;			    	//Ordem
			  "W9_SEGINC",;				//Campo
			  "C",;			            //Tipo
		      01,;			            //Tamanho
			  00,;					    //Decimal
			  "Seguro Incl.",;          //Titulo
			  "Seguro Incl.",;	        //Titulo SPA
			  "Seguro Incl.",;		    //Titulo ENG
			  "Seguro Incluso",;	  	//Descricao
			  "Seguro Incluido",;	    //Descricao SPA
			  "Insurance Included",;	//Descricao ENG
			  "9",; 					//Picture
			  'Pertence("12") .AND. DI500INVVALID()',; //VALID
			  cUsado,;					//USADO
			  '"2"',;					//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "1=Sim;2=Nao",;			//CBOX
			  "1=Si;2=No"  ,;			//CBOX SPA
			  "1=Yes;2=No" ,;			//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;						//FOLDER
			  "N"})						//PYME

   Aadd(aSX3,{"SW9",;	                //Arquivo
              cOrdem,;			    	//Ordem
			  "W9_SEGURO",;				//Campo
			  "N",;			            //Tipo
		      15,;			            //Tamanho
			  2,;					    //Decimal
			  "Seguro",;		        //Titulo
			  "Seguro",;	    	    //Titulo SPA
			  "Seguro",;		    	//Titulo ENG
			  "Seguro",;	  			//Descricao
			  "Seguro",;			    //Descricao SPA
			  "Seguro",;				//Descricao ENG
			  "@E 999,999,999,999.99",; //Picture
			  'Positivo() .AND. DI500INVVALID()',; //VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "",;						//PROPRI
			  "S",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;						//FOLDER
			  "N"})						//PYME

   //Criacao de novo campo na tabela SW8
   Aadd(aSX3,{"SW8",;	                //Arquivo
              "78",;			    	//Ordem
			  "W8_SEGURO",;				//Campo
			  "N",;			            //Tipo
		      15,;			            //Tamanho
			  2,;					    //Decimal
			  "Seguro",;		        //Titulo
			  "Seguro",;	    	    //Titulo SPA
			  "Seguro",;		    	//Titulo ENG
			  "Seguro",;	  			//Descricao
			  "Seguro",;			    //Descricao SPA
			  "Seguro",;				//Descricao ENG
			  "@E 999,999,999,999.99",; //Picture
			  "",;                      //VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "",;						//PROPRI
			  "S",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  "",;						//FOLDER
			  "N"})						//PYME			  
			  
   IF cPaisLoc <> "BRA"
      //Criacao de novo campo na tabela EZZ
      Aadd(aSX3,{"EZZ",;	                //Arquivo
                 "17" ,;			    	//Ordem
			     "EZZ_SEGURO",;				//Campo
			     "N",;			            //Tipo
		         15,;			            //Tamanho
			     2,;					    //Decimal
			     "Seguro",;			        //Titulo
			  	 "Seguro",;		    	    //Titulo SPA
			  	 "Seguro",;			    	//Titulo ENG
			  	 "Seguro",;		  			//Descricao
			  	 "Seguro",;				    //Descricao SPA
			  	 "Seguro",;					//Descricao ENG
			  	 "@E 999,999,999,999.99",;  //Picture
			  	 "Positivo() .AND. DI600INVVALID()",; //VALID
			  	 cUsado,;					//USADO
			  	 "",;						//RELACAO
			  	 "",;						//F3
			  	 1,;						//NIVEL
			  	 cReserv,;					//RESERV
			  	 "",;						//CHECK
			  	 "",;						//TRIGGER
			   	 "",;						//PROPRI
			     "S",;						//BROWSE
			     "A",;						//VISUAL
			     "R",;						//CONTEXT
			     "",;						//OBRIGAT
			     "",;						//VLDUSER
			     "",;						//CBOX
			     "",;						//CBOX SPA
			     "",;						//CBOX ENG
			     "",;						//PICTVAR
			     "",;						//WHEN
			     "",;						//INIBRW
			     "",;						//SXG
			     "",;						//FOLDER
			     "N"})						//PYME		   			  
   ENDIF

   //Criacao de novo campo na tabela SW6
   If SX3->(MsSeek("W6_OUTDESP"))
      cOrdem := SX3->X3_ORDEM
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_FOLDER"  $ SX3->(FieldName(nI))
		     cFolder := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
               
   Aadd(aSX3,{"SW6",;	                //Arquivo
              cOrdem,;			    	//Ordem
			  "W6_SEGINV",;				//Campo
			  "N",;			            //Tipo
		      15,;			            //Tamanho
			  2,;					    //Decimal
			  "Seguro Inv.",;	        //Titulo
			  "Seguro Inv.",;    	    //Titulo SPA
			  "Seguro Inv.",;	    	//Titulo ENG
			  "Seguro da Invoice",;		//Descricao
			  "Seguro da Invoice",;	    //Descricao SPA
			  "Seguro da Invoice",;		//Descricao ENG
			  "@E 999,999,999,999.99",; //Picture
			  "",;                      //VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "",;						//PROPRI
			  "N",;						//BROWSE
			  "V",;						//VISUAL
			  "",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  cFolder,;				//FOLDER
			  "N"})						//PYME			 
			  
   //Criacao de novo campo na tabela SW4
   If SX3->(MsSeek("W4_FREINC")) .OR. SX3->(MsSeek("W4_FRETEIN"))
      cOrdem := SX3->X3_ORDEM
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_FOLDER"  $ SX3->(FieldName(nI))
		     cFolder := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
               
   Aadd(aSX3,{"SW4",;	                //Arquivo
              cOrdem,;			    	//Ordem
			  "W4_SEGINC",;				//Campo
			  "C",;			            //Tipo
		      01,;			            //Tamanho
			  00,;					    //Decimal
			  "Seguro Incl.",;          //Titulo
			  "Seguro Incl.",;	        //Titulo SPA
			  "Seguro Incl.",;		    //Titulo ENG
			  "Seguro Incluso",;	  	//Descricao
			  "Seguro Incluido",;	    //Descricao SPA
			  "Insurance Included",;	//Descricao ENG
			  "9",; 					//Picture
			  'Pertence("12")',;        //VALID
			  cUsado,;					//USADO
			  '"2"',;					//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "S",;						//PROPRI
			  "N",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "1=Sim;2=Nao",;			//CBOX
			  "1=Si;2=No"  ,;			//CBOX SPA
			  "1=Yes;2=No" ,;			//CBOX ENG
			  "",;						//PICTVAR
			  "",;						//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  cFolder,;					//FOLDER
			  "N"})						//PYME

   Aadd(aSX3,{"SW4",;	                //Arquivo
              cOrdem,;			    	//Ordem
			  "W4_SEGURO",;				//Campo
			  "N",;			            //Tipo
		      15,;			            //Tamanho
			  2,;					    //Decimal
			  "Seguro",;		        //Titulo
			  "Seguro",;	    	    //Titulo SPA
			  "Seguro",;		    	//Titulo ENG
			  "Seguro",;	  			//Descricao
			  "Seguro",;			    //Descricao SPA
			  "Seguro",;				//Descricao ENG
			  "@E 999,999,999,999.99",; //Picture
			  'Positivo()',;            //VALID
			  cUsado,;					//USADO
			  "",;						//RELACAO
			  "",;						//F3
			  1,;						//NIVEL
			  cReserv,;					//RESERV
			  "",;						//CHECK
			  "",;						//TRIGGER
			  "",;						//PROPRI
			  "S",;						//BROWSE
			  "A",;						//VISUAL
			  "R",;						//CONTEXT
			  "",;						//OBRIGAT
			  "",;						//VLDUSER
			  "",;						//CBOX
			  "",;						//CBOX SPA
			  "",;						//CBOX ENG
			  "",;						//PICTVAR
			  "! INCLUI",;				//WHEN
			  "",;						//INIBRW
			  "",;						//SXG
			  cFolder,;					//FOLDER
			  "N"})						//PYME

			  
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
			 RecLock("SX3",.T.)
		  Else
   			 RecLock("SX3",.F.)
   	      Endif
 	      lSX3	:= .T.
		  If !(aSX3[i,1]$cAlias)
		 	 cAlias += aSX3[i,1]+"/"
 			 aAdd(aArqUpd,aSX3[i,1])
		  EndIf
		  For j:=1 To Len(aSX3[i])
			  If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
				 FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			  EndIf
		  Next j
		  dbCommit()
		  MsUnLock()
		  IncProc("Atualizando Dicionario de Dados...") //
	   EndIf
   Next i         
   If SX3->(DbSeek("W9_INCOTER")) .AND. !("DI500INVVALID()" $ SX3->X3_VALID)
   	  RecLock("SX3",.F.)
   	  SX3->X3_VALID := ALLTRIM(SX3->X3_VALID) + " .AND. DI500INVVALID()"
      MsUnLock()
   Endif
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















