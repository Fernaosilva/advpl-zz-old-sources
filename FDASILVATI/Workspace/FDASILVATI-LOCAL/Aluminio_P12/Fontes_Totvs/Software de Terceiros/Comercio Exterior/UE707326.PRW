#INCLUDE "Protheus.ch"
/*
Funcao      : UE707326
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Adequação de dicionário para a rotina de Notas Fiscais de Remessa.
Autor       : Eduardo C. Romanini
Data/Hora   : 17/11/2008
Revisao     :
Obs.        :
*/
User Function UE707326()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 
Private NL := CHR(13) + CHR(10)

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
Data/Hora   : 04/07/2006 - 16:05
Revisao     :
Obs.        :
*/

Static Function EECProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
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

*-------------------------*
Static Function EECAtuDic()
*-------------------------*

///////////
//Indices//
///////////
Local aSIX       := {}
Local aSIXEstrut := {}
Local lSIX       := .F.

///////////
//Tabelas//
///////////
Local aSX2       := {}
Local aSX2Estrut := {}
Local lSX2	     := .F.

//////////
//Campos//
//////////
Local aSX3       := {}
Local aSX3Estrut := {}
Local lSX3       := .F.

//////////////
//Parametros//
//////////////
Local aSX6       := {}
Local aSX6Estrut := {}
Local lSX6       := .F.

///////////////////
//Consulta Padrão//
///////////////////
Local aSXB       := {}
Local aSXBEstrut := {}
Local lSXB       := .F.

Local i          := 0
Local j          := 0
Local nI         := 0

Local cTexto     := ""
Local cAlias     := "" 

Local cFilUsado  := ""
Local cFilReserv := ""
Local cUsado     := ""
Local cReserv    := ""

Begin Sequence

   //////////////////////
   //Criação de Índíces//
   //////////////////////

   aSIXEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}   

   DbSelectArea("SIX")
   
   aAdd(aSIX,{"EYY",;                                    //Indice
              "1",;                                      //Ordem
     	      "EYY_FILIAL+EYY_PREEMB",;                  //Chave
	          "Embarque",;                               //Descrição Port.
         	  "Embarque",;                               //Descrição Spa.
	          "Embarque",;                               //Descrição Eng.
         	  "",; 					                     //Proprietario
          	  "",;  				                     //F3
          	  "",;  				                     //NickName
          	  "S"})  					                 //ShowPesq   

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)
      If !DbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lSIX	:= .T.
            cAlias  += aSIX[i,1]+"/"
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aSIXEstrut[j])>0 .And. aSIX[i,j] != Nil
               FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
            EndIf
         Next j
         DbCommit()
         MsUnlock()
         IncProc("Atualizando Dicionario de Dados...")
      EndIf
   Next i

   If lSIX
      cTexto += 'Foram incluídos índices para as seguintes tabelas: ' + cAlias + NL
   EndIf

   //////////////////////
   //Criação de Tabelas//
   //////////////////////
   cAlias := ""

   aSX2Estrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",;
                 "X2_TTS","X2_UNICO","X2_PYME","X2_MODULO"}



   aAdd(aSX2,{"EYY" ,;                                   //Chave
              "\DATA\" ,;                                //Nome
              "EYY" + SM0->M0_CODIGO + "0",;             //Arquivo
              "NOTAS FISCAIS DE REMESSA",;               //Descrição
              ,;                                         //Nome Espanhol
              ,;                                         //Nome Inglês
              ,;                                         //Rotina
              "E",;                                      //Modo
              ,;                                         //TTS
              "",;                                       //Único
              ,;                                         //Pyme
              })                                         //Módulo

   SX2->(DbSetOrder(1))	

   For i:= 1 To Len(aSX2)
      If !Empty(aSX2[i][1])
	     If !SX2->(DbSeek(aSX2[i,1]))
		    lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
			   cAlias += aSX2[i,1]+"/"
		    EndIf
		    RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
			   If FieldPos(aSX2Estrut[j])>0 .And. aSX2[i,j] != Nil
			      FieldPut(FieldPos(aSX2Estrut[j]),aSX2[i,j])
			   EndIf
		    Next j
		    DbCommit()
		    MsUnlock()
         EndIf
      EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+ cAlias + NL
   EndIf     

   /////////////////////      
   //Criação de Campos// 
   ///////////////////// 

   cAlias := ""

   //Usado e Reserv do campo Filial
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EEC_FILIAL"))                                         
      For nI := 1 To SX3->(FCount())                                      
	     If "X3_RESERV" $ SX3->(FieldName(nI))                        
		    cFilReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf                                                    
	     If "X3_USADO"  $ SX3->(FieldName(nI))                        
		    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf                                                        
      Next                                                                
   EndIf                                                                  
   
   //Usado e Reserv dos demais campos                                                          
   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EEC_INTERM"))                                         
      For nI := 1 To SX3->(FCount())                                      
	     If "X3_RESERV" $ SX3->(FieldName(nI))                        
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf                                                    
	     If "X3_USADO"  $ SX3->(FieldName(nI))                        
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf                                                        
      Next                                                                
   EndIf                                                                  

   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" }
 
   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "01",;					   //Ordem
			  "EYY_FILIAL",;	           //Campo    
			  "C",;			               //Tipo
		       2,;			               //Tamanho
			   0,;						   //Decimal
			  "Filial",;                   //Titulo
			  "Sucursal",;                 //Titulo SPA
			  "Branch",;	               //Titulo ENG
			  "Filial do Sistema",;        //Descrição
			  "Sucursal",;                 //Descrição SPA
			  "Branch of the System",;     //Descrição ENG
			  "",;       			       //Picture
			  "",;                         //Valid
			  cFilUsado,;            	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cFilReserv,;		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder			
              "N"})                        //Pyme  

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "02",;					   //Ordem
			  "EYY_PREEMB",;	           //Campo    
			  "C",;			               //Tipo
		       20,;			               //Tamanho
			   0,;						   //Decimal
			  "Embarque",;                 //Titulo
			  "Embarque",;                 //Titulo SPA
			  "Embarque",;	               //Titulo ENG
			  "Embarque",;                 //Descrição
			  "Embarque",;                 //Descrição SPA
			  "Embarque",;                 //Descrição ENG
			  "@!",;       			       //Picture
			  "",;                         //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder			
              "N"})                        //Pyme  

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "03",;					   //Ordem
			  "EYY_RE",;     	           //Campo    
			  "C",;			               //Tipo
		       12,;			               //Tamanho
			   0,;						   //Decimal
			  "R.E",;                      //Titulo
			  "R.E",;                      //Titulo SPA
			  "R.E",;       	           //Titulo ENG
			  "Registro de Exportacao",;   //Descrição
			  "Registro de Exportacao",;   //Descrição SPA
			  "Registro de Exportacao",;   //Descrição ENG
			  "@R 99/9999999-999",;        //Picture
			  "AE110ValNfRem('EYY_RE')",;  //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder			
              "N"})                        //Pyme  

   aAdd(aSX3,{"EYY",;	                    //Arquivo
              "04",;					    //Ordem
			  "EYY_NFSAI",;  	            //Campo    
			  "C",;			                //Tipo
		       9,;			                //Tamanho
			   0,;						    //Decimal
			  "N.F. Saida",;                //Titulo
			  "N.F. Saida",;                //Titulo SPA
			  "N.F. Saida",;	            //Titulo ENG
			  "Nota Fiscal de Saida",;      //Descrição
			  "Nota Fiscal de Saida",;      //Descrição SPA
			  "Nota Fiscal de Saida",;      //Descrição ENG
			  "999999999",; 		        //Picture
			  "AE110ValNfRem('EYY_NFSAI')",;//Valid
			  cUsado,;               	    //Usado
			  "",;					        //Relação
			  "",;						    //F3
			  1 ,;						    //Nível
			  cReserv,;  		    	    //Reserv
			  "",;						    //Check
			  "",;						    //Trigger
			  "S",;						    //Proprietário
			  "N",;						    //Browse
			  "",;						    //Visual
			  "",;						    //Context
			  "",;						    //Obrigat
			  "",;						    //VldUser
			  "",;                          //cBox
			  "",;						    //cBox SPA
			  "",;						    //cBox ENG
			  "",;						    //PictVar
			  "",;						    //When
			  "",;						    //IniBrw
			  "",;						    //Sxg
			  "",;						    //Folder			
              "N"})                         //Pyme  


   aAdd(aSX3,{"EYY",;	                     //Arquivo
              "05",;					     //Ordem
			  "EYY_SERSAI",;  	             //Campo    
			  "C",;			                 //Tipo
		       3,;			                 //Tamanho
			   0,;						     //Decimal
			  "Serie Saida",;                //Titulo
			  "Serie Saida",;                //Titulo SPA
			  "Serie Saida",;	             //Titulo ENG
			  "Serie da NF de Saida",;       //Descrição
			  "Serie da NF de Saida",;       //Descrição SPA
			  "Serie da NF de Saida",;       //Descrição ENG
			  "@!",;        		         //Picture
			  "AE110ValNfRem('EYY_SERSAI')",;//Valid
			  cUsado,;               	     //Usado
			  "",;					         //Relação
			  "",;						     //F3
			  1 ,;					    	 //Nível
			  cReserv,;  		    	     //Reserv
			  "",;						     //Check
			  "",;						     //Trigger
			  "S",;						     //Proprietário
			  "N",;						     //Browse
			  "",;						     //Visual
			  "",;						     //Context
			  "",;						     //Obrigat
			  "",;						     //VldUser
			  "",;                           //cBox
			  "",;						     //cBox SPA
			  "",;						     //cBox ENG
			  "",;						     //PictVar
			  "",;						     //When
			  "",;						     //IniBrw
			  "",;						     //Sxg
			  "",;						     //Folder			
              "N"})                          //Pyme  

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "06",;					   //Ordem
			  "EYY_NFENT",;  	           //Campo    
			  "C",;			               //Tipo
		       9,;			               //Tamanho
			   0,;						   //Decimal
			  "N.F. Entrada",;             //Titulo
			  "N.F. Entrada",;             //Titulo SPA
			  "N.F. Entrada",;	           //Titulo ENG
			  "Nota Fiscal de Entrada",;   //Descrição
			  "Nota Fiscal de Entrada",;     //Descrição SPA
			  "Nota Fiscal de Entrada",;     //Descrição ENG
			  "999999999",; 		       //Picture
			  "",;                         //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "EYY",;  				       //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder			
              "N"})                        //Pyme  

   aAdd(aSX3,{"EYY",;	                   //Arquivo
              "07",;					   //Ordem
			  "EYY_SERENT",;  	           //Campo    
			  "C",;			               //Tipo
		       3,;			               //Tamanho
			   0,;						   //Decimal
			  "Serie Ent.",;               //Titulo
			  "Serie Ent.",;               //Titulo SPA
			  "Serie Ent.",;	           //Titulo ENG
			  "Serie da NF. de Entrada",;  //Descrição
			  "Serie da NF. de Entrada",;  //Descrição SPA
			  "Serie da NF. de Entrada",;  //Descrição ENG
			  "@!",;        		       //Picture
			  "",;                         //Valid
			  cUsado,;               	   //Usado
			  "",;					       //Relação
			  "",;						   //F3
			  1 ,;						   //Nível
			  cReserv,;  		    	   //Reserv
			  "",;						   //Check
			  "",;						   //Trigger
			  "S",;						   //Proprietário
			  "N",;						   //Browse
			  "",;						   //Visual
			  "",;						   //Context
			  "",;						   //Obrigat
			  "",;						   //VldUser
			  "",;                         //cBox
			  "",;						   //cBox SPA
			  "",;						   //cBox ENG
			  "",;						   //PictVar
			  "",;						   //When
			  "",;						   //IniBrw
			  "",;						   //Sxg
			  "",;						   //Folder			
              "N"})                        //Pyme  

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
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
            EndIf
         Next j
         
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") 
      Endif
   Next i

   If lSX3
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf

   //////////////
   //Parâmetros//
   //////////////
   cAlias := ""

   aSX6Estrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
                  "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   aAdd(aSX6,{Space(2),; 			                           //Filial
	         "MV_AVG0174",;  	                               //Variavel
    		 "L",;			    	                           //Tipo
		     "Habilita a Rotina de Notas Fiscais de Remessa",; //Descr.
		     "",;                                              //Descr. Esp.
        	 "",;                                              //Descr. Ing.
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     "",;
		     ".T.",;                                           //Valor Padrão
	 	     ".T.",;
		     ".T.",;
		     "S",;
		     "N"})
    
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
      If !Empty(aSX6[i][2])
	     If !dbSeek(aSX6[i,1]+aSX6[i,2])
	        If !(aSX6[i,2]$cAlias)
			   cAlias += aSX6[i,2]+"/"
            EndIf
		    RecLock("SX6",.T.)
            For j:=1 To Len(aSX6[i])
		       If !Empty(FieldName(FieldPos(aSX6Estrut[j])))
			      FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
               EndIf
            Next j
            dbCommit()
            MsUnLock()
		    IncProc("Atualizando Parametros...")
	     EndIf
	  EndIf   
   Next i

   If lSX6
      cTexto += 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   EndIf

   //////////////////////////////      
   //Criação de Consulta Padrão//
   //////////////////////////////

   cAlias := ""                                                                                                                
   
   aSXBEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","X5_DESCENG","XB_CONTEM"}

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "1" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "DB",;                                     //Coluna
             "N.F.s de Entrada",;                       //Descrição
             "N.F.s de Entrada",;                       //Desc. Espanhol
             "N.F.s de Entrada",;                       //Desc. Inglês
             "SF1"}) //Contém
             
   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "2" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "01",;                                     //Coluna
             "Numero + Serie + For",;                       //Descrição
             "Numero + Serie + For",;                       //Desc. Espanhol
             "Numero + Serie + For",;                       //Desc. Inglês
             ""})                        //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "01",;                                     //Coluna
             "Numero",;                       //Descrição
             "Numero",;                       //Desc. Espanhol
             "Numero",;                       //Desc. Inglês
             "F1_DOC"})                             //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "02",;                                     //Coluna
             "Serie",;                       //Descrição
             "Serie",;                       //Desc. Espanhol
             "Serie",;                       //Desc. Inglês
             "F1_SERIE"})                             //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "03",;                                     //Coluna
             "Fornecedor",;                       //Descrição
             "Fornecedor",;                       //Desc. Espanhol
             "Fornecedor",;                       //Desc. Inglês
             "F1_FORNECE"})                             //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "4" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "04",;                                     //Coluna
             "Loja",;                       //Descrição
             "Loja",;                       //Desc. Espanhol
             "Loja",;                       //Desc. Inglês
             "F1_LOJA"})                             //Contém

   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "5" ,;                                     //Tipo  
             "01",;                                     //Sequência 
             "",;                                     //Coluna
             "",;                       //Descrição
             "",;                       //Desc. Espanhol
             "",;                       //Desc. Inglês
             "SF1->F1_DOC"})                             //Contém
             
   aAdd(aSXB,{"EYY" ,;                                  //Alias
             "5" ,;                                     //Tipo  
             "02",;                                     //Sequência 
             "",;                                     //Coluna
             "",;                       //Descrição
             "",;                       //Desc. Espanhol
             "",;                       //Desc. Inglês
             "SF1->F1_SERIE"})                             //Contém                                                                                                                                         

   ProcRegua(Len(aSXB))                                                                                                        
                                                                                                                            
   DbSelectArea("SXB")                                                                                                         
   SXB->(DbSetOrder(1))                                                                                                        
                                                                                                                            
   For i:= 1 To Len(aSXB)                                                                                                      
      If !DbSeek(AvKey(aSXB[i,1],"XB_ALIAS")+AvKey(aSXB[i,2],"XB_TIPO")+AvKey(aSXB[i,3],"XB_SEQ")+AvKey(aSXB[i,4],"XB_COLUNA"))
         If !(aSXB[i,1]$cAlias)                                                                                                
            lSXB	:= .T.                                                                                                 
            cAlias  += aSXB[i,1]+" / "                                                                                           
         EndIf                                                                                                                 
         RecLock("SXB",.T.)                                                                                                    
   	     For j:=1 To Len(aSXB[i])                                                                                      
            If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != Nil                                                                
               FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])                                                                     
            EndIf                                                                                                              
         Next j                                                                                                                
         dbCommit()                                                                                                            
         MsUnLock()                                                                                                            
         IncProc("Atualizando Dicionario de Dados...")                                                                  
      EndIf                                                                                                                    
   Next i                                                                                                                      
                                                                                                                            
   If lSXB                                                                                                                     
      cTexto += 'Foram incluídas as seguintes consultas padrão : ' + cAlias + CHR(13) + CHR(10)                                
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
