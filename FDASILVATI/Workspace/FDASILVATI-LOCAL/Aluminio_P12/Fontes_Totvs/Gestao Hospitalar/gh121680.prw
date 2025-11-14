#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH121680  ³ Autor ³ MICROSIGA             ³ Data ³ 12/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH121680()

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

Processa({|| ProcATU()},"Processando [GH121680]","Aguarde , processando preparação dos arquivos")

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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os parametros.        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Paramêtros...")
	 		cTexto += GeraSX6()
	 		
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
		
		If lOpen .And. 1 == 2
			     
			HS_AtuGcz()
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH121680] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local aArea 			:= GetArea()
Local aRegs  		:= {}
Local cTexto 		:= ''   
Local i := 0
Local aCpoExcl := {"GD7_TPAPAC","GE7_TPAPAC","GG7_TPAPAC",;
                    "GD7_CMCPAC","GE7_CMCPAC","GG7_CMCPAC",; 
                    "GD7_DMCPAC","GE7_DMCPAC","GG7_DMCPAC",; 
                    "GD7_DESCID","GE7_DESCID","GG7_DESCID",; 
                    "GD7_CGCFOR","GE7_CGCFOR","GG7_CGCFOR",;
                    "GD7_NNFFOR","GE7_NNFFOR","GG7_NNFFOR"}

 //Exclui Grupo de Perguntas
	DbSelectArea("SX3")
	DbSetOrder(2)
	For i := 1 to len(aCpoExcl) 
	 If DbSeek(aCpoExcl[i])
	  While (!EOF()).And.(SX3->X3_CAMPO == aCpoExcl[i])
	   
	   If( Ascan(aArqUpd, SubStr(aCpoExcl[i],1,3) ) == 0)
   	 aAdd(aArqUpd, SubStr(aCpoExcl[i],1,3) )
    EndIf

	   RecLock("SX3", .F.)
 	   dbDelete()
	   MsUnlock()  
    DBSkip()
	  EndDo 
  EndIf
	Next i 
	
	aRegs  := {}	
	AADD(aRegs,{"GCZ","9L","GCZ_TPAPAC","C",01,00,"Tipo APAC   ","Tipo APAC   ","Tipo APAC   ","Tipo Atend APAC.         ","Tipo Atend APAC.         ","Tipo Atend APAC.         ","@!                                           ","HS_VLDM24(,39)                                                                                                                  ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","1=Inicial;2=Continuação;3=Única                                                                                                 ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GCZ","9M","GCZ_CMCPAC","C",02,00,"Motivo Cobr.","Motivo Cobr.","Motivo Cobr.","Codigo Motv. Cobra. APAC ","Codigo Motv. Cobra. APAC ","Codigo Motv. Cobra. APAC ","@!                                           ","HS_SeekRet('GH7','M->GCZ_CMCPAC',1,.F.,'GD7_DMCPAC')                                                                            ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GH7001",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GCZ","9Q","GCZ_VGUIAI","D",08,00,"Dt. Ini. Vld","Dt. Ini. Vld","Dt. Ini. Vld","Data inicial da validade ","Data inicial da validade ","Data inicial da validade ","@D                                           ","HS_VLDM24(, 39)                                                                                                                 ","€€€€€€€€€€€€€€ ","IIF(!EMPTY(M->GCY_DATATE),M->GCY_DATATE,dDATABASE())                                                                            ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GCZ","9R","GCZ_VGUIAF","D",08,00,"Dt. Vld. Fim","Dt. Vld. Fim","Dt. Vld. Fim","Data de Validade Final   ","Data de Validade Final   ","Data de Validade Final   ","@D                                           ","HS_VLDM24(, 39)                                                                                                                 ","€€€€€€€€€€€€€€ ","HS_InVGuF()                                                                                                                     ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GCZ","14","GCZ_NRGUIA","C",20,00,"Nro. Guia   ","Nro.Form.   ","Guide Nbr.  ","Numero da Guia           ","Numero formulario        ","Guide Number             ","@!                                           ","HS_VLDM24(,30)                                                                                                                  ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	
	AADD(aRegs,{"GD7","77","GD7_CIDSEC","C",08,00,"Cid Sec.    ","Cid Sec.    ","Cid Sec.    ","Codigo CID Secundário    ","Codigo CID Secundário    ","Codigo CID Secundário    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GAS   ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GE7","81","GE7_CIDSEC","C",08,00,"Cid Sec.    ","Cid Sec.    ","Cid Sec.    ","Codigo CID Secundário    ","Codigo CID Secundário    ","Codigo CID Secundário    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GAS   ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GG7","85","GG7_CIDSEC","C",08,00,"Cid Sec.    ","Cid Sec.    ","Cid Sec.    ","Codigo CID Secundario    ","Codigo CID Secundário    ","Codigo CID Secundário    ","@!                                           ","Vazio() .OR. HS_VLDM24(,29)                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GAS   ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	
	AADD(aRegs,{"GE5","42","GE5_CGCFOR","C",14,00,"CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","@R 99.999.999/9999-99                        ","Vazio() .Or. Cgc(M->GE5_CGCFOR)                                                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GE5","43","GE5_NNFFOR","C",06,00,"Numero NF   ","Numero NF   ","Numero NF   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	
	AADD(aRegs,{"GD5","39","GD5_CGCFOR","C",14,00,"CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","@R 99.999.999/9999-99                        ","Vazio() .Or. Cgc(M->GD5_CGCFOR)                                                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GD5","40","GD5_NNFFOR","C",06,00,"Numero NF   ","Numero NF   ","Numero NF   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	
	AADD(aRegs,{"GG5","44","GG5_CGCFOR","C",14,00,"CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Forn.  ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","CNPJ Fornecedor Mat.     ","@R 99.999.999/9999-99                        ","Vazio() .Or. Cgc(M->GG5_CGCFOR)                                                                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	AADD(aRegs,{"GG5","45","GG5_NNFFOR","C",06,00,"Numero NF   ","Numero NF   ","Numero NF   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","Num. Nota Fiscal Forn.   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	
	HS_AJUSTA(aRegs, @aArqUpd, @cTexto)
	
	RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX6  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX6()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"  ","MV_VLDGUIA","N","HSP-Este parametro informa a quantidade de dias de","                                                  ","                                                  ","validade de uma guia de um atendimento do SUS, pla","                                                  ","                                                  ","no APAC.                                          ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","S","N"})

dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX6", lInclui)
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
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ HS_AtuGcz³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza campos novos da Guia do Atendimento               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestão Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                          
Function HS_AtuGcz()
 RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	nModulo := 51 // modulo SIGAHSP
	lMsFinalAuto := .F.

  HS_MsgInf("O campo GCZ_TPAPAC será atualizado para '1'(Inicial)", "Atenção", "Atualização Tipo APAC SUS.")
  Processa({|| FS_AtuAPAC()}) 
  
  HS_MsgInf("Escolha o motivo de cobrança do APAC para atualizar a tabela de guias.", "Atenção", "Atualização Motivo de Cobrança APAC SUS.")
  Processa({|| FS_AtuCmc()})   
  
  RpcClearEnv()
return(nil)  

Static Function FS_AtuAPAC()
 Local cSql := "" 
 
 cSql := " UPDATE "+ RetSqlName("GCZ")
 cSql += "    SET GCZ_TPAPAC = '1' "
 cSql += "  WHERE GCZ_FILIAL = '" + xFilial("GCZ") + "' AND D_E_L_E_T_ <> '*'"
 cSql += "    AND GCZ_TPAPAC IS NULL "
  
 //cSql := ChangeQuery(cSql) 
  
 TcSqlExec(cSql) 
 
return(nil)

Static Function FS_AtuCmc()
 Local nOpcA := 0
 Local oDlgCmc, oCmc,  oDesc
 Local cCodCmc   := "" 
 Local cDesCmc   := ""
 Local cPlanoSus := GetMv("MV_PSUSPAC")
 Local cConvSus  := GetMv("MV_PCONSUS")
 Local cSql := "" 
  
 If (Empty(cPlanoSus)).Or.(Empty(cConvSus))
  HS_MsgInf("Verique parâmetros do convênio e do plano do SUS.","Atenção","Validação Parâmetros SUS")
  return(nil)
 ElseIf (!FS_VlPlSus(cPlanoSus))
  return(nil)
 ElseIf (!FS_VlCoSus(cConvSus))
  return(nil)   
 EndIf       
 
 cCodCmc  := SPACE(LEN(GCZ->GCZ_CMCPAC)) 
 cDesCmc  := SPACE(50) 

	nOpcA   := 0	
	DEFINE MSDIALOG oDlgCmc TITLE "Motivo da Cobrança APAC" From 09, 00 to 16, 80 of oMainWnd
 	@ 020, 020 Say "Motivo da Cobrança" Of oDlgCmc Pixel COLOR CLR_BLUE
	 @ 018, 080 MsGet oCmc  VAR cCodCmc Size 30 , 009 VALID FS_VldCmc(cCodCmc, @cDesCmc) F3 "GH7001" Picture "@!" OF oDlgCmc Pixel COLOR CLR_BLACK
	 @ 018, 115 MsGet oDesc VAR cDesCmc Size 100, 009 OF oDlgCmc Pixel COLOR CLR_BLACK
	 oDesc:lReadOnly := .T.
	ACTIVATE MSDIALOG oDlgCmc CENTERED ON INIT EnchoiceBar(oDlgCmc, 	{|| nOpcA := 1, IIF(FS_VldCmc(cCodCmc, @cDesCmc), oDlgCmc:End(), nOpcA := 0)}, ;
																																																																		{|| nOpcA := 0, oDlgCmc:End()})
	
	If nOpcA == 0
		Return(Nil)
 EndIf
 
 cSql := " UPDATE "+ RetSqlName("GCZ")
 cSql += "    SET GCZ_TPAPAC = '"+cCodCmc+"' "
 cSql += "  WHERE GCZ_FILIAL = '"+ xFilial("GCZ") + "' AND D_E_L_E_T_ <> '*'"
 cSql += "    AND GCZ_CODPLA = '"+ cPlanoSus + "' "
 cSql += "    AND GCZ_CODCON = '"+ cConvSus + "' " 
 cSql += "    AND GCZ_CMCPAC IS NULL "
  
 //cSql := ChangeQuery(cSql) 
  
 TcSqlExec(cSql)   
Return(Nil)                                         

Static Function 	FS_VldCmc(cCodCmc, cDesCmc)
 Local lRet := .T.
 Local aArea := GetArea()

 If EMPTY(cCodCmc)
  HS_MsgInf("Motivo de Cobrança Inválido", "Atenção", "Validação Motivo de Cobrança")
 Else
  DbSelectArea("GH7")
  DbSetOrder(1)
  If !(DbSeek(xFilial("GH7") + cCodCmc))
  	HS_MsgInf("Motivo de Cobrança Inválido", "Atenção", "Validação Motivo de Cobrança")
  	lRet := .F.                       
  Else
   cDesCmc := GH7->GH7_DMCPAC
  Endif
 EndIf
 
 RestArea(aArea)

Return(lRet)           

Static Function FS_VlPlSus(cCodPlano)
 Local lRet  := .T.
 Local aArea := GetArea()
 
 DbSelectArea("GCM")
 DbSetOrder(2)
 If !(DbSeek(xFilial("GCM") + cCodPlano))
 	HS_MsgInf("Plano do Sus(MV_PSUSPAC) não cadastrado na tabela de Plano X Convênios", "Atenção", "Validação Plano Sus")
 	lRet := .F.                       
 Endif
 
 RestArea(aArea)
Return(lRet)  

Static Function FS_VlCoSus(cCodConv)
 Local lRet  := .T.
 Local aArea := GetArea()
 
 DbSelectArea("GA9")
 DbSetOrder(1)
 If !(DbSeek(xFilial("GA9") + cCodConv))
 	HS_MsgInf("Convênio do Sus(MV_PCONSUS) não cadastrado na tabela de Convênios", "Atenção", "Validação Convênio Sus")
 	lRet := .F.                       
 Endif
 
 RestArea(aArea)
Return(lRet)