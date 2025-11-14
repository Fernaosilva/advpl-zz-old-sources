#INCLUDE "protheus.ch"
#INCLUDE "TopConn.ch

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH135460  ³ Autor ³ MICROSIGA             ³ Data ³ 23/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH135460()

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

Processa({|| ProcATU()},"Processando [GH135460]","Aguarde , processando preparação dos arquivos")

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
Local lOpen     	:= .F.
Local lExist     := .F.
                     
Private aRecnoSM0 	:= {}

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
   lExist     := HS_ExisDic({{"T", "GND"}, {"T", "GNE"} },.F.)
			ProcRegua(8)

			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de arquivos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Arquivos...")
				cTexto += IIF(!lExist, GeraSX2(), "Dicionario de Arquivos já atualizado"+chr(10)+chr(13))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Dados...")
				cTexto += IIF(!lExist, GeraSX3(), "Dicionario de Dados já atualizado"+chr(10)+chr(13))
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os indices.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				cTexto += IIF(!lExist, GeraSIX(), "Arquivo de Indices já atualizado"+chr(10)+chr(13))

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
			
 			HS_AtuMac()
				
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH135460] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
AADD(aRegs,{"GND","                                        ","GND090  ","CABECALHO MACROS LAUDO        ","CABECALHO MACROS LAUDO        ","CABECALHO MACROS LAUDO        ","                                        ","C",00," ","GND_FILIAL+GND_CODSEQ                                                                                                                                                                                                                                     ","N"})
AADD(aRegs,{"GNE","                                        ","GNE090  ","ITENS MACRO LAUDO             ","ITENS MACRO LAUDO             ","ITENS MACRO LAUDO             ","                                        ","C",00," ","GNE_FILIAL+GNE_NOMMAC                                                                                                                                                                                                                                     ","N"})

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
Local aRegs  		:= {}
Local cTexto 		:= ''

aRegs  := {}
AADD(aRegs,{"GND","01","GND_FILIAL","C",02 ,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," ","S","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GND","02","GND_CODSEQ","C",03 ,00,"Cod. Seq.   ","Cod. Seq.   ","Cod. Seq.   ","Codigo Sequencia         ","Codigo Sequencia         ","Codigo Sequencia         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","IIF(INCLUI,GetSX8Num('GND','GND_CODSEQ',,1),GND_CODSEQ)                                                                         ","      ",01,"þÀ"," "," ","S","S","V","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GND","03","GND_ALIASM","C",03 ,00,"Alias       ","Alias       ","Alias       ","Alias                    ","Alias                    ","Alias                    ","@!                                           ","HS_VldAC8()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","HSPSX2",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","Inclui                                                      ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GND","04","GND_INDICE","C",01 ,00,"Indice      ","Indice      ","Indice      ","Indice                   ","Indice                   ","Indice                   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","Inclui                                                      ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GND","05","GND_CHAVE ","C",150,00,"Chave       ","Chave       ","Chave       ","Chave Pesquisa           ","Chave Pesquisa           ","Chave Pesquisa           ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","HSPSX3",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","Inclui                                                      ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

AADD(aRegs,{"GNE","01","GNE_FILIAL","C",02,00,"Filial      ","Sucursal    ","Branch      ","Filial do Sistema        ","Sucursal                 ","Branch of the System     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"þÀ"," "," ","S","N"," "," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNE","02","GNE_CODITE","C",03,00,"Cod Item    ","Cod Item    ","Cod Item    ","Codigo Item              ","Codigo Item              ","Codigo Item              ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNE","03","GNE_SEQGND","C",03,00,"Seq. Cabec. ","Seq. Cabec. ","Seq. Cabec. ","Sequencial Cabecalho     ","Sequencial Cabecalho     ","Sequencial Cabecalho     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNE","04","GNE_TIPMAC","C",01,00,"Tipo Macro  ","Tipo Macro  ","Tipo Macro  ","Tipo Macro               ","Tipo Macro               ","Tipo Macro               ","@!                                           ","HS_VldAC8()                                                                                                                     ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","0=Campo;1=Expressao                                                                                                             ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNE","05","GNE_NOMMAC","C",20,00,"Nome Macro  ","Nome Macro  ","Nome Macro  ","Nome Macro               ","Nome Macro               ","Nome Macro               ","                                             ","HS_VldAC8()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GNE","06","GNE_CPOMAC","C",150,00,"Campos Macro","Campos Macro","Campos Macro","Campos Macro             ","Campos Macro             ","Campos Macro             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","HSPSX3",01,"þÀ"," "," ","S","S","A","R","€","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","!lRdOnlyGNE                                                 ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto)


RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

Function HS_AtuMac()
 Local nI := 0
 
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI,1]))
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 	nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.

  If Hs_CountTb("GND") == 0
  Begin Transaction 
   
   Processa({|| FS_AtuMac()}) 
 
   Processa({|| FS_AtuExpr()}) 
    
    Processa({|| FS_DelSX6()})
   
  End Transaction 
  EndIf
 
  RpcClearEnv()
  
 Next nI 
return(nil)  

Static Function  FS_AtuMac()
 Local nForArq := 0
 Local cLstArqP := GetMV("MV_LSTARQP",,"")
 Local aVetTab  := { {"GBY", "1", 'xFilial("GBY") + GBY->GBY_SOLICI'}, {"GCY", "1", 'xFilial("GCY") + GBY->GBY_REGATE'},;
                      {"SA1", "1", 'xFilial("SA1") + GCY->GCY_REGGER'} , {"GBH", "1", 'xFilial("GBH") + GCY->GCY_REGGER'},;
                      {"GD4", "2", 'xFilial("GD4") + GCY->GCY_REGGER'} , {"GCM", "2", 'xFilial("GCM") + GD4->GD4_CODPLA'},;
                      {"GA9", "1", 'xFilial("GA9") + GCM->GCM_CODCON'} , {"GCS", "1", 'xFilial("GCS") + GCY->GCY_CODLOC'}}
																	 
 
 
 If !Empty(cLstArqP)
 // Para garantir que o arquivo GAD não seja utilizado no lugar do GCY
 cLstArqP := StrTran(cLstArqP, "GAD", "GCY")
  
 aLstArqP := &(cLstArqP)
 
 For nForArq := 1 To Len(aLstArqP)
  nPos := aScan(aVetTab, {|aVet| aVet[1] == aLstArqP[nForArq, 1]}) 
  
  If !Empty(aLstArqP[nForArq, 2]) .And. !Empty(aLstArqP[nForArq, 3])
   If nPos > 0 
    aVetTab[nPos, 2] := HS_NInd(aLstArqP[nForArq, 2])
    aVetTab[nPos, 3] := "xFilial("+aLstArqP[nForArq, 1]+")" + FS_PegaCpo("GCY", aLstArqP[nForArq, 3])
   Else
    aAdd(aVetTab, {aLstArqP[nForArq, 1], ; 
                    HS_NInd(aLstArqP[nForArq, 2]),;
                    "xFilial("+aLstArqP[nForArq, 1]+")" + FS_PegaCpo("GCY", aLstArqP[nForArq, 3])})
   EndIf                 
  EndIf 
 Next nForArq
 EndIf
 
 DbSelectArea("GND")
 DbSetOrder(1)
 
 For nForArq := 1 To Len(aVetTab) 
   
  RecLock("GND", .T.)
   GND_FILIAL := xFilial("GND")
   GND_CODSEQ := GetSX8Num('GND','GND_CODSEQ',,1)
   GND_ALIASM := aVetTab[nForArq, 1]
   GND_INDICE := aVetTab[nForArq, 2]
   GND_CHAVE  := aVetTab[nForArq, 3]
  MsUnlock()
  
  DbSelectArea("SX3")
  DbSetOrder(1)
  DbSeek(aVetTab[nForArq, 1])      
  
  nCodIte := 0
  
  While SX3->(!EoF()) .And. aVetTab[nForArq, 1]  == SX3->X3_ARQUIVO      
   nCodIte++
   DbSelectArea("GNE")
   DbSetOrder(2)//GNE_FILIAL+GNE_NOMMAC
   If !DbSeek(xFilial("GNE")+"__"+Lower(SX3->X3_TIPO)+SX3->X3_CAMPO)
   RecLock("GNE",.T.)
    GNE_FILIAL := xFilial("GNE")
    GNE_CODITE := PADL(nCodIte, Len(GNE->GNE_CODITE), "0")
    GNE_SEQGND := GND->GND_CODSEQ
    GNE_TIPMAC := "0"
    GNE_NOMMAC := "__"+Lower(SX3->X3_TIPO)+SX3->X3_CAMPO
    GNE_CPOMAC := SX3->X3_CAMPO 
   MsUnLock()
   EndIf
   
   DbSelectArea("SX3")
   DbSkip() 
  End
  DbSelectArea("GND")
 Next nForArq        
 
 While __lSx8
 	ConfirmSx8()
 End
 
Return(nil)

Static Function FS_PegaCpo(cX3_Arquivo, cX3_Ordem)
 Local nRecSx3 := 0, nIndSx3 := 0, cAliasOld := Alias(), nCpoSx3 := 0, cRetCpo := ""
 DbSelectArea("SX3")
 nRecSx3 := RecNo()              
 nIndSx3 := IndexOrd()
 DbSetOrder(1)
 
 For nCpoSx3 := 1 To Len(cX3_Ordem) Step Len(SX3->X3_ORDEM)
  DbSeek(cX3_Arquivo + SubStr(cX3_Ordem, nCpoSx3, Len(SX3->X3_ORDEM)))
  cRetCpo += IIf(Empty(AllTrim(cRetCpo)), "", " + ") + AllTrim(SX3->X3_ARQUIVO) + "->" + AllTrim(SX3->X3_CAMPO)
 Next   
              
 cRetCpo := IIf(!Empty(cRetCpo), &(cRetCpo), "")
         
 DbSetOrder(nIndSx3)
 DbGoTo(nRecSx3)                         
 DbSelectArea(cAliasOld)
Return(cRetCpo)  


Static Function FS_AtuExpr()
  Local aVet   := {}
  Local cAlias := ""
  Local nFor   := 0, nCodIte := "", cSeq := ""
  
  aAdd(aVet, {"GBY", "cExame"    , "GBY->GBY_SOLICI"})
  aAdd(aVet, {"GBY", "cData"     , "DtoC(GBY->GBY_DATSOL)"})
  aAdd(aVet, {"GBY", "cHora"     , "GBY->GBY_HORSOL"})
  aAdd(aVet, {"GBY", "cMedico"   , "AllTrim(GBY->GBY_CRMLAU) + ' - ' + Posicione('SRA', 11, xFilial('SRA') + GBY->GBY_CRMLAU, 'RA_NOME') "	})
  aAdd(aVet, {"GBY", "cMedSol"   , "AllTrim(GBY->GBY_CODCRM) + ' - ' + Posicione('SRA', 11, xFilial('SRA') + GBY->GBY_CODCRM, 'RA_NOME') "})

  aAdd(aVet, {"GBH", "cPaciente" , "GCY->GCY_REGATE + ' - ' + Substr(GCY->GCY_NOME, 01, 28)"})
  aAdd(aVet, {"GBH", "cIdade"    , "FS_Idade(GBH->GBH_DTNASC, GCY->GCY_DATATE)"})
  aAdd(aVet, {"GBH", "cSexo"     , "Iif(GBH->GBH_SEXO == '1', 'FEMININO ', 'MASCULINO')"})

  aAdd(aVet, {"GA9", "cConvenio" , "GCM->GCM_CODCON + ' - ' + AllTrim(GA9->GA9_NREDUZ) + ' - ' + PadR(AllTrim(HS_DesPla(GCM->GCM_CODCON, GD4->GD4_CODPLA)), 09)"})

  aAdd(aVet, {"GCS", "cCodLoc"   , "GCY->GCY_CODLOC + ' - ' + AllTrim(GCS->GCS_NOMLOC)"})       
  
  aAdd(aVet, {"GCY", "cQuarto"   , "GCY->GCY_QUAINT"})
  aAdd(aVet, {"GCY", "cLeito"    , "GCY->GCY_LEIINT"})
  aAdd(aVet, {"GCY", "cDescricao", "Space(01)"})
  aAdd(aVet, {"GCY", "cOripac"   , "GCY->GCY_ORIPAC"})
  aAdd(aVet, {"GCY", "cDOripac"  , "HS_IniPadr('GD0', 1, GCY->GCY_ORIPAC, 'GD0_DORIPA')"})

  For nFor := 1 to Len(aVet)
   if cAlias # aVet[nFor][1]
    cAlias := aVet[nFor][1]    
    cSeq := HS_INIPADR("GND",2, cAlias, "GND_CODSEQ",,.F.)
    cSql := " SELECT MAX(GNE.GNE_CODITE) CODITE "
    cSql += "   FROM "+RetSqlName("GNE")+" GNE "
    cSql += "  WHERE GNE.GNE_FILIAL = '"+xFilial("GNE")+"' "
    cSql += "    AND GNE.GNE_SEQGND = '" + cSeq + "'"
    cSql += "    AND GNE.D_E_L_E_T_ <> '*' "
   
    cSql := ChangeQuery(cSql)
    TCQUERY cSQL NEW ALIAS "QRY"  
 
    DbSelectArea("QRY")
    nCodIte := QRY->CODITE         
    
    DbCloseArea()
   EndIf
   
   nCodIte := Soma1(nCodIte)    
   
   DbSelectArea("GNE")
   DbSetOrder(1)
   RecLock("GNE",.T.)
    GNE_FILIAL := xFilial("GNE")
    GNE_CODITE := PADR(nCodIte, Len(GNE->GNE_CODITE), "0")
    GNE_SEQGND := cSeq
    GNE_TIPMAC := "1"
    GNE_NOMMAC := aVet[nFor, 2]
    GNE_CPOMAC := aVet[nFor, 3]
   MsUnLock()
 
  Next nFor

Return(nil)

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
AADD(aRegs,{"GND","1","GND_FILIAL+GND_CODSEQ+GND_ALIASM                                                                                                                                ","Cod. Seq.+Alias                                                       ","Cod. Seq.+Alias                                                       ","Cod. Seq.+Alias                                                       ","S","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GND","2","GND_FILIAL+GND_ALIASM+GND_INDICE                                                                                                                                ","Alias+Indice                                                          ","Alias+Indice                                                          ","Alias+Indice                                                          ","S","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GNE","1","GNE_FILIAL+GNE_SEQGND+GNE_CODITE                                                                                                                                ","Seq. Cabec.+Cod Item                                                  ","Seq. Cabec.+Cod Item                                                  ","Seq. Cabec.+Cod Item                                                  ","S","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GNE","2","GNE_FILIAL+GNE_NOMMAC                                                                                                                                           ","Nome Macro                                                            ","Nome Macro                                                            ","Nome Macro                                                            ","S","                                                                                                                                                                ","          "," "})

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


DbselectArea("SXB")
DBSetOrder(1)
If DBSeek("HSPSX3")
 While SXB->XB_ALIAS == "HSPSX3"
  RecLock("SXB",.F.)
   DbDelete()
  MsUnLock()  
  DbSkip()
 EndDo 
EndIf

aRegs  := {}
AADD(aRegs,{"HSPSX3","1","01","RE","Campos do Sistema   ","                    ","                    ","SX3                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSX3","2","01","01","                    ","                    ","                    ","HS_SXBX3()                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"HSPSX3","5","01","  ","                    ","                    ","                    ","HS_RSXBX3(cCpoSX3)                                                                                                                                                                                                                                        ","                                                                                                                                                                                                                                                          "})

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FS_DelSX6³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_DelSX6()
Local aArea 			:= GetArea()
Local cTexto 		:= ''
Local lExcl    := .F.

 DbSelectArea("SX6")
 DbSetOrder(1)

 lExcl := DbSeek(SM0->M0_CODFIL+"MV_LSTARQP")
 
 lExcl := IIF(lExcl,lExcl,DbSeek("  MV_LSTARQP"))
 
 If lExcl 
  RecLock("SX6",.F.)
   DbDelete()
  MsUnLock() 
  cTexto := "Deletando Parâmetro MV_LSTARQP"
 EndIf

RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))