#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UI058814
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de campos para a implementação do tratamento de Incoterm na Cotação de Preços
Autor       : Pedro Baroni
Data/Hora   : 20/09/2007
Revisao     :
Obs.        :
*/

User Function UI058814()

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
Autor       : Pedro Baroni
Data/Hora   : 20/09/2007
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    
Private NL := CHR(13) + CHR(10)
Private lSX3 := .F.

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
			 cTexto += Replicate("-",128)+NL
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+NL
	  		 
  		    nModulo := 17  // SIGAEIC
  		    //nModulo := 29  // SIGAEEC
  		    //nModulo := 30  // SIGAEFF
  		    //nModulo := 31  // SIGAECO
  		    //nModulo := 50  // SIGAEDC
  		    ProcRegua(1)
            IncProc("Analisando Dicionario de Dados...")
            cTextAux := ""
    	    cTextAux += AtuSX3()
    	    If Empty(cTextAux)
    	       cTexto += "Não houveram atualizações."+NL
    	    Else
    	       cTexto += cTextAux
    	    EndIf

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
					      
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +NL
				 EndIf
			 Next nX
             If lSX3
                UIniPad()
             EndIf
			 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 If lOpen
			
			cTexto := "Log da atualizacao "+NL+cTexto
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
Autor       : Pedro Baroni
Data/Hora   : 20/09/2007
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

*------------------------*
Static Function AtuSX3()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
               "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
               "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
               "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DbSetOrder(2) )

   // Pega o X3_RESERV e X3_USADO de um campo Não Usado
   If SX3->( DBSeek("WT_FILIAL") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf

   If SX3->( DBSeek("WT_FOB_UNI")  .And.  !( X3_VISUAL == "V" ))
      nOrdem := Val(SX3->X3_ORDEM)
      RecLock("SX3",.F.)
      SX3->X3_RELACAO := "M->WT_FOB_UNI"
      SX3->X3_VISUAL  := "V"
      SX3->( MSUnLock() )
      cTexto += "Campo WT_FOB_UNI foi atualizado com sucesso."+CHR(13)+CHR(10)
   EndIf

   // Caso campos já existam para a atualização
   If SX3->( DBSeek("WT_VL_UNIT")  .Or.  DBSeek("WT_INCOTER") )
      Break
   EndIf

   If SX3->( DBSeek("WT_FOB_UNI") )
      nOrdem := Val(SX3->X3_ORDEM)
      RecLock("SX3",.F.)
      SX3->X3_ORDEM := StrZero(nOrdem+1,2)  // Aumenta em uma unidade a ordem do campo, para inclusão de campos
      SX3->( MSUnLock() )
   EndIf
   
   If SX3->( DBSeek("WT_MOEDA") )
      nOrdem := Val(SX3->X3_ORDEM)-1  // Obtém a ordem do campo moeda menos uma unidade, para inclusão de campos
      cUsado := SX3->X3_USADO
   Else
      SX3->( DBSetOrder(1) )
      If SX3->( AvSeekLast("SWT") )
         nOrdem := Val(SX3->X3_ORDEM)
      Else
         nOrdem := 0
      EndIf
   EndIf
   
              //        uReserv,       lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv := Reservado(SX3->X3_RESERV,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo

   cReserv := Reservado(SX3->X3_RESERV,  .T. ,        ,        ,       ,       ,         ,   .T.  ,       )  // Ativa Obrigatório

   AAdd(aSX3,{"SWT"                                ,;  //Arquivo
              StrZero(++nOrdem,2)                  ,;  //Ordem
			  "WT_VL_UNIT"                         ,;  //Campo
			  "N"                                  ,;  //Tipo
		       15                                  ,;  //Tamanho
			   5                                   ,;  //Decimal
			  "Vl.Un.Cond.V"                       ,;  //Titulo
              "Vl.Un.Cond.V"                       ,;  //Titulo SPA
              "Vl.Un.Cond.V"                       ,;  //Titulo ENG
			  "Vl.Unit.Condicao Venda"             ,;  //Descricao
			  "Vl.Unit.Condicao Venda"             ,;  //Descricao SPA
			  "Vl.Unit.Condicao Venda"             ,;  //Descricao ENG
  			  "@E 999,999,999.99999"               ,;  //Picture
  		      "Positivo() .And. QC210VAL('23')"    ,;  //VALID
			  cUsado                               ,;  //USADO
			  ""                                   ,;  //RELACAO
			  ""                                   ,;  //F3
			  1                                    ,;  //NIVEL
			  cReserv                              ,;  //RESERV
			  ""                                   ,;  //CHECK
			  ""                                   ,;  //TRIGGER
			  ""                                   ,;  //PROPRI
			  "S"                                  ,;  //BROWSE
			  "A"                                  ,;  //VISUAL
			  "R"                                  ,;  //CONTEXT
			  ""                                   ,;  //OBRIGAT
			  ""                                   ,;  //VLDUSER
			  ""                                   ,;  //CBOX
			  ""                                   ,;  //CBOX SPA
			  ""                                   ,;  //CBOX ENG
			  ""                                   ,;  //PICTVAR
			  ""                                   ,;  //WHEN
			  ""                                   ,;  //INIBRW
			  ""                                   ,;  //SXG
			  ""                                   ,;  //FOLDER
			  "N"                                   ;  //PYME
			  } )

   AAdd(aSX3,{"SWT"                                ,;  //Arquivo
              StrZero(++nOrdem,2)                  ,;  //Ordem
			  "WT_INCOTER"                         ,;  //Campo
			  "C"                                  ,;  //Tipo
		       3                                   ,;  //Tamanho
			   0                                   ,;  //Decimal
			  "Incoterm    "                       ,;  //Titulo
              "Incoterm    "                       ,;  //Titulo SPA
              "Incoterm    "                       ,;  //Titulo ENG
			  "Incoterm              "             ,;  //Descricao
			  "Incoterm              "             ,;  //Descricao SPA
			  "Incoterm              "             ,;  //Descricao ENG
  			  "@!"                                 ,;  //Picture
  		      "ExistCpo('SYJ',M->WT_INCOTER) .And. QC210Val('24')"  ,;  //VALID
			  cUsado                               ,;  //USADO
			  ""                                   ,;  //RELACAO
			  "SYJ"                                ,;  //F3
			  1                                    ,;  //NIVEL
			  cReserv                              ,;  //RESERV
			  ""                                   ,;  //CHECK
			  ""                                   ,;  //TRIGGER
			  ""                                   ,;  //PROPRI
			  "S"                                  ,;  //BROWSE
			  "A"                                  ,;  //VISUAL
			  "R"                                  ,;  //CONTEXT
			  ""                                   ,;  //OBRIGAT
			  ""                                   ,;  //VLDUSER
			  ""                                   ,;  //CBOX
			  ""                                   ,;  //CBOX SPA
			  ""                                   ,;  //CBOX ENG
			  ""                                   ,;  //PICTVAR
			  ""                                   ,;  //WHEN
			  ""                                   ,;  //INIBRW
			  ""                                   ,;  //SXG
			  ""                                   ,;  //FOLDER
			  "N"                                   ;  //PYME
			  } )

   ProcRegua(Len(aSX3))

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !SX3->( dbSeek(aSX3[i,3]) )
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
		 	 IncProc("Atualizando Dicionario de Dados...")
		  Endif
	   EndIf
   Next i

   If lSX3
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + NL
   EndIf
End Sequence


Return cTexto


*----------------------------------------------------------------------------------------------------*
Static Function Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)
*----------------------------------------------------------------------------------------------------*

 Local cReserv    := ""  ,;
       cReservAx1 := ""  ,;
       cReservAx2 := ""  ,;
       cChar      := ""
 
 Default lAtiva    := .T.
 Default lAltNome  := .F.
 Default lAltTipo  := .F.
 Default lAltTam   := .F.
 Default lAltDec   := .F.
 Default lAltOrdem := .F.
 Default lObrigat  := .F.
 Default lAltUso   := .F.
    
   cReservAx1 := Left(Bin2Str(uReserv),16)

   If lAtiva
      cChar := "x"
   Else
      cChar := " "
   EndIf

   cReservAx2 += SubStr(cReservAx1,1,1)
   cReservAx2 += IIF(lAltNome,  cChar, SubStr(cReservAx1,2,1))
   cReservAx2 += IIF(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
   cReservAx2 += IIF(lAltTam,   cChar, SubStr(cReservAx1,4,1))
   cReservAx2 += IIF(lAltDec,   cChar, SubStr(cReservAx1,5,1))
   cReservAx2 += SubStr(cReservAx1,6,1)
   cReservAx2 += IIF(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
   cReservAx2 += IIF(lObrigat,  cChar, SubStr(cReservAx1,8,1))
   cReservAx2 += SubStr(cReservAx1,9,1)
   cReservAx2 += IIF(lAltUso,   cChar, SubStr(cReservAx1,10,1))
   cReservAx2 += SubStr(cReservAx1,11,6)
   
   cReservAx2 := Left(FirstBitOff(cReservAx2),8)
   cReserv := X3Reserv(cReservAx2)

Return cReserv

/*
Funcao      : UIniPad
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Inicializa campos criados
Autor       : Pedro Baroni
Data/Hora   : 20/09/2007
Revisao     :
Obs.        :
*/
*-------------------------------------------*
Static Function UIniPad()
*-------------------------------------------*


   ChkFile("SWT")
   SWT->( DBGoTop() )

   Begin TransAction

      Do While SWT->( !EoF() )
         RecLock("SWT",.F.)
         If Empty(SWT->WT_INCOTER)
            SWT->WT_INCOTER := "FOB"
         EndIf
         If Empty(SWT->WT_VL_UNIT)
            SWT->( WT_VL_UNIT := WT_FOB_UNI )
         EndIf
         SWT->( MSUnLock() )
         SWT->( DBSkip() )
      EndDo
   
   End TransAction


Return NIL