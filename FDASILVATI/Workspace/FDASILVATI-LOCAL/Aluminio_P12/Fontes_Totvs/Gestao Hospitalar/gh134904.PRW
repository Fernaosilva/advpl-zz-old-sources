#INCLUDE "protheus.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH134904  ≥ Autor ≥ MICROSIGA             ≥ Data ≥ 11/09/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao Principal                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GH134904()

cArqEmp 		:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo := 51 // modulo SIGAHSP

Set Dele On

lEmpenho		:= .F.
lAtuMnu			:= .F.

Processa({|| ProcATU()},"Processando [GH134904]","Aguarde , processando preparaÁ„o dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH134904] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local aArea     := GetArea()
Local aRegs     := {}
Local i         := 0
Local j         := 0
Local lInclui   := .F.
Local aHelpPor  := {}
Local aHelpSpa  := {}
Local aHelpEng  := {}
Local cTexto    := ''


// Cria grupo de perguntas HSPRC6
cPerg 									:= PADR("HSRC6B",len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Apresenta guias prÈ faturadas?","øPre Facuramiento ?           ","Pre-Invoicing ?               ","mv_ch1","N",01,00,01,"C","                                                            ","mv_par01       ","Sim            ","Si             ","Yes            ","                                                            ","               ","N„o            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do atendimento ?              ","øDe Atencion ?                ","From Service ?                ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","AtÈ o atendimento ?           ","øA Atencion ?                 ","To Service ?                  ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03      ","               ","               ","               ","                                                           ","               ","               ","               ","               ","                                                          ","               ","               ","                ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","           ","                                                           ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da guia ?                     ","øDe Guia ?                    ","From Form ?                   ","MV_CH4","C",20,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","AtÈ a guia ?                  ","øA formulario ?               ","To Form ?                     ","MV_CH5","C",20,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ordenar por ?                 ","                              ","                              ","MV_CH6","N",01,00,01,"C","                                                            ","mv_par06       ","CÛdigo         ","               ","               ","                                                            ","               ","DescriÁ„o      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Apresentar motivo desconto ?  ","                              ","                              ","MV_CH7","N",01,00,01,"C","                                                            ","mv_par07       ","Sim            ","               ","               ","                                                            ","               ","N„o            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Modelo de impress„o?          ","Modelo de impress„o?          ","Modelo de impress„o?          ","MV_CH8","N",01,00,01,"C","                                                            ","mv_par08       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})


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
    AADD(aHelpPor,"Deseja que sejam apresentadas as guias")
    AADD(aHelpPor,"prÈ- faturadas ?") 
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de atendimentos a serem considerados ")
    AADD(aHelpPor,"na geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de atendimentos a serem considerados ")
    AADD(aHelpPor,"na geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de guias a serem consideradas na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de guias a serem consideradas na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a ordem para a apresentaÁ„o das") 
    AADD(aHelpPor,"informaÁıes.") 
    AADD(aHelpPor,"Se por 'CÛdigo da despesa' ou 'Nome da ") 
    AADD(aHelpPor,"despesa'.") 
  ELSEIF i==7
    AADD(aHelpPor,"Selecione, a opÁ„o 'Sim', para que o")
    AADD(aHelpPor,"o relatÛrio seja impresso com as")
    AADD(aHelpPor,"informaÁıes do motivo de desconto, ")
    AADD(aHelpPor,"ou 'N„o', sem a impress„o das ")
    AADD(aHelpPor,"informaÁıes do motivo de desconto.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o modelo de impress„o para ") 
    AADD(aHelpPor,"apresentaÁ„o das informaÁıes. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a impressora que far· a emiss„o")
    AADD(aHelpPor,"do relatÛrio.")
    AADD(aHelpPor,"Esta informaÁ„o È utilizada somente")
    AADD(aHelpPor,"para a verificaÁ„o da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configuraÁıes de impress„o ser„o")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impress„o'.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC6
cPerg 									:= PADR("HSRC6A",len(SX1->X1_GRUPO))
aRegs 									:= {}

AADD(aRegs,{cPerg,"01","Ordenar guias por ?           ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Õndice         ","               ","               ","                                                            ","               ","MarcaÁ„o       ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ordenar despesas por ?        ","                              ","                              ","MV_CH2","N",01,00,01,"C","                                                            ","mv_par02       ","CÛdigo         ","               ","               ","                                                            ","               ","DescriÁ„o      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Apresentar motivo desconto ?  ","                              ","                              ","MV_CH3","N",01,00,01,"C","                                                            ","mv_par03       ","Sim            ","               ","               ","                                                            ","               ","N„o            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Modelo de impress„o?          ","Modelo de impress„o?          ","Modelo de impress„o?          ","MV_CH4","N",01,00,01,"C","                                                            ","mv_par04       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})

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
    AADD(aHelpPor,"Informe a ordem para a apresentaÁ„o das") 
    AADD(aHelpPor,"informaÁıes.") 
    AADD(aHelpPor,"Se a opÁ„o for 'Õndice', as informaÁıes ") 
    AADD(aHelpPor,"das guias ser„o apresentadas na ordem do ")
    AADD(aHelpPor,"Ìndice posicionado na tela principal.") 
    AADD(aHelpPor,"Se a opÁ„o for 'MarcaÁ„o', as ") 
    AADD(aHelpPor,"informaÁıes das guias ser„o apresentadas ")
    AADD(aHelpPor,"na ordem marcada na tela principal.") 
  ELSEIF i == 2
    AADD(aHelpPor,"Informe a ordem para a apresentaÁ„o das") 
    AADD(aHelpPor,"informaÁıes.") 
    AADD(aHelpPor,"Se por 'CÛdigo da despesa' ou 'Nome da ") 
    AADD(aHelpPor,"despesa'.") 
  ELSEIF i == 3
    AADD(aHelpPor,"Selecione, a opÁ„o 'Sim', para que o")
    AADD(aHelpPor,"o relatÛrio seja impresso com as")
    AADD(aHelpPor,"informaÁıes do motivo de desconto, ")
    AADD(aHelpPor,"ou 'N„o', sem a impress„o das ")
    AADD(aHelpPor,"informaÁıes do motivo de desconto.")
  ELSEIF i == 4
    AADD(aHelpPor,"Informe o modelo de impress„o para ") 
    AADD(aHelpPor,"apresentaÁ„o das informaÁıes. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC6
cPerg 									:= PADR("HSPRC6",len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Apresenta guias prÈ faturadas?","øPre Facuramiento ?           ","Pre-Invoicing ?               ","mv_ch1","N",01,00,01,"C","                                                            ","mv_par01       ","Sim            ","Si             ","Yes            ","                                                            ","               ","N„o            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do atendimento ?              ","øDe Atencion ?                ","From Service ?                ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","AtÈ o atendimento ?           ","øA Atencion ?                 ","To Service ?                  ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03      ","               ","               ","               ","                                                           ","               ","               ","               ","               ","                                                          ","               ","               ","                ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","           ","                                                           ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da guia ?                     ","øDe Guia ?                    ","From Form ?                   ","MV_CH4","C",20,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","AtÈ a guia ?                  ","øA formulario ?               ","To Form ?                     ","MV_CH5","C",20,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Modelo de impress„o?          ","Modelo de impress„o?          ","Modelo de impress„o?          ","mv_ch6","N",01,00,01,"C","                                                            ","mv_par06       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      ","      "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Deseja que sejam apresentadas as guias")
    AADD(aHelpPor,"prÈ- faturadas ?") 
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o modelo de impress„o para ") 
    AADD(aHelpPor,"apresentaÁ„o das informaÁıes. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que far· a emiss„o")
    AADD(aHelpPor,"do relatÛrio.")
    AADD(aHelpPor,"Esta informaÁ„o È utilizada somente")
    AADD(aHelpPor,"para a verificaÁ„o da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configuraÁıes de impress„o ser„o")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impress„o'.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

cPerg 									:= PADR("HSPRD3",len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Ordenar guias por ?           ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Õndice         ","               ","               ","                                                            ","               ","MarcaÁ„o       ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Modelo de impress„o?          ","Modelo de impress„o?          ","Modelo de impress„o?          ","mv_ch2","N",01,00,01,"C","                                                            ","mv_par02       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        ","      "})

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
    AADD(aHelpPor,"Informe a ordem para a apresentaÁ„o das") 
    AADD(aHelpPor,"informaÁıes.") 
    AADD(aHelpPor,"Se a opÁ„o for 'Õndice', as informaÁıes ") 
    AADD(aHelpPor,"das guias ser„o apresentadas na ordem do ")
    AADD(aHelpPor,"Ìndice posicionado na tela principal.") 
    AADD(aHelpPor,"Se a opÁ„o for 'MarcaÁ„o', as ") 
    AADD(aHelpPor,"informaÁıes das guias ser„o apresentadas ")
    AADD(aHelpPor,"na ordem marcada na tela principal.") 
  ELSEIF i == 2
    AADD(aHelpPor,"Informe o modelo de impress„o para ") 
    AADD(aHelpPor,"apresentaÁ„o das informaÁıes. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


