#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH144609  ³ Autor ³ MICROSIGA             ³ Data ³ 13/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH144609()

cArqEmp 		:= "SigaMat.Emp"
__cInterNet	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	:= {}
PRIVATE aREOPEN	:= {}
PRIVATE oMainWnd
Private nModulo	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho	:= .F.
lAtuMnu	:= .F.

Processa({|| ProcATU()},"Processando [GH144609]","Aguarde , processando preparação dos arquivos")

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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()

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
			
			cTexto		:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog	:= MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH144609] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local aArea		:= GetArea()
Local i			:= 0
Local j      	:= 0
Local aRegs		:= {}
Local cTexto 	:= ''
Local lInclui	:= .F.

aRegs  := {}

AADD(aRegs,{"GA1","11","GA1_LOGARQ","C",50,00,"Log de Arq  ","Log de Arch.","File Log    ","Log de Arquivo           ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(2)
 lInclui := !DbSeek(aRegs[i, 3])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX3", lInclui)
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

AADD(aRegs,{"GAC","11","GAC_LOGARQ","C",50,00,"Log do Arq  ","Log de Arch.","File Log    ","Log do Arq               ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","CUSERNAME+' - '+STRZERO(DAY(DDATABASE),2)+'/'+STRZERO(MONTH(DDATABASE),2)+'/'+STR(YEAR(DDATABASE),4)+' - '+TIME()+'H'           ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
 	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GAQ","07","GAQ_LOGARQ","C",50,00,"Log. Usuario","Log. Usuario","Log. User   ","Log. Usuario             ","Log. Usuario             ","Log. User                ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"„€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GB3","04","GB3_USEREN","C",25,00,"User. Env.  ","Usr. Env.   ","Send User   ","Usuario de envio         ","Usuario de envio         ","Send User                ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"€€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GB3","05","GB3_USERRE","C",25,00,"User. Rec.  ","Usr. cobro  ","Rec.User    ","Usuario de recebimento   ","Usuario de cobro         ","Receiving User           ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"€€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GB3","07","GB3_LOGARQ","C",50,00,"Log         ","Log         ","Log         ","Log do arquivo           ","Log del archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GBX","06","GBX_USUGER","C",25,00,"Usuario Gera","Usuario Gene","User gener. ","Usuario da Geracao       ","Usuario de Generacion    ","Generation user          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CUSERNAME                                                                                                                       ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GBX","09","GBX_USUENT","C",25,00,"Usuario Entr","Usuario Entr","Deliv. User ","Usuario da Entrega       ","Usuario de Entrega       ","Delivery User            ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CUSERNAME                                                                                                                       ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GBX","11","GBX_LOGARQ","C",50,00,"Log do Arq  ","Log del Arch","File Log    ","Log do Arquivo           ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GBH","49","GBH_USRCAD","C",25,00,"Usuar.Cad   ","Usuar.Reg.  ","File User   ","Usuario do Cadastro      ","Usuario del Registro     ","File User                ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CUSERNAME                                                                                                                       ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GBH","54","GBH_LOGARQ","C",50,00,"LOG         ","LOG         ","LOG         ","Log do Arquivo           ","Log de Archivo           ","File log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})


dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GBY","16","GBY_USUSOL","C",25,00,"Usuario Soli","Usuario Soli","Request user","Usuario da Solicitacao   ","Usuario de Solicitud     ","Request user             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","CUSERNAME                                                                                                                       ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GBY","28","GBY_LGCANC","C",50,00,"Log Cancel. ","Log Anul.   ","Canc. log   ","Log de Cancelamento      ","Log de Anulacion         ","Cancellation log         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GBY","32","GBY_LOGCAN","C",50,00,"Log Cancel. ","Log Cancel. ","Log Cancel. ","Log Cancelado            ","Log Cancelado            ","Log Cancelado            ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCA","18","GCA_LOGARQ","C",50,00,"Log Arquivo ","Log Archivo ","File Log    ","Log de Atualizacäo do Arq","Log Actualizacion Archivo","File Log Update          ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCB","13","GCB_LOGARQ","C",50,00,"Log Arquivo ","Log Archivo ","File Log    ","Log do Arquivo           ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCK","07","GCK_LOGARQ","C",50,00,"Log do Arq  ","Log de Arch ","File Log    ","Log do Arquivo           ","Log del Archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","CUSERNAME + ' - ' + STRZERO(DAY(DDATABASE),2) + '/' + STRZERO(MONTH(DDATABASE),2) + '/' + STR(YEAR(DDATABASE),4)                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCQ","07","GCQ_LOGARQ","C",50,00,"Log Arquivo ","Log Archivo ","File Log    ","Log do Arquivo           ","Log del archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","CUSERNAME+' - '+STRZERO(DAY(DDATABASE),2)+'/'+STRZERO(MONTH(DDATABASE),2)+'/'+STR(YEAR(DDATABASE),4)+' - '+TIME()               ","      ",01,"„€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCY","49","GCY_ATENDE","C",25,00,"Atendente   ","Operador    ","Attendant   ","Usuario Atendente        ","Usuario Operador         ","Attendant User           ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","CUSERNAME                                                                                                                       ","      ",01,"€€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCY","53","GCY_LOGALT","C",50,00,"Log Alta    ","Log Alta    ","Disch. Log  ","Log da alta do atendimen.","Log del alta de atencion ","Service Dischard Log     ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCY","54","GCY_LOGCAN","C",50,00,"Log Canc.Ate","Log anul.Atc","Serv.Can. Lo","Log Cancelamento Atendim.","Log anulacion atencion   ","Service Cancellation Log ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCY","85","GCY_LOGARQ","C",50,00,"Log do Arq  ","Log del Arch","File Log    ","Log do Arq               ","Log del Archivo          ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LogArq()                                                                                                                     ","      ",01,"€€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCY","89","GCY_CODUSU","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario Sistema          ","Usuario Sistema          ","System user              ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GCZ","65","GCZ_LOGARQ","C",50,00,"Log         ","Log         ","Log         ","Log                      ","Log                      ","Log                      ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCZ","68","GCZ_USGERA","C",25,00,"Usuario Gera","Usuario Gen.","Generat.User","Usuario da Geracao       ","usuario de generacion    ","User of generation       ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
	aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GDX","16","GDX_USUALT","C",25,00,"Usu Alter.  ","Usr modif.  ","Usr Alter.  ","Usuario da Alteracao     ","Usuario de modificacion  ","User of Alteration       ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GDX","21","GDX_LOGARQ","C",50,00,"Log do Arq  ","Log del Arch","File Log    ","Log do arquivo           ","Log del archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LogArq()                                                                                                                     ","      ",01,"€€"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GEX","07","GEX_USUFEC","C",25,00,"Usu.Fecham. ","Usr. Cierre ","User Clos.  ","Usuario do Fechamento    ","Usuario del cierre       ","User of Closure          ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GEG","07","GEG_USUFEC","C",25,00,"Usu. fecham.","Usr. Cierre ","User Clos.  ","Usuario do Fechamento    ","Usuario del cierre       ","User of Closure          ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GFG","15","GFG_USULOG","C",25,00,"Usuario Log ","Usuario Log ","Log user    ","Usuario do log           ","Usuario de log           ","Log user                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GFG","16","GFG_LOGARQ","C",50,00,"Log Arquivo ","Log Archivo ","File log    ","Log do arquivo           ","Log del archivo          ","File log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GGO","26","GGO_USUSOL","C",25,00,"Usr. Solic. ","Usr. Solic. ","Usr. Solic. ","Usuario Solicitou Coleta ","Usuario Solicitou Coleta ","Usuario Solicitou Coleta ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","US3   ",01,"þÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GGP","14","GGP_USUEMI","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario do Sistema       ","Usuario del Sistema      ","System user              ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GGQ","09","GGQ_RESREC","C",25,00,"Res. Recebim","Res. Recep. ","Collect. rsp","Respomsavel Recebimento  ","Responsable Recepcion    ","Collection responsible   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GGZ","07","GGZ_CODUSU","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario responsavel reimp","Usuario responsable reimp","Reprint resp. user       ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GHI","10","GHI_USUCAD","C",25,00,"Usuario Cad ","Usuario Arch","File user   ","Usuario Efet. Cadastro   ","Usuario Efect Archivo    ","User modifying file      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"€€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GHV","04","GHV_CODUSU","C",25,00,"Usuario     ","Usuario     ","Usuario     ","Usuario                  ","Usuario                  ","Usuario                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GHV","12","GHV_USUSUS","C",25,00,"Usuario Susp","            ","            ","Usuario da Suspensao     ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"„€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GHW","04","GHW_CODUSU","C",25,00,"Usuario     ","Cod.Usuario ","User        ","Usuario                  ","Usuario                  ","User                     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","US3   ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GHX","32","GHX_USUSUS","C",25,00,"Usuario Susp","Usuario Susp","Usuario Susp","Usuario da Suspensao     ","Usuario da Suspensao     ","Usuario da Suspensao     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"„€"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GM1","03","GM1_CODUSU","C",25,00,"Usuario     ","Cod.Usuario ","User        ","Usuario                  ","Usuario                  ","User                     ","@!                                           ","HS_VldA12('GM1')                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","US3   ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","Empty(M->GM1_CODUSU) .Or. oGM1:nAt > nLGM1                  ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM1","05","GM1_LOGARQ","C",50,00,"Log do Arq  ","Log do Arq  ","File Log    ","Log do Arq               ","Log del Arch             ","File Log                 ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GM8","29","GM8_CODUSU","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario                  ","Usuario                  ","User                     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM8","42","GM8_USUCFM","C",25,00,"Usuario Conf","Usuario Conf","Conf. User  ","Usuario da Confirmacao   ","Usuario de la Confirm.   ","Confirmation user        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM8","46","GM8_LOGARQ","C",50,00,"Log. Atualiz","Log. Arch.  ","File Log    ","Log. Arq.                ","Log. Archivo             ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GM9","13","GM9_USUCAD","C",25,00,"Usuario Cad.","Usuario Reg.","Usuario Cad.","Usuario que Cadastrou    ","Usuario que Registro     ","Usuario que Cadastrou    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM9","18","GM9_USUCAN","C",25,00,"Usuario Can.","Usuario anul","User Can.   ","Usuario Cancelamento     ","Usuario anulacion        ","Cancellation user        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM9","30","GM9_USUCFM","C",25,00,"Usuario Conf","Usuario Conf","Conf. User  ","Usuario da Confirmacao   ","Usuario de Confirmacion  ","Confirmation user        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GM9","32","GM9_LOGARQ","C",50,00,"Log. Arq.   ","Log. Arch.  ","File Log    ","Log. Arq.                ","Log. Archivo             ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GMA","13","GMA_USUCAD","C",25,00,"Usuario Cad.","Usuario Reg.","Usuario Cad.","Usuario que Cadastrou    ","Usuario que registro     ","Usuario que Cadastrou    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMA","18","GMA_USUCAN","C",25,00,"Usuario Can.","Usuario Anul","Can.User    ","Usuario Cancelamento     ","Usuario Anulacion        ","Cancellation user        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMA","31","GMA_USUCFM","C",25,00,"Usuario Conf","Usuario Conf","Conf. Users ","Usuario da Confirmacao   ","Usuario de Confirmacion  ","Confirmation hour        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMA","33","GMA_LOGARQ","C",50,00,"Log. Arq.   ","Log. Arch.  ","File Log    ","Log. Arq.                ","Log. Archivo             ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GMJ","26","GMJ_CODUSU","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario                  ","Usuario                  ","User                     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMJ","58","GMJ_LOGARQ","C",50,00,"Log. Atualiz","Log. Arch.  ","File log    ","Log. Arq.                ","Log. Arch.               ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GML","13","GML_USUCAD","C",25,00,"Usuario Cad.","Usuario Reg.","User Reg.   ","Usuario que Cadastrou    ","Usuario que registro     ","User who registered      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GML","18","GML_USUCAN","C",25,00,"Usuario Can.","Usuario anul","User can.   ","Usuario Cancelamento     ","Usuario anulacion        ","User cancellation        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GML","29","GML_LOGARQ","C",50,00,"Log. Arq.   ","Log. Arch.  ","File log    ","Log. Arq.                ","Log. Arch.               ","File log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GMM","13","GMM_USUCAD","C",25,00,"Usuario Cad.","Usuario Cad.","User Reg.   ","Usuario que Cadastrou    ","Usuario que Cadastrou    ","User who registered      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMM","18","GMM_USUCAN","C",25,00,"Usuario Can.","Usuario Can.","User cenc.  ","Usuario Cancelamento     ","Usuario Cancelamiento    ","User cancellation        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GMM","29","GMM_LOGARQ","C",50,00,"Log. Arq.   ","Log. Arch.  ","File log    ","Log. Arq.                ","Log. Arch.               ","File log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GNJ","08","GNJ_LOGINC","C",25,00,"Log Inclusao","Log Inclusao","Log Inclusao","Log Inclusao             ","Log Inclusao             ","Log Inclusao             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","CUSERNAME                                                                                                                       ","      ",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GNJ","09","GNJ_LOGCAN","C",50,00,"Log Cancel. ","Log Cancel. ","Log Cancel. ","Log Cancelamento         ","Log Cancelamento         ","Log Cancelamento         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GNP","08","GNP_USUARI","C",25,00,"Usuario     ","Usuario     ","Usuario     ","Usuario logado           ","Usuario logado           ","Usuario logado           ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"„€"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GSA","38","GSA_LOGARQ","C",50,00,"LOG         ","LOG         ","LOG         ","Log do arquivo           ","Log del archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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

AADD(aRegs,{"GSE","18","GSE_USUARI","C",25,00,"Usuario     ","Usuario     ","User        ","Usuario do Cad.NC        ","Usuario del Reg.NC       ","NC file user             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GSE","21","GSE_LOG   ","C",50,00,"Log arquivo ","Log Archivo ","File Log    ","Log do arquivo           ","Log del archivo          ","File Log                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_LOGARQ()                                                                                                                     ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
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
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))