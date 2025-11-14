#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH127847  ³ Autor ³ MICROSIGA             ³ Data ³ 20/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH127847()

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

Processa({|| ProcATU()},"Processando [GH127847]","Aguarde , processando preparação dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH127847] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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

// Cria grupo de perguntas HSPR64
cPerg 									:= PADR("HSPR64", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Tipo de despesa ?             ","¿ Tipo Tabla ?                ","Table Type ?                  ","MV_CH1","N",01,00,01,"C","HS_VldTab()                                                 ","MV_PAR01       ","Materiais      ","Materiales     ","Material       ","                                                            ","               ","Medicamentos   ","Medicamentos   ","Medicine       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Situação ?                    ","¿Aciva ?                      ","Active ?                      ","MV_CH2","N",01,00,02,"C","                                                            ","MV_PAR02       ","Ativas         ","No             ","No             ","                                                            ","               ","Inativas       ","Si             ","Yes            ","                                                            ","               ","Ambas          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da tabela ?                   ","¿ De Tabla ?                  ","From Table ?                  ","MV_CH3","C",06,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","000022                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCA   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a tabela ?                ","¿ A Tabla ?                   ","To Table ?                    ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","000023                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCA   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH5","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Selecione o tipo de despesa a ser")
    AADD(aHelpPor,"considerada na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Deseja que sejam apresentadas as tabelas")
    AADD(aHelpPor,"Ativas, Inativas ou Ambas?")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de tabelas de materiais e medicamentos a")  
    AADD(aHelpPor,"ser considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Materiais e Medicamentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de tabelas de materiais e medicamentos a")  
    AADD(aHelpPor,"ser considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Materiais e Medicamentos.")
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

// Cria grupo de perguntas HSPR69
cPerg 									:= PADR("HSPR69", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da tabela ?                   ","¿De tabla ?                   ","From Table ?                  ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","000005                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GD2   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a tabela ?                ","¿ A tabla ?                   ","To Table ?                    ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","000005                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GD2   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da categoria ?                ","¿ De categoria ?              ","From Category ?               ","mv_ch3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","CT    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a categoria ?             ","¿ A categoria ?               ","To Category ?                 ","mv_ch4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","10                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","CT    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Situação ?                    ","¿ Tablas ?                    ","Tables ?                      ","mv_ch5","N",01,00,03,"C","                                                            ","mv_par05       ","Ativas         ","               ","Active         ","                                                            ","               ","Inativas       ","               ","Not Active     ","                                                            ","               ","Ambas          ","               ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de tabelas de taxas e diárias a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Taxas e Diárias.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de tabelas de taxas e diárias a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Taxas e Diárias.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de categorias de taxas e diárias a") 
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Categoria de Taxas e Diárias.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de tabelas de taxas e diárias a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Categoria de Taxas e Diárias.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja que sejam apresentadas as tabelas")
    AADD(aHelpPor,"Ativas, Inativas ou Ambas?")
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

// Cria grupo de perguntas HSPR65
cPerg 									:= PADR("HSPR65", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da tabela ?                   ","¿ De Tabla ?                  ","From Table ?                  ","MV_CH1","C",06,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","000022                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GDB   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a tabela ?                ","¿ A Tabla ?                   ","To Table ?                    ","MV_CH2","C",06,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","000023                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GDB   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do grupo de procedimento ?    ","¿ De Grp Procedimiento ?      ","From Procedure Group ?        ","MV_CH3","C",02,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o grupo de procedimento ? ","¿ A Grp Procedimiento ?       ","To Procedure Group ?          ","MV_CH4","C",02,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAW   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Situação ?                    ","¿ Activa ?                    ","Active ?                      ","MV_CH5","N",01,00,01,"C","                                                            ","MV_PAR05       ","Ativas         ","No             ","No             ","                                                            ","               ","Inativas       ","Si             ","Yes            ","                                                            ","               ","Ambas          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ordenar por ?                 ","¿Ordem de Impresion ?         ","Printing Order ?              ","MV_CH6","N",01,00,02,"C","                                                            ","MV_PAR06       ","Descrição Proc.","Descripc. Proc.","Proc.Descript. ","                                                            ","               ","Código Proc.   ","Codigo Proc.   ","Proc.Code      ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH7","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de tabelas de procedimentos a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Procedimentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de tabelas de procedimentos a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta a")
    AADD(aHelpPor,"Tabela de Procedimentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a") 
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Grupo de Procedimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de grupos de procedimentos a ser") 
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Grupo de Procedimentos.")
  ELSEIF i==5
    AADD(aHelpPor,"Deseja que sejam apresentadas as tabelas")
    AADD(aHelpPor,"Ativas, Inativas ou Ambas?")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.")   
    AADD(aHelpPor,"Se por 'Descrição do procedimento' ou")
    AADD(aHelpPor,"por 'Código do procedimento'.")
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

// Cria grupo de perguntas HSPRDN
cPerg 									:= PADR("HSPRDN", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/10/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/08'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do plano ?                    ","¿De Plan ?                    ","From Plan ?                   ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o plano ?                 ","¿A Plan ?                     ","To Plan ?                     ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch5","C",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o setor ?                 ","¿A el Sector ?                ","To Sector ?                   ","mv_ch6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da pendência?                 ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GEY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até a pendência?              ","                              ","                              ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GEY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Tipo de relatório ?           ","                              ","                              ","MV_CH9","N",01,00,02,"C","                                                            ","mv_par09       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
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
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de pendências a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pendências.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de pendências a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pendências.")
  ELSEIF i==9
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais das")
    AADD(aHelpPor,"Pendências de Guias.")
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

// Cria grupo de perguntas HSPR63
cPerg 									:= PADR("HSPR63", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","15                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A sector ?                   ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","15                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de atendimento ?      ","¿De Fecha Atend ?             ","From attend. date ?           ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de atendimento ?   ","¿A Fecha Atend ?              ","To attend. date ?             ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'01/12/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Apresenta guias com alta ?    ","¿Alta ?                       ","Discharge ?                   ","MV_CH5","N",01,00,03,"C","                                                            ","mv_par05       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","Todas          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de atendimento final")                     
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe se serão apresentadas as guias")
    AADD(aHelpPor,"com alta no período considerado")
    AADD(aHelpPor,"na geração do relatório.")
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

// Cria grupo de perguntas HSPRB3
cPerg 									:= PADR("HSPRB3", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do profissional ?               ","¿CRM del medico ?             ","Doctor SMB number ?           ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","0000                                                        ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Informe o profissional a ser considerado")
    AADD(aHelpPor,"na emissão do recibo médico.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC6
cPerg 									:= PADR("HSPRC6", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Apresenta guias pré faturadas?","¿Pre Facuramiento ?           ","Pre-Invoicing ?               ","mv_ch1","N",01,00,01,"C","                                                            ","mv_par01       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do atendimento ?              ","¿De Atencion ?                ","From Service ?                ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até o atendimento ?           ","¿A Atencion ?                 ","To Service ?                  ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03      ","               ","               ","               ","                                                           ","               ","               ","               ","               ","                                                          ","               ","               ","                ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","           ","                                                           ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da guia ?                     ","¿De Guia ?                    ","From Form ?                   ","MV_CH4","C",20,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até a guia ?                  ","¿A formulario ?               ","To Form ?                     ","MV_CH5","C",20,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Deseja que sejam apresentadas as guias")
    AADD(aHelpPor,"pré- faturadas ?") 
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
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

// Cria grupo de perguntas HSPRC7
cPerg 									:= PADR("HSPRC7", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da guia ?                     ","¿Formulario Inicial ?         ","Initial Guide ?               ","mv_ch1","C",20,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a guia ?                  ","¿Formulario Final ?           ","Final Guide ?                 ","mv_ch2","C",20,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿Convenio Inicial ?           ","Initial H.Care ?              ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿Convenio Final ?             ","Final H.Care ?                ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do plano ?                    ","¿Plan Inicial ?               ","Initial H.Care ?              ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o plano ?                 ","¿Plan Final ?                 ","Final H.Care ?                ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da data de faturamento ?      ","¿De Facturado ?               ","From Invoiced ?               ","mv_ch7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até a data de faturamento ?   ","¿A Facturado ?                ","To Patient ?                  ","mv_ch8","D",08,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do prontuário ?               ","¿De Paciente ?                ","From Patient ?                ","mv_ch9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o prontuário ?            ","¿Paciente Final ?             ","Final Patient ?               ","mv_cha","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Do atendimento ?              ","¿De Reg. Atencion ?           ","From Service Reg. ?           ","mv_chb","C",06,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até o atendimento ?           ","¿A Reg. Atencion ?            ","To Service Regist. ?          ","mv_chc","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Reemissão ?                   ","¿Reemision ?                  ","Reissue ?                     ","mv_chd","N",01,00,02,"C","                                                            ","mv_par13       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Do documento ?                ","¿De Documento ?               ","From Document ?               ","mv_che","C",07,00,00,"G","                                                            ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Até o documento ?             ","¿A Documento ?                ","To Document ?                 ","mv_chf","C",07,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Da data de emissão ?          ","¿De Emision ?                 ","From Issue ?                  ","mv_chg","D",08,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Até a data de emissão ?       ","¿A Emision ?                  ","To Issue ?                    ","mv_chh","D",08,00,00,"G","                                                            ","mv_par17       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"18","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHI","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par18       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de guias a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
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
    AADD(aHelpPor,"Informe a data de faturamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data de faturamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")  
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==13
    AADD(aHelpPor,"Deseja que sejam reemitidas as")
    AADD(aHelpPor,"solicitações de detalhamento dos valores")
    AADD(aHelpPor,"pagos e os glosados ?")
    AADD(aHelpPor,"Para a reemissão, informe os campos a")
    AADD(aHelpPor,"seguir.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o número inicial do intervalo")   
    AADD(aHelpPor,"de documentos de faturamento a ser")
    AADD(aHelpPor,"considerado na geração do relatório,")
    AADD(aHelpPor,"caso seja necessário a reemissão.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o número final do intervalo")
    AADD(aHelpPor,"de documentos de faturamento a ser")
    AADD(aHelpPor,"considerado na geração do relatório,")
    AADD(aHelpPor,"caso seja necessário a reemissão.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe a data inicial de emissão da")
    AADD(aHelpPor,"solicitação para que esta seja")
    AADD(aHelpPor,"considerada novamente na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==17
    AADD(aHelpPor,"Informe a data final de emissão da")
    AADD(aHelpPor,"solicitação para que esta seja")
    AADD(aHelpPor,"considerada novamente na geração do")
    AADD(aHelpPor,"relatório.")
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

// Cria grupo de perguntas HSPRAA
cPerg 									:= PADR("HSPRAA", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿Convenio ?                   ","Healthcare ?                  ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até o setor ?                 ","¿A Sector ?                   ","To Sector ?                   ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do plano ?                    ","¿De Plan ?                    ","From plan ?                   ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o plano ?                 ","¿A Plan ?                     ","To plan ?                     ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Número do lote ?              ","¿Nr del Lote ?                ","Lot Number ?                  ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Número do processo ?          ","¿Nº Proceso ?                 ","Process Number ?              ","MV_CH7","C",15,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Número do título ?            ","¿Nr del Titulo ?              ","Bill Number ?                 ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Da data de atendimento ?      ","¿De Fch. Atencion ?           ","From attendance date ?        ","MV_CH9","D",08,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até a data de atendimento ?   ","¿A Fch. Atencion ?            ","To attendance date ?          ","MV_CHA","D",08,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Tipo de relatório ?           ","¿Tipo ?                       ","Type ?                        ","MV_CHB","N",01,00,02,"C","                                                            ","mv_par11       ","Sintético      ","Sintetico      ","Summary        ","                                                            ","               ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Ordenar por  ?                ","¿Orden ?                      ","Order ?                       ","MV_CHC","N",01,00,01,"C","                                                            ","mv_par12       ","Nome paciente  ","Nombre Paciente","Patient Name   ","                                                            ","               ","Dt.atendimento ","Fc.Atencion    ","Attendance Dt. ","                                                            ","               ","Registro atend.","Nr. Atencion   ","Attendance Nbr.","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Impressora ?                  ","¿Impressora ?                 ","Printer ?                     ","MV_CHD","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Informe o convênio a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o número do lote do convênio")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o número do processo de")
    AADD(aHelpPor,"faturamento a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o número do título de")
    AADD(aHelpPor,"faturamento a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a data de atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a data de atendimento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==11
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da")
    AADD(aHelpPor,"Faturas por Lote.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Nome do paciente', 'Data")
    AADD(aHelpPor,"de atendimento' ou por 'Registro de")
    AADD(aHelpPor,"atendimento.")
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

// Cria grupo de perguntas HSPRDU
cPerg 									:= PADR("HSPRDU", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿Convenio ?                   ","Healthcare ?                  ","mv_ch1","C",03,00,00,"G","HS_VPerRDU()                                                ","mv_par01       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","03                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até o setor ?                 ","¿A Sector ?                   ","To sector ?                   ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","03                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do plano ?                    ","¿De Plan ?                    ","From plan ?                   ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o plano ?                 ","¿A plan ?                     ","To plan ?                     ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Da data de atendimento ?      ","¿De fcha. Atención ?          ","From attendance date ?        ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Até a data de atendimento ?   ","¿A Fc. Atencion ?             ","To attendance date ?          ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","'31/12/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Tipo de relatório ?           ","¿Tipo ?                       ","Type ?                        ","MV_CH8","N",01,00,02,"C","                                                            ","mv_par08       ","Sintético      ","Sintetico      ","Summary        ","                                                            ","               ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CH9","N",01,00,01,"C","                                                            ","mv_par09       ","Nome paciente  ","Nombre Paciente","Patient Name   ","                                                            ","               ","Dt.atendimento ","Fc.Atencion    ","Attendance Dt. ","                                                            ","               ","Reg. Atendim.  ","Nr. Atencion   ","Attendance Nbr.","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o convênio a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.") 
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data do atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data do atendimento final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais das")
    AADD(aHelpPor,"Contas não enviadas.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Nome do paciente', 'Data")
    AADD(aHelpPor,"de atendimento' ou por 'Registro de")
    AADD(aHelpPor,"atendimento.")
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

// Cria grupo de perguntas HSPRAB
cPerg 									:= PADR("HSPRAB", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De Sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿Fecha Inicial ?              ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Tipo de despesa ?             ","¿Items ?                      ","Items ?                       ","mv_ch3","N",01,00,04,"C","                                                            ","mv_par03       ","Mat/Med        ","Mat/Med        ","Mat/Phys.      ","                                                            ","               ","Taxas/Diárias  ","Tasas/Diarias  ","Fees/Daily Rate","                                                            ","               ","Procedimentos  ","Procedimientos ","Procedures     ","                                                            ","               ","Todos          ","Todos          ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Da data ?                     ","¿Fecha Inicial ?              ","Initial Date ?                ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Quantidade de dias ?          ","¿Dias ?                       ","Days ?                        ","mv_ch5","N",02,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","¿  Impresora ?                ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Selecione o tipo de despesa a ser")
    AADD(aHelpPor,"considerada na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data a partir da qual esta")
    AADD(aHelpPor,"será considerada na geração do")                                                                             
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a quantidade de dias a serem")
    AADD(aHelpPor,"consideradas, a partir da data informada")
    AADD(aHelpPor,"anteriormente.")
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

// Cria grupo de perguntas HSPRD9
cPerg 									:= PADR("HSPRD9", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿De convenio ?                ","From health care ?            ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate o convênio ?              ","¿A convenio ?                 ","To health care ?              ","mv_ch2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","zzz                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data de vencimento ?       ","¿D vencimiento ?              ","From due date ?               ","mv_ch3","D",10,00,00,"G","HS_HSPRD9(1)                                                ","mv_par03       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data de vencimento ?    ","¿A vencimiento ?              ","To due date ?                 ","mv_ch4","D",10,00,00,"G","HS_HSPRD9(2)                                                ","mv_par04       ","               ","               ","               ","'31/12/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do título ?                   ","¿De titulo ?                  ","From bill ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o título ?                ","¿A titulo ?                   ","To bill ?                     ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de vencimento do título")
    AADD(aHelpPor,"inicial do período a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de vencimento do título")
    AADD(aHelpPor,"final do período a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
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

// Cria grupo de perguntas HSPRDM
cPerg 									:= PADR("HSPRDM", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De fecha ?                   ","From date ?                   ","MV_CH1","D",10,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A fecha ?                    ","To date ?                     ","MV_CH2","D",10,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Situação do orçamento ?       ","¿Estatus ?                    ","Status ?                      ","MV_CH3","N",01,00,04,"C","                                                            ","mv_par03       ","Aberto         ","               ","Opened         ","                                                            ","               ","Confirmado     ","               ","Confirmed      ","                                                            ","               ","Rejeitado      ","               ","Rejected       ","                                                            ","               ","Todos          ","               ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Apresenta despesas ?          ","¿Imprime gastos ?             ","Print expenses ?              ","MV_CH4","N",01,00,01,"C","                                                            ","mv_par04       ","Sim            ","               ","Yes            ","                                                            ","               ","Não            ","               ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Clasificacion ?              ","Sorting ?                     ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Num.orçamento  ","               ","Budget number  ","                                                            ","               ","Data           ","               ","Date           ","                                                            ","               ","Paciente       ","               ","Patient        ","                                                            ","               ","Situação       ","               ","Status         ","                                                            ","               ","Tipo atend.    ","               ","Service Ty","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe a situação do orçamento a ser")
    AADD(aHelpPor,"considerada na geração do relatório:")
    AADD(aHelpPor,"'Aberto', 'Confirmado', 'Rejeitado' ou") 
    AADD(aHelpPor,"'Todos'.")
  ELSEIF i==4
    AADD(aHelpPor,"Infome 'Sim' para que as despesas")
    AADD(aHelpPor,"orçadas sejam apresentadas, e 'Não'") 
    AADD(aHelpPor,"para que seja apresentado somente a")
    AADD(aHelpPor,"identificação do orçamento.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Número do orçamento', 'Data',")
    AADD(aHelpPor,"'Paciente', 'Situação' ou por 'Tipo de")
    AADD(aHelpPor,"atendimento.")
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

// Cria grupo de perguntas HSPRA8
cPerg 									:= PADR("HSPRA8", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do orçamento ?                ","¿De presupuesto ?             ","From Budget ?                 ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GO0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o orçamento ?             ","¿A presupuesto ?              ","To Budget ?                   ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GO0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data do orçamento ?        ","¿De fecha de presup. ?        ","From Budget Date ?            ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data do orçamento ?     ","¿A fecha de presup. ?         ","To Budget Date ?              ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'01/12/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Situação do orçamento ?       ","¿Estatus ?                    ","Status ?                      ","mv_ch5","N",01,00,01,"C","                                                            ","mv_par05       ","Aberto         ","Pendiente      ","Pending        ","                                                            ","               ","Confirmado     ","Confirmado     ","Confirmed      ","                                                            ","               ","Rejeitado      ","Rechazado      ","Rejected       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Tipo de atendimento ?         ","¿Tipo ?                       ","Type ?                        ","mv_ch6","N",01,00,01,"C","                                                            ","mv_par06       ","Internação     ","Internacion    ","Confinement    ","                                                            ","               ","Ambulatório    ","Ambulatorio    ","Policlinic.    ","                                                            ","               ","Pronto Atend.  ","Emergencia.    ","ER             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","MV_CH7","C",03,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o convênio ?              ","¿A Convenio ?                 ","To Health Care ?              ","MV_CH8","C",03,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do plano ?                    ","¿De Plan ?                    ","From plan ?                   ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o plano ?                 ","¿A Plan ?                     ","To plan ?                     ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","000050                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHB","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de orçamentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Orçamentos.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de orçamentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Orçamentos.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data do orçamento inicial do")
    AADD(aHelpPor,"período a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data do orçamento final do")
    AADD(aHelpPor,"período a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a situação do orçamento a ser")
    AADD(aHelpPor,"considerada na geração do relatório:")
    AADD(aHelpPor,"Aberto, Confirmado ou Rejeitado.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de planos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio X Plano.")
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

// Cria grupo de perguntas HSPR07
cPerg 									:= PADR("HSPR07", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","'01/01/02'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'03/08/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De Convenio ?                ","From H. Care ?                ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A Convenio ?                 ","To H. Care ?                  ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do usuário ?                  ","¿Usuario, de ?                ","From User ?                   ","mv_ch5","C",15,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o usuário ?               ","¿A Usuario ?                  ","To User ?                     ","mv_ch6","C",15,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")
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
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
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

// Cria grupo de perguntas HSPRDV
cPerg 									:= PADR("HSPRDV", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De sector ?                  ","From sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A sector ?                   ","To sector ?                   ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Referência (MM/AA) ?          ","¿Referencia (MM/AA) ?         ","Reference (MM/YY) ?           ","MV_CH3","C",05,00,00,"G","HS_VPerRDV()                                                ","mv_par03       ","               ","               ","               ","10/05                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Situação da guia ?            ","¿Situacion de formularios ?   ","Form status ?                 ","MV_CH4","N",01,00,03,"C","                                                            ","mv_par04       ","Lote           ","Solo Lote      ","Lot only       ","                                                            ","               ","Fatura         ","Solo FACTURA   ","INVOICE only   ","                                                            ","               ","Ambas          ","Ambas          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Tipo de relatório ?           ","¿Informe ?                    ","Report ?                      ","MV_CH5","N",01,00,02,"C","                                                            ","mv_par05       ","Analítico      ","Analitico      ","Detailed       ","                                                            ","               ","Sintético      ","Sintetico      ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o mês e o ano a serem")
    AADD(aHelpPor,"considerados na geração do relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a siuação da guia a ser")
    AADD(aHelpPor,"considerada na geração do relatório.")
    AADD(aHelpPor,"")
    AADD(aHelpPor,"A opção 'Lote' apresenta as guias com")
    AADD(aHelpPor,"o lote atribuído e  a  opção 'Fatura'")
    AADD(aHelpPor,"apresenta as as guias com fatura gerada")
    AADD(aHelpPor,"ou que já estejam em processo de")
    AADD(aHelpPor,"'Associação no Extrato do Convênio',")
    AADD(aHelpPor,"'Liquidação' ou 'Quitação' da despesa.")
  ELSEIF i==5
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da")
    AADD(aHelpPor,"Participação no faturamento.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório ?")                   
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

// Cria grupo de perguntas HSPR21
cPerg 									:= PADR("HSPR21", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿De Convenio ?                ","From H. Insurance ?           ","MV_CH1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o convênio ?              ","¿A Convenio ?                 ","To H. Insurance ?             ","MV_CH2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do pacote ?                   ","¿De Paquete ?                 ","From package ?                ","MV_CH3","C",09,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o pacote ?                ","¿A Paquete ?                  ","To package ?                  ","MV_CH4","C",09,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZZZZ                                                   ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","S","   ","          ","                                        "})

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
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de pacotes a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Procedimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de pacotes a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Procedimentos.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRAE
cPerg 									:= PADR("HSPRAE", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Data para processamento       ","Data P/Processamento          ","Data P/Processamento          ","mv_ch1","N",01,00,02,"C","                                                            ","mv_par01       ","Data do atend. ","Data de Atendim","Data de Atendim","                                                            ","               ","Data do lote   ","Data do Lote   ","Data do Lote   ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   "," ","N  ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","Da Data                       ","Da Data                       ","mv_ch2","D",10,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'17/08/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data ?                  ","Ate Data                      ","Ate Data                      ","mv_ch3","D",10,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'30/09/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do prestador ?                ","Do Prestador                  ","Do Prestador                  ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o prestador ?             ","Ate Prestador                 ","Ate Prestador                 ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Apresenta guias faturadas ?   ","Gerada Fatura                 ","Gerada Fatura                 ","mv_ch6","N",01,00,03,"C","                                                            ","mv_par06       ","Sim            ","Sim            ","Sim            ","                                                            ","               ","Não            ","Nao            ","Nao            ","                                                            ","               ","Ambas          ","Ambos          ","Ambos          ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do convênio ?                 ","Do Convênio                   ","Do Convênio                   ","mv_ch7","C",03,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o convênio  ?             ","Ate Convênio                  ","Ate Convênio                  ","mv_ch8","C",03,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do setor ?                    ","Do Setor                      ","Do Setor                      ","mv_ch9","C",02,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o setor ?                 ","Ate Setor                     ","Ate Setor                     ","mv_cha","C",02,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Tipo de atendimento ?         ","Tipo de Atendimento           ","Tipo de Atendimento           ","mv_chb","N",01,00,04,"C","                                                            ","mv_par11       ","Internação     ","Internacao     ","Internacao     ","                                                            ","               ","Ambulatório    ","Ambulatorio    ","Ambulatorio    ","                                                            ","               ","Pronto Atend.  ","Pronto Atendime","Pronto Atendime","                                                            ","               ","Todos          ","Todos          ","Todos          ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Tipo de relatório  ?          ","                              ","                              ","MV_CHC","N",01,00,01,"C","                                                            ","mv_par12       ","Analítico      ","               ","               ","                                                            ","               ","Sintético      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})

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
    AADD(aHelpPor,"A data a ser considerada abaixo")
    AADD(aHelpPor,"será baseada no 'Atendimento' ou")
    AADD(aHelpPor,"na 'Criação do lote' ?")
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
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==6
    AADD(aHelpPor,"Deseja que sejam apresentadas somente as")
    AADD(aHelpPor,"despesas já faturadas, as não faturadas")
    AADD(aHelpPor,"ou todas as despesas lançadas no")
    AADD(aHelpPor,"período ?")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o tipo de atendimento a ser")
    AADD(aHelpPor,"considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==12
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais da") 
    AADD(aHelpPor,"Produção por Prestador/Médico/Convênio.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPR19
cPerg 									:= PADR("HSPR19", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿Del sector ?                 ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿Al sector ?                  ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿ Da data ?                   ","From Date ?                   ","mv_ch3","D",10,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿ A fecha ?                   ","To Date ?                     ","mv_ch4","D",10,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'31/12/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do convênio ?                 ","¿ De convenio ?               ","From Health Care ?            ","mv_ch5","C",03,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o convênio ?              ","¿Al convenio ?                ","To Health Care ?              ","mv_ch6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do usuário ?                  ","¿Del usuario ?                ","From User ?                   ","mv_ch7","C",15,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","Administrador                                               ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","USR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o usuário ?               ","¿ Al usuario ?                ","To User ?                     ","mv_ch8","C",15,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","Administrador                                               ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","USR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Tipo de atendimento ?         ","¿ Tipo Atencion ?             ","Type of Servicing ?           ","mv_ch9","N",01,00,04,"C","                                                            ","mv_par09       ","Internação     ","               ","Confinement    ","                                                            ","               ","Ambulatório    ","               ","Policlinic     ","                                                            ","               ","Pronto Atend.  ","               ","E.R.           ","                                                            ","               ","Todos          ","               ","All            ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Ordenar por ?                 ","¿ Clasificacion ?             ","Classification ?              ","mv_cha","N",01,00,02,"C","                                                            ","mv_par10       ","Data/ paciente ","               ","By Date/Patient","                                                            ","               ","Data/ hora     ","               ","Date/Time      ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHB","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período")
    AADD(aHelpPor,"a ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de usuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Usuários.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o tipo de atendimento a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a ordem para a apresentação das") 
    AADD(aHelpPor,"informações.") 
    AADD(aHelpPor,"Se por 'Data/ paciente' ou por")
    AADD(aHelpPor,"'Data/ hora'.")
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

// Cria grupo de perguntas HSPR78
cPerg 									:= PADR("HSPR78", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","¿De sector ?                  ","From Sector ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","¿A  sector ?                  ","To Sector ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","zz                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do procedimento ?             ","¿De Procedimiento ?           ","From Procedure ?              ","mv_ch3","C",09,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o procedimento ?          ","¿A  Procedimiento ?           ","To Procedure ?                ","mv_ch4","C",09,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzzzzz                                                   ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do prestador ?                ","¿De prestador ?               ","From renderer ?               ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o prestador ?             ","¿A  prestador ?               ","To renderer ?                 ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do profissional ?             ","¿De medico ?                  ","From Doctor ?                 ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o profissional ?          ","¿A  medico ?                  ","To Doctor ?                   ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do convênio ?                 ","¿De convenio ?                ","From Health Care ?            ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o convênio ?              ","¿A  convenio ?                ","To Health Care ?              ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Da data ?                     ","¿De fecha de gasto ?          ","From Expense Date ?           ","MV_CHB","D",10,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","MV_CHC","D",10,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","'31/12/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Apresenta guias faturadas ?   ","¿Fatcurados ?                 ","Billed ?                      ","MV_CHD","C",01,00,01,"C","                                                            ","mv_par13       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","Ambas          ","Todos          ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de procedimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta")
    AADD(aHelpPor,"ao Cadastro de Procedimentos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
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
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==13
    AADD(aHelpPor,"Deseja que sejam apresentadas somente as")
    AADD(aHelpPor,"despesas já faturadas, as não faturadas")
    AADD(aHelpPor,"ou todas as despesas realizadas pelo")
    AADD(aHelpPor,"profissional no período ?")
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

// Cria grupo de perguntas HSPRD0
cPerg 									:= PADR("HSPRD0", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prestador ?                ","¿De prestador ?               ","From service renderer ?       ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prestador ?             ","¿ Al  prestador ?             ","To service renderer ?         ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do profissional ?             ","¿ De profeisional ?           ","From professional ?           ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o profissional ?          ","¿ Al profesional ?            ","To  professional ?            ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data de lançamento ?       ","¿ De fecha asiento ?          ","From entry date ?             ","mv_ch5","D",10,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data de lançamento ?    ","¿ A Fecha asiento ?           ","To entry date ?               ","mv_ch6","D",10,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/02/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Apresenta as contas a pagar ? ","¿ Cuentas por Pagar ?         ","Accounts Payable ?            ","mv_ch7","N",01,00,03,"C","                                                            ","mv_par07       ","Geradas        ","               ","Generated      ","                                                            ","               ","Não geradas    ","               ","Not generated  ","                                                            ","               ","Todas          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data do lançamento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data do lançamento final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Deseja que sejam apresentadas as contas")
    AADD(aHelpPor,"a pagar 'Geradas', 'Não geradas' ou")
    AADD(aHelpPor,"'Todas'?")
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

// Cria grupo de perguntas HSPRD1
cPerg 									:= PADR("HSPRD1", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prestador ?                ","¿De Prestador ?               ","From Service Renderer ?       ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prestador ?             ","¿Al  Prestador ?              ","To Service Renderer ?         ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","000002                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do profissional ?             ","¿ De Profesional ?            ","From Professional ?           ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o profissional ?          ","¿A  Profesional ?             ","To Professional ?             ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data de lançamento ?       ","¿De Fecha asiento ?           ","From Entry Date ?             ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/11/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data de lançamento ?    ","¿A Fecha asiento ?            ","To Entry Date ?               ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data de lançamento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data de lançamento final")
    AADD(aHelpPor,"do período a ser considerado na")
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

// Cria grupo de perguntas HSPRD2
cPerg 									:= PADR("HSPRD2", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do prestador ?                ","¿De prestador ?               ","From renderer ?               ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o prestador ?             ","¿A  prestador ?               ","To renderer ?                 ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do profissional ?             ","¿De profesional ?             ","From Professional ?           ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o profissional ?          ","¿A profesional ?              ","To Professional ?             ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do convênio ?                 ","¿De convenio ?                ","From Health Care ?            ","mv_ch5","C",03,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o convênio ?              ","¿A  convenio ?                ","To Health Care ?              ","mv_ch6","C",03,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da data de lançamento ?       ","¿De fecha asiento ?           ","From Entry Date ?             ","mv_ch7","D",10,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até a data de lançamento ?    ","¿A  fecha ?                   ","To Date ?                     ","mv_ch8","D",10,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Apresenta guias faturadas ?    ","¿Cuentas por Pagar ?          ","Accounts Payable ?            ","mv_ch9","N",01,00,03,"C","                                                            ","mv_par09       ","Geradas         ","              ","Generated      ","                                                            ","               ","Não geradas     ","               ","Not Generated ","                                                            ","               ","Todas          ","               ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Tipo de relatório ?           ","¿Tipo de Informe ?            ","Report Type ?                 ","MV_CHA","N",01,00,00,"C","                                                            ","mv_par10       ","Analítico      ","               ","Detailed       ","                                                            ","               ","Sintético      ","               ","Summarized     ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHB","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")             
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data de lançamento inicial")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data de lançamento final")
    AADD(aHelpPor,"do período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Deseja que sejam apresentados os títulos")
    AADD(aHelpPor,"'Gerados', 'Não gerados' ou 'Todos'?")
  ELSEIF i==10
    AADD(aHelpPor,"Selecione, a opção 'Analítico', para que")
    AADD(aHelpPor,"o relatório seja impresso com as")
    AADD(aHelpPor,"informações completas, ou 'Sintético',")
    AADD(aHelpPor,"com as informações principais do") 
    AADD(aHelpPor,"Pagamento por Produção e Glosa.")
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

// Cria grupo de perguntas HSPRD7
cPerg 									:= PADR("HSPRD7", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De fecha ?                   ","From Date ?                   ","MV_CH1","D",10,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A fecha ?                    ","To Date ?                     ","MV_CH2","D",10,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do prestador ?                ","¿De Prestador ?               ","From renderer ?               ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o prestador ?             ","¿A Prestador ?                ","To renderer ?                 ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿A profesional ?              ","From Professional ?           ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o profissional ?          ","¿Al profesional ?             ","To Professional ?             ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Apresenta guias faturadas ?   ","¿Facturados ?                 ","Billed ?                      ","mv_ch7","N",01,00,01,"C","                                                            ","mv_par07       ","Sim            ","               ","Yes            ","                                                            ","               ","Não            ","               ","No             ","                                                            ","               ","Ambas          ","               ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Gráfico ?                     ","¿Grafico ?                    ","Chart ?                       ","MV_CH8","N",01,00,01,"C","                                                            ","mv_par08       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Não            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de prestadores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Prestadores.")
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
    AADD(aHelpPor,"Deseja que sejam apresentadas somente as")
    AADD(aHelpPor,"despesas já faturadas, as não faturadas")
    AADD(aHelpPor,"ou todas as despesas realizadas pelo")
    AADD(aHelpPor,"profissional no período?")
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

// Cria grupo de perguntas HSPRD6
cPerg 									:= PADR("HSPRD6", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿ De convenio ?               ","From health plan ?            ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o convênio ?              ","¿ A convenio / ?              ","To health plan ?              ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do recurso ?                  ","¿ De recurso ?                ","From resource ?               ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o recurso ?               ","¿ A recurso ?                 ","To resource ?                 ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GF0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data do recurso ?          ","¿ De fecha ?                  ","From resource date ?          ","MV_CH0","D",08,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data do recurso ?       ","¿A la fecha de recurso ?      ","To resource date ?            ","MV_CH0","D",08,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","'31/12/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do  motivo de glosa?          ","Do  Motivo de Glosa?          ","Do  Motivo de Glosa?          ","MV_CH0","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GDM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até motivo de glosa?          ","Ate Motivo de Glosa?          ","Ate Motivo de Glosa?          ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR08       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GDM001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Da justificativa de glosa?    ","Da Just. de Glosa?            ","Da Just. de Glosa?            ","MV_CH0","C",06,00,00,"G","                                                            ","MV_PAR09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GG9001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até a justificativa de glosa? ","Ate Just. de Glosa?           ","Ate Just. de Glosa?           ","MV_CH1","C",06,00,00,"G","                                                            ","MV_PAR10       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GG9001","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH1","C",06,00,00,"G","                                                            ","MV_PAR11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de recursos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Recursos de Glosa.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de recursos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Recursos de Glosa.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data do recurso inicial do")
    AADD(aHelpPor,"período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data do recurso final do")
    AADD(aHelpPor,"período a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de motivos de glosa a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivos de Glosa.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de motivos de glosa a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Motivos de Glosa.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de justificativas de glosa a ser")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Justificativa de Glosa.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de justificativas de glosa a ser ")
    AADD(aHelpPor,"considerado na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Justificativa de Glosa.")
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

// Cria grupo de perguntas HSPRD5
cPerg 									:= PADR("HSPRD5", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch1","D",08,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do convênio ?                 ","¿De Convenio ?                ","From Health Insurance ?       ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o convênio ?              ","¿A Convenio ?                 ","To Health Insurance ?         ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Gráfico ?                     ","¿Visualiza Grafico ?          ","View Chart ?                  ","mv_ch5","N",01,00,02,"C","                                                            ","mv_par05       ","Não            ","No             ","No             ","                                                            ","               ","Sim            ","Si             ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","¿ Impressora ?                ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Deseja visualizar o gráfico cartesiano")
    AADD(aHelpPor,"antes da apresentação das informações do")
    AADD(aHelpPor,"relatório ?")                                                     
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

// Cria grupo de perguntas HSPRD8
cPerg 									:= PADR("HSPRD8", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿Convenio ?                   ","Healthcare ?                  ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","¿De Fecha ?                   ","From Date ?                   ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do título ?                   ","¿DeTitulo ?                   ","From Bill ?                   ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o título ?                ","¿A Titulo ?                   ","To Bill ?                     ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o convênio a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")                                  
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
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

// Cria grupo de perguntas HSPRDA
cPerg 									:= PADR("HSPRDA", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿Convenio ?                   ","Healthcare ?                  ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Da data ?                     ","¿Da Fecha ?                   ","From Date ?                   ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'12/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Do título ?                   ","¿DeTitulo ?                   ","From Bill ?                   ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Até o título ?                ","¿A Titulo ?                   ","To Bill ?                     ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Informe o convênio a ser considerado")
    AADD(aHelpPor,"na geração do relatório.")                                  
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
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

// Cria grupo de perguntas HSPRDB
cPerg 									:= PADR("HSPRDB", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿De Convenio ?                ","From Healthcare ?             ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","003                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o convênio ?              ","¿A Convenio ?                 ","To Healthcare ?               ","mv_ch2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","003                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿De fecha ?                   ","From Date ?                   ","mv_ch3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A Fecha ?                    ","To Date ?                     ","mv_ch4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'16/05/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do título ?                   ","¿De Titulo ?                  ","From Bill ?                   ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o título ?                ","¿A Titulo ?                   ","To Bill ?                     ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênio.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data inicial do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data final do período a")
    AADD(aHelpPor,"ser considerado na geração do")
    AADD(aHelpPor,"relatório.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de títulos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Títulos.")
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

// Cria grupo de perguntas HSPR43
cPerg 									:= PADR("HSPR43", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convênio ?                 ","¿De Convenio ?                ","From Health Care ?            ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até o convênio ?              ","¿De Atencion[ ?               ","To Health Care ?              ","mv_ch2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do atendimento ?              ","¿De Atencion ?                ","From Service ?                ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o atendimento ?           ","¿A la Atencion ?              ","To Service ?                  ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data de atendimento ?      ","¿De fecha de Atencion ?       ","From Service Date ?           ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data de atendimento ?   ","¿A la fecha de Atencion ?     ","To Service Date ?             ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do prontuário ?               ","¿Del Paciente ?               ","From Patient ?                ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","009244                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Até o prontuário ?            ","¿Al Paciente ?                ","To Patient ?                  ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","009244                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de convênios a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Convênios.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de atendimentos a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos")
    AADD(aHelpPor,"Atendimentos.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data do atendimento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data do atendimento final")
    AADD(aHelpPor,"do período a ser considerado na geração")
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de prontuários a ser considerado na")  
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o código final do intervalo")           
    AADD(aHelpPor,"de prontuários a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Pacientes.")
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

// Cria grupo de perguntas HSPRAF
cPerg 									:= PADR("HSPRAF", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From branch ?                 ","MV_CH1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ",".RHFILDE. ","                                        "})
AADD(aRegs,{cPerg,"02","Atá a filial ?                ","¿Ate Filial ?                 ","To branch ?                   ","MV_CH2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ",".RHFILAT. ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿A Sucursal ?                 ","From date ?                   ","MV_CH3","D",10,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿A Fecha ?                    ","To date ?                     ","MV_CH4","D",10,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","'31/12/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do profissional ?             ","¿De Medico ?                  ","From doctor ?                 ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até o profissional ?          ","¿A Medico ?                   ","To doctor ?                   ","MV_CHB","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CHC","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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

// Cria grupo de perguntas HSPR75
cPerg 									:= PADR("HSPR75", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De sucursal ?                ","From Branch ?                 ","mv_ch1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A sucursal ?                 ","To Branch ?                   ","mv_ch2","C",02,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do setor ?                    ","¿De sector ?                  ","From sector ?                 ","MV_CH3","C",02,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até o setor ?                 ","¿A sector ?                   ","To sector ?                   ","MV_CH4","C",02,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da data de agendamento ?      ","¿Fecha Inicial de Marcac. ?   ","Initial marking date ?        ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Até a data de agendamento ?   ","¿Fecha final de marcac ?      ","Final marking date ?          ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","A partir da data de cadastro ?","¿A partir de Fcha digitacion ?","From typing date ?            ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","A partir do horário de cads. ?","¿A partir hora digitacion ?   ","From typing time ?            ","MV_CH8","C",05,00,00,"G","FS_VlHor(MV_PAR08)                                          ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99:99                                   "})
AADD(aRegs,{cPerg,"09","Do profissional ?             ","¿De Profesional ?             ","From professional ?           ","MV_CH9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Até o profissional ?          ","¿A Profesional ?              ","To professional ?             ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Da especialidade ?            ","¿De Especialidad ?            ","From specialty ?              ","MV_CHB","C",02,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Até a especialidade ?         ","¿A Especialidad ?             ","To specialty ?                ","MV_CHC","C",02,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","EM    ","N","   ","          ","                                        "})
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
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de setores a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Setores.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data de agendamento inicial")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data de agendamento final")
    AADD(aHelpPor,"do período a ser considerado na geração")                                                                             
    AADD(aHelpPor,"do relatório.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data de cadastro do agendamento")
    AADD(aHelpPor,"a partir da qual esta será considerada na")                                                                             
    AADD(aHelpPor,"geração do relatório.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o horário de cadastro do")
    AADD(aHelpPor,"agendamento a partir do qual este será")
    AADD(aHelpPor,"considerado na geração do relatório.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de profissionais a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")             
    AADD(aHelpPor,"Cadastro de Profissionais.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o código inicial do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o código final do intervalo")
    AADD(aHelpPor,"de especialidades a ser considerado na")
    AADD(aHelpPor,"geração do relatório.")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao")
    AADD(aHelpPor,"Cadastro de Especialidades.")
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

// Cria grupo de perguntas HSRA6A
cPerg 									:= PADR("HSRA6A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Da filial ?                   ","¿De Sucursal ?                ","From Branch ?                 ","MV_CH0","C",02,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Até a filial ?                ","¿A Sucursal ?                 ","To Branch ?                   ","MV_CH0","C",02,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","XM0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data ?                     ","¿Fecha Inicial de Digitacion ?","Initial Date of Typing ?      ","MV_CH0","D",08,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Até a data ?                  ","¿Fecha Final de Digitacion ?  ","Final Date of Typing ?        ","MV_CH0","D",08,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Ordenar por ?                 ","¿Orden ?                      ","Order ?                       ","MV_CH0","N",01,00,01,"C","                                                            ","MV_PAR05       ","Nome           ","Nome           ","Name           ","                                                            ","               ","Quantidade     ","Quantidade     ","Quantity       ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Gráfico ?                     ","¿A Sector ?                   ","Chart ?                       ","MV_CH0","N",01,00,02,"C","                                                            ","MV_PAR06       ","Não            ","               ","No             ","                                                            ","               ","Sim            ","               ","Yes            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH0","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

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
    AADD(aHelpPor,"Se por 'Nome do paciente' ou por")
    AADD(aHelpPor,"'Quantidade de agendamento'.")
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


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))