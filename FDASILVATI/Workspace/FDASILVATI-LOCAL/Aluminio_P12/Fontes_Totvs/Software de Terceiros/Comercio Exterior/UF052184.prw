#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UF052184
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de campos para os Liquidacao de Juros por Periodo no Financiamento
Autor       : Pedro Baroni
Data/Hora   : 28/05/2007
Revisao     :
Obs.        :
*/

User Function UF052184()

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
Data/Hora   : 28/05/2007
Revisao     :
Obs.        :
*/
Static Function UPDProc(lEnd)  

Local cTexto := '' , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0
    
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
	  		 
  		    //nModulo := 17  // SIGAEIC
  		    //nModulo := 29  // SIGAEEC
  		    nModulo := 30  // SIGAEFF
  		    //nModulo := 31  // SIGAECO
  		    //nModulo := 50  // SIGAEDC
  		    ProcRegua(1)
            IncProc("Analisando Dicionario de Dados...")
    	    cTexto += AtuSX3()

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
             UIniPad()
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

*------------------------*
Static Function AtuSX3()
*------------------------*
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

Begin Sequence                  

   aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
        	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
        	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   SX3->( DBSetOrder(1) )
   If SX3->( AvSeekLast("EF2") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf
   // Pega o X3_RESERV e X3_USADO de um campo Não Usado
   SX3->( DbSetOrder(2) )
   If SX3->( DBSeek("EF2_FILIAL") )
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
   EndIf

                //        uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv :=   Reservado(cReserv,  .F. ,   .T.  ,   .T.  ,  .T.  ,  .T.  ,   .T.   ,   .T.  ,  .T.  )  // Desativa tudo

   Aadd(aSX3,{"EF2"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "EF2_SEQPER"                 ,;  //Campo
			  "C"                          ,;  //Tipo
		       2                           ,;  //Tamanho
			   0                           ,;  //Decimal
			  "Seq. Periodo"               ,;  //Titulo
              "Seq. Periodo"               ,;  //Titulo SPA
              "Seq. Periodo"               ,;  //Titulo ENG
			  "Sequencia do Periodo  "     ,;  //Descricao
			  "Sequencia do Periodo  "     ,;  //Descricao SPA
			  "Sequencia do Periodo  "     ,;  //Descricao ENG
  			  "99"                         ,;  //Picture
  		      ""                           ,;  //VALID
			  cUsado                       ,;  //USADO
			  ""                           ,;  //RELACAO
			  ""                           ,;  //F3
			  1                            ,;  //NIVEL
			  cReserv                      ,;  //RESERV
			  ""                           ,;  //CHECK
			  ""                           ,;  //TRIGGER
			  ""                           ,;  //PROPRI
			  "N"                          ,;  //BROWSE
			  "V"                          ,;  //VISUAL
			  "R"                          ,;  //CONTEXT
			  ""                           ,;  //OBRIGAT
			  ""                           ,;  //VLDUSER
			  ""                           ,;  //CBOX
			  ""                           ,;  //CBOX SPA
			  ""                           ,;  //CBOX ENG
			  ""                           ,;  //PICTVAR
			  ""                           ,;  //WHEN
			  ""                           ,;  //INIBRW
			  ""                           ,;  //SXG
			  ""                           ,;  //FOLDER
			  "N"                           ;  //PYME
			  } )
                    
   SX3->( DBSetOrder(1) )
   If SX3->( AvSeekLast("EF3") )
      nOrdem := Val(SX3->X3_ORDEM)
   Else
      nOrdem := 0
   EndIf

   Aadd(aSX3,{"EF3"                        ,;  //Arquivo
              StrZero(++nOrdem,2)          ,;  //Ordem
			  "EF3_SEQPER"                 ,;  //Campo
			  "C"                          ,;  //Tipo
		       2                           ,;  //Tamanho
			   0                           ,;  //Decimal
			  "Seq. Periodo"               ,;  //Titulo
              "Seq. Periodo"               ,;  //Titulo SPA
              "Seq. Periodo"               ,;  //Titulo ENG
			  "Sequencia do Periodo  "     ,;  //Descricao
			  "Sequencia do Periodo  "     ,;  //Descricao SPA
			  "Sequencia do Periodo  "     ,;  //Descricao ENG
  			  "99"                         ,;  //Picture
  		      ""                           ,;  //VALID
			  cUsado                       ,;  //USADO
			  ""                           ,;  //RELACAO
			  ""                           ,;  //F3
			  1                            ,;  //NIVEL
			  cReserv                      ,;  //RESERV
			  ""                           ,;  //CHECK
			  ""                           ,;  //TRIGGER
			  ""                           ,;  //PROPRI
			  "N"                          ,;  //BROWSE
			  "V"                          ,;  //VISUAL
			  "R"                          ,;  //CONTEXT
			  ""                           ,;  //OBRIGAT
			  ""                           ,;  //VLDUSER
			  ""                           ,;  //CBOX
			  ""                           ,;  //CBOX SPA
			  ""                           ,;  //CBOX ENG
			  ""                           ,;  //PICTVAR
			  ""                           ,;  //WHEN
			  ""                           ,;  //INIBRW
			  ""                           ,;  //SXG
			  ""                           ,;  //FOLDER
			  "N"                           ;  //PYME
			  } )

   SX3->( DBSetOrder(2) )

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
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : ' + cAlias + CHR(13) + CHR(10)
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
Data/Hora   : 28/05/2007
Revisao     :
Obs.        :
*/
*-------------------------------------------*
Static Function UIniPad()
*-------------------------------------------*

   EF2->( DBSetOrder(1) )
   EF3->( DBSetOrder(1) )
   EF2->( DBGoTop() )

   bComp  := { || EF2->( EF2->EF2_FILIAL+EF2_TPMODU+EF2_CONTRA+EF2_BAN_FI+EF2_PRACA+EF2_SEQCNT ) == cChave }

   bCompEF3 := { || EF3->( EF3_FILIAL+EF3_TPMODU+EF3_CONTRA+EF3_BAN_FI+EF3_PRACA+EF3_SEQCNT ) == &uChave }

   uChave := "EF2->( EF2->EF2_FILIAL+EF2->EF2_TPMODU+EF2->EF2_CONTRA+EF2->EF2_BAN_FI+EF2->EF2_PRACA+EF2->EF2_SEQCNT )"
   cChave := &uChave

   nOrdem := 0

   Begin TransAction

      Do While EF2->( !EoF() )
         If EF2->( Empty(EF2_FILORI+EF2_INVOIC+EF2_PARC) )
            If Empty(EF2->EF2_SEQPER)
               If Eval(bComp)
                  nOrdem++
               Else
                  nOrdem := 1
               EndIf             
               RecLock("EF2",.F.)
               EF2->EF2_SEQPER := StrZero(nOrdem,2)
               EF2->( MSUnLock() )
               EF3->( DBSeek(&(uChave)+"64"+EF2->EF2_TIPJUR+Space(Len(EF3_PARC+EF3_INVOIC))) )
               Do While  EF3->( !EoF()  .And.  Eval(bCompEF3)  .And.  Left(EF3_CODEVE,2) == "64"  .And.  Right(EF3_CODEVE,1) == EF2->EF2_TIPJUR  .And.  Empty(EF3_PARC+EF3_INVOIC) )
                  If EF3->EF3_DT_EVE == EF2_DT_FIM
                     RecLock("EF3",.F.)
                     EF3->EF3_SEQPER := EF2->EF2_SEQPER
                     EF3->( MSUnLock() )
                  EndIf
                  EF3->( DBSkip() )
               EndDo
            Else
               nOrdem := Val(EF2->EF2_SEQPER)
            EndIf
         EndIf
         cChave := &uChave
         EF2->( DBSkip() )
      EndDo
   
   End TransAction


Return NIL