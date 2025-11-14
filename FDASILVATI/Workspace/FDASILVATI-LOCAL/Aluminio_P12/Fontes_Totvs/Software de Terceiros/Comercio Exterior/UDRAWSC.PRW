#INCLUDE "Protheus.ch"
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
/*
Funcao      : UDRAWSC
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 16/02/2009
Revisao     :
Obs.        :
*/
User Function UDRAWSC() 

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
			 nModulo := 50 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuDrawSC()
			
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
Funcao      : EECAtuDrawSC
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : 
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 01/07/2008
Revisao     :
Obs.        :
*/

*-----------------------------------------------------------------------------------*
Static Function EECAtuDrawSC()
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
Local cReserv1:=cUsado1:=cReserv2:=cUsado2:=cReserv3:=cUsado3:=cReserv4:=cUsado4:=cReserv5:=cUsado5:= ''
Local cReserv6:=cUsado6:=cReserv7:=cUsado7:=cReserv8:=cUsado8:=cReserv9:=cUsado9:= ''
Local nI


Begin Sequence       

// Atualização dos indices na tabela SIX
   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"EDG",;           //Indice
		"1",;                    //Ordem
		"EDG_FILIAL+EDG_PREEMB+EDG_SEQEMB",;    //Chave
		"Embarque+Seq.Item Embarque+Insumo",;   //Descricao Port.
		"Embarque+Seq.Item Embarque+Insumo",;	//Descricao Spa.
		"Embarque+Seq.Item Embarque+Insumo",;	//Descricao Eng.
		"S",; 					 //Proprietario
		"",;  					 //F3
		"",;  					 //NickName
		"S"}) 					 //ShowPesq
				 //ShowPesq
   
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
   Aadd(aSX2,{"EDG",;    //Chave
              "\DATA\",; //Pasta
	          "EDG010",; //Arquivo
              "Insumos sem Cobertura Cambial",; //Descrição
              "Insumos sem Cobertura Cambial",; //Descricao SPA
              "Insumos sem Cobertura Cambial",; //Descricao ENG
                   ,; //Rotina
              "E"  ,; //Modo
                   ,; //Deletado
                   ,; //TTS
              "EDG_FILIAL+EDG_PREEMB+EDG_SEQEMB+EDG_ITEM"     ,; //Unico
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
If SX3->(MsSeek("ED1_PREEMB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv1 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado1  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("EE9_SEQEMB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv2 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado2  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf
     
If SX3->(MsSeek("ED2_ITEM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv3 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado3  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_NCM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv4 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado4  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_UMITEM"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv5 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado5  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_QTD"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv6 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado6  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_PRCUNI"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv7 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado7  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("ED2_HAWB"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv8 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado8  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

If SX3->(MsSeek("EE9_ATOCON"))
   For nI := 1 To SX3->(FCount())
      If "X3_RESERV" $ SX3->(FieldName(nI))
         cReserv9 := SX3->(FieldGet(FieldPos(FieldName(nI))))
      EndIf
	  If "X3_USADO"  $ SX3->(FieldName(nI))
		 cUsado9  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	  EndIf
   Next
EndIf

cAlias := ""
 
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "01",;					   //Ordem
			  "EDG_FILIAL",;	           //Campo    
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

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "02",;					   //Ordem
			  "EDG_PREEMB",;	           //Campo    
			  "C",;			               //Tipo
		       20,;			               //Tamanho
			   0,;						   //Decimal
			  "Embarque",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Embarque",;                 //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  ,;                           //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv1,;			       //RESERV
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
			  ,;				           //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "03",;					   //Ordem
			  "EDG_SEQEMB",;	           //Campo    
			  "C",;			               //Tipo
		       6,;			               //Tamanho
			   0,;						   //Decimal
			  "Seq. Item Embarque",;       //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Seq. Item Embarque",;       //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@R !!!!!!!!!!",;    		   //Picture
			  ,;                           //VALID
			  cUsado2,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv2,;			       //RESERV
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
			  ,;				           //WHEN
			  ,;						   //INIBRW
			  ,;						   //SXG
			  ,;						   //FOLDER			
  			  "N"})						   //PYME  


     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "04",;					   //Ordem
			  "EDG_ITEM",;	               //Campo    
			  "C",;			               //Tipo
		       15,;			               //Tamanho
			   0,;						   //Decimal
			  "Insumo",;                   //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Insumo",;                   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado3,;   	               //USADO
			  ,;   			               //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv3,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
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
  			  "N"})						   //PYME  


    
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "05",;					   //Ordem
			  "EDG_NCM",;	               //Campo    
			  "C",;			               //Tipo
		       10,;			               //Tamanho
			   0,;						   //Decimal
			  "NCM",;                      //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "NCM",;                      //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@R 9999.99.99",;    		   //Picture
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
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "06",;					   //Ordem
			  "EDG_UNID",;	               //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Unidade de Medida",;        //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Unidade de Medida",;        //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@!",;    			       //Picture
			  "",;                         //VALID
			  cUsado5,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv5,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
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
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "07",;					   //Ordem
			  "EDG_QTD",;	               //Campo    
			  "N",;			               //Tipo
		      15,;			               //Tamanho
			   5,;						   //Decimal
			  "Quantidade",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Quantidade de Insumo",;     //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999,999.99999",;     //Picture
			  "Positivo()",;               //VALID
			  cUsado6,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv6,;			       //RESERV
			  ,;						   //CHECK
			  "S",;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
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
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "08",;					   //Ordem
			  "EDG_PRCUNI",;	           //Campo    
			  "N",;			               //Tipo
		      14,;			               //Tamanho
			   7,;						   //Decimal
			  "Preço Unit.",;              //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Preço Unitário",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999.9999999",;       //Picture
			  "Positivo()",;               //VALID
			  cUsado7,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv7,;			       //RESERV
			  ,;						   //CHECK
			  "S",;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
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
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "09",;					   //Ordem
			  "EDG_VALEMB",;	           //Campo    
			  "N",;			               //Tipo
		      14,;			               //Tamanho
			   2,;						   //Decimal
			  "Vl.L.Emb US$",;                     //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor no Local de Embarque US$",;              //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 99,999,999,999.99",;     //Picture
			  "Positivo()",;               //VALID
			  cUsado6,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv6,;			       //RESERV
			  ,;						   //CHECK
			  ,;						   //TRIGGER
			  ,;						   //PROPRI
			  "S",;						   //BROWSE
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
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "10",;					   //Ordem
			  "EDG_TX_MOE",;	           //Campo    
			  "N",;			               //Tipo
		      15,;			               //Tamanho
			   8,;						   //Decimal
			  "Taxa Moeda",;               //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Taxa Moeda US$",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999.99999999",;      //Picture
			  "Positivo()",;               //VALID
			  cUsado8,;   	               //USADO
			  "",;   					   //RELACAO
			  "",;					       //F3
			   1,;						   //NIVEL
			  cReserv8,;			       //RESERV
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
  			  "N"})						   //PYME  
     
     Aadd(aSX3,{"EDG",;	                   //Arquivo
              "11",;					   //Ordem
			  "EDG_VALOR",;	               //Campo    
			  "N",;			               //Tipo
		       17,;			               //Tamanho
			   2,;						   //Decimal
			  "Valor R$",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor em Reais",;           //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 99,999,999,999.99",;     //Picture
			  "Positivo()",;           	   //VALID
			  cUsado8,;   	   			   //USADO
			  "",;					       //RELACAO
			  ,;						   //F3
			   1,;						   //NIVEL
			  cReserv8,;			       //RESERV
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
  			  "N"})						   //PYME  

     Aadd(aSX3,{"EE9",;	                   //Arquivo
              "A5",;					   //Ordem
			  "EE9_VLSCOB",;	           //Campo    
			  "N",;			               //Tipo
		       18,;			               //Tamanho
			   8,;						   //Decimal
			  "Vl.Tot.S Cob",;                 //Titulo
			  ,;                           //Titulo SPA
			  ,;		                   //Titulo ENG
			  "Valor Total sem Cobertura Cambial",;   //Descricao
			  ,;                           //Descricao SPA
			  ,;                    	   //Descricao ENG
			  "@E 999,999,999.99999999",;  //Picture
			  "Positivo()",;               //VALID
			  cUsado9,;   	               //USADO
			  "",;   					   //RELACAO
			  ,;					       //F3
			   1,;						   //NIVEL
			  cReserv9,;			       //RESERV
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


If SX3->(DbSeek("EE9_SEQED3"))
   RecLock("SX3",.F.)
   SX3->X3_USADO := cUsado9
   SX3->X3_RESERV:= cReserv9
   SX3->(MsUnlock())
   cTexto += "Campo EE9_SEQED3 foi atualizado com sucesso" +CHR(13)+CHR(10)
Else
   cTexto += "ATENÇÃO: O campo EE9_SEQED3 não está cadastrado no sistema" +CHR(13)+CHR(10)
EndIf
 
DbSelectArea("SX7")
SX7->(DbSetOrder(1))

IF !SX7->(DbSeek("EDG_QTD   "+"001"))
   RecLock("SX7", .T.)
   SX7->X7_CAMPO:= "EDG_QTD"
   SX7->X7_SEQUENC:= "001"
   SX7->X7_REGRA:= "WorkEDG->EDG_QTD * WorkEDG->EDG_PRCUNI"
   SX7->X7_CDOMIN:= "EDG_VALEMB"
   SX7->X7_TIPO:= "P"
   SX7->X7_SEEK:= "N"
   SX7->X7_ALIAS:= ""
   SX7->X7_ORDEM:= 1
   SX7->X7_CHAVE:= ""
   SX7->X7_CONDIC:= ""
   SX7->X7_PROPRI:= "S"
   SX7->(MsUnlock())
   cTexto += "Gatilho para o campo EDG_QTD foi incluído com sucesso" +CHR(13)+CHR(10) 
Else
   cTexto += "Gatilho para o campo EDG_QTD já existe no dicionário de dados" +CHR(13)+CHR(10) 
Endif

IF !SX7->(DbSeek("EDG_PRCUNI"+"001"))
   RecLock("SX7", .T.)
   SX7->X7_CAMPO:= "EDG_PRCUNI"
   SX7->X7_SEQUENC:= "001"
   SX7->X7_REGRA:= "WorkEDG->EDG_QTD * WorkEDG->EDG_PRCUNI"
   SX7->X7_CDOMIN:= "EDG_VALEMB"
   SX7->X7_TIPO:= "P"
   SX7->X7_SEEK:= "N"
   SX7->X7_ALIAS:= ""
   SX7->X7_ORDEM:= 1
   SX7->X7_CHAVE:= ""
   SX7->X7_CONDIC:= ""
   SX7->X7_PROPRI:= "S"
   SX7->(MsUnlock())
   cTexto += "Gatilho para o campo EDG_PRCUNI foi incluído com sucesso" +CHR(13)+CHR(10) 
Else
   cTexto += "Gatilho para o campo EDG_PRCUNI já existe no dicionário de dados" +CHR(13)+CHR(10) 
Endif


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
