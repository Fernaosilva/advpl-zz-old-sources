#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UE712335
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar o inicializador padrão dos campos da tabela EXL no dicionários de dados
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 10/11/2008
Revisao     : 
Obs.        :
*/

User Function UE712335()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd

Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualização do Dicionário de Dados? Esta rotina deve ser utilizada em modo exclusivo." + ENTER +;
                            "Faça um backup dos dicionários e da base de dados antes da atualização.",;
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
    

Local aChamados := {{29, {|| ATUALCPOS()}}}
                              
Private NL := CHR(13) + CHR(10)

Begin Sequence

   ProcRegua(1)
   
   IncProc("Verificando integridade dos dicionários...")
   
   If (lOpen := OpenSm0Ex())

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
			 cTexto += "Empresa: "+SM0->M0_CODIGO + " Filial: " + SM0->M0_CODFIL + CHR(13) + CHR(10)
	  		 
	  		 /* Neste ponto o sistema disparará as funções
	  		    contidas no array aChamados para cada 
	  		    módulo. */
	  		 
	  		 For i := 1 To Len(aChamados)
  	  		    nModulo := aChamados[i,1]
  	  		    ProcRegua(1)
			    IncProc("Analisando Dicionario de Dados...")
			    cTexto += EVAL(aChamados[i,2])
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
			 
			 //cTexto += UAVINTEYX()
			 
			 RpcClearEnv()
			 If !( lOpen := OpenSm0Ex() )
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
Funcao      : OpenSM0Ex
Parametros  : 
Retorno     : lOpen
Objetivos   : Abertura da tabela SM0 (SigaMat)
Autor       : 
Data/Hora   : 09/10/2008
*/

Static Function OpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0 
   
   If !(lOpen := Select("SM0") > 0)
      For nLoop := 1 To 20
          DbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	     If Select("SM0") > 0
            lOpen := .T.
            DbSetIndex("SIGAMAT.IND")
		    DbSelectArea("SM0")
		    Exit
         EndIf
         Sleep(500)
      Next nLoop
      If !lOpen
         Aviso("Atenção", "Não foi possível a abertura da tabela de empresas de forma exclusiva.", {"Sair"}, 2)
         Final("A atualização não foi executada.")
      EndIf
   EndIf

Return lOpen



Static Function AtualCpos()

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
Local cTexto         := "Tabela EXL atualizada."

Local nI             := 0
Local nPos           := 0
Local i              := 0 
Local j              := 0 

Local aHelp          := {}

Begin Sequence 
   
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
   
   //Não Obrigatório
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

   //Complemento de Embarque
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                                            ,"X3_USADO"  ,"X3_RELACAO"                                                               ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                        ,"X3_CBOXSPA"                                                     ,"X3_CBOXENG"                                                     ,"X3_PICTVAR" ,"X3_WHEN"                                  ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EXL"        ,"59"       ,"EXL_REFADD" ,"C"       ,35           ,0            ,"Ref.Adico.  " ,"Ref.Adico.  " ,"Ref.Adico.  " ,"Referencia Adicional"      ,"Referencia Adicional"      ,"Referencia Adicional"      , "@!"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"60"       ,"EXL_DEADLI" ,"D"       ,8            ,0            ,"Dead Line"    ,"Dead Line"    ,"Dead Line"    ,"Dead Line"                 ,"Dead Line"                 ,"Dead Line"                 , "@D"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"61"       ,"EXL_CBKCOM" ,"C"       ,6            ,0            ,"Cod.Comen.BK" ,"Cod.Comen.BK" ,"Cod.Comen.BK" ,"Cod.Memo Coment. BK"       ,"Cod.Memo Coment. BK"       ,"Cod.Memo Coment. BK"       , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"62"       ,"EXL_BKCOM"  ,"M"       ,60           ,0            ,"Coment. BK"   ,"Coment. BK"   ,"Coment. BK"   ,"Comentários para Booking"  ,"Comentários para Booking"  ,"Comentários para Booking"  , ""          ,""                                                                    , cUsado     ,"E_MSMM(EXL->EXL_CBKCOM,60)"                                               ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"63"       ,"EXL_CBKTCO" ,"C"       ,6            ,0            ,"Cod.C.TempBK" ,"Cod.C.TempBK" ,"Cod.C.TempBK" ,"Cod.Memo Coment. TP BK"    ,"Cod.Memo Coment. TP BK"    ,"Cod.Memo Coment. TP BK"    , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"64"       ,"EXL_BKTPCO" ,"M"       ,60           ,0            ,"Com.Temp.BK"  ,"Com.Temp.BK"  ,"Com.Temp.BK"  ,"Coment. de Temp. Booking"  ,"Coment. de Temp. Booking"  ,"Coment. de Temp. Booking"  , ""          ,""                                                                    , cUsado     ,"E_MSMM(EXL->EXL_CBKTCO,60)"                                               ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"65"       ,"EXL_CSICOM" ,"C"       ,6            ,0            ,"Cod.Comen.SI" ,"Cod.Comen.SI" ,"Cod.Comen.SI" ,"Cod.Memo Coment. SI"       ,"Cod.Memo Coment. SI"       ,"Cod.Memo Coment. SI"       , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"66"       ,"EXL_SICOM"  ,"M"       ,60           ,0            ,"Coment. SI"   ,"Coment. SI"   ,"Coment. SI"   ,"Comentários para SI"       ,"Comentários para SI"       ,"Comentários para SI"       , ""          ,""                                                                    , cUsado     ,"E_MSMM(EXL->EXL_CSICOM,60)"                                               ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"67"       ,"EXL_BLCLA1" ,"C"       ,2            ,0            ,"Claus. B/L 1" ,"Claus. B/L 1" ,"Claus. B/L 1" ,"Clausula de B/L 1"         ,"Clausula de B/L 1"         ,"Clausula de B/L 1"         , "@!"        ,"Vazio() .or. ExistCpo("+CHR(34)+"SX5"+CHR(34)+",'CB'+M->EXL_BLCLA1)" , cUsado     ,""                                                                         ,"CB"    ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"68"       ,"EXL_CBLCL1" ,"C"       ,6            ,0            ,"Cod.Memo BL1" ,"Cod.Memo BL1" ,"Cod.Memo BL1" ,"Cod. Memo de Claus. BL 1"  ,"Cod. Memo de Claus. BL 1"  ,"Cod. Memo de Claus. BL 1"  , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"69"       ,"EXL_BLCLM1" ,"M"       ,60           ,0            ,"Com.Clau.BL1" ,"Com.Clau.BL1" ,"Com.Clau.BL1" ,"Coment. para Clausura BL1" ,"Coment. para Clausura BL1" ,"Coment. para Clausura BL1" , ""          ,""                                                                    , cUsado     ,"If(!Empty(M->EXL_BLCLA1),E_MSMM(EXL->EXL_CBLCL1,60),"+CHR(34)+CHR(34)+")" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,"!Empty(M->EXL_BLCLA1)"                    ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"70"       ,"EXL_BLCLA2" ,"C"       ,2            ,0            ,"Claus. B/L 2" ,"Claus. B/L 2" ,"Claus. B/L 2" ,"Clausula de B/L 2"         ,"Clausula de B/L 2"         ,"Clausula de B/L 2"         , "@!"        ,"Vazio() .or. ExistCpo("+CHR(34)+"SX5"+CHR(34)+",'CB'+M->EXL_BLCLA2)" , cUsado     ,""                                                                         ,"CB"    ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"71"       ,"EXL_CBLCL2" ,"C"       ,6            ,0            ,"Cod.Memo BL2" ,"Cod.Memo BL2" ,"Cod.Memo BL2" ,"Cod. Memo de Claus. BL 2"  ,"Cod. Memo de Claus. BL 2"  ,"Cod. Memo de Claus. BL 2"  , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"72"       ,"EXL_BLCLM2" ,"M"       ,60           ,0            ,"Com.Clau.BL2" ,"Com.Clau.BL2" ,"Com.Clau.BL2" ,"Coment. para Clausura BL2" ,"Coment. para Clausura BL2" ,"Coment. para Clausura BL2" , ""          ,""                                                                    , cUsado     ,"If(!Empty(M->EXL_BLCLA2),E_MSMM(EXL->EXL_CBLCL2,60),"+CHR(34)+CHR(34)+")" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,"!Empty(M->EXL_BLCLA2)"                    ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"73"       ,"EXL_BLCLA3" ,"C"       ,2            ,0            ,"Claus. B/L 3" ,"Claus. B/L 3" ,"Claus. B/L 3" ,"Clausula de B/L 3"         ,"Clausula de B/L 3"         ,"Clausula de B/L 3"         , "@!"        ,"Vazio() .or. ExistCpo("+CHR(34)+"SX5"+CHR(34)+",'CB'+M->EXL_BLCLA3)" , cUsado     ,""                                                                         ,"CB"    ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"74"       ,"EXL_CBLCL3" ,"C"       ,6            ,0            ,"Cod.Memo BL3" ,"Cod.Memo BL3" ,"Cod.Memo BL3" ,"Cod. Memo de Claus. BL 3"  ,"Cod. Memo de Claus. BL 3"  ,"Cod. Memo de Claus. BL 3"  , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"75"       ,"EXL_BLCLM3" ,"M"       ,60           ,0            ,"Com.Clau.BL3" ,"Com.Clau.BL3" ,"Com.Clau.BL3" ,"Coment. para Clausura BL3" ,"Coment. para Clausura BL3" ,"Coment. para Clausura BL3" , ""          ,""                                                                    , cUsado     ,"If(!Empty(M->EXL_BLCLA3),E_MSMM(EXL->EXL_CBLCL3,60),"+CHR(34)+CHR(34)+")" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,"!Empty(M->EXL_BLCLA3)"                    ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"76"       ,"EXL_CSIRIN" ,"C"       ,6            ,0            ,"Cod.Com.Rota" ,"Cod.Com.Rota" ,"Cod.Com.Rota" ,"Cod. Memo Coment. Rota"    ,"Cod. Memo Coment. Rota"    ,"Cod. Memo Coment. Rota"    , ""          ,""                                                                    , cNotUsado  ,""                                                                         ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"77"       ,"EXL_SIRINS" ,"M"       ,60           ,0            ,"Coment. Rota" ,"Coment. Rota" ,"Coment. Rota" ,"Coment. Instrução de Rota" ,"Coment. Instrução de Rota" ,"Coment. Instrução de Rota" , ""          ,""                                                                    , cUsado     ,"E_MSMM(EXL->EXL_CSIRIN,60)"                                               ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"78"       ,"EXL_LOCFRE" ,"C"       ,3            ,0            ,"Loc.Pg.Frete" ,"Loc.Pg.Frete" ,"Loc.Pg.Frete" ,"Local de Pgto. de Frete"   ,"Local de Pgto. de Frete"   ,"Local de Pgto. de Frete"   , ""          ,"Vazio() .or. ExistCpo("+CHR(34)+"SY9"+CHR(34)+",M->EXL_LOCFRE,2)"    , cUsado     ,""                                                                         ,"EY9"   ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"79"       ,"EXL_BOOK"   ,"C"       ,35           ,0            ,"Booking"      ,"Booking"      ,"Booking"      ,"Número do Booking"         ,"Número do Booking"         ,"Número do Booking"         , "@!"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"80"       ,"EXL_BKRFIN" ,"C"       ,35           ,0            ,"BK Inttra"    ,"BK Inttra"    ,"BK Inttra"    ,"Número da Ref. BK Inttra"  ,"Número da Ref. BK Inttra"  ,"Número da Ref. BK Inttra"  , "@!"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"81"       ,"EXL_TPSERV" ,"C"       ,1            ,0            ,"Tipo Serv."   ,"Tipo Serv."   ,"Tipo Serv."   ,"Tipo do Serviço"           ,"Tipo do Serviço"           ,"Tipo do Serviço"           , ""          ,"Vazio() .or. Pertence("+CHR(34)+"LF"+CHR(34)+")"                     , cUsado     ,""+CHR(34)+"F"+CHR(34)+""                                                  ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"L=LCL-LessThanFullLoad; F=FCF-FullContainerLoad"                ,"L=LCL-LessThanFullLoad; F=FCF-FullContainerLoad"                ,"L=LCL-LessThanFullLoad; F=FCF-FullContainerLoad"                ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"82"       ,"EXL_TIPMOV" ,"C"       ,1            ,0            ,"Tipo Mov."    ,"Tipo Mov."    ,"Tipo Mov."    ,"Tipo de Movimento"         ,"Tipo de Movimento"         ,"Tipo de Movimento"         , ""          ,"Pertence("+CHR(34)+"1234"+CHR(34)+")"                                , cUsado     ,""+CHR(34)+"1"+CHR(34)+""                                                  ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Port to Port; 2=Door to Port; 3=Port to Door; 4=Door to Door" ,"1=Port to Port; 2=Door to Port; 3=Port to Door; 4=Door to Door" ,"1=Port to Port; 2=Door to Port; 3=Port to Door; 4=Door to Door" ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"83"       ,"EXL_LOCREC" ,"C"       ,3            ,0            ,"Local Receb." ,"Local Receb." ,"Local Receb." ,"Local de Recebimento"      ,"Local de Recebimento"      ,"Local de Recebimento"      , ""          ,"Vazio() .or. ExistCpo("+CHR(34)+"SY9"+CHR(34)+",M->EXL_LOCREC,2)"    , cUsado     ,""                                                                         ,"EY9"   ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"84"       ,"EXL_LOCENT" ,"C"       ,3            ,0            ,"Loc. Entrega" ,"Loc. Entrega" ,"Loc. Entrega" ,"Local de Entrega"          ,"Local de Entrega"          ,"Local de Entrega"          , ""          ,"Vazio() .or. ExistCpo("+CHR(34)+"SY9"+CHR(34)+",M->EXL_LOCENT,2)"    , cUsado     ,""                                                                         ,"EY9"   ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"85"       ,"EXL_ETDORI" ,"D"       ,8            ,0            ,"ETD Origem"   ,"ETD Origem"   ,"ETD Origem"   ,"ETD de Origem"             ,"ETD de Origem"             ,"ETD de Origem"             , "@D"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"86"       ,"EXL_DTRETI" ,"D"       ,8            ,0            ,"Dt. Retirada" ,"Dt. Retirada" ,"Dt. Retirada" ,"Data Retirada Container"   ,"Data Retirada Container"   ,"Data Retirada Container"   , "@D"        ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"87"       ,"EXL_HRRETI" ,"C"       ,4            ,0            ,"Hr. Retirada" ,"Hr. Retirada" ,"Hr. Retirada" ,"Hora Retirada Container"   ,"Hora Retirada Container"   ,"Hora Retirada Container"   , "@R 99:99"  ,""                                                                    , cUsado     ,""                                                                         ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"88"       ,"EXL_TIPOBL" ,"C"       ,1            ,0            ,"Tipo do B/L"  ,"Tipo do B/L"  ,"Tipo do B/L"  ,"Tipo do B/L"               ,"Tipo do B/L"               ,"Tipo do B/L"               , ""          ,"Pertence("+CHR(34)+"12"+CHR(34)+")"                                  , cUsado     ,""+CHR(34)+"1"+CHR(34)+""                                                  ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=BillOfLanding; 2=SeaWayBill"                                  ,"1=BillOfLanding; 2=SeaWayBill"                                  ,"1=BillOfLanding; 2=SeaWayBill"                                  ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"89"       ,"EXL_QTDBL"  ,"N"       ,2            ,0            ,"Quant.  BL"   ,"Quant.  BL"   ,"Quant.  BL"   ,"Quantidade de B/L"         ,"Quantidade de B/L"         ,"Quantidade de B/L"         , "99"        ,"Positivo()"                                                          , cUsado     ,                                                                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"90"       ,"EXL_QTDBLC" ,"N"       ,2            ,0            ,"Qtd Copia BL" ,"Qtd Copia BL" ,"Qtd Copia BL" ,"Quant. de Copias de B/L"   ,"Quant. de Copias de B/L"   ,"Quant. de Copias de B/L"   , "99"        ,"Positivo()"                                                          , cUsado     ,                                                                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,"M->EXL_TIPOBL == "+CHR(34)+"1"+CHR(34)+"" ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"91"       ,"EXL_IMPFRE" ,"C"       ,1            ,0            ,"Imp. Frete?"  ,"Imp. Frete?"  ,"Imp. Frete?"  ,"Imprime Frete no B/L"      ,"Imprime Frete no B/L"      ,"Imprime Frete no B/L"      , ""          ,"Pertence("+CHR(34)+"12"+CHR(34)+")"                                  , cUsado     ,""+CHR(34)+"1"+CHR(34)+""                                                  ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Nao"                                                   ,"1=Sim; 2=Nao"                                                   ,"1=Sim; 2=Nao"                                                   ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })
   Aadd(aSX3,{ "EXL"        ,"92"       ,"EXL_ENVVAL" ,"C"       ,1            ,0            ,"Envia Val.?"  ,"Envia Val.?"  ,"Envia Val.?"  ,"Envia o valor ao Inttra?"  ,"Envia o valor ao Inttra?"  ,"Envia o valor ao Inttra?"  , ""          ,"Pertence("+CHR(34)+"12"+CHR(34)+")"                                  , cUsado     ,""+CHR(34)+"2"+CHR(34)+""                                                  ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Nao"                                                   ,"1=Sim; 2=Nao"                                                   ,"1=Sim; 2=Nao"                                                   ,""           ,""                                         ,""          ,""          ,"5"         ,"N"      })

   //Tabela EXL - Dados Complementares de Embarque
   Aadd(aHelp,{"EXL_REFADD",{"Número de Referencia ",;
                             "ou contrato adicional ",;
                             "utilizado nesse embarque"}})
  
   Aadd(aHelp,{"EXL_BKCOM" ,{"Comentários Gerais referentes ",;
                             "a solicitação de booking ",;
                             "(Não Impressos)"}})

   Aadd(aHelp,{"EXL_BKTCO" ,{"Comentários referentes ao ",;
                             "controle de temperatura ",;
                             "para a solicitação de booking"}})

   Aadd(aHelp,{"EXL_DEADLI",{"Data Limite para a entrega ",;
                             "do container no local de entrega"}})

   Aadd(aHelp,{"EXL_SICOM" ,{"Comentários Gerais referentes ",;
                             "ao Shipping Instructions ",;
                             "(Instrução de Embarque)"}})

   Aadd(aHelp,{"EXL_BLCLA1",{"Cláusula 1 de Comentário ",;
                            "referente ao B/L."}})

   Aadd(aHelp,{"EXL_BLCLM1",{"Comentários adicionais para ",;
                             "a cláusula 1 referente ao B/L"}})
                                                     
   Aadd(aHelp,{"EXL_BLCLA2",{"Cláusula 2 de Comentário ",;
                             "referente ao B/L."}})

   Aadd(aHelp,{"EXL_BLCLM2",{"Comentários adicionais para ",;
                             "a cláusula 2 referente ao B/L"}})

   Aadd(aHelp,{"EXL_BLCLA3",{"Cláusula 3 de Comentário ",;
                            "referente ao B/L."}})

   Aadd(aHelp,{"EXL_BLCLM3",{"Comentários adicionais para ",;
                             "a cláusula 3 referente ao B/L"}})
  
   Aadd(aHelp,{"EXL_SIRINS",{"Instruções de Rota  ",;
                             "para Shipping Instructions " ,;
                             "(Instrução de Embarque)"}})

   Aadd(aHelp,{"EXL_LOCFRE",{"Local onde o Frete  ",;
                             "deverá ser pago"}})

   Aadd(aHelp,{"EXL_BOOK"  ,{"Número do Booking ",;
                             "(Reserva de Praça)"}})
  
   Aadd(aHelp,{"EXL_BKRFIN",{"Número de Referência ",;
                             "do booking no Inttra"}})

   Aadd(aHelp,{"EXL_TPSERV",{"Tipo de Serviço para ",;
                             "carregamento do container"}})

   Aadd(aHelp,{"EXL_TIPMOV",{"Definição do tipo de ",;
                             "movimentação de containeres",;
                             "para este Embarque"}})

   Aadd(aHelp,{"EXL_LOCREC",{"Local de retirada do container ",;
                             "na origem, pelo Armador"}})

   Aadd(aHelp,{"EXL_LOCENT",{"Local de entrega do container ",;
                             "no destino"}})

   Aadd(aHelp,{"EXL_ETDORI",{"Data prevista para a entrega da ",;
                             "mercadoria no local de entrega."}})
    
   Aadd(aHelp,{"EXL_DTRETI",{"Data de retirada do container vazio."}})
   
   Aadd(aHelp,{"EXL_HRRETI",{"Horário de retirada do container vazio."}})
    
   Aadd(aHelp,{"EXL_TIPOBL",{"Seleção do Tipo de B/L que será ",;
                             "gerado a partir do SI. ",;
                             "Necessário Integração com o Inttra"}})

   Aadd(aHelp,{"EXL_QTDBL" ,{"Quantidade de B/L que será gerada. ",;
                             "Se a opção for Bill Of Landing, esse ",;
                             "campo é referente á quantidade de ",;
                             "documentos originais"}})

   Aadd(aHelp,{"EXL_QTDBLC",{"Quantidade de cópias do B/L ",;
                             "que serão geradas a partir do SI."}})
 
   Aadd(aHelp,{"EXL_IMPFRE",{"Define se o Frete será impresso no B/L"}})

   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aSX3))

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))

   For i:= 1 To Len(aSX3)
      lFind := !SX3->(dbSeek(aSX3[i,3]))
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3", lFind)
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
         IncProc("Atualizando Dicionario de Dados...")
   Next
   
End Sequence

Return cTexto