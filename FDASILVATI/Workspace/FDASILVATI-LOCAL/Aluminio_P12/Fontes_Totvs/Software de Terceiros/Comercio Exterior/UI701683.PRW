#INCLUDE "Protheus.ch"
/*
Funcao      : UI701683
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : 
Autor       : Thiago Rinaldi Pinto
Data/Hora  : 12/06/2008
Revisao     :
Obs.        :
*/
User Function UI701683() 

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
Data/Hora   : 12/06/2008
Revisao     :
Obs.        :
*/

Static Function EECAtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local lSix           := .F.
Local aSix           := {}
Local lDelInd        := .F.

Begin Sequence
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   DbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))
   If SX3->(MsSeek("Y7_REG_TOT"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
	        cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next  
   EndIf
   
   //Criacao de novo campo na tabela SW3
   Aadd(aSX3,{"SY7",;	                                                //Arquivo
              "09",;					                                //Ordem
			  "Y7_PO_NUM",;                                            //Campo
			  "C",;			                                            //Tipo
		      15,;			                                            //Tamanho
			  0,;							                            //Decimal
			  "No. P.O",;                                               //Titulo
			  "Num. P.O",;	                                            //Titulo SPA
			  "P.O Number",;		                                    //Titulo ENG
			  "No. P.O",;     	                                        //Descricao
			  "Num. P.O",;                                              //Descricao SPA
			  "Purchase Order",;     	                                //Descricao ENG
			  "@!",;					                                //Picture
              "",; 	                                                    //VALID
			  cUsado,;					                                //USADO
			  "",;						                                //RELACAO
			  "",;				                                        //F3
			  1,;						                                //NIVEL
			  cReserv,;					                                //RESERV
			  "",;						                                //CHECK
			  "",;						                                //TRIGGER
			  "",;						                                //PROPRI
			  "N",;						                                //BROWSE
			  "",;						                                //VISUAL
			  "",;					                                	//CONTEXT
			  "",;						                                //OBRIGAT
			  "",;					                                	//VLDUSER
			  "",;					                                	//CBOX
			  "",;					                                	//CBOX SPA
			  "",;					                                	//CBOX ENG
			  "",;					                                	//PICTVAR
			  "",;                   	                                //WHEN
			  "",;					                                	//INIBRW
			  "",;					                                	//SXG
			  "",;					                                	//FOLDER			
			  "N"})					                                	//PYME

   ProcRegua(Len(aSX3))                    
   
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->(DbSeek(IncSpace(aSX3[i][3], 10, .F.)))
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			 EndIf
			 RecLock("SX3",.T.)
			 For j:=1 To Len(aSX3[i])
				 If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != Nil
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  EndIf
	   EndIf
   Next i

   If !Empty(cAlias)
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf
     
   aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

   aadd(aSIX,{"SY7",;                     //Indice
		"4",;                             //Ordem
		"Y7_FILIAL+Y7_POGI+Y7_PO_NUM",;  //Chave
		"Tipo Mensag. + PO",;            //Descicao Port.
		"Tipo Mensaje + PO",;			 //Descicao Spa.
		"Message Type + PO",;			 //Descicao Eng.
		"S",; 					         //Proprietario
		"",;  					         //F3
		"",;  					        //NickName
		"S"}) 					        //ShowPesq

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))	

   For i:= 1 To Len(aSIX)
	   If !Empty(aSIX[i,1])
		   If !MsSeek(aSIX[i,1]+aSIX[i,2])
			   RecLock("SIX",.T.)
			   lDelInd := .F.
		   Else
			   RecLock("SIX",.F.)
			   lDelInd := .T. //Se For alteracao precisa apagar o indice do banco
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
			   cTexto  += (aSix[i][1] + " - " + aSix[i][3] +CHR(13)+CHR(10) )
			   If lDelInd
		          TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			   EndIf	
		   EndIf
		   IncProc("Atualizando índices...")
	   EndIf
   Next i

   If lSix
	   cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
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