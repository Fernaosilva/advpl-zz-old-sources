#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH140847  ³ Autor ³ MICROSIGA             ³ Data ³ 14/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH140847()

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

Processa({|| ProcATU()},"Processando [GH140847]","Aguarde , processando preparação dos arquivos")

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
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += GeraSX1()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += GeraSX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
			cTexto += GeraSIX()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Consulta padrao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consulta Padrão...")
 		cTexto += GeraSXB()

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH140847] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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

// Cria grupo de perguntas HSPA27
cPerg 									:= PADR("HSPA27",Len(SX1->X1_GRUPO))
aRegs 									:= {}                               

AADD(aRegs,{cPerg,"01","Tipo do Item?                 ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Farmaco        ","               ","               ","                                                            ","               ","Kit            ","               ","               ","                                                            ","               ","Excecao        ","               ","               ","                                                            ","               ","Todos          ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o tipo do item para ") 
    AADD(aHelpPor,"apresentação das informações. ")
    AADD(aHelpPor,"Se por 'Farmaco', 'Kit', ") 
    AADD(aHelpPor,"'Exceção' ou 'Todos'.")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR22
cPerg 									:= PADR("HSPR22", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do Atendimento ?              ","                              ","                              ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Ate Atendimento ?             ","                              ","                              ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Do Prontuario ?               ","                              ","                              ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Ate Prontuario ?              ","                              ","                              ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Da Data Atendimento?          ","                              ","                              ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Ate Data Atendimento?         ","                              ","                              ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'30/05/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Tipo de Relatorio ?           ","                              ","                              ","MV_CH7","N",01,00,01,"C","                                                            ","mv_par07       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Tipo de Impressao ?           ","                              ","                              ","MV_CH8","C",01,00,01,"C","                                                            ","mv_par08       ","Jato Tinta     ","               ","               ","                                                            ","               ","Laser          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","              ","@!                                      ","      "})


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
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o modelo de impressão para ") 
    AADD(aHelpPor,"apresentação das informações. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o tipo de impressora ") 
    AADD(aHelpPor,"para qual as informações serão ")
    AADD(aHelpPor,"enviadas. Se para 'Laser' ou para ")
    AADD(aHelpPor,"'Jato de tinta'.")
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
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next

// Cria grupo de perguntas HSPR22
cPerg 									:= PADR("HSR22A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Tipo de Relatorio ?           ","                              ","                              ","MV_CH1","N",01,00,01,"C","                                                            ","mv_par01       ","Imagem         ","Imagem         ","Imagem         ","                                                            ","               ","Texto          ","Texto          ","Texto          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Tipo de Impressao ?           ","                              ","                              ","MV_CH2","C",01,00,01,"C","                                                            ","mv_par02       ","Jato Tinta     ","               ","               ","                                                            ","               ","Laser          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","              ","@!                                      ","      "})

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
    AADD(aHelpPor,"Informe o modelo de impressão para ") 
    AADD(aHelpPor,"apresentação das informações. ")
    AADD(aHelpPor,"Se por 'Imagem' ou por 'Texto'.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o tipo de impressora ") 
    AADD(aHelpPor,"para qual as informações serão ")
    AADD(aHelpPor,"enviadas. Se para 'Laser' ou para ")
    AADD(aHelpPor,"'Jato de tinta'.")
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
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next

// Cria grupo de perguntas HSPABQ
cPerg 									:= PADR("HSPABQ", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do Setor ?                    ","                              ","                              ","MV_CH1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","02                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate Setor ?                   ","                              ","                              ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","05                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do Paciente ?                 ","                              ","                              ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Ate Paciente ?                ","                              ","                              ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da Data Atendimento ?         ","                              ","                              ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ate Data Atendimento ?        ","                              ","                              ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'30/12/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"de setores a serem considerados no")
    AADD(aHelpPor,"filtro da prescrição médica.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a serem considerados no")
    AADD(aHelpPor,"filtro da prescrição médica.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")  
    AADD(aHelpPor,"no filtro da prescrição médica.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")
    AADD(aHelpPor,"no filtro da prescrição médica.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")  
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado no filtro da")
    AADD(aHelpPor,"prescrição médica.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado no filtro da")
    AADD(aHelpPor,"prescrição médica.")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

  cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next



RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX2  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX2()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GGW","\DATA\                                  ","GGW990  ","REL CAD MAT/MED X UNIDADE CONS","REL CAD MAT/MED X UNIDADE CONS","REL CAD MAT/MED X UNIDADE CONS","                                        ","E",00," ","GGW_FILIAL+GGW_CDMEDI+GGW_CDITEM                                                                                                                                                                                                                          "," "})
AADD(aRegs,{"GNL","\DATA\                                  ","GNL990  ","REL CAD MAT/MED X ITEM PRESC. ","REL CAD MAT/MED X ITEM PRESC. ","REL CAD MAT/MED X ITEM PRESC. ","                                        ","E",00," ","GNL_FILIAL+GNL_CDMEDI+GNL_CDITEM                                                                                                                                                                                                                          "," "})
dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1])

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local aRegs  		:= {}, aCReord := {}
Local cTexto 		:= ''
Local aHelp	 := {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp  := ''

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GGA_QTAPRE")
 RecLock("SX3", .F.)
  DbDelete()
 MsUnlock()
EndIf

AADD(aArqUpd, "GGA")      


aCReord  := {{"GHX_ITEMBR", "GHX_FILIAL"}, ;
             {"GHX_TPITMP", "GHX_ITEMBR"}, ; 
             {"GHX_CDMEDI", "GHX_TPITMP"}, ;
             {"GHX_DSITEM", "GHX_CDMEDI"}, ;
             {"GHX_CDITMP", "GHX_DSITEM"}, ; 
             {"GHX_APRESE", "GHX_CDITMP"}, ;
             {"GHX_APRESD", "GHX_APRESE"}, ;
             {"GHX_CDITPO", "GHX_APRESD"}, ;
             {"GHX_CDFRQA", "GHX_CDITPO"}, ;
             {"GHX_DSFRQA", "GHX_CDFRQA"}, ;
             {"GHX_CDITUC", "GHX_DSFRQA"}, ;
 												{"GHX_CDUNIC", "GHX_CDITUC"}, ;
             {"GHX_DUNICO", "GHX_CDUNIC"}, ;
             {"GHX_DISPAR", "GHX_DUNICO"}, ;     
             {"GHX_IDREGI", "GHX_DISPAR"}, ;
             {"GHX_OBSREG", "GHX_IDREGI"}, ;
             {"GHX_OBSERV", "GHX_OBSREG"}, ;
 												{"GHX_DATPRE", "GHX_OBSERV"}, ;
             {"GHX_REGATE", "GHX_DATPRE"}, ;
             {"GHX_STATUS", "GHX_REGATE"}, ;
             {"GHX_SEQPRE", "GHX_STATUS"}, ;
 												{"GHX_MOTIVO", "GHX_SEQPRE"}, ;
             {"GHX_DESMOT", "GHX_MOTIVO"},;
             {"GHX_USUSUS", "GHX_DESMOT"},;
             {"GHX_DATSUS", "GHX_USUSUS"},;
             {"GHX_HORSUS", "GHX_DATSUS"}}  

               
AADD(aRegs,{"GHX","04","GHX_CDMEDI","C",15,00,"Cod Medicam ","Cod Medicam ","Cod Medicam ","Codigo do Medicamento    ","Codigo do Medicamento    ","Codigo do Medicamento    ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","05","GHX_DSITEM","C",30,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Medicamento    ","Descricao Medicamento    ","Descricao Medicamento    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('SB1',1,'GHX_CDMEDI','B1_DESC')                                                                                      ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","08","GHX_APRESD","C",50,00,"Apres. Dil. ","Apres. Dil. ","Apres. Dil. ","Apresentacao do Diluente ","Apresentacao do Diluente ","Apresentacao do Diluente ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","09","GHX_CDITPO","C",03,00,"Item Posolog","            ","            ","Codigo do Item Posologia ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","10","GHX_CDFRQA","C",06,00,"Codigo Freq ","            ","            ","Codigo da Frequencia     ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","11","GHX_DSFRQA","C",30,00,"Desc Freq   ","            ","            ","Descricao da Frequencia  ","Descricao da Frequencia  ","Descricao da Frequencia  ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GFZ',1,'GHX_CDFRQA','GFZ_DSFRQA')                                                                                   ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","12","GHX_CDITUC","C",03,00,"Item Un Cons","            ","            ","Codigo do Item Un. Consum","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","13","GHX_CDUNIC","C",02,00,"Cod Un. Cons","            ","            ","Codigo Unidade Consumo   ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","14","GHX_DUNICO","C",50,00,"Desc Un. Con","            ","            ","Desc. Unidade Consumo    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GGW',1,'GHX_CDMEDI + GHX_CDITUC','GGW_UMDRES')                                                                      ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","15","GHX_DISPAR","N",02,00,"Disparo     ","Disparo     ","Disparo     ","Qtde horas inic. aplicac.","Qtde horas inic. aplicac.","Qtde horas inic. aplicac.","@E 99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","16","GHX_IDREGI","C",01,00,"Regime      ","Regime      ","Regime      ","Identificacao Regime     ","Identificacao Regime     ","Identificacao Regime     ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Normal;1=Urgente;2=Se necessario                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","17","GHX_OBSREG","C",50,00,"Complemento ","Complemento ","Complemento ","Observcao do Regime      ","Observcao do Regime      ","Observcao do Regime      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","18","GHX_OBSERV","C",50,00,"Observacao  ","Observacao  ","Observacao  ","Observacao               ","Observacao               ","Observacao               ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","25","GHX_USUSUS","C",15,00,"Usuario Susp","            ","            ","Usuario da Suspensao     ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"„€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","26","GHX_DATSUS","D",08,00,"Data Suspens","            ","            ","Data da Suspensao        ","                         ","                         ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CTOD('  /  /  ')                                                                                                                ","      ",01,"Ä€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","27","GHX_HORSUS","C",05,00,"Hora Suspens","            ","            ","Hora da Suspensao        ","                         ","                         ","99:99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GHX_CDMEDI")
 HS_Reorden("GHX", aCReord,, @aRegs)
EndIf

AADD(aRegs,{"GHX","03","GHX_TPITMP","C",01,00,"Tipo        ","            ","            ","Tipo do Item             ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","1=Medicamento;2=Farmaco;3=Kit;4=Excecao                                                                                         ","                                                                                                                                ","                                                                                                                                ","                    ","HS_VLWHEN()                                                 ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","07","GHX_APRESE","C",50,00,"Apresentacao","Apresentacao","Apresentacao","Apresentacao do item     ","Apresentacao do item     ","Apresentacao do item     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHX","24","GHX_DESMOT","C",40,00,"Desc Motivo ","            ","            ","Descricao do Motivo      ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GHS',1,'GHX_MOTIVO','GHS_DESMOT')                                                                                   ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GHS', 1, GHX->GHX_MOTIVO, 'GHS_DESMOT',, .F. )                      ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

aCReord  := {{"GHU_ITEMBR", "GHU_FILIAL"}, ;
             {"GHU_TPITMP", "GHU_ITEMBR"}, ; 
             {"GHU_CDMEDI", "GHU_TPITMP"}, ;
             {"GHU_DSITEM", "GHU_CDMEDI"}, ;
             {"GHU_CDITMP", "GHU_DSITEM"}, ; 
             {"GHU_APRESE", "GHU_CDITMP"}, ;
             {"GHU_APRESD", "GHU_APRESE"}, ;
             {"GHU_CDITPO", "GHU_APRESD"}, ;
             {"GHU_CDFRQA", "GHU_CDITPO"}, ;
             {"GHU_DSFRQA", "GHU_CDFRQA"}, ;
             {"GHU_CDITUC", "GHU_DSFRQA"}, ;
 												{"GHU_CDUNIC", "GHU_CDITUC"}, ;
             {"GHU_DUNICO", "GHU_CDUNIC"}, ;
             {"GHU_SEQPRE", "GHU_DUNICO"}}  


aRegs := {}

AADD(aRegs,{"GHU","04","GHU_CDMEDI","C",15,00,"Cod Medicam ","Cod Medicam ","Cod Medicam ","Codigo do Medicamento    ","Codigo do Medicamento    ","Codigo do Medicamento    ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","05","GHU_DSITEM","C",30,00,"Descricao   ","Descricao   ","Descricao   ","Descricao Medicamento    ","Descricao Medicamento    ","Descricao Medicamento    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('SB1',1,'GHU_CDMEDI','B1_DESC')                                                                                      ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","08","GHU_APRESD","C",50,00,"Apres. Dil. ","Apres. Dil. ","Apres. Dil. ","Apresentacao do Diluente ","Apresentacao do Diluente ","Apresentacao do Diluente ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","09","GHU_CDITPO","C",03,00,"Item Posolog","            ","            ","Codigo do Item Posologia ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","10","GHU_CDFRQA","C",06,00,"Codigo Freq ","            ","            ","Codigo da Frequencia     ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","11","GHU_DSFRQA","C",30,00,"Desc Freq   ","            ","            ","Descricao da Frequencia  ","Descricao da Frequencia  ","Descricao da Frequencia  ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GFZ',1,'GHU_CDFRQA','GFZ_DSFRQA')                                                                                   ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","12","GHU_CDITUC","C",03,00,"Item Un Cons","            ","            ","Codigo do Item Un. Consum","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","13","GHU_CDUNIC","C",02,00,"Cod Un. Cons","            ","            ","Codigo Unidade Consumo   ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","14","GHU_DUNICO","C",50,00,"Desc Un. Con","            ","            ","Desc. Unidade Consumo    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GGW',1,'GHU_CDMEDI + GHU_CDITUC','GGW_UMDRES')                                                                      ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GHU_CDMEDI")
 HS_Reorden("GHU", aCReord,, @aRegs)
EndIf 

AADD(aRegs,{"GHU","03","GHU_TPITMP","C",01,00,"Tipo Item   ","Tipo Item   ","Tipo Item   ","Tipo do Item             ","Tipo do Item             ","Tipo do Item             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","1=Medicamento;2=Farmaco;3=Kit;4=Excecao                                                                                         ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHU","07","GHU_APRESE","C",50,00,"Apresentacao","Apresentacao","Apresentacao","Apresentacao do item     ","Apresentacao do item     ","Apresentacao do item     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

  
aRegs  := {}  
AADD(aRegs,{"GNL","01","GNL_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","02","GNL_CDMEDI","C",15,00,"Cod Medicam ","Cod Medicam ","Med. code   ","Codigo do Medicamento    ","Codigo de Medicamento    ","Medicine code            ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","03","GNL_CDITEM","C",03,00,"Cod Item    ","Cod Item    ","Item code   ","Codigo do Item           ","Codigo del item          ","Item code                ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","04","GNL_CODLOC","C",02,00,"Setor       ","Sector      ","Sector      ","Codigo do setor          ","Codigo del sector        ","Sector Code              ","@!                                           ","HS_VldA53()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCS   ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","05","GNL_NOMLOC","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao do setor       ","Descripcion del sector   ","Description of sector    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_INIPADR('GCS',1,GNL->GNL_CODLOC,'GCS_NOMLOC')                                                                                ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GCS',1,xFilial('GCS')+GNL_CODLOC,'GCS_NOMLOC')                       ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","06","GNL_DISPAR","N",02,00,"Disparo     ","Disparo     ","Disparo     ","Qtde horas inic. aplicac.","Qtde horas inic. aplicac.","Qtde horas inic. aplicac.","@E 99                                        ","HS_VldA53()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","07","GNL_IDREGI","C",01,00,"Regime      ","Regime      ","Regime      ","Identificacao Regime     ","Identificacao Regime     ","Identificacao Regime     ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Normal;1=Urgente;2=Se necessario                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","08","GNL_OBSREG","C",50,00,"Complemento ","Complemento ","Complemento ","Observcao do Regime      ","Observcao do Regime      ","Observcao do Regime      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNL","09","GNL_OBSERV","C",50,00,"Observacao  ","Observacao  ","Observacao  ","Observacao               ","Observacao               ","Observacao               ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

//HELP - GNL_CODLOC
aHelp := { "Informe o código do setor. Ele será    ",;
           "utilizado na rotina de prescrição ",;
           "médica para cálculo do disparo. "}
cHelp := "GNL_CODLOC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - GNL_DISPAR
cHelp := "GNL_DISPAR"
aHelp := { "Informe a quantidade de horas para o  ",;
           "início da aplicação."}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - GNL_IDREGI
aHelp := { "Selecione a identificação do regime a  ",;
           "ser cadastrada."}
cHelp := "GNL_IDREGI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

 //HELP - "GNL_OBSREG"
cHelp := "GNL_OBSREG"
aHelp := { "Informe a observação do regime a ser  ",;
           "cadastrada."}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - GNL_OBSERV
aHelp := { "Informe a observação para utilização na",;
           "prescrição médica a ser cadastrada."}
cHelp := "GNL_OBSERV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GGW","01","GGW_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," "," ","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","02","GGW_CDMEDI","C",15,00,"Cod Medicam ","Cod Medicam ","Med. code   ","Codigo do Medicamento    ","Codigo de Medicamento    ","Medicine code            ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","03","GGW_CDITEM","C",03,00,"Cod Item    ","Cod Item    ","Item code   ","Codigo do Item           ","Codigo del item          ","Item code                ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","04","GGW_IDPADR","C",01,00,"Padrao      ","Est.        ","Default     ","Identif da Apres. Padrao ","Identif Pres. Estandar   ","Ident. of def. present.  ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","05","GGW_UNICON","C",02,00,"Unid Consumo","Unid Consumo","Unid Consumo","Unidade de Consumo       ","Unidade de Consumo       ","Unidade de Consumo       ","@!                                           ","HS_VLDA53()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","SAH   ",01,"şÀ"," "," "," ","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","06","GGW_UMDRES","C",09,00,"Desc. Resum.","Desc. Resum.","Desc. Resum.","Desc. Unid. Med. Resumida","Desc. Unid. Med. Resumida","Desc. Unid. Med. Resumida","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('SAH', 1, 'GGW_UNICON', 'AH_UMRES')                                                                                    ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('SAH', 1, GGW_UNICON, 'AH_UMRES')                                    ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGW","07","GGW_IDMARK","C",01,00,"Marcador    ","Marcador    ","Marcador    ","Marcador                 ","Marcador                 ","Marcador                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

//HELP - UNICON
aHelp := { "Informe a unidade de consumo a ser ",;
           "cadastrada."}
cHelp := "GGW_UNICON"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



aCReord  := {{"GHV_CODCRM", "GHV_SEQPRE"}, ;
													{"GHV_NOMMED", "GHV_CODCRM"}, ;
													{"GHV_MOTIVO", "GHV_NOMMED"}, ;
             {"GHV_DESMOT", "GHV_MOTIVO"}, ; 
             {"GHV_USUSUS", "GHV_DESMOT"}, ;
             {"GHV_DATSUS", "GHV_USUSUS"}, ;
             {"GHV_HORSUS", "GHV_DATSUS"}, ; 
             {"GHV_IMPVIA", "GHV_HORSUS"}}  

aRegs  := {}

AADD(aRegs,{"GHV","10","GHV_CODCRM","C",06,00,"CRM Medico  ","            ","            ","CRM do Medico Prescricao ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","11","GHV_NOMMED","C",30,00,"Nome Medico ","            ","            ","Nome do Medico Prescricao","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('SRA', 11, 'GHV_CODCRM', 'RA_NOME')                                                                                  ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('SRA', 11, GHV->GHV_CODCRM, 'RA_NOME')                               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","12","GHV_USUSUS","C",15,00,"Usuario Susp","            ","            ","Usuario da Suspensao     ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"„€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","13","GHV_DATSUS","D",08,00,"Data Suspens","            ","            ","Data da Suspensao        ","                         ","                         ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CTOD('  /  /  ')                                                                                                                ","      ",01,"Ä€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","14","GHV_HORSUS","C",05,00,"Hora Suspens","            ","            ","Hora da Suspensao        ","                         ","                         ","99:99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","15","GHV_IMPVIA","C",01,00,"Impres. Via ","            ","            ","Impressao de via         ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"€€"," "," "," ","S","V","R"," ","                                                                                                                                ","0=Primeira via;1=Reimpressão                                                                                                    ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GHV_CODCRM")
 HS_Reorden("GHV", aCReord,, @aRegs)
Endif

AADD(aRegs,{"GHV","09","GHV_DESMOT","C",40,00,"Desc Motivo ","            ","            ","Descricao do Motivo      ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_X3RELAC('GHS', 1, 'GHV_MOTIVO', 'GHS_DESMOT')                                                                                ","      ",01,"”€"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_INIPADR('GHS', 1, GHV->GHV_MOTIVO, 'GHS_DESMOT',, .F. )                      ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GHV","06","GHV_STATUS","C",01,00,"Status      ","            ","            ","Status da prescri‡Æo     ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"€€"," "," "," ","S","V","R"," ","                                                                                                                                ","0=Suspensa;1=Ativa;2=Administrada;3=Encerrada                                                                                   ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

aRegs := {}
AADD(aRegs,{"GGB","05","GGB_CDFRQA","C",06,00,"Frq Administ","Frq Administ","Frq Administ","Freq. de Administracao   ","Freq. de Administracao   ","Freq. de Administracao   ","@!                                           ","HS_VldA53()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GFZ001",01,"şÀ"," "," "," ","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GGW","1","GGW_FILIAL+GGW_CDMEDI+GGW_CDITEM                                                                                                                                ","Codigo + Cod Item                                                     ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GGW","2","GGW_FILIAL+GGW_CDMEDI+GGW_IDPADR                                                                                                                                ","Codigo + Padrao                                                       ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GGW","3","GGW_FILIAL+GGW_UNICON                                                                                                                                           ","Cod Medicam+Unid Consumo                                              ","Cod Medicam+Unid Consumo                                              ","Med. code+Unid Consumo                                                ","U","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GNL","1","GNL_FILIAL+GNL_CDMEDI+GNL_CDITEM                                                                                                                                ","Codigo + Cod Item                                                     ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GNL","2","GNL_FILIAL+GNL_CDMEDI+GNL_CODLOC                                                                                                                                ","Codigo + Padrao                                                       ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSXB  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXB()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

DbSelectArea("SXB")
DbSetOrder(1)
DbSeek("GGA001")
While !Eof() .And. SXB->XB_ALIAS == "GGA001"
	RecLock("SXB", .F.)
		DbDelete()
	MsUnlock()
	dbSkip()
EndDo                 

DbGoTop()
DbSeek("GGI001")
While !Eof() .And. SXB->XB_ALIAS == "GGI001"
	RecLock("SXB", .F.)
		DbDelete()
	MsUnlock()
	dbSkip()
EndDo

aRegs  := {}
AADD(aRegs,{"GGW001","1","01","DB","Med X Unid. Consumo ","Med X Unid. Consumo ","Med X Unid. Consumo ","GGW                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","2","01","01","Codigo + Cod Item   ","Codigo + Cod Item   ","Codigo + Cod Item   ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","2","02","03","Cod Medicam+unid Con","Cod Medicam+unid Con","Med. Code+unid Consu","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","01","01","Cod Item            ","Cod Item            ","Item code           ","GGW_CDITEM                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","01","02","Unid Consumo        ","Unid Consumo        ","Unid Consumo        ","GGW_UNICON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","01","03","Desc. Resum.        ","Desc. Resum.        ","Desc. Resum.        ","GGW_UMDRES                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","02","01","Unid Consumo        ","Unid Consumo        ","Unid Consumo        ","GGW_UNICON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","02","02","Desc. Resum.        ","Desc. Resum.        ","Desc. Resum.        ","GGW_UMDRES                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","4","02","03","Cod Item            ","Cod Item            ","Item code           ","GGW_CDITEM                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","5","01","  ","                    ","                    ","                    ","GGW->GGW_CDITEM                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGW001","6","01","  ","                    ","                    ","                    ","#HS_FilGGW()                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","1","01","DB","Med x Apresentacao  ","Med x Apresentacao  ","Med x Apresentacao  ","GGA                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","2","01","03","Apresentacao        ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","2","02","01","Codigo + Cod Item   ","Codigo + Cod Item   ","Codigo + Cod Item   ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","01","Apresentacao        ","Apresentacao        ","Apresentacao        ","GGA_APRESE                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","02","Apresent. Diluente  ","                    ","                    ","HS_IniPadr('GGD', 3, GGA_CDDILU+GGA_CDITED, 'GGD_APRESE' ,, .F.)                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","03","Via de Acess        ","Via de Acess        ","Via de Acess        ","GGA_CODVIA                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","04","Descricao Via       ","Descricao Via       ","                    ","HS_IniPadr('GE4', 1, GGA_CODVIA, 'GE4_DESVIA' ,, .F.)                                                                                                                                                                                                     ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","05","Form Adminis        ","Form Adminis        ","Form Adminis        ","GGA_CDFORA                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","06","Descricao Form Admin","                    ","                    ","HS_IniPadr('GFX', 1, GGA_CDFORA, 'GFX_DSFORA' ,, .F.)                                                                                                                                                                                                     ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","07","Cod Medicam         ","Cod Medicam         ","Cod Medicam         ","GGA_CDMEDI                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","01","08","Cod Item            ","Cod Item            ","Cod Item            ","GGA_CDITEM                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","01","Apresentacao        ","Apresentacao        ","Apresentacao        ","GGA_APRESE                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","02","Apresent. Diluente  ","                    ","                    ","HS_IniPadr('GGD', 3, GGA_CDDILU+GGA_CDITED, 'GGD_APRESE' ,, .F.)                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","03","Via de Acess        ","Via de Acess        ","Via de Acess        ","GGA_CODVIA                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","04","Descricao Via       ","Descricao Via       ","                    ","HS_IniPadr('GE4', 1, GGA_CODVIA, 'GE4_DESVIA' ,, .F.)                                                                                                                                                                                                     ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","05","Form Adminis        ","Form Adminis        ","Form Adminis        ","GGA_CDFORA                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","06","Descricao Form Admin","                    ","                    ","HS_IniPadr('GFX', 1, GGA_CDFORA, 'GFX_DSFORA' ,, .F.)                                                                                                                                                                                                     ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","07","Cod Medicam         ","Cod Medicam         ","Cod Medicam         ","GGA_CDMEDI                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","4","02","08","Cod Item            ","Cod Item            ","Cod Item            ","GGA_CDITEM                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","5","01","  ","                    ","                    ","                    ","GGA->GGA_CDITEM                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GGA001","6","01","  ","                    ","                    ","                    ","#HS_FilGGA()                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GFX001","5","01","  ","                    ","                    ","                    ","GFX->GFX_CDFORA                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})


dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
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
Return('SXB : ' + cTexto  + CHR(13) + CHR(10))
