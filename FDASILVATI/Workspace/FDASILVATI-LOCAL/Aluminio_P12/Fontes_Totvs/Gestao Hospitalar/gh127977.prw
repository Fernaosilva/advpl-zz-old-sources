#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH127977  ³ Autor ³ MICROSIGA             ³ Data ³ 11/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH127977()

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

Processa({|| ProcATU()},"Processando [GH127977]","Aguarde , processando preparação dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH127977] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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

// Cria grupo de perguntas HSPRAC
cPerg 									:= PADR("HSPRAC", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do armazém ?                  ","¿De Almacen ?                 ","From Warehouse ?              ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","AL    ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o armazém ?               ","¿A Almacen ?                  ","To Warehouse ?                ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","AL    ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do grupo de fármaco ?         ","¿De Grupo de farmaco ?        ","From drug group ?             ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAN   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o grupo de fármaco ?      ","¿A Grupo de farmaco ?         ","To drug group ?               ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAN   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do fármaco ?                  ","¿De farmaco ?                 ","From drug ?                   ","mv_ch5","C",03,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA0   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o fármaco ?               ","¿A farmaco ?                  ","To drug ?                     ","mv_ch6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA0   ","S","   ","          ","                                        "})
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
    AADD(aHelpPor,"de armazéns a serem considerados")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Armazéns.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de armazéns a serem considerados")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Armazéns.")
  ELSEIF i==3                                                                  
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de grupos de fármacos a serem")  
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Grupo de Fármacos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de grupos de fármacos a serem")  
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Grupo de Fármacos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de fármacos a serem considerados")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Fármacos.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de fármacos a serem considerados")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Fármacos.")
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

// Cria grupo de perguntas HSPR44
cPerg 									:= PADR("HSPR44", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor de solicitação ?     ","¿De Sector Solicitante ?      ","From requestor sector ?       ","MV_CH1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","03                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor de solicitação ?  ","¿A Sector Solicitante ?       ","To requestor sector ?         ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","11                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de solicitação ?      ","¿De fecha de Solicitud ?      ","From request date ?           ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'20/09/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de solicitação ?   ","¿A fecha de Solicitud ?       ","To request date ?             ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Apresenta nome do paciente ?  ","¿Emite Paciente ?             ","Issue patient ?               ","MV_CH5","N",01,00,02,"C","                                                            ","mv_par05       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Apresenta atend. parciais ?   ","¿Emite Parcial ?              ","Issue partial ?               ","MV_CH6","N",01,00,01,"C","                                                            ","mv_par06       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de solicitação inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de solicitação final")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe 'Sim', para que seja apresentado")
    AADD(aHelpPor,"o nome do paciente, ou 'Não', para que")
    AADD(aHelpPor,"seja apresentado somente os dados da")
    AADD(aHelpPor,"solicitação.") 
  ELSEIF i==6
    AADD(aHelpPor,"Informe 'Sim', para que sejam")
    AADD(aHelpPor,"apresentadas as solicitações não")
    AADD(aHelpPor,"atendidas e as que tiveram atendimento")
    AADD(ahelpPor,"parcial, ou 'Não', para que sejam")
    AADD(aHelpPor,"apresentadas somente as solicitações")
    AADD(aHelpPor,"não atendidas.")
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

// Cria grupo de perguntas HSPRA2
cPerg 									:= PADR("HSPRA2", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do hospital ?                ","¿De Hospital ?                ","From hospital ?               ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFF001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o hospital ?             ","¿A Hospital ?                 ","To hospital ?                 ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFF001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Tipo de Empréstimo ?         ","¿Tipos de Prestamo ?          ","Loan type ?                   ","mv_ch3","N",01,00,01,"C","                                                            ","mv_par03       ","Entradas       ","Entradas       ","Inflow         ","                                                            ","               ","Saídas         ","Salidas        ","Outflow        ","                                                            ","               ","Ambos          ","Ambos          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Impressora ?                 ","¿Impresora ?                  ","Printer ?                     ","mv_ch4","C",06,00,01,"G","HS_ValidaImp()                                              ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de hospitais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Hospitais.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de hospitais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Hospitais.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o tipo de empréstimo a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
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

// Cria grupo de perguntas HSPR53
cPerg 									:= PADR("HSPR53", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do hospital ?                 ","¿De Hospital ?                ","From Hospital ?               ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFF001","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"02","Até o hospital ?              ","¿A Hospital ?                 ","To Hospital ?                 ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFF001","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"03","Da data de empréstimo ?       ","¿De fecha ?                   ","From the Date ?               ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de empréstimo ?    ","¿A fecha ?                    ","To the Date ?                 ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Tipo de empréstimo ?          ","¿Tipos de Prestamo ?          ","Loan Type ?                   ","MV_CH5","N",01,00,00,"C","                                                            ","mv_par05       ","Entradas       ","Entradas       ","Inflows        ","                                                            ","               ","Saídas         ","Salidas        ","Outflows       ","                                                            ","               ","Ambos          ","Ambos          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de hospitais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Hospitais.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de hospitais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Hospitais.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de empréstimo inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de empréstimo final")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o tipo de empréstimo a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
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

// Cria grupo de perguntas HSR01A
cPerg 									:= PADR("HSR01A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do plano ?                    ","¿Plan ?                       ","Plan ?                        ","MV_CH1","C",06,00,00,"G","NaoVazio()                                                  ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Referência (MM/AA)?           ","¿Referencia ?                 ","Reference ?                   ","MV_CH2","C",05,00,00,"G","NaoVazio()                                                  ","MV_PAR02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99/99                                   "})
AADD(aRegs,{cPerg,"03","Apresenta procedimentos ?     ","¿Impresion Procedimiento ?    ","Print procedure ?             ","MV_CH3","N",01,00,00,"C","                                                            ","MV_PAR03       ","Cads. proced.  ","Cod.+Desc.Sist.","Code+Syst. Dscr","                                                            ","               ","Tab. proced.   ","Cod.+Desc.Conv.","Code+Hlthcr dsc","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"04","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CH4","N",01,00,00,"C","                                                            ","MV_PAR04       ","Procedimento   ","Procedimiento  ","Procedure      ","                                                            ","               ","Grupo Proc+Proc","Grupo Proc+Proc","Proc.Group+Proc","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","                                                            ","MV_PAR05       ","HS_ValidaImp() ","HS_ValidaImp() ","HS_ValidaImp() ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o código do plano a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o mês e o ano a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
  ELSEIF i==3                                                                                               
    AADD(aHelpPor,"Informe 'Cads. Proced'  para que sejam")
    AADD(aHelpPor,"apresentadas seguintes informações do")
    AADD(aHelpPor,"procedimento:(Código e Descrição) do")
    AADD(aHelpPor,"Cadastro de Procedimentos, ou")  
    AADD(aHelpPor,"'Tab.Proced' para apresentar(Código")
    AADD(aHelpPor,"e Descrição) da Tabela de")
    AADD(aHelpPor,"Procedimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por  'Procedimentos'  ou por")
    AADD(aHelpPor,"'Grupo de Procedimento e Procedimento'.")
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

// Cria grupo de perguntas HSPR11
cPerg 									:= PADR("HSPR11", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor de agendamento ?     ","¿De sector ?                  ","From sector ?                 ","MV_CH1","C",02,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor de agendamento ?  ","¿A sector ?                   ","To sector ?                   ","MV_CH2","C",02,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do profissional ?             ","¿De medico ?                  ","From doctor ?                 ","MV_CH3","C",06,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o profissional ?          ","¿A medico ?                   ","To doctor ?                   ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do plano ?                    ","¿De plan ?                    ","From plan ?                   ","MV_CH5","C",06,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o plano ?                 ","¿A plan ?                     ","To plan ?                     ","MV_CH6","C",06,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Referência (MM/AAAA) ?        ","¿Referencia (MM/AAAA) ?       ","Reference (MM/YYYY) ?         ","MV_CH7","C",07,00,00,"G","HS_VSX1RC0(7)                                               ","MV_PAR07       ","               ","               ","               ","11/2005                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Num. meses média ?            ","¿Num meses promedio ?         ","Number of average months ?    ","MV_CH8","N",02,00,00,"G","HS_VSX1RC0(9)                                               ","MV_PAR08       ","               ","               ","               "," 3                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","¿Orden Impresion ?            ","Print order ?                 ","MV_CH9","N",01,00,02,"C","                                                            ","MV_PAR09       ","Mês de ref.    ","Mes de referenc","Reference month","                                                            ","               ","Total          ","Total          ","Total          ","                                                            ","               ","Média          ","Promedio       ","Average        ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CHA","N",01,00,04,"C","                                                            ","MV_PAR10       ","Nenhum         ","Ninguno        ","None           ","                                                            ","               ","Mês de Ref.    ","Mes de Referenc","Reference month","                                                            ","               ","Total          ","Total          ","Total          ","                                                            ","               ","Média          ","Promedio       ","Average        ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHB","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo de")
    AADD(aHelpPor,"profissionais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo de")
    AADD(aHelpPor,"profissionais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o mês e o ano de referência")
    AADD(aHelpPor,"a serem considerados na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a quantidade de meses")
    AADD(aHelpPor,"retroativos, baseando-se no mês de")
    AADD(aHelpPor,"referência informado anteriormente.")
    AADD(aHelpPor,"Os meses informados neste campo serão")
    AADD(aHelpPor,"utilizados para o cálculo da média de")
    AADD(aHelpPor,"Agendamentos Cancelados.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Mês de referência', 'Total' ou")
    AADD(aHelpPor,"por 'Média'.")
  ELSEIF i==10
    AADD(aHelpPor,"Selecione o item a ser considerado no")
    AADD(aHelpPor,"gráfico cartesiano.")
    AADD(aHelpPor,"Se por  'Mês de referência',  'Total',")
    AADD(aHelpPor,"'Média'  ou  'Nenhum', caso não haja")
    AADD(aHelpPor,"interesse na emissão do gráfico.")
  ELSEIF i==11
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

// Cria grupo de perguntas HSPRC0
cPerg 									:= PADR("HSPRC0", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor de atendimento ?     ","¿De sector ?                  ","From sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","00                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor de atendimento ?  ","¿A sector ?                   ","To sector ?                   ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","12                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De convenio ?                ","From healthcare ?             ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","000                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A convenio ?                 ","To healthcare ?               ","MV_CH4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do plano ?                    ","¿De plan ?                    ","From plan ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o plano ?                 ","¿A plan ?                     ","To plan ?                     ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","000006                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Referência (MM/AAAA) ?        ","¿Referencia (MM/AAAA) ?       ","Reference (MM/YYYY) ?         ","MV_CH7","C",07,00,00,"G","HS_VSX1RC0(7)                                               ","mv_par07       ","               ","               ","               ","11/2005                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Tipo de atendimento ?         ","¿Tipo de Atención ?           ","Attendance type ?             ","MV_CH8","N",01,00,04,"C","                                                            ","mv_par08       ","Internação     ","Internación    ","Hospitalization","                                                            ","               ","Ambulatório    ","Ambulatorio    ","Clinic         ","                                                            ","               ","Pronto Atend.  ","Urgencia       ","Policlinic     ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Nro meses media ?             ","¿Nº meses en media ?          ","Number of average months ?    ","MV_CH9","N",02,00,00,"G","HS_VSX1RC0(9)                                               ","mv_par09       ","               ","               ","               "," 2                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Tipo do relatório ?           ","¿Tipo de informe ?            ","Report type ?                 ","MV_CHA","N",01,00,01,"C","                                                            ","mv_par10       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Ordenar por ?                 ","¿Orden de impresión ?         ","Print order ?                 ","MV_CHB","N",01,00,04,"C","                                                            ","mv_par11       ","Último mês     ","Ultimo Mes     ","Last month     ","                                                            ","               ","Qtde. total    ","Ctd. total     ","Total quantity ","                                                            ","               ","Média          ","Media          ","Average        ","                                                            ","               ","Descrição      ","Descripcion    ","Description    ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CHC","N",01,00,02,"C","                                                            ","mv_par12       ","Último mês     ","Ultimo Mes     ","Last month     ","                                                            ","               ","Qtde. total    ","Ctd total      ","Total quantity ","                                                            ","               ","Média          ","Media          ","Average        ","                                                            ","               ","Nenhum         ","Ningun         ","None           ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHD","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o mês e o ano de referência")
    AADD(aHelpPor,"a serem considerados na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a quantidade de meses")
    AADD(aHelpPor,"retroativos, baseando-se no mês de")
    AADD(aHelpPor,"referência informado anteriormente.")
    AADD(aHelpPor,"Os meses informados neste campo serão")
    AADD(aHelpPor,"utilizados para o cálculo da média de")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==10
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da")
    AADD(aHelpPor,"Estatística de Atendimentos.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Último mês', 'Quantidade total',")
    AADD(aHelpPor,"'Média' ou por 'Descrição'.")
  ELSEIF i==12
    AADD(aHelpPor,"Selecione o item a ser considerado no")
    AADD(aHelpPor,"gráfico cartesiano.")
    AADD(aHelpPor,"Se por  'Último mês',  'Quantidade total',")
    AADD(aHelpPor,"'Média'  ou  'Nenhum', caso não haja")
    AADD(aHelpPor,"interesse na emissão do gráfico.")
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

// Cria grupo de perguntas HSPR12
cPerg 									:= PADR("HSPR12", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de atendimento ?      ","                              ","                              ","MV_CH1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/08/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de atendimento ?   ","                              ","                              ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'09/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Tipo sanguíneo ?              ","                              ","                              ","MV_CH3","C",01,00,05,"C","                                                            ","mv_par03       ","A              ","               ","               ","                                                            ","               ","B              ","               ","               ","                                                            ","               ","AB             ","               ","               ","                                                            ","               ","O              ","               ","               ","                                                            ","               ","Todos          ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Fator Rh ?                    ","                              ","                              ","MV_CH4","C",01,00,03,"C","                                                            ","mv_par04       ","Rh+            ","               ","               ","                                                            ","               ","Rh-            ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do CEP ?                      ","                              ","                              ","MV_CH5","C",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o CEP ?                   ","                              ","                              ","MV_CH6","C",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da forma de recrutamento ?    ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GGT001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do setor de atendimento ?     ","                              ","                              ","MV_CH8","C",02,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","99                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","                              ","                              ","MV_CH9","C",01,00,03,"C","                                                            ","mv_par09       ","Tipo sanguíneo ","               ","               ","                                                            ","               ","Fator Rh       ","               ","               ","                                                            ","               ","Doador         ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Impressora ?                  ","                              ","                              ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Selecione o tipo sanguíneo a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Selecione o fator Rh a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a forma de recrutamento a")
    AADD(aHelpPor,"ser considerada na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Formas de Recrutamento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o setor a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Tipo sanguíneo', 'Fator Rh',")
    AADD(aHelpPor,"ou por 'Doador'.")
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

// Cria grupo de perguntas HSPR14
cPerg 									:= PADR("HSPR14", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de atendimento ?      ","¿Codigo Convenio ?            ","Insurance Cia.Code ?          ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de atendimento ?   ","¿Plan ?                       ","H.Plan ?                      ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'10/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Tipo sanguíneo ?              ","¿Fc Inicial FAT ?             ","INV.Initial Date ?            ","mv_ch3","C",01,00,01,"C","                                                            ","mv_par03       ","A              ","               ","               ","                                                            ","               ","B              ","               ","               ","                                                            ","               ","AB             ","               ","               ","                                                            ","               ","O              ","               ","               ","                                                            ","               ","Todos          ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Fator Rh ?                    ","¿Fc Final  FAT ?              ","INV.Final Date ?              ","mv_ch4","C",01,00,01,"C","                                                            ","mv_par04       ","Rh+            ","               ","               ","                                                            ","               ","Rh-            ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","De CEP ?                      ","¿CRM del Medico ?             ","Doctor CRM ?                  ","mv_ch5","C",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o CEP ?                   ","¿Tipo de Atencion ?           ","Type of Servicing ?           ","mv_ch6","C",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da forma de recrutamento ?    ","¿Facturado ?                  ","Invoiced ?                    ","mv_ch7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GGT001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do setor de atendimento ?     ","                              ","                              ","MV_CH8","C",02,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","99                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","                              ","                              ","MV_CH9","C",01,00,01,"C","                                                            ","mv_par09       ","Tipo sanguíneo ","               ","               ","                                                            ","               ","Fator Rh       ","               ","               ","                                                            ","               ","Doador         ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Impressora ?                  ","                              ","                              ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Selecione o tipo sanguíneo a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Selecione o fator Rh a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a forma de recrutamento a")
    AADD(aHelpPor,"a ser considerada na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Formas de Recrutamento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o setor a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Tipo sanguíneo', 'Fator Rh',")
    AADD(aHelpPor,"ou por 'Doador'.")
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

// Cria grupo de perguntas HSPR16
cPerg 									:= PADR("HSPR16", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de atendimento ?      ","¿Convenio ?                   ","Insurance Cia. ?              ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de atendimento ?   ","¿Plan ?                       ","H.Plan ?                      ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'10/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Tipo sanguíneo ?              ","                              ","                              ","MV_CH3","C",01,00,01,"C","                                                            ","mv_par03       ","A              ","               ","               ","                                                            ","               ","B              ","               ","               ","                                                            ","               ","AB             ","               ","               ","                                                            ","               ","O              ","               ","               ","                                                            ","               ","Todos          ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Fator Rh ?                    ","                              ","                              ","MV_CH4","C",01,00,01,"C","                                                            ","mv_par04       ","Rh+            ","               ","               ","                                                            ","               ","Rh-            ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do CEP ?                      ","                              ","                              ","MV_CH5","C",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o CEP ?                   ","                              ","                              ","MV_CH6","C",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","15050350                                                    ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da forma de recrutamento ?    ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GGT001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do setor de atendimento ?     ","                              ","                              ","MV_CH8","C",02,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","                              ","                              ","MV_CH9","C",01,00,01,"C","                                                            ","mv_par09       ","Tipo sanguíneo ","               ","               ","                                                            ","               ","Fator Rh       ","               ","               ","                                                            ","               ","Doador         ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Impressora ?                  ","                              ","                              ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Selecione o tipo sanguíneo a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Selecione o fator Rh a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de CEP's a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Municípios.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a forma de recrutamento a")
    AADD(aHelpPor,"a ser considerada na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Formas de Recrutamento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o setor a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Tipo sanguíneo', 'Fator Rh',")
    AADD(aHelpPor,"ou por 'Doador'.")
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

// Cria grupo de perguntas HSPR50
cPerg 									:= PADR("HSPR50", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Tipo de profissional ?        ","¿Tipo de Medico ?             ","Type of Doctor ?              ","mv_ch1","N",01,00,01,"C","                                                            ","mv_par01       ","Corpo Clínico  ","Cuerpo Clin.   ","Medical Staff  ","                                                            ","               ","Eventuais      ","Eventual.      ","Temporary      ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Situação ?                    ","¿Situacao ?                   ","Status ?                      ","mv_ch2","N",01,00,01,"C","                                                            ","mv_par02       ","Ativos         ","Activ.         ","Active         ","                                                            ","               ","Inativos       ","Inactiv.       ","Inactive       ","                                                            ","               ","Ambos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Cotista ?                     ","¿Accionista ?                 ","Shareholder ?                 ","mv_ch3","N",01,00,01,"C","                                                            ","mv_par03       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da especialidade ?            ","¿Especialidad ?               ","Speciality ?                  ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o tipo de profissional médico a")
    AADD(aHelpPor,"ser considerado na geração do relatório.") 
    AADD(aHelpPor,"Ao informar o tipo 'Corpo clínico',")
    AADD(aHelpPor,"serão considerados os profissionais:")
    AADD(aHelpPor," - Médicos internos,")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao informar o tipo 'Eventuais', serão")
    AADD(aHelpPor,"considerados os profissionais:")
    AADD(aHelpPor," - Médicos cooperados,")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao informar o tipo 'Todos', serão")
    AADD(aHelpPor,"considerados os profissionais:")
    AADD(aHelpPor," - Médicos internos,")
    AADD(aHelpPor," - Médicos cooperados,")
    AADD(aHelpPor," - Médicos externos,")
    AADD(aHelpPor," - Técnicos,")
    AADD(aHelpPor," - Enfermagem,")
    AADD(aHelpPor," - Fisioterapia,")
    AADD(aHelpPor," - Nutrição.")
  ELSEIF i==2
    AADD(aHelpPor,"Deseja que sejam apresentados os")
    AADD(aHelpPor,"profissionais: Ativos, Inativos ou")
    AADD(aHelpPor,"Ambos ?")
  ELSEIF i==3
    AADD(aHelpPor,"Informe 'Sim' para que sejam")
    AADD(aHelpPor,"apresentados os profissionais cotistas")
    AADD(aHelpPor,"do hospital,  'Não', caso contrário ou")
    AADD(aHelpPor,"'Todos' para serem apresentados todos os")
    AADD(aHelpPor,"profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a especialidade a ser")
    AADD(aHelpPor,"considerada na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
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

// Cria grupo de perguntas HSPR61
cPerg 									:= PADR("HSPR61", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de nascimento ?       ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de nascimento ?    ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe a data de nascimento inicial do")
    AADD(aHelpPor,"período a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de nascimento final do")
    AADD(aHelpPor,"período a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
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

// Cria grupo de perguntas HSPRB9
cPerg 									:= PADR("HSPRB9", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de nascimento ?       ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de nascimento ?    ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe a data de nascimento inicial do")
    AADD(aHelpPor,"período a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data de nascimento final do")
    AADD(aHelpPor,"período a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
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

// Cria grupo de perguntas HSPR03
cPerg 									:= PADR("HSPR03", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Núm. da solicitação ?         ","¿Nr de Solicitud ?            ","No.of Requisition ?           ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAI   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Tipo de relatório ?           ","¿Tipo de Informe ?            ","Report type ?                 ","MV_CH2","N",01,00,01,"C","                                                            ","mv_par02       ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Imprime cupom ?               ","¿Imp. Comprobante ?           ","Print coupon ?                ","MV_CH3","N",01,00,00,"C","                                                            ","mv_par03       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Porta impressão ?             ","¿Puerto Imp. ?                ","Print port ?                  ","MV_CH4","N",01,00,00,"C","                                                            ","mv_par04       ","LPT1           ","LPT1           ","LPT1           ","                                                            ","               ","LPT2           ","LPT2           ","LPT2           ","                                                            ","               ","COM1           ","COM1           ","COM1           ","                                                            ","               ","COM2           ","COM2           ","COM2           ","                                                            ","               ","COM3           ","COM3           ","COM3      ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"solicitação de materiais e medicamentos")
    AADD(aHelpPor,"à farmácia.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta à")
    AADD(aHelpPor,"Solicitação de Materiais e Medicamentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais das")
    AADD(aHelpPor,"Solicitações de Materiais e Medicamentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe 'Sim', para que seja impresso o")
    AADD(aHelpPor,"cupom de solicitação de materiais e")
    AADD(aHelpPor,"medicamentos para impressora matricial,")
    AADD(aHelpPor,"ou 'Não', caso contrário.")
    AADD(aHelpPor,"Ao informar 'Sim', selecione no campo")
    AADD(aHelpPor,"abaixo a porta que fará a impressão.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a porta de impressão para o")
    AADD(aHelpPor,"cupom de solicitação de materiais e")
    AADD(aHelpPor,"medicamentos.")
    AADD(aHelpPor,"Antes, selecione a opção 'Sim' do")
    AADD(aHelpPor,"campo acima.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR04
cPerg 									:= PADR("HSPR04", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Núm. da devolução ?           ","¿Nr de Devoluc. ?             ","Return Nbr. ?                 ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Imprime cupom ?               ","¿Imp. Comprobante ?           ","Print vourcher ?              ","MV_CH2","N",01,00,00,"C","                                                            ","mv_par02       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Porta impressão ?             ","¿Puerto Imp. ?                ","Print port ?                  ","MV_CH3","N",01,00,00,"C","                                                            ","mv_par03       ","LPT1           ","LPT1           ","LPT1           ","                                                            ","               ","LPT2           ","LPT2           ","LPT2           ","                                                            ","               ","COM1           ","COM1           ","COM1           ","                                                            ","               ","COM2           ","COM2           ","COM2           ","                                                            ","               ","COM3           ","COM3           ","COM3      ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"devolução de materiais e medicamentos")
    AADD(aHelpPor,"à farmácia.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta à")
    AADD(aHelpPor,"Devolução de Materiais e Medicamentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe 'Sim', para que seja impresso o")
    AADD(aHelpPor,"cupom de devolução de materiais e")
    AADD(aHelpPor,"medicamentos para impressora matricial,")
    AADD(aHelpPor,"ou 'Não', caso contrário.")
    AADD(aHelpPor,"Ao informar 'Sim', selecione no campo")
    AADD(aHelpPor,"abaixo a porta que fará a impressão.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a porta de impressão para o")
    AADD(aHelpPor,"cupom de devolução de materiais e")
    AADD(aHelpPor,"medicamentos.")
    AADD(aHelpPor,"Antes, selecione a opção 'Sim' do")
    AADD(aHelpPor,"campo acima.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR54
cPerg 									:= PADR("HSPR54", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿Fc Inicial ?                 ","Initial Date ?                ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿Fc Final ?                   ","Final Date ?                  ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do armazém ?                  ","¿Deposito ?                   ","Stock Room ?                  ","mv_ch3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","AL    ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código do armazém a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")  
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Armazéns.")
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

// Cria grupo de perguntas HSPR95
cPerg 									:= PADR("HSPR95", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do atendimento ?              ","¿De Reg. de Atencion ?        ","From attendance reg. ?        ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","000051                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o atendimento ?           ","¿A Reg. de Atencion ?         ","To attendance reg. ?          ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","000051                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de atendimentos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atendimentos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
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

// Cria grupo de perguntas HSPRC5
cPerg 									:= PADR("HSPRC5", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do livro ?                    ","¿Codigo del Libro ?           ","Tax record code ?             ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","¿De Fecha ?                   ","From date ?                   ","MV_CH2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data ?                  ","¿A Fecha ?                    ","To date ?                     ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Forma de apresentação ?       ","¿Modo ?                       ","Mode ?                        ","MV_CH4","N",01,00,00,"C","                                                            ","mv_par04       ","Conferência    ","Verificacion   ","Checking       ","                                                            ","               ","Livro          ","Libro          ","Record         ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Salta pág. por profissional ? ","¿Salta Pag. por Med. ?        ","Page break by Med. ?          ","MV_CH5","N",01,00,00,"C","                                                            ","mv_par05       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o código do livro entorpecente")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Livros.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Selecione a forma de apresentação do")
    AADD(AHelpPor,"livro de entorpecentes.")                                                
    AADD(aHelpPor,"Se para 'Conferência', ou emissão do")
    AADD(aHelpPor,"'Livro' para envio à Vigilância")
    AADD(aHelpPor,"Sanitária.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja apresentar os profissionais")
    AADD(aHelpPor,"separados por página ?")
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

// Cria grupo de perguntas HSPR83
cPerg 									:= PADR("HSPR83", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿De convenio ?                ","From healthcare ?             ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o convênio ?              ","¿A convenio ?                 ","To healthcare ?               ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","mv_ch3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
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

// Cria grupo de perguntas HSPRB4
cPerg 									:= PADR("HSPRB4", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do profissional ?             ","CRM medico                    ","CRM medico                    ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o profissional ?          ","Ate o CRM medico              ","Ate o CRM medico              ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Salta pag. por prestador ?    ","Salta Pg P/Prest.             ","Salta Pg P/Prest.             ","mv_ch3","N",01,00,01,"C","                                                            ","mv_par03       ","Sim            ","Sim            ","Sim            ","                                                            ","               ","Não            ","Nao            ","Nao            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da forma de repasse ?         ","                              ","                              ","mv_ch4","N",01,00,03,"C","                                                            ","mv_par04       ","Repas. c/ quit.","               ","               ","                                                            ","               ","Repas. s/ Quit.","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Apresenta pagamento médico ?  ","                              ","                              ","MV_CH5","N",01,00,04,"C","                                                            ","mv_par05       ","Total          ","               ","               ","                                                            ","               ","Parcial        ","               ","               ","                                                            ","               ","Não efetuado   ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Do convênio ?                 ","Do Convênio                   ","Do Convênio                   ","MV_CH6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Até o convênio ?              ","Ate Convênio                  ","Ate Convênio                  ","MV_CH7","C",03,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Do lote ?                     ","Lote De                       ","Lote De                       ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","000433                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Até o lote ?                  ","Lote Ate                      ","Lote Ate                      ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","000433                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Da data de criação do lote ?  ","Da Data do Lote               ","Da Data do Lote               ","MV_CHA","D",10,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","'17/04/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Até a data de criação do lote?","Ate Data do Lote              ","Ate Data do Lote              ","MV_CHB","D",10,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","'17/04/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Do prestador ?                ","Prestador de                  ","Prestador de                  ","MV_CHC","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Até o prestador ?             ","Prestador Ate                 ","Prestador Ate                 ","MV_CHD","C",06,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Tipo de atendimento ?         ","Tipo de Atendimento           ","Tipo de Atendimento           ","MV_CHE","N",01,00,03,"C","                                                            ","mv_par14       ","Internação     ","Internacao     ","Internacao     ","                                                            ","               ","Ambulatório    ","Ambulatorio    ","Ambulatorio    ","                                                            ","               ","Pronto Atend.  ","Pronto Atendime","Pronto Atendime","                                                            ","               ","Todos          ","Todos          ","Todos          ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Do ato médico ?               ","Do Ato Medico                 ","Do Ato Medico                 ","MV_CHF","C",02,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GMC   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Até o ato médico ?            ","Ate o Ato Medico              ","Ate o Ato Medico              ","MV_CHG","C",02,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GMC   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Guias com conciliação financ.?","                              ","                              ","MV_CHH","N",01,00,01,"C","                                                            ","mv_par17       ","Sim            ","               ","               ","                                                            ","               ","Não            ","               ","               ","                                                            ","               ","Todas          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"18","Impressora ?                  ","                              ","                              ","MV_CHI","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par18       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==3
    AADD(aHelpPor,"Deseja apresentar os prestadores")
    AADD(aHelpPor,"separados por página ?")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o tipo de repasse a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Se 'Repasse com quitação', este")
    AADD(aHelpPor,"considera os repasses: (Direto e")
    AADD(aHelpPor,"Quitação), ou o tipo  'Repasse sem")
    AADD(aHelpPor,"quitação', que considera os repasses:")
    AADD(aHelpPor,"(Faturamento e Acatamento).")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o tipo de pagamento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")                                                          
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==7                                                                                                 
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de lotes a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de lotes a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a data de criação do lote")
    AADD(aHelpPor,"inicial do período a ser considerado na")                                                                             
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a data de criação do lote")
    AADD(aHelpPor,"final do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prestadores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestador.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de atos médicos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Ato Médico.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atos médicos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Ato Médico.")
  ELSEIF i==17
    AADD(aHelpPor,"Informe 'Sim' para que sejam")
    AADD(aHelpPor,"consideradas as guias com conciliação")
    AADD(aHelpPor,"financeira, 'Não', caso contrário ou")
    AADD(aHelpPor,"'Todas'.") 
    AADD(aHelpPor,"As guias conciliadas são as que já")
    AADD(aHelpPor,"estão liquidadas.")
  ELSEIF i==18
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

// Cria grupo de perguntas HSPR09
cPerg 									:= PADR("HSPR09", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Apresenta guias por ?         ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Atendimento    ","               ","               ","                                                            ","               ","Lote           ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do plano ?                    ","                              ","                              ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até o plano ?                 ","                              ","                              ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da data de atendimento ?      ","                              ","                              ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até a data de atendimento ?   ","                              ","                              ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Apresenta guias faturadas ?   ","                              ","                              ","MV_CH6","N",01,00,02,"C","                                                            ","mv_par06       ","Sim            ","               ","               ","                                                            ","               ","Não            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do  lote ?                    ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o lote ?                  ","                              ","                              ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Tipo do Item ?                ","                              ","                              ","MV_CH9","N",01,00,02,"C","                                                            ","mv_par09       ","Procedimento   ","               ","               ","                                                            ","               ","Especialidade  ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Do  procedimento ?            ","                              ","                              ","MV_CHA","C",09,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Até o procedimento ?          ","                              ","                              ","MV_CHB","C",09,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Da  especialidade ?           ","                              ","                              ","MV_CHC","C",02,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Até a especialidade ?         ","                              ","                              ","MV_CHD","C",02,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFR001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Tipo de relatório ?           ","                              ","                              ","MV_CHE","N",01,00,01,"C","                                                            ","mv_par14       ","Analítico      ","               ","               ","                                                            ","               ","Sintético      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Do grupo de procedimento ?    ","                              ","                              ","MV_CHF","C",04,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Até o grupo de procedimento ? ","                              ","                              ","MV_CHG","C",04,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAQ   ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o tipo de apresentação das")
    AADD(aHelpPor,"guias a serem consideradas na geração")
    AADD(aHelpPor,"do relatório. Se por 'Atendimento' ou")
    AADD(aHelpPor,"por 'Lote'.")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao selecionar o tipo 'Atendimento',")
    AADD(aHelpPor,"informe a seguir o intervalo de")                                                                  
    AADD(aHelpPor,"datas de atendimento.")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao selecionar o tipo 'Lote', informe")
    AADD(aHelpPor,"a seguir o intervalo de lotes do")
    AADD(aHelpPor,"faturamento.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data de atendimento final")                     
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Selecione 'Sim'para que sejam apresentadas")
    AADD(aHelpPor,"somente as despesas faturadas ou 'Não'")
    AADD(aHelpPor,"para as despesas não faturadas.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de lotes a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Lotes.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o tipo de item a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Se por 'Procedimentos' ou por")
    AADD(aHelpPor,"'Especialidade'")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimentos.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimentos.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
  ELSEIF i==14
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da") 
    AADD(aHelpPor,"Análise do Teto Orçamenário.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a serem") 
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Grupo de Procedimentos.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a serem") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Grupo de Procedimentos.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR27
cPerg 									:= PADR("HSPR27", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de atendimento ?      ","¿De Fecha ?                   ","From Date ?                   ","MV_CH1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do horário de atendimento ?   ","Da Hora ?                     ","Da Hora ?                     ","MV_CH2","C",05,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"03","Até a data de atendimento ?   ","¿A Fecha ?                    ","To Date ?                     ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o horário de atendimento ?","Ate a Hora ?                  ","Ate a Hora ?                  ","MV_CH4","C",05,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"05","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","MV_CH5","C",03,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","MV_CH6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do plano ?                    ","¿De plan ?                    ","From plan ?                   ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o plano ?                 ","¿A plan ?                     ","To plan ?                     ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do setor de atendimento ?     ","¿De Sector ?                  ","From Sector ?                 ","MV_CH9","C",02,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o setor de atendimento ?  ","¿A Sector ?                   ","To Sector ?                   ","MV_CHA","C",02,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Do profissional ?             ","¿De Medico ?                  ","From Doctor ?                 ","MV_CHB","C",06,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até o profissional ?          ","¿A Medico ?                   ","To Doctor ?                   ","MV_CHC","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CHD","N",01,00,03,"C","                                                            ","mv_par13       ","Dt.aten/Nom Pac","Fch.Aten/NomPac","Serv.Dt/Patient","                                                            ","               ","Dt.atend/ Hora ","Fch.Aten/Hora  ","Serv.Dt/Time   ","                                                            ","               ","Dt.atend/Pront.","Dt.Aten/Prontua","Dt.Aten/Prontua","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Tipo de atendimento ?         ","¿Tipo Atencion ?              ","Attendance type ?             ","MV_CHE","N",01,00,04,"C","                                                            ","mv_par14       ","Ambulatório    ","Ambulatorio    ","Policlinic     ","                                                            ","               ","Pronto Atend.  ","P.A.           ","ER             ","                                                            ","               ","Internação     ","Internacion    ","Hospitalization","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Da empresa ?                  ","                              ","                              ","MV_CHF","C",06,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAE   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Até a empresa ?               ","                              ","                              ","MV_CHG","C",06,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAE   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHH","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par17       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o horário inicial do atendimento")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de atendimento final")                     
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o horário final do atendimento")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores de atendimento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores de atendimento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Data de Atendimento/Nome do")
    AADD(aHelpPor,"paciente', 'Data de Atendimento/ Hora'")
    AADD(aHelpPor,"ou por 'Data de Atendimento/Prontuário'.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o código inicial do intervalo de")
    AADD(aHelpPor,"empresas a serem consideradas na geração")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe o código final do intervalo de")
    AADD(aHelpPor,"empresas a serem consideradas na geração")
    AADD(aHelpPor,"do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Empresas.")
  ELSEIF i==17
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

// Cria grupo de perguntas HSPR92
cPerg 									:= PADR("HSPR92", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data de agendamento ?      ","¿De Fecha agend. ?            ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data de agendamento ?   ","¿A Fecha agend ?              ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de cads. da agend. ?  ","¿De fecha dig. ?              ","From Typing Date ?            ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de cads. da agend.?","¿A fecha Digit. ?             ","To Typing Date ?              ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor de agendamento ?     ","¿De Sector ?                  ","From Sector ?                 ","MV_CH5","C",02,00,00,"G","HS_VldR92(1)                                                ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Da sala ?                     ","¿De Sala ?                    ","From Room ?                   ","MV_CH6","C",04,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAV   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Até o setor de agendamento ?  ","¿A Sector ?                   ","To Sector ?                   ","MV_CH7","C",02,00,00,"G","HS_VldR92(2)                                                ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até a sala ?                  ","¿A Sala ?                     ","To Room ?                     ","MV_CH8","C",04,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAV   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do plano ?                    ","¿De Plan ?                    ","From H.Care ?                 ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o plano ?                 ","¿A Plan ?                     ","To H.Care ?                   ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Do profissional ?             ","¿De Medico ?                  ","From Physician ?              ","MV_CHB","C",06,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até o profissional ?          ","¿A Medico ?                   ","To Physician ?                ","MV_CHC","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Ordenar por ?                 ","¿Ordenar Por ?                ","Sort by ?                     ","MV_CHD","N",01,00,02,"C","                                                            ","mv_par13       ","Profissional   ","Medico         ","Doctor         ","                                                            ","               ","Sala           ","Sala           ","Room           ","                                                            ","               ","Horários       ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Apresenta cirurgias ?         ","¿Cirugias ?                   ","Surgeries ?                   ","MV_CHE","N",01,00,03,"C","                                                            ","mv_par14       ","Sem UTI        ","Sin CTI        ","No IC          ","                                                            ","               ","Com UTI        ","Con CTI        ","With IC        ","                                                            ","               ","Todas          ","Todas          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHF","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe a data do agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data do agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de inclusão do agendamento")
    AADD(aHelpPor,"do período inicial a ser considerado na")                                                                             
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de inclusão do agendamento")
    AADD(aHelpPor,"do período final a ser considerado na")                                                                             
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores de agendamento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de salas de atendimento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Salas de Atendimento.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores de agendamento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de salas de atendimento a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Salas de Atendimento.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a serem considerados na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a serem considerados")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a serem considerados")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Profissional', 'Sala' ou")
    AADD(aHelpPor,"por 'Horários'.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe se serão apresentadas as cirurgias")
    AADD(aHelpPor,"'Sem UTI' ou as 'Com UTI' na geração do")
    AADD(aHelpPor,"relatório.")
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

// Cria grupo de perguntas HSPR99
cPerg 									:= PADR("HSPR99", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Tipo de profissional ?        ","¿Tipo de Medico ?             ","Type of Doctor ?              ","mv_ch1","N",01,00,03,"C","                                                            ","mv_par01       ","Corpo clínico  ","Cuerpo Clin.   ","Medical Staff  ","                                                            ","               ","Eventuais      ","Eventual.      ","Temporary      ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Situação ?                    ","¿Situac.. ?                   ","Status ?                      ","mv_ch2","N",01,00,03,"C","                                                            ","mv_par02       ","Ativos         ","Activ.         ","Active         ","                                                            ","               ","Inativos       ","Inactiv.       ","Inactive       ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Cotista ?                     ","¿Accionista ?                 ","Shareholder ?                 ","mv_ch3","N",01,00,03,"C","                                                            ","mv_par03       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da especialidade ?            ","¿Especialidad ?               ","Specialty ?                   ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o tipo de profissional médico a")
    AADD(aHelpPor,"ser considerado na geração do relatório.") 
    AADD(aHelpPor,"Ao informar o tipo 'Corpo clínico',")
    AADD(aHelpPor,"serão considerados os profissionais:")
    AADD(aHelpPor," - Médicos internos,")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao informar o tipo 'Eventuais', serão")
    AADD(aHelpPor,"considerados os profissionais:")
    AADD(aHelpPor," - Médicos cooperados,")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"Ao informar o tipo 'Todos', serão")
    AADD(aHelpPor,"considerados os profissionais:")
    AADD(aHelpPor," - Médicos internos,")
    AADD(aHelpPor," - Médicos cooperados,")
    AADD(aHelpPor," - Médicos externos,")
    AADD(aHelpPor," - Técnicos,")
    AADD(aHelpPor," - Enfermagem,")
    AADD(aHelpPor," - Fisioterapia,")
    AADD(aHelpPor," - Nutrição.")
  ELSEIF i==2
    AADD(aHelpPor,"Deseja que sejam apresentados os")
    AADD(aHelpPor,"profissionais: Ativos, Inativos ou")
    AADD(aHelpPor,"Ambos ?")
  ELSEIF i==3
    AADD(aHelpPor,"Informe 'Sim' para que sejam")
    AADD(aHelpPor,"apresentados os profissionais cotistas")
    AADD(aHelpPor,"do hospital,  'Não', caso contrário ou")
    AADD(aHelpPor,"'Todos' para serem apresentados todos os")
    AADD(aHelpPor,"profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a especialidade a ser")
    AADD(aHelpPor,"considerada na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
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
 
// Cria grupo de perguntas HSPR23
cPerg 									:= PADR("HSPR23", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da tabela ?                   ","Cod. Tab. Preco (Mat/Med)?    ","Cod. Tab. Preco (Mat/Med)?    ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","000008                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCA   ","S","   ","          ","@!                                      "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","Data Referencia?              ","Data Referencia?              ","MV_CH0","D",10,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","'02/06/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe a tabela de materiais e")
    AADD(aHelpPor,"medicamentos a ser considerada na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Materiais e Medicamentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data a ser considerada na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Esta informação será utilizada para")
    AADD(aHelpPor,"apresentar os itens da tabela com a data ")
    AADD(aHelpPor,"de vigência igual a esta.")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))