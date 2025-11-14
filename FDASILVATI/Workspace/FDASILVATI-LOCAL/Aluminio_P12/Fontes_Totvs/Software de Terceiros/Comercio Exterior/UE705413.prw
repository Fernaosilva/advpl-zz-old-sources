#INCLUDE "Protheus.ch"
#include "EEC.CH"
#include "EECRDM.CH"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB2 CHR(9)+CHR(9)
#define TAB3 CHR(9)+CHR(9)+CHR(9)
#define TAB4 CHR(9)+CHR(9)+CHR(9)+CHR(9)
/*
Funcao      : UE705413
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização de dicionário
Autor       : Eduardo C. Romanini
Data/Hora   : 29/05/2007
Revisao     :
Obs.        : SVG - Compatibilizado P10 - 17/07/08
*/
User Function UE705413() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 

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
       On Init If(lHistorico,((Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.)) , Final("Atualização efetuada!")),oMainWnd:End())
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
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

Private NL := CHR(13) + CHR(10)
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
			 cTexto += Replicate("-",128)+NL
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+NL
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 
			 cTextAux := ""
    	     cTextAux += AtuSX3()
    	     cTextAux += AtuSX7()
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
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +NL
				 EndIf
			 Next nX		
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
Funcao      : AtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
Revisao     :
Obs.        :
*/

Static Function AtuSX3()
Local aSX3           := {}
Local aSX3Estrut     := {}
Local i              := 0
Local j              := 0
Local nI             := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 

Begin Sequence
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
         	      "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	      "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEU_DESPES"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "20",;                  	               //ORDEM
			  "EEU_CODAGE",;			               //CAMPO
			  "C",;			                           //TIPO
		      3,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Codigo",;                               //TITULO
			  "Codigo",;	                           //TITULO SPA
			  "Codigo",;		                       //TITULO ENG
			  "Codigo Agente",;                        //DESCRICAO
			  "Codigo Agente",;                        //DESCRICAO SPA
			  "Codigo Agente",;	                       //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio() .And. ExistCpo("+CHR(34)+"SY5"+CHR(34)+") .And. NU400CpoValid("+CHR(34)+"EEU_CODAGE"+CHR(34)+")",;//VALID
			  cUsado,;					               //USADO
			  "",;						               //RELACAO
			  "Y5B",;	 				               //F3
			  1,;						               //NIVEL
			  cReserv,;					        	   //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "A",;						               //VISUAL
			  "R",;						               //CONTEXT
			  "S",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME


   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EEU_DOCTO"))
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "21",;                  	               //ORDEM
			  "EEU_TIPOAG",;			               //CAMPO
			  "C",;			                           //TIPO
		      25,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Classif.",;                             //TITULO
			  "Classif.",;	                           //TITULO SPA
			  "Classif.",;		                       //TITULO ENG
			  "Relacao com Pedido",;                   //DESCRICAO
			  "Relacao com Pedido",;                   //DESCRICAO SPA
			  "Relacao com Pedido",;                   //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio()",;                           //VALID
			  cUsado,;					               //USADO
			  "",;						               //RELACAO
			  "",;      				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "A",;						               //VISUAL
			  "R",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME

   Aadd(aSX3,{"EEU",;	                               //ARQUIVO
              "22",;                  	               //ORDEM
			  "EEU_NOME",;				               //CAMPO
			  "C",;			                           //TIPO
		      40,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Descricao",;                            //TITULO
			  "Descricao",;	                           //TITULO SPA
			  "Descricao",;		                       //TITULO ENG
			  "Descricao",;			                   //DESCRICAO
			  "Descricao",;			                   //DESCRICAO SPA
			  "Descricao",;			                   //DESCRICAO ENG
			  "@!",; 					               //PICTURE
			  "NaoVazio()",;                           //VALID
			  cUsado,;					               //USADO
			  "Posicione("+CHR(34)+"SY5"+CHR(34)+",1,xFilial("+CHR(34)+"SY5"+CHR(34)+")+M->EEU_CODAGE,"+CHR(34)+"Y5_NOME"+CHR(34)+")",;	//RELACAO
			  "",;      				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "",;						               //TRIGGER
			  "",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "V",;						               //VISUAL
			  "V",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;									   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME
   
   ProcRegua(Len(aSX3))

   SX3->(DbSetOrder(2))	

   For i:= 1 To Len(aSX3)
       If !Empty(aSX3[i][1])
		  If !dbSeek(aSX3[i,3])
		     lSX3	:= .T.
			 If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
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
		 	 IncProc("Atualizando Dicionario de Dados...") //
		  Endif
	   EndIf
   Next i
   
   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+NL
   EndIf

End Sequence

Return cTexto
/*
Funcao      : AtuSx7
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx7 - Gatilhos
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 12/02/2008 - 16:05
Revisao     :
Obs.        :
*/
*------------------------*
Static Function AtuSX7()
*------------------------*
Local cTexto         := ''

Begin Sequence                  

   SX7->( DBSetOrder(1) )

   If !SX7->( DBSeek("EEU_CODAGE"+"001") )
      RecLock("SX7",.T.)
      SX7->X7_CAMPO   := "EEU_CODAGE"
      SX7->X7_SEQUENC := "001"
      SX7->X7_REGRA   := "SY5->Y5_TIPOAGE"
      SX7->X7_CDOMIN  := "EEU_TIPOAG"
      SX7->X7_TIPO    := "P"
      SX7->X7_SEEK    := "S"
      SX7->X7_ALIAS   := "SY5"
      SX7->X7_ORDEM   := 1
      SX7->X7_CHAVE   := "xFilial('SY5')+M->EEU_CODAGE"
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI  := "S"
      SX7->( MSUnLock() )
      cTexto += "Gatilho do campo EEU_CODAGE sequência 001 foi incluído com sucesso."+NL
   EndIf

   If !SX7->( DBSeek("EEU_CODAGE"+"002") )
      RecLock("SX7",.T.)
      SX7->X7_CAMPO   := "EEU_CODAGE"
      SX7->X7_SEQUENC := "002"
      SX7->X7_REGRA   := "SY5->Y5_NOME"
      SX7->X7_CDOMIN  := "EEU_NOME"
      SX7->X7_TIPO    := "P"
      SX7->X7_SEEK    := "S"
      SX7->X7_ALIAS   := "SY5"
      SX7->X7_ORDEM   := 1
      SX7->X7_CHAVE   := "xFilial('SY5')+M->EEU_CODAGE"
      SX7->X7_CONDIC  := ""
      SX7->X7_PROPRI  := "S"
      SX7->( MSUnLock() )
      cTexto += "Gatilho do campo EEU_CODAGE sequência 002 foi incluído com sucesso."+NL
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
