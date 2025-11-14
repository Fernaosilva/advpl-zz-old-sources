#INCLUDE "protheus.ch"

/*/                                                                                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH127194  ³ Autor ³ MICROSIGA             ³ Data ³ 05/06/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH127194()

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

Processa({|| ProcATU()},"Processando [GH127194]","Aguarde , processando preparação dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH127194] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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

// Cria grupo de perguntas HSPRB5
cPerg 									:= PADR("HSPRB5", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do motivo ?                   ","¿Del motivo ?                 ","From reason ?                 ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSC   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o motivo ?                ","¿A Motivo ?                   ","To reason ?                   ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSC   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CH3","C",10,00,01,"C","                                                            ","mv_par03       ","Código         ","               ","Code           ","                                                            ","               ","Descrição      ","               ","Description    ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH4","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de motivos de solicitação a  ser")  
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivos de Solicitação.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de motivos de solicitação a  ser")  
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivos de Solicitação.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Código' ou por 'Descrição'.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRB6
cPerg 									:= PADR("HSPRB6", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do endereço ?                 ","¿De direccion ?               ","From address ?                ","MV_CH1","C",12,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o endereço ?              ","¿A direccion ?                ","To address ?                  ","MV_CH2","C",12,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CH3","C",15,00,00,"C","                                                            ","mv_par03       ","Código         ","Codigo         ","Code           ","                                                            ","               ","Tipo de Ender. ","Tipo Direccion ","Address type   ","                                                            ","               ","               ","               ","Address type   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH4","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado na") 
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==3                  
    AADD(aHelpPor,"Informe a ordem para a apresentação das")
    AADD(aHelpPor,"informações.")  
    AADD(aHelpPor,"Se por 'Código' ou por 'Tipo de")
    AADD(aHelpPor,"Endereço'.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRB7
cPerg 									:= PADR("HSPRB7", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prontuário ?               ","¿De Paciente ?                ","From patient ?                ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prontuário ?            ","¿A Paciente ?                 ","To patient ?                  ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do endereço ?                 ","¿De direccion ?               ","From address ?                ","MV_CH3","C",12,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o endereço ?              ","¿A direccion ?                ","To address ?                  ","MV_CH4","C",12,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Clasificacion ?              ","Classification ?              ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Paciente       ","Paciente       ","Patient        ","                                                            ","               ","Endereço       ","direccion      ","Address        ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==3                  
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Paciente' ou por 'Endereço.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRB8
cPerg 									:= PADR("HSPRB8", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Status do prontuário ?        ","¿Estatus del Prontuario ?     ","Patient Status ?              ","mv_ch1","N",01,00,01,"C","                                                            ","mv_par01       ","Não atendidas  ","No Atendidas   ","Not Serviced   ","                                                            ","               ","Aten/não retorn","Aten/No Retorn ","Serv./No Return","                                                            ","               ","Aten/retornadas","Aten/Retornadas","Serv./Return   ","                                                            ","               ","Encerradas     ","Encerradas     ","Concluded      ","                                                            ","               ","Todas          ","Todas          ","All       ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/2006'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'05/06/2007'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do setor ?                    ","¿Del Sector ?                 ","From Sector ?                 ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o setor ?                 ","¿Al Sector ?                  ","To Sector ?                   ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","PO                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Do endereço ?                 ","¿De Direccion ?               ","From Address ?                ","mv_ch6","C",12,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Ao endereço ?                 ","¿A la Direccion ?             ","To Address ?                  ","mv_ch7","C",12,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","000003                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do profissional ?             ","¿De C.R.M. ?                  ","From C.R.M. ?                 ","mv_ch8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Até o profissional ?          ","¿A  C.R.M. ?                  ","To C.R.M. ?                   ","mv_ch9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","ZZZZZ                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Da hora solicit. ?            ","¿De Hora Solicit. ?           ","From requisition time ?       ","mv_cha","C",05,00,00,"G","FS_VlHor(MV_PAR10)                                          ","mv_par10       ","               ","               ","               ","08:00                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"11","Até a hora solicit. ?         ","¿A Hora Solicit. ?            ","To requisition time ?         ","mv_chb","C",05,00,00,"G","FS_VlHor(MV_PAR11)                                          ","mv_par11       ","               ","               ","               ","18:00                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"12","Tipo de endereço ?            ","¿Tipo de Direccion ?          ","Address type ?                ","MV_CHC","N",01,00,04,"C","                                                            ","mv_par12       ","Ambulatorial   ","Ambulatorio    ","Policlinic     ","                                                            ","               ","Pronto Atend.  ","Atencion Rapida","Emergency Att. ","                                                            ","               ","Hospitalar     ","Hospitalaria   ","Hospital       ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Origem solicitação?           ","Origem Solicitacao?           ","Origem Solicitacao?           ","MV_CH1","N",01,00,04,"C","                                                            ","MV_PAR13       ","Solicitação    ","Solicitacao    ","Solicitacao    ","                                                            ","               ","Saída Program. ","Saida Programad","Saida Programad","                                                            ","               ","Saída Múltipla ","Saida Multipla ","Saida Multipla ","                                                            ","               ","Todas          ","Todas          ","Todas          ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Dias de atraso ?              ","¿Dias de Atraso ?             ","Days in arrears ?             ","MV_CH1","N",03,00,00,"G","HS_ValidaImp()                                              ","MV_PAR14       ","               ","               ","               ","  0                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","@E 999                                  "})
AADD(aRegs,{cPerg,"15","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH1","C",06,00,00,"G","                                                            ","MV_PAR15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001"," ","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o status da solicitação a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de endereços a ser considerado na")
    AADD(aHelpPor,"geração do relatório")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o horário inicial para as") 
    AADD(aHelpPor,"solicitações a ser considerado") 
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o horário final para as") 
    AADD(aHelpPor,"solicitações a ser considerado") 
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o tipo de endereço de")
    AADD(aHelpPor,"prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o tipo da origem da")
    AADD(aHelpPor,"solicitação a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe a quantidade de dias")
    AADD(aHelpPor,"de atraso no atendimento da")
    AADD(aHelpPor,"solicitação a serem considerados")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC8
cPerg 									:= PADR("HSPRC8", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Número do lote ?              ","¿Lote ?                       ","Lot ?                         ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Solicitações ?                ","¿Tipo ?                       ","Type ?                        ","MV_CH4","N",01,00,00,"C","                                                            ","mv_par04       ","Atend. n retor.","Ate. No Retor. ","Ate. Nao Retor.","                                                            ","               ","Todas          ","Todas          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o número do lote da solicitação")
    AADD(aHelpPor,"de prontuários. Este número é gerado a ")
    AADD(aHelpPor,"cada solicitação de prontuários ao SPP.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o tipo de solicitação a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDD
cPerg 									:= PADR("HSPRDD", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prontuário ?               ","¿De paciente ?                ","From patient ?                ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prontuário ?            ","¿A paciente ?                 ","To patient ?                  ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDE
cPerg 									:= PADR("HSPRDE", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Pesquisar por ?               ","¿Pesquisar por ?              ","Search by ?                   ","mv_ch1","C",01,00,05,"C","                                                            ","mv_par01       ","Nome           ","               ","Name           ","                                                            ","               ","Data Nascimento","               ","Date of Birth  ","                                                            ","               ","RG            ","               ","Identity       ","                                                            ","               ","CPF            ","               ","CPF            ","                                                            ","               ","Todos          ","               ","All       ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH2","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o item a ser utilizado para a")
    AADD(aHelpPor,"verificação da duplicidade de")
    AADD(aHelpPor,"informações no sistema.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDF
cPerg 									:= PADR("HSPRDF", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'17/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do usuário ?                  ","¿De Usuario ?                 ","From User ?                   ","mv_ch3","C",15,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","Administrador                                               ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até usuário ?                 ","¿A Usuario ?                  ","To User ?                     ","mv_ch4","C",15,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","Administrador                                               ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","09                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Ordenar por ?                 ","¿Ordenar Por ?                ","Sort by ?                     ","mv_ch7","N",01,00,02,"C","                                                            ","mv_par07       ","Nome           ","Nombre         ","Name           ","                                                            ","               ","Prontuário     ","Prontuario     ","Record         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")
    AADD(aHelpPor,"Se por 'Nome' ou por 'Número do")
    AADD(aHelpPor,"prontuário'.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDO
cPerg 									:= PADR("HSPRDO", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","A partir da data ?            ","¿A partir de ?                ","From ?                        ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH2","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data a partir da qual será")
    AADD(aHelpPor,"considerada para a geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR06
cPerg 									:= PADR("HSPR06", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Periodo ?                 ","From period ?                 ","MV_CH1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'06/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Periodo ?                  ","To period ?                   ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'10/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da não conformidade ?         ","¿De No Conformidad ?          ","From Non Conformance ?        ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","0                                                           ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSF   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a não conformidade ?      ","¿A No Conformidad ?           ","To Non Conformance ?          ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSF   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Gráfico ?                     ","¿Grafico ?                    ","Graphic ?                     ","MV_CH5","N",01,00,02,"C","                                                            ","mv_par05       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Tipo de endereço ?            ","¿Tipo de Direccion ?          ","Address Type ?                ","MV_CH6","N",01,00,04,"C","                                                            ","mv_par06       ","Ambulatorial   ","Ambulatoria    ","Policlinic     ","                                                            ","               ","Pronto Atend.  ","Atencion rapida","ER             ","                                                            ","               ","Hospitalar     ","Hospitalar     ","Hospital       ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de não conformidades a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Não Conformidades.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de não conformidades a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Não Conformidades.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório ?")                                                     
  ELSEIF i==6
    AADD(aHelpPor,"Informe o tipo de endereço de")
    AADD(aHelpPor,"prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR17
cPerg 									:= PADR("HSPR17", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de nascimento ?       ","¿De Fch Nacimiento ?          ","From date of birth ?          ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de nascimento ?    ","¿A Fch Nacimiento ?           ","To date of birth ?            ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do sexo ?                     ","¿Sexo ?                       ","Gender ?                      ","mv_ch3","N",01,00,00,"C","                                                            ","mv_par03       ","Masculino      ","               ","Male           ","                                                            ","               ","Feminino       ","               ","Female         ","                                                            ","               ","Ambos          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da especialid. médica ?       ","¿Espec. medica ?              ","Medical specialization ?      ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿Medico ?                     ","Doctor ?                      ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","Internacion    ","               ","                                                            ","               ","               ","Ambulatorio    ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Do procedimento ?             ","¿Procedimiento ?              ","Procedure ?                   ","MV_CH6","C",09,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da data ?                     ","¿De Fch Atencion ?            ","From attending date ?         ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até a data ?                  ","¿A Fch Atencion ?             ","To attending date ?           ","MV_CH8","D",08,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do CID ?                      ","¿CID ?                        ","ICD ?                         ","MV_CH9","C",08,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Tipo de relatório ?           ","¿Tipo Informe ?               ","Report type ?                 ","MV_CHA","N",01,00,00,"C","                                                            ","mv_par10       ","Analítico      ","               ","Detailed       ","                                                            ","               ","Sintético      ","               ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Ordenar por ?                 ","¿Clasificacion ?              ","Classification ?              ","MV_CHB","N",01,00,00,"C","                                                            ","mv_par11       ","Prontuário     ","Ficha          ","Record         ","                                                            ","               ","Nome Paciente  ","Nomb. Pac.     ","Patient name   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHC","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data de nascimento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de nascimento final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o sexo dos pacientes a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a especialidade médica a ser")
    AADD(aHelpPor,"considerada na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o profissional a ser")
    AADD(aHelpPor,"considerado na geração do relatório")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o procedimento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o CID (Classificação")
    AADD(aHelpPor,"Internacional de Doenças) a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==10
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais do")
    AADD(aHelpPor,"Trabalho Científico.")
   ELSEIF i==11
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Número do prontuário' ou por")
    AADD(aHelpPor,"'Nome'.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR20
cPerg 									:= PADR("HSPR20", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fch Atencion ?            ","From attending date ?         ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fch Atencion ?             ","To attending date ?           ","mv_ch2","D",08,00,01,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do prontuário ?               ","¿Prontuario ?                 ","Medical record ?              ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o prontuário a ser")
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para")
    AADD(aHelpPor,"consulta ao Cadastro de Pacientes.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR08
cPerg 									:= PADR("HSPR08", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do profissional ?             ","¿Medico ?                     ","From doctor ?                 ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","49577                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o profissional ?          ","¿A Medico ?                   ","To doctor ?                   ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do procedimento ?             ","¿De Procedimiento ?           ","From procedure ?              ","MV_CH3","C",09,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o procedimento ?          ","¿A Procedimiento ?            ","To procedure ?                ","MV_CH4","C",09,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ","¿Sector ?                     ","Sector ?                      ","MV_CH5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","72                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Da data de agendamento ?      ","¿De fecha de Agendamiento ?   ","From scheduling date ?        ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Até a data de agendamento ?   ","¿A fecha de Agendamiento ?    ","To scheduling date ?          ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Profissionais.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Profissionais.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimento.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimento.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o setor a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Setor.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR05
cPerg 									:= PADR("HSPR05", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de transferência ?    ","¿De fecha de Transfer. ?      ","From transfer date ?          ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"02","Até a data de transferência ? ","¿A fecha de transfer. ?       ","To transfer date ?            ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"03","Do endereço de origem ?       ","¿De direccion de Origen ?     ","From origin address ?         ","MV_CH3","C",12,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"04","Até o endereço de origem ?    ","¿A direccion origen ?         ","To origin address ?           ","MV_CH4","C",12,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"05","Do endereço de destino ?      ","¿De direccion destino ?       ","From destination address ?    ","MV_CH5","C",12,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"06","Até o endereço de destino ?   ","¿A direccion destino ?        ","To destination address ?      ","MV_CH6","C",12,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data de transferência inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de transferência final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"do endereço de origem a ser") 
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"do endereço de origem a ser") 
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"do endereço de destino a ser") 
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"do endereço de destino a ser") 
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Endereços.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR70
cPerg 									:= PADR("HSPR70", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prontuário ?               ","¿De ficha medica ?            ","From medical record ?         ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prontuário ?            ","¿A ficha medica ?             ","To medical record ?           ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001"," ","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR72
cPerg 									:= PADR("HSPR72", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Protocolo ?                   ","¿Protocolo ?                  ","Protocol ?                    ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSG   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","mv_ch2","C",06,00,00,"G","HS_VALIDAIMP()                                              ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o número do protocolo de")
    AADD(aHelpPor,"saídas múltiplas a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR48
cPerg 									:= PADR("HSPR48", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿Da Filial ?                  ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿Ate Filial ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿De sector ?                  ","From sector ?                 ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿A sector ?                   ","To sector ?                   ","MV_CH4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data ?                     ","¿De  Fecha ?                  ","From date ?                   ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'15/04/2005'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data ?                  ","¿Hasta la Fecha ?             ","To date ?                     ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'31/05/2005'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do profissional ?             ","¿Do Profissional ?            ","From professional ?           ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o profissional ?          ","¿Ate o Profissional ?         ","To professional ?             ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Da especialidade ?            ","¿De Especialidad ?            ","From specialty ?              ","MV_CH9","C",02,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até a especialidade ?         ","¿Ate a Especialidade ?        ","To specialty ?                ","MV_CHA","C",02,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Apresenta horários livres ?   ","¿Emite Estatus Libre ?        ","Issue Free Status ?           ","MV_CHB","N",01,00,01,"C","                                                            ","mv_par11       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHC","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
  ELSEIF i==11
    AADD(aHelpPor,"Deseja que sejam apresentados os")
    AADD(aHelpPor,"os horários sem agendamento ?")
  ELSEIF i==12
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR02
cPerg 									:= PADR("HSPR02", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿De  Fecha ?                  ","From Date ?                   ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'30/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Tipo de atendimento ?         ","¿Tipo ?                       ","Type ?                        ","mv_ch5","N",01,00,01,"C","                                                            ","mv_par05       ","1-Ambulatorial ","               ","1-Policlinic   ","1                                                           ","               ","2-Pronto Atend.","               ","2-E.R.         ","                                                            ","               ","3-Hospitalar   ","               ","3-Hospital     ","                                                            ","               ","4-Todos        ","               ","4-All          ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Tipo de armazenamento ?       ","¿Tipo Externo ?               ","External type ?               ","MV_CH6","N",01,00,01,"C","                                                            ","mv_par06       ","1-Externo      ","1-Externo      ","1-External     ","1                                                           ","               ","2-Não externo  ","2-No Externo   ","2-Not External ","                                                            ","               ","3-Todos        ","3-Ambos        ","3-Both         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o tipo de atendimento a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o tipo de armazenamento de")
    AADD(aHelpPor,"prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR74
cPerg 									:= PADR("HSPR74", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","S","   ",".RHFILDE. ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","NaoVazio                                                    ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","S","   ",".RHFILAT. ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de transferência ?    ","¿De fecha transferencia ?     ","From Transfer Date ?          ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de transferência ? ","¿A fecha transferencia ?      ","To Transfer Date ?            ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿De Profesional ?             ","From Professional ?           ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o profissional ?          ","¿A Profesional ?              ","To Professional ?             ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Salta pág. por profissional ? ","¿Aciva ?                      ","Skip pg per Physician ?       ","MV_CH7","N",01,00,00,"C","                                                            ","mv_par07       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de transferência inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de transferência final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==7
    AADD(aHelpPor,"Deseja apresentar os profissionais")
    AADD(aHelpPor,"separados por página ?")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRA0
cPerg 									:= PADR("HSPRA0", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿Fecha Inicial de Digitacion ?","Initial typing date ?         ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿Fecha Final de Digitacion ?  ","Final typing date ?           ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","mv_ch5","N",01,00,01,"C","                                                            ","mv_par05       ","Nome           ","Nome           ","Name           ","                                                            ","               ","Quantidade     ","Quantidade     ","Quantity       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","mv_ch6","N",01,00,02,"C","                                                            ","mv_par06       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por  'Nome'  ou por  'Quantidade'.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRA6
cPerg 									:= PADR("HSPRA6", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿Fecha Inicial de Digitacion ?","Initial Typing Date ?         ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'11/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿Fecha Final de Digitacion ?  ","Final Typing Date ?           ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'11/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","mv_ch5","N",01,00,01,"C","                                                            ","mv_par05       ","Nome           ","Nome           ","Name           ","                                                            ","               ","Quantidade     ","Quantidade     ","Quantity       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","mv_ch6","N",01,00,02,"C","                                                            ","mv_par06       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")  
    AADD(aHelpPor,"Se por 'Nome' ou por 'Quantidade'.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSR24A
cPerg 									:= PADR("HSR24A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data do agendamento ?      ","¿Fecha Agenda Inicial ?       ","Initial Agenda Date ?         ","MV_CH1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data do agendamento ?   ","¿A fecha Agenda Final ?       ","To Final Agenda Date ?        ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ordenar por ?                 ","¿Orden ?                      ","Ordering ?                    ","MV_CH3","N",01,00,01,"C","                                                            ","mv_par03       ","Qtde Agendam.  ","Cant. Agenda   ","Qty.Scheduled  ","                                                            ","               ","Profissional   ","Profesional    ","Professional   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH4","N",01,00,01,"C","                                                            ","mv_par04       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração") 
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Quantidade de agendamentos'ou")
    AADD(aHelpPor,"por 'Profissional'.")
  ELSEIF i==4
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)


 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR52
cPerg 									:= PADR("HSPR52", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De sucursal ?                ","From branch ?                 ","MV_CH1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A sucursal ?                 ","To branch ?                   ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data do agendamento ?      ","¿De fcha. Agend. ?            ","From schedule date ?          ","MV_CH3","D",08,00,00,"G","FS_VldData()                                                ","mv_par03       ","               ","               ","               ","'01/01/2001'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data do agendamento ?   ","¿A fcha. agend. ?             ","To schedule date ?            ","MV_CH4","D",08,00,00,"G","FS_VldData()                                                ","mv_par04       ","               ","               ","               ","'10/06/2007'                                                ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Tipo de relatório ?           ","¿Tipo Informe ?               ","Report type ?                 ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Apresenta ?                   ","¿Tipo Agend/o ?               ","Schedul. type ?               ","MV_CH6","N",01,00,02,"C","                                                            ","mv_par06       ","Atendidos      ","Atendidos      ","Attended       ","                                                            ","               ","Faltosos       ","               ","Faulty         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH7","N",01,00,01,"C","                                                            ","mv_par07       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","000006                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração") 
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais dos")
    AADD(aHelpPor,"Pacientes Atendidos ou Faltosos.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja que sejam apresentados os")
    AADD(aHelpPor,"pacientes atendidos no hospital ou os")
    AADD(aHelpPor,"que não compareceram ao atendimento ?")
  ELSEIF i==7
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR46
cPerg 									:= PADR("HSPR46", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de agendamento ?      ","¿De fecha ?                   ","From schedule date ?          ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/04'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de agendamento ?   ","¿A fecha ?                    ","To schedule date ?            ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'30/06/04'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿De convenio ?                ","From sector ?                 ","mv_ch3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿A Sector ?                   ","To sector ?                   ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿De Medico ?                  ","From doctor ?                 ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o profissional ?          ","¿A Medico ?                   ","To doctor ?                   ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Tipo de relatório ?           ","¿Emite ?                      ","Issue ?                       ","MV_CH7","N",01,00,01,"C","                                                            ","mv_par07       ","Analítico      ","               ","Detailed       ","                                                            ","               ","sintético      ","               ","Summary        ","                                                            ","               ","Ambos          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Gréfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH8","N",01,00,01,"C","                                                            ","mv_par08       ","Sim            ","               ","Yes            ","                                                            ","               ","Não            ","               ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_VALIDAIMP()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                        "})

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
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração") 
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==7
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da")
    AADD(aHelpPor,"Estatística de Marcação.")
  ELSEIF i==8
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==9
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRAD
cPerg 									:= PADR("HSPRAD", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A Setor ?                    ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿De fecha ?                   ","From Date ?                   ","mv_ch3","D",10,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","mv_ch4","D",10,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'15/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDT
cPerg 									:= PADR("HSPRDT", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","11                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'25/07/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'25/07/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRAG
cPerg 									:= PADR("HSPRAG", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","Dt Cirurgia    ","               ","                                                            ","               ","               ","Dt de Cancel   ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","S","   ",".RHFILDE. ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To branch ?                   ","mv_ch2","C",02,00,00,"G","NaoVazio                                                    ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","S","   ",".RHFILAT. ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de cancelamento ?     ","¿De Fecha Anulacion ?         ","From cancellation date ?      ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de cancelamento ?  ","¿A Fecha Anulacion ?          ","To cancellation date ?        ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'31/12/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿De Profesional ?             ","From professional ?           ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o profissional ?          ","¿A Profesional ?              ","To professional ?             ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de cancelamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração") 
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de cancelamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSRA6C
cPerg 									:= PADR("HSRA6C", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿Fecha Inicial de Digitación ?","Initial Date of Typing ?      ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿Fecha Final de Digitacion ?  ","Final Date of Typing ?        ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","mv_ch5","N",01,00,01,"C","                                                            ","mv_par05       ","Nome           ","Nome           ","Name           ","                                                            ","               ","Quantidade     ","Quantidade     ","Quantity       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Gráfico ?                     ","¿A Sucursal ?                 ","Chart ?                       ","mv_ch6","N",01,00,02,"C","                                                            ","mv_par06       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações. Se por 'Nome do paciente'")
    AADD(aHelpPor,"ou por 'Quantidade de agendamentos'.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSR24C
cPerg 									:= PADR("HSR24C", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data do agendamento ?      ","¿Fecha agenda inicial ?       ","Initial Agenda Date ?         ","MV_CH1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data do agendamento ?   ","¿A fecha agenda final ?       ","To the Date of Final Agenda ? ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ordenar por ?                 ","¿Orden ?                      ","Ordering ?                    ","MV_CH3","N",01,00,00,"C","                                                            ","mv_par03       ","Qtde Agendam.  ","Cant. agenda   ","Qty.Scheduled  ","                                                            ","               ","Profissional   ","Profesional    ","Professional   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH4","N",01,00,00,"C","                                                            ","mv_par04       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Quantidade de agendamentos' ou")
    AADD(aHelpPor,"por 'Profissional'.")
  ELSEIF i==4
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR26
cPerg 									:= PADR("HSPR26", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/02'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Ordernar por ?                ","¿ordernar por ?               ","Ordere by ?                   ","mv_ch7","N",01,00,01,"C","                                                            ","mv_par07       ","Conv.Data/Adm  ","Conv.Fecha/Adm ","H.C.Date/Adm   ","                                                            ","               ","Conv.Paciente  ","Conv.Paciente  ","Pat.H.Care     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Convênio e data de admissão' ou")
    AADD(aHelpPor,"por 'Convênio e nome do paciente'.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR33
cPerg 									:= PADR("HSPR33", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do tipo de alta ?             ","¿De tipo de alta ?            ","From disch. type ?            ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF4   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o tipo de alta ?          ","¿A tipo de alta ?             ","To discharge type ?           ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF4   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do setor da alta ?            ","¿De Sector del Alta ?         ","From discharge department ?   ","mv_ch7","C",02,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o setor da alta ?         ","¿A Setor de Alta ?            ","To discharge department ?     ","mv_ch8","C",02,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordernar por ?                ","¿Ordenar por ?                ","Order by ?                    ","mv_ch9","N",01,00,01,"C","                                                            ","mv_par09       ","Data da alta   ","Fecha de alta  ","Disch.Date     ","                                                            ","               ","Paciente       ","Paciente       ","Patient        ","                                                            ","               ","Tipo de alta   ","Tipo de Alta   ","Disch.Type     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Óbito ?                       ","¿Obito ?                      ","Death ?                       ","MV_CHA","N",01,00,03,"C","                                                            ","mv_par10       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CHB","N",01,00,01,"C","                                                            ","mv_par11       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHC","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"do tipo de alta a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Tipos de Alta.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"do tipo de alta a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Tipos de Alta.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Data da alta','Nome do paciente'")
    AADD(aHelpPor,"ou por 'Tipo da alta'.")
  ELSEIF i==10
    AADD(aHelpPor,"Deseja que sejam apresentados os")
    AADD(aHelpPor,"pacientes que tiveram saída por")
    AADD(aHelpPor,"óbito ?")
  ELSEIF i==11
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==12
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC9
cPerg 									:= PADR("HSPRC9", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do horário ?                  ","¿De Hora ?                    ","From Hour ?                   ","mv_ch7","C",05,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"08","Até o horário ?               ","¿A Hora ?                     ","To Hour ?                     ","mv_ch8","C",05,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","mv_ch9","N",01,00,02,"C","                                                            ","mv_par09       ","Data atendim.  ","Fecha Atencion ","Serv.Date      ","                                                            ","               ","Nome paciente  ","Nombre Paciente","Patient name   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHA","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o horário inicial a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o horário final a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Data de atendimento' ou por")
    AADD(aHelpPor,"'Nome do paciente'.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDI
cPerg 									:= PADR("HSPRDI", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data do atendimento ?      ","¿Da fecha atencion ?          ","From attendance date ?        ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data do atendimento ?   ","¿A fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data do procedimento ?     ","¿De Fecha Procedimiento ?     ","From procedure date ?         ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data do procedimento ?  ","¿A Fecha Procedimiento ?      ","To procedure date ?           ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","MV_CH5","C",03,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","MV_CH6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do grupo de procedimento ?    ","¿De Grupo Procedimiento ?     ","From Procedure Group ?        ","MV_CH7","C",09,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o grupo de procedimento ? ","¿A Grupo ?                    ","To Group ?                    ","MV_CH8","C",09,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do procedimento ?             ","¿De Procedimiento ?           ","From Procedure ?              ","MV_CH9","C",09,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o procedimento ?          ","¿A Procedimiento ?            ","To Procedure ?                ","MV_CHA","C",09,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","MV_CHB","C",02,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","MV_CHC","C",02,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Do profissional ?             ","¿De Medico ?                  ","From Doctor ?                 ","MV_CHD","C",06,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Até o profissional ?          ","¿A Medico ?                   ","To Doctor ?                   ","MV_CHE","C",06,00,00,"G","                                                            ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Do prestador ?                ","¿De Prestador ?               ","From renderer ?               ","MV_CHF","C",06,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Até o prestador ?             ","¿A Prestador ?                ","To renderer ?                 ","MV_CHG","C",06,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Ordenar por ?                 ","¿Ordenar Por ?                ","Sort by ?                     ","MV_CHH","N",01,00,02,"C","                                                            ","mv_par17       ","Nome Paciente  ","Nombre Paciente","Patient Name   ","                                                            ","               ","Dat + Hor atend","Fch + Hor Atenc","Serv.Date+Time ","                                                            ","               ","Procedimento   ","Procedimiento  ","Procedure      ","                                                            ","               ","Setor          ","Sector         ","Sector         ","                                                            ","               ","Profissional   ","Medico         ","Doctor    ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"18","Agrupar por ?                 ","¿Agrupar Por ?                ","Group by ?                    ","MV_CHI","N",01,00,00,"C","                                                            ","mv_par18       ","Grupo Proc\Conv","Grupo Proc\Conv","Proc./HlthcrGrp","                                                            ","               ","Prestador\Prof.","Prestador\Prof.","Renderer/Prof. ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"19","Tipo de relatório ?           ","¿Tipo de Informe ?            ","Report type ?                 ","MV_CHJ","N",01,00,00,"C","                                                            ","mv_par19       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"20","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHK","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par20       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data do atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data do atendimento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de realização do ")
    AADD(aHelpPor,"procedimento inicial do período a") 
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de realização do ")
    AADD(aHelpPor,"procedimento final do período a") 
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Grupo de Procedimento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Grupo de Procedimento.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Procedimento.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Procedimento.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")             
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestador.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestador.")
  ELSEIF i==17
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por Nome do paciente,Data e horário")
    AADD(aHelpPor,"do atendimento, Procedimento, Setor") 
    AADD(aHelpPor,"ou por Profissional.")
  ELSEIF i==18
    AADD(aHelpPor,"Deseja agrupar as informações deste")
    AADD(aHelpPor,"relatório por Grupo de Procedimentos e")
    AADD(aHelpPor,"Convênio ou por Prestador e Profissional?")
  ELSEIF i==19
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais dos")
    AADD(aHelpPor,"Procedimentos Realizados.")
  ELSEIF i==20
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR62
cPerg 									:= PADR("HSPR62", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿Fc Inicial ?                 ","Initial Date ?                ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿Fc Final ?                   ","Final Date ?                  ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'17/02/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do  setor ?                   ","                              ","                              ","mv_ch3","C",09,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","71                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","                              ","                              ","mv_ch4","C",09,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","71                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par05       ","               ","               ","               ","02                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDQ
cPerg 									:= PADR("HSPRDQ", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da sala ?                     ","¿De Sala ?                    ","From room ?                   ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF3001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a sala ?                  ","¿A Sala ?                     ","To room ?                     ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF3001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de salas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Salas de Atendimento.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de salas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Salas de Atendimento.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC1
cPerg 									:= PADR("HSPRC1", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A sector ?                   ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de atendimento ?      ","¿De Fecha Atenc. ?            ","From attendance date ?        ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de atendimento ?   ","¿A Fecha Atenc. ?             ","To attendance date ?          ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do motivo de cancelamento ?   ","¿De Motivo anul. ?            ","From Cancel. Reason ?         ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GES   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o motivo de cancelamento ?","¿A Motivo anul. ?             ","To Cancell. Reason ?          ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GES   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Ordenar por ?                 ","¿Ordenar Por ?                ","Sort by ?                     ","mv_ch7","N",01,00,02,"C","                                                            ","mv_par07       ","Paciente       ","               ","Patient        ","                                                            ","               ","Dt.+Hr. Cancel.","               ","Dt.+Hr. Cancel.","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de atendimento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de motivos de cancelamento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivo de Cancelamento do")
    AADD(aHelpPor,"Atendimento.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de motivos de cancelamento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivo de Cancelamento do")
    AADD(aHelpPor,"Atendimento.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Nome do paciente' ou por 'Data")
    AADD(aHelpPor,"e hora do cancelamento'.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR49
cPerg 									:= PADR("HSPR49", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A  sector ?                  ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","02                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data do atendimento ?      ","¿De fecha atencion ?          ","From service date ?           ","mv_ch3","D",10,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até data do atendimento ?     ","¿A fecha atencion ?           ","To service date ?             ","MV_CH4","D",10,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'31/12/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Orden ?                      ","Sequence ?                    ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Qde atendimento","Qde Atendimento","Service Qty.   ","                                                            ","               ","Usuário        ","Usuario        ","User           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH6","N",01,00,01,"C","                                                            ","mv_par06       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de atendimento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Quantidade de atendimentos'ou")
    AADD(aHelpPor,"por 'Usuário'.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR40
cPerg 									:= PADR("HSPR40", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿Sucursal ?                   ","Branch ?                      ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data de prev. da alta ?    ","¿De Prevision de Alta ?       ","From discharge forecast ?     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'09/02/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data de prev. da alta ? ","¿A Previsao de Alta ?         ","To discharge forecast ?       ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'30/05/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do setor ?                    ","¿De Sector ?                  ","From department ?             ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","02                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o setor ?                 ","¿A Sector ?                   ","To department ?               ","MV_CH5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","02                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Tipo de relatório ?           ","¿Emite ?                      ","Issue ?                       ","MV_CH6","N",01,00,01,"C","                                                            ","mv_par06       ","Analítico      ","               ","Detailed       ","                                                            ","               ","Sintético      ","               ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe a filial a ser considerada")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de previsão de alta")
    AADD(aHelpPor,"inicial do período a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de previsão de alta")
    AADD(aHelpPor,"final do período a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==6
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais das") 
    AADD(aHelpPor,"Previsões de Leitos Vagos.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR47
cPerg 									:= PADR("HSPR47", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Ordenar por ?                 ","¿Tipo ?                       ","Type ?                        ","MV_CH1","C",01,00,01,"C","                                                            ","mv_par01       ","Setor          ","Sector         ","Sector         ","                                                            ","               ","Clínica        ","Clinica        ","Clinic         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Referência (MM/AAAA) ?        ","¿Referencia (MM/AAAA) ?       ","Reference (MM/YYYY) ?         ","MV_CH2","C",07,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","04/2006                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿De sector ?                  ","From Sector ?                 ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿A  sector ?                  ","To Sector ?                   ","MV_CH4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da clínica ?                  ","¿De Clinica ?                 ","From clinic ?                 ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a clínica ?               ","¿A Clinica ?                  ","To clinic ?                   ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH7","N",01,00,01,"C","                                                            ","mv_par07       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","UTI ?                         ","¿UTI ?                        ","ICU ?                         ","MV_CH8","N",01,00,01,"C","                                                            ","mv_par08       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_VALIDAIMP()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Setor' ou por 'Clínica'.")       
  ELSEIF i==2
    AADD(aHelpPor,"Informe o mês e o ano de referência")
    AADD(aHelpPor,"para que sejam apresentados os")
    AADD(aHelpPor,"pacientes atendidos neste período.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de clínicas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Clínica.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de clínicas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Clínicas.")
  ELSEIF i==7
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==8
    AADD(aHelpPor,"Deseja que sejam apresentados os pacientes")
    AADD(aHelpPor,"que utilizaram a UTI neste período?")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR51
cPerg 									:= PADR("HSPR51", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿Da Filial ?                  ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do plano ?                    ","¿De Plan ?                    ","From Health Care ?            ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o plano ?                 ","¿A Plan ?                     ","To Health Care ?              ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do profissional ?             ","¿ De Profesional ?            ","From Professional ?           ","mv_ch7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o profissional ?          ","¿A Profesional ?              ","To Professional ?             ","mv_ch8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do convênio ?                 ","¿De Convenio ?                ","From H. Care ?                ","MV_CH9","C",03,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o convênio ?              ","¿A Convenio ?                 ","To H. Care ?                  ","MV_CHA","C",03,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","076                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Ordenar por ?                 ","¿Ordenar Por ?                ","Sort by ?                     ","MV_CHB","N",01,00,00,"C","                                                            ","mv_par11       ","Nome Paciente  ","Nombre Paciente","Patient name   ","                                                            ","               ","Quarto/Leito   ","Habit./Cama    ","Room/bed       ","                                                            ","               ","Profissional   ","Medico         ","Doctor         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Separa por Setor ?            ","¿Salto por sector ?           ","Break by department ?         ","MV_CHC","N",01,00,00,"C","                                                            ","mv_par12       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHD","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Nome do paciente', 'Quarto e")
    AADD(aHelpPor,"leito' ou por 'Profissional'.")
  ELSEIF i==12
    AADD(aHelpPor,"Deseja separar as internações dos")
    AADD(aHelpPor,"setores por página ?")
  ELSEIF i==13
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDR
cPerg 									:= PADR("HSPRDR", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿ De Sucursal ?               ","FromBranch ?                  ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿ A Sucursal ?                ","To branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿ De Sector ?                 ","From Sector ?                 ","mv_ch3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","14                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿ A Sector ?                  ","To Sector ?                   ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","20                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do plano ?                    ","¿ De Plan ?                   ","From plan ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o plano ?                 ","¿ A Plan ?                    ","To plan ?                     ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do profissional ?             ","¿ De Profesional ?            ","From Professional ?           ","mv_ch7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o profissional ?          ","¿ A Profesional ?             ","To Professional ?             ","mv_ch8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do horário ?                  ","¿De hora ?                    ","From time ?                   ","mv_ch9","C",05,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","00:00                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"10","Até a horário ?               ","¿A hora ?                     ","To time ?                     ","mv_chA","C",05,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","23:59                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"11","Da data ?                     ","¿Fecha ?                      ","Date ?                        ","mv_chB","D",08,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","'13/02/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Do convênio ?                 ","¿De convenio ?                ","From healthcare ?             ","mv_chC","C",03,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Até o convênio ?              ","¿A convenio ?                 ","To healthcare ?               ","mv_chD","C",03,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHE","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de filiais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setor.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissional.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o horário inicial a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o horário final a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a data a ser considerada na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDS
cPerg 									:= PADR("HSPRDS", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do tipo de acomodação ?       ","¿De tipo Acomodacion ?        ","From accomodation type ?      ","MV_CH1","C",01,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","G07001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o tipo de acomodação ?    ","¿A Tp Acomodacion ?           ","To accomodation type ?        ","MV_CH2","C",01,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","z                                                           ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","G07001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'31/12/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","Agrupar por ?                 ","Agrupar por ?                 ","MV_CH5","C",01,00,01,"C","                                                            ","mv_par05       ","Tipo acomodação","Tipo Acomodação","Tipo Acomodação","                                                            ","               ","Setor          ","Sector         ","Sector         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Tipo de relatório ?           ","¿Tipo do relatorio ?          ","Type of Report ?              ","MV_CH6","C",01,00,02,"C","                                                            ","mv_par06       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de tipos de acomodação a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Leito.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de tipos de acomodação a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Leito.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Tipo de Acomodação' ou por")
    AADD(aHelpPor,"'Setor'.")
  ELSEIF i==6                                             
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da")
    AADD(aHelpPor,"Estatística de Ocupação Mensal.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRD4
cPerg 									:= PADR("HSPRD4", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Gráfico ?                     ","¿Visualiza Grafico ?          ","View Chart ?                  ","mv_ch3","N",01,00,01,"C","                                                            ","mv_par03       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDC
cPerg 									:= PADR("HSPRDC", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data da alta ?             ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data da alta ?          ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da clínica ?                  ","¿De Clinica ?                 ","From clinic ?                 ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a clínica ?               ","¿A Clinica ?                  ","To clinic ?                   ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da topografia ?               ","¿De Topografia ?              ","From Configuration ?          ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","LI    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a topografia ?            ","¿A Topografia ?               ","To Configuration ?            ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","LI    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Gráfico ?                     ","¿Visualiza Grafico ?          ","Graphical View ?              ","mv_ch7","N",01,00,02,"C","                                                            ","mv_par07       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data da alta inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data da alta final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de clínicas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Clínicas.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de clínicas a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Clínicas.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de topografias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Topografia.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de topografias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Topografia.")
  ELSEIF i==7
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==8
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDG
cPerg 									:= PADR("HSPRDG", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data da alta ?             ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data da alta ?          ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da topografia ?               ","¿De Topografia ?              ","From Configuration ?          ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","LI    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a topografia ?            ","¿A Topografia ?               ","To Configuration ?            ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","LI    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Gráfico ?                     ","¿Visualiza Grafico ?          ","View Chart ?                  ","mv_ch5","N",01,00,02,"C","                                                            ","mv_par05       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AAADD(aHelpPor,"Informe a data da alta inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data da alta final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    ADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de topografias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Topografia.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de topografias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Topografia.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==6
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDH
cPerg 									:= PADR("HSPRDH", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data da alta ?             ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data da alta ?          ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da classificação cir. ?       ","¿Clas.Cirurgica ?             ","Surgery Type ?                ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","CQ    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a classificação cir. ?    ","¿Clas.Cirurgica ?             ","Surgery Type ?                ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","CQ    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Gráfico ?                     ","¿Visualiza Grafico ?          ","View Chart ?                  ","mv_ch5","N",01,00,02,"C","                                                            ","mv_par05       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de classificações cirúrgicas a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Classificação Cirúrgica.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de classificações cirúrgicas a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Classificação Cirúrgica.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==6
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDK
cPerg 									:= PADR("HSPRDK", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data da alta ?             ","¿De fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data da alta ?          ","¿A fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Gráfico ?                     ","¿Visualiza gafico ?           ","View Graph ?                  ","mv_ch3","N",01,00,02,"C","                                                            ","mv_par03       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH4","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data da alta inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data da alta final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==4
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDL
cPerg 									:= PADR("HSPRDL", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data da alta ?             ","¿De fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data da alta ?          ","¿A fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'31/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Gráfico ?                     ","¿Visualiza gafico ?           ","View Graph ?                  ","mv_ch3","N",01,00,02,"C","                                                            ","mv_par03       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Impressora ?                  ","¿ ?                           ","Printer ?                     ","MV_CH4","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data da alta inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data da alta final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório?")                   
  ELSEIF i==4
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Esta informação é utilizada somente")
    AADD(aHelpPor,"para a verificação da quantidade de")
    AADD(aHelpPor,"linhas e a escolha da impressora")
    AADD(aHelpPor,"mais adequada.")     
    AADD(aHelpPor,"As configurações de impressão serão")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Impressoras.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))