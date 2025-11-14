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
Funcao      : UI047187
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização de dicionário para controle de alçadas
Autor       : Eduardo C. Romanini
Data/Hora   : 26/02/2007 - 13:53
Revisao     : 
Obs.        :
*/
User Function UI047187() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 //"Correção do X2_UNICO da tabela EES".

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
       On Init If(lHistorico,(AtuMenu(),(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.)) , Final("Atualização efetuada!")),oMainWnd:End())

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
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 IncProc("Analisando Dicionario de Dados...")
			 cTexto += EECAtuSX3()
			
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
Funcao      : EECAtuSx3
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
Revisao     :
Obs.        :
*/

Static Function EECAtuSX3()
Local aSX3           := {}
Local aSX7           := {}
Local aSX3Estrut     := {}
Local aSX7Estrut     := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local lSX7	         := .F.
Local cTexto         := ''
Local cAlias         := '' 
Local cReserv        := ''
Local cUsado         := '' 
Local nI
Local cOrdemSAK
Local cOrdemSC7
Local cOrdemSW2
Local cOrdemSY1
Local nOrdem

Begin Sequence
   aSX3Estrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
         	      "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                  "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
        	      "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

   dbSelectArea("SX3") // Pega o X3_RESERV e X3_USADO de um campo padrão
   SX3->(DbSetOrder(2))     
   If SX3->(MsSeek("EE1_TIPREL")) //Este é um campo não usado
      For nI := 1 To SX3->(FCount())
	      If "X3_RESERV" $ SX3->(FieldName(nI))
		     cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		  EndIf
	      If "X3_USADO"  $ SX3->(FieldName(nI))
		     cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	      EndIf
      Next
   EndIf
   
   SX3->(DbSetOrder(1))     
   If SX3->(AvSeekLast("SAK"))
      cOrdemSAK := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SC7"))
      cOrdemSC7 := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SW2"))
      cOrdemSW2 := SX3->X3_ORDEM
   EndIf

   If SX3->(AvSeekLast("SY1"))
      cOrdemSY1 := SX3->X3_ORDEM
   EndIf
   

   nOrdem := Hex2Dec(cOrdemSAK)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SAK",;	                               //ARQUIVO
              Alltrim(nOrdem),;        	               //ORDEM
			  "AK_MOEDA",;				               //CAMPO
			  "N",;			                           //TIPO
		      1,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Moeda",;                                //TITULO
			  "Moeda",;	                               //TITULO SPA
			  "Moeda",;		                           //TITULO ENG
			  "Moeda do Limite",;                      //DESCRICAO
			  "Moeda do Limite",;                      //DESCRICAO SPA
			  "Moeda do Limite",;	                   //DESCRICAO ENG
			  "@E 9",;					               //PICTURE
			  "M->AK_MOEDA < 6",;					   //VALID
			  cUsado,;					               //USADO
			  "1",;						               //RELACAO
			  "",;						               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "S",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "",;						               //VISUAL
			  "",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "cModulo <> "+CHR(34)+"EIC"+CHR(34) ,;   //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME

   nOrdem := Hex2Dec(cOrdemSW2)
   nOrdem += 2
   nOrdem := Dec2Hex(nOrdem)  
   Aadd(aSX3,{"SAK",;	                               //ARQUIVO
              Alltrim(nOrdem),;                        //ORDEM
			  "AK_MOE_EIC",;				           //CAMPO
			  "C",;			                           //TIPO
		      3,;			                           //TAMANHO
			  0,;							           //DECIMAL
			  "Moeda",;                                //TITULO
			  "Moeda",;	                               //TITULO SPA
			  "Moeda",;		                           //TITULO ENG
			  "Moeda",;                                //DESCRICAO
			  "Moeda",;                                //DESCRICAO SPA
			  "Moeda",;	                               //DESCRICAO ENG
			  "@!",;	 				               //PICTURE
			  "ExistCpo("+CHR(34)+"SYF"+CHR(34)+",M->AK_MOE_EIC)",;  //VALID
			  cUsado,;					               //USADO
			  "",;              			           //RELACAO
			  "SYF",;    				               //F3
			  1,;						               //NIVEL
			  cReserv,;					               //RESERV
			  "",;						               //CHECK
			  "S",;						               //TRIGGER
			  "S",;					 	               //PROPRI
			  "N",;						               //BROWSE
			  "",;						               //VISUAL
			  "",;						               //CONTEXT
			  "",;					 	               //OBRIGAT
			  "",;						               //VLDUSER
			  "",;						               //CBOX
			  "",;						               //CBOX SPA
			  "",;						               //CBOX ENG
			  "",;						               //PICTVAR
			  "",;                                     //WHEN
			  "",;						               //INIBRW
			  "",;	                				   //SXG
			  "",;						               //FOLDER			
			  "N"})					 	               //PYME
   
   nOrdem := Hex2Dec(cOrdemSC7)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SC7",;	                                            //ARQUIVO
              Alltrim(nOrdem),;        	                //ORDEM
			  "C7_PO_EIC",;				                            //CAMPO
			  "C",;			                                        //TIPO
		      15,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Num. PO",;                                           //TITULO
			  "Num. PO",;	                                        //TITULO SPA
			  "Num. PO",;		                                    //TITULO ENG
			  "Num. PO EIC",;                                       //DESCRICAO
			  "Num. PO EIC",;                                       //DESCRICAO SPA
			  "Num. PO EIC",;	                                    //DESCRICAO ENG
			  "@!",;	 				                            //PICTURE
			  "",;                                                  //VALID
			  cUsado,;					                            //USADO
			  "",;                 		                            //RELACAO
			  "",;    				                                //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME

   nOrdem := Hex2Dec(cOrdemSW2)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SW2",;	                                            //ARQUIVO
              Alltrim(nOrdem),;	                                    //ORDEM
			  "W2_CONAPRO",;				                        //CAMPO
			  "C",;			                                        //TIPO
		      1,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Controle Ap.",;                                      //TITULO
			  "Controle Ap.",;	                                    //TITULO SPA
			  "Controle Ap.",;		                                //TITULO ENG
			  "Controle de Aprovação.",;                            //DESCRICAO
			  "Controle de Aprovação",;                             //DESCRICAO SPA
			  "Controle de Aprovação",;	                            //DESCRICAO ENG
			  "!",;	 				                                //PICTURE
			  "",;                                                  //VALID
			  cUsado,;					                            //USADO
			  "",;		                            //RELACAO
			  "",;    				                                //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "V",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME

   nOrdem := Hex2Dec(cOrdemSY1)
   nOrdem += 1
   nOrdem := Dec2Hex(nOrdem)
   Aadd(aSX3,{"SY1",;	                                            //ARQUIVO
              Alltrim(nOrdem),;                                     //ORDEM
			  "Y1_GRAPROV",;				                        //CAMPO
			  "C",;			                                        //TIPO
		      6,;			                                        //TAMANHO
			  0,;							                        //DECIMAL
			  "Grupo Aprov.",;                                      //TITULO
			  "Grupo Aprov.",;	                                    //TITULO SPA
			  "Grupo Aprov.",;		                                //TITULO ENG
			  "Grupo de Aprovação.",;                               //DESCRICAO
			  "Grupo de Aprovação",;                                //DESCRICAO SPA
			  "Grupo de Aprovação",;	                            //DESCRICAO ENG
			  "@!",;	 				                            //PICTURE
			  "ExistCpo("+CHR(34)+"SAL"+CHR(34)+",M->Y1_GRAPROV)",;  //VALID
			  cUsado,;					                            //USADO
			  "",;						                            //RELACAO
			  "SAL",;    				                            //F3
			  1,;						                            //NIVEL
			  cReserv,;					                            //RESERV
			  "",;						                            //CHECK
			  "",;						                            //TRIGGER
			  "S",;					 	                            //PROPRI
			  "N",;						                            //BROWSE
			  "",;						                            //VISUAL
			  "",;						                            //CONTEXT
			  "",;					 	                            //OBRIGAT
			  "",;						                            //VLDUSER
			  "",;						                            //CBOX
			  "",;						                            //CBOX SPA
			  "",;						                            //CBOX ENG
			  "",;						                            //PICTVAR
			  "",;                                                  //WHEN
			  "",;						                            //INIBRW
			  "",;	                				                //SXG
			  "",;						                            //FOLDER			
			  "N"})					 	                            //PYME
   
   
   aSX7Estrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE",;
         	      "X7_CONDIC","X7_PROPRI"}


   Aadd(aSX7,{"AK_MOEDA",;                             //CAMPO
              "001",;		            			   //SEQUENCIA
			  "M->AK_MOE_EIC:=IF(M->AK_MOEDA>0,SYF->YF_MOEDA, SPACE(LEN(SYF->YF_MOEDA)))",; //REGRA
			  "AK_MOE_EIC",;		                   //CONTRA-DOMINIO
		      "P",;			                           //TIPO
			  "S",;							           //SEEK
			  "SYF",;                                  //ALIAS
			  1,;	                                   //ORDEM
			  "xFilial("+CHR(34)+"SYF"+CHR(34)+")+&("+CHR(34)+"MV_SIMB"+CHR(34)+"STR(M->AK_MOEDA,1))",; //CHAVE
			  "M->AK_MOEDA > 0",;                      //CONDIÇÂO
			  "S"})                                    //PROPRI
              
   Aadd(aSX7,{"AK_MOE_EIC",;                           //CAMPO
              "001",;		            			   //SEQUENCIA
			  "M->AK_MOEDA:=SYF->YF_MOEFAT",;          //REGRA
			  "AK_MOEDA",;		                       //CONTRA-DOMINIO
		      "P",;			                           //TIPO
			  "N",;							           //SEEK
			  "",;                                     //ALIAS
			  0,;	                                   //ORDEM
			  "",;                                     //CHAVE
			  "",;                                     //CONDIÇÂO
			  "S"})                                     //PROPRI
   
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
   
   ProcRegua(Len(aSX7))

   SX7->(DbSetOrder(1))	

   For i:= 1 To Len(aSX7)
       If !Empty(aSX7[i][1])
		  If !SX7->(dbSeek(aSX7[i,1]))
		     lSX7	:= .T.
			 RecLock("SX7",.T.)
			 For j:=1 To Len(aSX7[i])
				 If FieldPos(aSX7Estrut[j])>0 .And. aSX7[i,j] != NIL
					FieldPut(FieldPos(aSX7Estrut[j]),aSX7[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
		 	 IncProc("Atualizando Dicionario de Gatilhos...") //
		  Endif
	   EndIf
   Next i

   If lSX3
      cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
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
                   
*---------------------------------------------*
/*
Funcao     : MenuREDSE()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Altera a Descrição das Opções de Prorrogação de RE e DSE no Menu
Autor      : Eduardo C. Romanini
Data/Hora  : 09/12/06
Obs.       :
*/
*------------------------*
Static Function AtuMenu()
*------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0

Private cNroModulo := ""
Private aModulos   := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo    := ""
Private cFile      := ""

Begin Sequence
   
   /*
      Seleciona o Módulo a ser alterado 
   */
   //cModulo := aModulos[1] //Exportação
   cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   
   cNroModulo := NroModulo()
   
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

   nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "<FUNCTION>MATA095</FUNCTION>"})
   
   If nPos > 0
      MsgInfo("O Menu Já foi atualizado","Atenção")
      Break
   EndIf
   
   nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == "</MENU>"})
   
   aItemMenu := {TAB3+"<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">",;
                 TAB4+"<Title lang="+CHR(34)+"pt"+CHR(34)+">Aprovadores</Title>",;
                 TAB4+"<Title lang="+CHR(34)+"es"+CHR(34)+">Aprovadores</Title>",;
                 TAB4+"<Title lang="+CHR(34)+"en"+CHR(34)+">Aprovadores</Title>",;
                 TAB4+"<Function>MATA095</Function>",;
                 TAB4+"<Type>1</Type>",;
                 TAB4+"<Access>xxxxxxxxxx</Access>",;
                 TAB4+"<Module>"+cNroModulo+"</Module>",;
                 TAB3+"</MenuItem>",;
                 TAB3+"<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">",;
                 TAB4+"<Title lang="+CHR(34)+"pt"+CHR(34)+">Grupo de Aprovadores</Title>",;
                 TAB4+"<Title lang="+CHR(34)+"es"+CHR(34)+">Grupo de Aprovadores</Title>",;
                 TAB4+"<Title lang="+CHR(34)+"en"+CHR(34)+">Grupo de Aprovadores</Title>",;
                 TAB4+"<Function>MATA096</Function>",;
                 TAB4+"<Type>1</Type>",;
                 TAB4+"<Access>xxxxxxxxxx</Access>",;
                 TAB4+"<Module>"+cNroModulo+"</Module>",;
                 TAB3+"</MenuItem>"}
   
   If nPos > 0 
      For nInc:=1 to Len(aItemMenu)
         aAdd(aMenu,Nil)
         aIns(aMenu,nPos)
         aMenu[nPos] := aItemMenu[nInc]
         nPos ++
      Next
   EndIf 
  
   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile,"MENU_OLD.XNU")
   
   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   MsgInfo("Menu Atualizado","Aviso")
   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

Return Nil           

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

/*
Funcao     : NroModulo()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Seleciona o Número do Módulo.
Autor      : Eduardo C. Romanini
Data/Hora  : 09/12/06
Obs.       :
*/          
*-------------------------*
Static Function NroModulo()
*-------------------------*
Local cNro := ""                          

Do Case
      Case cModulo == aModulos[1] //Exportação
           cNro  := "29"

      Case cModulo == aModulos[2] //Importação
           cNro  := "17"

      Case cModulo == aModulos[3] //Drawback
           cNro  := "50"

      Case cModulo == aModulos[4] //Financiamento
           cNro  := "30"
     
      Case cModulo == aModulos[1] //Contábil 
           cNro  := "31"
  
   End Case

Return cNro