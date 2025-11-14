#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"
/*
Funcao      : UI081015
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : 
Autor       : Thiago Rinaldi Pinto
Revisao     :
Obs.        :
Data        : 07/04/2010
*/
User Function  UI081015() 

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
Funcao      : EicProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Johann Wilfried Josefy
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
Objetivos   : Criação do Parametro MV_RATACRE e dos campos WD_CODACR e WD_DESCACR
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 08/04/2010
Revisao     :
Obs.        :
*/
*----------------------------------*
Static Function EICAtuSX3(cCampo)
*----------------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local aSx3           := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local lSx3           := .F.
Local cTexto         := ''
Local cAlias         := ''

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
    //Criacao de novo parâmetro no dicionário SX6
      aadd(aSX6,{	Space(2),; 			//Filial
		"MV_RATACRE",;	    //Variavel
		"L",;				//Tipo
		"Realiza cálculo automático dos acréscimos",;
		"",;
		"",;
		"nas adicoes?",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"T",;
		"T",;
		"T",;
		"S",;
		"N"})

   
   
   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias := aSX6[i,2]+"/"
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
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+ ENTER
   EndIf
   
   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}



   SX3->(DbSetOrder(2))
   If SX3->( DbSeek("EIN_CODIGO") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf                 
   
      
   // Dados para alterações do dicionário SX3
   Aadd(aSX3,{"SWD",;	                //Arquivo
              "45",;					//Ordem
			  "WD_CODACR",;	            //Campo    
			  "C",;			            //Tipo
		      2,;			            //Tamanho
			  0,;						//Decimal
			  "Cod.Acresc.",;           //Titulo
			  ,;	                    //Titulo SPA
			  ,;		                //Titulo ENG
			  "Codigo do Acrescimo",;   //Descricao
			  ,;                        //Descricao SPA
			  ,;                    	//Descricao ENG
			  "@!",;     	            //Picture
			  'Valid_Desp("WD_CODACR")',;//VALID
			  cUsado,;				    //USADO
			  ,;						//RELACAO
			  "SJN",;					//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  ,;						//CHECK
			  ,;						//TRIGGER
			  ,;						//PROPRI
			  "N",;						//BROWSE
			  ,;						//VISUAL
			  ,;						//CONTEXT
			  ,;						//OBRIGAT
			  ,;						//VLDUSER
			  ,;						//CBOX
			  ,;						//CBOX SPA
			  ,;						//CBOX ENG
			  ,;						//PICTVAR
			  ,;						//WHEN
			  ,;						//INIBRW
			  ,;						//SXG
			  ,;						//FOLDER			
			  })						//PYME


      // Dados para alterações do dicionário SX3
   Aadd(aSX3,{"SWD",;	                //Arquivo
              "46",;					//Ordem
			  "WD_DESCACR",;	        //Campo    
			  "C",;			            //Tipo
		      60,;			            //Tamanho
			  0,;						//Decimal
			  "Desc.Acresc.",;            //Titulo
			  ,;	                    //Titulo SPA
			  ,;		                //Titulo ENG
			  "Descricao do Acrescimo",;//Descricao
			  ,;                        //Descricao SPA
			  ,;                    	//Descricao ENG
			  "@!",;     	            //Picture
			  'Valid_Desp("WD_DESCACR")',;//VALID
			  cUsado,;				    //USADO
			  ,;						//RELACAO
			  ,;						//F3
			  1,;						//NIVEL
			  cReserv,;				    //RESERV
			  ,;						//CHECK
			  ,;						//TRIGGER
			  ,;						//PROPRI
			  "N",;						//BROWSE
			  ,;						//VISUAL
			  ,;						//CONTEXT
			  ,;						//OBRIGAT
			  ,;						//VLDUSER
			  ,;						//CBOX
			  ,;						//CBOX SPA
			  ,;						//CBOX ENG
			  ,;						//PICTVAR
			  ,;						//WHEN
			  ,;						//INIBRW
			  ,;						//SXG
			  ,;						//FOLDER			
			  })						//PYME
   
   
   ProcRegua(Len(aSX3))
   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !DbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias := aSX3[i,1]+"/"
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

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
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