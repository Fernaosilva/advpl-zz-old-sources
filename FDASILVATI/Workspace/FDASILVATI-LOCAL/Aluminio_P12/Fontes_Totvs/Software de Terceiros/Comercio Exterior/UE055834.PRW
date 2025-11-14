#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UD050658
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados do Protheus
Autor       : Julio de Paula Paz
Data/Hora   : 14/11/2007
Revisao     :
Obs.        :
*/

User Function UE055834 ()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo."+;
                            "Faça um backup dos dicionários e da Base de Dados antes da atualização.",;
                            "Atenção")
   lEmpenho		:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| UPDProc(@lEnd)},;
                                         "Processando",;
                                         "Aguarde , Processando Preparação dos Arquivos",;
                                         .F.) , Final("Atualização efetuada.")),;
                                         oMainWnd:End())
End Sequence

Return

/*
Funcao      : UPDProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Julio de Paula Paz
Data/Hora   : 14/11/2007
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0

Local aChamados := {{29, {|| AtualizaSX() }}}
                              
Private NL := CHR(13) + CHR(10)

Begin Sequence

   ProcRegua(1)
   
   IncProc("Verificando integridade dos dicionários...")
   
   If ( lOpen := MyOpenSm0Ex() )

      dbSelectArea("SM0")
	  dbGotop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		 EndIf			
		 dbSkip()
	  EndDo	
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 
	  		 /* Neste ponto o sistema disparará as funções
	  		    contidas no array aChamados para cada 
	  		    módulo. */
	  		 
	  		 For i := 1 To Len(aChamados)
  	  		    nModulo := aChamados[i,1]
  	  		    ProcRegua(1)
			    IncProc("Analisando Dicionario de Dados...")
			    cTexto += EVAL( aChamados[i,2] )
			 Next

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
					Aviso("Atencao","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+;
					      aArqUpd[nx] +;
					      ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2) 
					      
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
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Julio de Paula Paz
Data/Hora   : 14/11/2007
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
      Aviso( "Atencao", "Nao foi possível a abertura da tabela de empresas de forma exclusiva.", { "Ok" }, 2 )
   EndIf                                 
End Sequence

Return(lOpen) 

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a atualização dos dicionários.
Autor       : Julio de Paula Paz
Data/Hora   : 14/11/2007
Revisao     :
Obs.        :
*/
*-------------------------*
Static Function AtualizaSX()
*-------------------------*
Local aSIX           := {}
Local aSX2           := {}  
Local aSX3           := {}  
Local aSX6           := {}  
Local aSX7           := {}  
Local aSXB           := {}  
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSIX	         := .F.
Local lSX2	         := .F.
Local lSX3	         := .F.
Local lSX6	         := .F.
Local lSX7	         := .F.
Local lSXB	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cResFil, cUsFil,cObrFil
Local cResObrig, cUsObrig,cObrObrig
Local cResNorm, cUsNorm,cObrNorm
Local cResNBrow, cUsNBrow,cObrNBrow
Local aHelp := {}
Local lDelInd   := .F.
Local NL := CHR(13) + CHR(10)
Local nI

Begin Sequence       
   // Atualiza SX2 
   aEstrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criacao de novo campo na tabela EES
   Aadd(aSX2,{"EYU",;    //Chave
              "\DATA\",; //Pasta
	          "EYU010",; //Arquivo
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descrição
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descricao SPA
              "DADOS FABR.ITENS EMBARQUE EXP.",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
                   ,; //Unico
                   }) //PYME

   ProcRegua(Len(aSX2))

   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  If !SX2->(dbSeek(aSX2[i,1]))
		     lSX2	:= .T.
			 If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
				aAdd(aArqUpd,aSX2[i,1])
			 EndIf
			 RecLock("SX2",.T.)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i

   If lSX2
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
//End Sequence

//Return cTexto
//********
 //Cria campos SX3
 aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
   SX3->(DbSetOrder(2))     
   cResFil := ""
   cUsFil  := ""
   cObrFil := ""
   If SX3->(MsSeek("EEC_FILIAL"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResFil := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   cResObrig := ""
   cUsObrig  := ""
   cObrObrig := ""
   If SX3->(MsSeek("EEC_PREEMB"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResObrig := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsObrig  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrObrig  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIF
   cResNorm := ""
   cUsNorm := ""
   cObrNorm := ""
   If SX3->(MsSeek("EEC_DTPROC"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResNorm := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsNorm  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrNorm  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIF

   cResNBrow := ""
   cUsNBrow := ""
   cObrNBrow := ""
   If SX3->(MsSeek("EEC_ENDIMP"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cResNBrow := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsNBrow  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
	      If "X3_OBRIGAT"  $ SX3->(FieldName(nI))
		     cObrNBrow  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIF

   //Criacao de Campos da Tabela EYU.
   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "01",;								//Ordem
			  "EYU_FILIAL",;						//Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Filial",;    				        //Titulo
			  "Sucursal",;  				        //Titulo SPA
			  "Branch",;	    				    //Titulo ENG
			  "Filial do Sistema",;                 //Descricao
			  "Sucursal ",;                         //Descricao SPA
			  "Branch ",;		                    //Descricao ENG
  			  "",;								    //Picture
  		      "",;  		                            //VALID 
			  cUsFil,;				             	//USADO
			  "",;    					            //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResFil,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrFil,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME
   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "02",;								//Ordem
			  "EYU_PREEMB",;						//Campo
			  "C",;			        				//Tipo
		       20,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Processo",;    				        //Titulo
			  "Processo",;  				        //Titulo SPA
			  "Processo",;	    				    //Titulo ENG
			  "Processo de Exportacao",;            //Descricao
			  "Processo de Exportacao",;            //Descricao SPA
			  "Processo de Exportacao",;            //Descricao ENG
  			  "@!",;								//Picture
  		      "",;  		                        //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "EEC",;						        //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME
   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "03",;								//Ordem
			  "EYU_SEQEMB",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Seq.Embarq.",;    				        //Titulo
			  "Seq.Embarq.",;  				        //Titulo SPA
			  "Seq.Embarq.",;	    				    //Titulo ENG
			  "Ordem de embarque",;                 //Descricao
			  "Ordem de embarque",;                 //Descricao SPA
			  "Ordem de embarque",;                 //Descricao ENG
  			  "@R !!!!!!",;							//Picture
  		      "",;  		                        //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME                 

/*   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "04",;								//Ordem
			  "EYU_PR_DES",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descricao",;    				        //Titulo
			  "Descricao",;  				        //Titulo SPA
			  "Descricao",;	    				    //Titulo ENG
			  "Codigo Memo Descric. Prod",;                 //Descricao
			  "Codigo Memo Descric. Prod",;                 //Descricao SPA
			  "Codigo Memo Descric. Prod",;                 //Descricao ENG
  			  "",;							//Picture
  		      "",;  		                        //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 
  */
   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "04",;								//Ordem
			  "EYU_PR_DES",;						//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descricao",;    				        //Titulo
			  "Descricao",;  				        //Titulo SPA
			  "Descricao",;	    				    //Titulo ENG
			  "Codigo Memo Descric. Prod",;                 //Descricao
			  "Codigo Memo Descric. Prod",;                 //Descricao SPA
			  "Codigo Memo Descric. Prod",;                 //Descricao ENG
  			  "",;							//Picture
  		      "",;  		                        //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "05",;								//Ordem
			  "EYU_TIPO",;		    				//Campo
			  "C",;			        				//Tipo
		       1,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Tipo",;    				            //Titulo
			  "Tipo",;  				            //Titulo SPA
			  "Tipo",;	    				        //Titulo ENG
			  "Tipo",;                              //Descricao
			  "Tipo",;                              //Descricao SPA
			  "Tipo",;                              //Descricao ENG
  			  "@!",;							    //Picture
  		      'AE109VlFabr("EYU_TIPO") .And. Pertence("12")',; //VALID
              cUsObrig,;				             	//USADO
			  '"1"',;      			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL	  
			  cResObrig,;				            //RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "1=Empresa Industrial-Intermediaria;2=Fabricante-Intermediario",; //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "06",;								//Ordem
			  "EYU_FABR",;		    				//Campo
			  "C",;			        				//Tipo
		       6,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Fabricante",;    				    //Titulo
			  "Fabricante",;  				        //Titulo SPA
			  "Fabricante",;	    				//Titulo ENG
			  "Fabricante",;                        //Descricao
			  "Fabricante",;                        //Descricao SPA
			  "Fabricante",;                        //Descricao ENG
  			  "@!",;						        //Picture
  		      'Vazio() .Or. ExistCpo("SA2")',;      //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "FOR",;						            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "S",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "07",;								//Ordem
			  "EYU_FA_LOJ",;		   				//Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Loja Fabr.",;    				    //Titulo
			  "Loja Fabr.",;  				        //Titulo SPA
			  "Loja Fabr.",;	    				//Titulo ENG
			  "Loja Fabricante",;                   //Descricao
			  "Loja Fabricante",;                   //Descricao SPA
			  "Loja Fabricante",;                   //Descricao ENG
  			  "@!",;						        //Picture
  		      'Vazio() .Or. ExistCpo("SA2",M->EYU_FABR+M->EYU_FA_LOJ)',; //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "S",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;	    				            //CONTEXT
			  cObrNorm,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "08",;								//Ordem
			  "EYU_FA_DES",;		   				//Campo
			  "C",;			        				//Tipo
		       20,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Nome Fabr.",;    				    //Titulo
			  "Nome Fabr.",;  				        //Titulo SPA
			  "Nome Fabr.",;	    				//Titulo ENG
			  "Nome Fantasia Fabricante",;          //Descricao
			  "Nome Fantasia Fabricante",;          //Descricao SPA
			  "Nome Fantasia Fabricante",;          //Descricao ENG
  			  "@!",;						        //Picture
  		      "",; //VALID
			  cUsNBrow,;				             	//USADO
			  'POSICIONE("SA2",1,XFILIAL("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_NREDUZ")',;  //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResNBrow,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "V",;						            //VISUAL
			  "V",;						            //CONTEXT
			  cObrNBrow,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "09",;								//Ordem
			  "EYU_CNPJ",;		   				//Campo
			  "C",;			        				//Tipo
		       14,;	                				//Tamanho
			   0,;				  					//Decimal
			  "CNPJ Fabr.",;    				    //Titulo
			  "CNPJ Fabr.",;  				        //Titulo SPA
			  "CNPJ Fabr.",;	    				//Titulo ENG
			  "CNPJ Fabricante",;                   //Descricao
			  "CNPJ Fabricante",;                   //Descricao SPA
			  "CNPJ Fabricante",;                   //Descricao ENG
  			  "@R 99.999.999/9999-99",;				//Picture
  		      'AE109VlFabr("EYU_CNPJ")',;           //VALID
			  cUsObrig,;				             	//USADO
			  "",;       			                //RELACAO
			  "",;						            //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "10",;								//Ordem
			  "EYU_UF",;		   				    //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unid.Federac",;    				    //Titulo
			  "Unid.Federac",;  				    //Titulo SPA
			  "Unid.Federac",;	    				//Titulo ENG
			  "Unidade Federacao Fabrica",;         //Descricao
			  "Unidade Federacao Fabrica",;         //Descricao SPA
			  "Unidade Federacao Fabrica",;         //Descricao ENG
  			  "@!",;				                //Picture
  		      'ExistCpo("SX5","12"+M->EYU_UF)',;    //VALID
			  cUsObrig,;				             	//USADO
			  "",;       			                //RELACAO
			  "12",;						        //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "11",;								//Ordem
			  "EYU_ATOCON",;		   				    //Campo
			  "C",;			        				//Tipo
		       13,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Ato Concesso",;    				    //Titulo
			  "Ato Concesso",;  				    //Titulo SPA
			  "Ato Concesso",;	    				//Titulo ENG
			  "Ato Concessorio Mod. Susp",;         //Descricao
			  "Ato Concessorio Mod. Susp",;         //Descricao SPA
			  "Ato Concessorio Mod. Susp",;         //Descricao ENG
  			  "9999999999999",;				        //Picture
  		      '',;                                  //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "EI1",;						        //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "12",;								//Ordem
			  "EYU_PROD",;		   				    //Campo
			  "C",;			        				//Tipo
		       15,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Cod.Produto",;    				    //Titulo
			  "Cod.Produto",;  				        //Titulo SPA
			  "Cod.Produto",;	    				//Titulo ENG
			  "Codigo do Produto",;                 //Descricao
			  "Codigo do Produto",;                 //Descricao SPA
			  "Codigo do Produto",;                 //Descricao ENG
  			  "@!",;				                //Picture
  		      'Vazio() .Or. ExistCpo("SB1")',;                                  //VALID
			  cUsNorm,;				             	//USADO
			  "",;       			                //RELACAO
			  "EYUPRD",;					        //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "S",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "13",;								//Ordem
			  "EYU_VM_DES",;		   				    //Campo
			  "M",;			        				//Tipo
		       60,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Desc.Prod.",;    				    //Titulo
			  "Desc.Prod.",;  				        //Titulo SPA
			  "Desc.Prod.",;	    				//Titulo ENG
			  "Descricao do Produto Inte",;                 //Descricao
			  "Descricao do Produto Inte",;                 //Descricao SPA
			  "Descricao do Produto Inte",;                 //Descricao ENG
  			  "",;				                            //Picture
  		      '',;                                          //VALID
			  cUsNBrow,;				             	        //USADO
			  'EECINIPAD("EYU_VM_DES")',;       			//RELACAO
			  "",;					                //F3
			  1,;						            //NIVEL
			  cResNBrow,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "V",;						            //CONTEXT
			  cObrNBrow,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "14",;								//Ordem
			  "EYU_POSIPI",;		 			    //Campo
			  "C",;			        				//Tipo
		       10,;	                				//Tamanho
			   0,;				  					//Decimal
			  "NCM",;    				            //Titulo
			  "NCM",;  				                //Titulo SPA
			  "NCM",;	    				        //Titulo ENG
			  "NCM Produto Intermediario",;                 //Descricao
			  "NCM Produto Intermediario",;                 //Descricao SPA
			  "NCM Produto Intermediario",;                 //Descricao ENG
  			  "@R 9999.99.99",;				                //Picture
  		      'Vazio() .OR.ExistCpo("SYD",M->EYU_POSIPI)',; //VALID
			  cUsObrig,;				             	        //USADO
			  '',;       		                	//RELACAO
			  "SYD",;					            //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "S",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;				            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 
   
   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "15",;								//Ordem
			  "EYU_NCMDES",;		 			    //Campo
			  "C",;			        				//Tipo
		       40,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Descric. NCM",;    				    //Titulo
			  "Descric. NCM",;  				    //Titulo SPA
			  "Descric. NCM",;	    				//Titulo ENG
			  "Descricao NCM",;                     //Descricao
			  "Descricao NCM",;                     //Descricao SPA
			  "Descricao NCM",;                     //Descricao ENG
  			  "@!",;				                //Picture
  		      '',;                                  //VALID
			  cUsNBrow,;				             	//USADO
			  'POSICIONE("SYD",1,XFILIAL("SYD")+M->EYU_POSIPI,"YD_DESC_P")',;  //RELACAO
			  "",;					                //F3
			  1,;						            //NIVEL
			  cResNBrow,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "V",;						            //VISUAL
			  "V",;						            //CONTEXT
			  cObrNBrow,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "16",;								//Ordem
			  "EYU_NCM_UM",;		 			    //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unidade NCM",;    				    //Titulo
			  "Unidade NCM",;  				    //Titulo SPA
			  "Unidade NCM",;	    				//Titulo ENG
			  "Unidade NCM",;                     //Descricao
			  "Unidade NCM",;                     //Descricao SPA
			  "Unidade NCM",;                     //Descricao ENG
  			  "@!",;				                //Picture
  		      'Vazio() .OR. ExistCpo("SAH",M->EYU_NCM_UM)',;                                  //VALID
			  cUsNorm,;				             	//USADO
			  '',;                                  //RELACAO
			  "SAH",;					            //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "17",;								//Ordem
			  "EYU_QTD",;		 			        //Campo
			  "N",;			        				//Tipo
		       15,;	                				//Tamanho
			   3,;				  					//Decimal
			  "Qtd.Intermed",;    				    //Titulo
			  "Qtd.Intermed",;  			        //Titulo SPA
			  "Qtd.Intermed",;	    				//Titulo ENG
			  "Quantidade Produto Interm",;         //Descricao
			  "Quantidade Produto Interm",;         //Descricao SPA
			  "Quantidade Produto Interm",;         //Descricao ENG
  			  "@E 999,999,999.999",;                //Picture
  		      '',;                                  //VALID
			  cUsObrig,;				             	//USADO
			  '',;                                  //RELACAO
			  "",;					                //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "18",;								//Ordem
			  "EYU_UMPROD",;		 			        //Campo
			  "C",;			        				//Tipo
		       2,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Unid.Med.Pro",;    				    //Titulo
			  "Unid.Med.Pro",;  			        //Titulo SPA
			  "Unid.Med.Pro",;	    				//Titulo ENG
			  "Unidade Medida do Produto",;         //Descricao
			  "Unidade Medida do Produto",;         //Descricao SPA
			  "Unidade Medida do Produto",;         //Descricao ENG
  			  "@!",;                                //Picture
  		      'Vazio() .OR. ExistCpo("SAH",M->EYU_UMPROD)',;  //VALID
			  cUsObrig,;				             	//USADO
			  '',;                                  //RELACAO
			  "SAH",;					            //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "19",;								//Ordem
			  "EYU_QTDPRO",;		 			    //Campo
			  "N",;			        				//Tipo
		       15,;	                				//Tamanho
			   3,;				  					//Decimal
			  "Qtd.Prod.Fin",;    				    //Titulo
			  "Qtd.Prod.Fin",;  			        //Titulo SPA
			  "Qtd.Prod.Fin",;	    				//Titulo ENG
			  "Quantidade Produto Final",;          //Descricao
			  "Quantidade Produto Final",;          //Descricao SPA
			  "Quantidade Produto Final",;          //Descricao ENG
  			  "@E 999,999,999.999",;                //Picture
  		      'AE109VlFabr("EYU_QTDPRO")',;         //VALID
			  cUsObrig,;				             	//USADO
			  '',;                                  //RELACAO
			  "",;   					            //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "20",;								//Ordem
			  "EYU_MOEDA",;		 			        //Campo
			  "C",;			        				//Tipo
		       3,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Moeda",;    				            //Titulo
			  "Moeda",;  			                //Titulo SPA
			  "Moeda",;	    			         	//Titulo ENG
			  "Moeda",;                             //Descricao
			  "Moeda",;                             //Descricao SPA
			  "Moeda",;                             //Descricao ENG
  			  "@!",;                                //Picture
  		      'NaoVazio() .AND. EXISTCPO("SYF")',;  //VALID			
			  cUsObrig,;				             	//USADO
			  '',;                                  //RELACAO
			  "SYF",;   					        //F3
			  1,;						            //NIVEL
			  cResObrig,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrObrig,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "21",;								//Ordem
			  "EYU_DTNF",;		 			        //Campo
			  "D",;			        				//Tipo
		       8,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Data N.F.",;    				        //Titulo
			  "Data N.F.",;  			            //Titulo SPA
			  "Data N.F.",;	    			        //Titulo ENG
			  "Data Nota Fisc. Forn. Pro",;         //Descricao
			  "Data Nota Fisc. Forn. Pro",;         //Descricao SPA
			  "Data Nota Fisc. Forn. Pro",;         //Descricao ENG
  			  "@D",;                                //Picture
  		      'AE109VlFabr("EYU_VALOR")',;          //VALID
			  cUsNorm,;				             	//USADO
			  '',;                                  //RELACAO
			  "",;      					        //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "22",;								//Ordem
			  "EYU_VALOR",;		 			        //Campo
			  "N",;			        				//Tipo
		       17,;	                				//Tamanho
			   2,;				  					//Decimal
			  "Valor Total",;    				    //Titulo
			  "Valor Total",;  			            //Titulo SPA
			  "Valor Total",;	    			    //Titulo ENG
			  "Valor Total Produto",;               //Descricao
			  "Valor Total Produto",;               //Descricao SPA
			  "Valor Total Produto",;               //Descricao ENG
  			  "@E 999,999,999,999.99",;             //Picture
  		      'AE109VlFabr("EYU_VALOR")',;          //VALID
			  cUsNorm,;				             	//USADO
			  '',;                                  //RELACAO
			  "",;      					        //F3
			  1,;						            //NIVEL
			  cResNorm,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "S",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNorm,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  

   Aadd(aSX3,{"EYU",;	            				//Arquivo
              "23",;								//Ordem
			  "EYU_SEQED3",;		 			    //Campo
			  "C",;			        				//Tipo
		       3,;	                				//Tamanho
			   0,;				  					//Decimal
			  "Seq. A.C.",;    				        //Titulo
			  "Seq. A.C.",;  			            //Titulo SPA
			  "Seq. A.C.",;	    			        //Titulo ENG
			  "Sequencia no Ato Conc.",;            //Descricao
			  "Sequencia no Ato Conc.",;            //Descricao SPA
			  "Sequencia no Ato Conc.",;            //Descricao ENG
  			  "999",;                               //Picture
  		      '',;                                  //VALID
			  cUsNBrow,;				             	//USADO
			  '',;                                  //RELACAO
			  "",;      					        //F3
			  1,;						            //NIVEL
			  cResNBrow,;				             	//RESERV
			  "",;					            	//CHECK
			  "",;						            //TRIGGER
			  "S",;						            //PROPRI
			  "N",;						            //BROWSE
			  "A",;						            //VISUAL
			  "R",;						            //CONTEXT
			  cObrNBrow,;						            //OBRIGAT
			  "",;						            //VLDUSER
			  "",; 		                            //CBOX
			  "",;						            //CBOX SPA
			  "",;						            //CBOX ENG
			  "",;						            //PICTVAR
			  "",;						            //WHEN
			  "",;						            //INIBRW
			  "",;						            //SXG
			  "",;						            //FOLDER
			  "N"})						            //PYME 			  
			                                                               
   Aadd(aSX3,{ "EDC"        ,;    //Arquivo
               "08"       ,;      //Ordem
               "EDC_QTDBAS" ,;    //Campo
               "N"       ,;       //Tipo 
               7            ,;    //Tamanho
               0            ,;    //Decimal
               "Base Estrut." ,;  //Titulo
               "Base Estrut." ,;  //Titulo SPA
               "Base Estrut." ,;  //Titulo ENG
               "Base Estrut." ,;  //Descricao
               "Base Estrut." ,;  //Descricao SPA
               "Base Estrut." ,;  //Descricao ENG
               "9999999"      ,;  //Picture
               ""           ,;    //VALID
               cUsNBrow    ,;       //USADO
               ""           ,;    //RELACAO
               ""      ,;         //F3
               1          ,;      //NIVEL
               cResNBrow    ,;      //RESERV
               ""         ,;      //CHECK
               ""           ,;    //TRIGGER
               ""          ,;     //PROPRI
               "N"         ,;     //BROWSE
               "A"         ,;     //VISUAL
               "R"         ,;     //CONTEXT
               ""          ,;     //OBRIGAT
               ""          ,;     //VLDUSER
               ""        ,;       //CBOX
               ""           ,;    //CBOX SPA 
               ""           ,;    //CBOX ENG
               ""           ,;    //PICTVAR
               ""        ,;       //WHEN 
               ""          ,;     //INIBRW
               ""          ,;     //SXG
               ""          ,;     //FOLDER
               "N"      })        //PYME 			  
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"            ,"X3_VALID"   ,"X3_USADO" ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"               
   Aadd(aSX3,{ "EDC"        ,"09"       ,"EDC_PERDA"  ,"N"       ,5            ,2            ,"Indice Perda" ,"Indice Perda" ,"Indice Perda" ,"Indice Perda"             ,"Indice Perda"             ,"Indice Perda"             , "@E 99.99"             ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EDC"        ,"10"       ,"EDC_QTDPRO" ,"N"       ,15           ,5            ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto" ,"Qtd. Produto"             ,"Qtd. Produto"             ,"Qtd. Produto"             , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EDC"        ,"11"       ,"EDC_FATNET" ,"N"       ,15           ,5            ,"Fator Net"    ,"Fator Net"    ,"Fator Net"    ,"Fator Net"                ,"Fator Net"                ,"Fator Net"                , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EDC"        ,"12"       ,"EDC_FATGRO" ,"N"       ,15           ,5            ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"  ,"Fator Gross"              ,"Fator Gross"              ,"Fator Gross"              , "@E 999,999,999.99999" ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"V"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "ED9"        ,"23"       ,"ED9_SEQSIS" ,"N"       ,3            ,0            ,"Seq.AC."      ,"Seq.AC."      ,"Seq.AC."      ,"Sequencia Ato C."         ,"Sequencia Ato C."         ,"Sequencia Ato C."         , "999"                  ,"Positivo()" , cUsNBrow    ,""           ,""      ,1          , cResNBrow    ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })   
   Aadd(aHelp,{"EDC_QTDBAS",{"Quantidade Base do Produto"}})

   Aadd(aHelp,{"EDC_PERDA" ,{"Índice de Perda para a" ,;
                             "produção do produto"    }})
   
   Aadd(aHelp,{"EDC_QTDPRO",{"Quantidades de Produtos",;
                              "relacionados ao RE "}})   

   Aadd(aHelp,{"EDC_FATNET",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto"}})

   Aadd(aHelp,{"EDC_FATGRO",{"Quantidade do componente",;
                             "necessário para a produção",;
                             "da quantidade base de um conjunto",;
                             "considerando o Índice de Perda"  }})
                             
   Aadd(aHelp,{"EYU_PREEMB",{"Numero do processo de exportação"}})
   Aadd(aHelp,{"EYU_SEQEMB",{"Numero da sequencia do item de ",;
                             "embarque na qual os itens",;
                             "intermediários estão vinculados"}}) 
   Aadd(aHelp,{"EYU_PR_DES",{"Código memo da descrição do ",;
                             "Produto."}}) 

   Aadd(aHelp,{"EYU_TIPO",{"Determina qual é o tipo do fabricante ",;
                           "do item itermediário.",;
                           "1=Empresa Industrial Intermediária",;
                           "2=Fabricante Intermediário"}}) 
   
   Aadd(aHelp,{"EYU_FABR",{"Código do fabricante do produto ",;
                             "Intermediário."}}) 

   Aadd(aHelp,{"EYU_FA_LOJ",{"Loja do fabricante do produto ",;
                             "Intermediário."}}) 
   
   Aadd(aHelp,{"EYU_FA_DES",{"Nome Fantasia do fabricante",; 
                             "do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_CNPJ",{"Numero do CNPJ do fabricante ",;
                           "do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_UF",{"Unidade da Federação do fabricante ",;
                           "do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_ATOCON",{"Numero do Ato Concessorio do ",;
                           " produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_PROD",{"Código do Produto Intermediário "}}) 

   Aadd(aHelp,{"EYU_VM_DES",{"Descrição do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_POSIPI",{"Numero da NCM do ",;
                           "produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_NCMDES",{"Descrição da NCM do ",;
                           "produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_NCM_UM",{"Unidade de medida estatistica ",;
                           "da NCM do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_QTD",{"Quantidade de produto intermediario ",;
                          "efetivamente utilizado no produto ",;
                          "final na unidade de medida da Ncm."}}) 
  
   Aadd(aHelp,{"EYU_UMPROD",{"Unidade de medida do produto final "}}) 
                          
   Aadd(aHelp,{"EYU_QTDPRO",{"Quantidade do produto final que ",;
                           "contém a quantidade de produto ",;
                           "Intermediário informada."}})   

   Aadd(aHelp,{"EYU_MOEDA",{"Meda na qual se encontra o ",;
                           "produto Intermediário."}}) 
                                                       
   Aadd(aHelp,{"EYU_VALOR",{"Valor do produto intermediario ",;
                            "na moeda informada."}}) 
   
   Aadd(aHelp,{"EYU_DTNF",{"Data da nota fiscal de fornecimento ",;
                           "do produto Intermediário."}}) 

   Aadd(aHelp,{"EYU_SEQED3",{"Numero de sequencia do item ",;
                           "Intermediário na tabela de",;
                           "saldos ED3."}}) 



   
   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""

   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      If !dbSeek(aSX3[i,3])
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3",.T.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL

               FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
            EndIf
         Next j

         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + CHR(13) + CHR(10)
   EndIf
   aSx3 := {}
   Aadd(aSX3,{ "ED8"        ,;    //Arquivo
                          ,;      //Ordem
               "ED8_SEQSIS" ,;    //Campo
                      ,;       //Tipo 
                          ,;    //Tamanho
                          ,;    //Decimal
                ,;  //Titulo
                ,;  //Titulo SPA
                ,;  //Titulo ENG
                ,;  //Descricao
                ,;  //Descricao SPA
                ,;  //Descricao ENG
                     ,;  //Picture
                          ,;    //VALID
                   ,;       //USADO
                          ,;    //RELACAO
                     ,;         //F3
                        ,;      //NIVEL
                   ,;      //RESERV
                        ,;      //CHECK
                          ,;    //TRIGGER
                         ,;     //PROPRI
                        ,;     //BROWSE
                        ,;     //VISUAL
                        ,;     //CONTEXT
                         ,;     //OBRIGAT
                         ,;     //VLDUSER
                       ,;       //CBOX
                          ,;    //CBOX SPA 
                          ,;    //CBOX ENG
                          ,;    //PICTVAR
                       ,;       //WHEN 
                         ,;     //INIBRW
                         ,;     //SXG
                         "1",;     //FOLDER
                     })        //PYME 			  
   For i:= 1 To Len(aSX3)
       If dbSeek(aSX3[i,3])
         //If !(aSX3[i,1]$cAlias)
         //   lSX3	:= .T.
         //   cAlias  += aSX3[i,1]+"/"
         //   aAdd(aArqUpd,aSX3[i,1])
         //EndIf
         RecLock("SX3",.F.)
		 For j:=1 To Len(aSX3[i])
            If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL .And. J <> 1 .And. J <> 3

               FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
            EndIf
         Next j

         nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
         If nPos > 0
            PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
         EndIf
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + CHR(13) + CHR(10)
   EndIf
   
   
   
   
   
   
   // Atualização dos indices na tabela SIX
   aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"EYU",;           //Indice
		"1",;                    //Ordem
		"EYU_FILIAL+EYU_PREEMB+EYU_SEQEMB+EYU_TIPO+EYU_CNPJ+EYU_POSIPI+EYU_ATOCON",;  //Chave
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;             //Descicao Port.
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;			 //Descicao Spa.
		"Processo+Seq.Embarq.+Tipo+CNPJ Fabr.+NCM+Ato Concesso",;			 //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq

   ProcRegua(Len(aSIX))

   dbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
       If !Empty(aSIX[i,1])
	       If !MsSeek(aSIX[i,1]+aSIX[i,2])
		      RecLock("SIX",.T.)
			  lDelInd := .F.
		   Else
			  RecLock("SIX",.F.)
			  lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		   EndIf
		
		   If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + NL )
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		 EndIf
	 	 IncProc("Atualizando índices...")
	   EndIf
	   If lSix
	      cTexto += "Índices atualizados  : "+cAlias+NL
       EndIf
   Next i
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aadd(aSX6,{	Space(2),; 			//Filial
		"MV_AVG0138",;	    //Variavel
		"L",;				//Tipo
		"Define se habilita a Manutencao de Dados do Fabric",;
		"Define se habilita a Manutencao de Dados do Fabric",;
		"Define se habilita a Manutencao de Dados do Fabric",;
		"ante para os itens do Embarque de Exportacao.",;
		"ante para os itens do Embarque de Exportacao.",;
		"ante para os itens do Embarque de Exportacao.",;
		"",;
		"",;
		"",;
		"T",;
		"T",;
		"T",;
		"S",;
		"N"})

   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lSX6
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf
    
   // Atualiza Gatilhos SX7.
   SXB->(dbSetOrder(1))
   SX7->(DbSetOrder(1))
  lOk := .F. 
  If !SXB->(DbSeek("EYUPRD"+"1"))
     RECLOCK("SXB", .T.)
     SXB->XB_ALIAS   := "EYUPRD"
     SXB->XB_TIPO    := "1" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "RE"
     SXB->XB_DESCRI  := "Produtos"
     SXB->XB_DESCSPA := "Produtos"
     SXB->XB_DESCENG := "Produtos"
     SXB->XB_CONTEM  := "SB1"
     SXB->(MSUNLOCK())
     lOk := .T.
  EndIf
  If !SXB->(DbSeek("EYUPRD"+"2"+"01"))
     RecLock("SXB", .T.)
     SXB->XB_ALIAS   := "EYUPRD"
     SXB->XB_TIPO    := "2" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "01"
     SXB->XB_DESCRI  := ""
     SXB->XB_DESCSPA := ""
     SXB->XB_DESCENG := "" 
     SXB->XB_CONTEM  := "AE109F3PRD()"
     SXB->(MSUNLOCK())
     lOk := .T.
  EndIf
  If !SXB->(DbSeek("EYUPRD"+"5"+"01"))
     RecLock("SXB", .T.)
     SXB->XB_ALIAS   := "SYD"
     SXB->XB_TIPO    := "5" 
     SXB->XB_SEQ     := "01"
     SXB->XB_COLUNA  := "01"
     SXB->XB_DESCRI  := ""
     SXB->XB_DESCSPA := ""
     SXB->XB_DESCENG := "" 
     SXB->(MSUNLOCK())
     lOk := .T.
  EndIf
  If lOk
     cTexto += "A Consulta padrao EYUPRD foi gravada com sucesso!"  + CHR(13)+CHR(10)
  Else
     cTexto += "A Consulta padrao EYUPRD não foi gravada!" + CHR(13)+CHR(10)
  EndIf                                 
  
  // Atualizando gatilhos da tabela SX7
  If !SX7->(DbSeek("EYU_FABR  "+"001"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_NREDUZ")'
     SX7->X7_CDOMIN:= "EYU_FA_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf   
  If !SX7->(DbSeek("EYU_FABR  "+"002"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "002"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_CGC")'
     SX7->X7_CDOMIN:= "EYU_CNPJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf   

  If !SX7->(DbSeek("EYU_FABR  "+"003"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "003"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_EST")'
     SX7->X7_CDOMIN:= "EYU_UF"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
  If !SX7->(DbSeek("EYU_FA_LOJ"+"001"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_NREDUZ")'
     SX7->X7_CDOMIN:= "EYU_FA_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_FA_LOJ"+"002"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "002"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_CGC")'
     SX7->X7_CDOMIN:= "EYU_CNPJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
        
  If !SX7->(DbSeek("EYU_FA_LOJ"+"003"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FA_LOJ"
     SX7->X7_SEQUENC:= "003"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR+M->EYU_FA_LOJ,"A2_EST")'
     SX7->X7_CDOMIN:= "EYU_UF"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_PROD  "+"001"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_PROD"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'Posicione("SB1",1,xFilial("SB1")+M->EYU_PROD,"B1_DESC")'
     SX7->X7_CDOMIN:= "EYU_VM_DES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 

  If !SX7->(DbSeek("EYU_FABR  "+"004"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_FABR"
     SX7->X7_SEQUENC:= "004"
     SX7->X7_REGRA:= 'Posicione("SA2",1,xFilial("SA2")+M->EYU_FABR,"A2_LOJA")'
     SX7->X7_CDOMIN:= "EYU_FA_LOJ"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "N"
     SX7->X7_ALIAS:= ""
     SX7->X7_ORDEM:= 0
     SX7->X7_CHAVE:= ''
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
  
  If !SX7->(DbSeek("EYU_POSIPI"+"001"))
     RECLOCK("SX7", .T.)
     SX7->X7_CAMPO:= "EYU_POSIPI"
     SX7->X7_SEQUENC:= "001"
     SX7->X7_REGRA:= 'SYD->YD_DESC_P'
     SX7->X7_CDOMIN:= "EYU_NCMDES"
     SX7->X7_TIPO:= "P"
     SX7->X7_SEEK:= "S"
     SX7->X7_ALIAS:= "SYD"
     SX7->X7_ORDEM:= 1
     SX7->X7_CHAVE:= 'xFilial("SYD")+M->EYU_POSIPI'
     SX7->X7_CONDIC:= ""
     SX7->X7_PROPRI:= "S"
     SX7->(MSUNLOCK())
     lOk := .T.
  EndIf 
  If lOk
     cTexto += "Gatilho dos campos EYU_FABR,EYU_FA_LOJ, EYU_PROD, EYU_POSIPI foram atualizados com sucesso." + CHR(13)+CHR(10)
  Else
     cTexto += "Gatilho dos campos EYU_FABR,EYU_FA_LOJ, EYU_PROD, EYU_POSIPI NÃO foram atualizados!" + CHR(13)+CHR(10)
  EndIf    

End Sequence

Return cTexto