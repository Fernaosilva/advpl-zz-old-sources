#INCLUDE "Protheus.ch"
#INCLUDE "Average.ch"

/*
Funcao      : UAVINTTRA
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados do Protheus 10 Release 1
Autor       : Eduardo Romanini
Data/Hora   : 24/09/07
Revisao     : Aline - Revisão de tabelas complementares
Obs.        :
*/

User Function UAVINTTRA()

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
    

Local aChamados := { {29, {|| UAVINTTRA()}}}
                              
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
			 
			 //cTexto += UAVINTEYX()
			 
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
Function UAVINTTRA()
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

//Códigos SCAC
Local aEYK           := {}
Local aEYKEstrut     := {}  

//Códigos SCAC
Local aEYL           := {}
Local aEYLEstrut     := {}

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
   
   //Códigos SCAC
   aEYKEstrut:= { "EYK_FILIAL" ,"EYK_SCAC" ,"EYK_DESC" }   
   
   //Embalagens Inttra
   aEYLEstrut:= { "EYL_FILIAL" ,"EYL_COD" ,"EYL_DESC" }   
   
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
   
   //Dados Complemetares do Exportador
   //          "INDICE" ,"ORDEM" ,"CHAVE"                       ,"DESCRICAO"           ,"DESCSPA"             ,"DESCENG"             ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYI"    ,"1"     ,"EYI_FILIAL+EYI_COD+EYI_LOJA" ,"Cod. Export. + Loja" ,"Cod. Export. + Loja" ,"Cod. Export. + Loja" ,"S"      ,""   ,""         ,"S"        })   

   //Dados Complemetares de Produtos
   //          "INDICE" ,"ORDEM" ,"CHAVE"              ,"DESCRICAO"    ,"DESCSPA"      ,"DESCENG"      ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYJ"    ,"1"     ,"EYJ_FILIAL+EYJ_COD" ,"Cod. Produto" ,"Cod. Produto" ,"Cod. Produto" ,"S"      ,""   ,""         ,"S"        })   

   //Códigos SCAC de Armadores
   //          "INDICE" ,"ORDEM" ,"CHAVE"               ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYK"    ,"1"     ,"EYK_FILIAL+EYK_SCAC" ,"Cod. SCAC" ,"Cod. SCAC" ,"Cod. SCAC" ,"S"      ,""   ,""         ,"S"       }) 

   //Embalagens Inttra   
   //          "INDICE" ,"ORDEM" ,"CHAVE"               ,"DESCRICAO" ,"DESCSPA"   ,"DESCENG"   ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "EYL"    ,"1"     ,"EYL_FILIAL+EYL_COD"  ,"Codigo"    ,"Codigo"    ,"Codigo"    ,"S"      ,""   ,""         ,"S"       })   
  
   //Cadastro de Portos e Aeroportos
   //          "INDICE" ,"ORDEM" ,"CHAVE"                ,"DESCRICAO"      ,"DESCSPA"        ,"DESCENG"        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
   Aadd(aSIX,{ "SY9"    ,"4"     ,"Y9_FILIAL+Y9_UNCODE"  ,"Codigo UNLOCOD" ,"Codigo UNLOCOD" ,"Codigo UNLOCOD" ,"S"      ,""   ,""         ,"S"       })   

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////
   
   //Dados Complemetares do Exportador   
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                    ,"X2_NOMESPA"                 ,"X2_NOMEENG"                 ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                    ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX2,{ "EYI"      ,"\DATA\"  ,"EYI"+SM0->M0_CODIGO+"0" ,"Dados Compl. de Exportador" ,"Dados Compl. de Exportador" ,"Dados Compl. de Exportador" ,""          ,"C"       ,0          ,""       ,"EYI_FILIAL+EYI_COD+EYI_LOJA" ,"S"       , 29         })
   
   //Dados Complemetares de Produtos
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"           ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX2,{ "EYJ"      ,"\DATA\"  ,"EYJ"+SM0->M0_CODIGO+"0" ,"Dados Compl. de Produtos" ,"Dados Compl. de Produtos" ,"Dados Compl. de Produtos" ,""          ,"C"       ,0          ,""       ,"EYJ_FILIAL+EYJ_COD" ,"S"       , 29         })

   //Códigos SCAC de Armadores
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"            ,"X2_PYME" ,"X2_MODULO"
   Aadd(aSX2,{ "EYK"      ,"\DATA\"  ,"EYK"+SM0->M0_CODIGO+"0" ,"Código SCAC de Armadores" ,"Código SCAC de Armadores" ,"Código SCAC de Armadores" ,""          ,"C"       ,0          ,""       ,"EYK_FILIAL+EYK_SCAC" ,"S"       , 29         })
 
   //Embalagens Inttra
   //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                  ,"X2_NOMESPA"               ,"X2_NOMEENG"               ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"           ,"X2_PYME" ,"X2_MODULO"
   //Aadd(aSX2,{ "EYL"      ,"\DATA\"  ,"EYL"+SM0->M0_CODIGO+"0" ,"Embalagens Inttra"        ,"Embalagens Inttra"        ,"Embalagens Inttra"        ,""          ,"C"       ,0          ,""       ,"EYL_FILIAL+EYL_COD" ,"S"       , 29         })


   //////////////////////
   //Criação dos Campos//
   //////////////////////

   //Histórico de documentos
   Aadd(aSX3,{ "SY0"        ,"14"       ,"Y0_ARQPDF"  ,"C"       ,50           ,0            ,"Arquivo PDF" ,"Arquivo PDF"   ,"Arquivo PDF"  ,"Arquivo PDF"             ,"Arquivo PDF"               ,"Arquivo PDF"              , ""          ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,"1"         ,"N"      })

   //Dados Complemetares do Exportador
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EYI"        ,"01"       ,"EYI_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"        ,""         , cFilUsado  ,""           ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYI"        ,"02"       ,"EYI_COD"    ,"C"       ,6            ,0            ,"Cod. Export." ,"Cod. Export." ,"Cod. Export." ,"Codigo do Exportador"     ,"Codigo do Exportador"     ,"Codigo do Exportador"     , "@!"        ,""         , cNotUsado  ,""           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYI"        ,"03"       ,"EYI_LOJA"   ,"C"       ,2            ,0            ,"Loja Export." ,"Loja Export." ,"Loja Export." ,"Loja do Exportador"       ,"Loja do Exportador"       ,"Loja do Exportador"       , "@!"        ,""         , cNotUsado  ,""           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYI"        ,"04"       ,"EYI_CODIN"  ,"C"       ,35           ,0            ,"Cod. Inttra." ,"Cod. Inttra." ,"Cod. Inttra." ,"Cod. de Cadastro Inttra"  ,"Cod. de Cadastro Inttra"  ,"Cod. de Cadastro Inttra"  , "@!"        ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYI"        ,"05"       ,"EYI_NOMEIN" ,"C"       ,35           ,0            ,"Nome Inttra." ,"Nome Inttra." ,"Nome Inttra." ,"Nome de Cadastro Inttra"  ,"Nome de Cadastro Inttra"  ,"Nome de Cadastro Inttra"  , ""          ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,"1"         ,"N"      })

   //Contatos
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID"                           ,"X3_USADO"  ,"X3_RELACAO"              ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"     ,"X3_CBOXSPA"  ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EE3"        ,"12"       ,"EE3_INTTRA" ,"C"       ,1            ,0            ,"Cont.Inttra?" ,"Cont.Inttra?" ,"Cont.Inttra?" ,"Contato Inttra?"          ,"Contato Inttra?"          ,"Contato Inttra?"          , "@!"        ,"Pertence("+CHR(34)+"12"+CHR(34)+")" , cUsado     ,""+CHR(34)+"2"+CHR(34)+"" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,""           ,""        ,""          ,""          ,""          ,"N"      })

   //Agentes de um Pedido
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EEB"        ,"16"       ,"EEB_CONTR"  ,"C"       ,35           ,0            ,"Nro.Contrato" ,"Nro.Contrato" ,"Nro.Contrato" ,"Numero do Contrato"       ,"Numero do Contrato"       ,"Numero do Contrato"       , "@!"        ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })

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

   //Complemento de Embarque
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EYJ"        ,"01"       ,"EYJ_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                    ,"Filial"                    ,"Filial"                    , "@!"        ,""                                                 , cFilUsado  ,""                           ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"02"       ,"EYJ_COD"    ,"C"       ,15           ,0            ,"Cod. Produto" ,"Cod. Produto" ,"Cod. Produto" ,"Codigo do Produto"         ,"Codigo do Produto"         ,"Codigo do Produto"         , "@!"        ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"03"       ,"EYJ_CCOMPE" ,"C"       ,6            ,0            ,"Cod.Com.Per." ,"Cod.Com.Per." ,"Cod.Com.Per." ,"Cod.Memo Coment. Perigo"   ,"Cod.Memo Coment. Perigo"   ,"Cod.Memo Coment. Perigo"   , ""          ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"04"       ,"EYJ_COMPER" ,"M"       ,60           ,0            ,"Com. Perigo"  ,"Com. Perigo"  ,"Com. Perigo"  ,"Coment. Merc. Perigosas"   ,"Coment. Merc. Perigosas"   ,"Coment. Merc. Perigosas"   , ""          ,""                                                 , cUsado     ,"E_MSMM(EYJ->EYJ_CCOMPE,60)" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"05"       ,"EYJ_NOMPER" ,"C"       ,60           ,0            ,"Prod. Perigo" ,"Prod. Perigo" ,"Prod. Perigo" ,"Nome Mercadoria Perigosa"  ,"Nome Mercadoria Perigosa"  ,"Nome Mercadoria Perigosa"  , ""          ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"06"       ,"EYJ_GRAVID" ,"C"       ,1            ,0            ,"Gravidade"    ,"Gravidade"    ,"Gravidade"    ,"Grau de Gravidade"         ,"Grau de Gravidade"         ,"Grau de Gravidade"         , "@!"        ,"Vazio() .or. Pertence("+CHR(34)+"123"+CHR(34)+")" , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Pequeno; 2=Medio; 3=Grande" ,"1=Pequeno; 2=Medio; 3=Grande" ,"1=Pequeno; 2=Medio; 3=Grande" ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"07"       ,"EYJ_IMO"    ,"C"       ,7            ,0            ,"Classe IMO"   ,"Classe IMO"   ,"Classe IMO"   ,"Classe IMO"                ,"Classe IMO"                ,"Classe IMO"                , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"08"       ,"EYJ_IMDG"   ,"C"       ,7            ,0            ,"Pag. IMDG"    ,"Pag. IMDG"    ,"Pag. IMDG"    ,"Página IMDG"               ,"Página IMDG"               ,"Página IMDG"               , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"09"       ,"EYJ_UNDG"   ,"C"       ,4            ,0            ,"Num. UNDG"    ,"Num. UNDG"    ,"Num. UNDG"    ,"Número UNDG"               ,"Número UNDG"               ,"Número UNDG"               , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"10"       ,"EYJ_TEMRIS" ,"N"       ,4            ,1            ,"Temp. Risco"  ,"Temp. Risco"  ,"Temp. Risco"  ,"Temp. de Risco em ºC"      ,"Temp. de Risco em ºC"      ,"Temp. de Risco em ºC"      , "@E 99.9"   ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"11"       ,"EYJ_EMS"    ,"C"       ,6            ,0            ,"Num. EMS"     ,"Num. EMS"     ,"Num. EMS"     ,"Número EMS"                ,"Número EMS"                ,"Número EMS"                , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"12"       ,"EYJ_CTNAME" ,"C"       ,35           ,0            ,"Nome Contato" ,"Nome Contato" ,"Nome Contato" ,"Nome Contato Emergencia"   ,"Nome Contato Emergencia"   ,"Nome Contato Emergencia"   , ""          ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EYJ"        ,"13"       ,"EYJ_CTTEL"  ,"C"       ,35           ,0            ,"Tel. Contato" ,"Tel. Contato" ,"Tel. Contato" ,"Tel. Contato Emergencia"   ,"Tel. Contato Emergencia"   ,"Tel. Contato Emergencia"   , ""          ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,"1"         ,"N"      })

   //Manutenção de Containeres
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EX9"        ,"11"       ,"EX9_CCOTEM" ,"C"       ,6            ,0            ,"Cod.Com.Temp" ,"Cod.Com.Temp" ,"Cod.Com.Temp" ,"Cod.Memo Coment. Temp."    ,"Cod.Memo Coment. Temp."    ,"Cod.Memo Coment. Temp."    , ""          ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"12"       ,"EX9_ENVTMP" ,"C"       ,1            ,0            ,"Env. Temp?"   ,"Env. Temp?"   ,"Env. Temp?"   ,"Envia informações de Temp.","Envia informações de Temp.","Envia informações de Temp.", "@!"        ,"Vazio() .or. Pertence("+CHR(34)+"12"+CHR(34)+")"  , cUsado     ,"'2'"                        ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                 ,"1=Sim; 2=Não"                 ,"1=Sim; 2=Não"                 ,""           ,""        ,""          ,""          ,"1"         ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"13"       ,"EX9_COMTEM" ,"M"       ,60           ,0            ,"Coment.Temp." ,"Coment.Temp." ,"Coment.Temp." ,"Coment. de Temperatura"    ,"Coment. de Temperatura"    ,"Coment. de Temperatura"    , ""          ,""                                                 , cUsado     ,"E_MSMM(EX9->EX9_CCOTEM,60)" ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,"V"         ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"14"       ,"EX9_TEMP"   ,"N"       ,4            ,1            ,"Temperatura"  ,"Temperatura"  ,"Temperatura"  ,"Temperatura em ºC"         ,"Temperatura em ºC"         ,"Temperatura em ºC"         , "@E 99.9"   ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"15"       ,"EX9_VENT"   ,"N"       ,6            ,3            ,"Ventilação"   ,"Ventilação"   ,"Ventilação"   ,"Ventilação em M3/H"        ,"Ventilação em M3/H"        ,"Ventilação em M3/H"        , "@E 99.999" ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"16"       ,"EX9_FORCTR" ,"C"       ,1            ,0            ,"Forn. Contr." ,"Forn. Contr." ,"Forn. Contr." ,"Fornecedor do Container"   ,"Fornecedor do Container"   ,"Fornecedor do Container"   , ""          ,"Vazio() .or. Pertence("+CHR(34)+"AE"+CHR(34)+")"  , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"A=Armador; E=Exportador"      ,"A=Armador; E=Exportador"      ,"A=Armador; E=Exportador"      ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"17"       ,"EX9_FORLCR" ,"C"       ,1            ,0            ,"Forn. Lacre"  ,"Forn. Lacre"  ,"Forn. Lacre"  ,"Fornecedor do Lacre"       ,"Fornecedor do Lacre"       ,"Fornecedor do Lacre"       , ""          ,"Vazio() .or. Pertence("+CHR(34)+"AE"+CHR(34)+")"  , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"A=Armador; E=Exportador"      ,"A=Armador; E=Exportador"      ,"A=Armador; E=Exportador"      ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"18"       ,"EX9_ID"     ,"C"       ,6            ,0            ,"Id. Estuf."   ,"Id. Estuf."   ,"Id. Estuf."   ,"Identificação na Estuf."   ,"Identificação na Estuf."   ,"Identificação na Estuf."   , ""          ,""                                                 , cNotUsado  ,""                           ,""      ,1          , cNotReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EX9"        ,"19"       ,"EX9_TIPO"   ,"C"       ,4            ,0            ,"Tipo"         ,"Tipo"         ,"Tipo"         ,"Tipo do container"         ,"Tipo do container"         ,"Tipo do container"         , ""          ,""                                                 , cUsado     ,""                           ,"EYG"   ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })

   //Cadastro de Empresas
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                                      ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN"                                        ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "SY5"        ,"37"       ,"Y5_SCAC"    ,"C"       ,4            ,0            ,"Cod. SCAC"    ,"Cod. SCAC"    ,"Cod. SCAC"    ,"Cod. SCAC do Armador"      ,"Cod. SCAC do Armador"      ,"Cod. SCAC do Armador"      , "@!"        ,"Vazio() .or. ExistCpo("+CHR(34)+"EYK"+CHR(34)+",M->Y5_SCAC,1)" , cUsado     ,""                           ,"SCAC"  ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,"Left(M->Y5_TIPOAGE,1)=="+CHR(34)+"4"+CHR(34)+"" ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "SY5"        ,"38"       ,"Y5_CODIN"   ,"C"       ,35           ,0            ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Cod. Cadastro Inttra"      ,"Cod. Cadastro Inttra"      ,"Cod. Cadastro Inttra"      , "@!"        ,""                                                              , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""                                               ,""          ,""          ,""          ,"N"      })

   //Códigos SCAC de Armadores
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "EYK"        ,"01"       ,"EYK_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                    ,"Filial"                    ,"Filial"                    , "@!"        ,""         , cFilUsado  ,""           ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYK"        ,"02"       ,"EYK_SCAC"   ,"C"       ,4            ,0            ,"Cod. SCAC"    ,"Cod. SCAC"    ,"Cod. SCAC"    ,"Cod. SCAC do Armador"      ,"Cod. SCAC do Armador"      ,"Cod. SCAC do Armador"      , "@!"        ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYK"        ,"03"       ,"EYK_DESC"   ,"C"       ,30           ,0            ,"Descrição"    ,"Descrição"    ,"Descrição"    ,"Descrição"                 ,"Descrição"                 ,"Descrição"                 , ""          ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })
   
   //Cadastro de Portos/Aeroportos
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"  ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   Aadd(aSX3,{ "SY9"        ,"18"       ,"Y9_UNCODE"  ,"C"       ,5            ,0            ,"UNLOCOD"      ,"UNLOCOD"      ,"UNLOCOD"      ,"Codigo UNLOCOD"            ,"Codigo UNLOCOD"            ,"Codigo UNLOCOD"            , "@!"        ,""         , cUsado     ,""           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"N"      })

   //Dados Complementares de Clientes
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"   
   Aadd(aSX3,{ "EXJ"        ,"05"       ,"EXJ_INTTRA" ,"C"       ,35           ,0            ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Cod. Cadastro Inttra"      ,"Cod. Cadastro Inttra"      ,"Cod. Cadastro Inttra"      , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })      

   //Cadastro de Moedas
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"   
   Aadd(aSX3,{ "SYF"        ,"07"       ,"YF_ISO"     ,"C"       ,3            ,0            ,"Cod. ISO"     ,"Cod. ISO"     ,"Cod. ISO"     ,"Codigo ISO de Moedas"      ,"Codigo ISO de Moedas"      ,"Codigo ISO de Moedas"      , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })      
   
   //Embalagens Inttra
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   /*
   Aadd(aSX3,{ "EYL"        ,"01"       ,"EYL_FILIAL" ,"C"       ,2            ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                    ,"Filial"                    ,"Filial"                    , "@!"        ,""                                                 , cFilUsado  ,""                           ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYL"        ,"02"       ,"EYL_COD"    ,"C"       ,2            ,0            ,"Codigo"       ,"Codigo"       ,"Codigo"       ,"Codigo Embalagem Inttra"   ,"Codigo Embalagem Inttra"   ,"Codigo Embalagem Inttra"   , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   Aadd(aSX3,{ "EYL"        ,"03"       ,"EYL_DESC"   ,"C"       ,60           ,0            ,"Descrição"    ,"Descrição"    ,"Descrição"    ,"Descrição"                 ,"Descrição"                 ,"Descrição"                 , "@!"        ,""                                                 , cUsado     ,""                           ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
   */

   //Cadastro de Embalagens
   //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                                         ,"X3_USADO"  ,"X3_RELACAO"                 ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                      ,"X3_CBOXSPA"                   ,"X3_CBOXENG"                   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
   //Aadd(aSX3,{ "EE5"        ,"10"       ,"EE5_CODINT" ,"C"       ,2            ,0            ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Cod. Inttra"  ,"Codigo Embalagem Inttra"   ,"Codigo Embalagem Inttra"   ,"Codigo Embalagem Inttra"   , "@!"        ,"Vazio() .or. ExistCpo("+CHR(34)+"EYL"+CHR(34)+",M->EE5_CODINT,1)" , cUsado     ,""                           ,"EYL"   ,1          , cReserv    ,""         ,"S"          ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                             ,""                             ,""                             ,""           ,""        ,""          ,""          ,""          ,"N"      })
  
   ///////////////////////
   //Criação dos Folders//
   ///////////////////////
   
   //Dados Complemetares do Exportador   
   //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
   Aadd(aSXA,{ "EYI"      ,"1"        ,"Inttra"     ,"Inttra"     ,"Inttra"     ,"S"        })   
   
   //Dados Complemetares de Embarque
   //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
   Aadd(aSXA,{ "EXL"      ,"5"        ,"Inttra"     ,"Inttra"     ,"Inttra"     ,"S"        })   

   //Dados Complemetares do Exportador   
   //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
   Aadd(aSXA,{ "EYJ"      ,"1"        ,"Inttra"     ,"Inttra"     ,"Inttra"     ,"S"        })   

   ////////////////////////////////
   //Criação de Tabelas Genéricas//
   ////////////////////////////////

   //Status de Track&Trace
   //          "X5_FILIAL" ,"X5_TABELA" ,"X5_CHAVE" ,"X5_DESCRI"                                                 ,"X5_DESCSPA"                                                ,"X5_DESCENG"
   aAdd(aSX5,{ xFilial()   ,"00"        ,"YQ"       ,"Status de Track&Trace                                    " ,"Status de Track&Trace                                    " ,"Status de Track&Trace                                    "  })
   aAdd(aSX5,{xFilial(), "YQ", "  3", "RETURNED TO SHIPPER","RETURNED TO SHIPPER","RETURNED TO SHIPPER"})
   aAdd(aSX5,{xFilial(), "YQ", "  2", "RETURNED TO CARRIER'S TERMINAL", "RETURNED TO CARRIER'S TERMINAL", "RETURNED TO CARRIER'S TERMINAL"})
   aAdd(aSX5,{xFilial(), "YQ", "  A", "ARRIVED", "ARRIVED", "ARRIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " A1", "AGRICULTURE CANADA HOLD", "AGRICULTURE CANADA HOLD", "AGRICULTURE CANADA HOLD"})
   aAdd(aSX5,{xFilial(), "YQ", " A2", "AGRICULTURE CANADA RELEASED", "AGRICULTURE CANADA RELEASED", "AGRICULTURE CANADA RELEASED"})
   aAdd(aSX5,{xFilial(), "YQ", " A3", "AGRICULTURE CANADA REFUSED ENTRY", "AGRICULTURE CANADA REFUSED ENTRY", "AGRICULTURE CANADA REFUSED ENTRY"})
   aAdd(aSX5,{xFilial(), "YQ", " A4", "AGRICULTURE CANADA CONDITIONAL RELEASE", "AGRICULTURE CANADA CONDITIONAL RELEASE", "AGRICULTURE CANADA CONDITIONAL RELEASE"})
   aAdd(aSX5,{xFilial(), "YQ", " AA", "PICK-UP APPOINTMENT DATE AND TIME", "PICK-UP APPOINTMENT DATE AND TIME", "PICK-UP APPOINTMENT DATE AND TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " AC", "AWAITING CLEARANCE", "AWAITING CLEARANCE", "AWAITING CLEARANCE"})
   aAdd(aSX5,{xFilial(), "YQ", " AD", "DELIVERY APPOINTMENT DATE AND TIME", "DELIVERY APPOINTMENT DATE AND TIME", "DELIVERY APPOINTMENT DATE AND TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " AE", "LOADED ON VESSEL", "LOADED ON VESSEL", "LOADED ON VESSEL"})
   aAdd(aSX5,{xFilial(), "YQ", " AF", "DEPARTED PICKUP LOCATION", "DEPARTED PICKUP LOCATION", "DEPARTED PICKUP LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " AG", "ESTIMATED DELIVERY", "ESTIMATED DELIVERY", "ESTIMATED DELIVERY"})
   aAdd(aSX5,{xFilial(), "YQ", " AH", "ATTEMPTED DELIVERY", "ATTEMPTED DELIVERY", "ATTEMPTED DELIVERY"})
   aAdd(aSX5,{xFilial(), "YQ", " AI", "SHIPMENT HAS BEEN RECONSIGNED", "SHIPMENT HAS BEEN RECONSIGNED", "SHIPMENT HAS BEEN RECONSIGNED"})
   aAdd(aSX5,{xFilial(), "YQ", " AJ", "TENDERED FOR DELIVERY", "TENDERED FOR DELIVERY", "TENDERED FOR DELIVERY"})
   aAdd(aSX5,{xFilial(), "YQ", " AL", "LOADED ON RAIL", "LOADED ON RAIL", "LOADED ON RAIL"})
   aAdd(aSX5,{xFilial(), "YQ", " AM", "LOADED ON TRUCK", "LOADED ON TRUCK", "LOADED ON TRUCK"})
   aAdd(aSX5,{xFilial(), "YQ", " AN", "DELIVERED TO AIR CARRIER", "DELIVERED TO AIR CARRIER", "DELIVERED TO AIR CARRIER"})
   aAdd(aSX5,{xFilial(), "YQ", " AO", "LOADED ON BARGE", "LOADED ON BARGE", "LOADED ON BARGE"})
   aAdd(aSX5,{xFilial(), "YQ", " AP", "LOADED ON FEEDER VESSEL", "LOADED ON FEEDER VESSEL", "LOADED ON FEEDER VESSEL"})
   aAdd(aSX5,{xFilial(), "YQ", " AR", "RAIL ARRIVAL AT DESTINATION INTERMODAL RAMP", "RAIL ARRIVAL AT DESTINATION INTERMODAL RAMP", "RAIL ARRIVAL AT DESTINATION INTERMODAL RAMP"})
   aAdd(aSX5,{xFilial(), "YQ", " AV", "AVAILABLE FOR DELIVERY", "AVAILABLE FOR DELIVERY", "AVAILABLE FOR DELIVERY"})
   aAdd(aSX5,{xFilial(), "YQ", " AW", "AWAITING EXPORT", "AWAITING EXPORT", "AWAITING EXPORT"})
   aAdd(aSX5,{xFilial(), "YQ", "  B", "BAD ORDER (INOPERATIVE OR DAMAGED)", "BAD ORDER (INOPERATIVE OR DAMAGED)", "BAD ORDER (INOPERATIVE OR DAMAGED)"})
   aAdd(aSX5,{xFilial(), "YQ", " BA", "SET OFF AT AGENT", "SET OFF AT AGENT", "SET OFF AT AGENT"})
   aAdd(aSX5,{xFilial(), "YQ", " BC", "STORAGE - IN - TRANSIT", "STORAGE - IN - TRANSIT", "STORAGE - IN - TRANSIT"})
   aAdd(aSX5,{xFilial(), "YQ", " BD", "RECOMMITTED DELIVERY DATE", "RECOMMITTED DELIVERY DATE", "RECOMMITTED DELIVERY DATE"})
   aAdd(aSX5,{xFilial(), "YQ", " BE", "EST. TIME OF ARRIVAL AT SCHEDULED PICK-UP LOCATION", "EST. TIME OF ARRIVAL AT SCHEDULED PICK-UP LOCATION", "EST. TIME OF ARRIVAL AT SCHEDULED PICK-UP LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " BF", "BOOKING CONFIRMED", "BOOKING CONFIRMED", "BOOKING CONFIRMED"})
   aAdd(aSX5,{xFilial(), "YQ", " BR", "BILL OF LADING RELEASED", "BILL OF LADING RELEASED", "BILL OF LADING RELEASED"})
   aAdd(aSX5,{xFilial(), "YQ", "  C", "ESTIMATED TO DEPART TERMINAL LOCATION", "ESTIMATED TO DEPART TERMINAL LOCATION", "ESTIMATED TO DEPART TERMINAL LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " C1", "CANADA CUSTOMS HOLD", "CANADA CUSTOMS HOLD", "CANADA CUSTOMS HOLD"})
   aAdd(aSX5,{xFilial(), "YQ", " C2", "CANADA CUSTOMS INSPECTION SCHEDULED", "CANADA CUSTOMS INSPECTION SCHEDULED", "CANADA CUSTOMS INSPECTION SCHEDULED"})
   aAdd(aSX5,{xFilial(), "YQ", " CA", "SHIPMENT CANCELLED", "SHIPMENT CANCELLED", "SHIPMENT CANCELLED"})
   aAdd(aSX5,{xFilial(), "YQ", " CB", "CHASSIS TIE", "CHASSIS TIE", "CHASSIS TIE"})
   aAdd(aSX5,{xFilial(), "YQ", " CC", "CHASSIS UN-TIE", "CHASSIS UN-TIE", "CHASSIS UN-TIE"})
   aAdd(aSX5,{xFilial(), "YQ", " CD", "RECEIVED AT ORIGIN", "RECEIVED AT ORIGIN", "RECEIVED AT ORIGIN"})
   aAdd(aSX5,{xFilial(), "YQ", " CI", "PASSING", "PASSING", "PASSING"})
   aAdd(aSX5,{xFilial(), "YQ", " CO", "CARGO RECEIVED AT CONTRACTUAL PLACE OF RECEIPT", "CARGO RECEIVED AT CONTRACTUAL PLACE OF RECEIPT", "CARGO RECEIVED AT CONTRACTUAL PLACE OF RECEIPT"})
   aAdd(aSX5,{xFilial(), "YQ", " CR", "CARRIER RELEASE", "CARRIER RELEASE", "CARRIER RELEASE"})
   aAdd(aSX5,{xFilial(), "YQ", " CS", "CONTAINER SEALED", "CONTAINER SEALED", "CONTAINER SEALED"})
   aAdd(aSX5,{xFilial(), "YQ", " CT", "CUSTOMS RELEASED", "CUSTOMS RELEASED", "CUSTOMS RELEASED"})
   aAdd(aSX5,{xFilial(), "YQ", " CU", "CARRIER AND CUSTOMS RELEASE", "CARRIER AND CUSTOMS RELEASE", "CARRIER AND CUSTOMS RELEASE"})
   aAdd(aSX5,{xFilial(), "YQ", " CV", "CONTAINER REHANDLED", "CONTAINER REHANDLED", "CONTAINER REHANDLED"})
   aAdd(aSX5,{xFilial(), "YQ", "  D", "COMPLETED UNLOADING AT DELIVERY LOCATION", "COMPLETED UNLOADING AT DELIVERY LOCATION", "COMPLETED UNLOADING AT DELIVERY LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " DA", "REPAIR AUTHORIZATION REQUESTED", "REPAIR AUTHORIZATION REQUESTED", "REPAIR AUTHORIZATION REQUESTED"})
   aAdd(aSX5,{xFilial(), "YQ", " DC", "UNIT CLEANED", "UNIT CLEANED", "UNIT CLEANED"})
   aAdd(aSX5,{xFilial(), "YQ", " DN", "DELIVERY NOT CONFIRMED", "DELIVERY NOT CONFIRMED", "DELIVERY NOT CONFIRMED"})
   aAdd(aSX5,{xFilial(), "YQ", " DP", "UNIT PRE-TRIPPED", "UNIT PRE-TRIPPED", "UNIT PRE-TRIPPED"})
   aAdd(aSX5,{xFilial(), "YQ", " DR", "REPAIR AUTHORIZATION RECEIVED", "REPAIR AUTHORIZATION RECEIVED", "REPAIR AUTHORIZATION RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " DS", "DAMAGE SURVEY REQUESTED", "DAMAGE SURVEY REQUESTED", "DAMAGE SURVEY REQUESTED"})
   aAdd(aSX5,{xFilial(), "YQ", " DT", "DAMAGE SURVEY COMPLETED", "DAMAGE SURVEY COMPLETED", "DAMAGE SURVEY COMPLETED"})
   aAdd(aSX5,{xFilial(), "YQ", "  E", "ESTIMATED TO ARRIVE (EN ROUTE)", "ESTIMATED TO ARRIVE (EN ROUTE)", "ESTIMATED TO ARRIVE (EN ROUTE)"})
   aAdd(aSX5,{xFilial(), "YQ", " EA", "ESTIMATE APPROVED", "ESTIMATE APPROVED", "ESTIMATE APPROVED"})
   aAdd(aSX5,{xFilial(), "YQ", " ED", "EARLY DELIVERY APPOINTMENT DATE AND/OR TIME", "EARLY DELIVERY APPOINTMENT DATE AND/OR TIME", "EARLY DELIVERY APPOINTMENT DATE AND/OR TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " EE", "EMPTY EQUIPMENT DISPATCHED", "EMPTY EQUIPMENT DISPATCHED", "EMPTY EQUIPMENT DISPATCHED"})
   aAdd(aSX5,{xFilial(), "YQ", " EI", "INTERCHANGE INFORMATION RECEIVED", "INTERCHANGE INFORMATION RECEIVED", "INTERCHANGE INFORMATION RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " EP", "EARLY PICKUP APPOINTMENT DATE AND/OR TIME", "EARLY PICKUP APPOINTMENT DATE AND/OR TIME", "EARLY PICKUP APPOINTMENT DATE AND/OR TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " ER", "ESTIMATE RECEIVED", "ESTIMATE RECEIVED", "ESTIMATE RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", "  F", "IN FLIGHT", "IN FLIGHT", "IN FLIGHT"})
   aAdd(aSX5,{xFilial(), "YQ", " FP", "FREIGHT PAID", "FREIGHT PAID", "FREIGHT PAID"})
   aAdd(aSX5,{xFilial(), "YQ", " FT", "FREE TIME EXPIRED", "FREE TIME EXPIRED", "FREE TIME EXPIRED"})
   aAdd(aSX5,{xFilial(), "YQ", "  G", "REPAIRED AND/OR RELEASED FROM BAD ORDER", "REPAIRED AND/OR RELEASED FROM BAD ORDER", "REPAIRED AND/OR RELEASED FROM BAD ORDER"})
   aAdd(aSX5,{xFilial(), "YQ", " GI", "TERMINAL GATE INSPECTION", "TERMINAL GATE INSPECTION", "TERMINAL GATE INSPECTION"})
   aAdd(aSX5,{xFilial(), "YQ", " GO", "GENERAL ORDER", "GENERAL ORDER", "GENERAL ORDER"})
   aAdd(aSX5,{xFilial(), "YQ", "  H", "EQUIPMENT SHOPPED FOR HEAVY REPAIR", "EQUIPMENT SHOPPED FOR HEAVY REPAIR", "EQUIPMENT SHOPPED FOR HEAVY REPAIR"})
   aAdd(aSX5,{xFilial(), "YQ", " HA", "HELD - PROTECTIVE SERVICE", "HELD - PROTECTIVE SERVICE", "HELD - PROTECTIVE SERVICE"})
   aAdd(aSX5,{xFilial(), "YQ", " HE", "HELD-AWAITING SHIPPER'S EXPORT DOCUMENT", "HELD-AWAITING SHIPPER'S EXPORT DOCUMENT", "HELD-AWAITING SHIPPER'S EXPORT DOCUMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " HF", "HELD-AWAITING RECOUNT/WEIGHT/DESCRIPTION", "HELD-AWAITING RECOUNT/WEIGHT/DESCRIPTION", "HELD-AWAITING RECOUNT/WEIGHT/DESCRIPTION"})
   aAdd(aSX5,{xFilial(), "YQ", " HG", "HELD ON GROUND", "HELD ON GROUND", "HELD ON GROUND"})
   aAdd(aSX5,{xFilial(), "YQ", " HH", "HELD-NO BOOKING NUMBER", "HELD-NO BOOKING NUMBER", "HELD-NO BOOKING NUMBER"})
   aAdd(aSX5,{xFilial(), "YQ", " HI", "HELD-TITLE CLEARANCE", "HELD-TITLE CLEARANCE", "HELD-TITLE CLEARANCE"})
   aAdd(aSX5,{xFilial(), "YQ", " HR", "HOLD RELEASED", "HOLD RELEASED", "HOLD RELEASED"})
   aAdd(aSX5,{xFilial(), "YQ", "  I", "IN-GATE", "IN-GATE", "IN-GATE"})
   aAdd(aSX5,{xFilial(), "YQ", " IB", "U.S. CUSTOMS IN-BOND MOVEMENT AUTHORIZED", "U.S. CUSTOMS IN-BOND MOVEMENT AUTHORIZED", "U.S. CUSTOMS IN-BOND MOVEMENT AUTHORIZED"})
   aAdd(aSX5,{xFilial(), "YQ", " IR", "MOVEMENT TYPE CHANGED FROM IN-BOND TO NOT IN-BOND", "MOVEMENT TYPE CHANGED FROM IN-BOND TO NOT IN-BOND", "MOVEMENT TYPE CHANGED FROM IN-BOND TO NOT IN-BOND"})
   aAdd(aSX5,{xFilial(), "YQ", "  J", "DELIVERED TO CONNECTING LINE", "DELIVERED TO CONNECTING LINE", "DELIVERED TO CONNECTING LINE"})
   aAdd(aSX5,{xFilial(), "YQ", "  K", "ARRIVED AT CUSTOMS", "ARRIVED AT CUSTOMS", "ARRIVED AT CUSTOMS"})
   aAdd(aSX5,{xFilial(), "YQ", "  L", "LOADING", "LOADING", "LOADING"})
   aAdd(aSX5,{xFilial(), "YQ", " LD", "LATE DELIVERY APPOINTMENT DATE AND/OR TIME", "LATE DELIVERY APPOINTMENT DATE AND/OR TIME", "LATE DELIVERY APPOINTMENT DATE AND/OR TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " LP", "LATE PICKUP APPOINTMENT DATE AND/OR TIME", "LATE PICKUP APPOINTMENT DATE AND/OR TIME", "LATE PICKUP APPOINTMENT DATE AND/OR TIME"})
   aAdd(aSX5,{xFilial(), "YQ", " MT", "EMPTY COMMITTED", "EMPTY COMMITTED", "EMPTY COMMITTED"})
   aAdd(aSX5,{xFilial(), "YQ", "  N", "NO PAPERWORK RECEIVED WITH SHIPMENT OR EQUIPMENT", "NO PAPERWORK RECEIVED WITH SHIPMENT OR EQUIPMENT", "NO PAPERWORK RECEIVED WITH SHIPMENT OR EQUIPMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " NC", "CONFIRMATION OF NOTIFICATION", "CONFIRMATION OF NOTIFICATION", "CONFIRMATION OF NOTIFICATION"})
   aAdd(aSX5,{xFilial(), "YQ", " ND", "TECHNICAL CHARGES DUE", "TECHNICAL CHARGES DUE", "TECHNICAL CHARGES DUE"})
   aAdd(aSX5,{xFilial(), "YQ", " NF", "FREE TIME TO EXPIRE", "FREE TIME TO EXPIRE", "FREE TIME TO EXPIRE"})
   aAdd(aSX5,{xFilial(), "YQ", " NH", "NO HAZARDOUS MATERIAL DOCUMENT RECEIVED", "NO HAZARDOUS MATERIAL DOCUMENT RECEIVED", "NO HAZARDOUS MATERIAL DOCUMENT RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " NO", "OCEAN CHARGES PAID", "OCEAN CHARGES PAID", "OCEAN CHARGES PAID"})
   aAdd(aSX5,{xFilial(), "YQ", " NP", "TERMINAL CHARGES PAID", "TERMINAL CHARGES PAID", "TERMINAL CHARGES PAID"})
   aAdd(aSX5,{xFilial(), "YQ", " NR", "SHIPMENT INFORMATION NOT RECEIVED", "SHIPMENT INFORMATION NOT RECEIVED", "SHIPMENT INFORMATION NOT RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " NS", "NO SEAL ON LOAD", "NO SEAL ON LOAD", "NO SEAL ON LOAD"})
   aAdd(aSX5,{xFilial(), "YQ", " NT", "NOTIFICATION", "NOTIFICATION", "NOTIFICATION"})
   aAdd(aSX5,{xFilial(), "YQ", " NU", "NOTIFICATION REFUSED", "NOTIFICATION REFUSED", "NOTIFICATION REFUSED"})
   aAdd(aSX5,{xFilial(), "YQ", "  O", "PAPERWORK REC'D-DID NOT RECEIVE SHIPMENT OR EQUIPMENT", "PAPERWORK REC'D-DID NOT RECEIVE SHIPMENT OR EQUIPMENT", "PAPERWORK REC'D-DID NOT RECEIVE SHIPMENT OR EQUIPMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " OA", "OUT-GATE", "OUT-GATE", "OUT-GATE"})
   aAdd(aSX5,{xFilial(), "YQ", " OB", "ORIGINAL BILL OF LADING RECEIVED", "ORIGINAL BILL OF LADING RECEIVED", "ORIGINAL BILL OF LADING RECEIVED"})
   aAdd(aSX5,{xFilial(), "YQ", " OF", "OFF-HIRE CONTAINER", "OFF-HIRE CONTAINER", "OFF-HIRE CONTAINER"})
   aAdd(aSX5,{xFilial(), "YQ", " OH", "ON HAND", "ON HAND", "ON HAND"})
   aAdd(aSX5,{xFilial(), "YQ", " ON", "ON-HIRE CONTAINER", "ON-HIRE CONTAINER", "ON-HIRE CONTAINER"})
   aAdd(aSX5,{xFilial(), "YQ", "  P", "DEPARTED TERMINAL LOCATION", "DEPARTED TERMINAL LOCATION", "DEPARTED TERMINAL LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PA", "US CUSTOM HOLD    INTENSIVE EXAMINATION", "US CUSTOM HOLD    INTENSIVE EXAMINATION", "US CUSTOM HOLD    INTENSIVE EXAMINATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PB", "US CUSTOM HOLD    INSUFFICIENT PAPERWORK", "US CUSTOM HOLD    INSUFFICIENT PAPERWORK", "US CUSTOM HOLD    INSUFFICIENT PAPERWORK"})
   aAdd(aSX5,{xFilial(), "YQ", " PC", "US CUSTOM HOLD    DISCREPANCY IN PAPERWORK", "US CUSTOM HOLD    DISCREPANCY IN PAPERWORK", "US CUSTOM HOLD    DISCREPANCY IN PAPERWORK"})
   aAdd(aSX5,{xFilial(), "YQ", " PD", "US CUSTOM HOLD    DISCREPANCY IN PIECE COUNT", "US CUSTOM HOLD    DISCREPANCY IN PIECE COUNT", "US CUSTOM HOLD    DISCREPANCY IN PIECE COUNT"})
   aAdd(aSX5,{xFilial(), "YQ", " PE", "US CUSTOM HOLD    HOLD BY COAST GUARD", "US CUSTOM HOLD    HOLD BY COAST GUARD", "US CUSTOM HOLD    HOLD BY COAST GUARD"})
   aAdd(aSX5,{xFilial(), "YQ", " PF", "US CUSTOM HOLD    HOLD BY F.B.I.", "US CUSTOM HOLD    HOLD BY F.B.I.", "US CUSTOM HOLD    HOLD BY F.B.I."})
   aAdd(aSX5,{xFilial(), "YQ", " PG", "US CUSTOM HOLD    HOLD BY LOCAL LAW ENFORCEMENT", "US CUSTOM HOLD    HOLD BY LOCAL LAW ENFORCEMENT", "US CUSTOM HOLD    HOLD BY LOCAL LAW ENFORCEMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " PH", "US CUSTOM HOLD    HOLD BY COURT IMPOSED LIEN", "US CUSTOM HOLD    HOLD BY COURT IMPOSED LIEN", "US CUSTOM HOLD    HOLD BY COURT IMPOSED LIEN"})
   aAdd(aSX5,{xFilial(), "YQ", " PI", "US CUSTOM HOLD    HOLD BY FOOD AND DRUG", "US CUSTOM HOLD    HOLD BY FOOD AND DRUG", "US CUSTOM HOLD    HOLD BY FOOD AND DRUG"})
   aAdd(aSX5,{xFilial(), "YQ", " PJ", "US CUSTOM HOLD    HOLD BY FISH AND WILDLIFE", "US CUSTOM HOLD    HOLD BY FISH AND WILDLIFE", "US CUSTOM HOLD    HOLD BY FISH AND WILDLIFE"})
   aAdd(aSX5,{xFilial(), "YQ", " PK", "US CUSTOM HOLD    HOLD BY DRUG ENFORCEMENT", "US CUSTOM HOLD    HOLD BY DRUG ENFORCEMENT", "US CUSTOM HOLD    HOLD BY DRUG ENFORCEMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " PL", "US DEPT. AGR. HOLD FOR INTENSIVE INVESTIGATION", "US DEPT. AGR. HOLD FOR INTENSIVE INVESTIGATION", "US DEPT. AGR. HOLD FOR INTENSIVE INVESTIGATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PM", "US DEPT. AGR. HOLD FOR UNREGISTERED PRODUCER", "US DEPT. AGR. HOLD FOR UNREGISTERED PRODUCER", "US DEPT. AGR. HOLD FOR UNREGISTERED PRODUCER"})
   aAdd(aSX5,{xFilial(), "YQ", " PN", "US DEPT. AGR. HOLD FOR RESTRICTED COMMODITY", "US DEPT. AGR. HOLD FOR RESTRICTED COMMODITY", "US DEPT. AGR. HOLD FOR RESTRICTED COMMODITY"})
   aAdd(aSX5,{xFilial(), "YQ", " PO", "US DEPT. AGR. HOLD FOR INSECT INFESTATION", "US DEPT. AGR. HOLD FOR INSECT INFESTATION", "US DEPT. AGR. HOLD FOR INSECT INFESTATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PP", "US DEPT. AGR. HOLD FOR BACTERIAL CONTAMINATION", "US DEPT. AGR. HOLD FOR BACTERIAL CONTAMINATION", "US DEPT. AGR. HOLD FOR BACTERIAL CONTAMINATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PQ", "U.S. CUSTOMS HOLD AT PLACE OF VESSEL ARRIVAL", "U.S. CUSTOMS HOLD AT PLACE OF VESSEL ARRIVAL", "U.S. CUSTOMS HOLD AT PLACE OF VESSEL ARRIVAL"})
   aAdd(aSX5,{xFilial(), "YQ", " PR", "U.S. CUSTOMS HOLD AT IN-BOND DESTINATION", "U.S. CUSTOMS HOLD AT IN-BOND DESTINATION", "U.S. CUSTOMS HOLD AT IN-BOND DESTINATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PS", "U.S. DEPT. OF AGRIC. HOLD AT PLACE OF VESSEL ARRIVAL", "U.S. DEPT. OF AGRIC. HOLD AT PLACE OF VESSEL ARRIVAL", "U.S. DEPT. OF AGRIC. HOLD AT PLACE OF VESSEL ARRIVAL"})
   aAdd(aSX5,{xFilial(), "YQ", " PT", "U.S. DEPT OF AGRICULTURE HOLD AT IN-BOND DESTINATION", "U.S. DEPT OF AGRICULTURE HOLD AT IN-BOND DESTINATION", "U.S. DEPT OF AGRICULTURE HOLD AT IN-BOND DESTINATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PU", "OTHER U.S. AGENCY HOLD AT PLACE OF VESSEL ARRIVAL", "OTHER U.S. AGENCY HOLD AT PLACE OF VESSEL ARRIVAL", "OTHER U.S. AGENCY HOLD AT PLACE OF VESSEL ARRIVAL"})
   aAdd(aSX5,{xFilial(), "YQ", " PV", "OTHER U.S. AGENCY HOLD AT IN-BOND DESTINATION", "OTHER U.S. AGENCY HOLD AT IN-BOND DESTINATION", "OTHER U.S. AGENCY HOLD AT IN-BOND DESTINATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PW", "U.S. DEPARTMENT OF AGRICULTURE     HOLD FOR FUMIGATION", "U.S. DEPARTMENT OF AGRICULTURE     HOLD FOR FUMIGATION", "U.S. DEPARTMENT OF AGRICULTURE     HOLD FOR FUMIGATION"})
   aAdd(aSX5,{xFilial(), "YQ", " PX", "U.S. DEPT. OF AGRIC HOLD FOR INSPECTION OR DOCUMENTAT", "U.S. DEPT. OF AGRIC HOLD FOR INSPECTION OR DOCUMENTAT", "U.S. DEPT. OF AGRIC HOLD FOR INSPECTION OR DOCUMENTAT"})
   aAdd(aSX5,{xFilial(), "YQ", "  R", "RECEIVED FROM PRIOR CARRIER", "RECEIVED FROM PRIOR CARRIER", "RECEIVED FROM PRIOR CARRIER"})
   aAdd(aSX5,{xFilial(), "YQ", " RA", "PICKUP APPOINTMENT REQUESTED", "PICKUP APPOINTMENT REQUESTED", "PICKUP APPOINTMENT REQUESTED"})
   aAdd(aSX5,{xFilial(), "YQ", " RB", "DELIVERY APPOINTMENT REQUESTED", "DELIVERY APPOINTMENT REQUESTED", "DELIVERY APPOINTMENT REQUESTED"})
   aAdd(aSX5,{xFilial(), "YQ", " RC", "RESERVE CONTAINER AGAINST BOOKING", "RESERVE CONTAINER AGAINST BOOKING", "RESERVE CONTAINER AGAINST BOOKING"})
   aAdd(aSX5,{xFilial(), "YQ", " RD", "RETURN CONTAINER", "RETURN CONTAINER", "RETURN CONTAINER"})
   aAdd(aSX5,{xFilial(), "YQ", " RI", "MOVEMENT TYPE CHANGED FROM NOT IN-BOND TO IN-BOND", "MOVEMENT TYPE CHANGED FROM NOT IN-BOND TO IN-BOND", "MOVEMENT TYPE CHANGED FROM NOT IN-BOND TO IN-BOND"})
   aAdd(aSX5,{xFilial(), "YQ", " RL", "RAIL DEPARTURE FROM ORIGIN INTERMODAL RAMP", "RAIL DEPARTURE FROM ORIGIN INTERMODAL RAMP", "RAIL DEPARTURE FROM ORIGIN INTERMODAL RAMP"})
   aAdd(aSX5,{xFilial(), "YQ", " RN", "RENOTIFICATION", "RENOTIFICATION", "RENOTIFICATION"})
   aAdd(aSX5,{xFilial(), "YQ", "  S", "SPOTTED AT CONSIGNEE'S LOCATION", "SPOTTED AT CONSIGNEE'S LOCATION", "SPOTTED AT CONSIGNEE'S LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " SA", "SHIPMENT SPLIT", "SHIPMENT SPLIT", "SHIPMENT SPLIT"})
   aAdd(aSX5,{xFilial(), "YQ", " SB", "SHIPMENT CONSOLIDATION", "SHIPMENT CONSOLIDATION", "SHIPMENT CONSOLIDATION"})
   aAdd(aSX5,{xFilial(), "YQ", " SC", "SEALS ALTERED", "SEALS ALTERED", "SEALS ALTERED"})
   aAdd(aSX5,{xFilial(), "YQ", " SD", "SHIPMENT DELAYED", "SHIPMENT DELAYED", "SHIPMENT DELAYED"})
   aAdd(aSX5,{xFilial(), "YQ", " SI", "RECEIPT OF SHIPPING INSTRUCTIONS", "RECEIPT OF SHIPPING INSTRUCTIONS", "RECEIPT OF SHIPPING INSTRUCTIONS"})
   aAdd(aSX5,{xFilial(), "YQ", " SN", "SHIPMENT NOT AUTHORIZED", "SHIPMENT NOT AUTHORIZED", "SHIPMENT NOT AUTHORIZED"})
   aAdd(aSX5,{xFilial(), "YQ", "  T", "AT TERMINAL; INTRA-TERMINAL MOVEMENT", "AT TERMINAL; INTRA-TERMINAL MOVEMENT", "AT TERMINAL; INTRA-TERMINAL MOVEMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " TC", "HELD FOR TERMINAL CHARGES", "HELD FOR TERMINAL CHARGES", "HELD FOR TERMINAL CHARGES"})
   aAdd(aSX5,{xFilial(), "YQ", " TM", "INTRA-TERMINAL MOVEMENT", "INTRA-TERMINAL MOVEMENT", "INTRA-TERMINAL MOVEMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " TO", "TERMINATE TO OWNER", "TERMINATE TO OWNER", "TERMINATE TO OWNER"})
   aAdd(aSX5,{xFilial(), "YQ", "  U", "UNLOADING", "UNLOADING", "UNLOADING"})
   aAdd(aSX5,{xFilial(), "YQ", " UA", "UNIT - LEASED TO CONNECTING LINE", "UNIT - LEASED TO CONNECTING LINE", "UNIT - LEASED TO CONNECTING LINE"})
   aAdd(aSX5,{xFilial(), "YQ", " UB", "UNIT - RETURNED FROM CONNECTING LINE", "UNIT - RETURNED FROM CONNECTING LINE", "UNIT - RETURNED FROM CONNECTING LINE"})
   aAdd(aSX5,{xFilial(), "YQ", " UC", "UNIT - SHOPPED HELD AT TERMINAL", "UNIT - SHOPPED HELD AT TERMINAL", "UNIT - SHOPPED HELD AT TERMINAL"})
   aAdd(aSX5,{xFilial(), "YQ", " UD", "UNIT - COFC/TOFC SERVICE", "UNIT - COFC/TOFC SERVICE", "UNIT - COFC/TOFC SERVICE"})
   aAdd(aSX5,{xFilial(), "YQ", " UE", "UNIT - PICKUP/DELIVERY SERVICE", "UNIT - PICKUP/DELIVERY SERVICE", "UNIT - PICKUP/DELIVERY SERVICE"})
   aAdd(aSX5,{xFilial(), "YQ", " UP", "UNABLE TO PROCESS SHIPMENT", "UNABLE TO PROCESS SHIPMENT", "UNABLE TO PROCESS SHIPMENT"})
   aAdd(aSX5,{xFilial(), "YQ", " UR", "UNLOADED FROM A RAIL CAR", "UNLOADED FROM A RAIL CAR", "UNLOADED FROM A RAIL CAR"})
   aAdd(aSX5,{xFilial(), "YQ", " UV", "UNLOADED FROM VESSEL", "UNLOADED FROM VESSEL", "UNLOADED FROM VESSEL"})
   aAdd(aSX5,{xFilial(), "YQ", " UW", "INTERMODAL UNIT WEIGHED", "INTERMODAL UNIT WEIGHED", "INTERMODAL UNIT WEIGHED"})
   aAdd(aSX5,{xFilial(), "YQ", "  V", "VESSEL REHANDLE", "VESSEL REHANDLE", "VESSEL REHANDLE"})
   aAdd(aSX5,{xFilial(), "YQ", " VA", "VESSEL ARRIVAL", "VESSEL ARRIVAL", "VESSEL ARRIVAL"})
   aAdd(aSX5,{xFilial(), "YQ", " VD", "VESSEL DEPARTURE", "VESSEL DEPARTURE", "VESSEL DEPARTURE"})
   aAdd(aSX5,{xFilial(), "YQ", "  W", "RELEASED BY CUSTOMER", "RELEASED BY CUSTOMER", "RELEASED BY CUSTOMER"})
   aAdd(aSX5,{xFilial(), "YQ", " WH", "WEIGHT TOO HEAVY - HIGHWAY", "WEIGHT TOO HEAVY - HIGHWAY", "WEIGHT TOO HEAVY - HIGHWAY"})
   aAdd(aSX5,{xFilial(), "YQ", " WR", "WEIGHT TOO HEAVY - RAIL", "WEIGHT TOO HEAVY - RAIL", "WEIGHT TOO HEAVY - RAIL"})
   aAdd(aSX5,{xFilial(), "YQ", "  X", "REMOVED FROM CUSTOMER DOCK OR SIDING", "REMOVED FROM CUSTOMER DOCK OR SIDING", "REMOVED FROM CUSTOMER DOCK OR SIDING"})
   aAdd(aSX5,{xFilial(), "YQ", " X1", "ARRIVED AT DELIVERY LOCATION", "ARRIVED AT DELIVERY LOCATION", "ARRIVED AT DELIVERY LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X2", "ESTIMATED TIME OF ARRIVAL AT CONSIGNEE LOCATION", "ESTIMATED TIME OF ARRIVAL AT CONSIGNEE LOCATION", "ESTIMATED TIME OF ARRIVAL AT CONSIGNEE LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X3", "ARRIVED AT PICK-UP LOCATION", "ARRIVED AT PICK-UP LOCATION", "ARRIVED AT PICK-UP LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X4", "ARRIVED AT TERMINAL LOCATION", "ARRIVED AT TERMINAL LOCATION", "ARRIVED AT TERMINAL LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X5", "ARRIVED AT DELIVERY LOCATION LOADING DOCK", "ARRIVED AT DELIVERY LOCATION LOADING DOCK", "ARRIVED AT DELIVERY LOCATION LOADING DOCK"})
   aAdd(aSX5,{xFilial(), "YQ", " X6", "EN ROUTE TO DELIVERY LOCATION", "EN ROUTE TO DELIVERY LOCATION", "EN ROUTE TO DELIVERY LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X7", "EN ROUTE TO PICK-UP LOCATION", "EN ROUTE TO PICK-UP LOCATION", "EN ROUTE TO PICK-UP LOCATION"})
   aAdd(aSX5,{xFilial(), "YQ", " X8", "ARRIVED AT PICK-UP LOCATION LOADING DOCK", "ARRIVED AT PICK-UP LOCATION LOADING DOCK", "ARRIVED AT PICK-UP LOCATION LOADING DOCK"})
   aAdd(aSX5,{xFilial(), "YQ", " X9", "DELIVERY APPOINTMENT SECURED", "DELIVERY APPOINTMENT SECURED", "DELIVERY APPOINTMENT SECURED"})
   aAdd(aSX5,{xFilial(), "YQ", " XA", "PICK-UP APPOINTMENT SECURED", "PICK-UP APPOINTMENT SECURED", "PICK-UP APPOINTMENT SECURED"})
   aAdd(aSX5,{xFilial(), "YQ", " XB", "SHIPMENT ACKNOWLEDGED", "SHIPMENT ACKNOWLEDGED", "SHIPMENT ACKNOWLEDGED"})
   aAdd(aSX5,{xFilial(), "YQ", "  Y", "CONSTRUCTIVELY PLACED", "CONSTRUCTIVELY PLACED", "CONSTRUCTIVELY PLACED"})
   aAdd(aSX5,{xFilial(), "YQ", "  Z", "ACTUALLY PLACED", "ACTUALLY PLACED", "ACTUALLY PLACED"})
   aAdd(aSX5,{xFilial(), "YQ", " ZZ", "MUTUALLY DEFINED", "MUTUALLY DEFINED", "MUTUALLY DEFINED"})

   //Cláusulas de BL
   //          "X5_FILIAL" ,"X5_TABELA" ,"X5_CHAVE" ,"X5_DESCRI"                                                 ,"X5_DESCSPA"                                                ,"X5_DESCENG"
   Aadd(aSX5,{ xFilial()   ,"00"        ,"CB"       ,"Clausulas de BL                                          " ,"Clausulas de BL                                          " ,"Clausulas de BL                                          "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"01"       ,"Shipper's Load and Count                                 " ,"Shipper's Load and Count                                 " ,"Shipper's Load and Count                                 "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"02"       ,"Shipper's Load , Stowage and Count                       " ,"Shipper's Load , Stowage and Count                       " ,"Shipper's Load , Stowage and Count                       "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"03"       ,"Laden on Board                                           " ,"Laden on Board                                           " ,"Laden on Board                                           "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"04"       ,"Laden on Board Vessel                                    " ,"Laden on Board Vessel                                    " ,"Laden on Board Vessel                                    "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"05"       ,"Vessel Not Responsible for Freezing                      " ,"Vessel Not Responsible for Freezing                      " ,"Vessel Not Responsible for Freezing                      "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"06"       ,"Container(s) Sealed by Shipper                           " ,"Container(s) Sealed by Shipper                           " ,"Container(s) Sealed by Shipper                           "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"07"       ,"On Deck at Shipper's Risk                                " ,"On Deck at Shipper's Risk                                " ,"On Deck at Shipper's Risk                                "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"08"       ,"Short-Shipped                                            " ,"Short-Shipped                                            " ,"Short-Shipped                                            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"09"       ,"Sea Waybill                                              " ,"Sea Waybill                                              " ,"Sea Waybill                                              "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"10"       ,"This Shipment is Effected under a Sea Waybill            " ,"This Shipment is Effected under a Sea Waybill            " ,"This Shipment is Effected under a Sea Waybill            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"11"       ,"Memo Bill of Lading Only                                 " ,"Memo Bill of Lading Only                                 " ,"Memo Bill of Lading Only                                 "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"12"       ,"Refrigerated Cargo                                       " ,"Refrigerated Cargo                                       " ,"Refrigerated Cargo                                       "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"13"       ,"Cool Cargo                                               " ,"Cool Cargo                                               " ,"Cool Cargo                                               "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"14"       ,"Freeze Cargo                                             " ,"Freeze Cargo                                             " ,"Freeze Cargo                                             "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"15"       ,"Inland Transportation Arranged as Agents Only            " ,"Inland Transportation Arranged as Agents Only            " ,"Inland Transportation Arranged as Agents Only            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"16"       ,"Sea-Air Cargo                                            " ,"Sea-Air Cargo                                            " ,"Sea-Air Cargo                                            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"17"       ,"Freight Prepaid                                          " ,"Freight Prepaid                                          " ,"Freight Prepaid                                          "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"18"       ,"Freight Collect                                          " ,"Freight Collect                                          " ,"Freight Collect                                          "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"19"       ,"Freight as Agreed                                        " ,"Freight as Agreed                                        " ,"Freight as Agreed                                        "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"20"       ,"No Shipper's Export Declaration Required (Section 30.39) " ,"No Shipper's Export Declaration Required (Section 30.39) " ,"No Shipper's Export Declaration Required (Section 30.39) "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"21"       ,"Carrier Reserves the Right to Place Container(s)         " ,"Carrier Reserves the Right to Place Container(s)         " ,"Carrier Reserves the Right to Place Container(s)         "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"22"       ,"On Board Rall                                            " ,"On Board Rall                                            " ,"On Board Rall                                            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"23"       ,"On Board Truck                                           " ,"On Board Truck                                           " ,"On Board Truck                                           "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"24"       ,"On Board Vessel                                          " ,"On Board Vessel                                          " ,"On Board Vessel                                          "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"25"       ,"Received For Shipment                                    " ,"Received For Shipment                                    " ,"Received For Shipment                                    "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"26"       ,"On Board Container                                       " ,"On Board Container                                       " ,"On Board Container                                       "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"29"       ,"Emergency Response Statement                             " ,"Emergency Response Statement                             " ,"Emergency Response Statement                             "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"30"       ,"International Maritime Organization Certification        " ,"International Maritime Organization Certification        " ,"International Maritime Organization Certification        "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"32"       ,"Destination Control Statements                           " ,"Destination Control Statements                           " ,"Destination Control Statements                           "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"33"       ,"Producing Country of Origin                              " ,"Producing Country of Origin                              " ,"Producing Country of Origin                              "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"34"       ,"Laden on Board Named Vessel                              " ,"Laden on Board Named Vessel                              " ,"Laden on Board Named Vessel                              "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"35"       ,"Age of Vessel                                            " ,"Age of Vessel                                            " ,"Age of Vessel                                            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"38"       ,"Certification Statements                                 " ,"Certification Statements                                 " ,"Certification Statements                                 "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"39"       ,"Destination Country - Final destination of the shipment  " ,"Destination Country - Final destination of the shipment  " ,"Destination Country - Final destination of the shipment  "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"40"       ,"Title Passage Clause                                     " ,"Title Passage Clause                                     " ,"Title Passage Clause                                     "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"41"       ,"Container Safety Act                                     " ,"Container Safety Act                                     " ,"Container Safety Act                                     "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"45"       ,"General Agreement on Tariff and Trade (GATT)             " ,"General Agreement on Tariff and Trade (GATT)             " ,"General Agreement on Tariff and Trade (GATT)             "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"46"       ,"Prior Damage Remarks                                     " ,"Prior Damage Remarks                                     " ,"Prior Damage Remarks                                     "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"CB"       ,"Caribbean Basin Certificate                              " ,"Caribbean Basin Certificate                              " ,"Caribbean Basin Certificate                              "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"CC"       ,"Custom                                                   " ,"Custom                                                   " ,"Custom                                                   "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"CP"       ,"Container Packing Certificate                            " ,"Container Packing Certificate                            " ,"Container Packing Certificate                            "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"DC"       ,"Disclaimer                                               " ,"Disclaimer                                               " ,"Disclaimer                                               "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"DV"       ,"Delivery Order Liability Clause                          " ,"Delivery Order Liability Clause                          " ,"Delivery Order Liability Clause                          "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"GS"       ,"General System of Preferences (GSP)                      " ,"General System of Preferences (GSP)                      " ,"General System of Preferences (GSP)                      "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"IS"       ,"Israeli Free Trade Agreement                             " ,"Israeli Free Trade Agreement                             " ,"Israeli Free Trade Agreement                             "  })
   Aadd(aSX5,{ xFilial()   ,"CB"        ,"NF"       ,"North American Free Trade Agreement (NAFTA)              " ,"North American Free Trade Agreement (NAFTA)              " ,"North American Free Trade Agreement (NAFTA)              "  })

   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
 
   //Parametro para habilitar a integração com o Inttra
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                        ,"X6_DSCENG"                                        ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0142" ,"L"       ,"Habilita a Integracao entre o SIGAEEC e o Inttra" ,"Habilita a Integracao entre o SIGAEEC e o Inttra" ,"Habilita a Integracao entre o SIGAEEC e o Inttra" ,""         ,""           ,""           ,""          ,""           ,""           ,".F."          ,".F."          ,".F."          ,".F."         ,".F."      })
   //"Numeração dos arquivos gerados na integração com sistema Inttra"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                                      ,"X6_DSCSPA"                                                       ,"X6_DSCENG"                                                       ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0143" ,"N"       ,"Numeração dos arquivos gerados na integração com sistema Inttra" ,"Numeração dos arquivos gerados na integração com sistema Inttra" ,"Numeração dos arquivos gerados na integração com sistema Inttra" ,""         ,""           ,""           ,""          ,""           ,""           ,"0"          ,"0"          ,"0"          ,"0"         ,"0"      })
   //"Endereço do servidor de arquivos do Inttra"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                ,"X6_DSCSPA"                                 ,"X6_DSCENG"                                 ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0147" ,"C"       ,"Endereço do servidor de arquivos do Inttra","Endereço do servidor de arquivos do Inttra","Endereço do servidor de arquivos do Inttra",""         ,""           ,""           ,""          ,""           ,""           ,""           ,""           ,""           ,""          ,".T."      })
   //"Usuário de acesso ao servidor de arquivos do Inttra"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA"                                          ,"X6_DSCENG"                                          ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0148" ,"C"       ,"Usuário de acesso ao servidor de arquivos do Inttra","Usuário de acesso ao servidor de arquivos do Inttra","Usuário de acesso ao servidor de arquivos do Inttra",""         ,""           ,""           ,""          ,""           ,""           ,".T."        ,".T."        ,".T."        ,".T."       ,".T."      })
   //"Senha de acesso ao servidor do Inttra"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                 ,"X6_DSCSPA"                                ,"X6_DSCENG"                                 ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0149" ,"C"       ,"Senha de acesso ao servidor do Inttra.     ","Senha de acesso ao servidor do Inttra.   ","Senha de acesso ao servidor do Inttra.    ",""         ,""           ,""           ,""          ,""           ,""           ,""           ,""           ,""           ,""          ,".T."      })
   //"Programa utilizado para abertura de arquivos ZIP"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                 ,"X6_DSCSPA"                                  ,"X6_DSCENG"                                  ,"X6_DESC1"                                 ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                 ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0150" ,"C"       ,"Programa utilizado para abertura de        ","Programa utilizado para abertura de        ","Programa utilizado para abertura de        ","arquivos compactados do tipo ZIP"         ,"arquivos compactados do tipo ZIP"           ,"arquivos compactados do tipo ZIP"           ,""          ,""           ,""           ,""           ,""           ,""           ,""          ,".T."      })
   //"Programa utilizado para abertura de arquivos PDF"
   //         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                 ,"X6_DSCSPA"                                  ,"X6_DSCENG"                                  ,"X6_DESC1"                                 ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                 ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(aSX6,{ "  "       ,"MV_AVG0151" ,"C"       ,"Programa utilizado para abertura de        ","Programa utilizado para abertura de        ","Programa utilizado para abertura de        ","arquivos do tipo PDF."                    ,"arquivos do tipo PDF."                      ,"arquivos do tipo PDF."                      ,""          ,""           ,""           ,""           ,""           ,""           ,""          ,".T."      })
   
   ///////////////////////                 
   //Criação de Gatilhos//
   ///////////////////////

   //Cláusulas de B/Ls
   //          "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                                                ,"X7_CDOMIN"  ,"X7_TIPO" ,"X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE", "X7_CONDIC" ,"X7_PROPRI"         
   Aadd(aSX7,{ "EXL_BLCLA1" ,"001"        ,"If(Empty(M->EXL_BLCLA1),'',E_MSMM(EXL->EXL_CBLCL1,60))" ,"EXL_BLCLM1" ,"P"       ,"N"      , ""        , 0         ,""         ,""           ,"S"        })
   Aadd(aSX7,{ "EXL_BLCLA2" ,"002"        ,"If(Empty(M->EXL_BLCLA2),'',E_MSMM(EXL->EXL_CBLCL2,60))" ,"EXL_BLCLM2" ,"P"       ,"N"      , ""        , 0         ,""         ,""           ,"S"        })
   Aadd(aSX7,{ "EXL_BLCLA3" ,"003"        ,"If(Empty(M->EXL_BLCLA3),'',E_MSMM(EXL->EXL_CBLCL3,60))" ,"EXL_BLCLM3" ,"P"       ,"N"      , ""        , 0         ,""         ,""           ,"S"        })   
   
   ///////////////////////////////                                    
   //Criação de Consultas Padrão//
   ///////////////////////////////
   
   //Código SCAC de Armadores
   //         "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"     ,"XB_DESCSPA"    ,"X5_DESCENG"    ,"XB_CONTEM"
   Aadd(aSXB,{ "SCAC"    , "1"      ,"01"     ,"DB"        ,"Codigo SCAC"   ,"Codigo SCAC"   ,"Codigo SCAC"   ,"EYK"           })
   Aadd(aSXB,{ "SCAC"    , "2"      ,"01"     ,"01"        ,"Cod. SCAC"     ,"Cod. SCAC"     ,"Cod. SCAC"     ,""              })
   Aadd(aSXB,{ "SCAC"    , "3"      ,"01"     ,"01"        ,"Cadastra Novo" ,"Cadastra Novo" ,"Cadastra Novo" ,"01"            })
   Aadd(aSXB,{ "SCAC"    , "4"      ,"01"     ,"01"        ,"Cod. SCAC"     ,"Cod. SCAC"     ,"Cod. SCAC"     ,"EYK_SCAC"      })
   Aadd(aSXB,{ "SCAC"    , "4"      ,"01"     ,"02"        ,"Descricao"     ,"Descricao"     ,"Descricao"     ,"EYK_DESC"      })
   Aadd(aSXB,{ "SCAC"    , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"EYK->EYK_SCAC" })

   //Embalagens Inttra
   //         "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"         ,"XB_DESCSPA"        ,"X5_DESCENG"        ,"XB_CONTEM"
   /*
   Aadd(aSXB,{ "EYL"     , "1"      ,"01"     ,"DB"        ,"Embalagens Inttra" ,"Embalagens Inttra" ,"Embalagens Inttra" ,"EYL"           })   
   Aadd(aSXB,{ "EYL"     , "2"      ,"01"     ,"01"        ,"Codigo"            ,"Codigo"            ,"Codigo"            ,""              })      
   Aadd(aSXB,{ "EYL"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"     ,"Cadastra Novo"     ,"Cadastra Novo"     ,"01"            })      
   Aadd(aSXB,{ "EYL"     , "4"      ,"01"     ,"01"        ,"Codigo"            ,"Codigo"            ,"Codigo"            ,"EYL_COD"       })      
   Aadd(aSXB,{ "EYL"     , "4"      ,"01"     ,"02"        ,"Descricao"         ,"Descricao"         ,"Descricao"         ,"EYL_DESC"      })      
   Aadd(aSXB,{ "EYL"     , "5"      ,"01"     ,""          ,""                  ,""                  ,""                  ,"EYL->EYL_COD"  }) 
   */

   //////////////////////////////////////////
   //Carregamento da Tabela de Códigos SCAC//
   //////////////////////////////////////////
   
   //         "EYK_FILIAL" ,"EYK_SCAC" ,"EYK_DESC" 
   Aadd(aEYK,{ xFilial()   , "ANNU"    ,"ANL CONTAINER LINE        " })
   Aadd(aEYK,{ xFilial()   , "ANRM"    ,"ALIANCA                   " })               
   Aadd(aEYK,{ xFilial()   , "CMDU"    ,"CMA-CGM                   " })               
   Aadd(aEYK,{ xFilial()   , "DAL"     ,"DAL                       " })               
   Aadd(aEYK,{ xFilial()   , "HLCU"    ,"HAPAG-LLOYD               " })               
   Aadd(aEYK,{ xFilial()   , "MAEU"    ,"MAERSK SEALAND            " })               
   Aadd(aEYK,{ xFilial()   , "MSCU"    ,"MSC                       " })               
   Aadd(aEYK,{ xFilial()   , "NYKS"    ,"NYK LINE                  " })               
   Aadd(aEYK,{ xFilial()   , "POCL"    ,"P&O NEDLLOYD              " })               
   Aadd(aEYK,{ xFilial()   , "SAFM"    ,"SAFMARINE                 " })               
   Aadd(aEYK,{ xFilial()   , "SUDU"    ,"HAMBURG SUD               " })               
   Aadd(aEYK,{ xFilial()   , "TSMN"    ,"Tasman Orient Lines       " })               
   Aadd(aEYK,{ xFilial()   , "MCCQ"    ,"MCC Transport (Maersk)    " })               
   Aadd(aEYK,{ xFilial()   , "UASC"    ,"United Arab Shipping      " })               
   Aadd(aEYK,{ xFilial()   , "KKLU"    ,"K Line                    " })               
   Aadd(aEYK,{ xFilial()   , "MOLU"    ,"Mitsui OSK Line           " })               
   Aadd(aEYK,{ xFilial()   , "LYKL"    ,"Lykes Line                " })               
   Aadd(aEYK,{ xFilial()   , "CPSU"    ,"CP Ships                  " })               
   Aadd(aEYK,{ xFilial()   , "ANZD"    ,"Anzdl                     " })               
   Aadd(aEYK,{ xFilial()   , "SENU"    ,"Senator Lines             " })               
   Aadd(aEYK,{ xFilial()   , "FESO"    ,"Fesco                     " })               
   Aadd(aEYK,{ xFilial()   , "CHIW"    ,"CSAV                      " })               
   Aadd(aEYK,{ xFilial()   , "CSVV"    ,"CSAV - Panama             " })               
   Aadd(aEYK,{ xFilial()   , "CLIB"    ,"Libra                     " })               
   Aadd(aEYK,{ xFilial()   , "MMMA"    ,"Montemar                  " })               
   Aadd(aEYK,{ xFilial()   , "NCLL"    ,"Norasia                   " })               
   Aadd(aEYK,{ xFilial()   , "EISU"    ,"BEG-Evergreen Agency      " })               
   Aadd(aEYK,{ xFilial()   , "HTML"    ,"BEG-Hatsu Marine Agency   " })               
   Aadd(aEYK,{ xFilial()   , "LJNV"    ,"BEG-Lloyd Triestino Agency" })               
   Aadd(aEYK,{ xFilial()   , "ITMA"    ,"BEG-Italia Maritima       " })               
   Aadd(aEYK,{ xFilial()   , "MISC"    ,"Malaysian Intl. Shipping  " })               
   Aadd(aEYK,{ xFilial()   , "CA20"    ,"TEST CARRIER              " })


   ///////////////////////////////////////////////
   //Carregamento da Tabela de Embalagens Inttra//
   ///////////////////////////////////////////////
   
   //         "EYL_FILIAL" ,"COD","EYL_DESC" 
   Aadd(aEYL,{ xFilial()   , "AE","Aerosol                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "AM","Ampoule,non-protected                                                                   " })
   Aadd(aEYL,{ xFilial()   , "AP","Ampoule,protected                                                                       " })
   Aadd(aEYL,{ xFilial()   , "AT","Atomizer                                                                                " })
   Aadd(aEYL,{ xFilial()   , "BG","Bag                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "ZB","Bag, large                                                                              " })
   Aadd(aEYL,{ xFilial()   , "5M","Bag, paper                                                                              " })
   Aadd(aEYL,{ xFilial()   , "XJ","Bag, paper, multi-wall                                                                  " })
   Aadd(aEYL,{ xFilial()   , "XK","Bag, paper, multi-wall, water resistant                                                 " })
   Aadd(aEYL,{ xFilial()   , "EC","Bag, plastic                                                                            " })
   Aadd(aEYL,{ xFilial()   , "XD","Bag, plastics film                                                                      " })
   Aadd(aEYL,{ xFilial()   , "5L","Bag, textile                                                                            " })
   Aadd(aEYL,{ xFilial()   , "XG","Bag, textile, sift proof                                                                " })
   Aadd(aEYL,{ xFilial()   , "XH","Bag, textile, water resistant                                                           " })
   Aadd(aEYL,{ xFilial()   , "XF","Bag, textile, without inner coat/liner                                                  " })
   Aadd(aEYL,{ xFilial()   , "5H","Bag, woven plastic                                                                      " })
   Aadd(aEYL,{ xFilial()   , "XB","Bag, woven plastic, sift proof                                                          " })
   Aadd(aEYL,{ xFilial()   , "XC","Bag, woven plastic, water resistant                                                     " })
   Aadd(aEYL,{ xFilial()   , "XA","Bag, woven plastic, without inner coat/liner                                            " })
   Aadd(aEYL,{ xFilial()   , "BL","Bale,compressed                                                                         " })
   Aadd(aEYL,{ xFilial()   , "BN","Bale,non-compressed                                                                     " })
   Aadd(aEYL,{ xFilial()   , "BF","Balloon,non-protected                                                                   " })
   Aadd(aEYL,{ xFilial()   , "BP","Balloon,protected                                                                       " })
   Aadd(aEYL,{ xFilial()   , "BR","Bar                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "BA","Barrel                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "2C","Barrel, wooden                                                                          " })
   Aadd(aEYL,{ xFilial()   , "QH","Barrel, wooden, bung type                                                               " })
   Aadd(aEYL,{ xFilial()   , "QJ","Barrel, wooden, removable head                                                          " })
   Aadd(aEYL,{ xFilial()   , "BZ","Bars,inbundle/bunch/truss                                                               " })
   Aadd(aEYL,{ xFilial()   , "BM","Basin                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "BK","Basket or hamper                                                                        " })
   Aadd(aEYL,{ xFilial()   , "HC","Basket, with handle, cardboard                                                          " })
   Aadd(aEYL,{ xFilial()   , "HA","Basket, with handle, plastic                                                            " })
   Aadd(aEYL,{ xFilial()   , "HB","Basket, with handle, wooden                                                             " })
   Aadd(aEYL,{ xFilial()   , "BI","Bin                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "OK","Blocks                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "BD","Board                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "BY","Board,inbundle/bunch/truss                                                              " })
   Aadd(aEYL,{ xFilial()   , "BB","Bobbin                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "BT","Bolt                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "GB","Bottle, Gas                                                                             " })
   Aadd(aEYL,{ xFilial()   , "BS","Bottle,non-protected,bulbous                                                            " })
   Aadd(aEYL,{ xFilial()   , "BO","Bottle,non-protected,cylindrical                                                        " })
   Aadd(aEYL,{ xFilial()   , "BV","Bottle,protectedbulbous                                                                 " })
   Aadd(aEYL,{ xFilial()   , "BQ","Bottle,protectedcylindrical                                                             " })
   Aadd(aEYL,{ xFilial()   , "BC","Bottlecrate,bottlerack                                                                  " })
   Aadd(aEYL,{ xFilial()   , "BX","Box                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "4B","Box, aluminium                                                                          " })
   Aadd(aEYL,{ xFilial()   , "DH","Box, Commonwealth Handling Equipment Pool (CHEP), Eurobox                               " })
   Aadd(aEYL,{ xFilial()   , "4G","Box, fibreboard                                                                         " })
   Aadd(aEYL,{ xFilial()   , "BW","Box, for liquids                                                                        " })
   Aadd(aEYL,{ xFilial()   , "4C","Box, natural wood                                                                       " })
   Aadd(aEYL,{ xFilial()   , "4H","Box, plastic                                                                            " })
   Aadd(aEYL,{ xFilial()   , "QR","Box, plastic, expanded                                                                  " })
   Aadd(aEYL,{ xFilial()   , "QS","Box, plastic, solid                                                                     " })
   Aadd(aEYL,{ xFilial()   , "4D","Box, plywood                                                                            " })
   Aadd(aEYL,{ xFilial()   , "4F","Box, reconstituted wood                                                                 " })
   Aadd(aEYL,{ xFilial()   , "4A","Box, steel                                                                              " })
   Aadd(aEYL,{ xFilial()   , "QP","Box, wooden, natural wood, ordinary                                                     " })
   Aadd(aEYL,{ xFilial()   , "QQ","Box, wooden, natural wood, with sift proof walls                                        " })
   Aadd(aEYL,{ xFilial()   , "BJ","Bucket                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "VG","Bulk,gas(at1031mbarand15 C)                                                             " })
   Aadd(aEYL,{ xFilial()   , "VQ","Bulk,liquefiedgas(atabnormaltemperature/pressure)                                       " })
   Aadd(aEYL,{ xFilial()   , "VY","Bulk,solid,fineparticles("+CHR(34)+"powders"+CHR(34)+")                                 " })
   Aadd(aEYL,{ xFilial()   , "VR","Bulk,solid,granularparticles("+CHR(34)+"grains"+CHR(34)+")                              " })
   Aadd(aEYL,{ xFilial()   , "VO","Bulk,solid,largeparticles("+CHR(34)+"nodules"+CHR(34)+")                                " })
   Aadd(aEYL,{ xFilial()   , "BH","Bunch                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "BE","Bundle                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "BU","Butt                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "CG","Cage                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "DG","Cage, Commonwealth Handling Equipment Pool (CHEP)                                       " })
   Aadd(aEYL,{ xFilial()   , "CW","Cage, roll                                                                              " })
   Aadd(aEYL,{ xFilial()   , "CD","Can, with handle and spout                                                              " })
   Aadd(aEYL,{ xFilial()   , "CX","Can,cylindrical                                                                         " })
   Aadd(aEYL,{ xFilial()   , "CA","Can,rectangular                                                                         " })
   Aadd(aEYL,{ xFilial()   , "CI","Canister                                                                                " })
   Aadd(aEYL,{ xFilial()   , "CZ","Canvas                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "CO","Carboy,non-protected                                                                    " })
   Aadd(aEYL,{ xFilial()   , "CP","Carboy,protected                                                                        " })
   Aadd(aEYL,{ xFilial()   , "CT","Carton                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "CS","Case                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "EI","Case, isothermic                                                                        " })
   Aadd(aEYL,{ xFilial()   , "SK","Case, skeleton                                                                          " })
   Aadd(aEYL,{ xFilial()   , "ED","Case, with pallet base                                                                  " })
   Aadd(aEYL,{ xFilial()   , "EF","Case, with pallet base, cardboard                                                       " })
   Aadd(aEYL,{ xFilial()   , "EH","Case, with pallet base, metal                                                           " })
   Aadd(aEYL,{ xFilial()   , "EG","Case, with pallet base, plastic                                                         " })
   Aadd(aEYL,{ xFilial()   , "EE","Case, with pallet base, wooden                                                          " })
   Aadd(aEYL,{ xFilial()   , "CK","Cask                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "CH","Chest                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "CC","Churn                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "CF","Coffer                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "CJ","Coffin                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "CL","Coil                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "6P","Composite packaging, glass receptacle                                                   " })
   Aadd(aEYL,{ xFilial()   , "YR","Composite packaging, glass receptacle in aluminium crate                                " })
   Aadd(aEYL,{ xFilial()   , "YQ","Composite packaging, glass receptacle in aluminium drum                                 " })
   Aadd(aEYL,{ xFilial()   , "YY","Composite packaging, glass receptacle in expandable plastic pack                        " })
   Aadd(aEYL,{ xFilial()   , "YW","Composite packaging, glass receptacle in fibre drum                                     " })
   Aadd(aEYL,{ xFilial()   , "YX","Composite packaging, glass receptacle in fibreboard box                                 " })
   Aadd(aEYL,{ xFilial()   , "YT","Composite packaging, glass receptacle in plywood drum                                   " })
   Aadd(aEYL,{ xFilial()   , "YZ","Composite packaging, glass receptacle in solid plastic pack                             " })
   Aadd(aEYL,{ xFilial()   , "YP","Composite packaging, glass receptacle in steel crate box                                " })
   Aadd(aEYL,{ xFilial()   , "YN","Composite packaging, glass receptacle in steel drum                                     " })
   Aadd(aEYL,{ xFilial()   , "YV","Composite packaging, glass receptacle in wickerwork hamper                              " })
   Aadd(aEYL,{ xFilial()   , "YS","Composite packaging, glass receptacle in wooden box                                     " })
   Aadd(aEYL,{ xFilial()   , "6H","Composite packaging, plastic receptacle                                                 " })
   Aadd(aEYL,{ xFilial()   , "YD","Composite packaging, plastic receptacle in aluminium crate                              " })
   Aadd(aEYL,{ xFilial()   , "YC","Composite packaging, plastic receptacle in aluminium drum                               " })
   Aadd(aEYL,{ xFilial()   , "YJ","Composite packaging, plastic receptacle in fibre drum                                   " })
   Aadd(aEYL,{ xFilial()   , "YK","Composite packaging, plastic receptacle in fibreboard box                               " })
   Aadd(aEYL,{ xFilial()   , "YL","Composite packaging, plastic receptacle in plastic drum                                 " })
   Aadd(aEYL,{ xFilial()   , "YH","Composite packaging, plastic receptacle in plywood box                                  " })
   Aadd(aEYL,{ xFilial()   , "YG","Composite packaging, plastic receptacle in plywood drum                                 " })
   Aadd(aEYL,{ xFilial()   , "YM","Composite packaging, plastic receptacle in solid plastic box                            " })
   Aadd(aEYL,{ xFilial()   , "YB","Composite packaging, plastic receptacle in steel crate box                              " })
   Aadd(aEYL,{ xFilial()   , "YA","Composite packaging, plastic receptacle in steel drum                                   " })
   Aadd(aEYL,{ xFilial()   , "YF","Composite packaging, plastic receptacle in wooden box                                   " })
   Aadd(aEYL,{ xFilial()   , "CN","Container                                                                               " })
   Aadd(aEYL,{ xFilial()   , "CV","Cover                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "CR","Crate                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "CB","Crate, beer                                                                             " })
   Aadd(aEYL,{ xFilial()   , "DK","Crate, bulk, cardboard                                                                  " })
   Aadd(aEYL,{ xFilial()   , "DL","Crate, bulk, plastic                                                                    " })
   Aadd(aEYL,{ xFilial()   , "DM","Crate, bulk, wooden                                                                     " })
   Aadd(aEYL,{ xFilial()   , "FD","Crate, framed                                                                           " })
   Aadd(aEYL,{ xFilial()   , "FC","Crate, fruit                                                                            " })
   Aadd(aEYL,{ xFilial()   , "MC","Crate, milk                                                                             " })
   Aadd(aEYL,{ xFilial()   , "DC","Crate, multiple layer, cardboard                                                        " })
   Aadd(aEYL,{ xFilial()   , "DA","Crate, multiple layer, plastic                                                          " })
   Aadd(aEYL,{ xFilial()   , "DB","Crate, multiple layer, wooden                                                           " })
   Aadd(aEYL,{ xFilial()   , "SC","Crate, shallow                                                                          " })
   Aadd(aEYL,{ xFilial()   , "CE","Creel                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "CU","Cup                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "CY","Cylinder                                                                                " })
   Aadd(aEYL,{ xFilial()   , "DJ","Demijohn,non-protected                                                                  " })
   Aadd(aEYL,{ xFilial()   , "DP","Demijohn,protected                                                                      " })
   Aadd(aEYL,{ xFilial()   , "DN","Dispenser                                                                               " })
   Aadd(aEYL,{ xFilial()   , "DR","Drum                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "1B","Drum, aluminium                                                                         " })
   Aadd(aEYL,{ xFilial()   , "QC","Drum, aluminium, non-removable head                                                     " })
   Aadd(aEYL,{ xFilial()   , "QD","Drum, aluminium, removable head                                                         " })
   Aadd(aEYL,{ xFilial()   , "1G","Drum, fibre                                                                             " })
   Aadd(aEYL,{ xFilial()   , "DI","Drum, iron                                                                              " })
   Aadd(aEYL,{ xFilial()   , "IH","Drum, plastic                                                                           " })
   Aadd(aEYL,{ xFilial()   , "QF","Drum, plastic, non-removable head                                                       " })
   Aadd(aEYL,{ xFilial()   , "QG","Drum, plastic, removable head                                                           " })
   Aadd(aEYL,{ xFilial()   , "1D","Drum, plywood                                                                           " })
   Aadd(aEYL,{ xFilial()   , "1A","Drum, steel                                                                             " })
   Aadd(aEYL,{ xFilial()   , "QA","Drum, steel, non-removable head                                                         " })
   Aadd(aEYL,{ xFilial()   , "QB","Drum, steel, removable head                                                             " })
   Aadd(aEYL,{ xFilial()   , "EN","Envelope                                                                                " })
   Aadd(aEYL,{ xFilial()   , "FP","Filmpack                                                                                " })
   Aadd(aEYL,{ xFilial()   , "FI","Firkin                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "FL","Flask                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "FT","Foodtainer                                                                              " })
   Aadd(aEYL,{ xFilial()   , "FO","Footlocker                                                                              " })
   Aadd(aEYL,{ xFilial()   , "FR","Frame                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "GI","Girder                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "GZ","Girders,inbundle/bunch/truss                                                            " })
   Aadd(aEYL,{ xFilial()   , "HR","Hamper                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "HG","Hogshead                                                                                " })
   Aadd(aEYL,{ xFilial()   , "IN","Ingot                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "IZ","Ingots,inbundle/bunch/truss                                                             " })
   Aadd(aEYL,{ xFilial()   , "WA","Intermediate bulk container                                                             " })
   Aadd(aEYL,{ xFilial()   , "WD","Intermediate bulk container, aluminium                                                  " })
   Aadd(aEYL,{ xFilial()   , "WL","Intermediate bulk container, aluminium, liquid                                          " })
   Aadd(aEYL,{ xFilial()   , "WH","Intermediate bulk container, aluminium, pressurised> 10 kpa                             " })
   Aadd(aEYL,{ xFilial()   , "ZR","Intermediate bulk container, composite, flexible plastic, liquids                       " })
   Aadd(aEYL,{ xFilial()   , "ZP","Intermediate bulk container, composite, flexible plastic, pressurised                   " })
   Aadd(aEYL,{ xFilial()   , "ZM","Intermediate bulk container, composite, flexible plastic, solids                        " })
   Aadd(aEYL,{ xFilial()   , "ZQ","Intermediate bulk container, composite, rigid plastic, liquids                          " })
   Aadd(aEYL,{ xFilial()   , "ZN","Intermediate bulk container, composite, rigid plastic, pressurised                      " })
   Aadd(aEYL,{ xFilial()   , "ZL","Intermediate bulk container, composite, rigid plastic, solids                           " })
   Aadd(aEYL,{ xFilial()   , "WF","Intermediate bulk container, metal                                                      " })
   Aadd(aEYL,{ xFilial()   , "WM","Intermediate bulk container, metal, liquid                                              " })
   Aadd(aEYL,{ xFilial()   , "WJ","Intermediate bulk container, metal, pressure10 kpa                                      " })
   Aadd(aEYL,{ xFilial()   , "WU","Intermediate bulk container, natural wood, with inner liner                             " })
   Aadd(aEYL,{ xFilial()   , "ZA","Intermediate bulk container, paper, multi-wall                                          " })
   Aadd(aEYL,{ xFilial()   , "ZC","Intermediate bulk container, paper, multi-wall, water resistant                         " })
   Aadd(aEYL,{ xFilial()   , "WS","Intermediate bulk container, plastic film                                               " })
   Aadd(aEYL,{ xFilial()   , "WY","Intermediate bulk container, plywood, with inner liner                                  " })
   Aadd(aEYL,{ xFilial()   , "WZ","Intermediate bulk container, reconstituted wood, with inner liner                       " })
   Aadd(aEYL,{ xFilial()   , "ZK","Intermediate bulk container, rigid plastic, freestanding, liquids                       " })
   Aadd(aEYL,{ xFilial()   , "ZH","Intermediate bulk container, rigid plastic, freestanding, pressurised                   " })
   Aadd(aEYL,{ xFilial()   , "ZF","Intermediate bulk container, rigid plastic, freestanding, solids                        " })
   Aadd(aEYL,{ xFilial()   , "ZJ","Intermediate bulk container, rigid plastic, with structural equipment, liquids          " })
   Aadd(aEYL,{ xFilial()   , "ZG","Intermediate bulk container, rigid plastic, with structural equipment, pressurised      " })
   Aadd(aEYL,{ xFilial()   , "ZD","Intermediate bulk container, rigid plastic, with structural equipment, solids           " })
   Aadd(aEYL,{ xFilial()   , "WC","Intermediate bulk container, steel                                                      " })
   Aadd(aEYL,{ xFilial()   , "WK","Intermediate bulk container, steel, liquid                                              " })
   Aadd(aEYL,{ xFilial()   , "WG","Intermediate bulk container, steel, pressurised> 10 kpa                                 " })
   Aadd(aEYL,{ xFilial()   , "WT","Intermediate bulk container, textile with out coat/liner                                " })
   Aadd(aEYL,{ xFilial()   , "WV","Intermediate bulk container, textile, coated                                            " })
   Aadd(aEYL,{ xFilial()   , "WX","Intermediate bulk container, textile, coated and liner                                  " })
   Aadd(aEYL,{ xFilial()   , "WW","Intermediate bulk container, textile, with liner                                        " })
   Aadd(aEYL,{ xFilial()   , "WP","Intermediate bulk container, woven plastic, coated                                      " })
   Aadd(aEYL,{ xFilial()   , "WR","Intermediate bulk container, woven plastic, coated and liner                            " })
   Aadd(aEYL,{ xFilial()   , "WQ","Intermediate bulk container, woven plastic, with liner                                  " })
   Aadd(aEYL,{ xFilial()   , "WN","Intermediate bulk container, woven plastic, without coat/liner                          " })
   Aadd(aEYL,{ xFilial()   , "JR","Jar                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "3H","Jerrican, plastic                                                                       " })
   Aadd(aEYL,{ xFilial()   , "QM","Jerrican, plastic, non-removable head                                                   " })
   Aadd(aEYL,{ xFilial()   , "QN","Jerrican, plastic, removable head                                                       " })
   Aadd(aEYL,{ xFilial()   , "3A","Jerrican, steel                                                                         " })
   Aadd(aEYL,{ xFilial()   , "QK","Jerrican, steel, non-removable head                                                     " })
   Aadd(aEYL,{ xFilial()   , "QL","Jerrican, steel, removable head                                                         " })
   Aadd(aEYL,{ xFilial()   , "JY","Jerrican,cylindrical                                                                    " })
   Aadd(aEYL,{ xFilial()   , "JC","Jerrican,rectangular                                                                    " })
   Aadd(aEYL,{ xFilial()   , "JG","Jug                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "JT","Jutebag                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "KG","Keg                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "LV","Lift Van                                                                                " })
   Aadd(aEYL,{ xFilial()   , "VL","Liquid Bulk                                                                             " })
   Aadd(aEYL,{ xFilial()   , "LG","Log                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "LZ","Logs,inbundle/bunch/truss                                                               " })
   Aadd(aEYL,{ xFilial()   , "LT","Lot                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "MT","Mat                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "MX","Matchbox                                                                                " })
   Aadd(aEYL,{ xFilial()   , "MB","Multiplybag                                                                             " })
   Aadd(aEYL,{ xFilial()   , "ZZ","Mutually defined                                                                        " })
   Aadd(aEYL,{ xFilial()   , "NS","Nest                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "NT","Net                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "NU","Net, tube, plastic                                                                      " })
   Aadd(aEYL,{ xFilial()   , "NV","Net, tube, textile                                                                      " })
   Aadd(aEYL,{ xFilial()   , "NA","Not available                                                                           " })
   Aadd(aEYL,{ xFilial()   , "PK","Package                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "IB","Package, display, cardboard                                                             " })
   Aadd(aEYL,{ xFilial()   , "ID","Package, display, metal                                                                 " })
   Aadd(aEYL,{ xFilial()   , "IC","Package, display, plastic                                                               " })
   Aadd(aEYL,{ xFilial()   , "IA","Package, display, wooden                                                                " })
   Aadd(aEYL,{ xFilial()   , "IF","Package, flow                                                                           " })
   Aadd(aEYL,{ xFilial()   , "IG","Package, paper wrapped                                                                  " })
   Aadd(aEYL,{ xFilial()   , "IE","Package, show                                                                           " })
   Aadd(aEYL,{ xFilial()   , "PA","Packet                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "PL","Pail                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "PX","Pallet                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "PB","Pallet, box                                                                             " })
   Aadd(aEYL,{ xFilial()   , "PD","Pallet, modular, collars 80cms * 100cms                                                 " })
   Aadd(aEYL,{ xFilial()   , "PE","Pallet, modular, collars 80cms * 120cms                                                 " })
   Aadd(aEYL,{ xFilial()   , "PC","Parcel                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "PS","Pieces                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "PI","Pipe                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "PV","Pipes, in bundle/bunch/truss                                                            " })
   Aadd(aEYL,{ xFilial()   , "PH","Pitcher                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "PN","Plank                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "PZ","Planks,inbundle/bunch/truss                                                             " })
   Aadd(aEYL,{ xFilial()   , "PG","Plate                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "PY","Plates,inbundle/bunch/truss                                                             " })
   Aadd(aEYL,{ xFilial()   , "PT","Pot                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "PO","Pouch                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "RK","Rack                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "RJ","Rack, clothing hanger                                                                   " })
   Aadd(aEYL,{ xFilial()   , "GR","Receptacle, glass                                                                       " })
   Aadd(aEYL,{ xFilial()   , "MR","Receptacle, metal                                                                       " })
   Aadd(aEYL,{ xFilial()   , "PR","Receptacle, plastic                                                                     " })
   Aadd(aEYL,{ xFilial()   , "MW","Receptacle, plastic wrapped                                                             " })
   Aadd(aEYL,{ xFilial()   , "RT","Rednet                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "RL","Reel                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "RG","Ring                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "RD","Rod                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "RZ","Rods,inbundle/bunch/truss                                                               " })
   Aadd(aEYL,{ xFilial()   , "RO","Roll                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "SH","Sachet                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "SA","Sack                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "MS","Sack, multi-wall                                                                        " })
   Aadd(aEYL,{ xFilial()   , "SE","Sea-chest                                                                               " })
   Aadd(aEYL,{ xFilial()   , "SX","Set                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "ST","Sheet                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "SP","Sheet, plastic wrapping                                                                 " })
   Aadd(aEYL,{ xFilial()   , "SM","Sheetmetal                                                                              " })
   Aadd(aEYL,{ xFilial()   , "SZ","Sheets,inbundle/bunch/truss                                                             " })
   Aadd(aEYL,{ xFilial()   , "SW","Shrinkwrapped                                                                           " })
   Aadd(aEYL,{ xFilial()   , "SI","Skid                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "SL","Slip Sheet                                                                              " })
   Aadd(aEYL,{ xFilial()   , "SD","Spindle                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "SO","Spool                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "SU","Suitcase                                                                                " })
   Aadd(aEYL,{ xFilial()   , "TY","Tank,cylindrical                                                                        " })
   Aadd(aEYL,{ xFilial()   , "TK","Tank,rectangular                                                                        " })
   Aadd(aEYL,{ xFilial()   , "TC","Tea-chest                                                                               " })
   Aadd(aEYL,{ xFilial()   , "TN","Tin                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "PU","Tray                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "DV","Tray, one layer no cover, cardboard                                                     " })
   Aadd(aEYL,{ xFilial()   , "DS","Tray, one layer no cover, plastic                                                       " })
   Aadd(aEYL,{ xFilial()   , "DU","Tray, one layer no cover, polystyrene                                                   " })
   Aadd(aEYL,{ xFilial()   , "DT","Tray, one layer no cover, wooden                                                        " })
   Aadd(aEYL,{ xFilial()   , "DY","Tray, two layers no cover, cardboard                                                    " })
   Aadd(aEYL,{ xFilial()   , "DW","Tray, two layers no cover, plastic tray                                                 " })
   Aadd(aEYL,{ xFilial()   , "DX","Tray, two layers no cover, wooden                                                       " })
   Aadd(aEYL,{ xFilial()   , "TR","Trunk                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "TS","Truss                                                                                   " })
   Aadd(aEYL,{ xFilial()   , "TB","Tub                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "TU","Tube                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "TV","Tube, with nozzle                                                                       " })
   Aadd(aEYL,{ xFilial()   , "TD","Tube,collapsible                                                                        " })
   Aadd(aEYL,{ xFilial()   , "TZ","Tubes,inbundle/bunch/truss                                                              " })
   Aadd(aEYL,{ xFilial()   , "TO","Tun                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "NE","Unpacked                                                                                " })
   Aadd(aEYL,{ xFilial()   , "VP","Vacuum-packed                                                                           " })
   Aadd(aEYL,{ xFilial()   , "VA","Vat                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "VI","Vial                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "WB","Wickerbottle                                                                            " })
   Aadd(aEYL,{ xFilial()   , "1W","Drum, wooden                                                                            " })
   Aadd(aEYL,{ xFilial()   , "43","Bag, super bulk                                                                         " })
   Aadd(aEYL,{ xFilial()   , "AA","Intermediate bulk container, rigid plastic                                              " })
   Aadd(aEYL,{ xFilial()   , "AB","Receptacle, fibre                                                                       " })
   Aadd(aEYL,{ xFilial()   , "AC","Receptacle, paper                                                                       " })
   Aadd(aEYL,{ xFilial()   , "AD","Receptacle, wooden                                                                      " })
   Aadd(aEYL,{ xFilial()   , "AF","Pallet, modular, collars 80cms * 60cms                                                  " })
   Aadd(aEYL,{ xFilial()   , "AG","Pallet, shrinkwrapped                                                                   " })
   Aadd(aEYL,{ xFilial()   , "AH","Pallet, 100cms * 110cms                                                                 " })
   Aadd(aEYL,{ xFilial()   , "AI","Clamshell                                                                               " })
   Aadd(aEYL,{ xFilial()   , "AJ","Cone                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "AV","Capsule                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "CM","Card                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "CQ","Cartridge                                                                               " })
   Aadd(aEYL,{ xFilial()   , "FX","Bag, flexible container                                                                 " })
   Aadd(aEYL,{ xFilial()   , "IK","Package, cardboard, with bottle grip-holes                                              " })
   Aadd(aEYL,{ xFilial()   , "NF","Unpacked unpackaged, single unit                                                        " })
   Aadd(aEYL,{ xFilial()   , "NG","Unpacked unpackaged, multiple units                                                     " })
   Aadd(aEYL,{ xFilial()   , "PF","Pen                                                                                     " })
   Aadd(aEYL,{ xFilial()   , "PJ","Punnet                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "SB","Slab                                                                                    " })
   Aadd(aEYL,{ xFilial()   , "SS","Case, steel                                                                             " })
   Aadd(aEYL,{ xFilial()   , "SV","Envelope, steel                                                                         " })
   Aadd(aEYL,{ xFilial()   , "SY","Sleeve                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "TI","Tierce                                                                                  " })
   Aadd(aEYL,{ xFilial()   , "TL","Tub, with lid                                                                           " })
   Aadd(aEYL,{ xFilial()   , "UC","Uncaged                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "VK","Vanpack                                                                                 " })
   Aadd(aEYL,{ xFilial()   , "ZS","Intermediate bulk container, composite                                                  " })
   Aadd(aEYL,{ xFilial()   , "ZT","Intermediate bulk container, fibreboard                                                 " })
   Aadd(aEYL,{ xFilial()   , "ZU","Intermediate bulk container, flexible                                                   " })
   Aadd(aEYL,{ xFilial()   , "ZV","Intermediate bulk container, metal, other than steel                                    " })
   Aadd(aEYL,{ xFilial()   , "ZW","Intermediate bulk container, natural wood                                               " })
   Aadd(aEYL,{ xFilial()   , "ZX","Intermediate bulk container, plywood                                                    " })
   Aadd(aEYL,{ xFilial()   , "ZY","Intermediate bulk container, reconstituted wood                                         " })
   

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
  
   //Tabela EYI - Dados Complementares de Exportador
   Aadd(aHelp,{"EYI_CODIN" ,{"Código de Identificação ",;
                             "do exportador cadastrado ",;
                             "no Inttra"}})
   
   Aadd(aHelp,{"EYI_NOMEIN",{"Nome de Identificação ",;
                            "do exportador cadastrado ",;
                            "no Inttra"}})

   //Tabela EE3 - Contatos
   Aadd(aHelp,{"EE3_INTTRA",{"Indica se este contato ",;
                             "pode ser utilizado para ",;
                             "os serviços de integração ",;
                             "com o Inttra"}})
   
   //Tabela EE3 - Contatos
   Aadd(aHelp,{"EEB_CONTR" ,{"Número do Contrato ",;
                             "firmado com a empresa "}})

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


   //Tabela EYJ - Dados Complementares de Produto
   Aadd(aHelp,{"EYJ_COMPER",{"Comentário para manipulação ",;
                             "em caso de mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_NOMPER",{"Nome próprio/correto da ",;
                             "mercadoria perigosa."}})
                             
   Aadd(aHelp,{"EYJ_GRAVID",{"Grau de gravidade para a ",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_IMO"   ,{"Número da Classe IMO para a",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_IMDG"  ,{"Número da página IMDG para a",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_UNDG"  ,{"Número UNDG para a",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_TEMRIS",{"Valor da temperatura de risco ",;
                             "em graus celcius para a ",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_EMS"   ,{"Número EMS para a ",;
                             "mercadoria perigosa."}})

   Aadd(aHelp,{"EYJ_CTNAME",{"Nome do Contato de emergência ",;
                             "para a mercadoria perigosa."}})
                            
   Aadd(aHelp,{"EYJ_CTTEL" ,{"Telefone do Contato de emergência ",;
                             "para a mercadoria perigosa."}})

   //Tabela EX9 - Manutenção de Containeres
   Aadd(aHelp,{"EX9_COMTEM",{"Comentário para controle de ",;
                             "temperatura no Container"}})
   
   Aadd(aHelp,{"EX9_TEMP"  ,{"Valor da Temperatura interna do ",;
                             "Container em graus Celcius."}})

   Aadd(aHelp,{"EX9_VENT"  ,{"Valor do fluxo de ar interno do ",;
                             "Container, medido em metros cúbicos ",;
                             "por hora."}}) 

   Aadd(aHelp,{"EX9_FORCTR",{"Indicação do Fornecedor do Container"}}) 

   Aadd(aHelp,{"EX9_FORLCR",{"Indicação do Fornecedor do ",;
                             "Lacre do Container"}}) 

   //Tabela SY5 - Cadastro de Empresas
   Aadd(aHelp,{"Y5_SCAC"   ,{"Código SCAC de identificação ",;
                             "do Armador"}}) 

   Aadd(aHelp,{"Y5_CODIN"  ,{"Código de identificação ",;
                             "da Empresa, cadastrado no Inttra"}}) 

   //Tabela SY9 - Cadastro de Portos/Aeroportos
   Aadd(aHelp,{"Y9_UNCODE" ,{"Código UNLOCOD de identificação ",;
                             "da localidade"}}) 
   
   //Tabela EXJ - Dados Complementares de Cliente
   Aadd(aHelp,{"EXJ_INTTRA",{"Código de identificação ",;
                             "do cliente cadastrado no Inttra"}}) 

   //Tabela SYF - Cadastro de Moedas
   Aadd(aHelp,{"YF_INTTRA" ,{"Código ISO 4217 de identificação ",;
                             "de moedas"}}) 

   //Tabela EE5 - Cadastro de Embalagens
   Aadd(aHelp,{"EE5_CODINT",{"Código EDIFACT de identificação ",;
                             "de embalagens, utilizado pelo Inttra"}}) 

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
      //If !dbSeek(aSX3[i,3])
      lFind := !SX3->(dbSeek(aSX3[i,3]))
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         //RecLock("SX3",.T.)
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
         IncProc("Atualizando Dicionario de Dados...") //
      //Endif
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

   //////////////////////////////////////
   //Inicio da Gravação de Códigos SCAC//
   //////////////////////////////////////
   cAlias := ""   
   
   ProcRegua(Len(aEYK))

   DbSelectArea("EYK")
   EYK->(DbSetOrder(1))

   For i:= 1 To Len(aEYK)
      If !dbSeek(aEYK[i,1]+aEYK[i,2])
         If !(aEYK[i,2]$cAlias)
            cAlias  += aEYK[i,2]+"/"
         EndIf
         RecLock("EYK",.T.)
		 For j:=1 To Len(aEYK[i])
            If FieldPos(aEYKEstrut[j])>0 .And. aEYK[i,j] != NIL
               FieldPut(FieldPos(aEYKEstrut[j]),aEYK[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i
   
   ///////////////////////////////////////////
   //Inicio da Gravação de Embalagens Inttra//
   ///////////////////////////////////////////
   cAlias := ""   
   /*
   ProcRegua(Len(aEYL))

   DbSelectArea("EYL")
   EYL->(DbSetOrder(1))

   For i:= 1 To Len(aEYL)
      If !dbSeek(aEYL[i,1]+aEYL[i,2])
         If !(aEYL[i,2]$cAlias)
            cAlias  += aEYL[i,2]+"/"
         EndIf
         RecLock("EYL",.T.)
		 For j:=1 To Len(aEYL[i])
            If FieldPos(aEYLEstrut[j])>0 .And. aEYL[i,j] != NIL
               FieldPut(FieldPos(aEYLEstrut[j]),aEYL[i,j])
            EndIf
         Next j
         dbCommit()                               
         
         MsUnLock()
         IncProc("Atualizando Dicionario de Dados...") //
      Endif
   Next i
   */

End Sequence

Return cTexto
/*
*-------------------------------------------------------------------------------------* 
  FIM DO Update
*-------------------------------------------------------------------------------------*
*/
