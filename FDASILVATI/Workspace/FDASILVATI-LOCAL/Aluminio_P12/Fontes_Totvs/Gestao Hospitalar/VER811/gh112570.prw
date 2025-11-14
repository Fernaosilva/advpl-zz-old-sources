#INCLUDE "protheus.ch"

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH112570  ≥ Autor ≥                       ≥ Data ≥ 17/10/06 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Programa Atualizador do BOPS 112570                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
User Function GH112570()
 Local lRet   := .F.
 cArqEmp 					:= "SigaMat.Emp"
 __cInterNet 	:= Nil
 
 Private cMessage
 Private aArqUpd	 := {}
 Private aREOPEN	 := {}
 Private oMainWnd
 Private nModulo 	:= 51 // modulo SIGAHSP
 
 Set Dele On
 
 lHistorico 	:= MsgYesNo("Deseja efetuar a atualizaÁ„o do Dicion·rio? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicion·rios e da Base de Dados antes da atualizaÁ„o para eventuais falhas de atualizaÁ„o !", "AtenÁ„o")
 lEmpenho				:= .F.
 lAtuMnu					:= .F.
 
 DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "AtualizaÁ„o do Dicion·rio"
 
 ACTIVATE WINDOW oMainWnd 	ON INIT If(	lHistorico,(Processa({|lEnd| ProcATU(@lEnd)},"Processando","Aguarde , processando preparaÁ„o dos arquivos",.F.) , IIF(lRet, Final("AtualizaÁ„o efetuada!"), oMainWnd:End())), oMainWnd:End())/*Final("AtualizaÁ„o efetuada!")),oMainWnd:End())*/
 
Return()
 
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥17/10/06  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU(lEnd)
 Local cTexto    	:= ""
 Local cFile     	:= ""
 Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
 Local nRecno    	:= 0
 Local nI        	:= 0
 Local nX        	:= 0
 Local aRecnoSM0 	:= {}
 Local lOpen     	:= .F.
 
 ProcRegua(1)
 IncProc("Verificando integridade dos dicion·rios....")
 If ( lOpen := MyOpenSm0Ex() )
 
 	DbSelectArea("SM0")
 	dbGotop()
 	While !Eof()
   		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
 			aAdd(aRecnoSM0,{Recno(),M0_CODIGO})
 		EndIf			
 		dbSkip()
 	EndDo	
 
 	If lOpen
 		For nI := 1 To Len(aRecnoSM0)
 			SM0->(dbGoto(aRecnoSM0[nI,1]))
 			RpcSetType(2)
 			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
  		nModulo := 51 // modulo SIGAHSP
 			lMsFinalAuto := .F.
 			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
 			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
 
 			ProcRegua(8)
 
 			Begin Transaction
 
 			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 			//≥Atualiza o dicionario de perguntas.≥
 			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 			IncProc("Analisando Dicionario de Perguntas...")
 			cTexto += GeraSX1()
 			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 			//≥Atualiza o dicionario de arquivos.≥
 			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 			IncProc("Analisando Dicionario de Arquivos...")
 			cTexto += GeraSX2()
 			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 			//≥Atualiza o dicionario de dados.≥
 			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 			IncProc("Analisando Dicion·rio de Dados...")
 			cTexto += GeraSX3()
 			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 			//≥Atualiza os parametros.        ≥
 			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 			IncProc("Analisando ParamÍtros...")
  		cTexto += GeraSX6()
 			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 			//≥Atualiza os indices.≥
 			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 			IncProc("Analisando arquivos de Ìndices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
 			cTexto += GeraSIX()
 
 			End Transaction
 	
 			__SetX31Mode(.F.)
 			For nX := 1 To Len(aArqUpd)
 				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
 				If Select(aArqUpd[nx])>0
 					DbSelectArea(aArqUpd[nx])
 					dbCloseArea()
 				EndIf
 				X31UpdTable(aArqUpd[nx])
 				If __GetX31Error()
 					Alert(__GetX31Trace())
	 				Aviso("AtenÁ„o!","Ocorreu um erro desconhecido durante a atualizaÁ„o da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicion·rio e da tabela.",{"Continuar"},2)
	 				cTexto += "Ocorreu um erro desconhecido durante a atualizaÁ„o da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
	 			EndIf
	 			DbSelectArea(aArqUpd[nx])
	 		Next nX		
  
	 		RpcClearEnv()
	 		If !( lOpen := MyOpenSm0Ex() )
	 			Exit
	 	 EndIf
	 	Next nI
	 	
	 	If lOpen
	 		
	 		cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
	 		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
	 		
	 		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
	 		DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
	 			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	 			oMemo:bRClicked := {||AllwaysTrue()}
	 			oMemo:oFont:=oFont
	 			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	 			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	 		ACTIVATE MSDIALOG oDlg CENTER
	 
	 	EndIf
	 EndIf
 EndIf 	

Return(.T.)

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MyOpenSM0Ex()
 Local lOpen := .F.
 Local nLoop := 0
 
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
 	Aviso( "AtenÁ„o !", "N„o foi possÌvel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
 EndIf
 
Return(lOpen)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX1  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX1()
 Local aArea 			:= GetArea()
 Local aRegs 			:= {}
 Local i	  					:= 0
 Local j     			:= 0
 Local lInclui		:= .T.
 Local cTexto   := ''
 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grupo HSPR09                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 cPerg 									:= PadR("HSPR09", 6)
 aRegs 									:= {}
 aAdd(aRegs,{cPerg,"01","Tipo ?                        ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Atendimento    ","               ","               ","                                                            ","               ","Lote           ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"02","Do  Plano ?                   ","                              ","                              ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"03","Ate Plano ?                   ","                              ","                              ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"04","Da  Data Atendimento ?        ","                              ","                              ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"05","Ate Data Atendimento ?        ","                              ","                              ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"06","Faturados ?                   ","                              ","                              ","MV_CH6","N",01,00,02,"C","                                                            ","mv_par06       ","Sim            ","               ","               ","                                                            ","               ","Nao            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"07","Do  Lote ?                    ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"08","Ate Lote ?                    ","                              ","                              ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"09","Tipo do Item ?                ","                              ","                              ","MV_CH9","N",01,00,02,"C","                                                            ","mv_par09       ","Procedimento   ","               ","               ","                                                            ","               ","Especialidade  ","               ","               ","                                                            ","               ","Grupo Procedim.","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"10","Do  Procedimento ?            ","                              ","                              ","MV_CHA","C",09,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"11","Ate Procedimento ?            ","                              ","                              ","MV_CHB","C",09,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"12","Da  Especialidade ?           ","                              ","                              ","MV_CHC","C",02,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"13","Ate Especialidade ?           ","                              ","                              ","MV_CHD","C",02,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"14","Relatorio ?                   ","                              ","                              ","MV_CHE","N",01,00,01,"C","                                                            ","mv_par14       ","Analitico      ","               ","               ","                                                            ","               ","Sintetico      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"15","Do  Grupo Procedto?           ","                              ","                              ","MV_CHF","C",04,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"16","Ate Grupo Procedto?           ","                              ","                              ","MV_CHG","C",04,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})

 DbSelectArea("SX1")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)
  lInclui := !DbSeek(cPerg + aRegs[i,2])
  RecLock("SX1", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 
  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
 Next

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grupo HSPP01                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 cPerg 									:= PadR("HSPP01", 6)
 aRegs 									:= {}
 aAdd(aRegs,{cPerg,"01","Plano ?                       ","                              ","                              ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"02","Do  Lote ?                    ","                              ","                              ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"03","Ate Lote ?                    ","                              ","                              ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"04","Tipo ?                        ","                              ","                              ","MV_CH4","N",01,00,01,"C","                                                            ","mv_par04       ","Procedimento   ","               ","               ","                                                            ","               ","Especialidade  ","               ","               ","                                                            ","               ","Grupo Procedim.","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"05","Do  Procedimento ?            ","                              ","                              ","MV_CH5","C",09,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"06","Ate Procedimento ?            ","                              ","                              ","MV_CH6","C",09,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"07","Da  Especialidade ?           ","                              ","                              ","MV_CH7","C",02,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"08","Ate Especialidade ?           ","                              ","                              ","MV_CH8","C",02,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"09","Do  Grupo Procedimento ?      ","                              ","                              ","MV_CH9","C",09,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"10","Ate Grupo Procedimento ?      ","                              ","                              ","MV_CHA","C",09,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
                      
 DbSelectArea("SX1")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)
  lInclui := !DbSeek(cPerg + aRegs[i,2])
  RecLock("SX1", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 
  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
 Next

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grupo HSPA18: Cria Pergunta 15   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 cPerg 									:= PadR("HSPA18", 6)
 aRegs 									:= {}
 aAdd(aRegs,{cPerg,"15","Teto Orcamentario ?           ","Teto Orcamentario ?           ","Teto Orcamentario ?           ","MV_CHF","N",01,00,01,"C","                                                            ","mv_par15       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Nao            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
 
 DbSelectArea("SX1")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)
  lInclui := !DbSeek(cPerg + aRegs[i,2])
  RecLock("SX1", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 
  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
 Next
 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grupo HSA18A                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 cPerg 									:= PadR("HSA18A", 6)
 aRegs 									:= {}
 aAdd(aRegs,{cPerg,"01","Do  Procedimento ?            ","                              ","                              ","MV_CH1","C",09,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"02","Ate Procedimento ?            ","                              ","                              ","MV_CH2","C",09,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"03","Da  Especialidade ?           ","                              ","                              ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"04","Ate Especialidade ?           ","                              ","                              ","MV_CH4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"05","Do  Grupo Procedto?           ","                              ","                              ","MV_CH5","C",04,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
 aAdd(aRegs,{cPerg,"06","Ate Grupo Procedto?           ","                              ","                              ","MV_CH6","C",04,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})

 DbSelectArea("SX1")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)
  lInclui := !DbSeek(cPerg + aRegs[i,2])
  RecLock("SX1", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 
  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
 Next
 RestArea(aArea)
 

Return('SX1: ' + cTexto  + CHR(13) + CHR(10))

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX2  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSX2()
 Local aArea 			:= GetArea()
 Local i      		:= 0
 Local j      		:= 0
 Local aRegs  		:= {}
 Local cTexto 		:= ''
 Local lInclui		:= .F.
 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ GGK: Criacao                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 aRegs  := {}
 aAdd(aRegs,{"GGK","\system\                                ","GGK010  ","TETO ORCAMENTARIO X PLANO     ","TETO ORCAMENTARIO X PLANO     ","TETO ORCAMENTARIO X PLANO     ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})

 DbSelectArea("SX2")
 DbSetOrder(1)

 For i := 1 To Len(aRegs)

  DbSetOrder(1)
  lInclui := !MsSeek(aRegs[i, 1])

  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

  RecLock("SX2", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
   	 If allTrim(Field(j)) == "X2_ARQUIVO"
   		 aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	 EndIf
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i

 RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX3  ≥ Autor ≥                       ≥ Data ≥ 17/10/06 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSX3()
 Local aArea 			:= GetArea()
 Local i      		:= 0
 Local j      		:= 0
 Local aRegs  		:= {}
 Local cTexto 		:= ''
 Local lInclui := .F.
 Local cOrdem  := ''

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ GFR_ESPAIH: Exclusao             ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 DbSelectArea("SX3")
 DbSetOrder(1)
 If DbSeek("GFR" + "GFR_ESPAIH")
  ReckLock("SX3", .F.)
   DbDelete()
  MsUnLock()
 EndIF

 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ Corrige X3_F3 (para o SUS)        ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 aAdd(aRegs,{"GD7","51","GD7_CDAPRO","C",02,00,"Ativ.Profiss","Activ.Profes","Profess.Act.","Atividade Profissional   ","Actividad Profesional    ","Professional activity    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHD001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GD7","53","GD7_CODCID","C",08,00,"Codigo CID  ","Codigo CID  ","ICD code    ","Codigo CID               ","Codigo CID               ","ICD code                 ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHH001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GD7","55","GD7_CDGATE","C",02,00,"Grupo Atend.","Grupo Atenc.","Attend.Group","Grupo de Atendimento     ","Grupo de Atencion        ","Attendance group         ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH3001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GD7","57","GD7_CDTATE","C",02,00,"Tipo Atend. ","Tipo Atenc. ","Attend. Type","Tipo Atendimento         ","Tipo de Atencion         ","Attendance type          ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH4001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GE7","59","GE7_CDAPRO","C",02,00,"Ativ.Profiss","Activ.Profes","Profess.Act.","Atividade Profissional   ","Actividad Profesional    ","Professional activity    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHD001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GE7","61","GE7_CODCID","C",08,00,"Codigo CID  ","Codigo CID  ","ICD code    ","Codigo CID               ","Codigo CID               ","ICD code                 ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHH001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GE7","63","GE7_CDGATE","C",02,00,"Grupo Atend.","Grupo Atenc.","Attend.Group","Grupo de Atendimento     ","Grupo de Atencion        ","Attendance group         ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH3001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GE7","65","GE7_CDTATE","C",02,00,"Tipo Atend. ","Tipo Atenc. ","Attend. Type","Tipo Atendimento         ","Tipo de Atencion         ","Attendance type          ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH4001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GG7","59","GG7_CDAPRO","C",02,00,"Ativ.Profiss","Activ.Profes","Profess.Act.","Atividade Profissional   ","Actividad Profesional    ","Professional activity    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHD001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GG7","68","GG7_CODCID","C",08,00,"Codigo CID  ","Codigo CID  ","ICD code    ","Codigo CID               ","Codigo CID               ","ICD code                 ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHH001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GG7","63","GG7_CDGATE","C",02,00,"Grupo Atend.","Grupo Atenc.","Attend.Group","Grupo de Atendimento     ","Grupo de Atencion        ","Attendance group         ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH3001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GG7","65","GG7_CDTATE","C",02,00,"Tipo Atend. ","Tipo Atenc. ","Attend. Type","Tipo Atendimento         ","Tipo de Atencion         ","Attendance type          ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH4001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

/* DbSelectArea("SX3")
 DbSetOrder(1)

 For i := 1 To Len(aRegs)

  If(Ascan(aArqUpd, aRegs[i,1]) == 0)
  	aAdd(aArqUpd, aRegs[i,1])
  EndIf

  lInclui := !MsSeek(aRegs[i, 3])

  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

  RecLock("SX3", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
    	FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i
*/

 For i := 1 To Len(aRegs)
  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
  DbSetOrder(2)
  MsSeek(aRegs[i, 3])

  RecLock("SX3", .F.)
   If Substr(aRegs[i, 3], 5) == "CODCID"
    X3_F3 := "GHH001"
   ElseIf Substr(aRegs[i, 3], 5) == "CDAPRO"
    X3_F3 := "GHD001"  
   ElseIf Substr(aRegs[i, 3], 5) == "CDGATE"
    X3_F3 := "GHF001"  
   ElseIf Substr(aRegs[i, 3], 5) == "CDTATE"
    X3_F3 := "GHG001"  
   Endif
  MsUnlock()
 Next i

 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ GGK: campos da nova tabela criada ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 aRegs  		:= {}
 aAdd(aRegs,{"GGK","01","GGK_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial                   ","Sucursal                 ","Branch                   ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄà","                                                                                                                                ","      ",01,"ÑÄ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","02","GGK_CODCON","C",03,00,"Convenio    ","Convenio    ","Convenio    ","Codigo do Convenio       ","Codigo del  Convenio     ","Health Care Code         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","03","GGK_CODPLA","C",06,00,"Plano       ","Plan        ","Health plan ","Plano do Convenio        ","Plan del Convenio        ","Health Insurance Plan    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÉÄ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","04","GGK_ITEMTO","C",03,00,"Item        ","Item        ","Item        ","Item                     ","Item                     ","Item                     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," ","S","S","V","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","05","GGK_TPITEM","C",01,00,"Tipo        ","Tipo        ","Tipo        ","Tipo do Item do teto     ","Tipo do Item do teto     ","Tipo do Item do teto     ","@!                                           ","HS_VldA18('GGKT')                                                                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"ÉÄ"," "," ","S","S","A","R"," ","                                                                                                                                ","1=Procedimento;2=Especialidade;3=Grupo de Procedimento                                                                          ","1=Procedimento;2=Especialidade;3=Grupo de Procedimento                                                                          ","1=Procedimento;2=Especialidade;3=Grupo de Procedimento                                                                          ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","06","GGK_CDITEM","C",09,00,"Codigo      ","Codigo      ","Codigo      ","Codigo do Item do Teto   ","Codigo do Item do Teto   ","Codigo do Item do Teto   ","@!                                           ","HS_VldA18('GGKC')                                                                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GA7   ",01,"ÉÄ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","07","GGK_DSITEM","C",38,00,"Descricao   ","Descripcion ","Description ","Descricao do Item do Teto","Descricao do Item do Teto","Descricao do Item do Teto","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","HS_DescA18('GGK')                                                                                                               ","      ",01,"ÉÄ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","08","GGK_QTTETO","N",10,04,"Quant. Teto ","Quant. Teto ","Quant. Teto ","Quantid. do Item do Teto ","Quantid. do Item do Teto ","Quantid. do Item do Teto ","@E 99,999.9999                               ","HS_VldA18('GGKQ')                                                                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","0                                                                                                                               ","      ",01,"ÑÄ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","09","GGK_VLTETO","N",11,02,"Valor Teto  ","Valor Teto  ","Valor Teto  ","Valor do Item do Teto    ","Valor do Item do Teto    ","Valor do Item do Teto    ","@E 99999,999.99                              ","HS_VldA18('GGKV')                                                                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","0                                                                                                                               ","      ",01,"ÑÄ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GGK","10","GGK_LOGARQ","C",40,00,"Log Arquivo ","Log Archivo ","File Log    ","Log de Atualizac‰o do Arq","Log Actualizacion Archivo","File Log Update          ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","HS_LOGARQ()                                                                                                                     ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ GGK_IDAINI/ GHA_IDAFIN                       ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 aAdd(aRegs,{"GHA","04","GHA_IDAINI","N",03,00,"Idade Inic. ","Edad Inic.  ","Init. Age   ","Idade Inicial            ","Edad Inicial             ","Initial Age              ","@E 99                                        ","HS_VLDABP()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"§Ä"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 aAdd(aRegs,{"GHA","05","GHA_IDAFIN","N",03,00,"Idade Final ","Edad Final  ","Final Age   ","Idade Final              ","Edad Final               ","Final Age                ","@E 99                                        ","HS_VLDABP()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"•Ä"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ GGK_ESPFET: inclusao apos o campo GA7_TIPATO ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 DbSelectArea("SX3")
 DbSetOrder(2)
 DbSeek("GA7_TIPATO")
 cOrdem := Soma1(SX3->X3_ORDEM)
 aAdd(aRegs,{"GA7",cOrdem,"GA7_ESPFET","C",02,00,"Ctr.F.Etaria","Ctr.F.Etaria","Ctr.F.Etaria","Identifica ctr. fx.etaria","Identifica ctr. fx.etaria","Identifica ctr. fx.etaria","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","2","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "}) 

 DbSeek("GA7")
 While !Eof() .And. SX3->X3_ARQUIVO == "GA7"
	 If SX3->X3_ORDEM >= cOrdem
		 RecLock("SX3", .F.)
		 	SX3->X3_ORDEM := Soma1(SX3->X3_ORDEM)
		 MsUnlock()
	 EndIf
	 DbSkip()
 EndDo

 DbSelectArea("SX3")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)

  If(Ascan(aArqUpd, aRegs[i,1]) == 0)
  	aAdd(aArqUpd, aRegs[i,1])
  EndIf

  DbSetOrder(2)
  lInclui := !MsSeek(aRegs[i, 3])

  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

  RecLock("SX3", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
    	FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX6  ≥ Autor ≥ Luiz Gustavo Caloi    ≥ Data ≥ 17/10/06 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSX6()
 Local aArea 			:= GetArea()
 Local i      		:= 0
 Local j      		:= 0
 Local aRegs  		:= {}
 Local cTexto 		:= ''
 Local lInclui		:= .F.

 aAdd(aRegs,{"  ","MV_SSAUDTP","C","HSP-Tipo da Secretaria de Saude de destino das gui","HSP-Tipo da Secretaria de Saude de destino das gui","HSP-Tipo da Secretaria de Saude de destino das gui","as dos atendimentos SUS (E=Estadual, M=Municipal).","as dos atendimentos SUS (E=Estadual, M=Municipal).","as dos atendimentos SUS (E=Estadual, M=Municipal).","                                                  ","                                                  ","                                                  ","E                                                                                                                                                                                                                                                         ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","S","N"})
 aAdd(aRegs,{"  ","MV_SSAUDNM","C","HSP-Nome da Secretaria de Saude de destino das gui","HSP-Nome da Secretaria de Saude de destino das gui","HSP-Nome da Secretaria de Saude de destino das gui","as dos atendimentos SUS.                          ","as dos atendimentos SUS.                          ","as dos atendimentos SUS.                          ","                                                  ","                                                  ","                                                  ","E                                                                                                                                                                                                                                                         ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","S","N"})
 aAdd(aRegs,{"  ","MV_GGUIACD","C","HSP-Codigo do orgao gerador da guia.              ","HSP-Codigo do orgao gerador da guia.              ","HSP-Codigo do orgao gerador da guia.              ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","E                                                                                                                                                                                                                                                         ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","S","N"})
 
 DbSelectArea("SX6")
 DbSetOrder(1)

 For i := 1 To Len(aRegs)
 
  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
 
  DbSetOrder(1)
  lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])
 
  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
 
  RecLock("SX6", lInclui)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
     FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i

RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSIX  ≥ Autor ≥ Luiz Gustavo Caloi    ≥ Data ≥ 17/10/06 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeraSIX()
 Local aArea 			:= GetArea()
 Local i      		:= 0
 Local j      		:= 0
 Local aRegs  		:= {}
 Local cTexto 		:= ''

 DbSelectArea("SIX")
 DbSetOrder(1)

 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ Exclusao do indice 3 da GFR                  ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 If DbSeek("GFR3")
  RecLock("SIX", .F.)
   DbDelete()
  MsUnLock()
 EndIF
 
 //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
 //≥ Inclusao do indice 1 da GGK                  ≥
 //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
 aRegs  		:= {}
 aAdd(aRegs,{"GGK","1","GGK_FILIAL+GGK_CODPLA+GGK_ITEMTO                                                                                                                                ","Codigo                                                                ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

 DbSelectArea("SIX")
 DbSetOrder(1)
 For i := 1 To Len(aRegs)

  DbSetOrder(1)
  lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])

  cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
 
  RecLock("SIX", .F.)
   For j := 1 to FCount()
    If j <= Len(aRegs[i])
    	FieldPut(j,aRegs[i,j])
    Endif
   Next
  MsUnlock()
 Next i               

 RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))