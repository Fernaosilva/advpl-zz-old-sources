#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UAVESTUFAGEM
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados do Protheus 10 Release 1
Autor       : Eduardo Romanini
Data/Hora   : 24/09/07
Revisao     : Aline - Revisão de tabelas complementares
Obs.        :
*/

User Function UAVESTUFAGEM()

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
    

Local aChamados := { {29, {|| UAVESTUFAGEM()}},;
                     {29, {|| UAVESTEYG() }},;
                     {29, {|| UAVESTEX9() }},;
                     {29, {|| UAVESTEEK() }},;
                     {29, {|| UAVESTEXA() }}}
                              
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
Function UAVESTUFAGEM()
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
   //Criação de Indices//
   //////////////////////
   
   //Cadastro de Tipo de Container
   //          "INDICE" ,"ORDEM" ,"CHAVE"                  ,"DESCRICAO"      ,"DESCSPA"        ,"DESCENG"        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYG"    ,"1"     ,"EYG_FILIAL+EYG_CODCON"  ,"Cod.cont"       ,"Cod.cont"       ,"Cod.cont"       ,"U"      ,""   ,""         ,""        })
  
   //Cadastro de Estufagem de mercadorias
   //          "INDICE" ,"ORDEM" ,"CHAVE"                                              ,"DESCRICAO"                      ,"DESCSPA"                        ,"DESCENG"                        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYH"    ,"1"     ,"EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_ID+EYH_IDVINC"  ,"Estufado?+Cod. Emb.+ID+ID Vinc" ,"Estufado?+Cod. Emb.+ID+ID Vinc" ,"Estufado?+Cod. Emb.+ID+ID Vinc" ,"U"      ,""   ,""         ,""        })
   Aadd(aSIX,{ "EYH"    ,"2"     ,"EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_SEQEMB"         ,"Estufado?+Cod. Emb.+Seq. Emb."  ,"Estufado?+Cod. Emb.+Seq. Emb."  ,"Estufado?+Cod. Emb.+Seq. Emb."  ,"U"      ,""   ,""         ,""        })
   Aadd(aSIX,{ "EYH"    ,"3"     ,"EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_IDVINC"         ,"Estufado?+Cod. Emb.+ID Vinc"    ,"Estufado?+Cod. Emb.+ID Vinc"    ,"Estufado?+Cod. Emb.+ID Vinc"    ,"U"      ,""   ,""         ,""        })
   //Cadastro de Containeres
   aAdd(aSIX,{ "EX9"    ,"2"     ,"EX9_FILIAL+EX9_PREEMB+EX9_ID"                       ,"Cod. Embarque+Container"        ,"Cod. Embarque+Container"        ,"Cod. Embarque+Container"        ,"U"      ,""   ,""         ,""        })

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////
   
   //Tipo de Container
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"              ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX2,{ "EYG"      ,"\DATA\"  ,"EYG"+SM0->M0_CODIGO+"0" ,"Tipo de Container"        ,"Tipo de Container"        ,"Tipo de Container"        ,""          ,"C"       ,0          ,""       ,"" ,"S"       , 29         })
    
   //Estufagem de Mercadorias
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"              ,"X2_NOME"                        ,"X2_NOMESPA"                     ,"X2_NOMEENG"                     ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"           ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX2,{ "EYH"      ,"\DATA\"  ,"EYH"+SM0->M0_CODIGO+"0"  ,"Estufagem de mercadoria"        ,"Estufagem de mercadoria"        ,"Estufagem de mercadoria"        ,""          ,"E"       ,0          ,""       ,"EYH_FILIAL+EYH_ESTUF+EYH_PREEMB+EYH_ID" ,"S"       , 29         })

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////
   
   //Cadastro de Containers     
   Aadd(aSX3,{ "EX9"        ,"18"       ,"EX9_ID"     ,"C"       ,6            ,0            ,"Id. Estuf."   ,"Id. Estuf."   ,"Id. Estuf."   ,"Identificação na Estuf."   ,"Identificação na Estuf."   ,"Identificação na Estuf."   , ""          ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })      

   //Tipo de Container
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EYG"        ,"01"       ,"EYG_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial do Sistema"   , "Filial"     ,"Filial"       ,"Filial"        , ""          ,""          ,""          ,""               ,""      ,0          ,""          ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""         })
   Aadd(aSX3,{ "EYG"        ,"02"       ,"EYG_CODCON" ,"C"       ,4            ,0            ,"Cod.cont"     ,"Cod.cont"     ,"Cod.cont"            ,""            ,""             ,""              , "@!"        ,""          ,cUsado      ,""               ,""      ,0          ,""          ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""         })                                                                                                                                                                                                                                                                                                                                                                                                                                                         
   Aadd(aSX3,{ "EYG"        ,"03"       ,"EYG_DESCON" ,"C"       ,60           ,0            ,"Desc.cont"    ,"Desc.cont"    ,"Desc.cont"           ,""            ,""             ,""              , ""          ,""          ,cUsado      ,""               ,""      ,0          ,""          ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""         })
   Aadd(aSX3,{ "EYG"        ,"04"       ,"EYG_COMCON" ,"N"       ,10           ,4            ,"Comp.cont"    ,"Comp.cont"    ,"Comp.cont"           , ""           ,""             ,""              , ""          ,""          ,cUsado      ,""               ,""      ,0          ,""          ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""         })
   Aadd(aSX3,{ "EYG"        ,"05"       ,"EYG_ALTCON" ,"N"       ,10           ,4            ,"Alt.cont"     ,"Alt.cont"     ,"Alt.cont"            , ""           ,""             ,""              , ""          ,""          ,cUsado      ,""               ,""      ,0          ,""          ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""         })
   
   //Estufagem de Mercadorias
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"              ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"   ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EYH"        ,"01"       ,"EYH_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                  ,"Filial"                    ,"Filial"                    , "@!"        ,""           , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""          ,""          ,"N"         ,""           ,""           ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"02"       ,"EYH_ESTUF " ,"C"       ,1            ,0            ,"Estufado?"    ,"Estufado?"    ,"Estufado?"    ,""                        ,""                          ,""                          , "@!"        ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"03"       ,"EYH_PREEMB" ,"C"       ,20           ,0            ,"Cod. Emb."    ,"Cod. Emb."    ,"Cod. Emb."    ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"04"       ,"EYH_ID"     ,"C"       ,6            ,0            ,"ID"           ,"ID"           ,"ID"           ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"05"       ,"EYH_IDVINC" ,"C"       ,6            ,0            ,"ID Vinc."     ,"ID Vinc."     ,"ID Vinc."     ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"06"       ,"EYH_CODCON" ,"C"       ,4            ,0            ,"Cod Cont."    ,"Cod Cont."    ,"Cod Cont."    ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"07"       ,"EYH_LOTE"   ,"C"       ,10           ,0            ,"Lote"         ,"Lote"         ,"Lote"         ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"08"       ,"EYH_CODEMB" ,"C"       ,20           ,0            ,"Embalagem"    ,"Embalagem"    ,"Embalagem"    ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"09"       ,"EYH_DESEMB" ,"C"       ,40           ,0            ,"Desc. Emb."   ,"Desc. Emb."   ,"Desc. Emb."   ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"10"       ,"EYH_QTDEMB" ,"N"       ,10           ,0            ,"Qtd. de Emb." ,"Qtd. de Emb." ,"Qtd. de Emb." ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"11"       ,"EYH_COD_I " ,"C"       ,15           ,0            ,"Cod. Prod."   ,"Cod. Prod."   ,"Cod. Prod."   ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"12"       ,"EYH_SEQEMB" ,"C"       ,6            ,0            ,"Seq.Emb."     ,"Seq.Emb."     ,"Seq.Emb."     ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"13"       ,"EYH_QTD"    ,"N"       ,15           ,0            ,"Quantidade"   ,"Quantidade"   ,"Quantidade"   ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"14"       ,"EYH_SALDO " ,"N"       ,15           ,3            ,"Saldo"        ,"Saldo"        ,"Saldo"        ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"15"       ,"EYH_UNIDAD" ,"C"       ,2            ,0            ,"Unidade"      ,"Unidade"      ,"Unidade"      ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"16"       ,"EYH_EMBSUP" ,"C"       ,20           ,0            ,"Embalagem S." ,"Embalagem S." ,"Embalagem S." ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"17"       ,"EYH_RELSUP" ,"N"       ,20           ,8            ,"Relação E.S." ,"Relação E.S." ,"Relação E.S." ,""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"18"       ,"EYH_PSLQUN" ,"N"       ,17           ,3            ,"Pes. Liq. Un.","Pes. Liq. Un.","Pes. Liq. Un.",""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"19"       ,"EYH_PSBRUN" ,"N"       ,17           ,3            ,"Pes. Br. Un. ","Pes. Br. Un. ","Pes. Br. Un. ",""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"20"       ,"EYH_PSLQTO" ,"N"       ,17           ,3            ,"Pes. Liq. To.","Pes. Liq. To.","Pes. Liq. To.",""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"21"       ,"EYH_PSBRTO" ,"N"       ,17           ,3            ,"Pes. Br. To. ","Pes. Br. To. ","Pes. Br. To. ",""                        ,""                          ,""                          , ""          ,""           , cUsado     ,""                           ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   Aadd(aSX3,{ "EYH"        ,"22"       ,"EYH_PLT"    ,"C"       ,01           ,0            ,"Pallet?"      ,"Pallet?"      ,"Pallet?"      ,"Pallet?"                 ,""                          ,""                          , ""          ,""           , cUsado     ,"N"                          ,""      ,0          , cReserv    ,""         ,""          ,""          ,"N"         ,"A"          ,"R"          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,""      })
   
   ///////////////////////
   //Criação dos Folders//
   ///////////////////////

   //Tipo de Container
   //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC"           ,"XA_DESCSPA"           ,"XA_DESCENG"           ,"XA_PROPRI" 
   Aadd(aSXA,{ "EYG"      ,"1"        ,"Tipo de Container"    ,"Tipo de Container"    ,"Tipo de Container"    ,"S"        })   


   ////////////////////////////////
   //Criação de Tabelas Genéricas//
   ////////////////////////////////

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////

   //"Habilita a nova rotina de estufagem no Sigaeec"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0146" ,"L"       ,"Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec","Habilita a nova rotina de estufagem no Sigaeec" ,""         ,""           ,""           ,""          ,""           ,""           ,".F."          ,".T."          ,".T."          ,".T."         ,".T."      })
   
   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////
   
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////

   //Tipos de Container
   //         "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
   Aadd(aSXB,{ "EYG"     , "1"      ,"01"     ,"DB"        ,"Tipos de Container","Tipos de Container","Tipos de Container","EYG"             })   
   Aadd(aSXB,{ "EYG"     , "2"      ,"01"     ,"01"        ,"Cod.cont"          ,"Cod.cont"          ,"Cod.cont"          ,""                })      
   Aadd(aSXB,{ "EYG"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"     ,"Cadastra Novo"     ,"Cadastra Novo"     ,"01"              })      
   Aadd(aSXB,{ "EYG"     , "4"      ,"01"     ,"01"        ,"Cod.cont"          ,"Cod.cont"          ,"Cod.cont"          ,"EYG_CODCON"      })      
   Aadd(aSXB,{ "EYG"     , "4"      ,"01"     ,"02"        ,"Desc.cont"         ,"Desc.cont"         ,"Desc.cont"         ,"EYG_DESCON"      })      
   Aadd(aSXB,{ "EYG"     , "4"      ,"01"     ,"03"        ,"Comp.cont"         ,"Comp.cont"         ,"Comp.cont"         ,"EYG_COMCON"      })      
   Aadd(aSXB,{ "EYG"     , "4"      ,"01"     ,"04"        ,"Alt.cont"          ,"Alt.cont"          ,"Alt.cont"          ,"EYG_ALTCON"      })      
   Aadd(aSXB,{ "EYG"     , "5"      ,"01"     ,""          ,""                  ,""                  ,""                  ,"EYG->EYG_CODCON" }) 

   //Itens do Embarque
   //         "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
   Aadd(aSXB,{ "EE9"     , "1"      ,"01"     ,"DB"        ,"Itens do embarque"   ,"Itens do embarque"   ,"Itens do embarque"   ,"EE9"                               })
   Aadd(aSXB,{ "EE9"     , "2"      ,"01"     ,"03"        ,"Prep.embarq. + Seq.e","Prep.embarq. + Seq.e","Prep.embarq. + Seq.e",""                                  })
   Aadd(aSXB,{ "EE9"     , "4"      ,"01"     ,"01"        ,"Codigo Item"         ,"Codigo Item"         ,"Codigo Item"         ,"EE9_COD_I"                         })
   Aadd(aSXB,{ "EE9"     , "4"      ,"01"     ,"02"        ,"Seq.Embarq."         ,"Seq.Embarq."         ,"Seq.Embarq."         ,"EE9_SEQEMB"                        })
   Aadd(aSXB,{ "EE9"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_COD_I"                    })
   Aadd(aSXB,{ "EE9"     , "5"      ,"02"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_SEQEMB"                   })
   Aadd(aSXB,{ "EE9"     , "6"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EE9->EE9_PREEMB == EEC->EEC_PREEMB"})


   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
  
   //Tabela EYG - Tipos de Container
   Aadd(aHelp,{"EYG_CODCON",{"Código do tipo de container ",;
                             "utilizado pelo Inttra"}}) 
   
   Aadd(aHelp,{"EYG_DESCON",{"Descrição do tipo de container ",;
                             "utilizado pelo Inttra"}})                          
   
   Aadd(aHelp,{"EYG_COMCON",{"Comprimento do tipo de container selecionado ",;
                             "utilizado pelo Inttra"}})                            
   
   Aadd(aHelp,{"EYG_ALTCON",{"Altura do tipo de container selecionado ",;
                             "utilizado pelo Inttra"}})  
   
   Aadd(aHelp,{"EYG_FILIAL",{"Filial do sistema ",;
                             "utilizado pelo Inttra"}})
                             
   //Tabela EYH - Estufagem de Mercadorias
   Aadd(aHelp,{"EYH_CODCON",{"Código do Container utilizado para a estufagem ",;
                             "utilizado pelo Inttra"}})                           
    
   Aadd(aHelp,{"EYH_CODEMB",{"Código da Embalagem utilizada para a estufagem ",;
                             "utilizado pelo Inttra"}})
   
   Aadd(aHelp,{"EYH_COD_I",{"Código do produto utilizado para a estufagem ",;
                            "utilizado pelo Inttra"}}) 
   
   Aadd(aHelp,{"EYH_DESEMB",{"A descrição da embalagem utilizada para a estufagem ",;
                            "utilizado pelo Inttra"}})                         
   
   Aadd(aHelp,{"EYH_EMBSUP",{"Qual a embalagem superior utilizada para a estufagem ",;
                            "utilizado pelo Inttra"}})                                                  
   
   Aadd(aHelp,{"EYH_ESTUF",{" Indica se a mercadoria será estufada ",;
                            "utilizado pelo Inttra"}})
  
   Aadd(aHelp,{"EYH_FILIAL",{"Filial do sistema ",;
                            "utilizado pelo Inttra"}})
  
   Aadd(aHelp,{"EYH_ID",{"Identificação única da embalagem ",;
                            "utilizado pelo Inttra"}})
   
   Aadd(aHelp,{"EYH_IDVINC",{"Identificação única da embalagem ",;
                            "utilizado pelo Inttra"}})
   
   Aadd(aHelp,{"EYH_LOTE",{"Qual o número do lote para esta mercadoria ",;
                            "utilizado pelo Inttra"}})
                            
   Aadd(aHelp,{"EYH_PREEMB",{"Informe o código do embarque ",;
                            "utilizado pelo Inttra"}})                         
                            
   Aadd(aHelp,{"EYH_QTD",{"Informe a quantidade da embalagem utilizada para a estufagem ",;
                            "utilizado pelo Inttra"}})                        
                            
   Aadd(aHelp,{"EYH_QTDEMB",{"Informe a quantidade de embalagem utilizada para a estufagem ",;
                            "utilizado pelo Inttra"}})                         
                            
   Aadd(aHelp,{"EYH_RELSUP",{"Relação com a embalagem superior ",;
                            "utilizado pelo Inttra"}})                         
   
   Aadd(aHelp,{"EYH_SALDO",{"Mostra o saldo da mercadoria não estufada ",;
                            "utilizado pelo Inttra"}})
                            
   Aadd(aHelp,{"EYH_SEQEMB",{"Sequência do item do embarque ",;
                            "utilizado pelo Inttra"}})
   
   Aadd(aHelp,{"EYH_UNIDAD",{"Unidade de medida da Quantidade de Embalagem ",;
                            "utilizado pelo Inttra"}})                         
  
   /////////////////////////////////
   //Inicio da Gravação de Indices//
   /////////////////////////////////

   //Alias a ser atualizado
   cAliSx  := "SIX"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSix
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSIXEstrut
   //Chave de busca
   bChave  := {|| aSIX[i,1]+aSIX[i,2] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| aSIX[i,1] }
   //Variável de log
   cTexto  += ENTER + "Atualização de Índices:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| 'Índice: ' + aSIX[i,2] + ' Tabela: ' + aSIX[i,1] + " Chave: " + aSix[i,3] }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

   /////////////////////////////////
   //Inicio da Gravação de Tabelas//
   /////////////////////////////////

   //Alias a ser atualizado
   cAliSx  := "SX2"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSx2
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSX2Estrut
   //Chave de busca
   bChave  := {|| aSx2[i,1] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| aSx2[i,1] }
   //Variável de log
   cTexto  += ENTER + "Atualização de Tabelas:"  + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Tabela: " + aSx2[i,1] }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

   ////////////////////////////////
   //Inicio da Gravação de Campos//
   ////////////////////////////////

   //Alias a ser atualizado
   cAliSx  := "SX3"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSx3
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSX3Estrut
   //Chave de busca
   bChave  := {|| IncSpace(aSX3[i,3], 10, .F.) }
   //Índice para busca da chave
   nIndSx := 2
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| aSx3[i,1] }
   //Variável de log
   cTexto  += ENTER + "Atualização de Campos:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Campo: " + aSx3[i,3] }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

   /////////////////////////////////
   //Inicio da Gravação de Folders//
   /////////////////////////////////

   //Alias a ser atualizado
   cAliSx  := "SXA"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSxA
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSXAEstrut
   //Chave de busca
   bChave  := {|| aSXA[i,1]+aSXA[i,2] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| aSXA[i,1] }
   //Variável de log
   cTexto  += ENTER + "Atualização de Folders:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Tabela: " + aSXA[i,1] + " Folder: " + aSXA[i,2] }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf
   
   ///////////////////////////////////////////
   //Inicio da Gravação de Tabelas Genéricas//
   ///////////////////////////////////////////

   //Alias a ser atualizado
   cAliSx  := "SX5"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSx5
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSX5Estrut
   //Chave de busca
   bChave  := {|| aSX5[i,1]+aSX5[i,2]+aSX5[i,3] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| "SX5" }
   //Variável de log
   cTexto  += ENTER + "Atualização de Tabelas Genéricas:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Filial: " + aSX5[i,1] + "Tabela: " + aSX5[i,2] + " Chave: " + aSX5[i,3] }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf
    
   ////////////////////////////////////
   //Inicio da Gravação de Parâmetros//
   ////////////////////////////////////
   //Alias a ser atualizado
   cAliSx  := "SX6"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSx6
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSX6Estrut
   //Chave de busca
   bChave  := {|| aSX6[i,1]+aSX6[i,2] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| "SX6" }
   //Variável de log
   cTexto  += ENTER + "Atualização de parâmetros:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Filial: " + aSX6[i,1] + "Parâmetro: " + aSX6[i,2]}

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

   ///////////////////////////////////
   //Inicio da Gravação dos Gatilhos//
   ///////////////////////////////////
   //Alias a ser atualizado
   cAliSx  := "SX7"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSx7
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSX7Estrut
   //Chave de busca
   bChave  := {|| aSX7[i,1]+aSX7[i,2] }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| "SX7" }
   //Variável de log
   cTexto  += ENTER + "Atualização de Gatilhos:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Filial: " + aSX7[i,1] + "Parâmetro: " + aSX7[i,2]}

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         cCpoAtu += Eval(bMsg) + ENTER
      Else
         cCpoInc += Eval(bMsg) + ENTER
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

   //////////////////////////////////////////
   //Inicio da Gravação de Consultas Padrão//
   //////////////////////////////////////////
   //Alias a ser atualizado
   cAliSx  := "SXB"
   //Array contendo os campos que serão incluídos
   aCpoSx  := aSxB
   //Array contendo a relação (estrutura) dos campos que serão incluídos com a tabela
   aStruSx := aSXBEstrut
   //Chave de busca
   bChave  := {|| AvKey(aSXB[i,1],"XB_ALIAS")+AvKey(aSXB[i,2],"XB_TIPO")+AvKey(aSXB[i,3],"XB_SEQ")+AvKey(aSXB[i,4],"XB_COLUNA") }
   //Índice para busca da chave
   nIndSx := 1
   //Arquivo que deve ser atualizado na base de dados
   bArqUpd := {|| "SXB" }
   //Variável de log
   cTexto  += ENTER + "Atualização de Consultas Padrão:" + ENTER + Repl("-", 25) + ENTER
   //Controle dos campos atualizados (já existentes)
   cCpoAtu := ""
   //Controle dos campos incluídos (novos)
   cCpoInc := ""
   //Mensagem a ser adicionada para cada registro atualizado
   bMsg    := {|| "Consulta: " + AvKey(aSXB[i,1],"XB_ALIAS") }

   //Atualiza a régua com os registros para que serão atualizados para o alias atual
   ProcRegua(Len(aCpoSx))
   //Seleciona o alias e seta a ordem definida
   DbSelectArea(cAliSx)
   DbSetOrder(nIndSx)
   //Início da atualização
   DbSelectArea(cAliSx)
   For i := 1 To Len(aCpoSx)
      IncProc("Verificando: " + Eval(bMsg))
      lFound := DbSeek(Eval(bChave))
      //Se encontrar o registro, exclui (para manter o registro deletado como histórico)
      If lFound
         RecLock(cAliSx, .F.)
         DbDelete()
         MsUnlock()
      EndIf
      //Inclui o registro atualizado
      RecLock(cAliSx, .T.)
	  For j:=1 To Len(aCpoSx[i])
         If FieldPos(aStruSx[j])>0 .And. aCpoSx[i,j] != NIL
            FieldPut(FieldPos(aStruSx[j]),aCpoSx[i,j])
         EndIf
      Next j
      MsUnlock()
      //Caso necessário, inclui no array aArqUpd o alias a ser atualizado no final do update (utilizando X31UpdTable)
      If !Empty(Eval(bArqUpd)) .And. aScan(aArqUpd, Eval(bArqUpd)) == 0
         aAdd(aArqUpd, Eval(bArqUpd))
      EndIf
      If lFound
         If At(Eval(bMsg), cCpoAtu) == 0
            cCpoAtu += Eval(bMsg) + ENTER
         EndIf
      Else
         If At(Eval(bMsg), cCpoInc) == 0
            cCpoInc += Eval(bMsg) + ENTER
         EndIf
      EndIf
   Next
   //Informa em cTexto as atualizações efetuadas
   If Len(cCpoInc) > 0
      cTexto += "Foram incluídos os seguintes registros: " + ENTER + cCpoInc
   EndIf
   If Len(cCpoAtu) > 0
      cTexto += "Foram atualizados os seguintes registros: " + ENTER + cCpoAtu
   EndIf
   If Len(cCpoInc) == 0 .And. Len(cCpoAtu) == 0
      cTexto += "Não foi necessária nenhuma atualização." + ENTER
   EndIf

End Sequence

Return cTexto

/*
*-------------------------------------------------------------------------------------* 
  FIM DO Update
*-------------------------------------------------------------------------------------*
*/  

/*
Função     : UAVINTTRA()
Parâmetros : Nenhum
Retorno    : Nenhum
Objetivos  : Atualização do INTTRA
Autor      : Rodrigo Mendes Diaz
Data/Hora  : 25/09/07 - 16:45
Revisao    : 
Obs.       :
*/

Function UAVESTEYG()
Local aIndice  := {"EYG_CODCON", "EYG_COMCON", "EYG_ALTCON", "EYG_DESCON"}
Local cRet := ""
Local nInc1, nInc2, nInc3
Local aTabelas

Begin Sequence

aTabelas := {{"EYG", ;
{{"	22B0	",	20	,	8.5	,"	20 Bulk	"},;
{"	22G0	",	20	,	8.5	,"	20 Standard Dry	"},;
{"	22H0	",	20	,	8.5	,"	20 Insulated (Conair)	"},;
{"	22P1	",	20	,	8.5	,"	20 Flat Rack	"},;
{"	22P3	",	20	,	8.5	,"	20 Collapsible Flat Rack	"},;
{"	22R1	",	20	,	8.5	,"	20 Reefer	"},;
{"	22T0	",	20	,	8.5	,"	20 Tank	"},;
{"	22U1	",	20	,	8.5	,"	20 Open Top	"},;
{"	22UP	",	20	,	8.5	,"	20 Hard Top	"},;
{"	22VH	",	20	,	8.5	,"	20 Ventilated	"},;
{"	29P0	",	20	,	1	,"	20 Platform	"},;
{"	42G0	",	40	,	8.5	,"	40 Standard Dry	"},;
{"	42P1	",	40	,	8.5	,"	40 Flat Rack	"},;
{"	42P3	",	40	,	8.5	,"	40 Collapsible Flat Rack	"},;
{"	42R1	",	40	,	8.5	,"	40 Reefer	"},;
{"	42T0	",	40	,	8.5	,"	40 Tank	"},;
{"	42U1	",	40	,	8.5	,"	40 Open Top	"},;
{"	42UP	",	40	,	8.5	,"	40 Hard Top	"},;
{"	42VH	",	40	,	8.5	,"	40 Ventilated	"},;
{"	45G0	",	40	,	9.5	,"	40 High Cube	"},;
{"	45UP	",	40	,	9.5	,"	40 High Cube Hard Top	"},;
{"	49P0	",	40	,	4	,"	40 Platform	"},;
{"	L5G1	",	45	,	9	,"	45 High Cube	"},;
{"	L5R1	",	45	,	9.5	,"	45 Reefer High Cube	"},;
{"	42H0	",	40	,	8.5	,"	40 Insulated (Conair)	"},;
{"	45R1	",	40	,	9.5	,"	40 Reefer High Cube	"}}}}



For nInc1 := 1 To Len(aTabelas)
   If (Select(aTabelas[nInc1][1]) == 0 .And. !ChkFile(aTabelas[nInc1][1]))
      Break
   EndIf
   EYG->(DbGoTop())
   EYG->(DbEval({|| RecLock("EYG", .F.), EYG->(DbDelete()), EYG->(MsUnlock()) }))
   For nInc2 := 1 To Len(aTabelas[nInc1][2])
      RecLock(aTabelas[nInc1][1], .T.)
      (aTabelas[nInc1][1])->&(aTabelas[nInc1][1] + "_FILIAL") := ""
      For nInc3 := 1 To Len(aIndice)
         If ValType(aTabelas[nInc1][2][nInc2][nInc3]) == "C"
            aTabelas[nInc1][2][nInc2][nInc3] := AllTrim(aTabelas[nInc1][2][nInc2][nInc3])
            While At("	", aTabelas[nInc1][2][nInc2][nInc3]) > 0
               aTabelas[nInc1][2][nInc2][nInc3] := StrTran(aTabelas[nInc1][2][nInc2][nInc3], "	", "")
            EndDo
         EndIf
         //Grava campo
         Eval(FieldWBlock(aIndice[nInc3], Select(aTabelas[nInc1][1])), aTabelas[nInc1][2][nInc2][nInc3])
      Next
      (aTabelas[nInc1][1])->(MsUnlock())
   Next
   cRet += "Tabela EYG carregada corretamente." + CHR(13)+CHR(10)
Next

End Sequence

Return cRet

Function UAVESTEX9()
Local cTexto := ""
Local aOrd := SaveOrd("SX3")

Begin Sequence

   SX3->(DbSetOrder(2))   
   If !SX3->(DbSeek("EEC_PEDREF"))
      cTexto := "O campo 'EX9_CONTNR' não foi atualizado porque o campo auxiliar 'EEC_PEDREF' não foi encontrado." + NL
      Break
   EndIf

   cUsado  := SX3->X3_USADO

   If SX3->(DbSeek("EX9_CONTNR"))
      SX3->(RecLock("SX3", .F.))  
      SX3->X3_PICTURE := "@99999999999999999"
      SX3->X3_USADO := cUsado
      SX3->(MsUnlock())
      cTexto := "O campo 'EX9_CONTNR' foi atualizado corretamente." + NL
   Else
      cTexto := "O campo 'EX9_CONTNR' não foi atualizado porque não foi encontrado no dicionário de dados." + NL
   EndIf

End Sequence

RestOrd(aOrd, .T.)
Return cTexto

Function UAVESTEEK()
Local cTexto := ""
Local aOrd := SaveOrd("SX2")

   SX2->(DbSetOrder())
   If SX2->(DbSeek("EEK"))
      If AllTrim(SX2->X2_UNICO) <> "EEK_FILIAL+EEK_TIPO+EEK_PEDIDO+EEK_SEQUEN+EEK_CODIGO+EEK_SEQ"
         SX2->(RecLock("SX2", .F.))
         SX2->X2_UNICO := "EEK_FILIAL+EEK_TIPO+EEK_PEDIDO+EEK_SEQUEN+EEK_CODIGO+EEK_SEQ"
         SX2->(MsUnlock())
         cTexto := "A chave única da tabela 'EEK' foi atualizada." + NL
      EndIf
   EndIf

RestOrd(aOrd, .T.)
Return cTexto

Function UAVESTEXA()
Local cTexto := ""
Local aOrd := SaveOrd("SX3")

   SX3->(DbSetOrder(2))
   If SX3->(DbSeek("EXA_COD_I"))
      If SX3->X3_VISUAL <> "A" .Or. SX3->X3_F3 <> "EE9"
         SX3->(RecLock("SX3", .F.))
         SX3->X3_VISUAL := "A"
         SX3->X3_F3 := "EE9"
         SX3->(MsUnlock())
         cTexto := "O campo 'EXA_COD_I' foi atualizado." + NL
      EndIf
   Else
      cTexto := "O campo 'EXA_COD_I' não foi atualizado porque não foi encontrado no dicionário de dados." + NL
   EndIf

   If SX3->(DbSeek("EXA_SEQEMB"))
      If SX3->X3_VISUAL <> "V"
         SX3->(RecLock("SX3", .F.))
         SX3->X3_VISUAL := "V"
         SX3->(MsUnlock())
         cTexto := "O campo 'EXA_SEQEMB' foi atualizado." + NL
      EndIf
   Else
      cTexto := "O campo 'EXA_SEQEMB' não foi atualizado porque não foi encontrado no dicionário de dados." + NL
   EndIf

RestOrd(aOrd, .T.)
Return cTexto
