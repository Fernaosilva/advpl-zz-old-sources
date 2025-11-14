#INCLUDE "protheus.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH134436  ≥ Autor ≥ MICROSIGA             ≥ Data ≥ 03/10/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao Principal                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GH134436()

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

Processa({|| ProcATU()},"Processando [GH134436]","Aguarde , processando preparaÁ„o dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH134436] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas HSPRB4
cPerg 									:= PADR("HSPRB4", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do profissional ?             ","CRM medico                    ","CRM medico                    ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"02","AtÈ o profissional ?          ","Ate o CRM medico              ","Ate o CRM medico              ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Salta pag. por prestador ?    ","Salta Pg P/Prest.             ","Salta Pg P/Prest.             ","mv_ch3","N",01,00,01,"C","                                                            ","mv_par03       ","Sim            ","Sim            ","Sim            ","                                                            ","               ","N„o            ","Nao            ","Nao            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da forma de repasse ?         ","                              ","                              ","mv_ch4","N",01,00,03,"C","                                                            ","mv_par04       ","Faturamento    ","               ","               ","                                                            ","               ","Outros         ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Apresenta pagamento mÈdico ?  ","                              ","                              ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Efetuado       ","               ","               ","                                                            ","               ","N„o efetuado   ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Do convÍnio ?                 ","Do ConvÍnio                   ","Do ConvÍnio                   ","MV_CH6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","AtÈ o convÍnio ?              ","Ate ConvÍnio                  ","Ate ConvÍnio                  ","MV_CH7","C",03,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do lote ?                     ","Lote De                       ","Lote De                       ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","000433                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"09","AtÈ o lote ?                  ","Lote Ate                      ","Lote Ate                      ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","000433                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Da data de criaÁ„o do lote ?  ","Da Data do Lote               ","Da Data do Lote               ","MV_CHA","D",10,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","'17/04/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","AtÈ a data de criaÁ„o do lote?","Ate Data do Lote              ","Ate Data do Lote              ","MV_CHB","D",10,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","'17/04/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Do prestador ?                ","Prestador de                  ","Prestador de                  ","MV_CHC","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","AtÈ o prestador ?             ","Prestador Ate                 ","Prestador Ate                 ","MV_CHD","C",06,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Tipo de atendimento ?         ","Tipo de Atendimento           ","Tipo de Atendimento           ","MV_CHE","N",01,00,03,"C","                                                            ","mv_par14       ","InternaÁ„o     ","Internacao     ","Internacao     ","                                                            ","               ","AmbulatÛrio    ","Ambulatorio    ","Ambulatorio    ","                                                            ","               ","Pronto Atend.  ","Pronto Atendime","Pronto Atendime","                                                            ","               ","Amb./P. Atend. ","               ","               ","                                                            ","               ","Todos          ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Do ato mÈdico ?               ","Do Ato Medico                 ","Do Ato Medico                 ","MV_CHF","C",02,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GMC   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","AtÈ o ato mÈdico ?            ","Ate o Ato Medico              ","Ate o Ato Medico              ","MV_CHG","C",02,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GMC   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Guias com conciliaÁ„o financ.?","                              ","                              ","MV_CHH","N",01,00,01,"C","                                                            ","mv_par17       ","Sim            ","               ","               ","                                                            ","               ","N„o            ","               ","               ","                                                            ","               ","Todas          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"18","Da data de lanÁamento ?       ","                              ","                              ","MV_CHI","D",10,00,00,"G","                                                            ","mv_par18       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"19","AtÈ a data de lanÁamento ?    ","                              ","                              ","MV_CHJ","D",10,00,00,"G","                                                            ","mv_par19       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"20","Impressora ?                  ","                              ","                              ","MV_CHL","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par20       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==3
    AADD(aHelpPor,"Deseja apresentar os prestadores")
    AADD(aHelpPor,"separados por p·gina ?")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o tipo de repasse a ser")
    AADD(aHelpPor,"considerado na geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Se 'Faturamento', este considera ")
    AADD(aHelpPor,"o repasse: (Faturamento)")
    AADD(aHelpPor," ou o tipo 'Outros' ")
    AADD(aHelpPor,"que considera os repasses:")
    AADD(aHelpPor,"(Direto, Faturamento e Acatamento).")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o tipo de pagamento a ser")
    AADD(aHelpPor,"considerado na geraÁ„o do relatÛrio.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de convÍnios a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")                                                          
    AADD(aHelpPor,"Cadastro de ConvÍnios.")
  ELSEIF i==7                                                                                                 
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de convÍnios a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de ConvÍnios.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de lotes a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de lotes a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a data de criaÁ„o do lote")
    AADD(aHelpPor,"inicial do perÌodo a ser considerado na")                                                                             
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a data de criaÁ„o do lote")
    AADD(aHelpPor,"final do perÌodo a ser considerado na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de prestadores a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de prestadores a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestador.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geraÁ„o do relatÛrio.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o cÛdigo inicial do intervalo")
    AADD(aHelpPor,"de atos mÈdicos a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Ato MÈdico.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe o cÛdigo final do intervalo")
    AADD(aHelpPor,"de atos mÈdicos a serem considerados na")
    AADD(aHelpPor,"geraÁ„o do relatÛrio.")
    AADD(aHelpPor,"Tecla <F3>disponÌvel para consulta ao")
    AADD(aHelpPor,"Cadastro de Ato MÈdico.")
  ELSEIF i==17
    AADD(aHelpPor,"Informe 'Sim' para que sejam")
    AADD(aHelpPor,"consideradas as guias com conciliaÁ„o")
    AADD(aHelpPor,"financeira, 'N„o', caso contr·rio ou")
    AADD(aHelpPor,"'Todas'.") 
    AADD(aHelpPor,"As guias conciliadas s„o as que j·")
    AADD(aHelpPor,"est„o liquidadas.")
  ELSEIF i==18
    AADD(aHelpPor,"Informe a data inicial do perÌodo")
    AADD(aHelpPor,"a ser considerado na geraÁ„o do        ")                                                                             
    AADD(aHelpPor,"relatÛrio.                        ")
  ELSEIF i==19
    AADD(aHelpPor,"Informe a data final do perÌodo  ")
    AADD(aHelpPor,"a ser considerado na geraÁ„o do      ")
    AADD(aHelpPor,"relatÛrio.           ") 
  ELSEIF i==20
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


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


