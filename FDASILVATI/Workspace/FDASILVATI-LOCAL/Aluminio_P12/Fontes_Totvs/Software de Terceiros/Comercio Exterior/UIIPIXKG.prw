#INCLUDE "Protheus.ch" 
/*
Funcao      : UIIPIXKG
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criação dos campos EI6_CALIPI e EIJ_CALIPI a fim realizar o novo tratamento de IPI de pauta por quilo.
Autor       : Saimon Vinicius Gava
Revisao     :
Obs.        :
*/
User Function UIIPIXKG() 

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
Objetivos   : Criação de novos campos EIJ e EI6 
Autor       : Saimon Vinicius Gava
Data/Hora   : 10/11/2008
Revisao     :
Obs.        :
*/

Static Function EICAtuSX3(cCampo)
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}



// Pega o X3_RESERV e X3_USADO de um campo Não Usado
SX3->( DbSetOrder(2) )
If SX3->( DBSeek("EI6_DESCR") )  // GFP - 11/11/2014
   cUsado  := SX3->X3_USADO
   cReserv := SX3->X3_RESERV
EndIf

Aadd(aSX3,{"EI6"                        ,;  //Arquivo
           "03"                         ,;  //Ordem
	 	   "EI6_CALIPI"                 ,;  //Campo
		   "C"                          ,;  //Tipo
		    1                           ,;  //Tamanho
			0                           ,;  //Decimal
		   "Tipo Apur."                 ,;  //Titulo
		   "Tipo Apur."                 ,;  //Titulo SPA
		   "Tipo Apur."                 ,;  //Titulo ENG
		   "Tipo Apuração"  		    ,;  //Descricao
		   "Tipo Apuração"  		    ,;  //Descricao SPA
		   "Tipo Apuração" 				,;  //Descricao ENG
  		   ""                           ,;  //Picture
  		   "EI6Valid('EI6_CALIPI')"     ,;  //VALID
		   cUsado                       ,;  //USADO
		   ""                           ,;  //RELACAO
		   ""                           ,;  //F3
		   1                            ,;  //NIVEL
		   cReserv                      ,;  //RESERV
		   ""                           ,;  //CHECK
		   ""                           ,;  //TRIGGER
		   ""                           ,;  //PROPRI
		   "S"                          ,;  //BROWSE
		   "A"                          ,;  //VISUAL
		   "R"                          ,;  //CONTEXT
		   ""                           ,;  //OBRIGAT
		   ""                           ,;  //VLDUSER
		   "1=Quantidade;2=Peso;"       ,;  //CBOX
		   ""                           ,;  //CBOX SPA
		   ""                           ,;  //CBOX ENG
		   ""                           ,;  //PICTVAR
		   ""                           ,;  //WHEN
		   ""                           ,;  //INIBRW
		   ""                           ,;  //SXG
		   ""                           ,;  //FOLDER
		   "N"                           ;  //PYME
			  } )
			  
SX3->( DbSetOrder(2) )
If SX3->( DBSeek("EIJ_TPAIPI") )
   cUsado  := SX3->X3_USADO
   cReserv := SX3->X3_RESERV
   SX3->(RecLock("SX3",.F.))
   SX3->X3_WHEN:="DI_VAL_EIJ(,,.T.,X)" 
   SX3->(MsUnlock())
EndIf                     

Aadd(aSX3,{"EIJ"                        ,;  //Arquivo
           "91"                         ,;  //Ordem
	 	   "EIJ_CALIPI"                 ,;  //Campo
		   "C"                          ,;  //Tipo
		    1                           ,;  //Tamanho
			0                           ,;  //Decimal
		   "Tipo Apur."                 ,;  //Titulo
		   "Tipo Apur."                 ,;  //Titulo SPA
		   "Tipo Apur."                 ,;  //Titulo ENG
		   "Tipo Apuração"  		    ,;  //Descricao
		   "Tipo Apuração"  		    ,;  //Descricao SPA
		   "Tipo Apuração" 				,;  //Descricao ENG
  		   ""                           ,;  //Picture
  		   ""                           ,;  //VALID
		   cUsado                       ,;  //USADO
		   ""                           ,;  //RELACAO
		   ""                           ,;  //F3
		   1                            ,;  //NIVEL
		   cReserv                      ,;  //RESERV
		   ""                           ,;  //CHECK
		   ""                           ,;  //TRIGGER
		   ""                           ,;  //PROPRI
		   "S"                          ,;  //BROWSE
		   "A"                          ,;  //VISUAL
		   "R"                          ,;  //CONTEXT
		   ""                           ,;  //OBRIGAT
		   ""                           ,;  //VLDUSER
		   "1=Quantidade;2=Peso;"       ,;  //CBOX
		   ""                           ,;  //CBOX SPA
		   ""                           ,;  //CBOX ENG
		   ""                           ,;  //PICTVAR
		   "DI_VAL_EIJ(,,.T.,X)"        ,;  //WHEN
		   ""                           ,;  //INIBRW
		   ""                           ,;  //SXG
		   "4"                           ,;  //FOLDER
		   "N"                           ;  //PYME
			  } )
			  
			  
			  
			  
			  
SX3->( DBSetOrder(2) )

ProcRegua(Len(aSX3))

For i:= 1 To Len(aSX3)
    If !Empty(aSX3[i][1])
		If !SX3->( dbSeek(aSX3[i,3]) )
		   lSX3	:= .T.                 
		Else
		   lSx3   := .F.
		ENDIF   
		If !(aSX3[i,1]$cAlias)
		 	cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		RecLock("SX3",lSx3)
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
	  	Next j
		dbCommit()
		MsUnLock()
		cTexto += "Campo: " + aSx3[i,3] + IF(lSX3, " incluso ", " atualizado ") + "com sucesso." + CHR(13) + CHR(10)
		IncProc("Atualizando Dicionario de Dados...")
	EndIf
Next i




SX3->(DBSetOrder(2))

If SX3->(DBSeek("EI6_DESCR"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_ORDEM:="04"
   SX3->(MsUnlock())
EndIf

If SX3->(DBSeek("EI6_IPIUNI"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_ORDEM:="07"
   SX3->(MsUnlock())
EndIf

If SX3->(DBSeek("EI6_NCM"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_ORDEM:="08"
   SX3->(MsUnlock())
EndIf

If SX3->(DBSeek("EI6_QTD_EM"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_WHEN:="lCalcIpi" 
   SX3->X3_ORDEM:="06"
   SX3->(MsUnlock())
EndIf

If SX3->(DBSeek("EI6_TOTAL"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_WHEN:="lCalcIpi"
   SX3->X3_ORDEM:="05"
   SX3->(MsUnlock())
EndIf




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