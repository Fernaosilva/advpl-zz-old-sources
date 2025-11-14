#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UE068482
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criar a Tabela EYW(Custo Realizado por Item)
Autor       : Eduardo C. Romanini
Data/Hora   : 27/02/08
*/

User Function UE068482()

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
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 27/04/07
*/
Static Function UPDProc(lEnd)

Local cTexto := "" , cFile :="", cMask := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0  , nI    := 0, nX    := 0, aRecnoSM0 := {}
Local lOpen  := .F., i     := 0


Local aChamados := { {29, {|| Upd01()}}}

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
Static Function UPD01()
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

Local cNotReserv     := ""
Local cNotUsado      := ""
Local cFilReserv     := ""
Local cFilUsado      := ""
Local cReserv        := ""
Local cUsado         := ""

Local cAlias         := ""
Local cTexto         := ""

Local aHelp          := {}

Local nI             := 0
Local nPos           := 0
Local i              := 0
Local j              := 0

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
   
aSX2 := {;
         {'EYW', '\DATA\                                  ', 'EYWER   ', 'CUSTO REALIZADO POR ITEM      ', 'CUSTO REALIZADO POR ITEM      ', 'CUSTO REALIZADO POR ITEM      ', '                                        ', 'E',              0, ' ', '                                                                                                                                                                                                                                                          ', ' ',              0};
}
aSIX := {;
         {'EYW', '1', 'EYW_FILIAL+EYW_PREEMB+EYW_SEQEMB+EYW_DESPES                                                                                                                     ', 'Embarque+Seq.Embarque+Despesa                                         ', 'Embarque+Seq.Embarque+Despesa                                         ', 'Embarque+Seq.Embarque+Despesa                                         ', ' ', '                                                                                                                                                                ', '          ', ' '},;
         {'EYW', '2', 'EYW_FILIAL+EYW_PREEMB+EYW_DESPES                                                                                                                                ', 'Embarque+Despesa                                                      ', 'Embarque+Despesa                                                      ', 'Embarque+Despesa                                                      ', ' ', '                                                                                                                                                                ', '          ', ' '};
}
aSX3 := {;
         {'EYW', '01', 'EYW_FILIAL', 'C',               2,              0, 'Filial      ', 'Sucursal    ', 'Branch      ', 'Filial do Sistema        ', 'Sucursal                 ', 'Branch of the System     ', '@!                                           ', '                                                                                                                                ', cFilUsado,'                                                                                                                                ', '      ',               1, cFilReserv,' ', ' ', 'U', 'N', ' ', ' ', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '02', 'EYW_PREEMB', 'C',               20,              0, 'Embarque    ', 'Embarque    ', 'Embarque    ', 'Codigo do Embarque       ', 'Codigo do Embarque       ', 'Codigo do Embarque       ', '@!                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '03', 'EYW_SEQEMB', 'C',               6,              0, 'Seq.Embarque', 'Seq.Embarque', 'Seq.Embarque', 'Sequencia do Embarque    ', 'Sequencia do Embarque    ', 'Sequencia do Embarque    ', '@R !!!!!!!!!!                                ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '04', 'EYW_DESPES', 'C',               3,              0, 'Despesa     ', 'Despesa     ', 'Despesa     ', 'Codigo da despesa        ', 'Codigo da despesa        ', 'Codigo da despesa        ', '999                                          ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '05', 'EYW_DESCR ', 'C',               60,              0, 'Desc.Despesa', 'Desc.Despesa', 'Desc.Despesa', 'Descricao da Despesa     ', 'Descricao da Despesa     ', 'Descricao da Despesa     ', '                                             ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '06', 'EYW_VALOR ', 'N',               17,               4, 'Valor       ', 'Valor       ', 'Valor       ', 'Valor da Despesa         ', 'Valor da Despesa         ', 'Valor da Despesa         ', '@E 9,999,999.9999                            ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '07', 'EYW_MOEDA ', 'C',               3,              0, 'Moeda       ', 'Moeda       ', 'Moeda       ', 'Moeda                    ', 'Moeda                    ', 'Moeda                    ', '@!                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '08', 'EYW_TAXA  ', 'N',               7,               4, 'Taxa        ', 'Taxa        ', 'Taxa        ', 'Taxa                     ', 'Taxa                     ', 'Taxa                     ', '@E 99,9999                                   ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '},;
         {'EYW', '09', 'EYW_DTTAXA', 'D',               8,              0, 'Data da Taxa', 'Data da Taxa', 'Data da Taxa', 'Data da Taxa             ', 'Data da Taxa             ', 'Data da Taxa             ', '@D                                           ', '                                                                                                                                ', cUsado,'                                                                                                                                ', '      ',              0, cReserv,' ', ' ', ' ', 'N', 'A', 'R', ' ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                                                                                                                                ', '                    ', '                                                            ', '                                                                                ', '   ', ' ', ' '};
}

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
         IncProc("Atualizando Dicionario de Dados...")
      Endif
   Next i

   If lSIX
      cTexto += "Foram incluídos índices para as seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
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
      cTexto += "Foram incluídas as seguintes tabelas : " + cAlias + CHR(13) + CHR(10)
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
      cTexto += "Foram incluídos campos nas seguintes tabelas: " + cAlias + CHR(13) + CHR(10)
   EndIf

End Sequence

Return cTexto