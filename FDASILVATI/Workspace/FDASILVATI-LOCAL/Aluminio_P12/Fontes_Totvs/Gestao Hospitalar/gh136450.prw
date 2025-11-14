#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH136450  ³ Autor ³ MICROSIGA             ³ Data ³ 11/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH136450()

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

Processa({|| ProcATU()},"Processando [GH136450]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
IncProc("Verificando integridade dos dicionários....")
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de perguntas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH136450] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

// Cria grupo de perguntas HSPR66
cPerg 									:= PADR("HSPR66", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Referencia ? (MM/AA)          ","Referência ?                  ","Referência ?                  ","MV_CH1","C",05,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","07/07                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99/99                                   ","      "})
AADD(aRegs,{cPerg,"02","Do Convenio ?                 ","Do Convenio ?                 ","Do Convenio ?                 ","MV_CH2","C",03,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","002                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Ate Convenio ?                ","Ate Convenio ?                ","Ate Convenio ?                ","MV_CH3","C",03,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","002                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Do Plano ?                    ","Do Plano ?                    ","Do Plano ?                    ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Ate Plano ?                   ","Ate Plano                     ","Ate plano                     ","MV_CH5","C",06,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Do Setor ?                    ","Do Setor ?                    ","Do Setor ?                    ","MV_CH6","C",02,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Ate Setor ?                   ","Ate Setor ?                   ","Ate Setor ?                   ","MV_CH7","C",02,00,00,"G","                                                            ","MV_PAR07       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Do Grupo de Despesa ?         ","Grupo de Despesa ?            ","Grupo de Despesa ?            ","MV_CH8","C",02,00,00,"G","                                                            ","MV_PAR08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAW   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"09","Ate Grupo de Despesa ?        ","Grupo de Despesa ?            ","Grupo de Despesa ?            ","MV_CH9","C",02,00,00,"G","                                                            ","MV_PAR09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAW   "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"10","Tipo Atendimento ?            ","Tipo Atendimento ?            ","Tipo Atendimento ?            ","MV_CHC","N",01,00,04,"C","                                                            ","MV_PAR12       ","Ambulatorial   ","Ambulatorial   ","Ambulatorial   ","                                                            ","               ","Pronto atendim.","Pronto atendim.","Pronto atendim.","                                                            ","               ","Internacao     ","Internacao     ","Internacao     ","                                                            ","               ","Todos          ","Todos          ","Todos          ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"11","Tipo de Relatorio ?           ","Tipo de Relatorio ?           ","Tipo de Relatorio ?           ","MV_CHD","N",01,00,02,"C","                                                            ","MV_PAR13       ","Analitico      ","               ","               ","                                                            ","               ","Sintetico      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"12","Resumo ?                      ","Resumo ?                      ","Resumo ?                      ","MV_CHE","N",01,00,03,"C","                                                            ","MV_PAR14       ","Convenio       ","Convenio       ","Convenio       ","                                                            ","               ","Grupo Despesas ","Grupo Despesas ","Grupo Despesas ","                                                            ","               ","Ambos          ","Ambos          ","Ambos          ","                                                            ","               ","Nenhum         ","Nenhum         ","Nenhum         ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        ","      "})
AADD(aRegs,{cPerg,"13","Impressora ?                  ","Impressora ?                  ","Impressora ?                  ","MV_CHF","C",06,00,00,"G","                                                            ","MV_PAR15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001"," ","   ","          ","                                        ","      "})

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
    AADD(aHelpPor,"Informe o mes e ano da referencia do   ")
    AADD(aHelpPor,"lote do faturamento a ser considerado  ")
    AADD(aHelpPor,"na geração do relatorio.               ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código inicial do intervalo  ")
    AADD(aHelpPor,"de convenios a ser considerado na      ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Convenio.                  ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código final do intervalo    ")
    AADD(aHelpPor,"de convenios a ser considerado na      ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Convenio.                  ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo  ")
    AADD(aHelpPor,"de planos a ser considerado na         ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Planos                     ")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo    ")
    AADD(aHelpPor,"de planos a ser considerado na         ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Planos                     ")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código inicial do intervalo  ")
    AADD(aHelpPor,"de setor a ser considerado na          ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Setor                      ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo  ")
    AADD(aHelpPor,"de setor a ser considerado na          ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Setor                      ")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código inicial do grupo de   ")
    AADD(aHelpPor,"despesa a ser considerado na           ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Grupo Despesa.             ")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código final do grupo de     ")
    AADD(aHelpPor,"despesa a ser considerado na           ")
    AADD(aHelpPor,"geração do relatório.                  ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Grupo Despesa.             ")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o tipo de atendimento a ser    ")
    AADD(aHelpPor,"considerado na                         ")
    AADD(aHelpPor,"geração do relatório.                  ")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o tipo do relatório para       ")
    AADD(aHelpPor,"determinar se Analítico ou Sintético   ")
  ELSEIF i==12
    AADD(aHelpPor,"Informe se emitirá o Resumo ao final do") 
    AADD(aHelpPor,"relatório. ") 
  ELSEIF i==13
    AADD(aHelpPor,"Informe a Impressora para a emissão do ")
    AADD(aHelpPor,"relatório. ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


