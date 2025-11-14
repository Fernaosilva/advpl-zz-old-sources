#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH121320  ³ Autor ³ MICROSIGA             ³ Data ³ 13/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH121320()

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

Processa({|| ProcATU()},"Processando [GH121320]","Aguarde , processando preparação dos arquivos")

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
			cTexto += GeraSX2()                
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de perguntas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Perguntas...")
			cTexto += GeraSX1()
			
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
					ConOut(__GetX31Trace())
					ConOut("Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen //.And. 1 == 2
			HS_GrvFil()
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH121320] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
AADD(aRegs,{"GHY","                                        ","GHY010  ","CAD. REGRA FILIAL FATURAMENTO ","                              ","                              ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})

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
AADD(aRegs,{"GHZ","                                        ","GHZ010  ","CTRL. REGRA FILIAL FATURAMENTO","                              ","                              ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})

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

// Cria grupo de perguntas HSP12A
cPerg 									:= PADR("HSP12A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Filial Fatur.?                ","                              ","                              ","mv_ch1","C",02,00,00,"G","HS_VldFilF()                                                ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HSP006","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Convenio ?                    ","¿Convenio ?                   ","Health care ?                 ","MV_CH2","C",03,00,00,"G","NaoVazio()                                                  ","mv_par02       ","               ","               ","               ","001                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do Plano ?                    ","¿De Plan ?                    ","From plan ?                   ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Ate o Plano ?                 ","¿A Plan ?                     ","To plan ?                     ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do  Numero da Guia ?          ","                              ","                              ","MV_CH5","C",20,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ate Numero da Guia ?          ","                              ","                              ","MV_CH6","C",20,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Da  Guia Sequencial ?         ","                              ","                              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Ate Guia Sequencial ?         ","                              ","                              ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","zzzzzz                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Setor ?                       ","¿Sector ?                     ","Sector ?                      ","MV_CH9","C",02,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","01                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Da data ?                     ","¿De Fecha ?                   ","From date ?                   ","MV_CHA","D",08,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","'01/01/01'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Ate a data ?                  ","¿A Fecha ?                    ","To date ?                     ","MV_CHB","D",08,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","'31/12/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Tp. Atendimento ?             ","¿Tp. Atencion ?               ","Service type ?                ","MV_CHC","N",01,00,03,"C","                                                            ","mv_par12       ","Hospitalar     ","Hospitalaria   ","Hospital       ","                                                            ","               ","Ambulatorio    ","Ambulatorio    ","Ambulatory     ","                                                            ","               ","Ambos          ","Ambos          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Tipo de Guia ?                ","¿Tipo de Formulario ?         ","Form type ?                   ","MV_CHD","C",06,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCU   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Situacao ?                    ","¿Estatus ?                    ","Status ?                      ","MV_CHE","N",01,00,03,"C","                                                            ","mv_par14       ","Sem Fatura     ","Sin Factura    ","No invoice     ","                                                            ","               ","Gerado Fatura  ","Generado Fact. ","Bill generated ","                                                            ","               ","Todos          ","               ","All            ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Marcar (n) Guias?             ","                              ","                              ","MV_CHF","N",03,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","  0                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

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
    AADD(aHelpPor,"Infome a Filial de Faturamento         ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta as  ")
    AADD(aHelpPor,"filiais autorizadas.                   ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o convênio a ser considerado   ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Convênio.                  ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o plano inicial a ser considera")
    AADD(aHelpPor,"do. Tecla <F3>disponível para consulta ")
    AADD(aHelpPor,"ao Cadastro de Planos.                 ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o plano final a ser considerado")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Planos.                    ")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o Nro Guia inicial a ser consi-")
    AADD(aHelpPor,"derado.                                ")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o Nro Guia final a ser conside-")
    AADD(aHelpPor,"rado.  	                               ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o codigo inicial da guia       ")
    AADD(aHelpPor,"sequencial a ser considerado.          ")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o codigo final da guia         ")
    AADD(aHelpPor,"sequencial a ser considerado.          ")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o codigo do setor a ser conside")
    AADD(aHelpPor,"rado.                                  ")
  ELSEIF i==10
    AADD(aHelpPor,"Informe a data inicial do período a ser")
    AADD(aHelpPor,"considerado.                           ")
  ELSEIF i==11
    AADD(aHelpPor,"Informe a data final do período a ser  ")
    AADD(aHelpPor,"considerado.                           ")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o tipo de atendimento a ser    ")
    AADD(aHelpPor,"considerado.                           ")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o tipo de guia a ser considera-")
    AADD(aHelpPor,"do.                                    ")
  ELSEIF i==14
    AADD(aHelpPor,"Informe a situação das guias a serem   ")
    AADD(aHelpPor,"consideradas.                          ")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o numero de guias que serão mar")
    AADD(aHelpPor,"cadas automaticamente no início da     ")
    AADD(aHelpPor,"rotina.                                ")
  ENDIF
  PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


// Cria grupo de perguntas HSM50A
cPerg 									:= PADR("HSM50A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Filial ?                      ","                              ","                              ","MV_CH1","C",02,00,00,"G","HS_VldFilF()                                                ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HSP006","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Convênio ?                    ","¿Convenio ?                   ","Health Care ?                 ","MV_CH2","C",03,00,00,"G","HS_FilM50()                                                 ","mv_par02       ","               ","               ","               ","003                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Plano ?                       ","¿Plan ?                       ","Plan ?                        ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","000035                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Guia Inicial ?                ","¿Guia Inicial ?               ","Initial Form ?                ","MV_CH4","C",20,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Guia Final ?                  ","¿Guia Final ?                 ","Final Form ?                  ","MV_CH5","C",20,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","zzzzzzzzzzzzzzzzzzzz                                        ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Setor ?                       ","¿Sector ?                     ","Sector ?                      ","MV_CH6","C",02,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","71                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Data Inicial ?                ","¿Fecha Inicial ?              ","Initial Date ?                ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","'22/05/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Data Final ?                  ","¿Fecha Final ?                ","Final Date ?                  ","MV_CH8","D",08,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","'22/05/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Tipo ?                        ","¿Tipo ?                       ","Type ?                        ","MV_CH9","N",01,00,03,"C","                                                            ","mv_par09       ","Internação     ","Internação     ","Confinement    ","                                                            ","               ","Ambulatório    ","Ambulatório    ","Policlinic     ","                                                            ","Ambos          ","Ambos          ","Ambos          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Tipo de Guia ?                ","¿Tipo de Guia ?               ","Type of Form ?                ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","000014                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCU   ","S","   ","          ","                                        "})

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
    AADD(aHelpPor,"Infome a Filial de Faturamento         ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta as  ")
    AADD(aHelpPor,"filiais autorizadas.                   ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o convênio a ser considerado   ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Convênio.                  ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o plano inicial a ser considera")
    AADD(aHelpPor,"do. Tecla <F3>disponível para consulta ")
    AADD(aHelpPor,"ao Cadastro de Planos.                 ")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a guia inicial a ser considera")
    AADD(aHelpPor,"da.")    
  ELSEIF i==5
    AADD(aHelpPor,"Informe a guia final a ser considerada")
  ELSEIF i==6
    AADD(aHelpPor,"Infome o setor a ser considerado.      ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta aos ")
    AADD(aHelpPor,"setores.                               ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data inicial a ser considera ")
    AADD(aHelpPor,"da.                                    ")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data final a ser considerada ")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o tipo de atendimento a ser con")
    AADD(aHelpPor,"siderado.")    
  ELSEIF i==10
    AADD(aHelpPor,"Informe o tipo de guia a ser considerad")
    AADD(aHelpPor,"o. Tecla <F3>disponível para consulta  ")
    AADD(aHelpPor,"ao Cadastro de Tipo de Guias.          ")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))
RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))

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
Local aRegs  		:= {}
Local cTexto 		:= ''
Local aCReord  := {}


aRegs := {}
AADD(aRegs, {"GAT","02","GAT_NUMLOT","C",06,00,"Numero Lote ","Numero Lote ","Lot No.     ","Numero do Lote           ","Numero del Lote          ","Lot Number               ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","GetSxeNum('GAT', 'GAT_NUMLOT',, 1)                                                                                              ","      ",01,"ƒ€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_RELACAO"})

aRegs  := {}
AADD(aRegs,{"GHY","01","GHY_FILIAL","C",02,00,"Filial      ","            ","            ","Filial do sistema        ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","02","GHY_CODSEQ","C",06,00,"Codigo      ","            ","            ","Codigo Sequencial        ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","GetSxENum('GHY', 'GHY_CODSEQ',,1)                                                                                               ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","03","GHY_CODCON","C",03,00,"Cd. Convenio","            ","            ","Codigo do convenio       ","                         ","                         ","@!                                           ","HS_VldABX()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GA9   ",01,"ÿÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","04","GHY_NOMCON","C",40,00,"Descricao   ","            ","            ","Descricao do convenio    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GA9', 1, GHY->GHY_CODCON, 'GA9_NOME')                                                                               ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GA9', 1, GHY->GHY_CODCON, 'GA9_NOME')                               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","05","GHY_CODPLA","C",06,00,"Cd. Plano   ","            ","            ","Codigo do plano          ","                         ","                         ","@!                                           ","HS_VldABX()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCM   ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","06","GHY_DESPLA","C",30,00,"Descricao   ","            ","            ","Descricao do Plano       ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCM', 2, GHY->GHY_CODPLA, 'GCM_DESPLA')                                                                             ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GCM', 2, GHY->GHY_CODPLA, 'GCM_DESPLA')                             ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","07","GHY_CODLOC","C",02,00,"Cd. Setor   ","            ","            ","Codigo do Setor          ","                         ","                         ","@!                                           ","HS_VldABX()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCS   ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","08","GHY_NOMLOC","C",40,00,"Descricao   ","            ","            ","Descricao do setor       ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCS', 1, GHY->GHY_CODLOC, 'GCS_NOMLOC')                                                                             ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GCS', 1, GHY->GHY_CODLOC, 'GCS_NOMLOC')                             ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","09","GHY_CODTPG","C",06,00,"Tp. Guia    ","            ","            ","Tipo de Guia             ","                         ","                         ","@!                                           ","HS_VldABX()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCU   ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","10","GHY_DESTPG","C",40,00,"Descricao   ","            ","            ","Descricao do tipo de guia","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCU', 1, GHY->GHY_CODTPG, 'GCU_DESTPG')                                                                             ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GCU', 1, GHY->GHY_CODTPG, 'GCU_DESTPG')                             ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","11","GHY_VIGENC","D",08,00,"Vigencia    ","            ","            ","Data da vigencia         ","                         ","                         ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","dDataBase                                                                                                                       ","      ",01,"ÿÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","12","GHY_FILFAT","C",02,00,"Fil. Faturam","            ","            ","Filial de Faturamento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","HSP005",01,"ÿÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","13","GHY_NFIFAT","C",40,00,"Descricao   ","            ","            ","Descricao da filial fatur","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_DescFil('GHY->GHY_FILFAT', 'M0_NOME', .T.)                                                                                   ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","14","GHY_USUINC","C",15,00,"Usu. Cadastr","            ","            ","Usuario Cadastro         ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","15","GHY_DATINC","D",08,00,"Dat. Cadastr","            ","            ","Data Cadastro            ","                         ","                         ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","dDataBase                                                                                                                       ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","16","GHY_HORINC","C",05,00,"Hor. Cadastr","            ","            ","Hora de Cadastro         ","                         ","                         ","99:99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€€","Time()                                                                                                                          ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","17","GHY_USUALT","C",15,00,"Usu. Alterac","            ","            ","Usuario Alteracao        ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","18","GHY_DATALT","D",08,00,"Dat. Alterac","            ","            ","Data de Alteracao        ","                         ","                         ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","dDataBase                                                                                                                       ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHY","19","GHY_HORALT","C",05,00,"Hor. Alterac","            ","            ","Hora Alteracao           ","                         ","                         ","99:99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€€","Time()                                                                                                                          ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

aRegs  := {}
AADD(aRegs,{"GHZ","01","GHZ_FILIAL","C",02,00,"Filial      ","            ","            ","Filial do Sistema        ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","02","GHZ_CODCON","C",03,00,"Cd. Convenio","            ","            ","Codigo Convenio          ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"ÿÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","03","GHZ_NOMCON","C",40,00,"Descricao   ","            ","            ","Descricao do convenio    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GA9', 1, GHZ->GHZ_CODCON, 'GA9_NOME')                                                                               ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GA9', 1, GHZ->GHZ_CODCON, 'GA9_NOME')                               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","04","GHZ_CODPLA","C",01,00,"Cd. Plano   ","            ","            ","Codigo do Plano          ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","0=Preenchido;1=Vazio                                                                                                            ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","05","GHZ_CODLOC","C",01,00,"Cd. Setor   ","            ","            ","Codigo do Setor          ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","0=Preenchido;1=Vazio                                                                                                            ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","06","GHZ_CODTPG","C",01,00,"Cd. Tp. Guia","            ","            ","Codigo tipo de guia      ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","0=Preenchido;1=Vazio                                                                                                            ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","07","GHZ_PRIORI","C",04,00,"Prioridade  ","            ","            ","Prioridade               ","                         ","                         ","9999                                         ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHZ","08","GHZ_QTDREG","N",05,00,"Qtd. Regra  ","            ","            ","Quantidade de Regras     ","                         ","                         ","99999                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

/****************************************************************************/
aCReord  := {{"GCZ_FILFAT", "GCZ_NRLOTE"},;
													{"GCZ_NMFFAT", "GCZ_FILFAT"}}

aRegs  := {}
AADD(aRegs,{"GCZ","9L","GCZ_FILFAT","C",02,00,"Fil. Faturam","            ","            ","Filial de Faturamento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCZ","9M","GCZ_NMFFAT","C",40,00,"Desc. Filial","            ","            ","Descricao da filial fatur","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ",'HS_DescFil("GCZ->GCZ_FILFAT", "M0_NOME")                                                                                        ',"      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCZ","9N","GCZ_FILATE","C",02,00,"Fil. Atendim","            ","            ","Filial de Atendimento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GCZ_FILFAT")
 HS_Reorden("GCZ", aCReord,, @aRegs)
EndIf 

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
AADD(aRegs,{"GHY","1","GHY_FILIAL+GHY_CODSEQ                                                                                                                                           ","Sequencial                                                            ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GHY","2","GHY_FILIAL+GHY_CODCON+GHY_CODPLA+GHY_CODLOC+GHY_CODTPG+DTOS(GHY_VIGENC)                                                                                     ","Convenio+Plano+Setor+Tp. Guia+Vigencia                                ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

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

aRegs  := {}
AADD(aRegs,{"GHZ","1","GHZ_FILIAL+GHZ_CODCON+GHZ_PRIORI+GHZ_CODPLA+GHZ_CODLOC+GHZ_CODTPG                                                                                               ","Convenio+Prioridade+Plano+Setor+Tipo de Guia                          ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GHZ","2","GHZ_FILIAL+GHZ_CODCON+GHZ_CODPLA+GHZ_CODLOC+GHZ_CODTPG                                                                                                          ","Convenio+Plano+Setor+Tipo de Guia                                     ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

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

aRegs  := {}
AADD(aRegs,{"GCZ","L","GCZ_FILFAT+GCZ_NRLOTE+GCZ_NRGUIA                                                                                                                                ","Fil. Faturam+Numero Lote + Nro. Guia                                  ","Nro.Sec.Form                                                          ","Form.Seq.No.                                                          ","S","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GCZ","M","GCZ_FILFAT+GCZ_NRNOTA+GCZ_SERIE                                                                                                                                 ","Fil. Faturam+Nota Fiscal + Serie                                      ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GCZ","N","GCZ_FILFAT+GCZ_STATUS+GCZ_NRLOTE                                                                                                                                ","Fil. Faturam+Status + Numero Lote                                     ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          "," "})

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

aRegs  := {}
AADD(aRegs,{"HSP005","1","01","DB","Filiais             ","                    ","                    ","SM0                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","2","01","01","Codigo              ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","4","01","01","Codigo              ","                    ","                    ","M0_CODFIL                                                                                                                                                                                                                                                 ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","4","01","02","Filial              ","                    ","                    ","M0_FILIAL                                                                                                                                                                                                                                                 ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","4","01","03","Municipio           ","                    ","                    ","M0_CIDENT                                                                                                                                                                                                                                                 ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","5","01","  ","                    ","                    ","                    ","SM0->M0_CODFIL                                                                                                                                                                                                                                            ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP005","5","02","  ","                    ","                    ","                    ","SM0->M0_NOME                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","1","01","DB","Filiais             ","                    ","                    ","SM0                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","2","01","01","Codigo              ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","4","01","01","Codigo              ","                    ","                    ","M0_CODFIL                                                                                                                                                                                                                                                 ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","4","01","02","Filial              ","                    ","                    ","M0_NOME                                                                                                                                                                                                                                                   ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","4","01","03","Municipio           ","                    ","                    ","M0_CIDENT                                                                                                                                                                                                                                                 ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","5","01","  ","                    ","                    ","                    ","SM0->M0_CODFIL                                                                                                                                                                                                                                            ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSP006","6","01","  ","                    ","                    ","                    ","HS_FilAces()                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","1","01","DB","Lotes Faturamento   ","                    ","                    ","GAT                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","2","01","01","Numero Lote         ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","2","02","02","Cod. Convenio+Lote  ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","2","03","03","Nome Convenio+Lote  ","                    ","                    ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","01","01","Numero Lote         ","                    ","                    ","GAT_NUMLOT                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","01","02","Cod. Convenio       ","                    ","                    ","GAT_CODCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","01","03","Nome Convenio       ","                    ","                    ","GAT_NOMCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","02","04","Cod. Convenio       ","                    ","                    ","GAT_CODCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","02","05","Nome Convenio       ","                    ","                    ","GAT_NOMCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","02","06","Numero Lote         ","                    ","                    ","GAT_NUMLOT                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","03","07","Nome Convenio       ","                    ","                    ","GAT_NOMCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","03","08","Cod. Convenio       ","                    ","                    ","GAT_CODCON                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","4","03","09","Numero Lote         ","                    ","                    ","GAT_NUMLOT                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","5","01","  ","                    ","                    ","                    ","GAT->GAT_NUMLOT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT   ","6","01","  ","                    ","                    ","                    ","#HS_FilLote(FunName())                                                                                                                                                                                                                                    ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT001","1","01","RE","Filial Lote Faturam.","Filial Lote Faturam.","Filial Lote Faturam.","SX5                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT001","2","01","01","                    ","                    ","                    ","HS_ConLote()                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT001","5","01","  ","                    ","                    ","                    ","GAT->GAT_FILIAL                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT001","5","02","  ","                    ","                    ","                    ","GAT->GAT_NUMLOT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT002","1","01","RE","Lote Filial Faturam.","Lote Filial Faturam.","Lote Filial Faturam.","SX5                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT002","2","01","01","                    ","                    ","                    ","HS_ConLote()                                                                                                                                                                                                                                              ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GAT002","5","01","  ","                    ","                    ","                    ","GAT->GAT_NUMLOT                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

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


Function HS_GrvFil()
                
 Processa({|| FS_GrvFil()})          
 RpcClearEnv()
 
Return(Nil)                 

Static Function FS_GrvFil()
 Local nRecnoIni := -1024, nRecnoFim := 1024, nRecNoTot := 0
 Local cSql := ""

 RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	nModulo := 51 // modulo SIGAHSP
	lMsFinalAuto := .F.
	__cInterNet 	:= ""
	
 //Grava valor default da filial
 DBSelectArea("GCZ")
 DbGoTop()
 
 nRecNoTot := RecCount()
 
 ProcRegua(GCZ->(RecCount()))

 While nRecNoIni <= nRecNoTot
 
  /*
  If Empty(GCZ->GCZ_FILFAT) .Or. Empty(GCZ->GCZ_FILATE)
   RecLock("GCZ", .F.)
    GCZ->GCZ_FILFAT := GCZ->GCZ_FILIAL
    GCZ->GCZ_FILATE := GCZ->GCZ_FILIAL
   MsUnLock()
  EndIf 
                                                     
  DBSkip()
  */
  
  nRecNoIni += 1024
  nRecNoFim += 1024
  
  IncProc("Grv. Filial Fat/Ate RecNo [" + AllTrim(Str(nRecNoIni)) + "/" + AllTrim(Str(nRecNoFim)) + "]") 
  
  cSql := " UPDATE " + RetSqlName("GCZ")
  cSql += "    SET GCZ_FILFAT = GCZ_FILIAL"
  cSql += "  WHERE GCZ_FILIAL <> '  ' AND GCZ_FILFAT = '  ' AND D_E_L_E_T_ <> '*' "
  cSql += "    AND R_E_C_N_O_ BETWEEN " + AllTrim(Str(nRecNoIni)) + " AND " + AllTrim(Str(nRecNoFim))
                   
  TCSqlExec(cSql)
  
  cSql := " UPDATE " + RetSqlName("GCZ")
  cSql += "    SET GCZ_FILATE = GCZ_FILIAL"
  cSql += "  WHERE GCZ_FILIAL <> '  ' AND GCZ_FILATE = '  ' AND D_E_L_E_T_ <> '*' "
  cSql += "    AND R_E_C_N_O_ BETWEEN " + AllTrim(Str(nRecNoIni)) + " AND " + AllTrim(Str(nRecNoFim))
                   
  TCSqlExec(cSql)
 EndDo

 RpcClearEnv()
Return(Nil)
