#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ UPDVEI42 ≥ Autor ≥ Rafael Goncalves      ≥ Data ≥ 13/08/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Update p/ atualizar tabelas VEC/VSY/VSC/VSZ fnc-6573/2009  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Siga Veiculos                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
User Function UPDVEI42() 	// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 			// Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas.
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
	
Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIProc   ≥ Autor ≥Eduardo Riera          ≥ Data ≥01/12/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFICINA                                        ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 14 //SIGAOFI
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de arquivos.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			ProcRegua(11)

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de arquivos.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//			IncProc("Analisando Dicionario de Arquivos...")
//			OFIAtuSX2()

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//			IncProc("Analisando Perguntes...")
//			OFIAtuSX1()

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//			IncProc("Analisando Parametros...")
//			OFIAtuSX6()
            IncProc("Analisando Help...")		
			AjustaHelp()
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//			IncProc("Analisando Consultas...")
//			OFIAtuSXB()

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//			IncProc("Analisando Indices...")
//			OFIAtuSIX()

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
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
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
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIAtuSX2 ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX2 - Arquivos      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
Static Function OFIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
   
aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY'}
Aadd(aSX2,{'VSK','','VSK020','Grupo de Inconvenientes','Grupo de Inconvenientes','Grupo de Inconvenientes','','E',0,'','','S',14,''})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
DbSeek("VV1")	
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto                                                             
*/

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIAtuSX3 ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX3 - Campos        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */ 

Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''                                    	
Local j:=1  
Local cReserv :=''
Local cUsado  :=''
Local cResB5  :=''
Local cUsaB5  :=''
Local cResVO3 :=''
Local cUsaVO3 :=''	  
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO'   ,'X3_TITSPA'   ,'X3_TITENG'   ,'X3_DESCRIC'              ,'X3_DESCSPA'              ,'X3_DESCENG'              ,'X3_PICTURE'  ,'X3_VALID'                        ,'X3_USADO'																															        ,'X3_RELACAO'                                                                     ,'X3_F3','X3_NIVEL','X3_RESERV'      ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX'    ,'X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW'                                                     ,'X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
DbSelectArea("SX3")
DbSetOrder(2)
if DbSeek("VV1_LOCALI")//nao usado
	cReserv := X3_RESERV
	cUsado := X3_USADO 
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
if DbSeek("B5_NPULMAO")//altearar - real
	cResB5 := X3_RESERV
	cUsaB5 := X3_USADO 
EndIf   

DbSelectArea("SX3")
DbSetOrder(2)
if DbSeek("VO3_PERDES")//Virtual - Alterar
	cResVO3 := X3_RESERV
	cUsaVO3 := X3_USADO 
EndIf

//campos criados.
Aadd(aSX3,{'VEC','09','VEC_VMFDES','N',14,2,'Vlr Desc  MF','Vlr Desc  MF','Vlr Desc  MF','Valor Desconto em MF','Valor Desconto em MF','Valor Desconto em MF','@ez 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N','V',,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','16','VEC_DESACE','N',14,2,'Desp.Acessor','Desp.Acessor','Desp.Acessor','Despesas Acessorias','Despesas Acessorias','Despesas Acessorias','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','17','VEC_DMFACE','N',14,2,'Desp.Aces MF','Desp.Aces MF','Desp.Aces MF','Despesas Acessorias MF','Despesas Acessorias MF','Despesas Acessorias MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','18','VEC_VALIPI','N',14,2,'Valor IPI','Valor IPI','Valor IPI','Valor IPI','Valor IPI','Valor IPI','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','19','VEC_VMFIPI','N',14,2,'Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','20','VEC_ICMSRT','N',14,2,'ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','21','VEC_IMFSRT','N',14,2,'ICMS Ret MF','ICMS Ret MF','ICMS Ret MF','ICMS Retido MF','ICMS Retido MF','ICMS Retido MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VEC','67','VEC_ICMSST','N',14,2,'ICMS ST','ICMS ST','ICMS ST','Vlr ICMS ST','Vlr ICMS ST','Vlr ICMS ST','999.999,99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEC','68','VEC_IMFSST','N',14,2,'RESSARCIMENT','RESSARCIMENT','RESSARCIMENT','RESSARCIMENTO ICMS ST MF','RESSARCIMENTO ICMS ST MF','RESSARCIMENTO ICMS ST MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEC','69','VEC_DCLBST','N',14,2,'D/C LC ICMS','D/C LC ICMS','D/C LC ICMS','D/C LC ICMS ST','D/C LC ICMS ST','D/C LC ICMS ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEC','70','VEC_DMFBST','N',14,2,'D/C LB ICMS','D/C LB ICMS','D/C LB ICMS','D/C LB ICMS ST MF','D/C LB ICMS ST MF','D/C LB ICMS ST MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEC','71','VEC_COPIST','N',14,2,'CRED ICMS ST','CRED ICMS ST','CRED ICMS ST','CRED ICMS OP ST','CRED ICMS OP ST','CRED ICMS OP ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEC','72','VEC_CMFIST','N',14,2,'CRED ST MF','CRED ST MF','CRED ST MF','CRED ST MF','CRED ST MF','CRED ST MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
//TABELA VSC
Aadd(aSX3,{'VSC','17','VSC_VALDES','N',14,2,'Vlr Desconto','Vlr Descto.','Discount Val','Valor de Desconto','Valor de Descuento','Discount Value','@ez 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(192),,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSC','18','VSC_VMFDES','N',14,2,'Vl Descto MF','Vl Descto MF','Vl Descto MF','Valor do Desconto em MF','Valor do Desconto em MF','Valor do Desconto em MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','64','VSC_DESACE','N',14,2,'Despesa','Despesa','Despesa','Despesa','Despesa','Despesa','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','65','VSC_DMFACE','N',14,2,'Despesa MF','Despesa MF','Despesa MF','Despesa MF','Despesa MF','Despesa MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','66','VSC_VALFRE','N',14,2,'Frete','Frete','Frete','Frete','Frete','Frete','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','67','VSC_VMFFRE','N',14,2,'frete mf','frete mf','frete mf','Frete MF','Frete MF','Frete MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','68','VSC_VALSEG','N',14,2,'Frete','Frete','Frete','Frete','Frete','Frete','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSC','69','VSC_VMFSEG','N',14,2,'Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
//TABELA VSZ
Aadd(aSX3,{'VSZ','17','VSZ_VALDES','N',14,2,'Vlr Desconto','Vlr Descto.','Discount Val','Valor de Desconto','Valor de Descuento','Discount Value','@ez 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(192),,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSZ','18','VSZ_VMFDES','N',14,2,'Vl Descto MF','Vl Descto MF','Vl Descto MF','Valor do Desconto em MF','Valor do Desconto em MF','Valor do Desconto em MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','64','VSZ_DESACE','N',14,2,'Despesa','Despesa','Despesa','Despesa','Despesa','Despesa','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','65','VSZ_DMFACE','N',14,2,'Despesa MF','Despesa MF','Despesa MF','Despesa MF','Despesa MF','Despesa MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','66','VSZ_VALFRE','N',14,2,'Frete','Frete','Frete','Frete','Frete','Frete','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','67','VSZ_VMFFRE','N',14,2,'frete mf','frete mf','frete mf','Frete MF','Frete MF','Frete MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','68','VSZ_VALSEG','N',14,2,'Frete','Frete','Frete','Frete','Frete','Frete','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSZ','69','VSZ_VMFSEG','N',14,2,'Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
//TABELA VSY
Aadd(aSX3,{'VSY','10','VSY_VMFDES','N',14,2,'Vlr Desc  MF','Vlr Desc  MF','Vlr Desc  MF','Valor Desconto em MF','Valor Desconto em MF','Valor Desconto em MF','@ez 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'N','V',,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','13','VSY_VALFRE','N',14,2,'Frete','Frete','Frete','Frete','Frete','Frete','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','14','VSY_VMFFRE','N',14,2,'Frete MF','Frete MF','Frete MF','Frete MF','Frete MF','Frete MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','15','VSY_VALSEG','N',14,2,'Seguro','Seguro','Seguro','Seguro','Seguro','Seguro','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','16','VSY_VMFSEG','N',14,2,'Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','Seguro MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','17','VSY_DESACE','N',14,2,'Desp.Acessor','Desp.Acessor','Desp.Acessor','Despesas Acessorias','Despesas Acessorias','Despesas Acessorias','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','18','VSY_DMFACE','N',14,2,'Desp.Aces MF','Desp.Aces MF','Desp.Aces MF','Despesas Acessorias MF','Despesas Acessorias MF','Despesas Acessorias MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','19','VSY_VALIPI','N',14,2,'Valor IPI','Valor IPI','Valor IPI','Valor IPI','Valor IPI','Valor IPI','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','20','VSY_VMFIPI','N',14,2,'Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','Valor IPI MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','21','VSY_ICMSRT','N',14,2,'ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','ICMS Retido','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','22','VSY_IMFSRT','N',14,2,'ICMS Ret MF','ICMS Ret MF','ICMS Ret MF','ICMS Retido MF','ICMS Retido MF','ICMS Retido MF','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(192),,,'U',,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSY','57','VSY_ICMSST','N',14,2,'ICMS ST','ICMS ST','ICMS ST','Vlr ICMS ST','Vlr ICMS ST','Vlr ICMS ST','@E 999,999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSY','58','VSY_IMFSST','N',14,2,'ICMS MF ST','ICMS MF ST','ICMS MF ST','Vlr ICMS ST em MF','Vlr ICMS ST em MF','Vlr ICMS ST em MF','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSY','59','VSY_DCLBST','N',14,2,'D/C ST','D/C ST','D/C ST','D/C ST','D/C ST','D/C ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSY','60','VSY_DMFBST','N',14,2,'D/C LB ST','D/C LB ST','D/C LB ST','D/C LB ST','D/C LB ST','D/C LB ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSY','61','VSY_COPIST','N',14,2,'CRED ICM ST','CRED ICM ST','CRED ICM ST','CRED ICM ST','CRED ICM ST','CRED ICM ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSY','62','VSY_CMFIST','N',14,2,'CRED OP ST','CRED OP ST','CRED OP ST','CRED OP ST','CRED OP ST','CRED OP ST','',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(192),,,'U','N','A','R',,,,,,,,,,,,,,,'N','N',})


ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
		RecLock("SX3",!Found())
		For j:=1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[j])>0 ;
				.And. aSX3[ni,j] # NIL )
				FieldPut(FieldPos(aEstrut[j]),aSX3[ni,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i
DbSetOrder(1)

FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto

               
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥VEIAtuSIX ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SIX - Indices       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao VEI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ

Static Function OFIAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}
Aadd(aSIX,{'VSK','1','VSK_FILIAL+VSK_CODMAR+VSK_CODGRU','Marca + Cod Grupo','Marca + Cod Grupo','Marca + Cod Grupo','S','','','S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando Ìndices...")
	EndIf
Next i

If lSix
	cTexto += "Õndices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
*/
                                                  
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIAtuSX6 ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX6 - Parametros    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ

Static Function OFIAtuSX6() 
Return

*/

       
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIAtuSX1 ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX1 - Perguntes     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±   *
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ     

Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 

aAdd(aSX1,{'OFP160','01','Codigo do Invetario?'})
aAdd(aSX1,{'OPM040','06','Valida contagens com estoque ?','','','MV_CH6','N',1,0,1,'C','','MV_PAR06','Sim','Sim','Sim','','','Nao','Nao','No','','','','','','','','','','','','','','','','','','S','','','',''})
aAdd(aSX1,{'OPM040','07','Qtde maxima de contagens ?','','','MV_CH7','N',1,0,1,'C','','MV_PAR07','3 Contagens','3 Contagens','3 Contagens','','','5 Contagens','5 Contagens','5 Contagens','','','','','','','','','','','','','','','','','','S','','','',''})

dbSelectArea("SX1")
DbSetOrder(1)
For ni:= 1 To Len(aSX1)
	DbSeek(Left(aSX1[ni,1]+SPACE(20),LEN(X1_GRUPO))+aSX1[ni,2])
	RecLock("SX1",!Found())
	For nj:=1 To Len(aSX1[ni])
		If ( FieldPos(aEstrSX1[nj])>0 .and. aSX1[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSX1[nj]),aSX1[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni 
Return
*/
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥OFIAtuSXB ≥ Autor ≥Eduardo Riera          ≥ Data ≥02/12/2002≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SXB - Consultas     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao OFI                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 

Static Function OFIAtuSXB()

Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}
Aadd(aSXB,{'SA2','1','01','DB','Fornecedor','Proveedor','Supplier','SA2',''})
Aadd(aSXB,{'SA2','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'SA2','2','02','02','Nome','Nombre','Name','',''})
Aadd(aSXB,{'SA2','2','03','03','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','',''})
Aadd(aSXB,{'SA2','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'SA2','4','01','01','Codigo','Codigo','Code','A2_COD',''})
Aadd(aSXB,{'SA2','4','01','02','Loja','Tienda','Unit','A2_LOJA',''})
Aadd(aSXB,{'SA2','4','01','03','Nome','Nombre','Name','Substr(A2_NOME,1,30)',''})
Aadd(aSXB,{'SA2','4','02','01','Codigo','Codigo','Code','A2_COD',''})
Aadd(aSXB,{'SA2','4','02','02','Loja','Tienda','Unit','A2_LOJA',''})
Aadd(aSXB,{'SA2','4','02','03','Nome','Nombre','Name','Substr(A2_NOME,1,30)',''})
Aadd(aSXB,{'SA2','4','03','01','CNPJ/CPF','CNPJ/CPF','CNPJ / CPF','A2_CGC',''})
Aadd(aSXB,{'SA2','4','03','02','Nome','Nombre','Name','Substr(A2_NOME,1,30)',''})
Aadd(aSXB,{'SA2','5','01','','','','','SA2->A2_COD',''})
//
dbSelectArea("SXB")
dbSetOrder(1)
For ni:= 1 To Len(aSXB)
	DbSeek(Left(aSXB[ni,1]+SPACE(10),Len(SXB->XB_ALIAS))+Left(aSXB[ni,2]+SPACE(10),Len(SXB->XB_TIPO))+Left(aSXB[ni,3]+SPACE(10),Len(SXB->XB_SEQ))+Left(aSXB[ni,4]+SPACE(10),Len(SXB->XB_COLUNA)))
	RecLock("SXB",!Found())
	For nj:=1 To Len(aSXB[ni])
		If ( FieldPos(aEstrSXB[nj])>0 .and. aSXB[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSXB[nj]),aSXB[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni

Return
  */
/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 
Return(lOpen)


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_ALTORDX3≥ Autor ≥ Andre Luis Almeida   ≥ Data ≥25/06/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Altera a Ordem de todos os campos no SX3 referente a tabela≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab	)	
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )	
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]		
			MsUnLock()
		EndIf	
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AjustaHelp    ≥ Autor ≥Andre Luis Almeida    ≥ Data ≥29/06/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥Ajusta os helps                                                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥AjustaHelp()                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
*/
Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  

aHelpPor :=	{"Valor do ICMS de     ","Substituicao",""}
aHelpSpa :=	{"Valor do ICMS de     ","Substituicao",""}
aHelpEng :=	{"Valor do ICMS de     ","Substituicao",""}
PutHelp("PVEC_ICMSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do ICMS de     ","Substituicao",""}
aHelpSpa :=	{"Valor do ICMS de     ","Substituicao",""}
aHelpEng :=	{"Valor do ICMS de     ","Substituicao",""}
PutHelp("PVSY_ICMSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpSpa :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpEng :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
PutHelp("PVEC_IMFSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 


aHelpPor :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpSpa :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpEng :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
PutHelp("PVSY_IMFSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do desconto MF "," ", ""}
aHelpSpa :=	{"Valor do desconto MF "," ", ""}
aHelpEng :=	{"Valor do desconto MF "," ", ""}
PutHelp("PVEC_VMFDES",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor das despesas    ","acessÛrias", ""}
aHelpSpa :=	{"Valor das despesas    ","acessÛrias", ""}
aHelpEng :=	{"Valor das despesas    ","acessÛrias", ""}
PutHelp("PVEC_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Desp. Acessorias em MF ","",""}
aHelpSpa :=	{"Desp. Acessorias em MF ","",""}
aHelpEng :=	{"Desp. Acessorias em MF ","",""}
PutHelp("PVEC_DMFACE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do IPI           ","",""}
aHelpSpa :=	{"Valor do IPI           ","",""}          
aHelpEng :=	{"Valor do IPI           ","",""}
PutHelp("PVEC_VALIPI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do IPI em      ","Moeda Forte",""}
aHelpSpa :=	{"Valor do IPI em      ","Moeda Forte",""}
aHelpEng :=	{"Valor do IPI em      ","Moeda Forte",""}
PutHelp("PVEC_VMFIPI",aHelpPor,aHelpEng,aHelpSpa,.T.)            

aHelpPor :=	{"Valor do ICMS Retido ","",""}
aHelpSpa :=	{"Valor do ICMS Retido ","",""}
aHelpEng :=	{"Valor do ICMS Retido ","",""}
PutHelp("PVEC_ICMSRT",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do ICMS Retido ","em Moeda Forte",""} 
aHelpSpa :=	{"Valor do ICMS Retido ","em Moeda Forte",""}
aHelpEng :=	{"Valor do ICMS Retido ","em Moeda Forte",""}
PutHelp("PVEC_IMFSRT",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"D/C LC ICMS ST      ","",""}
aHelpSpa :=	{"D/C LC ICMS ST      ","",""}
aHelpEng :=	{"D/C LC ICMS ST      ","",""}
PutHelp("PVEC_DCLBST",aHelpPor,aHelpEng,aHelpSpa,.T.)    

aHelpPor :=	{"Credito ICMS ST        ","",""}
aHelpSpa :=	{"Credito ICMS ST        ","",""}
aHelpEng :=	{"Credito ICMS ST        ","",""}
PutHelp("PVEC_COPIST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Credito ICMS ST        ","",""}
aHelpSpa :=	{"Credito ICMS ST        ","",""}
aHelpEng :=	{"Credito ICMS ST        ","",""}
PutHelp("PVSY_COPIST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Credito Subs. em MF  ","",""}
aHelpSpa :=	{"Credito Subs. em MF  ","",""}
aHelpEng :=	{"Credito Subs. em MF  ","",""}
PutHelp("PVEC_CMFIST",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Desconto    ","",""}
aHelpSpa :=	{"Valor do Desconto    ","",""}
aHelpEng :=	{"Valor do Desconto    ","",""}
PutHelp("PVSC_VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Desconto em ","MF                   ",""}
aHelpSpa :=	{"Valor do Desconto em ","MF                   ",""}
aHelpEng :=	{"Valor do Desconto em ","MF                   ",""}
PutHelp("PVSC_VMFDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Despesas Acessorias  ","",""}
aHelpSpa :=	{"Despesas Acessorias  ","",""}
aHelpEng :=	{"Despesas Acessorias  ","",""}
PutHelp("PVSC_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Despesa Acessoria em ","MF                   ",""}
aHelpSpa :=	{"Despesa Acessoria em ","MF                   ",""}
aHelpEng :=	{"Despesa Acessoria em ","MF                   ",""}
PutHelp("PVSC_DMFACE",aHelpPor,aHelpEng,aHelpSpa,.T.)   

aHelpPor :=	{"Valor do Frete       ","",""}
aHelpSpa :=	{"Valor do Frete       ","",""}
aHelpEng :=	{"Valor do Frete       ","",""}
PutHelp("PVSC_VALFRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Frete em MF ","",""}
aHelpSpa :=	{"Valor do Frete em MF ","",""}
aHelpEng :=	{"Valor do Frete em MF ","",""}
PutHelp("PVSC_VMFFRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Seguro      ","",""}
aHelpSpa :=	{"Valor do Seguro      ","",""}
aHelpEng :=	{"Valor do Seguro      ","",""}
PutHelp("PVSC_VALSEG",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Seguro em MF","",""}
aHelpSpa :=	{"Valor do Seguro em MF","",""}
aHelpEng :=	{"Valor do Seguro em MF","",""}
PutHelp("PVSC_VMFSEG",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Desconto    ","",""}
aHelpSpa :=	{"Valor do Desconto    ","",""}
aHelpEng :=	{"Valor do Desconto    ","",""}
PutHelp("PVSZ_VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor Desconto em MF ","",""}
aHelpSpa :=	{"Valor Desconto em MF ","",""}
aHelpEng :=	{"Valor Desconto em MF ","",""}
PutHelp("PVSZ_VMFDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Frete em MF ","",""}
aHelpSpa :=	{"Valor do Frete em MF ","",""}
aHelpEng :=	{"Valor do Frete em MF ","",""}
PutHelp("PVSZ_VMFFRE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Despesas Acessorias  ","",""}
aHelpSpa :=	{"Despesas Acessorias  ","",""}
aHelpEng :=	{"Despesas Acessorias  ","",""}
PutHelp("PVSZ_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Despesas Acessoria em","MF                   ",""}
aHelpSpa :=	{"Despesas Acessoria em","MF                   ",""}
aHelpEng :=	{"Despesas Acessoria em","MF                   ",""}
PutHelp("PVSZ_DMFACE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Frete       ","",""}
aHelpSpa :=	{"Valor do Frete       ","",""}
aHelpEng :=	{"Valor do Frete       ","",""}
PutHelp("PVSZ_VALFRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Valor do Seguro       ","",""}
aHelpSpa :=	{"Valor do Seguro       ","",""}
aHelpEng :=	{"Valor do Seguro       ","",""}
PutHelp("PVSZ_VALSEG",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Seguro em MF","",""}
aHelpSpa :=	{"Valor do Seguro em MF","",""}
aHelpEng :=	{"Valor do Seguro em MF","",""}
PutHelp("PVSZ_VMFSEG",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Desconto em ","MF                   ",""}
aHelpSpa :=	{"Valor do Desconto em ","MF                   ",""}
aHelpEng :=	{"Valor do Desconto em ","MF                   ",""}
PutHelp("PVSY_VMFDES",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Frete       ","",""}
aHelpSpa :=	{"Valor do Frete       ","",""}
aHelpEng :=	{"Valor do Frete       ","",""}
PutHelp("PVSY_VALFRE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Frete em MF ","",""}
aHelpSpa :=	{"Valor do Frete em MF ","",""}
aHelpEng :=	{"Valor do Frete em MF ","",""}
PutHelp("PVSY_VMFFRE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Seguro      ","",""}
aHelpSpa :=	{"Valor do Seguro      ","",""}
aHelpEng :=	{"Valor do Seguro      ","",""}
PutHelp("PVSY_VALSEG",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do Seguro em MF","",""}
aHelpSpa :=	{"Valor do Seguro em MF","",""}
aHelpEng :=	{"Valor do Seguro em MF","",""}
PutHelp("PVSY_VMFSEG",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Despesas Acessorias  ","",""}
aHelpSpa :=	{"Despesas Acessorias  ","",""}
aHelpEng :=	{"Despesas Acessorias  ","",""}
PutHelp("PVSY_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Despesas Acessorias  ","em MF                ",""}
aHelpSpa :=	{"Despesas Acessorias  ","em MF                ",""}
aHelpEng :=	{"Despesas Acessorias  ","em MF                ",""}
PutHelp("PVSY_DMFACE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do IPI         "}
aHelpSpa :=	{"Valor do IPI         "}
aHelpEng :=	{"Valor do IPI         "}
PutHelp("PVSY_VALIPI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do IPI em MF   ","",""}
aHelpSpa :=	{"Valor do IPI em MF   ","",""}
aHelpEng :=	{"Valor do IPI em MF   ","",""}
PutHelp("PVSY_VMFIPI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do ICMS Retido ","", ""}
aHelpSpa :=	{"Valor do ICMS Retido ","", ""}
aHelpEng :=	{"Valor do ICMS Retido ","", ""}
PutHelp("PVSY_ICMSRT",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do ICMS Retido ","em MF                ", ""}
aHelpSpa :=	{"Valor do ICMS Retido ","em MF                ", ""}
aHelpEng :=	{"Valor do ICMS Retido ","em MF                ", ""}
PutHelp("PVSY_IMFSRT",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"D/C ST               ","",""}
aHelpSpa :=	{"D/C ST               ","",""}
aHelpEng :=	{"D/C ST               ","",""}
PutHelp("PVSY_DCLBST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"D/C LB ST            ","",""}
aHelpSpa :=	{"D/C LB ST            ","",""}
aHelpEng :=	{"D/C LB ST            ","",""}
PutHelp("PVEC_DMFBST",aHelpPor,aHelpEng,aHelpSpa,.T.) 


aHelpPor :=	{"D/C LB ST            ","",""}
aHelpSpa :=	{"D/C LB ST            ","",""}
aHelpEng :=	{"D/C LB ST            ","",""}
PutHelp("PVSY_DMFBST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpSpa :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
aHelpEng :=	{"Valor do ICMS de     ","Substituicao   em    ", "Moeda Forte"}
PutHelp("PVSY_IMFSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Cred ICM Subst.      ","",""}
aHelpSpa :=	{"Cred ICM Subst.      ","",""}
aHelpEng :=	{"Cred ICM Subst.      ","",""}
PutHelp("PVSY_IMFSST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"CRED OP ST           ","",""}
aHelpSpa :=	{"CRED OP ST           ","",""}
aHelpEng :=	{"CRED OP ST           ","",""}
PutHelp("PVSY_CMFIST",aHelpPor,aHelpEng,aHelpSpa,.T.) 

///////////////////////////////////////////////
// Exemplo de HELP de Programa               //
///////////////////////////////////////////////
//aHelpPor :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpSpa :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpEng :=	{"Rotina de Inventario de Estoque.","",""}
//PutHelp("OFIPM040",aHelpPor,aHelpEng,aHelpSpa,.t.) 
/////////////////////////////////////////////////
// Exemplo de HELP de Parametros da Pergunte   //
// Passar o P antes do nome do campo entre . . //
/////////////////////////////////////////////////
//aHelpPor :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04001.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
//aHelpPor :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04002.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
// Exemplo de HELP de Campo                  //
// Passar o P antes do nome do campo         //
///////////////////////////////////////////////
//aHelpPor :=	{"Informe o Chassi do Veiculo","",""}
//aHelpSpa :=	{"Informe o Chassi do Veiculo","",""}
//aHelpEng :=	{"Informe o Chassi do Veiculo","",""}
//PutHelp("VV1_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
RestArea(aArea)
Return
