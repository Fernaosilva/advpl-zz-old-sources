#INCLUDE "Protheus.ch"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
/*
Funcao      : UI076013
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 22/03/2007
Revisao     :
Obs.        :
*/
User Function UI076013() 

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
			 cTexto += EECAtuProf()
			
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
Funcao      : EECAtuProf
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : 
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 01/07/2008
Revisao     :
Obs.        :
*/

*-----------------------------------------------------------------------------------*
Static Function EECAtuProf()
*-----------------------------------------------------------------------------------*
Local cTexto    := ''
Local aSIXEstrut:= {}
Local aSIX      := {}
Local lSIX      := .F.
Local i         := 0
Local j         := 0
Local cAlias    := '' 
Local aSX2Estrut:= {}
Local aSX2      := {}
Local lSX2      := .F.
Local aSX3Estrut:= {} 
Local aSX3      := {}
Local lSX3      := .F.
Local cReserv1  := ''
Local cUsado1   := '' 
Local cReserv2  := ''
Local cUsado2   := ''
Local cReserv3  := ''
Local cUsado3   := ''
Local cReserv4  := ''
Local cUsado4   := ''
Local nI
Local hFile, hFile2                                                
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0 
Local nSizeCodX3 := AvSx3("W3_COD_I",3)

Private cFile    := "SIGAEIC.xnu"  

Begin Sequence       

// Atualização dos indices na tabela SIX
   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"EYZ",;           //Indice
		"1",;                    //Ordem
		"EYZ_FILIAL+EYZ_PO_NUM+EYZ_NR_PRO",;    //Chave
		"PO+No. Proforma",;                     //Descicao Port.
		"PO+No. Proforma",;			            //Descicao Spa.
		"PO+No. Proforma",;			            //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq

  aadd(aSIX,{"EYZ",;           //Indice
		"2",;                    //Ordem
		"EYZ_FILIAL+EYZ_PO_NUM",;    //Chave
		"PO",;                     //Descicao Port.
		"PO",;			            //Descicao Spa.
		"PO",;			            //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
   
   
   aadd(aSIX,{"EW0",;           //Indice
		"1",;                   //Ordem
		"EW0_FILIAL+EW0_PO_NUM+EW0_NR_PRO+EW0_POSICA",;    //Chave
		"PO+No. Proforma+Posicao",;                        //Descicao Port.
		"PO+No. Proforma+Posicao",;			               //Descicao Spa.
		"PO+No. Proforma+Posicao",;			               //Descicao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
   
   
   aadd(aSIX,{"EW0",;           //Indice
		"2",;                   //Ordem
		"EW0_FILIAL+EW0_PO_NUM+EW0_POSICA",;              //Chave
		"PO+Posica",;                                     //Descicao Port.
		"PO+Posica",;			                          //Descicao Spa.
		"PO+Posica",;			                          //Descicao Eng.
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
				If FieldPos(aSIXEstrut[j])>0
					FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] +CHR(13)+CHR(10) )
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		 EndIf
	 	 IncProc("Atualizando índices...")
	   EndIf
	   If lSix
	      cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
       EndIf
   Next i
//////////////////////      
//Criação de Tabelas// 
//////////////////////

// Atualiza SX2 
   aSX2Estrut:= { "X2_CHAVE","X2_PATH"  ,"X2_ARQUIVO"  ,"X2_NOME" ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,;
        	   "X2_TTS","X2_UNICO","X2_PYME"}

   //Criacao de novo campo na tabela EES
   Aadd(aSX2,{"EYZ",;    //Chave
              "\DATA\",; //Pasta
	          "EYZ010",; //Arquivo
              "CAPA PROFORMA",; //Descrição
              "CAPA PROFORMA",; //Descricao SPA
              "CAPA PROFORMA",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
                   ,; //Unico
                   }) //PYME

   Aadd(aSX2,{"EW0",;    //Chave
              "\DATA\",; //Pasta
	          "EW0010",; //Arquivo
              "ITENS PROFORMA",; //Descrição
              "ITENS PROFORMA",; //Descricao SPA
              "ITENS PROFORMA",; //Descricao ENG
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
				 If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != NIL
					FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
   
/////////////////////      
//Criação de Campos// 
///////////////////// 

aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }


DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo Usado
SX3->(DbSetOrder(2))     
If SX3->(MsSeek("W3_FABR"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv1 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado1  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("W3_REG_TRI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv2 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado2  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf
     
If SX3->(MsSeek("WD_DTLANC"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv3 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado3  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("W3_QTD_LI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv4 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado4  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

cAlias := ""
 
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "01",;					   //Ordem
			  "EYZ_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Filial",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;           			   //VALID
			  "",;   	   				   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "02",;					   //Ordem
			  "EYZ_PO_NUM",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No. P.O.",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No. P.O.",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "PO570Valid('EYZ_PO_NUM')",;//VALID
			  cUsado1,;   	               //USADO
			  "",;   					   //RELACAO
			  "SW2",;					   //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  "lIncluir",;				   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "03",;					   //Ordem
			  "EYZ_NR_PRO",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No.Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No.Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "PO570Valid('EYZ_NR_PRO')",;//VALID
			  cUsado1,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  "lIncluir",;				   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "04",;					   //Ordem
			  "EYZ_DT_PRO",;	           //Campo    
			  "D",;			               //Tipo
		       8,;			               //Tamanho
			   0,;						   //Decimal
			  "Dt Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Dt Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@D",;    			       //Picture
			  "",;                         //VALID
			  cUsado4,;   	               //USADO
			  "CTOD('')",;   			   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv4,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


    
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "05",;					   //Ordem
			  "EYZ_DT_EMB",;	           //Campo    
			  "D",;			               //Tipo
		       8,;			               //Tamanho
			   0,;						   //Decimal
			  "Dt Embarque",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Dt Embarque",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@D",;    			       //Picture
			  "",;                         //VALID
			  cUsado4,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv4,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "06",;					   //Ordem
			  "EYZ_OBS1",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs1",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação1",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "07",;					   //Ordem
			  "EYZ_OBS2",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs2",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação2",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "08",;					   //Ordem
			  "EYZ_OBS3",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs3",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação3",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "09",;					   //Ordem
			  "EYZ_OBS4",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs4",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação4",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EYZ",;	                   //Arquivo
              "10",;					   //Ordem
			  "EYZ_OBS5",;	               //Campo    
			  "C",;			               //Tipo
		      45,;			               //Tamanho
			   0,;						   //Decimal
			  "Obs5",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Observação5",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "01",;					   //Ordem
			  "EW0_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Filial",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;           			   //VALID
			  "",;   	   				   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  "",;			    	       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  ,;						   //VISUAL
			  ,;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "S"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "02",;					   //Ordem
			  "EW0_PO_NUM",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No. P.O.",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No. P.O.",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "03",;					   //Ordem
			  "EW0_NR_PRO",;	           //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "No.Proforma",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "No.Proforma",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;						   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "04",;					   //Ordem
			  "EW0_POSICA",;	           //Campo    
			  "C",;			               //Tipo
		       4,;			               //Tamanho
			   0,;						   //Decimal
			  "Posicao",;                  //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Posicao",;                  //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "9999",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "05",;					   //Ordem
			  "EW0_COD_I",;	               //Campo    
			  "C",;			               //Tipo
		       nSizeCodX3,;	               //Tamanho
			   0,;						   //Decimal
			  "Codigo Item",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Codigo Item",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "06",;					   //Ordem
			  "EW0_QTDE",;	               //Campo    
			  "N",;			               //Tipo
		       13,;			               //Tamanho
			   5,;						   //Decimal
			  "Quantidade",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Quantidade",;               //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 9,999,999.99999",;       //Picture
			  "PO570Valid('EW0_QTDE')",;  //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "R",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ,;					       //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EW0",;	                   //Arquivo
              "07",;					   //Ordem
			  "EW0_SALDO",;	               //Campo    
			  "N",;			               //Tipo
		       13,;			               //Tamanho
			   5,;						   //Decimal
			  "Saldo",;                    //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Saldo",;                    //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 9,999,999.99999",;       //Picture
			  "",;                         //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "N",;						   //BROWSE
			  "A",;						   //VISUAL
			  "V",;						   //CONTEXT
			  ,;						   //OBRIGAT
			  ,;						   //VLDUSER
			  ,;                           //CBOX
			  ,;						   //CBOX SPA
			  ,;						   //CBOX ENG
			  ,;						   //PICTVAR
			  ".F.",;					   //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


DbSelectArea("SX3")
SX3->(DbSetOrder(2))

//Para inclusão   
For i:= 1 To Len(aSX3)
   If !DbSeek(aSX3[i,3]) 
      If !(aSX3[i,1]$cAlias) 
         lSX3	:= .T.
         cAlias  += aSX3[i,1]+"/"
         aAdd(aArqUpd,aSX3[i,1])
      EndIf
      RecLock("SX3",.T.)
      For j:=1 To Len(aSX3[i])
         If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != Nil              
            FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
         EndIf   
      Next j                      
      dbCommit()
      MsUnLock()
      IncProc("Atualizando Dicionario de Dados...")                     
      cTexto += "Campo "+ Alltrim(aSX3[i,3])+ " incluso com Sucesso" +CHR(13)+CHR(10)  
   EndIf  
Next i              
// BHF - 14/01/09 - Caso já exista na Base
SX3->(DbSetOrder(2))
If SX3->(DbSeek("EW0_COD_I"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_TAMANHO := nSizeCodX3
   SX3->(MsUnlock())
EndIf


hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
IF fError() <> 0
   MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
   lRet := .F.
   Break
Endif
    
//Verifica o Tamaqnho total do arquivo
nSize := fSeek(hFile,0,2)
   
//Posiciona no Inicio do Arquivo
FSeek(hFile,0)      
   
Do While nLidos < nSize
      
   nLidos += LerLinha(hFile,@cLine,nSize)

   IF Empty(cLine)
      Loop
   Endif
      
   aAdd(aMenu,Alltrim(cLine)) 
EndDo
   
//Fecha arquivo
FClose(hFile)
   
nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "<FUNCTION>EICPO557</FUNCTION>"})
   
If nPos > 0 
   aMenu[nPos] := "<FUNCTION>EICPO570</FUNCTION>"
   cTexto += "Menu atualizado com sucesso!"
   If AT("3",aMenu[nPos + 1]) > 0
      aMenu[nPos + 1] := "<Type>1</Type>" 
   Endif
Else
   cTexto += "Não foi necessária a alteração!"
EndIf 
   
hFile2 := FCreate(cFile,0)
      
//Renomeia o menu antigo
FRename(cFile,"MENU_OLD.XNU")
   
For nInc := 1 to Len(aMenu)
   cBuffer += aMenu[nInc] + CHR(13)+CHR(10)
Next    

//MsgInfo("Menu Atualizado","Aviso")
Fwrite(hFile2,cBuffer,Len(cBuffer))  

fClose(hFile2)         

End Sequence

Return cTexto 

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF   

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

