#INCLUDE "Average.ch"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9)

/*
Funcao      : UAVCAMBIO
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Adequar a base de dados para permitir o uso das rotinas relacionadas à Nova Legislação e Regulação Cambial
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 19/10/07
Revisao     : 
Obs.        :
*/

User Function UAVCAMBIO()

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
    

Local aChamados := { {29, {|| UATUCAMPOS()  }},;
                     {29, {|| AtuNatureza() }},;
                     {29, {|| AtuEvento()   }},;
                     {29, {|| AtuMenuEEC()  }},;
                     {29, {|| AtuPergunte() }},;
                     {29, {|| UPDSX601()    }} }
                      
                              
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
			 
     		 //Atualiza natureza dos eventos no EC6
	     	 cTexto += AtuNatEventos()+CHR(13)+CHR(10)
	     	 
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

*-----------------------------*
Static Function UATUCAMPOS()
*-----------------------------*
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
Local nSX7           := 0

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
Local cObrigat       := ""

Local cAlias         := ""
Local cTexto         := ""

Local nI             := 0
Local nPos           := 0
Local i              := 0 
Local j              := 0 

Local aHelp          := {}

Begin Sequence

   //*** Controle interno de estrutura dos dicionários
   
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
      
      //Obrigatorio
      If SX3->(MsSeek("EEC_PREEMB"))
         For nI := 1 To SX3->(FCount())
            If "X3_RESERV" $ SX3->(FieldName(nI))
               cObrigat := SX3->(FieldGet(FieldPos(FieldName(nI))))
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
   //***
      
   
   //*** Início da definição dos dados que serão incluídos

   ///////////////////////
   //Criação das tabelas//
   ///////////////////////
   
      //Cadastro de Naturezas
      //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO" ,"X2_NOME"                    ,"X2_NOMESPA"                 ,"X2_NOMEENG"                 ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO","X2_PYME" ,"X2_MODULO"
      aAdd(aSX2,{ "EYQ"      ,"\DATA\"  ,"EYQ010"     ,"Cadastro de Naturezas" ,"Cadastro de Naturezas" ,"Cadastro de Naturezas" ,""          ,"C"       ,0          ,""       ,"EYQ_FILIAL+EYQ_COD" ,"S"       , 29         })

      //Cadastro de Movimentos
      //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO" ,"X2_NOME"                    ,"X2_NOMESPA"                 ,"X2_NOMEENG"                 ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO","X2_PYME" ,"X2_MODULO"
      aAdd(aSX2,{ "EYR"      ,"\DATA\"  ,"EYR010"     ,"Cadastro de Movimentos" ,"Cadastro de Movimentos" ,"Cadastro de Movimentos" ,""          ,"C"       ,0          ,""       ,"EYR_FILIAL+EYR_ID"  ,"S"       , 29         })

      //Capa da DEREX
      //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO" ,"X2_NOME"       ,"X2_NOMESPA"    ,"X2_NOMEENG"    ,"X2_ROTINA"  ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"           ,"X2_PYME" ,"X2_MODULO"
      aAdd(aSX2,{ "EYS"      ,"\DATA\"  ,"EYS010"     ,"Capa da DEREX" ,"Capa da DEREX" ,"Capa da DEREX" ,""           ,"C"       ,0          ,""       ,"EYS_FILIAL+EYS_ID"  ,"S"       , 29         })

      //Bancos da DEREX
      //          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO" ,"X2_NOME"         ,"X2_NOMESPA"      ,"X2_NOMEENG"      ,"X2_ROTINA"  ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                           ,"X2_PYME" ,"X2_MODULO"
      aAdd(aSX2,{ "EYT"      ,"\DATA\"  ,"EYT010"     ,"Bancos da DEREX" ,"Bancos da DEREX" ,"Bancos da DEREX" ,""           ,"C"       ,0          ,""       ,"EYT_FILIAL+EYT_ID+EYT_BANCO+EYT_PAIS+EYT_MOEDA"  ,"S"       , 29         })

      //Cadastro de Internações
      aAdd(aSX2,{ "EYV"      ,"\DATA\"  ,"EYV010"     ,"Internações de Recursos" ,"Internações de Recursos" ,"Internações de Recursos" ,""           ,"C"       ,0          ,""       ,"EYV_FILIAL+EYV_INTERN"  ,"S"       , 29         })
   
   //////////////////////
   //Criação de Indices//
   //////////////////////

      //          "INDICE" ,"ORDEM" ,"CHAVE"              ,"DESCRICAO","DESCSPA","DESCENG","PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"    
      //Cadastro de naturezas
      aAdd(aSIX,{ "EYQ"    ,"1"     ,"EYQ_FILIAL+EYQ_COD" ,"Codigo"   ,"Codigo" ,"Codigo" ,"S"      ,""   ,""         ,"S"        })

      //Cadastro de Movimentos
      aAdd(aSIX,{ "EYR"    ,"1"     ,"EYR_FILIAL+EYR_ID"          ,"ID"        ,"ID"     ,"ID"     ,"S"      ,""   ,""         ,"S"        })
      aAdd(aSIX,{ "EYR"    ,"2"     ,"EYR_FILIAL+EYR_BANCO+EYR_AGEN+EYR_CONTA+EYR_ANOMES+EYR_NATURE" ,"Banco+Agencia+Conta+Ano/Mes+Nat.","Banco+Agencia+Conta+Ano/Mes+Nat.","Banco+Agencia+Conta+Ano/Mes+Nat.","S"      ,""   ,""         ,"S"        })
      aAdd(aSIX,{ "EYR"    ,"3"     ,"EYR_FILIAL+EYR_ANOMES"      ,"Ano/Mes"   ,"Ano/Mes","Ano/Mes","S"      ,""   ,""         ,"S"        })
      aAdd(aSIX,{ "EYR"    ,"4"     ,"EYR_FILIAL+EYR_FILORI+EYR_PREEMB+EYR_NRINVO+EYR_PARC"      ,"Ano/Mes"   ,"Ano/Mes","Ano/Mes","S"      ,""   ,""         ,"S"        })
      aAdd(aSIX,{ "EYR"    ,"5"     ,"EYR_FILIAL+EYR_FILORI+EYR_HAWB+EYR_INVOIC+EYR_LINHA"       ,"Ano/Mes"   ,"Ano/Mes","Ano/Mes","S"      ,""   ,""         ,"S"        })
      aAdd(aSIX,{ "EYR"    ,"6"     ,"EYR_FILIAL+EYR_DEREX"       ,"Derex"   ,"Derex","Derex","S"      ,""   ,""         ,"S"        })

      //Capa da DEREX
      aAdd(aSIX,{ "EYS"    ,"1"     ,"EYS_FILIAL+EYS_ID" ,"ID"        ,"ID"     ,"ID"     ,"S"      ,""   ,""         ,"S"        })

      //Bancos da DEREX
      aAdd(aSIX,{ "EYT"    ,"1"     ,"EYT_FILIAL+EYT_ID+EYT_BANCO+EYT_PAIS+EYT_MOEDA" ,"ID+BANCO+PAIS+MOEDA", "ID"     ,"ID"     ,"S"      ,""   ,""         ,"S"        })

      //Cadastro de Internações
      aAdd(aSIX,{ "EYV"    ,"1"     ,"EYV_FILIAL+EYV_INTERN"                                       , "ID"     ,"ID"     ,"S"      ,""   ,""         ,"S"        })

      //Parcelas de câmbio
      aAdd(aSIX,{ "EEQ"    ,"B"     ,"EEQ_FILIAL+EEQ_INTERN" ,"Codigo da Int."   ,"Codigo da Int." ,"Codigo da Int." ,"S"      ,""   ,""         ,"N"        })

   //////////////////////
   //Criação dos Campos//
   //////////////////////
        
      //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"            ,"X3_VALID"                 ,"X3_USADO"  ,"X3_RELACAO"                                                                          ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                          ,"X3_CBOXSPA"                      ,"X3_CBOXENG"                      ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                                                                            ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
      //Cadastro de Bancos
      aAdd(aSX3,{ "SA6"        ,"63"       ,"A6_MOEEASY" ,"C"       ,03           ,0            ,"Moeda"        ,"Moeda"        ,"Moeda"        ,"Moeda da Conta"           ,"Moeda da Conta"           ,"Moeda da Conta"           , ""                     ,"ExistCpo('SYF')"          , cFilUsado  ,""                                                                                    ,"SYF"   ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })      
      aAdd(aSX3,{ "SA6"        ,"64"       ,"A6_CONEXP"  ,"C"       ,01           ,0            ,"Mov. Exp?"    ,"Mov. Exp?"    ,"Mov. Exp?"    ,"Movimenta disp. exp.?"    ,"Movimenta disp. exp.?"    ,"Movimenta disp. exp.?"    , ""                     ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim;2=Não"                      ,"1=Sim;2=Não"                     ,"1=Sim;2=Não"                     ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })

      //Cadastro de Eventos
      aAdd(aSX3,{ "EC6"        ,"23"       ,"EC6_NATURE" ,"C"       ,03           ,0            ,"Natureza"     ,"Natureza"     ,"Natureza"     ,"Natureza da Movimentação" ,"Natureza da Movimentação" ,"Natureza da Movimentação" , ""                     ,"ExistCpo('EYQ')"          , cUsado     ,""                                                                                    ,"EYQ"   ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })

      //Cadastro de Naturezas
      aAdd(aSX3,{ "EYQ"        ,"01"       ,"EYQ_FILIAL" ,"C"       ,02           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"                   ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYQ"        ,"02"       ,"EYQ_COD"    ,"C"       ,03           ,0            ,"Codigo"       ,"Codigo"       ,"Codigo"       ,"Codigo da Natureza"       ,"Codigo da Natureza"       ,"Codigo da Natureza"       , "@!"                   ,"ExistChav('EYQ')"         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,"INCLUI"  ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYQ"        ,"03"       ,"EYQ_DESC"   ,"C"       ,60           ,0            ,"Descrição"    ,"Descrição"    ,"Descrição"    ,"Descrição da Natureza"    ,"Descrição da Natureza"    ,"Descrição da Natureza"    , ""                     ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYQ"        ,"04"       ,"EYQ_TIPMOV" ,"C"       ,01           ,0            ,"Tipo de Mov." ,"Tipo de Mov." ,"Tipo de Mov." ,"Tipo de Movimentação"     ,"Tipo de Movimentação"     ,"Tipo de Movimentação"     , ""                     ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,"1=Origem; 2=Aplicação"            ,"1=Origem; 2=Aplicação"           ,"1=Origem; 2=Aplicação"           ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYQ"        ,"05"       ,"EYQ_DEREX"  ,"C"       ,01           ,0            ,"Env. Derex?"  ,"Env. Derex?"  ,"Env. Derex?"  ,"É enviada ao Derex?"      ,"É enviada ao Derex?"      ,"É enviada ao Derex?"      , ""                     ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                     ,"1=Sim; 2=Não"                    ,"1=Sim; 2=Não"                    ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })

      //Cadastro de Movimentos
      aAdd(aSX3,{ "EYR"        ,"01"       ,"EYR_FILIAL" ,"C"       ,02           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"                   ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Ativo; 2=Cancelado"             ,"1=Ativo; 2=Cancelado"            ,"1=Ativo; 2=Cancelado"            ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"02"       ,"EYR_FLAG"   ,"C"       ,01           ,0            ,"Status"       ,"Status"       ,"Status"       ,"Status da Movimentação"   ,"Status da Movimentação"   ,"Status da Movimentação"   , "@!"                   ,""                         , cFilUsado  ,"'1'"                                                                                 ,""      ,1          , cFilReserv ,""         ,""           ,""          ,""          ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"03"       ,"EYR_ID"     ,"C"       ,10           ,0            ,"ID"           ,"ID"           ,"ID"           ,"Código de Identificação"  ,"Código de Identificação"  ,"Código de Identificação"  , "@!"                   ,""                         , cUsado     ,"GetSxeNum('EYR','EYR_ID')"                                                           ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"04"       ,"EYR_DEREX"  ,"C"       ,04           ,0            ,"Derex"        ,"Derex"        ,"Derex"        ,"Derex na qual foi proc."  ,"Derex na qual foi proc."  ,"Derex na qual foi proc."  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"05"       ,"EYR_BANCO"  ,"C"       ,03           ,0            ,"Banco"        ,"Banco"        ,"Banco"        ,"Código do Banco da Mov."  ,"Código do Banco da Mov."  ,"Código do Banco da Mov."  , "@!"                   ,"AD101Vld('EYR_BANCO')"    , cUsado     ,""                                                                                    ,"BC6"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"06"       ,"EYR_AGEN"   ,"C"       ,05           ,0            ,"Agencia"      ,"Agencia"      ,"Agencia"      ,"Agencia do Banco"         ,"Agencia do Banco"         ,"Agencia do Banco"         , "@!"                   ,"AD101Vld('EYR_AGEN')"     , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"07"       ,"EYR_CONTA"  ,"C"       ,10           ,0            ,"Conta"        ,"Conta"        ,"Conta"        ,"Conta do Banco"           ,"Conta do Banco"           ,"Conta do Banco"           , "@!"                   ,"AD101Vld('EYR_CONTA')"    , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"08"       ,"EYR_PAIS"   ,"C"       ,03           ,0            ,"Cod. País"    ,"Cod. País"    ,"Cod. País"    ,"Código do País"           ,"Código do País"           ,"Código do País"           , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"09"       ,"EYR_NOMBCO" ,"C"       ,40           ,0            ,"Nome Banco"   ,"Nome Banco"   ,"Nome Banco"   ,"Nome do Banco"            ,"Nome do Banco"            ,"Nome do Banco"            , "@!"                   ,""                         , cUsado     ,"Posicione('SA6', 1, xFilial('SA6')+M->(EYR_BANCO+EYR_AGEN+EYR_CONTA), 'A6_NOME')"    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,"Posicione('SA6',1,xFilial('SA6')+EYR->(EYR_BANCO+EYR_AGEN+EYR_CONTA),'A6_NOME')"      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"10"       ,"EYR_NATURE" ,"C"       ,03           ,0            ,"Natureza"     ,"Natureza"     ,"Natureza"     ,"Natureza da Movimentação" ,"Natureza da Movimentação" ,"Natureza da Movimentação" , "@!"                   ,"AD101Vld('EYR_NATURE')"   , cUsado     ,""                                                                                    ,"EYQ"   ,1          , cObrigat   ,""         ,"S"          ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"11"       ,"EYR_NATDES" ,"C"       ,60           ,0            ,"Descricao"    ,"Descricao"    ,"Descricao"    ,"Descricao da Natureza"    ,"Descricao da Natureza"    ,"Descricao da Natureza"    , "@!"                   ,""                         , cUsado     ,"Posicione('EYQ', 1, xFilial('EYQ')+M->EYR_NATURE, 'EYQ_DESC')"                       ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,"Posicione('EYQ', 1, xFilial('EYQ')+EYR->EYR_NATURE, 'EYQ_DESC')"                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"12"       ,"EYR_TIPMOV" ,"C"       ,01           ,0            ,"Tipo de Mov." ,"Tipo de Mov." ,"Tipo de Mov." ,"Tipo de Movimentação"     ,"Tipo de Movimentação"     ,"Tipo de Movimentação"     , ""                     ,""                         , cUsado     ,"Posicione('EYQ', 1, xFilial('EYQ')+M->EYR_NATURE, 'EYQ_TIPMOV')"                     ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,"1=Crédito; 2=Débito"              ,"1=Crédito; 2=Débito"             ,"1=Crédito; 2=Débito"             ,""           ,""        ,"Posicione('EYQ', 1, xFilial('EYQ')+EYR->EYR_NATURE, 'EYQ_TIPMOV')"                    ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"13"       ,"EYR_DATA"   ,"D"       ,08           ,0            ,"Data"         ,"Data"         ,"Data"         ,"Data da Movimentação"     ,"Data da Movimentação"     ,"Data da Movimentação"     , "@!"                   ,"AD101Vld('EYR_DATA')"     , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"14"       ,"EYR_ANOMES" ,"C"       ,06           ,0            ,"Ano/Mês"      ,"Ano/Mês"      ,"Ano/Mês"      ,"Ano/Mês da Movimentação"  ,"Ano/Mês da Movimentação"  ,"Ano/Mês da Movimentação"  , "@R 9999/99"           ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"15"       ,"EYR_MOEINI" ,"C"       ,03           ,0            ,"Moeda Trans." ,"Moeda Trans." ,"Moeda Trans." ,"Moeda da Transação"       ,"Moeda da Transação"       ,"Moeda da Transação"       , "@!"                   ,"AD101Vld('EYR_MOEINI')"   , cUsado     ,""                                                                                    ,"SYF"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"16"       ,"EYR_VALINI" ,"N"       ,15           ,2            ,"Vl Transação" ,"Vl Transação" ,"Vl Transação" ,"Valor da Transação"       ,"Valor da Transação"       ,"Valor da Transação"       , "@E 999,999,999,999.99","AD101Vld('EYR_VALINI')"   , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"17"       ,"EYR_MOEDA"  ,"C"       ,03           ,0            ,"Moeda Banco"  ,"Moeda Banco"  ,"Moeda Banco"  ,"Moeda do Banco"           ,"Moeda do Banco"           ,"Moeda do Banco"           , "@!"                   ,""                         , cUsado     ,""                                                                                    ,"SYF"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"18"       ,"EYR_VALOR"  ,"N"       ,15           ,2            ,"Valor Banco"  ,"Valor Banco"  ,"Valor Banco"  ,"Valor no Banco"           ,"Valor no Banco"           ,"Valor no Banco"           , "@E 999,999,999,999.99",""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"19"       ,"EYR_FILORI" ,"C"       ,02           ,0            ,"Fil. Ori."    ,"Fil. Ori."    ,"Fil. Ori."    ,"Filial de ori. do Proce." ,"Filial de ori. do Proce." ,"Filial de ori. do Proce." , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"20"       ,"EYR_HAWB"   ,"C"       ,17           ,0            ,"Proc. Imp."   ,"Proc. Imp."   ,"Proc. Imp."   ,"Processo de Importação"   ,"Processo de Importação"   ,"Processo de Importação"   , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"21"       ,"EYR_INVOIC" ,"C"       ,15           ,0            ,"Invoice Imp." ,"Invoice"      ,"Invoice"      ,"Invoice de Importação"    ,"Invoice de Fornecedor"    ,"Invoice de Fornecedor"    , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"22"       ,"EYR_LINHA"  ,"C"       ,04           ,0            ,"Parcela"      ,"Parcela"      ,"Parcela"      ,"Parcela de Inv. de Imp"   ,"Parcela da Inv. de Imp."  ,"Parcela da Inv. de Imp."  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"23"       ,"EYR_PREEMB" ,"C"       ,20           ,0            ,"Embarque"     ,"Embarque"     ,"Embarque"     ,"Processo de Embarque"     ,"Processo de Exportação"   ,"Processo de Exportação"   , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"24"       ,"EYR_NRINVO" ,"C"       ,20           ,0            ,"Invoice Exp." ,"Invoice Exp." ,"Invoice Exp." ,"Invoice de Exportação"    ,"Invoice de Exportação"    ,"Invoice de Exportação"    , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"25"       ,"EYR_PARC"   ,"C"       ,02           ,0            ,"Parcela"      ,"Parcela"      ,"Parcela"      ,"Parcela da Inv. de Exp"   ,"Parcela da Inv. de Exp."  ,"Parcela da Inv. de Exp."  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"26"       ,"EYR_ORIGEM" ,"C"       ,01           ,0            ,"Origem"       ,"Origem"       ,"Origem"       ,"Indica a origem da mov."  ,"Indica a origem da mov."  ,"Indica a origem da mov."  , "@!"                   ,""                         , cUsado     ,"'2'"                                                                                 ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,"1=Sistema;2=Usuário;3=Integração" ,"1=Sistema;2=Usuário;3=Integração","1=Sistema;2=Usuário;3=Integração",""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"27"       ,"EYR_CODUSU" ,"C"       ,15           ,0            ,"Cod. Usuário" ,"Cod. Usuário" ,"Cod. Usuário" ,"Código do Usuário"        ,"Código do Usuário"        ,"Código do Usuário"        , "@!"                   ,""                         , cUsado     ,"__cUserId"                                                                           ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"28"       ,"EYR_USER"   ,"C"       ,40           ,0            ,"Nome"         ,"Nome"         ,"Nome"         ,"Nome do Usuário"          ,"Nome do Usuário"          ,"Nome do Usuário"          , "@!"                   ,""                         , cUsado     ,"Eval({|x|PswOrder(1),PswSeek(__cUserId, .T.),PswRet()[1][4]})"                       ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"29"       ,"EYR_DATAHO" ,"C"       ,17           ,0            ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    , "@!"                   ,""                         , cUsado     ,"DToS(Date()) + ' ' + Time()"                                                         ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYR"        ,"30"       ,"EYR_REF"    ,"C"       ,60           ,0            ,"Referência"   ,"Referência"   ,"Referência"   ,"Referência da Moviment."  ,"Referência da Moviment."  ,"Referência da Moviment."  , ""                     ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })

      //Capa da DEREX
      aAdd(aSX3,{ "EYS"        ,"01"       ,"EYS_FILIAL" ,"C"       ,02           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"                   ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"02"       ,"EYS_ID"     ,"C"       ,03           ,0            ,"DEREX"        ,"DEREX"        ,"DEREX"        ,"ID da DEREX"              ,"ID da DEREX"              ,"ID da DEREX"              , "@!"                   ,""                         , cUsado     ,"GetSxeNum('EYS','EYS_ID')"                                                           ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"03"       ,"EYS_ANO"    ,"C"       ,04           ,0            ,"Ano"          ,"Ano"          ,"Ano"          ,"Ano de exercício"         ,"Ano de Exercício"         ,"Ano de Exercício"         , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"04"       ,"EYS_RETIF"  ,"C"       ,01           ,0            ,"Retificadora?","Retificadora?","Retificadora?","DEREX Retificadora?"      ,"DEREX Retificadora?"      ,"DEREX Retificadora?"      , "@!"                   ,""                         , cUsado     ,"'2'"                                                                                 ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                     ,"1=Sim; 2=Não"                    ,"1=Sim; 2=Não"                    ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"05"       ,"EYS_EXPORT" ,"C"       ,06           ,0            ,"Exportador"   ,"Exportador"   ,"Exportador"   ,"Código do Exp."           ,"Código do Exp."           ,"Código do Exp."           , "@!"                   ,""                         , cUsado     ,""                                                                                    ,"ER3"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"06"       ,"EYS_LOJA"   ,"C"       ,02           ,0            ,"Loja"         ,"Loja"         ,"Loja"         ,"Loja do Exportador"       ,"Loja do Exportador"       ,"Loja do Exportador"       , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"07"       ,"EYS_EXPODE" ,"C"       ,40           ,0            ,"Nome"         ,"Nome"         ,"Nome"         ,"Nome do Exportador"       ,"Nome do Exportador"       ,"Nome do Exportador"       , "@!"                   ,""                         , cFilUsado  ,"Posicione('SA2', 1, xFilial('SA2')+M->(EYS_EXPORT+EYS_LOJA), 'A2_NOME')"             ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"08"       ,"EYS_CNPJ"   ,"C"       ,14           ,0            ,"CNPJ"         ,"CNPJ"         ,"CNPJ"         ,"CNPJ do Exportador"       ,"CNPJ do Exportador"       ,"CNPJ do Exportador"       , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"09"       ,"EYS_RAZAO"  ,"C"       ,60           ,0            ,"Razão Soc."   ,"Razão Soc."   ,"Razão Soc."   ,"Razão Social"             ,"Razão Social"             ,"Razão Social"             , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"10"       ,"EYS_EVENTO" ,"C"       ,01           ,0            ,"Sit. Espec."  ,"Sit. Espec."  ,"Sit. Espec."  ,"Situação Especial"        ,"Situação Especial"        ,"Situação Especial"        , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                     ,"1=Sim; 2=Não"                    ,"1=Sim; 2=Não"                    ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"11"       ,"EYS_DTINI"  ,"D"       ,08           ,0            ,"Data Ini."    ,"Data Ini."    ,"Data Ini."    ,"Data Inicial"             ,"Data Inicial"             ,"Data Inicial"             , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"12"       ,"EYS_DTFIM"  ,"D"       ,08           ,0            ,"Data Fin."    ,"Data Fin."    ,"Data Fin."    ,"Data Final"               ,"Data Final"               ,"Data Final"               , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"13"       ,"EYS_STATUS" ,"C"       ,01           ,0            ,"Status"       ,"Status"       ,"Status"       ,"Status da DEREX"          ,"Status da DEREX"          ,"Status da DEREX"          , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                     ,"1=Sim; 2=Não"                    ,"1=Sim; 2=Não"                    ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"14"       ,"EYS_CODUSU" ,"C"       ,15           ,0            ,"Cod. Usuário" ,"Cod. Usuário" ,"Cod. Usuário" ,"Código do Usuário"        ,"Código do Usuário"        ,"Código do Usuário"        , "@!"                   ,""                         , cUsado     ,"__cUserId"                                                                           ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"15"       ,"EYS_USER"   ,"C"       ,40           ,0            ,"Usuário"      ,"Usuário"      ,"Usuário"      ,"Nome do Usuário"          ,"Nome do Usuário"          ,"Nome do Usuário"          , "@!"                   ,""                         , cUsado     ,"Eval({|x|PswOrder(1),PswSeek(__cUserId, .T.),PswRet()[1][4]})"                       ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYS"        ,"16"       ,"EYS_DATAHO" ,"C"       ,17           ,0            ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    , "@!"                   ,""                         , cUsado     ,"DToS(Date()) + ' ' + Time()"                                                         ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })

      //Bancos da DEREX
      aAdd(aSX3,{ "EYT"        ,"01"       ,"EYT_FILIAL" ,"C"       ,02           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"                   ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"02"       ,"EYT_ID"     ,"C"       ,03           ,0            ,"DEREX"        ,"DEREX"        ,"DEREX"        ,"ID da DEREX"              ,"ID da DEREX"              ,"ID da DEREX"              , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"03"       ,"EYT_BANCO"  ,"C"       ,03           ,0            ,"Cod. Banco"   ,"Cod. Banco"   ,"Cod. Banco"   ,"Código do Banco"          ,"Código do Banco"          ,"Código do Banco"          , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"04"       ,"EYT_DESBAN" ,"C"       ,40           ,0            ,"Banco"        ,"Banco"        ,"Banco"        ,"Nome do Banco"            ,"Nome do Banco"            ,"Nome do Banco"            , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"05"       ,"EYT_PAIS"   ,"C"       ,03           ,0            ,"Cod. País"    ,"Cod. País"    ,"Cod. País"    ,"Código do País"           ,"Código do País"           ,"Código do País"           , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"06"       ,"EYT_DESPAI" ,"C"       ,40           ,0            ,"País"         ,"País"         ,"País"         ,"Nome do País"             ,"Nome do País"             ,"Nome do País"             , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"07"       ,"EYT_MOEDA"  ,"C"       ,03           ,0            ,"Cod. Moeda"   ,"Cod. Moeda"   ,"Cod. Moeda"   ,"Código da Moeda"          ,"Código da Moeda"          ,"Código da Moeda"          , "@!"                   ,""                         , cUsado     ,""                                                                                    ,"SYF"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"08"       ,"EYT_DESMOE" ,"C"       ,40           ,0            ,"Moeda"        ,"Moeda"        ,"Moeda"        ,"Nome da Moeda"            ,"Nome da Moeda"            ,"Nome da Moeda"            , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"09"       ,"EYT_CONTAS" ,"C"       ,60           ,0            ,"Contas"       ,"Contas"       ,"Contas"       ,"Contas utilizadas"        ,"Contas utilizadas"        ,"Contas utilizadas"        , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"10"       ,"EYT_RESP"   ,"C"       ,60           ,0            ,"Respons."     ,"Respons."     ,"Respons."     ,"Responsável pela Conta"   ,"Responsável pela Conta"   ,"Responsável pela Conta"   , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"11"       ,"EYT_END"    ,"C"       ,80           ,0            ,"End. Resp."   ,"End. Resp."   ,"End. Resp."   ,"Endereço do Responsável"  ,"Endereço do Responsável"  ,"Endereço do Responsável"  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"12"       ,"EYT_DOC"    ,"C"       ,50           ,0            ,"Num. Doc."    ,"Num. Doc."    ,"Num. Doc."    ,"Num. do Docum. do Resp."  ,"Num. do Docum. do Resp."  ,"Num. do Docum. do Resp."  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"13"       ,"EYT_TIPCOD" ,"C"       ,50           ,0            ,"Tipo Doc"     ,"Tipo Doc."    ,"Tipo Doc."    ,"Tipo do Docum. do Resp."  ,"Tipo do Ident. do Resp."  ,"Tipo de Ident. do Resp."  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"14"       ,"EYT_SLDINI" ,"N"       ,15           ,2            ,"Saldo Ini."   ,"Saldo Ini."   ,"Saldo Ini."   ,"Saldo Inicial das Contas" ,"Saldo Inicial das Contas" ,"Saldo Inicial das Contas" , "@E 999,999,999,999.99",""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYT"        ,"15"       ,"EYT_SLDFIM" ,"N"       ,15           ,2            ,"Saldo Fin."   ,"Saldo Fin."   ,"Saldo Fin."   ,"Saldo Final das Contas"   ,"Saldo Final das Contas"   ,"Saldo Final das Contas"   , "@E 999,999,999,999.99",""                         , cUsado     ,""                                                                                    ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                               ,""                                 ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })

      //Parcelas de câmbio de exportação (EEQ)
      aAdd(aSX3,{ "EEQ"        ,"64"       ,"EEQ_CONTMV" ,"C"       ,01           ,0            ,"Cont. Mov.?"  ,"Cont. Mov.?"  ,"Cont. Mov.?"  ,"Controla a Movimentação?" ,"Controla a Movimentação?" ,"Controla a Movimentação?" , "@!"                   ,"Pertence('12')"           , cUsado     ,"'2'"                                                                                 ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Sim; 2=Não"                     ,"1=Sim; 2=Não"                    ,"1=Sim; 2=Não"                    ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"65"       ,"EEQ_BCOEXT" ,"C"       ,03           ,0            ,"Bco. Ext."    ,"Bco. Ext."    ,"Bco. Ext."    ,"Banco no Exterior"        ,"Banco no Exterior"        ,"Banco no Exterior"        , "@!"                   ,"AF200Valid()"             , cUsado     ,""                                                                                    ,"BC6"   ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"66"       ,"EEQ_AGCEXT" ,"C"       ,05           ,0            ,"Age. Ext."    ,"Age. Ext."    ,"Age. Ext."    ,"Agencia no Exterior"      ,"Agencia no Exterior"      ,"Agencia no Exterior"      , "@!"                   ,"AF200Valid()"             , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"67"       ,"EEQ_CNTEXT" ,"C"       ,10           ,0            ,"Cont. Ext."   ,"Cont. Ext."   ,"Cont. Ext."   ,"Conta no Exterior"        ,"Conta no Exterior"        ,"Conta no Exterior"        , "@!"                   ,"AF200Valid()"             , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"68"       ,"EEQ_NBCEXT" ,"C"       ,40           ,0            ,"Nome Banco"   ,"Nome Banco"   ,"Nome Banco"   ,"Nome do Banco no Ext."    ,"Nome do Banco no Ext."    ,"Nome do Banco no Ext."    , "@!"                   ,""                         , cUsado     ,"Posicione('SA6', 1, xFilial('SA6')+M->(EEQ_BCOEXT+EEQ_AGCEXT+EEQ_CNTEXT), 'A6_NOME')",""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,"Posicione('SA6', 1, xFilial('SA6')+EEQ->(EEQ_BCOEXT+EEQ_AGCEXT+EEQ_CNTEXT), 'A6_NOME')",""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"69"       ,"EEQ_INTERN" ,"C"       ,10           ,0            ,"Núm. Intern." ,"Núm. Intern." ,"Núm. Intern." ,"Número da Internação"     ,"Número da Internação"     ,"Número da Internação"     , "@!"                   ,""                         , cFilUsado  ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"70"       ,"EEQ_NROPAG" ,"C"       ,20           ,0            ,"Ordem Pagam." ,"Ordem Pagam." ,"Ordem Pagam." ,"Núm. Ordem de Pagamento"  ,"Núm. Ordem de Pagamento"  ,"Núm. Ordem de Pagamento"  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })

      aAdd(aSX3,{ "EEQ"        ,"73"       ,"EEQ_EICFIL" ,"C"       ,AvSx3("WB_FILIAL" ,AV_TAMANHO),0,"Fil.EIC"  ,"Fil.EIC"     ,"Fil.EIC"      ,"Filial Parc.Vinc.EIC   "  ,"Filial Parc.Vinc.EIC   "  ,"Filial Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"74"       ,"EEQ_EICHAW" ,"C"       ,AvSx3("WB_HAWB"   ,AV_TAMANHO),0,"Hawb EIC" ,"Hawb EIC"    ,"Hawb EIC"     ,"Hawb   Parc.Vinc.EIC   "  ,"Hawb   Parc.Vinc.EIC   "  ,"Hawb   Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"75"       ,"EEQ_EICPOD" ,"C"       ,AvSx3("WB_PO_DI"  ,AV_TAMANHO),0,"Po/DI EIC","Po/DI EIC"   ,"Po/DI EIC"    ,"PO/DI  Parc.Vinc.EIC   "  ,"PO/DI  Parc.Vinc.EIC   "  ,"PO/DI  Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"76"       ,"EEQ_EICINV" ,"C"       ,AvSx3("WB_INVOICE",AV_TAMANHO),0,"Inv.EIC"  ,"Inv.EIC"     ,"Inv.EIC"      ,"Inv.   Parc.Vinc.EIC   "  ,"Inv.   Parc.Vinc.EIC   "  ,"Inv.   Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"77"       ,"EEQ_EICFOR" ,"C"       ,AvSx3("WB_FORN"   ,AV_TAMANHO),0,"Forn.EIC" ,"Forn.EIC"    ,"Forn.EIC"     ,"Forn.  Parc.Vinc.EIC   "  ,"Forn.  Parc.Vinc.EIC   "  ,"Forn.  Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"78"       ,"EEQ_EICLOJ" ,"C"       ,AvSx3("WB_LOJA"   ,AV_TAMANHO),0,"Loja EIC" ,"Loja EIC"    ,"Loja EIC"     ,"Loja   Parc.Vinc.EIC   "  ,"Loja   Parc.Vinc.EIC   "  ,"Loja   Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EEQ"        ,"79"       ,"EEQ_EICLIN" ,"C"       ,AvSx3("WB_LINHA"  ,AV_TAMANHO),0,"Linha EIC","Linha EIC"   ,"Linha EIC"    ,"Linha  Parc.Vinc.EIC   "  ,"Linha  Parc.Vinc.EIC   "  ,"Linha  Parc.Vinc.EIC   "  , "@!"                   ,""                         , cUsado     ,""                                                                                    ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                      ,""          ,"1"         ,"N"      })      
      
      //Parcelas de câmbio de importação (SWB)
      aAdd(aSX3,{ "SWB"        ,"67"       ,"WB_TIPOPAG" ,"C"       ,01           ,0            ,"Tipo de Pag." ,"Tipo de Pag." ,"Tipo de Pag." ,"Tipo de pagamento"        ,"Tipo de pagamento"        ,"Tipo de Pagamento"        , "@!"                   ,"Pertence('12')"           , cUsado     ,"'1'"                                                                                 ,""      ,1          , cObrigat   ,""         ,""           ,""          ,""          ,""          ,""          ,""          ,""          ,"1=Contratação de Câmbio; 2=Transferência no Exterior","1=Contratação de Câmbio; 2=Transferência no Exterior","1=Contratação de Câmbio; 2=Transferência no Exterior",""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })

      //Cadastro de Internações
      //          "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"            ,"X3_VALID"                                                                         ,"X3_USADO"  ,"X3_RELACAO"                                                                                      ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                          ,"X3_CBOXSPA"                      ,"X3_CBOXENG"                      ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                                                                            ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"
      aAdd(aSX3,{ "EYV"        ,"01"       ,"EYV_FILIAL" ,"C"       ,02           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial"                   ,"Filial"                   ,"Filial"                   , "@!"                   ,""                                                                                 , cFilUsado  ,""                                                                                                ,""      ,1          , cFilReserv ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,"1=Ativo; 2=Cancelado"             ,"1=Ativo; 2=Cancelado"            ,"1=Ativo; 2=Cancelado"            ,""           ,""        ,""                                                                                     ,""          ,""          ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"02"       ,"EYV_TIPO"   ,"C"       ,01           ,0            ,"Tipo"         ,"Tipo"         ,"Tipo"         ,"Tipo da Internação"       ,"Tipo da Internação"       ,"Tipo da Internação"       , "@!"                   ,"Pertence('12')"                                                                   , cFilUsado  ,"'1'"                                                                                             ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"N"         ,"V"         ,""          ,""          ,""          ,"1=Normal; 2=Câmbio Simultâneo"    ,"1=Normal; 2=Câmbio Simultâneo"   ,"1=Normal; 2=Câmbio Simultâneo"   ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"03"       ,"EYV_INTERN" ,"C"       ,10           ,0            ,"Internação"   ,"Internação"   ,"Internação"   ,"Código da Internação"     ,"Código da Internação"     ,"Código da Internação"     , "@!"                   ,""                                                                                 , cUsado     ,"GetSxeNum('EYV','EYV_INTERN')"                                                                   ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"04"       ,"EYV_BCOORI" ,"C"       ,03           ,0            ,"Banco Ori."   ,"Banco Ori."   ,"Banco Ori."   ,"Banco de origem"          ,"Banco de origem"          ,"Banco de origem"          , "@!"                   ,"AD103Vld('EYV_BCOORI')"                                                           , cUsado     ,""                                                                                                ,"BC6"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"05"       ,"EYV_AGEORI" ,"C"       ,05           ,0            ,"Agencia Ori." ,"Agencia Ori." ,"Agencia Ori." ,"Agencia de origem"        ,"Agencia de origem"        ,"Agencia de origem"        , "@!"                   ,"AD103Vld('EYV_AGEORI')"                                                           , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"06"       ,"EYV_CTAORI" ,"C"       ,10           ,0            ,"Conta Ori."   ,"Conta Ori."   ,"Conta Ori."   ,"Conta de origem"          ,"Conta de origem"          ,"Conta de origem"          , "@!"                   ,"AD103VLD('EYV_CTAORI')"                                                           , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"07"       ,"EYV_NBCORI" ,"C"       ,40           ,0            ,"Nom.Bco.Ori." ,"Nom.Bco.Ori." ,"Nom.Bco.Ori." ,"Nome do banco de origem"  ,"Nome do banco de origem"  ,"Nome do banco de origem"  , "@!"                   ,""                                                                                 , cUsado     ,"Posicione('SA6', 1, xFilial('SA6')+M->(EYV_BCOORI+EYV_AGEORI+EYV_CTAORI), 'A6_NOME')"            ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"08"       ,"EYV_MOEDA"  ,"C"       ,03           ,0            ,"Moeda"        ,"Moeda"        ,"Moeda"        ,"Moeda da Internação"      ,"Moeda da Internação"      ,"Moeda da Internação"      , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,"SYF"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"09"       ,"EYV_VALOR"  ,"N"       ,15           ,2            ,"Valor"        ,"Valor"        ,"Valor"        ,"Valor da Internação"      ,"Valor da Internação"      ,"Valor da Internação"      , "@E 999,999,999,999.99","Positivo() .And. AD103VLD('EYV_VALOR')"                                           , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"10"       ,"EYV_DTSOL"  ,"D"       ,08           ,0            ,"Sol. Cambio"  ,"Sol. Cambio"  ,"Sol. Cambio"  ,"Data da solic. de câmbio" ,"Data da solic. de câmbio" ,"Data da solic. de câmbio" , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"11"       ,"EYV_DTNEGO" ,"D"       ,08           ,0            ,"Dt.Negociac." ,"Dt.Negociac." ,"Dt.Negociac." ,"Data da negoc. de câmbio" ,"Data da negoc. de câmbio" ,"Data da negoc. de câmbio" , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"12"       ,"EYV_DATA"   ,"D"       ,08           ,0            ,"Data Int."    ,"Data Int."    ,"Data Int."    ,"Data da Internação"       ,"Data da Internação"       ,"Data da Internação"       , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"13"       ,"EYV_BCOLIQ" ,"C"       ,03           ,0            ,"Banco Liq."   ,"Banco Liq."   ,"Banco Liq."   ,"Banco da Liquidação"      ,"Banco da Liquidação"      ,"Banco da Liquidação"      , "@!"                   ,"AD103VLD('EYV_BCOLIQ')"                                                           , cUsado     ,""                                                                                                ,"BC6"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"14"       ,"EYV_AGELIQ" ,"C"       ,05           ,0            ,"Agencia Liq." ,"Agencia Liq." ,"Agencia Liq." ,"Agencia da Liquidação"    ,"Agencia da Liquidação"    ,"Agencia da Liquidação"    , "@!"                   ,"AD103VLD('EYV_AGELIQ')"                                                           , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"15"       ,"EYV_CTALIQ" ,"C"       ,10           ,0            ,"Conta Liq."   ,"Conta Liq."   ,"Conta Liq."   ,"Conta da Liquidação"      ,"Conta da Liquidação"      ,"Conta da Liquidação"      , "@!"                   ,"AD103VLD('EYV_CTALIQ')"                                                           , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"16"       ,"EYV_NBCLIQ" ,"C"       ,40           ,0            ,"Nom.Bco.Liq." ,"Nom.Bco.Liq." ,"Nom.Bco.Liq." ,"Nome do banco de liquid." ,"Nome do banco de liquid." ,"Nome do banco de liquid." , "@!"                   ,""                                                                                 , cUsado     ,"Posicione('SA6', 1, xFilial('SA6')+M->(EYV_BCOLIQ+EYV_AGELIQ+EYV_CTALIQ), 'A6_NOME')"            ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"17"       ,"EYV_NROP"   ,"C"       ,20           ,0            ,"Nr. Operação" ,"Nr. Operação" ,"Nr. Operação" ,"Número da operação"       ,"Número da operação"       ,"Número da operação"       , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"18"       ,"EYV_TAXA"   ,"N"       ,15           ,6            ,"Taxa Câmbio"  ,"Taxa Câmbio"  ,"Taxa Câmbio"  ,"Valor da taxa de câmbio"  ,"Valor da taxa de câmbio"  ,"Valor da taxa de câmbio"  , "@E 999.999999"        ,"Positivo() .And. AD103VLD('EYV_TAXA')"                                            , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"19"       ,"EYV_VLCONV" ,"N"       ,15           ,2            ,"Valor R$"     ,"Valor R$"     ,"Valor R$"     ,"Valor em Reais"           ,"Valor em Reais"           ,"Valor em Reais"           , "@E 999,999,999,999.99","Positivo()"                                                                       , cUsado     ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"20"       ,"EYV_RFBC"   ,"C"       ,20           ,0            ,"Referência"   ,"Referência"   ,"Referência"   ,"Referência do banco"      ,"Referência do banco"      ,"Referência do banco"      , "@!"                   ,""                                                                                 , cUsado     ,""                                                                                                ,""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"21"       ,"EYV_CORR"   ,"C"       ,03           ,0            ,"Corretor"     ,"Corretor"     ,"Corretor"     ,"Código do Corretor"       ,"Código do Corretor"       ,"Código do Corretor"       , "@!"                   ,"AD103VLD('EYV_CORR')"                                                             , cUsado     ,""                                                                                                ,"Y5C"   ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"22"       ,"EYV_CRNO"   ,"C"       ,40           ,0            ,"Nome Corret." ,"Nome Corret." ,"Nome Corret." ,"Nome do corretor"         ,"Nome do corretor"         ,"Nome do corretor"         , "@!"                   ,""                                                                                 , cUsado     ,"Posicione('SY5',1,xFilial('SY5')+AVKEY('5-CORRETORA CAMBIO','Y5_TIPOAGE')+M->EYV_CORR,'Y5_NOME')",""      ,1          , cReserv    ,""         ,""           ,""          ,"S"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"1"         ,"N"      })

      aAdd(aSX3,{ "EYV"        ,"23"       ,"EYV_BCODES" ,"C"       ,03           ,0            ,"Banco Dest."  ,"Banco Dest."  ,"Banco Dest."  ,"Banco de destino"         ,"Banco de destino"         ,"Banco de destino"         , "@!"                   ,"AD103Vld('EYV_BCODES')"                                                           , cFilUsado  ,""                                                                                                ,"BC6"   ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"24"       ,"EYV_AGEDES" ,"C"       ,05           ,0            ,"Agencia Dest.","Agencia Dest.","Agencia Dest.","Agencia de destino"       ,"Agencia de destino"       ,"Agencia de destino"       , "@!"                   ,"AD103Vld('EYV_AGEDES')"                                                           , cFilUsado  ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"25"       ,"EYV_CTADES" ,"C"       ,10           ,0            ,"Conta Dest."  ,"Conta Dest."  ,"Conta Dest."  ,"Conta de destino"         ,"Conta de destino"         ,"Conta de destino"         , "@!"                   ,"AD103VLD('EYV_CTADES')"                                                           , cFilUsado  ,""                                                                                                ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"26"       ,"EYV_NBCDES" ,"C"       ,40           ,0            ,"Nom.Bco.Des." ,"Nom.Bco.Des." ,"Nom.Bco.Des." ,"Nome do banco de destino" ,"Nome do banco de destino" ,"Nome do banco de destino" , "@!"                   ,""                                                                                 , cFilUsado  ,"Posicione('SA6', 1, xFilial('SA6')+M->(EYV_BCODES+EYV_AGEDES+EYV_CTADES), 'A6_NOME')"            ,""      ,1          , cReserv    ,""         ,""           ,""          ,"N"         ,"V"         ,"V"         ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"2"         ,"N"      })

      aAdd(aSX3,{ "EYV"        ,"27"       ,"EYV_CODUSU" ,"C"       ,15           ,0            ,"Cod. Usuário" ,"Cod. Usuário" ,"Cod. Usuário" ,"Código do Usuário"        ,"Código do Usuário"        ,"Código do Usuário"        , "@!"                   ,""                                                                                 , cUsado     ,"__cUserId"                                                                                       ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"28"       ,"EYV_USER"   ,"C"       ,40           ,0            ,"Usuário"      ,"Usuário"      ,"Usuário"      ,"Nome do Usuário"          ,"Nome do Usuário"          ,"Nome do Usuário"          , "@!"                   ,""                                                                                 , cUsado     ,"Eval({|x|PswOrder(1),PswSeek(__cUserId, .T.),PswRet()[1][4]})"                                   ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })
      aAdd(aSX3,{ "EYV"        ,"29"       ,"EYV_DATAHO" ,"C"       ,17           ,0            ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    ,"Data/Hora da Inclusão"    , "@!"                   ,""                                                                                 , cUsado     ,"DToS(Date()) + ' ' + Time()"                                                                     ,""      ,1          , cObrigat   ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""                                 ,""                                ,""                                ,""           ,""        ,""                                                                                     ,""          ,"3"         ,"N"      })

      

   ////////////////////////////////
   //Criação de Consultas Padrão //                                                                                                            
   ////////////////////////////////
   
      //Cadastro de Naturezas
      //         "XB_ALIAS","XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"     ,"XB_DESCSPA"    ,"X5_DESCENG"    ,"XB_CONTEM"
      Aadd(aSXB,{ "EYQ"    , "1"      ,"01"     ,"DB"        ,"Naturezas"     ,"Naturezas"     ,"Naturezas"     ,"EYQ"          })
      Aadd(aSXB,{ "EYQ"    , "2"      ,"01"     ,"01"        ,"Codigo"        ,"Codigo"        ,"Codigo"        ,""             })
      Aadd(aSXB,{ "EYQ"    , "3"      ,"01"     ,"01"        ,"Cadastra Novo" ,"Cadastra Novo" ,"Cadastra Novo" ,"01"           })
      Aadd(aSXB,{ "EYQ"    , "4"      ,"01"     ,"01"        ,"Codigo"        ,"Codigo"        ,"Codigo"        ,"EYQ_COD"      })
      Aadd(aSXB,{ "EYQ"    , "4"      ,"01"     ,"02"        ,"Descrição"     ,"Descrição"     ,"Descrição"     ,"EYQ_DESC"     })
      Aadd(aSXB,{ "EYQ"    , "4"      ,"01"     ,"03"        ,"Tipo de Mov."  ,"Tipo de Mov."  ,"Tipo de Mov."  ,"EYQ_TIPMOV"   })
      Aadd(aSXB,{ "EYQ"    , "4"      ,"01"     ,"04"        ,"Env. Derex?"   ,"Env. Derex?"   ,"Env. Derex?"   ,"EYQ_DEREX"    })
      Aadd(aSXB,{ "EYQ"    , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"EYQ->EYQ_COD" })


   ///////////////////////
   //Criação de Folders //
   ///////////////////////
   
      //Cadastro de Naturezas
      //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
      Aadd(aSXA,{ "EYR", "1", "Dados da Movimentação", "Dados da Movimentação", "Dados da Movimentação", "S"})
      Aadd(aSXA,{ "EYR", "2", "Invoices"             , "Invoices"             , "Invoices"             , "S"})
      Aadd(aSXA,{ "EYR", "3", "Dados da Origem"      , "Dados da Origem"      , "Dados da Origem"      , "S"})

      //Manutenção da DEREX
      //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
      Aadd(aSXA,{ "EYS", "1", "Dados da Derex"    , "Dados da Derex"    , "Dados da DEREX"    , "S"})
      Aadd(aSXA,{ "EYS", "2", "Dados do Usuário"  , "Dados do Usuário"  , "Dados do Usuário"  , "S"})

      //Cadastro de Internações
      //          "XA_ALIAS" ,"XA_ORDEM" ,"XA_DESCRIC" ,"XA_DESCSPA" ,"XA_DESCENG" ,"XA_PROPRI" 
      Aadd(aSXA,{ "EYV", "1", "Dados da Internação" , "Dados da Internação", "Dados da Internação", "S"})
      Aadd(aSXA,{ "EYV", "2", "Dados da Remessa"    , "Dados da Remessa"   , "Dados da Remessa"   , "S"})
      Aadd(aSXA,{ "EYV", "3", "Dados do Usuário"    , "Dados do Usuário"   , "Dados do Usuário"   , "S"})
   
   ////////////////////////
   //Criação de Gatilhos //
   ////////////////////////
      SX7->(DbSeek("WB_DT_DESE"))
      While SX7->X7_CAMPO == "WB_DT_DESE"
         If AllTrim(SX7->X7_REGRA) == "AP100GATDT(1)"
            nSX7 := -1
            Exit
         EndIf
         ++nSX7
         SX7->(DbSkip())
      EndDo
      
      If nSX7 >= 0
         //Controle de Câmbio (EIC)
         //          "X7_CAMPO"  , "X7_SEQUENC"      , "X7_REGRA"      , "X7_CDOMIN" , "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE", "X7_CONDIC","X7_PROPRI"}
         aAdd(aSx7, {"WB_DT_DESE", StrZero(++nSX7, 3), "AP100GATDT(1)" , "WB_CA_DT"  , "P"      , "N"      , ""        , 0         , ""        , ""         , "S"})
         aAdd(aSx7, {"WB_DT_DESE", StrZero(++nSX7, 3), "AP100GATDT(2)" , "WB_CA_TX"  , "P"      , "N"      , ""        , 0         , ""        , ""         , "S"})
      EndIf
      
      
      aAdd(aSx7, {"EYR_NATURE", StrZero(1, 3), "EYQ->EYQ_DESC" , "EYR_NATDES"  , "P"      , "N"      , ""        , 0         , ""        , ""         , "S"})

   ///////////////////////////////
   //Gravação do Help de Campos //
   ///////////////////////////////
  
   /*
   Aadd(aHelp,{"EYI_CODIN" ,{"Código de Identificação ",;
                             "do exportador cadastrado ",;
                             "no Inttra"}})
   */
   //***


   //*** Gravação dos dados informados acima nos dicionários de dados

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
      If (lFound := !dbSeek(aSX3[i,3])) .Or. .T.
         If !(aSX3[i,1]$cAlias)
            lSX3	:= .T.
            cAlias  += aSX3[i,1]+"/"
            aAdd(aArqUpd,aSX3[i,1])
         EndIf
         RecLock("SX3", lFound)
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
   
   // ** JPM - Alteração do tamanho do campo de conta para 10
   If SX3->(DbSeek("WB_CONTA  "))
      RecLock("SX3", .F.)
      SX3->X3_TAMANHO := 10
      SX3->X3_ORDEM   := "11"
      SX3->X3_FOLDER  := "1"
      If !("SWB"$cAlias)
         lSX3	:= .T.
         cAlias  += "SWB"+"/"
         aAdd(aArqUpd,"SWB")
      EndIf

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
   
   //***

End Sequence

Return cTexto

Static Function AtuNatureza()
Local i, cTexto := ""
//            Código Descricao
aNatureza := {{"SLD","Controle de Saldo"},;
              {"101","Disponibilidades L 11.371/2006"},;
              {"102","Disponibilidades - cambio simultaneo"},;
              {"103","Rendimentos recebidos no exterior"},;
              {"104","Transferencias de outras IF"},;
              {"105","Outras origens"},;
              {"201","Aplicacoes financeiras"},;
              {"202","Investimentos"},;
              {"203","Emprestimos"},;
              {"204","Aquisicao de bens"},;
              {"205","Aquisicao de servicos"},;
              {"206","Remuneracao de direitos"},;
              {"207","Transferencias para outras IF"},;
              {"208","Internacao de disponibilidades"},;
              {"209","Outras aplicacoes"}}

For i:= 1 To Len(aNatureza)
   If !EYQ->(dbSeek(xFilial("EYQ")+aNatureza[i][1]))
      EYQ->(RecLock("EYQ",.T.))
      EYQ->EYQ_COD := aNatureza[i][1]
      EYQ->EYQ_DESC := aNatureza[i][2]
      EYQ->EYQ_TIPMOV := if(aNatureza[i][1]<>"SLD",Left(aNatureza[i][1],1),"1")
      EYQ->EYQ_DEREX := if(aNatureza[i][1]<>"SLD","1","2")
      cTexto += "A natureza '"+aNatureza[i][1]+"' foi incluída."+CHR(13)+CHR(10)
  EndIf
Next

Return cTexto

Static Function AtuEvento()
Local cTexto := ""

   If !EC6->(DbSeek(xFilial()+AvKey("EXPORT", "EC6_TPMODU"+"750"))) 
      EC6->(RecLock("EC6", .T.))
      EC6->EC6_FILIAL := xFilial("EC6")
      EC6->EC6_TPMODU := "EXPORT"
      EC6->EC6_ID_CAM := "750"
      EC6->EC6_DESC   := "TRANSF. P/ EXTERIOR "
      EC6->EC6_RECDES := "2"
      EC6->EC6_NATURE := "102"
      EC6->(MsUnlock())
      cTexto += "O evento contábil '750' foi incluído na tabela EC6." + CHR(13) + CHR(10)
   EndIf
   
   If !EC6->(DbSeek(xFilial()+AvKey("EXPORT", "EC6_TPMODU"+"751")))
      EC6->(RecLock("EC6", .T.))
      EC6->EC6_FILIAL := xFilial("EC6")
      EC6->EC6_TPMODU := "EXPORT"
      EC6->EC6_ID_CAM := "751"
      EC6->EC6_DESC   := "RECEBIMENTO"
      EC6->EC6_RECDES := "1"
      EC6->EC6_NATURE := "101"
      EC6->(MsUnlock())
      cTexto += "O evento contábil '751' foi incluído na tabela EC6." + CHR(13) + CHR(10)
   EndIf

Return cTexto

*---------------------------*
Static Function AtuMenuEEC()
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cRet       := ""
Local aNewMenu      := ""

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaeec" //Exportação

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      //cLine := StrTran(cLine,CHR(9),"")
      
      //cLine := StrTran(cLine,CHR(13),"")

      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)
   
   //*** Naturezas - Após a opção "Normas" do menu "Tabelas"
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Naturezas</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAD100</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EECAD100</Function>","<Function>EECAT180</Function>",aNewMenu,@cRet,"Naturezas")
   
   
   //*** Novas opções do menu 'Financeiro'
   //Câmbio III e IV - Após a opção "Câmbio" do menu "Financeiro"
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Cambio 3/4</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAF500</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EEQ</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>EXG</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EECAF500</Function>","<Function>EECAF200</Function>",aNewMenu,@cRet,"Cambio 3/4")

   //Movimentações - Após a opção "Câmbio III e IV" do menu "Financeiro"
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Movimentações</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAD101</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EYR</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>EYQ</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EECAD101</Function>","<Function>EECAF500</Function>",aNewMenu,@cRet,"Movimentações")

   //Internação de Recursos - Após a opção Movimentações
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,'<Title lang="pt">Internação de Recursos</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAD103</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EYV</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>EYR</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EECAD103</Function>","<Function>EECAD101</Function>",aNewMenu,@cRet,"Internação de Recursos")
   
   //Câmbio Simultâneo - Após a opção Internação de Recursos
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Câmbio Simultâneo</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAD104</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EYV</Tables>')
   AAdd(aNewMenu,TAB + '<Tables>EYR</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EECAD104</Function>","<Function>EECAD103</Function>",aNewMenu,@cRet,"Câmbio Simultâneo")

  //Follow up de recursos - Após a opção Câmbio Simultâneo
   aNewMenu := {}
   AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
   AAdd(aNewMenu,TAB + '<Title lang="pt">Follow-up de Recursos</Title>')
   AAdd(aNewMenu,TAB + '<Function>EECAD105</Function>')
   AAdd(aNewMenu,TAB + '<Type>1</Type>')
   AAdd(aNewMenu,TAB + '<Tables>EYR</Tables>')
   AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
   AAdd(aNewMenu,TAB + '<Module>29</Module>')
   AAdd(aNewMenu,TA2+'</MenuItem>')
   
   AddMenu(@aMenu,"<Function>EECAD105</Function>","<Function>EECAD104</Function>",aNewMenu,@cRet,"Follow-up de Recursos")

   //***
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaeec atualizado." + ENTER
EndIf

Return cRet

*----------------------------------------*
Static Function LerLinha(hFile,cVar,nSize)
*----------------------------------------*
Local cBuffer := ""
Local cAux    := ""

Local nBytes  := BLOCK_READ
Local nEndLine:= 0
Local nPos    := 0

Begin Sequence
   
   While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
      IF nBytes > (nSize-nPos)
         nBytes := (nSize-nPos)
      Endif
      cBuffer := Space(nBytes)
      fRead(hFile,@cBuffer,nBytes)
      cAux += cBuffer
   Enddo
   
   IF nPos < nSize
      nVolta := (Len(cAux)+1) - nEndLine
      nVolta -= 2
      fSeek(hFile,-nVolta,1)
      cVar := Substr(cAux,1,nEndLine-1)
   ELSE
      cVar := cAux
   ENDIF
   
End Sequence

Return Len(cVar)+2 // +2 por causa do CRLF

Static Function AtuPergunte()
Local cRet := ""

If !SX1->(DbSeek("EECAD5"))
   RecLock("SX1", .T.)
   SX1->X1_GRUPO   := "EECAD5"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Data Inicial"
   SX1->X1_VARIAVL := "MV_CH1"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "MV_PAR01"
   SX1->(MsUnlock())

   RecLock("SX1", .T.)
   SX1->X1_GRUPO   := "EECAD5"
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Data Final"
   SX1->X1_VARIAVL := "MV_CH2"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "MV_PAR02"
   SX1->(MsUnlock())
   
   cRet += "O pergunte EECAD105 foi atualizado."
EndIf

Return cRet

*-----------------------------------*
Static Function UPDSX601()
*-----------------------------------*
Local aSX6           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX6	         := .F.
Local cTexto         := ''
Local cAlias         := '' 

Begin Sequence
   aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
               "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

   //Criacao de novo parâmetro no dicionário SX6
   aadd(aSX6,{	Space(2),; 			//Filial
		"MV_AVG0144",;	    //Variavel
		"L",;				//Tipo
		"Habilita os tratamentos da nova legislação cambial",;
		"",;
		"",;
		"",;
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
   
   aadd(aSX6,{	Space(2),; 			//Filial   // By JPP - 24/10/2007 - 16:40
		"MV_AVG0145",;	    //Variavel
		"C",;				//Tipo
		"Código de natureza padrão para internação de recur",;
		"",;
		"",;
		"sos do exterior.                              ",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"208",;
		"208",;
		"208",;
		"S",;
		"N"})
   
   ProcRegua(Len(aSX6))

   dbSelectArea("SX6")
   SX6->(dbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !dbSeek(aSX6[i,1]+aSX6[i,2])
		  	lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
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
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+NL
   EndIf

End Sequence

Return cTexto

*******************************
Static Function AtuNatEventos()
*******************************
Local i, cText := ""
EC6->(dbSetOrder(1))

//Array de eventos com sua respectiva natureza.
aEventos := {{"EXPORT","101","101"},; //Invoice Exportação
             {"EXPORT","605","101"},; //Adiantamento
             {"EXPORT","602","101"},; //Pagamento Antecipado
             {"IMPORT","101","204"} } //Invoice Importação

For i:=1 To Len(aEventos)
   If EC6->(dbSeek(xFilial("EC6")+AvKey(aEventos[i][1], "EC6_TPMODU")+aEventos[i][2]) .AND. Empty(EC6_NATURE))
      EC6->(RecLock("EC6", .F.))
      EC6->EC6_NATURE := aEventos[i][3]
      EC6->(MsUnlock())
      cText += "Natureza das movimentações do evento contábil '"+aEventos[i][2]+"' atualizada na tabela EC6." + CHR(13) + CHR(10)
   EndIf
Next

Return cText

*=====================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr)
*=====================================================================*
Local nPos, i

Begin Sequence

   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      If nPos > 0
         While nPos <= Len(aMenu) .And. !("</MENUITEM>" $ Upper(aMenu[nPos]))
            ++nPos
         EndDo
         For i := 1 To Len(aNewMenu)
            aAdd(aMenu, Nil)
            aIns(aMenu, nPos+i)
            aMenu[nPos+i] := aNewMenu[i]
         Next
      Else
         cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
         cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
      EndIf
   EndIf

End Sequence

Return 
