#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH128871  ≥ Autor ≥ MICROSIGA             ≥ Data ≥ 13/07/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao Principal                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GH128871()

 Local dDatDes := CToD("  /  /  "), oDatDes
 Local cLstCon := Space(100), oLstCon
 Local cLstEmp := Space(100), oLstEmp
 Local oDlgCar := Nil
 
 cArqEmp 					:= "SigaMat.Emp"
 __cInterNet 	:= Nil
 
 PRIVATE cMessage
 PRIVATE aArqUpd	 := {}
 PRIVATE aREOPEN	 := {}
 PRIVATE oMainWnd
 Private nModulo 	:= 51 // modulo SIGAHSP

 Set Dele On

 lEmpenho				:= .F.
 lAtuMnu					:= .F.
 
 SetsDefault()
 
 If MsgYesNo("Deseja executar atualizaÁ„o de dicion·rio?")
  Processa({|| ProcATU()},"Processando [GH128871]","Aguarde , processando preparaÁ„o dos arquivos")
 EndIf
	
	If MsgYesNo("Deseja atualizar as tabelas de preÁo nas despesas?")
	 If Select("SM0") > 0
	  SM0->(DBCLOSEAREA())
	 EndIf
	 nOpcA   := 0	
	 DEFINE MSDIALOG oDlgCar TITLE "Carater" From 09, 00 To 20, 45 Of oMainWnd
  	@ 020, 015 Say "Data Inic:" Of oDlgCar Pixel COLOR CLR_BLUE
	  @ 018, 040 MsGet oDatDes VAR dDatDes Picture "@D"   OF oDlgCar Pixel COLOR CLR_BLACK
	  @ 032, 015 Say "Lst. Conv:" Of oDlgCar Pixel COLOR CLR_BLUE
	  @ 030, 040 MsGet oLstCon VAR cLstCon Picture "@S20" OF oDlgCar Pixel COLOR CLR_BLACK
	  @ 044, 015 Say "Lst. Empr:" Of oDlgCar Pixel COLOR CLR_BLUE
	  @ 042, 040 MsGet oLstEmp VAR cLstEmp Picture "@S20" OF oDlgCar Pixel COLOR CLR_BLACK
	 ACTIVATE MSDIALOG oDlgCar CENTERED ON INIT EnchoiceBar(oDlgCar, 	{|| nOpcA := 1, oDlgCar:End()}, ;
		 																																																																{|| nOpcA := 0, oDlgCar:End()})
		If nOpcA == 1
		 HS_AtTbPre(dDatDes, cLstCon, cLstEmp)
		EndIf
		 
	EndIf

Return()


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥  /  /    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU()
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
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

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
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()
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
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH128871] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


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
Static Function MyOpenSM0Ex(lOpenExc)

Local lOpen := .F.
Local nLoop := 0
Default lOpenExc := .F.

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", lOpenExc, .F. )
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

Return( lOpen )

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX1  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Verifica as perguntas incluindo-as caso nao existam        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Uso Generico.                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX1()
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas HSA15S
cPerg 									:= PADR("HSA15S",Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Vigencia ?                    ","                              ","                              ","MV_CH1","D",08,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
   AADD(aHelpPor,"Informe a data da vigencia             ")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSA81S
cPerg 									:= PADR("HSA81S",Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Vigencia ?                    ","                              ","                              ","MV_CH1","D",08,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
   AADD(aHelpPor,"Informe a data da vigencia             ")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSAA7S
cPerg 									:= PADR("HSAA7S",Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Vigencia ?                    ","                              ","                              ","MV_CH1","D",08,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
   AADD(aHelpPor,"Informe a data da vigencia             ")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX2  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX2()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}          
AADD(aRegs,{"GMS","\SYSTEM\                                ","GMS990  ","GRUPO DE PROCEDIMENTO SUS     ","GRUPO DE PROCEDIMENTO SUS     ","GRUPO DE PROCEDIMENTO SUS     ","                                        ","C",00," ","                                                                                                                                                                                                                                                          ","N"})

AADD(aRegs,{"GMV","\SYSTEM\                                ","GMV990  ","PROCEDIMENTOS SUS             ","PROCEDIMENTOS SUS             ","PROCEDIMENTOS SUS             ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})

dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX3  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local aRegs  		:= {}
Local cTexto 		:= ''
Local i        := 0
Local aCpoExcl := {"GA7_VERSAO","GA7_RESULT","GA7_ADPERM",;
                    "GA7_CDGRUP","GA7_TIPTAB","GA7_CIRURG",; 
                    "GA7_TIPATO","GA7_DIAPER","GA7_VLH0S1",; 
                    "GA7_VLH0S2","GA7_VLH0S3","GA7_PTOATO",; 
                    "GA7_PTOANE"}

 //Exclui Grupo de Perguntas
	DbSelectArea("SX3")
	DbSetOrder(2)
	For i := 1 to len(aCpoExcl) 
	 If DbSeek(aCpoExcl[i])
	  While (!EOF()).And.(SX3->X3_CAMPO == aCpoExcl[i])
	   
	   If( Ascan(aArqUpd, SubStr(aCpoExcl[i],1,3) ) == 0)
   	 aAdd(aArqUpd, SubStr(aCpoExcl[i],1,3) )
    EndIf

	   RecLock("SX3", .F.)
 	   dbDelete()
	   MsUnlock()  
    DBSkip()
	  EndDo 
  EndIf
	Next i 

 //Exclui Pastas GA7
	DbSelectArea("SXA")
	DbSetOrder(1)
	If DbSeek("GA7") 
  While !EOF() .And. SXA->XA_ALIAS == "GA7"
   RecLock("SXA", .F.)
    dbDelete()
   MsUnlock()  
   DbSkip()
  EndDo 
 EndIf

aRegs  := {}
AADD(aRegs,{"GMS","01","GMS_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMS","02","GMS_CDGSUS","C",06,00,"Codigo      ","Codigo      ","Codigo      ","Codigo Procedimento SUS. ","Codigo Procedimento SUS. ","Codigo Procedimento SUS. ","999999                                       ",'HS_VldIncl()                                                                                                                    ',"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMS","03","GMS_DSGSUS","C",30,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Proc. SUS.     ","Descricao Proc. SUS.     ","Desc. Proc. SUS          ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

AADD(aRegs,{"GMV","01","GMV_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","02","GMV_CODSUS","C",10,00,"Codigo      ","Codigo      ","Codigo      ","Codigo SUS               ","Codigo SUS               ","Codigo SUS               ","@!                                           ","HS_VldAC0()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","03","GMV_DESCRI","C",50,00,"Descricao   ","Descricao   ","Descricao   ","Descricao proced SUS     ","Descricao proced SUS     ","Descricao proced SUS     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","04","GMV_GRUPO ","C",50,00,"Grupo SUS   ","Grupo SUS   ","Grupo SUS   ","Grupo SUS                ","Grupo SUS                ","Grupo SUS                ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_RDescC0(1)                                                                                                                   ","      ",01,"˛¿"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","05","GMV_SUBGRP","C",50,00,"SubGrupo SUS","SubGrupo SUS","SubGrupo SUS","SubGrupo SUS             ","SubGrupo SUS             ","SubGrupo SUS             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_RDescC0(2)                                                                                                                   ","      ",01,"˛¿"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","06","GMV_FORORG","C",50,00,"Forma Organ.","Forma Organ.","Forma Organ.","Forma Organizacao        ","Forma Organizacao        ","Forma Organizacao        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_RDescC0(3)                                                                                                                   ","      ",01,"˛¿"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","07","GMV_IDMIN ","N",03,00,"Idade Minima","Idade Minima","Idade Minima","Idade Minima             ","Idade Minima             ","Idade Minima             ","999                                          ","HS_VldAC0()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","08","GMV_IDMAX ","N",03,00,"Idade Maxima","Idade Maxima","Idade Maxima","Idade Maxima             ","Idade Maxima             ","Idade Maxima             ","999                                          ","HS_VldAC0()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","09","GMV_SEXO  ","C",01,00,"Sexo        ","Sexo        ","Sexo        ","Sexo                     ","Sexo                     ","Sexo                     ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Masculino;1=Feminino;2=Ambos                                                                                                  ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","10","GMV_QTDMAX","N",03,00,"Qtd Maxima  ","Qtd Maxima  ","Qtd Maxima  ","Quantidade maxima        ","Quantidade maxima        ","Quantidade maxima        ","999                                          ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","11","GMV_PRMHSP","C",03,00,"Perm. Hosp. ","Perm. Hosp. ","Perm. Hosp. ","Permanencia Hospital     ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","12","GMV_COMPLE","C",02,00,"Complexidade","Complexidade","Complexidade","Complexidade             ","Complexidade             ","Complexidade             ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R","Ä","                                                                                                                                ","AB=Atencao Basica;AC=Alta Complexidade;MC=Media Complexidade;NA=Nao se aplica                                                   ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","13","GMV_VIGINI","D",08,00,"Vigencia Ini","Vigencia Ini","Vigencia Ini","Vigencia Inicial         ","Vigencia Inicial         ","Vigencia Inicial         ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","14","GMV_PORINI","C",15,00,"Portaria Ini","Portaria Ini","Portaria Ini","Portaria Inicial         ","Portaria Inicial         ","Portaria Inicial         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","15","GMV_VIGFIN","D",08,00,"Vigencia Fin","Vigencia Fin","Vigencia Fin","Vigencia Final           ","Vigencia Final           ","Vigencia Final           ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","16","GMV_PORFIN","C",15,00,"Portaria Fin","Portaria Fin","Portaria Fin","Portaria Final           ","Portaria Final           ","Portaria Final           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","17","GMV_PONATO","N",04,00,"Pontos Ato  ","Pontos Ato  ","Pontos Ato  ","Pontos Ato               ","Pontos Ato               ","Pontos Ato               ","9999                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","18","GMV_ANESTE","C",01,00,"Anestesia   ","Anestesia   ","Anestesia   ","Anestesia                ","Anestesia                ","Anestesia                ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","19","GMV_PERMAI","C",01,00,"Perman Maior","Perman Maior","Perman Maior","Perman Maior             ","Perman Maior             ","Perman Maior             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","20","GMV_VLRAS ","N",14,02,"Vlr AS      ","Vlr AS      ","Vlr AS      ","Vlr AS                   ","Vlr AS                   ","Vlr AS                   ","@E 999,999,999.99                            ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","21","GMV_VLSRVH","N",14,02,"Vlr Srv Hosp","Vlr Srv Hosp","Vlr Srv Hosp","Vlr Srv Hosp             ","Vlr Srv Hosp             ","Vlr Srv Hosp             ","@E 999,999,999.99                            ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","22","GMV_VLSRVP","N",14,02,"Vlr Srv Prof","Vlr Srv Prof","Vlr Srv Prof","Vlr Srv Prof             ","Vlr Srv Prof             ","Vlr Srv Prof             ","@E 999,999,999.99                            ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GMV","23","GMV_VLSADT","N",14,02,"Valor SADT  ","Valor SADT  ","Valor SADT  ","Valor SADT               ","Valor SADT               ","Valor SADT               ","@E 999,999,999.99                            ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

AADD(aRegs,{"GA7","02","GA7_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial                   ","Sucursal                 ","Branch                   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","03","GA7_CODPRO","C",09,00,"Procedimento","Procedimient","Procedure   ","Codigo do Procedimento   ","Codigo del Procedimiento ","Procedure Code           ","@!                                           ","existchav('GA7',M->GA7_CODPRO)                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","                                                                                                                                ","      ",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","04","GA7_DESC  ","C",50,00,"Descricao   ","Descripcion ","Descrip.    ","Descricao do Procedimento","Descripcion del Procedim.","Procedure Description    ","@!                                           ","NaoVazio()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ìÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","05","GA7_TIPPRO","C",01,00,"T Procedimto","Tp.Procedim.","Proc. Type  ","Tipo de Procedimento     ","Tipo de Procedimiento    ","Procedure Type           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ìÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","1=Honorario;3=Raio X;6=Banco Sangue;8=Exames;9=Pacote                                                                           ","1=Honorario;3=Rayo X;6=Banco Sangre;8=Examenes;9=Paquete                                                                        ","1=Honorary;3=X-Ray;6=Blood Bank;8=Exams                                                                                         ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","06","GA7_HONORA","C",01,00,"Honorar. Med","Honorar. Med","Medical Fees","Honorarios Medicos       ","Honorarios Medicos       ","Medical Fees             ","@!                                           ","Pertence('10')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","1=Sim;0=Nao                                                                                                                     ","1=Si;0=No                                                                                                                       ","1=Yes;0=No                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","07","GA7_CODGDE","C",02,00,"Grp Despesas","Grp. Gastos ","Exp. Group  ","Codigo do Grupo Despesas ","Codigo del Grupo Gastos  ","Expenses Group Code      ","@!                                           ","HS_SeekRet('GAW','M->GA7_CODGDE',1,.f.,'GA7_DESGDE','GAW_DESC')                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GAW   ",01,"ìÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","08","GA7_DESGDE","C",30,00,"Desc Grp Dsp","Desc Grp Gst","Exp.Gr.Desc.","Descricao do Grupo Desps ","Descripc. del Grupo Gasto","Expenses Group Descrip.  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","If(!Inclui,Posicione('GAW',1,xFilial('GAW')+GA7->GA7_CODGDE,'GAW_DESC'),'')                                                     ","      ",01,"ÜÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GAW',1,xFilial('GAW')+GA7->GA7_CODGDE,'GAW_DESC')                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","09","GA7_CODPRE","C",06,00,"Prestador   ","Prestador   ","Renderer    ","Codigo do Prestador      ","Codigo del Prestador     ","Renderer¥s Code          ","@!                                           ","HS_SeekRet('GAZ','M->GA7_CODPRE',1,.f.,'GA7_NOMPRE','GAZ_FANPRE')                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","ZA2   ",01,"ìÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","10","GA7_NOMPRE","C",30,00,"Nome Prestad","Nomb.Prestad","Rend¥s Name ","Nome do Prestador        ","Nombre del Prestador     ","Renderer¥s Name          ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","If(!Inclui,Posicione('GAZ',1,xFilial('GAZ')+GA7->GA7_CODPRE,'GAZ_FANPRE'),'')                                                   ","      ",01,"ÜÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GAZ',1,xFilial('GAZ')+GA7->GA7_CODPRE,'GAZ_FANPRE')                  ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","11","GA7_CODESP","C",02,00,"Especialid. ","Especialid. ","Specializat.","Especialidade            ","Especialidad             ","Specialization           ","@!                                           ","HS_SeekRet('GFR','M->GA7_CODESP',1,.f.,'GA7_NOMESP','GFR_DSESPE')                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GFR001",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","12","GA7_NOMESP","C",30,00,"Descricao   ","Descr. Espec","Spec. Descr.","Descricao Especialidade  ","Descripcion Especialidad ","Specialty Description    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","If(!Inclui,Posicione('GFR',1,xFilial('GFR')+GA7->GA7_CODESP,'GFR_DSESPE'),'')                                                   ","      ",01,"ÜÄ"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GFR',1,xFilial('GFR')+GA7->GA7_CODESP,'GFR_DSESPE')                  ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","13","GA7_CODGPP","C",09,00,"Grupo Proced","Grupo Proced","Proced. Grp.","Codigo Grupo Procedimento","Codigo Grupo Procedim.   ","Procedure Group Code     ","@!                                           ","HS_SeekRet('GAQ','M->GA7_CODGPP',1,.F.,'GA7_DESGPP','GAQ_DESC')                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GAQ   ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","14","GA7_DESGPP","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao  Grupo Procedim","Descripcion Grupo Proc.  ","Procedure Group Descript.","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,Posicione('GAQ',1,xFilial('GAQ')+GA7->GA7_CODGPP,'GAQ_DESC'),'')                                                     ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GAQ', 1, xFilial('GAQ') + GA7->GA7_CODGPP, 'GAQ_DESC')               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","15","GA7_TABPRO","C",150,00,"Lista Tab.Pr","Tabla Proc. ","ProcTblList ","Lista de Tabelas de Proc.","Lista de Tablas de Proc. ","Proc. Table List         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÜÄ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","16","GA7_CALVIA","C",01,00,"Cal. Vias   ","Cal. Vias   ","Calc. ways  ","Calcula vias de acesso   ","Calcula vias de acceso   ","Calculate access ways    ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"ˇ¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No; 1=Yes                                                                                                                     ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","17","GA7_USAFAA","C",01,00,"Usa Ft Acomo","Usa Ft Acomo","Use Acom Fac","Usa fator de acomodacao  ","Usa factor de acomodacion","Use accommod. factor     ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","18","GA7_METFIL","N",06,04,"Filme RX m2 ","Pelic. RX m2","Xray m2 Film","Metragem Filme RX em m2  ","Metraje Pelic. RX en m2  ","Xray m2 Film Length      ","@E 9.9999                                    ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","19","GA7_CODPAN","C",06,00,"Porte Anest.","Porte Anest.","Anaest.Dose ","Codigo Porte Anestesico  ","Codigo Porte Anestesico  ","Anaest.Dose Code         ","@!                                           ","EMPTY(M->GA7_CODPAN) .OR. EXISTCPO('SX5','PA'+M->GA7_CODPAN)                                                                    ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","PA    ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","20","GA7_CUSTOP","N",11,04,"Custo Proced","Costo Proced","Proc.Cost   ","Custo do Procedimento    ","Costo del Procedimiento  ","Procedure Cost           ","@E 999,999.9999                              ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","21","GA7_DOPLER","C",01,00,"Dopler      ","Dopler      ","Doppler     ","Dopler                   ","Dopler                   ","Doppler                  ","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"Ü¿"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","22","GA7_TEMPRO","C",05,00,"Duracao     ","Durac.      ","Duration    ","Duracao do Procedimento  ","Duracion Procedimiento   ","Procedure duration       ","99:99                                        ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÑÄ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","23","GA7_OBSERV","M",10,00,"Observacoes ","Observac.   ","Observacoes ","Observacoes da Marcacao  ","Observaciones Marcacion  ","Observacoes da Marcacao  ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","24","GA7_CPVSAN","C",08,00,"Cod.Vig.San.","Cod.Vig.San.","San.Vig.Cod ","Codigo vig. sanitaria    ","Codigo Vig. Sanitaria    ","Sanitary Vigilance Code  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","25","GA7_GRPPRE","C",06,00,"Grp.Precauc.","Grp.Precauc.","Grp.Precau. ","Codigo Grupo Precaucoes  ","Codigo Grupo Precauciones","Group Precautions Code   ","@!                                           ","HS_SeekRet('GCJ','M->GA7_GRPPRE',1,.f.,'GA7_DGRPPR','GCJ_DGRPPR')                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GCJ   ",01,"∆Ä"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","26","GA7_DGRPPR","C",40,00,"Des.Grp.Prec","Desc.Grp.Pre","Prec.Grp.Des","Descricao Grp. Precaucoes","Descripcion Grp. Precauc.","Precaution Gp.Description","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","Posicione('GCJ',1,xFilial('GA7')+GA7->GA7_GRPPRE,'GCJ_DGRPPR')                                                                  ","      ",01,"∆Ä"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","27","GA7_LOCINF","C",06,00,"Topografia  ","Topografia  ","Topography  ","Topografia               ","Topografia               ","Topography               ","                                             ",'ExistCpo("SX5","LI"+M->GA7_LOCINF) .AND. HS_SEEKRET("SX5","'+"'LI'"+' + M->GA7_LOCINF",1,.F.,"GA7_DESLOC","X5_DESCRI")          ',"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","LI    ",01,"ÜÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","28","GA7_DESLOC","C",40,00,"Descric‰o   ","Descripcion ","Description ","Descricao                ","Descripcion              ","Description              ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","IF(!INCLUI,POSICIONE('SX5',1,XFILIAL('SX5')+'LI'+GA7->GA7_LOCINF,'X5_DESCRI'),'')                                               ","      ",01,"ÜÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","29","GA7_QTDAUX","N",01,00,"Qtd Auxiliar","Ctd.Auxiliar","No. Auxil.  ","Quantidade de Auxiliares ","Cantidad de Auxiliares   ","Number of Auxiliaries    ","@E 9                                         ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","30","GA7_DIAENT","N",02,00,"Dias P/Entre","Dias P/Entre","Days f/Dlvry","Dias P/Entrega Resultado ","Dias P/Entrega Resultado ","Days for Result Delivery ","@E 99                                        ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","31","GA7_INCIDE","N",02,00,"Incidencia  ","Incidencia  ","Incurrence  ","Quantidade de incidencias","Cantidad de incidencias  ","Quantity of incurrences  ","@E 99                                        ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","0                                                                                                                               ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","32","GA7_GRPPER","C",06,00,"Cod.Grp.Perg","Cod.Grp.Preg","Ques Grp Cod","Codigo Grupo Perguntas   ","Codigo Grupo Preguntas   ","Questions Group Code     ","@!                                           ","HS_SeekRet('GCO','M->GA7_GRPPER',1,.f.,'GA7_DGRPPE','GCO_DGRPPE')                                                               ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GCO   ",01,"∆Ä"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","33","GA7_DGRPPE","C",40,00,"Desc.Grp.Per","Desc.Grp.Pre","Ques.Grp.Des","Descricao Grupo Perguntas","Descripcion Grupo Preg.  ","Questions group descript.","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","Posicione('GCO',1,xFilial('GA7')+GA7->GA7_GRPPER,'GCO_DGRPPE')                                                                  ","      ",01,"∆Ä"," "," "," ","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","40","GA7_CDSEXO","C",01,00,"Sexo        ","Sexo        ","Sex         ","Sexo                     ","Sexo                     ","Sex                      ","@!                                           ","Pertence('012')                                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÜÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Masculino;1=Feminino;2=Ambos                                                                                                  ","0=Masculino;1=Femenino;2=Ambos                                                                                                  ","0=Male;1=Female;2=Both                                                                                                          ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","41","GA7_IDAMIN","N",03,00,"Idade Minima","Edad Minima ","Min. Age    ","Idade Minima             ","Edad Minima              ","Minimum Age              ","@E 999                                       ","Positivo() .And. HS_A28Idad()                                                                                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","42","GA7_IDAMAX","N",03,00,"Idade Maxima","Edad Maxima ","Max. Age    ","Idade Maxima             ","Edad Maxima              ","Maximum Age              ","@E 999                                       ","Positivo() .And. HS_A28Idad()                                                                                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","60","GA7_ESPFET","C",01,00,"Ctr.F.Etaria","Ctr.F.Etaria","Ctr.F.Etaria","Identifica ctr. fx.etaria","Identifica ctr. fx.etaria","Identifica ctr. fx.etaria","@!                                           ","Pertence('01')                                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","61","GA7_LOGARQ","C",40,00,"Log do Arq  ","Log del Arch","File Log    ","Log do Arq               ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","HS_LOGARQ()                                                                                                                     ","      ",01,"˛¿"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","62","GA7_CODSUS","C",20,00,"Cod Serv/Pri","            ","            ","Codigo servico principal ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","63","GA7_CITISS","C",02,00,"Class. Item ","            ","            ","Classifica Item pelo tipo","                         ","                         ","@!                                           ","HS_VldA28()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","G20001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA7","64","GA7_DCITIS","C",30,00,"Desc Classif","            ","            ","Descricao Classificacao  ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadR('G20', 1, GA7->GA7_CITISS, 'G20_DESCRI')                                                                             ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadR('G20', 1, GA7->GA7_CITISS, 'G20_DESCRI')                             ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})


HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

aRegs  := {}
AADD(aRegs,{"GAB","08","GAB_CODTXC","C",10,00,"Tax/Dia Conv","Tas/Dia Con ","H.C.Rt/D.Wag","Cod Taxa/Diaria Convenio ","Cod Tasa/Ts.Intern. Conve","H.Care Rate/D.Wage Code  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA8","06","GA8_CODPRT","C",10,00,"Proced Tab  ","Proced Tab  ","Tab.Proced. ","Cod Procedimento Tabela  ","Cod Procedimiento Tabla  ","Proced. Table Code       ","@!                                           ","HS_VldA15()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCB","09","GCB_CODPRO","C",20,00,"Cod.Proprio ","Cod.Propio  ","Own code    ","codigo proprio           ","Codigo Propio            ","Own code                 ","@!                                           ","HS_VldA81()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GD3","05","GD3_CODTXC","C",10,00,"Tax/Dia Conv","Tas/Dia Con ","H.C.Fee/Rate","Cod Taxa/Diaria Convenio ","Cod Tasa/Diaria Convenio ","Health Care Fee/Rate     ","@!                                           ","HS_VldAA7()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"áÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TAMANHO", "X3_VALID"})

//----------------------------------------
DbSelectArea("SX3")
DbSetOrder(1)
If !DbSeek("GDB_FVCDPR")
 aCReord  := {{"GDB_FVCDPR", "GDB_DTBTIS"}}
 
 aRegs  := {}
 AADD(aRegs,{"GDB","19","GDB_FVCDPR","C",50,00,"Fun. Cd. Pr.","            ","            ","Funcao Vld. Cod. Proprio ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

 HS_Reorden("GDB", aCReord,, @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
  
 aCReord  := {{"GCA_FVCDPR", "GCA_DTBTIS"}}
              
 aRegs  := {}
 AADD(aRegs,{"GCA","19","GCA_FVCDPR","C",50,00,"Fun. Cd. Pr.","Fun. Cd. Pr.","            ","Funcao Vld. Cod. Proprio ","Funcao Vld. Cod. Proprio ","Funcao Vld. Cod. Proprio ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GCA", aCReord,, @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
 
 aCReord  := {{"GD2_FVCDPR", "GD2_DTBTIS"}}
              
 aRegs  := {}
 AADD(aRegs,{"GD2","15","GD2_FVCDPR","C",50,00,"Fun. Cd. Pr.","            ","            ","Funcao Vld. Cod. Proprio ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GD2", aCReord,, @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
 
EndIf

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSIX  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GMS","1","GMS_FILIAL+GMS_CDGSUS                                                                                                                                           ","Codigo                                                                ","Codigo                                                                ","Codigo                                                                ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GMS","2","GMS_FILIAL+GMS_DSGSUS                                                                                                                                           ","Descricao                                                             ","Descricao                                                             ","Descricao                                                             ","S","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GMV","1","GMV_FILIAL+GMV_CODSUS                                                                                                                                           ","Codigo                                                                ","Codigo                                                                ","Codigo                                                                ","U","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GMV","2","GMV_FILIAL+GMV_DESCRI                                                                                                                                           ","Descricao                                                             ","Descricao                                                             ","Descricao                                                             ","U","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GA8","4","GA8_FILIAL+GA8_TABPRO+GA8_CODPRO+GA8_CODPRT+DTOS(GA8_DATVIG)                                                                                                    ","Tab Procedim+Procedimento+Proced Tab+Vigencia                         ","Tab Procedim+Procedimient+Proced Tab+Vigencia                         ","Proc.Table+Procedimient+Proced Tab+Vigencia                           ","U","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GCB","3","GCB_FILIAL+GCB_CODTAB+GCB_PRODUT+GCB_CODPRO+DTOS(GCB_DATVIG)                                                                                                    ","Cod. tabela+Cod. Produto+Cod.Proprio+Vigencia                         ","Cod. tabla+Cod.Producto+Cod.Propio+Vigencia                           ","List Code+Cod.Producto+Cod.Propio+Vigencia                            ","U","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GD3","3","GD3_FILIAL+GD3_CODTAB+GD3_CODTXD+GD3_CODTXC+DTOS(GD3_DATVIG)                                                                                                    ","Cod. tabela+Codigo+Tax/Dia Conv+Vigencia                              ","Cod. lista+Codigo+Tas/Dia Con+Vigencia                                ","Table Code+Codigo+Tas/Dia Con+Vigencia                                ","U","                                                                                                                                                                ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))

Function HS_AtTbPre(dDatDes, cLstCon, cLstEmp)
 Local aRecnoSM0 	:= {}
 Local lOpen     	:= .F.
 Local nI
 
 ProcRegua(1)
 IncProc("Verificando integridade dos dicion·rios....")
 If (lOpen := MyOpenSm0Ex(.T.) )
       
 	dbSelectArea("SM0")
 	dbGotop()
 	While !Eof()
 	 If SM0->M0_CODIGO $ AllTrim(cLstEmp)
    Aadd(aRecnoSM0,{Recno(),SM0->M0_CODIGO, SM0->M0_CODFIL})
   EndIf
    
 		DbSkip()
 	EndDo	
 	
 	For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			__cInternet := ""
		
   Processa({|| FS_TbPre(1, dDatDes, cLstCon), FS_TbPre(2, dDatDes, cLstCon), FS_TbPre(3, dDatDes, cLstCon)},"Processando tabelas de preco","Aguarde , atualizando tabelas de preco")
  
   RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex(.T.) )
				Exit
		 EndIf
		Next nI
 EndIf
 
 HS_MsgInf("AtualizaÁ„o de tabelas de preÁos concluÌda com sucesso.", "AtenÁ„o", "Atualizador GH128871")
 
Return()


Static Function FS_TbPre(nVez, dDatDes, cLstCon)

 Local cSql    := ""
 Local aTabPre := {}
 Local cTabPre := ""
 Local lAteUrg := .F.
 Local cAlias  := IIf(nVez == 1, "GD7", IIf(nVez == 2, "GE7", "GG7"))
 Local cPref   := IIf(nVez == 1, "GD7.GD7", IIf(nVez == 2, "GE7.GE7", "GG7.GG7"))
 Local cPrefCpo := IIf(nVez == 1, "GD7->GD7", IIf(nVez == 2, "GE7->GE7", "GG7->GG7"))
 Local nCountReg := 0, nTotalReg := 0, nAtualReg := 0
 Local cTabUpd := ""
 Local cInSql := HS_InSql(AllTrim(cLstCon), 3)
 
 ConOut("INICIO -- FS_TBPRE Data : [" + DToC(Date()) + "] Hora : [" + Time() + "]")
 
 DbSelectArea("GCY")
 DbSelectArea("GCZ")
 DbSelectArea(cAlias)
 
 cSql := "SELECT COUNT(*) NTOTREC " 
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 If !Empty(cInSql)
  cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_NRSEQG = " + cPref + "_NRSEQG AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf 
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 ProcRegua(TMPDES->NTOTREC)
 
 nTotalReg := TMPDES->NTOTREC
              
 DbSelectArea("TMPDES")
 DbCloseArea()
 
 cSql := "SELECT " + cPref + "_CODDES CODDES, " + cPref + "_CODLOC CODLOC, " + cPref + "_HORDES HORDES, " + cPref + "_CODCRM CODCRM, "
 cSql +=             cPref + "_CODATO CODATO, " + cPref + "_DATDES DATDES, " + cPref + "_SEQDES SEQDES, " + cAlias + ".R_E_C_N_O_ RECNO, "
 cSql +=             cPref + "_CODESP CODESP, " + cPref + "_DATDES URGDES, "
 cSql +=              "GCY.GCY_ATORIG ATORIG, GCY.GCY_IDADE IDADE, GCY.GCY_SEXO SEXO, GCY.GCY_ATENDI ATENDI, GCZ.GCZ_CODCON CODCON, GCZ.GCZ_CODPLA CODPLA " 
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_NRSEQG = " + cPref + "_NRSEQG "
 
 If !Empty(cInSql)
  cSql +=  "AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf  
 
 cSql +=  "JOIN " + RetSqlName("GCY") + " GCY ON GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*' AND GCY.GCY_REGATE = GCZ.GCZ_REGATE "
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 DbSelectArea("TMPDES")
 DbGotop()
 
 cTabUpd := RetSqlName(cAlias)
 
 While !TMPDES->(Eof())
  Begin Transaction
   
   nCountReg := 0
   While !TMPDES->(Eof()) .And. nCountReg <= 1024
    cTabPre := ""
    If !HS_ValDif(TMPDES->CODCON, TMPDES->CODPLA, "1", TMPDES->CODDES, STOD(TMPDES->DATDES))[1]                                                                                 
     If Len((aTabPre := HS_RTabPre("GC6", TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES)))) > 0
    
      cTabPre := aTabPre[1]
    
      lAteUrg := HS_FUrgDes(0, TMPDES->ATENDI, TMPDES->CODLOC, TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES), TMPDES->HORDES, TMPDES->URGDES)
    
      If HS_CPDifCon(TMPDES->ATENDI, TMPDES->CODCON, TMPDES->CODPLA, cTabPre, TMPDES->CODESP, TMPDES->CODDES, STOD(TMPDES->DATDES), TMPDES->HORDES, IIf(lAteUrg, "1", "0"), TMPDES->CODLOC)[3] > 0
       cTabPre := ""
      EndIf 
      
     EndIf
    EndIf 
    
    nAtualReg++
    IncProc("[" + cAlias + "] Atualizando despesas [" + AllTrim(Str(nAtualReg)) + "/" + AllTrim(Str(nTotalReg)) + "]")
    
    cSql := "UPDATE " + cTabUpd + " SET " + cAlias + "_TABELA = '" + PadR(cTabPre, 6) + "' WHERE R_E_C_N_O_ = " + AllTrim(Str(TMPDES->RECNO))
    TCSqlExec(cSql)
    
    nCountReg++
    
    TMPDES->(DbSkip())
   End
  
  End Transaction
  
  ConOut(cAlias + " -- FS_TBPRE Data : [" + DToC(Date()) + "] Hora : [" + Time() + "]")
 End 
 
 TMPDES->(DbCloseArea())
 
 DbSelectArea(cAlias)
  
 cAlias  := IIf(nVez == 1, "GD6", IIf(nVez == 2, "GE6", "GG6"))
 cPref   := IIf(nVez == 1, "GD6.GD6", IIf(nVez == 2, "GE6.GE6", "GG6.GG6"))
 cPrefCpo := IIf(nVez == 1, "GD6->GD6", IIf(nVez == 2, "GE6->GE6", "GG6->GG6"))
 
 cSql := "SELECT COUNT(*) NTOTREC "
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 
 If !Empty(cInSql)
  cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_NRSEQG = " + cPref + "_NRSEQG AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf 
  
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 ProcRegua(TMPDES->NTOTREC)
 
 nTotalReg := TMPDES->NTOTREC
 nAtualReg := 0
              
 DbSelectArea("TMPDES")
 DbCloseArea()
 
 cSql := "SELECT " + cPref + "_CODDES CODDES, " + cPref + "_CODLOC CODLOC, " + cPref + "_DATDES DATDES, " + cPref + "_SEQDES SEQDES, " 
 cSql +=           cAlias + ".R_E_C_N_O_ RECNO, GCZ.GCZ_CODCON CODCON, GCZ.GCZ_CODPLA CODPLA "
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_NRSEQG = " + cPref + "_NRSEQG "
 
 If !Empty(cInSql)
  cSql +=  "AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf
 
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 DbSelectArea("TMPDES")
 DbGotop()
 
 cTabUpd := RetSqlName(cAlias)
 
 While !TMPDES->(Eof())
  Begin Transaction
   
   nCountReg := 0
   While !TMPDES->(Eof()) .And. nCountReg <= 1024
    cTabPre := ""
    If !HS_ValDif(TMPDES->CODCON, TMPDES->CODPLA, "3", TMPDES->CODDES, STOD(TMPDES->DATDES))[1]
     If Len((aTabPre := HS_RTabPre("GD8", TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES)))) > 0
      cTabPre := aTabPre[1]
     EndIf
    EndIf 
    
    nAtualReg++
    IncProc("[" + cAlias + "] Atualizando despesas [" + AllTrim(Str(nAtualReg)) + "/" + AllTrim(Str(nTotalReg)) + "]")
    
    cSql := "UPDATE " + cTabUpd + " SET " + cAlias + "_TABELA = '" + PadR(cTabPre, 6) + "' WHERE R_E_C_N_O_ = " + AllTrim(Str(TMPDES->RECNO))
    TCSqlExec(cSql)
    
    nCountReg++
    
    TMPDES->(DbSkip())
   End
   
  End Transaction 
  
  ConOut(cAlias + " -- FS_TBPRE Data : [" + DToC(Date()) + "] Hora : [" + Time() + "]")
 End
 
 TMPDES->(DbCloseArea())
 
 DbSelectArea(cAlias)
 DbSelectArea("GCS")
 
 cAlias  := IIf(nVez == 1, "GD5", IIf(nVez == 2, "GE5", "GG5"))
 cPref   := IIf(nVez == 1, "GD5.GD5", IIf(nVez == 2, "GE5.GE5", "GG5.GG5"))
 cPrefCpo := IIf(nVez == 1, "GD5->GD5", IIf(nVez == 2, "GE5->GE5", "GG5->GG5"))
 
 cSql := "SELECT COUNT(*) NTOTREC "
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 
 If !Empty(cInSql)
  cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_NRSEQG = " + cPref + "_NRSEQG AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf
  
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 ProcRegua(TMPDES->NTOTREC)
 
 nTotalReg := TMPDES->NTOTREC
 nAtualReg := 0
              
 DbSelectArea("TMPDES")
 DbCloseArea()
 
 cSql := "SELECT " + cPref + "_CODDES CODDES, " + cPref + "_CODLOC CODLOC, " + cPref + "_DATDES DATDES, " + cPref + "_SEQDES SEQDES, " 
 cSql +=            cAlias + ".R_E_C_N_O_ RECNO, GBI.GBI_TIPO TIPO, GBI.GBI_TIPKIT TIPKIT, GCZ.GCZ_CODCON CODCON, GCZ.GCZ_CODPLA CODPLA "
 cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
 cSql +=  "JOIN " + RetSqlName("GCZ") + " GCZ ON GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND " + cPref + "_NRSEQG = GCZ.GCZ_NRSEQG "
 
 If !Empty(cInSql)
  cSql +=  "AND GCZ.GCZ_CODCON IN (" + cInSql + ") "
 EndIf 
 
 cSql +=  "JOIN " + RetSqlName("GBI") + " GBI ON GBI.GBI_FILIAL = '" + xFilial("GBI") + "' AND GBI.D_E_L_E_T_ <> '*' AND " + cPref + "_CODDES = GBI.GBI_PRODUT "
 cSql += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' AND " + cPref + "_DATDES >= '" + DTOS(dDatDes) + "' "
 
 cSql := ChangeQuery(cSql)
 TcQuery cSql NEW ALIAS "TMPDES"
 
 DbSelectArea("TMPDES")
 DbGotop()
 
 cTabUpd := RetSqlName(cAlias)
 
 While !TMPDES->(Eof())
  Begin Transaction
                   
   nCountReg := 0
   While !TMPDES->(Eof()) .And. nCountReg <= 1024
    cTabPre := ""
   
    If !HS_ValDif(TMPDES->CODCON, TMPDES->CODPLA, "0", TMPDES->CODDES, STOD(TMPDES->DATDES))[1]
     
     aTabPre := {}
   
     If     TMPDES->TIPO == "0" .Or. (TMPDES->TIPO == "4" .And. TMPDES->TIPKIT == "0") // 0-Materiais
 	    aTabPre := HS_RTabPre("GD9", TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES))
     ElseIf TMPDES->TIPO == "1" .Or. (TMPDES->TIPO == "4" .And. TMPDES->TIPKIT == "1") // 1-Medicamentos
    	 aTabPre := HS_RTabPre("GDA", TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES))
     ElseIf TMPDES->TIPO == "2" // 2-Rest./Frig.
     	aTabPre := HS_RTabPre("GDF", TMPDES->CODPLA, TMPDES->CODDES, STOD(TMPDES->DATDES))
     EndIf
     
     If Len(aTabPre) > 0
      cTabPre := aTabPre[1]
     EndIf
    
    EndIf
    
    nAtualReg++
    IncProc("[" + cAlias + "] Atualizando despesas [" + AllTrim(Str(nAtualReg)) + "/" + AllTrim(Str(nTotalReg)) + "]")
    
    cSql := "UPDATE " + cTabUpd + " SET " + cAlias + "_TABELA = '" + PadR(cTabPre, 6) + "' WHERE R_E_C_N_O_ = " + AllTrim(Str(TMPDES->RECNO))
    TCSqlExec(cSql)
    
    nCountReg++
   
    TMPDES->(DbSkip())
   End
  
  End Transaction 
  
  ConOut(cAlias + " -- FS_TBPRE Data : [" + DToC(Date()) + "] Hora : [" + Time() + "]")
 End
 
 TMPDES->(DbCloseArea())
 
 ConOut("FIM -- FS_TBPRE Data : [" + DToC(Date()) + "] Hora : [" + Time() + "]")
Return()