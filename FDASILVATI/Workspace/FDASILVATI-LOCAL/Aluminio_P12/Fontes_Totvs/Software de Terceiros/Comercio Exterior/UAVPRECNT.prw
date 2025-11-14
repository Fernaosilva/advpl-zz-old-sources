#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UAVPRECNT
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados do Protheus 10 Release 1
Autor       : Eduardo Romanini
Data/Hora   : 24/09/07
Revisao     : Aline - Revisão de tabelas complementares
Obs.        :
*/

User Function UAVPRECNT()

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
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 27/04/07
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    

Local aChamados := { {29, {|| UAVPRECNT()  }},;
                     {29, {|| UAVEasyLink() }} }
                              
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
Autor       : Johann Wilfried Josefy
Data/Hora   : 09/01/2007 - 17:20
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

*-------------------------*
Function UAVPRECNT()
*-------------------------*
//Índices
Local aSIX           := {}
Local aSIXEstrut     := {}
Local lSIX           := .F.

//Tabelas
Local aSX2           := {}
Local aSX2Estrut     := {}
Local lSX2           := .F.

//Campos
Local aSX3           := {}
Local aSX3Estrut     := {}
Local lSX3           := .F.

//Folders
Local aSXA           := {}
Local aSXAEstrut     := {}
Local lSXA           := .F.

//Tabelas Genéricas
Local aSX5           := {}
Local aSX5Estrut     := {}
Local lSX5           := .F.

//Parâmetros
Local aSX6           := {}
Local aSX6Estrut     := {}
Local lSX6           := .F.

//Gatilhos
Local aSX7           := {}
Local aSX7Estrut     := {}
Local lSX7           := .F.

//Consultas Padrão
Local aSXB           := {}
Local aSXBEstrut     := {}
Local lSXB           := .F.

Local cNotReserv     := ""
Local cNotUsado      := ""
Local cFilReserv     := ""
Local cFilUsado      := ""
Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local nI             := 0
Local nPos           := 0
Local i              := 0 
Local j              := 0 

Local aHelp          := {}

Begin Sequence
   
   //Índices
   aSIXEstrut := { "INDICE"   ,"ORDEM"     ,"CHAVE"     ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI"    ,"F3"        ,"NICKNAME" ,;
                   "SHOWPESQ"}

   //Tabelas
   aSX2Estrut:= { "X2_CHAVE"  ,"X2_PATH"   ,"X2_ARQUIVO","X2_NOME"   ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO"   ,"X2_DELET" ,;
        	      "X2_TTS"    ,"X2_UNICO"  ,"X2_PYME"   ,"X2_MODULO" }
   
   //Campos
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
                  "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
                  "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}
   
   //Folders
   aSXAEstrut:= { "XA_ALIAS"  ,"XA_ORDEM"  ,"XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI" }
   
   //Tabelas Genéricas
   aSX5Estrut:= { "X5_FILIAL" ,"X5_TABELA" ,"X5_CHAVE"  ,"X5_DESCRI" ,"X5_DESCSPA","X5_DESCENG"}

   //Parâmetros
   aSX6Estrut:= { "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO"    ,"X6_DESCRIC" ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"  ,"X6_DSCSPA1" ,"X6_DSCENG1" ,;
                  "X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"}  

   //Gatilhos
   aSX7Estrut:= { "X7_CAMPO" ,"X7_SEQUENC" ,"X7_REGRA" ,"X7_CDOMIN" ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE", "X7_CONDIC",;
                  "X7_PROPRI"}

   //Consultas Padrão
   aSXBEstrut:= { "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ"  ,"XB_COLUNA" ,"XB_DESCRI" ,"XB_DESCSPA" ,"X5_DESCENG" ,"XB_CONTEM" }   
   
   //Utiliza o X3_RESERV e X3_USADO de campos padrão.
   DbSelectArea("SX3") 
   SX3->(DbSetOrder(2))     
   
   //Filial
   If SX3->(MsSeek("EXL_FILIAL"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cFilReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   //Não Obrigatorio
   If SX3->(MsSeek("EEC_PEDREF"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf
   
   //Não Usado
   If SX3->(MsSeek("EXL_PREEMB"))
      For nI := 1 To SX3->(FCount())
	     If "X3_RESERV" $ SX3->(FieldName(nI))
		    cNotReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		 EndIf
	     If "X3_USADO"  $ SX3->(FieldName(nI))
		    cNotUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	     EndIf
      Next
   EndIf

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////
   
   
   //Cadastro de Containers     
   Aadd(aSX3,{ "EX9"        ,"19"       ,"EX9_PRECON"     ,"C"       ,1            ,0            ,"Pre Cont?"   ,"Pre Cont?"   ,"Pre Cont?"   ,"Pré-Container?"   ,"Pré-Container?"   ,"Pré-Container?"   , ""          ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })      

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////

   //"Habilita a nova rotina de estufagem no Sigaeec"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   //Criação de novo parâmetro no dicionário SX6
   aAdd(aSX6,{Space(2),;
              "MV_AVG0156",;
              "L",;
              "Habilita a fase de pré-container",;
              "Habilita a fase de pré-container",;
              "Habilita a fase de pré-container",;
              "na estufagem de mercadorias",;
              "na estufagem de mercadorias",;
              "na estufagem de mercadorias",;
              "",;
              "",;
              "",;
              ".F.",;
              ".F.",;
              ".F.",;
              "S",;
              "N"})

   aAdd(aSX6,{Space(2),;
              "MV_AVG0157",;
              "C",;
              "Descrição da estrutura pré-container",;
              "Descrição da estrutura pré-container",;
              "Descrição da estrutura pré-container",;
              " na rotina de estufagem de mercadorias",;
              " na rotina de estufagem de mercadorias",;
              " na rotina de estufagem de mercadorias",;
              "",;
              "",;
              "",;
              "Pré-Container",;
              "Pré-Container",;
              "Pré-Container",;
              "S",;
              "N"})

   aAdd(aSX6,{Space(2),;
              "MV_AVG0158",;
              "C",;
              "Nome do recurso que indica a estrutura",;
              "Nome do recurso que indica a estrutura",;
              "Nome do recurso que indica a estrutura",;
              " pré-container na rotina de estufagem de mercadorias",;
              " pré-container na rotina de estufagem de mercadorias",;
              " pré-container na rotina de estufagem de mercadorias",;
              "",;
              "",;
              "",;
              "AVG_CONT",;
              "AVG_CONT",;
              "AVG_CONT",;
              "S",;
              "N"})
   

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
  
   //Tabela EYG - Tipos de Container
   Aadd(aHelp,{"EYG_CODCON",{"Indica se o registro se trata de ",;
                             "uma estrutura pré-container."}}) 

  
   /////////////////////////////////
   //Inicio da Gravação de Indices//
   /////////////////////////////////
   cAlias := ""   

   ProcRegua(Len(aSIX))

   DbSelectArea("SIX")
   SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)
      If !dbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lSIX	:= .T.
            cAlias  += aSIX[i,1]+"/"
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aSIXEstrut[j])>0 .And. aSIX[i,j] != NIL
               FieldPut(FieldPos(aSIXEstrut[j]),aSIX[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSIX
      cTexto += 'Foram incluídos índices para as seguintes tabelas: ' + cAlias + CHR(13) + CHR(10)
   EndIf


   /////////////////////////////////
   //Inicio da Gravação de Tabelas//
   /////////////////////////////////
   cAlias := ""   

   ProcRegua(Len(aSX2))

   DbSelectArea("SX2")
   SX2->(DbSetOrder(1))

   For i:= 1 To Len(aSX2)
      If !dbSeek(aSX2[i,1])
         If !(aSX2[i,1]$cAlias)
            lSX2	:= .T.
            cAlias  += aSX2[i,1]+"/"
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
   Next i

   If lSX2
      cTexto += 'Foram incluídas as seguintes tabelas : ' + cAlias + CHR(13) + CHR(10)
   EndIf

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
            If FieldPos(aSX3Estrut[j])>0 .And. aSX3[i,j] != NIL
              
               FieldPut(FieldPos(aSX3Estrut[j]),aSX3[i,j])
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
      cTexto += 'Foram incluídos campos nas seguintes tabelas: ' + cAlias + CHR(13) + CHR(10)
   EndIf

   /////////////////////////////////
   //Inicio da Gravação de Folders//
   /////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSXA))

   DbSelectArea("SXA")
   SXA->(DbSetOrder(1))

   For i:= 1 To Len(aSXA)
      If !dbSeek(aSXA[i,1]+aSXA[i,2])
         If !(aSXA[i,1]$cAlias)
            lSXA	:= .T.
            cAlias  += aSXA[i,1]+"/"
         EndIf
         RecLock("SXA",.T.)
		 For j:=1 To Len(aSXA[i])
            If FieldPos(aSXAEstrut[j])>0 .And. aSXA[i,j] != NIL
               FieldPut(FieldPos(aSXAEstrut[j]),aSXA[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSXA
      cTexto += 'Foram incluídas os seguintes folders : ' + cAlias + CHR(13) + CHR(10)
   EndIf   
   
   ///////////////////////////////////////////
   //Inicio da Gravação de Tabelas Genéricas//
   ///////////////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX5))

   DbSelectArea("SX5")
   SX5->(DbSetOrder(1))

   For i:= 1 To Len(aSX5)
      If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
         If !(aSX5[i,2]$cAlias)
            lSX5	:= .T.
            cAlias  += aSX5[i,2]+"/"
         EndIf
         RecLock("SX5",.T.)
		 For j:=1 To Len(aSX5[i])
            If FieldPos(aSX5Estrut[j])>0 .And. aSX5[i,j] != NIL
               FieldPut(FieldPos(aSX5Estrut[j]),aSX5[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX5
      cTexto += 'Foram incluídas as seguintes tabelas genéricas : ' + cAlias + CHR(13) + CHR(10)
   EndIf
    
   ////////////////////////////////////
   //Inicio da Gravação de Parâmetros//
   ////////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX6))

   DbSelectArea("SX6")
   SX6->(DbSetOrder(1))

   For i:= 1 To Len(aSX6)
      If !dbSeek(aSX6[i,1]+aSX6[i,2])
         If !(aSX6[i,2]$cAlias)
            lSX6	:= .T.
            cAlias  += aSX6[i,2]+"/"
         EndIf
         RecLock("SX6",.T.)
		 For j:=1 To Len(aSX6[i])
            If FieldPos(aSX6Estrut[j])>0 .And. aSX6[i,j] != NIL
               FieldPut(FieldPos(aSX6Estrut[j]),aSX6[i,j])
            EndIf
         Next j                                                    
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX6
      cTexto += 'Foram incluídos os seguintes parâmetros : ' + cAlias + CHR(13) + CHR(10)
   EndIf
   

   ///////////////////////////////////
   //Inicio da Gravação dos Gatilhos//
   ///////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX7))

   DbSelectArea("SX7")
   SX7->(DbSetOrder(1))

   For i:= 1 To Len(aSX7)
      If !dbSeek(aSX7[i,1]+aSX7[i,2])
         If !(aSX7[i,1]$cAlias)
            lSX7	:= .T.
            cAlias  += aSX7[i,1]+"/"
         EndIf
         RecLock("SX7",.T.)
		 For j:=1 To Len(aSX7[i])
            If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != NIL
               FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
            EndIf
         Next j                                                    
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSX7
      cTexto += 'Foram incluídos os seguintes gatilhos : ' + cAlias + CHR(13) + CHR(10)
   EndIf

   //////////////////////////////////////////
   //Inicio da Gravação de Consultas Padrão//
   //////////////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSXB))

   DbSelectArea("SXB")
   SXB->(DbSetOrder(1))

   For i:= 1 To Len(aSXB)
      If !dbSeek(AvKey(aSXB[i,1],"XB_ALIAS")+AvKey(aSXB[i,2],"XB_TIPO")+AvKey(aSXB[i,3],"XB_SEQ")+AvKey(aSXB[i,4],"XB_COLUNA"))
         If !(aSXB[i,1]$cAlias)
            lSXB	:= .T.
            cAlias  += aSXB[i,1]+"/"
         EndIf
         RecLock("SXB",.T.)
		 For j:=1 To Len(aSXB[i])
            If FieldPos(aSXBEstrut[j])>0 .And. aSXB[i,j] != NIL
               FieldPut(FieldPos(aSXBEstrut[j]),aSXB[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i

   If lSXB
      cTexto += 'Foram incluídas as seguintes consultas padrão : ' + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto

/*
*-------------------------------------------------------------------------------------* 
  FIM DO Update
*-------------------------------------------------------------------------------------*
*/  

Function UAVEasyLink()
Local cTexto := ""
Local lEYD := .F.

   //Inclusão de nova integração
   EYA->(DbSetOrder(1))
   If !EYA->(DbSeek(xFilial()+AvKey("003", "EYA_CODINT")))
      EYA->(RecLock("EYA", .T.))
      EYA->EYA_FILIAL := xFilial("EYA")
      EYA->EYA_CODINT := "003"
      EYA->EYA_NOMINT := "Estufagem de mercadorias"
      EYA->EYA_COND   := "EECFLAGS('ESTUFAGEM')"
      EYA->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYA" + CHR(13) + CHR(10)
   EndIf

   //Inclusão de ação
   
   If !EYB->(DbSeek(xFilial()+AvKey("022", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "022"
      EYB->EYB_DESAC  := "Inclusão de container e estufagem"
      EYB->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYB" + CHR(13) + CHR(10)
   EndIf

   //Inclusão de eventos
   If !EYC->(DbSeek(xFilial()+AvKey("022", "EYC_CODAC")+AvKey("003", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "003"
      EYC->EYC_CODAC  := "022"
      EYC->EYC_CODSRV := "001"
      EYC->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYC" + CHR(13) + CHR(10)
   EndIf
   If !EYC->(DbSeek(xFilial()+AvKey("022", "EYC_CODAC")+AvKey("003", "EYC_CODINT")+AvKey("002", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "002"
      EYC->EYC_CODINT := "003"
      EYC->EYC_CODAC  := "022"
      EYC->EYC_CODSRV := "002"
      EYC->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYC" + CHR(13) + CHR(10)
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("ESTUF_SEL", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "ESTUF_SEL"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("ESTUF_IT", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "ESTUF_IT"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("ESTUF_CPO", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "ESTUF_CPO"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("ESTUF_ID", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "ESTUF_ID"
      EYD->EYD_TYPE   := "C"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf
   
   If !EYD->(DbSeek(xFilial()+AvKey("CONTNR_SEL", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "CONTNR_SEL"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("CONTNR_IT", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "CONTNR_IT"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("CONTNR_CPO", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "CONTNR_CPO"
      EYD->EYD_TYPE   := "A"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If !EYD->(DbSeek(xFilial()+AvKey("CONTNR_ID", "EYD_NAME")))
      EYD->(RecLock("EYD", .T.))
      EYD->EYD_FILIAL := xFilial("EYD")
      EYD->EYD_NAME   := "CONTNR_ID"
      EYD->EYD_TYPE   := "C"
      EYD->EYD_SIZE   := 20
      EYD->EYD_DECIM  := 0
      EYD->EYD_PICT   := ""
      EYD->EYD_AS     := ""
      EYD->(MsUnlock())
      lEYD := .T.
   EndIf

   If lEYD
      cTexto += "Foram incluídos registros na tabela EYD" + CHR(13) + CHR(10)
   EndIf

   //Inclusão de serviço
   If !EYE->(DbSeek(xFilial()+AvKey("003", "EYE_CODINT")+AvKey("001", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "CONTAINER_INC.XML"
      EYE->EYE_CODINT := "003"
      EYE->EYE_CODSRV := "001"
      EYE->EYE_DESSRV := "Inclusão de registros de container"
      EYE->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYE" + CHR(13) + CHR(10)
   EndIf

   //Inclusão de serviço
   If !EYE->(DbSeek(xFilial()+AvKey("003", "EYE_CODINT")+AvKey("002", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "ESTUFAGEM_INC.XML"
      EYE->EYE_CODINT := "003"
      EYE->EYE_CODSRV := "002"
      EYE->EYE_DESSRV := "Inclusão de registros de estufagem"
      EYE->(MsUnlock())
      cTexto += "Foram incluídos registros na tabela EYE" + CHR(13) + CHR(10)
   EndIf
   
Return cTexto