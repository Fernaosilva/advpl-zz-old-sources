#INCLUDE "protheus.ch"
#include "TopConn.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH133833  ≥ Autor ≥ MICROSIGA             ≥ Data ≥ 13/09/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao Principal                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GH133833() 

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP
Private lAtual_GAY   := .F. // Status se criou os campos
Private lAtual_GDV   := .F. // Status se criou os campos

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH133833]","Aguarde , processando preparaÁ„o dos arquivos")

If Select("SM0") > 0
 SM0->(DBCLOSEAREA())
EndIf

HS_AtuTab()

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH133833] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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

Static Function FS_RefGDV()
 Local aVetGDV 	:= {}
 Local nForCpo  := 0
 Local aArea    := GetArea() 

 aVetGDV := HS_ChvCrd({"GAY", "GDV"}, .F.)
 
 DbSelectArea("GDV")
 DbSetOrder(2)
 
 lAchou := DbSeek(xFilial("GDV") + GAY->GAY_TIPCRE + GAY->GAY_CODPRE + aVetGDV[1])
 RecLock("GDV", !lAchou)
 GDV->GDV_FILIAL := xFilial("GDV")
   
 If !lAchou
 	GDV->GDV_TIPCRE := GAY->GAY_TIPCRE    
  GDV->GDV_CODPRE := GAY->GAY_CODPRE
  GDV->GDV_PRIORI := "9999"
  
		For nForCpo := 1 To Len(aVetGDV[2])
   &("GDV->" + aVetGDV[2][nForCpo][1]) := aVetGDV[2][nForCpo][2]
  Next
 Endif 
  
 GDV->GDV_QTDREG := IIF(lAchou, GDV->GDV_QTDREG + 1, 1)
 MsUnlock()
   
 RestArea(aArea)
Return()    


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

// Cria grupo de perguntas HSM34M PAGAMENTO MÕNIMO
cPerg 									:= PADR("HSM34M",6)
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Referencia (MM/AAAA) ?        ","ø  Referencia (MM/AAAA) ?     ","Reference (MM/YYYY) ?         ","mv_ch1","C",07,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","04/2005                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Do Prestador ?                ","øDe Prestador ?               ","From Provider ?               ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Ate o Prestador ?             ","øAl Prestador ?               ","To Provider ?                 ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Do Medico ?                   ","ø Dr Medico ?                 ","From Doctor ?                 ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Ate o Medico ?                ","øA medico ?                   ","To Doctor ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Do Setor ?                    ","ø  De Sector ?                ","From Sector ?                 ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Ate o Setor ?                 ","ø Al  Sector ?                ","To Sector ?                   ","mv_ch7","C",02,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        ","      "})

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
    AADD(aHelpPor,"Informe o mÍs e o ano de referÍncia")
    AADD(aHelpPor,"a serem considerados.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de mÈdicos a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de MÈdicos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de mÈdicos a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de MÈdicos.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo ")
    AADD(aHelpPor,"de setores a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.       ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo de ")
    AADD(aHelpPor,"setores a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.       ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSM34P PLANT√O
cPerg 									:= PADR("HSM34P",6)
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Data fechamento (DD/MM/AA)?   ","øData fechamento (DD/MM/AA) ? ","Data fechamento (DD/MM/AA) ?  ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Do prestador ?                ","ø De Prestador ?              ","From Provider ?               ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","AtÈ o prestador ?             ","ø Al  Prestador ?             ","To Provider ?                 ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Do mÈdico ?                   ","ø De Medico ?                 ","From Doctor ?                 ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"05","AtÈ o mÈdico ?                ","ø Al  Medico ?                ","To Doctor ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Do setor ?                    ","ø De Centro de Costo ?        ","From Cost Center ?            ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"07","AtÈ setor ?                   ","ø A Centro de Costo ?         ","To Cost Center ?              ","mv_ch7","C",02,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","zzzzzzzzz                                                   ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        ","      "})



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
    AADD(aHelpPor,"Informe a data do fechamento.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de mÈdicos a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de MÈdicos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de mÈdicos a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de MÈdicos.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo ")
    AADD(aHelpPor,"de setores a ser considerado. ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.       ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo de ")
    AADD(aHelpPor,"setores a ser considerado.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.       ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


// Cria grupo de perguntas HSPR56
cPerg 									:= PADR("HSPR56",6)
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ",".                             ",".                             ","MV_CH1","D",08,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"02","AtÈ a data ?                  ",".                             ",".                             ","MV_CH2","D",08,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ",".                             ",".                             ","MV_CH3","C",02,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","AtÈ setor ?                   ",".                             ",".                             ","MV_CH4","C",02,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Pula p·gina ?                 ",".                             ",".                             ","MV_CH5","C",01,00,01,"C","                                                            ","MV_PAR05       ","Sim            ","               ","               ","                                                            ","               ","Nao            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ",".                             ",".                             ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@                                       ","      "})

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
    AADD(aHelpPor,"Informe a data inicial do perÌodo a    ")
    AADD(aHelpPor,"ser considerado na geraÁ„o do          ")
    AADD(aHelpPor,"relatÛrio.                             ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do perÌodo a ser  ")
    AADD(aHelpPor,"considerado na geraÁ„o do relatÛrio.   ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo  ")
    AADD(aHelpPor,"de setores a ser considerado na geraÁ„o")
    AADD(aHelpPor,"do relatÛrio. Tecla <F3>disponÌvel para")
    AADD(aHelpPor,"consulta ao Cadastro de Setores.       ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo de ")
    AADD(aHelpPor,"setores a ser considerado na geraÁ„o do")
    AADD(aHelpPor,"relatÛrio. Tecla <F3>disponÌvel para   ")
    AADD(aHelpPor,"consulta ao Cadastro de Setores.       ")
  ELSEIF i==5
    AADD(aHelpPor,"Determine se as informaÁıes ser„o      ")
    AADD(aHelpPor,"apresentadas em uma nova p·gina quando ")
    AADD(aHelpPor,"houver mudanÁa de setor.               ")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a impressora na qual dever· ser")
    AADD(aHelpPor,"impresso o relatÛrio. Tecla <F3>       ")
    AADD(aHelpPor,"disponÌvel para consulta ao Cadastro de")
    AADD(aHelpPor,"Impressoras.                           ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR55
cPerg 									:= PADR("HSPR55",6)
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ",".                             ",".                             ","MV_CH1","D",08,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"02","AtÈ a data ?                  ",".                             ",".                             ","MV_CH2","D",08,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","'31/12/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Do profissional ?             ",".                             ",".                             ","MV_CH3","C",06,00,01,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","Nao            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","AtÈ o profissional ?          ",".                             ",".                             ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ",".                             ",".                             ","MV_CH5","C",02,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"06","AtÈ o setor ?                 ",".                             ",".                             ","MV_CH6","C",02,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Tipo                          ",".                             ",".                             ","MV_CH7","N",01,00,01,"C","                                                            ","MV_PAR07       ","Inclusao       ","               ","               ","                                                            ","               ","Troca          ","               ","               ","                                                            ","               ","Falta          ","               ","               ","                                                            ","               ","Cancelado      ","               ","               ","                                                            ","               ","Todos          ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ",".                             ",".                             ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@                                       ","      "})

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
    AADD(aHelpPor,"Informe a data inicial do perÌodo a    ")
    AADD(aHelpPor,"ser considerado na geraÁ„o do          ")
    AADD(aHelpPor,"relatÛrio.                             ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do perÌodo a ser  ")
    AADD(aHelpPor,"considerado na geraÁ„o do relatÛrio.   ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo  ")
    AADD(aHelpPor,"de profissionais a ser considerado na  ")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.                  ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Profissionais.             ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo de ")
    AADD(aHelpPor,"profissionais a ser considerado na     ")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.                  ")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Profissionais.             ")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo  ")
    AADD(aHelpPor,"de setores a ser considerado na geraÁ„o")
    AADD(aHelpPor,"do relatÛrio. Tecla <F3>disponÌvel para")
    AADD(aHelpPor,"consulta ao Cadastro de Setores.       ")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo de ")
    AADD(aHelpPor,"setores a ser considerado na geraÁ„o do")
    AADD(aHelpPor,"relatÛrio. Tecla <F3>disponÌvel para   ")
    AADD(aHelpPor,"consulta ao Cadastro de Setores.       ")
  ELSEIF i==7
    AADD(aHelpPor,"Selecione o tipo de plant„o que dever· ")
    AADD(aHelpPor,"ser impresso no relatÛrio:             ")
    AADD(aHelpPor,"Inclus„o: somente os incluÌdos,        ")
    AADD(aHelpPor,"Troca: somente os que foram trocados   ")
    AADD(aHelpPor,"Falta: somente os que faltaram         ")
    AADD(aHelpPor,"Cancelado: somente os cancelados       ")
    AADD(aHelpPor,"Todos: todos os plantıes cadastrados.  ")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora na qual dever· ser")
    AADD(aHelpPor,"impresso o relatÛrio. Tecla <F3>       ")
    AADD(aHelpPor,"disponÌvel para consulta ao Cadastro de")
    AADD(aHelpPor,"Impressoras.                           ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR59
cPerg 									:= PADR("HSPR59",6)
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","ReferÍncia (MM/AAAA) ?        ",".                             ",".                             ","MV_CH1","C",07,00,00,"G","!Empty(MV_PAR01)                                            ","MV_PAR01       ","               ","               ","               ","07/2007                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Do prestador ?                ",".                             ",".                             ","MV_CH2","C",06,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","AtÈ prestador ?               ",".                             ",".                             ","MV_CH3","C",06,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Impressora ?                  ",".                             ",".                             ","MV_CH4","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@                                       ","      "})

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
    AADD(aHelpPor,"Digite o mÍs de referÍncia             ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo  ")
    AADD(aHelpPor,"de prestadores a ser considerado na    ")
    AADD(aHelpPor,"geraÁ„o do relatÛrio. Tecla <F3>       ")
    AADD(aHelpPor,"disponÌvel para consulta ao Cadastro de")
    AADD(aHelpPor,"Prestadores.                           ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo    ")
    AADD(aHelpPor,"de prestadores a ser considerado na    ")
    AADD(aHelpPor,"geraÁ„o do relatÛrio. Tecla <F3>       ")
    AADD(aHelpPor,"disponÌvel para consulta ao Cadastro de")
    AADD(aHelpPor,"Prestadores.                           ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a impressora na qual dever· ser")
    AADD(aHelpPor,"impresso o relatÛrio. Tecla <F3>       ")
    AADD(aHelpPor,"disponÌvel para consulta ao Cadastro de")
    AADD(aHelpPor,"Impressoras.                           ")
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
AADD(aRegs,{"GEU","\system\                                ","GEU010  ","RELACIONA PRESTDOR VLR PLANTAO","LISTA PRESTADOR VLR TURNO     ","LIST RENDERER VALUE SHFT      ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","S"})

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

aRegs  := {}
AADD(aRegs,{"GN3","\SYSTEM\                                ","GN3010  ","SETOR DE PLANTAO              ","SETOR DE PLANTAO              ","SETOR DE PLANTAO              ","Plantao                                 ","E",00," ","                                                                                                                                                                                                                                                          "," "})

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

aRegs  := {}
AADD(aRegs,{"GN4","\SYSTEM\                                ","GN4010  ","ESCALA DE PLANTAO             ","ESCALA DE PLANTAO             ","ESCALA DE PLANTAO             ","Plantao                                 ","E",00," ","                                                                                                                                                                                                                                                          "," "})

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

// Excluindo Campos
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GEX_CODCCU")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GEX_REFER")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GEF_TIPO")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GEU_DESCTT")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GEU_CODCTT")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GEG_LOGARQ")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GEF_VALTET")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GDV_CDPREX")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GDV_CDCRMX")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("GDV_NOMMED")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GN3_FILIAL")
	aRegs  := {}
	AADD(aRegs,{"GN3","01","GN3_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","02","GN3_NRSEQP","C",06,00,"Codigo      ","Sq. Set. Pla","Sq. Set. Pla","Nro. Seq. Setor Plantao  ","Nro. Seq. Setor Plantao  ","Nro. Seq. Setor Plantao  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetSxENum('GN3', 'GN3_NRSEQP',,1)                                                                                               ","      ",01,"˛¿"," "," ","U","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","03","GN3_CODLOC","C",02,00,"Setor       ","Cod. Local  ","Cod. Local  ","Cod. Setor de Atendimento","Cod. Setor de Atendimento","Cod. Setor de Atendimento","                                             ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GCS   ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","04","GN3_NOMLOC","C",40,00,"Descricao   ","Nome Local  ","Nome Local  ","Nome Local Atendimento   ","Nome Local Atendimento   ","Nome Local Atendimento   ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_INIPADR('GCS',1,GN3->GN3_CODLOC,'GCS_NOMLOC')                                                                                ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GCS',1,GN3->GN3_CODLOC,'GCS_NOMLOC')                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","05","GN3_DATINI","D",08,00,"Data inicio ","Data Inicio ","Data Inicio ","Data Inicio              ","Data Inicio              ","Data Inicio              ","@D                                           ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","06","GN3_DATFIN","D",08,00,"Data final  ","Data Final  ","Data Final  ","Data Final               ","Data Final               ","Data Final               ","@D                                           ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","07","GN3_HORINI","C",05,00,"Hora inicio ","Hora Inicial","Hora Inicial","Hora Inicial             ","Hora Inicial             ","Hora Inicial             ","99:99                                        ","HS_VLDHORA(M->GN3_HORINI) .AND. HS_VLDAC3()                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN3","08","GN3_HORFIN","C",05,00,"Hora final  ","Hora Final  ","Hora Final  ","Hora Final               ","Hora Final               ","Hora Final               ","99:99                                        ","HS_VLDHORA(M->GN3_HORFIN) .AND. HS_VLDAC3()                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	HS_Ajusta(aRegs, @aArqUpd, @cTexto)

 //HELP - GN3_NRSEQP
	aHelp := { "N˙mero sequencial do setor de plant„o",;
	           "gerado pelo sistema e sem permiss„o",;
	           "para alteraÁ„o pelo usu·rio."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_NRSEQP"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN3_CODLOC
	aHelp := { "Informe o setor a ser considerado na",;
	           "regra do plant„o.",;
	           "Tecla <F3>disponÌvel para consulta ao",;
	           "Cadastro de Setores."}

	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_CODLOC"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN3_DATINI
	aHelp := { "Informe a data de inÌcio do perÌodo de",;
	           "plant„o."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_DATINI"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN3_HORINI
	aHelp := { "Informe a hora de inÌcio do perÌodo de",;
	           "plant„o. O formato dever· ser HH:MM."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_HORINI"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN3_DATFIN
	aHelp := { "Informe a data final do perÌodo de",;
	           "plant„o."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_DATFIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN3_HORFIN
	aHelp := { "Informe a hora final do perÌodo de",;
	           "plant„o. O formato dever· ser HH:MM."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_HORFIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

Endif

DbSelectArea("SX3")
DbSetOrder(2)
	aRegs  := {}

	AADD(aRegs,{"GN4","01","GN4_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","02","GN4_NRSEQP","C",06,00,"Nro.seq.plan","Nro.Seq.Plan","Nro.Seq.Plan","Nro. Seq. Setor Plantao  ","Nro. Seq. Setor Plantao  ","Nro. Seq. Setor Plantao  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","U","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","03","GN4_NRSEQE","C",03,00,"Sequencial  ","Nr. Seq. Esc","Nr. Seq. Esc","Nro. Seq. Escala Plantao ","Nro. Seq. Escala Plantao ","Nro. Seq. Escala Plantao ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","04","GN4_CODLOC","C",02,00,"Cod. loc. at","Cod. Loc. At","Cod. Loc. At","Codigo Local Atendimento ","Codigo Local Atendimento ","Codigo Local Atendimento ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","V","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","05","GN4_NOMLOC","C",40,00,"Local atend.","Local Atend.","Local Atend.","Local de Atendimento     ","Local de Atendimento     ","Local de Atendimento     ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","06","GN4_DATINI","D",08,00,"Data inicio ","Data Inicio ","Data Inicio ","Data Inicio              ","Data Inicio              ","Data Inicio              ","@D                                           ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","CTOD('  /  /  ')                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","07","GN4_HORINI","C",05,00,"Hora inicio ","Hora Inic.  ","Hora Inic.  ","Hora Inicio              ","Hora Inicio              ","Hora Inicio              ","99:99                                        ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","08","GN4_DATFIN","D",08,00,"Data final  ","Data Final  ","Data Final  ","Data Final               ","Data Final               ","Data Final               ","@D                                           ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","CTOD('  /  /  ')                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","09","GN4_HORFIN","C",05,00,"Hora final  ","Hora Final  ","Hora Final  ","Hora Final               ","Hora Final               ","Hora Final               ","99:99                                        ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","lAltera                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","10","GN4_CODCRM","C",06,00,"CRM         ","CRM         ","CRM         ","CRM                      ","CRM                      ","CRM                      ","@!                                           ","HS_VLDAC3()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","MED   ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","11","GN4_NOMMED","C",30,00,"Nome        ","Nome Prof.  ","Nome Medico ","Nome do Profissional     ","Nome do Profissional     ","Nome do Profissional     ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_INIPADR('SRA',11,GN4->GN4_CODCRM,'RA_NOME')                                                                                  ","      ",01,"˛¿"," "," ","S","S","V","V","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","12","GN4_OBSGER","M",10,00,"Obs. geral  ","Obs. Geral  ","Obs. Geral  ","Observacao Geral         ","Observacao Geral         ","Observacao Geral         ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","13","GN4_PROSUB","C",06,00,"CRM subst.  ","Prof. Subst.","Prof. Subst.","Profissional Substituido ","Profissional Substituido ","Profissional Substituido ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","14","GN4_NOMSUB","C",30,00,"Nome        ","Nome Pro Sub","Nome Pro Sub","Nome Prof. Substituido   ","Nome Prof. Substituido   ","Nome Prof. Substituido   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_INIPADR('SRA',11,GN4->GN4_PROSUB,'RA_NOME')                                                                                  ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","15","GN4_STATUS","C",01,00,"Status      ","Status      ","Status      ","Status                   ","Status                   ","Status                   ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","16","GN4_OBSERV","C",50,00,"Observacao  ","Observacao  ","Observacao  ","Observacao               ","Observacao               ","Observacao               ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","17","GN4_NREXTM","C",08,00,"Num. extrato","Num.Ext.Pgto","Num.Ext.Pgto","Numero do Extrato de Pgto","Numero do Extrato de Pgto","Numero do Extrato de Pgto","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ",".F.                                                         ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","18","GN4_VLRDIU","N",10,02,"Vlr. diurno ","Vlr Diurno  ","Vlr Diurno  ","Valor Diurno             ","Valor Diurno             ","Valor Diurno             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","19","GN4_VLRNOT","N",10,02,"Vlr. noturno","Vlr Noturno ","Vlr Noturno ","Valor Noturno            ","Valor Noturno            ","Valor Noturno            ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",00,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","20","GN4_VLRFER","N",10,02,"Vlr. feriado","Vlr Feriado ","Vlr Feriado ","Valor Feriado            ","Valor Feriado            ","Valor Feriado            ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","21","GN4_FATORH","N",02,00,"Fator hora  ","Fator Hora  ","Fator Hora  ","Fator Hora               ","Fator Hora               ","Fator Hora               ","99                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","22","GN4_QTDDIU","N",05,02,"Qtd. diurno ","Qtd Diurno  ","Qtd Diurno  ","Qtd. horas diurno        ","Qtd. horas diurno        ","Qtd. horas diurno        ","                                             ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","23","GN4_QTDNOT","N",05,02,"Qtd. noturno","Qtd Noturno ","Qtd Noturno ","Qtd. horas noturno       ","Qtd. horas noturno       ","Qtd. horas noturno       ","                                             ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",00,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","24","GN4_QTDFER","N",05,02,"Qtd. feriado","Qtd Feriado ","Qtd Feriado ","Qtd. horas feriado       ","Qtd. horas feriado       ","Qtd. horas feriado       ","                                             ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","25","GN4_DATREF","D",08,00,"Data ref.   ","Data ref.   ","Data ref.   ","Data de Referencia       ","Data de Referencia       ","Data de Referencia       ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GN4","26","GN4_VLRTOT","N",10,02,"Vlr. total  ","Vlr. total  ","Vlr. total  ","Valor total              ","Valor total              ","Valor total              ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

	HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

 //HELP - GN4_NRSEQE
	aHelp := { "N˙mero sequencial da escala de plant„o",;
	           "gerado pelo sistema e sem permiss„o",;                                                                                 
	           "para alteraÁ„o pelo usu·rio."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN3_NRSEQE"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_DATINI
	aHelp := { "Informe a data de inÌcio do perÌodo de",;
	           "plant„o. Esta data deve estar entre a",;
	           "data de inÌcio e data final definida",;
	           "para o setor."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_DATINI"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_HORINI
	aHelp := { "Informe a hora de inÌcio do perÌodo de",;
	           "plant„o. O formato dever· ser HH:MM."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_HORINI"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_DATFIN
	aHelp := { "Informe a data final do perÌodo de",;
	           "plant„o.Esta data deve estar entre a",;
	           "data de inÌcio e data final definida",;
	           "para o setor."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_DATFIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_HORFIN
	aHelp := { "Informe a hora final do perÌodo de",;
	           "plant„o. O formato dever· ser HH:MM."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_HORFIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_CODCRM
	aHelp := { "Informe o CRM do profissional ou",;
	           "selecione no cadastro.",;
	           "Tecla <F3>disponÌvel para consulta ao",;
	           "Cadastro de Profissionais."}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_CODCRM"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_NOMMED
	aHelp := { "Nome do profissional escalado para o",;
	           "plant„o"}
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_NOMMED"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_OBSGER
	aHelp := { "Exibe as informaÁıes de troca, falta,",;
	           "cancelamento que foram efetuadas no",;
	           "plant„o." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_OBSGER"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_PROSUB
	aHelp := { "CRM do profissional que foi substituÌdo",;
	           "na operaÁ„o de troca." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_PROSUB"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_NOMSUB
	aHelp := { "Nome do profissional que foi substituÌdo",;
	           "na operaÁ„o de troca." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_NOMSUB"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_STATUS
	aHelp := { "0-incluÌdo 1-troca 2-falta 3-cancelado" }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_STATUS"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_OBSERV
	aHelp := { "Guarda temporariamente o motivo da troca",;
	           "falta ou cancelamento." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_OBSERV"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GN4_NREXTM
	aHelp := { "N˙mero do extrato mÈdico." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GN4_NREXTM"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

DbSelectArea("SX3")
DbSetOrder(2)

	aRegs  := {}
	AADD(aRegs,{"GAZ","26","GAZ_CTRLOC","C",01,00,"Contr.setor ","Contr.Setor ","Contr.Setor ","Controle por Setor       ","Controle Setor           ","Controle Setor           ","@!                                           ","Pertence('01') .And. IIf( M->GAZ_CTRLOC == '1',oGEU:oBrowse:Enable(),oGEU:oBrowse:Disable())                                    ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","'0'                                                                                                                             ","      ",01,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","27","GAZ_VLRDIU","N",10,02,"Vlr. diurno ","Vlr Diurno  ","Vlr Diurno  ","Valor Diurno             ","Valor Diurno             ","Valor Diurno             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","28","GAZ_VLRNOT","N",10,02,"Vlr. noturno","Vlr Noturno ","Vlr Noturno ","Valor Noturno            ","Valor Noturno            ","Valor Noturno            ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",00,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","29","GAZ_VLRFER","N",10,02,"Vlr. feriado","Vlr Feriado ","Vlr Feriado ","Valor Feriado            ","Valor Feriado            ","Valor Feriado            ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","30","GAZ_FATORH","N",02,00,"Fator hora  ","Fator Hora  ","Fator Hora  ","Fator Hora               ","Fator Hora               ","Fator Hora               ","99                                           ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","31","GAZ_CTLOCM","C",01,00,"Contr.setor ","Contr.Setor ","Contr.Setor ","Ctrl por Setor (min/teto)","Controle Setor           ","Controle Setor           ","@!                                           ","Pertence('012') .And. IIf( M->GAZ_CTLOCM == '1',oGEF:oBrowse:Enable(),oGEF:oBrowse:Disable())                                   ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","'0'                                                                                                                             ","      ",01,"˛¿"," "," ","S","N","A","R","N","                                                                                                                                ","0=Nao;1=Sim;2=Sem controle                                                                                                      ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","32","GAZ_VALMIN","N",10,02,"Valor minimo","Valor minimo","Valor minimo","Valor Minimo             ","Valor Minimo             ","Valor Minimo             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","33","GAZ_VLMIND","N",10,02,"Vl. min/dia ","Vr min/dia  ","Vr min/dia  ","Valor Minimo Diario      ","Valor Minimo Diario      ","Valor Minimo Diario      ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","34","GAZ_VALMAX","N",10,02,"Valor maximo","Valor Maximo","Valor Maximo","Valor Maximo             ","Valor Maximo             ","Valor Maximo             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GAZ","35","GAZ_VLMAXD","N",10,02,"Vl. max/dia ","Vr max/dia  ","Vr max/dia  ","Valor Maximo Diario      ","Valor Maximo Diario      ","Valor Maximo Diario      ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

	HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

 //HELP - GAZ_CTRLOC
	aHelp := { "Informe se o controle dos valores de",;
	           "plant„o ser· feito por setores.",;
	           "Se 'Sim', informe na ·rea inferior da",;
	           "tela os setores e seus respectivos",;
	           "valores, se 'N„o', informe a seguir." }
 
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_CTRLOC"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VLRDIU
	aHelp := { "Informe o valor pago pelo plant„o",;
	           "realizado nos hor·rios diurnos." } 
	           
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VLRDIU"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VLRNOT
	aHelp := { "Informe o valor pago pelo plant„o",;
	           "realizado nos hor·rios noturnos." }
 
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VLRNOT"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VLRFER
	aHelp := { "Informe o valor pago pelo plant„o",;
	           "realizado nos feriados." } 
        
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VLRFER"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_FATORH
	aHelp := { "Informe o fator para o c·lculo da hora,",;
	           "a ser dividido pelos valores informados",;
	           "nos campos anteriores: 'Vlr. diurno',",;
	           "'Vlr. noturno' e 'Vlr. feriado'. Este",;
	           "fator definir· o valor a ser repassado",;
	           "pelos hor·rios de plant„o." } 
          
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_FATORH"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GAZ_CTLOCM
	aHelp := { "Informe se o controle dos valores de",;
	           "pagamento mÌnimo/ teto ser„o feitos por",;
	           "setor. Se 'Sim', informe na ·rea",;
	           "inferior da tela os setores e seus",;
	           "respectivos valores, 'N„o', informe",;
	           "apenas os campos a seguir e estes",;
	           "valores ser„o v·lidos para todos os",;
	           "profissionais deste Prestador, ou 'Sem",;
	           "controle', para indicar que n„o haver·",;
	           "pagamento mÌnimo/ teto." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_CTLOCM"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VALMIN
	aHelp := { "Informe o valor mÌnimo mensal a ser",;
	           "repassado aos profissionais deste",;
	           "prestador." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VALMIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VLMIND
	aHelp := { "Informe o valor mÌnimo di·rio a ser",;
	           "repassado aos profissionais deste",;
	           "Prestador." }
 
 aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VLMIND"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VALMAX
	aHelp := { "Informe o valor m·ximo mensal a ser",;
	           "repassado aos profissionais deste",;
	           "Prestador." }

	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VALMAX"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GAZ_VLMAXD
	aHelp := { "Informe o valor m·ximo di·rio a ser",;
	           "repassado aos profissionais deste",;
	           "Prestador." }

	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GAZ_VLMAXD"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GEG_DATFEC")
	aRegs  := {}
	AADD(aRegs,{"GEG","05","GEG_DATFEC","D",08,00,"Data fecham.","Fecha cierre","Closing date","Data do Fechamento       ","Fecha de Cierre          ","Closing date             ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GEG","06","GEG_HORFEC","C",05,00,"Hora fecham.","Hora cierre ","Time Closure","Hora do Fechamento       ","Hora de cierre           ","Time of Closure          ","99:99                                        ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GEG","07","GEG_USUFEC","C",15,00,"Usu. fecham.","Usr. Cierre ","User Clos.  ","Usuario do Fechamento    ","Usuario del cierre       ","User of Closure          ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GEG","34","GEG_VALMAX","N",10,02,"Valor maximo","Valor Maximo","Valor Maximo","Valor Maximo             ","Valor Maximo             ","Valor Maximo             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

	HS_Ajusta(aRegs, @aArqUpd, @cTexto)

Endif

aCReord  := {{"GEF_VALMIN", "GEF_NOMLOC"},;
             {"GEF_VALMAX", "GEF_VLMIND"},;
             {"GEF_VLMAXD", "GEF_VALMAX"},;
             {"GEF_NUMSEQ", "GEF_CODPRE"}}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GEF_VALMIN")
	 aRegs  := {}
		AADD(aRegs,{"GEF","05","GEF_VALMIN","N",10,02,"Valor minimo","Valor minimo","Valor minimo","Valor Minimo             ","Valor Minimo             ","Valor Minimo             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
		AADD(aRegs,{"GEF","08","GEF_VALMAX","N",10,02,"Valor maximo","Valor maximo","Valor Maximo","Valor Maximo             ","Valor Maximo             ","Valor Maximo             ","@E 9,999,999.99                              ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
		AADD(aRegs,{"GEF","09","GEF_VLMAXD","N",10,02,"Vl. max/dia ","Vr max/dia  ","Valor MaxDia","Valor Maximo Diario      ","Valor Maximo Diario      ","Valor Maximo Diario      "," @E 9,999,999.99                             ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
		AADD(aRegs,{"GEF","30","GEF_NUMSEQ","C",06,00,"Sequencial  ","Sequencial  ","Sequancial  ","Numero Sequencial        ","Numero Sequencial        ","Numero Sequencial        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","U","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

	 HS_Reorden("GEF", aCReord,, @aRegs)
 	HS_Ajusta(aRegs, @aArqUpd, @cTexto)

 //HELP - GEF_VALMIN
	aHelp := { "Informe o valor mÌnimo mensal a ser",;
												"pago aos profissionais atendentes" ,;
												"neste setor."}  
									
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GEF_VALMIN"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GEF_VLMIND
	aHelp := { "Informe o valor mÌnimo di·rio a ser",;
												"pago aos profissionais atendentes",;
												"neste setor." } 
 
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes
 
	aHelpI := {}

	cHelp := "GEF_VLMIND"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GEF_VALMAX
	aHelp := { "Informe o valor m·ximo mensal a ser",;
	           "pago aos profissionais atendentes",;
	           "neste setor." }
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GEF_VALMAX"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GEF_VLMAXD
	aHelp := { "Informe o valor m·ximo di·rio a ser",;
	           "pago aos profissionais atendentes",;
	           "neste setor." }
  	           
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GEF_VLMAXD"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

EndIf


aCReord := {}
aCReord := {{"GEU_NUMSEQ", "GEU_FILIAL"},;
            {"GEU_CODLOC", "GEU_NUMSEQ"},;
            {"GEU_NOMLOC", "GEU_CODLOC"}}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GEU_CODLOC")
 aRegs  := {}

 AADD(aRegs,{"GEU","02","GEU_CODLOC","C",02,00,"Setor       ","Setor       ","Setor       ","Setor                    ","Setor                    ","Setor                    ","@!                                           ","HS_VLDA32(5)                                                                                                                    ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GCS   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GEU","03","GEU_NOMLOC","C",30,00,"Descr. setor","Descr. setor","Desc.Setor  ","Descricao do Setor       ","Descricao do Setor       ","Descricao do Setor       ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","IIF(!INCLUI,POSICIONE('GCS', 1, XFILIAL('GCS') + GEU->GEU_CODLOC, 'GCS_NOMLOC'), '')                                            ","      ",01,"˛¿"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GEU","30","GEU_NUMSEQ","C",06,00,"Sequencial  ","Sequencial  ","Sequencial  ","Numero Sequencial        ","Numero Sequencial        ","Numero Sequencial        ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","U","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

 HS_Reorden("GEU", aCReord,, @aRegs)
	HS_Ajusta(aRegs, @aArqUpd, @cTexto)

 //HELP - GEU_CODLOC
	aHelp := { "Caso vocÍ tenha informado 'Sim' no",;
	           "campo 'Controla setor', informe os",;
	           "setores a serem considerados os valores",;
	           "de plant„o e seus respectivos valores.",;
	           "Tecla <F3> disponÌvel para consulta ao",;
	           "Cadastro de Setores."}  
                 
	aHelpE := {} //Solicitado ao traducao ao centra de traducoes

	aHelpI := {}

	cHelp := "GEU_CODLOC"

	PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

EndIf

aRegs  := {}
AADD(aRegs,{"GEU","06","GEU_VLRMAT","N",10,02,"Vlr.diurno  ","Vlr.Diurno  ","Val.Day     ","valor plantao diurno     ","valor turno matutino     ","Day duty value           ","9999999.99                                   ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GEU","07","GEU_VLRNOT","N",10,02,"Vlr.noturno ","Vlr Nocturno","Val Night   ","Valor do plantao noturno ","Valor turno nocturno     ","Night duty value         ","9999999.99                                   ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GEU","08","GEU_VLRFER","N",10,02,"Vlr.feriado ","Vlr.Feriado ","Val.Holiday ","valor do planto no feriad","valor de turno en feriado","Holiday duty value       ","9999999.99                                   ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_TITULO"})

 
//HELP - GEU_VLRMAT
aHelp := { "Informe o valor pago pelo plant„o",;
           "realizado nos hor·rios diurnos deste",;
           "setor." }
                       
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEU_VLRMAT"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GEU_VLRNOT
aHelp := { "Informe o valor pago pelo plant„o",;
           "realizado nos hor·rios noturnos deste",;
           "setor." }
                      
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEU_VLRNOT"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GEU_VLRFER
aHelp := { "Informe o valor pago pelo plant„o",;
           "realizado nos feriados neste setor." }
                       
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEU_VLRFER"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GEU_FATORH
aHelp := { "Informe o fator para o c·lculo da hora,",;
           "a ser dividido pelos valores informados",;
           "nos campos anteriores: 'Vlr. diurno',",;
           "'Vlr. noturno' e 'Vlr. feriado'. Este",;
           "fator definir· o valor a ser repassado",;
           "pelos hor·rios de plant„o realizados",;
           "neste setor." }
                     
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEU_FATORH"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



aRegs  := {}
AADD(aRegs,{"GEU","11","GEU_VIGENC","D",08,00,"Vigencia    ","Vigencia    ","Effect      ","Data de Vigencia         ","Vigencia                 ","Effect                   ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","dDataBase                                                                                                                       ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_TITULO","X3_DESCRIC","X3_RELACAO"})

//HELP - GEU_VIGENC
aHelp := { "Informe a data a partir da qual a regra",;
           "informada para o plant„o neste setor",;
           "ser· v·lida." }
                       
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEU_VIGENC"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)  

aRegs  := {}
AADD(aRegs,{"GEF","04","GEF_NOMLOC","C",40,00,"Descricao   ","Descripcion ","Description ","Descricao Local Atendim. ","Descrip. Local Atenc.    ","Service place description","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_X3RELAC('GCS',1,'GEF_CODLOC','GCS_NOMLOC')                                                                                   ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_RELACAO","X3_INIBRW",,"X3_RESERV"})

aRegs  := {}
AADD(aRegs,{"GEF","03","GEF_CODLOC","C",02,00,"Setor       ","Sector      ","Sector      ","Codigo Setor             ","Codigo Sector            ","Sector Code              ","@!                                           ","HS_VLDA32(4)                                                                                                                    ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GCS   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_VALID","X3_USADO","X3_RESERV"})

//HELP - GEF_CODLOC
aHelp := { "Caso vocÍ tenha informado 'Sim' no",;
           "campo 'Controla setor', informe os",;
           "setores a serem considerados os valores",;
           "de plant„o e seus respectivos valores.",;
           "Tecla <F3> disponÌvel para consulta ao",;
           "Cadastro de Setores." }
                       
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEF_CODLOC"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GEF","13","GEF_DATVIG","D",08,00,"Vigencia    ","Fc. Vigencia","Validity Dt ","Data de Vigencia         ","Fecha de Vigencia        ","Validity Date            ","@D                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","dDataBase                                                                                                                       ","      ",01,"ÉÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_PICTURE"}) 

//HELP - GEF_DATVIG
aHelp := { "Informe a data a partir da qual a regra",;
           "informada para o pagamento mÌnimo/ teto",;
           "neste setor ser· v·lida." }
                 
aHelpE := {} //Solicitado ao traducao ao centra de traducoes

aHelpI := {}

cHelp := "GEF_DATVIG"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GEF","06","GEF_VLMIND","N",10,02,"Vl min/dia  ","Vl min/dia  ","Day Min.Val.","Valor Minimo Diario      ","Valor Minimo Diario      ","Daily Minimum Value      ","@E 9999,999.99                               ","Positivo()                                                                                                                      ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","0                                                                                                                               ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_WHEN","X3_TITULO"})



aCReord := {}
aCReord := {{"GAY_CODSEQ", "GAY_FILIAL"},;
												{"GAY_TIPCRE", "GAY_CODSEQ"},;
												{"GAY_CODPRE", "GAY_TIPCRE"},;
												{"GAY_NOMPRE", "GAY_CODPRE"},;
												{"GAY_CODCON", "GAY_NOMPRE"},; 
												{"GAY_NOMCON", "GAY_CODCON"},;
												{"GAY_CODPLA", "GAY_NOMCON"},;
												{"GAY_DESPLA", "GAY_CODPLA"},;   
												{"GAY_CODCRM", "GAY_DESPLA"},;
												{"GAY_NOMMED", "GAY_CODCRM"},;
												{"GAY_CODLOC", "GAY_NOMMED"},;
												{"GAY_NOMLOC", "GAY_CODLOC"},;
												{"GAY_CODESP", "GAY_NOMLOC"},;
												{"GAY_NOMESP", "GAY_CODESP"},;
												{"GAY_CODGPA", "GAY_NOMESP"},;
												{"GAY_DESGPA", "GAY_CODGPA"},;
												{"GAY_CODPRO", "GAY_DESGPA"},;
												{"GAY_DESPRO", "GAY_CODPRO"},;
												{"GAY_CODATO", "GAY_DESPRO"},;
												{"GAY_DESATO", "GAY_CODATO"},;
												{"GAY_DATVLD", "GAY_DESATO"},;
												{"GAY_LOGARQ", "GAY_DATVLD"}}
											
																	
												
DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GAY_TIPCRE")
	lAtual_GAY := .T. // Indica que deve ser atualizada a tabela
	aRegs  := {}
 AADD(aRegs,{"GAY","03","GAY_TIPCRE","C",01,00,"Tipo cred.  ","Tipo cred.  ","Tipo Cred.  ","Tipo Credenciamento      ","Tipo Credenciamento      ","Tipo Credenciamento      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'0'                                                                                                                             ","      ",01,"˛¿"," "," "," ","S","A","R","Ä","                                                                                                                                ","0=Normal;1=Plantao                                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 HS_Reorden("GAY", aCReord,, @aRegs)
	HS_Ajusta(aRegs, @aArqUpd, @cTexto,{"X3_ORDEM"})
Endif
aRegs := {}
AADD(aRegs,{"GAY","02","GAY_CODSEQ","C",10,00,"Codigo      ","Codigo      ","Code        ","Codigo do Credenciamento ","Codigo de Credenciamiento","Qualification code       ","@!                                           ","ExistChav('GAY', M->GAY_CODSEQ)                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","IF(INCLUI,GetSX8Num('GAY','GAY_CODSEQ',,5),GAY_CODSEQ)                                                                          ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto,{"X3_ORDEM"}, {"X3_RELACAO"})

aCReord := {}
aCReord := {{"GDV_TIPCRE", "GDV_FILIAL"},;
            {"GDV_CODPRE", "GDV_TIPCRE"},;
            {"GDV_NOMPRE", "GDV_CODPRE"},;
            {"GDV_PRIORI", "GDV_NOMPRE"},;
            {"GDV_CODATO", "GDV_PRIORI"},;
            {"GDV_CODPRO", "GDV_CODATO"},;
            {"GDV_CODGPA", "GDV_CODPRO"},;
            {"GDV_CODESP", "GDV_CODGPA"},;
            {"GDV_CODLOC", "GDV_CODESP"},;
            {"GDV_CODCRM", "GDV_CODLOC"},;
            {"GDV_CODPLA", "GDV_CODCRM"},;
            {"GDV_CODCON", "GDV_CODPLA"},;
            {"GDV_QTDREG", "GDV_CODCON"},;
            {"GDV_LOGARQ", "GDV_QTDREG"}}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GDV_TIPCRE")
 lAtual_GDV := .T. // Indica que deve ser atualizada a tabela
	aRegs  := {}
	AADD(aRegs,{"GDV","04","GDV_TIPCRE","C",01,00,"Tipo cred.  ","Tipo cred.  ","Tipo Cred.  ","Tipo Credenciamento      ","Tipo Credenciamento      ","Tipo Credenciamento      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Normal;1=Plantao                                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 HS_Reorden("GDV", aCReord,, @aRegs)
	HS_Ajusta(aRegs, @aArqUpd, @cTexto,{"X3_ORDEM"})
Endif

aRegs  := {}
AADD(aRegs,{"GDV","02","GDV_CODPRE","C",06,00,"Prestador   ","Prestador   ","Renderer    ","Codigo do Prestador      ","Codigo del Prestador     ","Renderer Code            ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"áÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GDV","03","GDV_NOMPRE","C",30,00,"Nome        ","Nombre      ","Name        ","Nome do Prestador        ","Nombre del Prestador     ","Renderer Name            ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,Posicione('GAZ',1,xFilial('GAZ')+GDV->GDV_CODPRE,'GAZ_FANPRE'),'')                                                   ","      ",01,"ÜÄ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GAZ',1,xFilial('GAZ')+GDV->GDV_CODPRE,'GAZ_FANPRE')                  ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto,{"X3_ORDEM"})


aCReord := {}
aCReord := {{"GEX_CODLOC", "GEX_CODPRE"},;
            {"GEX_DATREF", "GEX_CODLOC"}}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GEX_CODLOC")
	aRegs  := {}
	AADD(aRegs,{"GEX","03","GEX_CODLOC","C",02,00,"Setor       ","Setor       ","Setor       ","Setor                    ","Setor                    ","Setor                    ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GEX","04","GEX_DATREF","D",08,00,"Data ref.   ","Data ref.   ","Data ref.   ","Data de Referencia       ","Data de Referencia       ","Data de Referencia       ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 HS_Reorden("GEX", aCReord,, @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)
Endif

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX6  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX6()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"  ","MV_INIDIA ","C","HSP-Hora inicial para periodo diurno (HH:MM)      ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","U"," "})
AADD(aRegs,{"  ","MV_FIMDIA ","C","HSP-Hora final para periodo diurno (HH:MM)        ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","U"," "})

dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX6", lInclui)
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

// Excluindo Par‚metro
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek("  MV_EVEDIUR")
 RecLock("SX6", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("  MV_EVENOTU")
 RecLock("SX6", .F.)
  DbDelete()
 MsUnlock()
EndIf
If DbSeek("  MV_EVEFERI")
 RecLock("SX6", .F.)
  DbDelete()
 MsUnlock()
EndIf

RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))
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
AADD(aRegs,{"GN3","1","GN3_FILIAL+GN3_NRSEQP                                                                                                                                           ","Filial+Sq. Set. Pla                                                   ","Filial+Sq. Set. Pla                                                   ","Filial+Sq. Set. Pla                                                   ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GN3","2","GN3_FILIAL+GN3_DATINI+GN3_HORINI                                                                                                                                ","Data Inicio+Hora Inicial                                              ","Data Inicio+Hora Inicial                                              ","Data Inicio+Hora Inicial                                              ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GN3","3","GN3_FILIAL+GN3_CODLOC+GN3_DATINI+GN3_HORINI                                                                                                                     ","Cod. Local+Data Inicio+Hora Inicial                                   ","Cod. Local+Data Inicio+Hora Inicial                                   ","Cod. Local+Data Inicio+Hora Inicial                                   ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GN4","1","GN4_FILIAL+GN4_NRSEQP+GN4_NRSEQE                                                                                                                                ","Nro.Seq.Plan+Nr. Seq. Esc                                             ","Nro.Seq.Plan+Nr. Seq. Esc                                             ","Nro.Seq.Plan+Nr. Seq. Esc                                             ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GN4","2","GN4_FILIAL+GN4_CODCRM+GN4_DATINI+GN4_HORINI                                                                                                                     ","CRM+Data Inicio+Hora Inic.                                            ","CRM+Data Inicio+Hora Inic.                                            ","CRM+Data Inicio+Hora Inic.                                            ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GEF","1","GEF_FILIAL+GEF_CODPRE+GEF_CODLOC+DTOS(GEF_DATVIG)                                                                                                               ","Sequencial + Prestador + Setor + Dt. Vigencia                         ","Prestador + Sector + Fc. Vigencia                                     ","Renderer + Sector + Validity Dt                                       ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GEF","2","GEF_FILIAL+GEF_NUMSEQ                                                                                                                                           ","Sequencial                                                            ","Sequencial                                                            ","Sequencial                                                            ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GEX","1","GEX_FILIAL+GEX_CODPRE+GEX_CODLOC+GEX_DATREF                                                                                                                     ","Prestador + C.Custo + Referencia                                      ","Prestador + C.Costo + Referencia                                      ","Renderer + Cost Center + Reference                                    ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GEU","1","GEU_FILIAL+GEU_CODPRE+GEU_CODLOC+DTOS(GEU_VIGENC)                                                                                                               ","Sequencial + Codigo Prest + Setor + Vigencia                          ","Codigo Prest + Vigencia                                               ","Codigo Prest + Vigencia                                               ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GEU","2","GEU_FILIAL+GEU_NUMSEQ                                                                                                                                           ","Sequencial                                                            ","Sequncial                                                             ","Sequencial                                                            ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GAY","5","GAY_FILIAL+GAY_TIPCRE+GAY_CODPRE+GAY_CODATO+GAY_CODPRO+GAY_CODGPA+GAY_CODESP+GAY_CODLOC+GAY_CODCRM+GAY_CODPLA+GAY_CODCON                                        ","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GDV","1","GDV_FILIAL+GDV_TIPCRE+GDV_CODPRE+GDV_PRIORI+GDV_CODATO+GDV_CODPRO+GDV_CODGPA+GDV_CODESP+GDV_CODLOC+GDV_CODCRM+GDV_CODPLA+GDV_CODCON                             ","Tipo cred.+Prestador+Prioridade+Ato Medico+Procedimento+Grupo AMB+Espe","Tipo cred.+Prestador+Prioridad+Acto Medico+Procedimient+Grupo AMB+Espe","Tipo cred.+Prestador+Prioridad+Acto Medico+Procedimient+Grupo AMB+Espe","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GDV","2","GDV_FILIAL+GDV_TIPCRE+GDV_CODPRE+GDV_CODATO+GDV_CODPRO+GDV_CODGPA+GDV_CODESP+GDV_CODLOC+GDV_CODCRM+GDV_CODPLA+GDV_CODCON                                        ","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","Tipo cred.+Prestador+Ato Medico+Procedimento+Grupo AMB+Especialidad+Se","S","                                                                                                                                                                ","          ","S"})
        

DbSelectArea("SIX")
DbSetOrder(1)


For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
  ConOut("Indice " + RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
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
   
Function HS_AtuTab()
 Local aRecnoSM0 	:= {}
 Local lOpen     	:= .F.
 Local nI
 
 ProcRegua(1)
 IncProc("Verificando integridade dos dicion·rios....")
 If (lOpen := MyOpenSm0Ex(.T.) )
       
 	dbSelectArea("SM0")
 	dbGotop()
 	While !Eof()
// 	 If SM0->M0_CODIGO $ AllTrim(cLstEmp)
    Aadd(aRecnoSM0,{Recno(),SM0->M0_CODIGO, SM0->M0_CODFIL})
  // EndIf
    
 		DbSkip()
 	EndDo	

    // Atualiza a Tabela GAY se for necessario
 		If lAtual_GAY
 			 cSql := " UPDATE "+ RetSqlName("GAY")
		 cSql += " SET GAY_TIPCRE = '0' "
		 cSql += " WHERE D_E_L_E_T_ <> '*'"
		 If TcSqlExec(cSql)  < 0
		  Hs_MsgInf(TcSqlError(),"AtenÁ„o","Erro ao atualizar registros da GAY")
		  Return(nil)
		 EndIf
	 	lAtual_GAY := .F.
   	Endif
   
 		// Atualiza a Tabela GDV se for necessario
 		If lAtual_GDV
  	 TcSqlExec("DELETE FROM " + RetSQLName("GDV"))		//exclui todos os registros da GDV
 	 EndIf
 	For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			__cInternet := ""

 		If lAtual_GDV  			
 			DbSelectArea("GAY")
 			DbSetOrder(6)
 			DbSeek(SM0->M0_CODFIL)
 			While !Eof() .and. GAY->GAY_FILIAL ==SM0->M0_CODFIL
 			 FS_RefGDV()
 			 DbSelectArea("GAY")
 			 DbSkip()
 			End
 			
			Endif 
  
   RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex(.T.) )
				Exit
		 EndIf
		Next nI
 EndIf
Return()
