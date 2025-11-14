#INCLUDE "Protheus.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Updofi74  ³ Autor ³ Antonio (Boby)        ³ Data ³20/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update Garantia Massey Ferguson                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function Updofi74() 
//
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
//
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
//
Set Dele On
//
lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.
//
DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"
//
ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
//
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFICINA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 
//
ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
//
If ( lOpen := MyOpenSm0Ex() )
//
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
	//	
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 14 //SIGAOFI
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(11)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Dicionario de Arquivos...")
//			OFIAtuSX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Perguntes...")
//			OFIAtuSX1()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			OFIAtuSX6()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			IncProc("Analisando Help...")		
			AjustaHelp()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			OFIAtuSXB()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Indices...")
			cTexto += OFIAtuSIX()
			//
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
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		//
		If lOpen
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
		EndIf 
	EndIf
EndIf 	
//
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function OFIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY'}

Aadd(aSX2,{'VPE','','VPE990','Inventario de Estoque','','','','E',0,'','','N',14,''})
Aadd(aSX2,{'VPF','','VPF990','Itens do Inventario','','','','E',0,'','','N',14,''})
Aadd(aSX2,{'VPG','','VPG990','Itens Divergentes do Inventario','','','','E',0,'','','N',14,''})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
DbSetOrder(1)
DbSeek("VV1")

cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX3()

//estava no inicializador padrao do campo VG6_ORDENS
//IF(!EMPTY(VG6->VG6_ORDENS),VG6->VG6_ORDENS,SOMA1( IF(TYPE("M->VG6_ORDENS")=="U","00",M->VG6_ORDENS)) )     

Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  :=1

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                             
If DbSeek('VG8_CODMAR')                            
	reclock("SX3",.F.)
	SX3->X3_VALID := 'FG_Seek("VE1","M->VG8_CODMAR",1,.f.,"VG8_DESMAR","VE1_DESMAR") .AND. IIf(Funname()=="OFIGM070",FS_CHECMAR() ,)'
	msunlock()
EndIf

If DbSeek('VG8_VALITE')                            
	reclock("SX3",.F.)
	SX3->X3_VALID := 'IIf(Funname()=="OFIGM070",FG_CCVALOR() ,)'
	msunlock()
EndIf

If DbSeek("VG8_NUMOSV")
	If Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
		SX3->X3_F3 := 'VO1'
		msunlock()
	EndIf	  
	If Empty(SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'FS_CheOSMF()'
		msunlock()
	EndIf	  
EndIf

If DbSeek("VG8_CODMAR")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'FG_Seek("VE1","M->VG8_CODMAR",1,.f.,"VG8_DESMAR","VE1_DESMAR") .AND. IIf(Funname()=="OFIGM070",FS_CHECMAR() .AND. FS_CHEGMF(),) '
	msunlock()
EndIf
  
If DbSeek("VG6_NUMRRC")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'FG_Strzero("M->VG6_NUMRRC",7,.F.).and. FS_RRACHEI() .and. (M->VG6_NUMRRC==VG4->VG4_NUMERO)'
	msunlock()
EndIf

If DbSeek("VG8_CODDEF")
	RecLock("SX3",.F.)
	SX3->X3_PICTURE := ' ' 
	SX3->X3_VALID := 'FS_INFNUM(M->VG8_CODDEF) .AND. FG_Seek("VG0","M->VG8_CODMAR+M->VG8_CODDEF",1,.f.,"VG8_DESDEF","VG0_DESDEF")' 
	msunlock()
EndIf 
 
If DbSeek('VO1_DESMAR')                            
	reclock("SX3",.F.)
	SX3->X3_RELACAO := 'VV1->(DBSEEK(XFILIAL("VV1")+VO1->VO1_CHAINT)).AND.If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VV1->VV1_CODMAR,"VE1_DESMAR"),"")'
	msunlock()
EndIf

If DbSeek("VG3_CODMAR")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'FG_Seek("VE1","M->VG3_CODMAR",1,.f.,"VG3_DESMAR","VE1_DESMAR") .AND. FG_EK("VG3")'
	msunlock()
EndIf 

If DbSeek("VG4_CODMAR")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'FG_Seek("VE1","M->VG4_CODMAR",1,.f.,"VG4_DESMAR","VE1_DESMAR")'
	SX3->X3_F3 := 'XE3'
	msunlock()
EndIf 

If DbSeek("VG4_NUMERO")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'FG_Strzero("M->VG4_NUMERO",7) .AND. ExistChav("VG4",M->VG4_ANONRO+M->VG4_CODMAR+M->VG4_NUMERO,1,"EXIANONRO")'
	msunlock()
EndIf 

If DbSeek("VG6_TIPTEM")
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCpo("VOI")'
	SX3->X3_F3 := 'VOI'
	msunlock()
EndIf 

If DbSeek("VG0_CODDEF")
	RecLock("SX3",.F.)
	SX3->X3_PICTURE := ' ' 
	SX3->X3_VALID := 'FS_INFNUM(M->VG0_CODDEF)'
	msunlock()
EndIf                                  //FG_Seek("VG4","M->VG6_ANORRC",1,.f.)                                                                                            

DbSelectArea("SXB")  //boby
DbSetOrder(1)
If DbSeek("XE2   "+"6"+"01"+"01")
	If alltrim(SXB->XB_CONTEM) <> 'IIf(FUNNAME()=="OFIGM060",VE1->VE1_CODMAR == FG_MARCA("SCANIA",,.F.),Alltrim(VE1->VE1_CODMAR) == Alltrim(GetNewPar("MV_GARMAFE","MF")) )' .OR. Empty(SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := 'IIf(FUNNAME()=="OFIGM060",VE1->VE1_CODMAR == FG_MARCA("SCANIA",,.F.),Alltrim(VE1->VE1_CODMAR) == Alltrim(GetNewPar("MV_GARMAFE","MF")) )'
		MsUnlock()
	EndIf	  
EndIf 

//               1            2           3           4           5           6            7           8           9              10                           11                         12                           13               14         15                16         17        18           19         20        21            22         23          24            25            26           27         28          29           30           31         32         33           34         35          36         37           38           39          40          41          42
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO' ,'X3_TITSPA' ,'X3_TITENG' ,'X3_DESCRIC'               ,'X3_DESCSPA'               ,'X3_DESCENG'               ,'X3_PICTURE'     ,'X3_VALID','X3_USADO'       ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//               1            2           3           4           5           6            7           8           9              10                           11                         12                           13               14         15                16         17        18           19         20        21            22         23          24            25            26           27         28          29           30           31         32         33           34         35          36         37           38           39          40          41          42
//Aadd(aSX3,{   'VG8'  ,     '68', 'VG8_PORAPC',     'N',         6,          2,    '% Ad Peça ', '% Ad Peça ','% Ad Peça ','% Adicionada Vlr Peça    ','% Adicionada Vlr Peça    ','% Adicionada Vlr Peça    ','@E 999.99'      ,           ,'€€€€€€€€€€€€€€ ',            ,       ,          ,    'şA'   ,   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,   ,   ,   ,  ,   ,  ,'N','N','N',   })
//TABELA VG8
Aadd(aSX3,{'VG8'  ,'68','VG8_PORAPC','N', 6,2,'% Ad Peça ','% Ad Peça ','% Ad Peça ','% Adicionada Vlr Peça    ','% Adicionada Vlr Peça    ','% Adicionada Vlr Peça    ','@E 999.99'      ,' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'69','VG8_VLRAPC','N',12,2,'Ad Peça   ','Ad Peça   ','Ad Peça   ','Vlr adicional Peça       ','Vlr adicional Peça       ','Vlr adicional Peça       ','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'70','VG8_VLPVLA','N',12,2,'Tot Peça  ','Tot Peça  ','Tot Peça  ','Vlr Peça + Vlr Adicional ','Vlr Peça + Vlr Adicional ','Vlr Peça + Vlr Adicional ','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ','IIF(!INCLUI,(VG8->VG8_VALITE+VG8->VG8_VLRAPC),0)'                                   ,   ,   ,'şA',   ,   ,   ,'S','V','V',   ,   ,   ,   ,   ,   ,   ,'(VG8->VG8_VALITE+VG8->VG8_VLRAPC)'                                   ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'71','VG8_VLKMCA','N',12,2,'Valor Km  ','Valor Km  ','Valor Km  ','Vlr Km cobrados p/atedmto','Vlr Km cobrados p/atedmto','Vlr Km cobrados p/atedmto','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'72','VG8_VLRSET','N',12,2,'Serv 3o   ','Serv 3o   ','Serv 3o   ','Vlr Serviço de Terceiro  ','Vlr Serviço de Terceiro  ','Vlr Serviço de Terceiro  ','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'73','VG8_TTPKST','N',12,2,'Total     ','Total     ','Total     ','Total Peça + Km + Serv 3o','Total Peça + Km + Serv 3o','Total Peça + Km + Serv 3o','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ','IIF(!INCLUI,((VG8->VG8_VALITE+VG8->VG8_VLRAPC)+VG8->VG8_VLKMCA+VG8->VG8_VLRSET),0)' ,   ,   ,'şA',   ,   ,   ,'S','V','V',   ,   ,   ,   ,   ,   ,   ,'((VG8->VG8_VALITE+VG8->VG8_VLRAPC)+VG8->VG8_VLKMCA+VG8->VG8_VLRSET)' ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'74','VG8_REGACO','C',25,0,'Região    ','Região    ','Região    ','Regiao atuação Concession','Regiao atuação Concession','Regiao atuação Concession','@!'             ,' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'75','VG8_VLDACE','N',12,2,'Busca     ','Busca     ','Busca     ','Vlr despesas acessorias  ','Vlr despesas acessorias  ','Vlr despesas acessorias  ','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'76','VG8_VLMOCC','N',12,2,'Mão Obra  ','Mão Obra  ','Mão Obra  ','Vl MObra CC(T rep x VrHr)','Vl MObra CC(T rep x VrHr)','Vl MObra CC(T rep x VrHr)','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'77','VG8_VLPECC','N',12,2,'Peça      ','Peça      ','Peça      ','Valor Peça CC            ','Valor Peça CC            ','Valor Peça CC            ','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'78','VG8_POAPCC','N',12,2,'% Ad Peça ','% Ad Peça ','% Ad Peça ','% Adicionada Vlr Peça CC ','% Adicionada Vlr Peça CC ','% Adicionada Vlr Peça CC ','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'79','VG8_VRAPCC','N',12,2,'Ad Peça   ','Ad Peça   ','Ad Peça   ','Vlr adicional Peça CC    ','Vlr adicional Peça CC    ','Vlr adicional Peça CC    ','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'80','VG8_VPVLAC','N',12,2,'Tot Peça  ','Tot Peça  ','Tot Peça  ','Vlr Peça + Vlr Adicio. CC','Vlr Peça + Vlr Adicio. CC','Vlr Peça + Vlr Adicio. CC','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ','IIF(!INCLUI,(VG8->VG8_VLPECC+VG8->VG8_VRAPCC),0)'                                   ,   ,   ,'şA',   ,   ,   ,'S','V','V',   ,   ,   ,   ,   ,   ,   ,'(VG8->VG8_VLPECC+VG8->VG8_VRAPCC)'                                   ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'81','VG8_VKMCAC','N',12,2,'Valor Km  ','Valor Km  ','Valor Km  ','Vlr Km cobrados p/aten CC','Vlr Km cobrados p/aten CC','Vlr Km cobrados p/aten CC','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'82','VG8_VRSETC','N',12,2,'Serv 3o   ','Serv 3o   ','Serv 3o   ','Vlr Serviço de TerceiroCC','Vlr Serviço de TerceiroCC','Vlr Serviço de TerceiroCC','@E 9,999,999.99','FG_CCVALOR()'                        ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'83','VG8_TPKSTC','N',12,2,'Total     ','Total     ','Total     ','Tot Peça + Km +Serv 3o CC','Tot Peça + Km +Serv 3o CC','Tot Peça + Km +Serv 3o CC','@E 9,999,999.99',' '                                   ,'€€€€€€€€€€€€€€ ','IIF(!INCLUI,((VG8->VG8_VLPECC+VG8->VG8_VRAPCC)+VG8->VG8_VKMCAC+VG8->VG8_VRSETC),0)' ,   ,   ,'şA',   ,   ,   ,'S','V','V',   ,   ,   ,   ,   ,   ,   ,'((VG8->VG8_VLPECC+VG8->VG8_VRAPCC)+VG8->VG8_VKMCAC+VG8->VG8_VRSETC)' ,   ,   ,  ,   ,  ,'N','N','N',   })
Aadd(aSX3,{'VG8'  ,'84','VG8_CACREC','N',10,0,'Carta Cred','Carta Cred','Carta Cred','Nr da Carta de Crédito   ','Nr da Carta de Crédito   ','Nr da Carta de Crédito   ','@E 9999999999'  ,' '                                   ,'€€€€€€€€€€€€€€ ',                                                                                     ,   ,   ,'şA',   ,   ,   ,'S','A','R',   ,   ,   ,   ,   ,   ,   ,                                                                      ,   ,   ,  ,   ,  ,'N','N','N',   })

ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])               
		DbSeek(aSX3[ni,3])
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
		RecLock("SX3",!Found())
		For j:=1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[j])>0 ;
				.And. aSX3[ni,j] # NIL )
				
				FieldPut(FieldPos(aEstrut[j]),aSX3[ni,j])
				
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i
DbSetOrder(1)
FS_ALTORDX3(cAlias)
If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto 
               
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}

Aadd(aSIX,{'VG4','1','VG4_FILIAL+VG4_ANONRO+VG4_CODMAR+VG4_NUMERO','Ano + Marca + Número','Ano + Marca + Número','Ano + Marca + Número','S','','','S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando indices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
*/


/*                                                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_GARMAFE")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_GARMAFE"
			SX6->X6_TIPO    := "C"
			//                 	"12345678901234567890123456789012345678901234567890"
			SX6->X6_DESCRIC	:= 	"Informar o Mesmo código do cadastro de Marcas que "
			SX6->X6_DSCSPA	:= SX6->X6_DESCRIC
			SX6->X6_DSCENG	:= SX6->X6_DESCRIC
			SX6->X6_DESC1	:= "foi feito para a marca Massey Ferguson"
			SX6->X6_DSCSPA1	:= SX6->X6_DESC1
			SX6->X6_DSCENG1	:= SX6->X6_DESC1
			SX6->X6_DESC2	:= ""
			SX6->X6_DSCSPA2	:= SX6->X6_DESC2
			SX6->X6_DSCENG2	:= SX6->X6_DESC2
			SX6->X6_CONTEUD	:= ""
			SX6->X6_CONTSPA	:= SX6->X6_CONTEUD
			SX6->X6_CONTENG	:= SX6->X6_CONTEUD
			SX6->X6_PROPRI	:= "S"
			SX6->X6_PYME	:= "N"
		MsUnLock()
	EndIf   
Return
/*/
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±   
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 

Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 

Aadd(aSX1,{'OFIG00','01','Marca ?','¿Marca ?','Brand ?','mv_ch1','C',3,0,0,'G','FG_SEEK("VE1","MV_PAR01",1,.F.)','mv_par01',,,,'SC',,,,,,,,,,,,,,,,,,,,,'VE1','S',,,,})
Aadd(aSX1,{'OFIG00','02','Nro Ordem de Servic ?','¿Num. Orden de Servic ?','Serv. Order No. ?','mv_ch2','C',8,0,0,'G','FG_STRZERO("MV_PAR02",8)','mv_par02',,,,'00000480',,,,,,,,,,,,,,,,,,,,,'VGA','S',,,,})
//ANTERAR DE NUMERO PARA CARACTERE ATUSX
Aadd(aSX1,{'OFIG00','03','Nro Campanha ?','¿Num. Campana ?','Campaign No. ?','mv_ch3','C',6,0,0,'G','','mv_par03',,,,'0',,,,,,,,,,,,,,,,,,,,,'VOP','S',,,,})

dbSelectArea("SX1")
DbSetOrder(1)
For ni:= 1 To Len(aSX1)
	DbSeek(Left(aSX1[ni,1]+SPACE(20),LEN(X1_GRUPO))+aSX1[ni,2])
	RecLock("SX1",!Found())
	For nj:=1 To Len(aSX1[ni])
		If ( FieldPos(aEstrSX1[nj])>0 .and. aSX1[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSX1[nj]),aSX1[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

Local aSXBOK    := {}  

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{"XE3","1","01","DB","Marcas"    ,"Marcas"    ,"Marcas"    ,"VE1"            })
Aadd(aSXB,{"XE3","2","01","01","Marca"     ,"Marca"     ,"Marcas"    ,""               })
Aadd(aSXB,{"XE3","4","01","01","Marca"     ,"Marcas"    ,"Marcas"    ,"VE1_CODMAR"     })
Aadd(aSXB,{"XE3","4","01","02","Descricao" ,"Descricao" ,"Descricao" ,"VE1_DESMAR"     })
Aadd(aSXB,{"XE3","5","01","  ",""          ,""          ,""          ,"VE1->VE1_CODMAR"})
Aadd(aSXB,{"XE3","5","02","  ",""          ,""          ,""          ,"VE1->VE1_DESMAR"})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

// Posiciona SXB nas consultas que deverao ser excluidas
dbselectarea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXBOK)

	If (SXB->(DbSeek(aSXBOK[I])))
		RecLock("SXB",.F.)
  		SXB->(dbDelete())		
	 	MsUnLock()				                                                					 
	endif

Next
	
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto) 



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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ALTORDX3³ Autor ³ Andre Luis Almeida   ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a Ordem de todos os campos no SX3 referente a tabela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab	)	
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )	
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]		
			MsUnLock()
		EndIf	
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaHelp    ³ Autor ³Andre Luis Almeida    ³ Data ³29/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta os helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
*/
Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  

aHelpPor :=	{"Informe a % Adicional da Peça ","Garantia MF"}
aHelpSpa :=	{"Informe a % Adicional da Peça ","Garantia MF"}
aHelpEng := {"Informe a % Adicional da Peça ","Garantia MF"}
PutHelp('PVG8_PORAPC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Vlr adicional Peça  ","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr Total da Peça   ","Garantia MF"}
aHelpEng := {"Informe o Vlr Total da Peça   ","Garantia MF"}
PutHelp('PVG8_VLRAPC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Vlr Total da Peça","Vlr Peça + Vlr Adicion.","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr Total da Peça","Vlr Peça + Vlr Adicion.","Garantia MF"}
aHelpEng := {"Informe o Vlr Total da Peça","Vlr Peça + Vlr Adicion.","Garantia MF"}
PutHelp('PVG8_VLPVLA',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe Vlr Km cobrados p/atedmto","Garantia MF"}
aHelpSpa :=	{"Informe Vlr Km cobrados p/atedmto","Garantia MF"}
aHelpEng := {"Informe Vlr Km cobrados p/atedmto","Garantia MF"}
PutHelp('PVG8_VLKMCA',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe Vlr Serviço de Terceiro","Garantia MF"}
aHelpSpa :=	{"Informe Vlr Serviço de Terceiro","Garantia MF"}
aHelpEng := {"Informe Vlr Serviço de Terceiro","Garantia MF"}
PutHelp('PVG8_VLRSET',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Total Geral","Total Peça + Km + Serv 3o","Garantia MF"}
aHelpSpa :=	{"Informe o Total Geral","Total Peça + Km + Serv 3o","Garantia MF"}
aHelpEng := {"Informe o Total Geral","Total Peça + Km + Serv 3o","Garantia MF"}
PutHelp('PVG8_TTPKST',aHelpPor,aHelpEng,aHelpSpa,.T.) 
 
aHelpPor :=	{"Informe a Região atuação Concession","Garantia MF"}
aHelpSpa :=	{"Informe a Região atuação Concession","Garantia MF"}
aHelpEng := {"Informe a Região atuação Concession","Garantia MF"}
PutHelp('PVG8_REGACO',aHelpPor,aHelpEng,aHelpSpa,.T.) 
               
aHelpPor :=	{"Informe o Vlr despesas acessorias","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr despesas acessorias","Garantia MF"}
aHelpEng := {"Informe o Vlr despesas acessorias","Garantia MF"}
PutHelp('PVG8_VLDACE',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)","Garantia MF"}
aHelpSpa :=	{"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)","Garantia MF"}
aHelpEng := {"Informe Vl MObra CC","(Tpo reparo x Vlr Hr)","Garantia MF"}
PutHelp('PVG8_VLMOCC',aHelpPor,aHelpEng,aHelpSpa,.T.) 
                              
aHelpPor :=	{"Informe o Valor Peça CC)","Garantia MF"}
aHelpSpa :=	{"Informe o Valor Peça CC)","Garantia MF"}
aHelpEng := {"Informe o Valor Peça CC)","Garantia MF"}
PutHelp('PVG8_VLPECC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a % Adicionada Vlr Peça CC)","Garantia MF"}
aHelpSpa :=	{"Informe a % Adicionada Vlr Peça CC)","Garantia MF"}
aHelpEng := {"Informe a % Adicionada Vlr Peça CC)","Garantia MF"}
PutHelp('PVG8_POAPCC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Vlr adicional Peça CC)","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr adicional Peça CC)","Garantia MF"}
aHelpEng := {"Informe o Vlr adicional Peça CC)","Garantia MF"}
PutHelp('PVG8_VRAPCC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion.","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion.","Garantia MF"}
aHelpEng := {"Informe o Vlr Total da Peça CC","Vlr Peça + Vlr Adicion.","Garantia MF"}
PutHelp('PVG8_VPVLAC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Vlr Km cobrados p/aten CC)","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr Km cobrados p/aten CC)","Garantia MF"}
aHelpEng := {"Informe o Vlr Km cobrados p/aten CC)","Garantia MF"}
PutHelp('PVG8_VKMCAC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Vlr Serviço de TerceiroCC)","Garantia MF"}
aHelpSpa :=	{"Informe o Vlr Serviço de TerceiroCC)","Garantia MF"}
aHelpEng := {"Informe o Vlr Serviço de TerceiroCC)","Garantia MF"}
PutHelp('PVG8_VRSETC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Tot Peça + Km +Serv 3o CC)","Garantia MF"}
aHelpSpa :=	{"Informe o Tot Peça + Km +Serv 3o CC)","Garantia MF"}
aHelpEng := {"Informe o Tot Peça + Km +Serv 3o CC)","Garantia MF"}
PutHelp('PVG8_TPKSTC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o Nr da Carta de Crédito)","Garantia MF"}
aHelpSpa :=	{"Informe o Nr da Carta de Crédito)","Garantia MF"}
aHelpEng := {"Informe o Nr da Carta de Crédito)","Garantia MF"}
PutHelp('PVG8_CACREC',aHelpPor,aHelpEng,aHelpSpa,.T.)

//ate este momento jah incluido no atusx


///////////////////////////////////////////////
// Exemplo de HELP de Programa               //
///////////////////////////////////////////////
//aHelpPor :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpSpa :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpEng :=	{"Rotina de Inventario de Estoque.","",""}
//PutHelp("OFIPM040",aHelpPor,aHelpEng,aHelpSpa,.t.) 
/////////////////////////////////////////////////
// Exemplo de HELP de Parametros da Pergunte   //
// Passar o P antes do nome do campo entre . . //
/////////////////////////////////////////////////
//aHelpPor :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04001.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
//aHelpPor :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04002.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
// Exemplo de HELP de Campo                  //
// Passar o P antes do nome do campo         //
///////////////////////////////////////////////
//aHelpPor :=	{"Informe o Chassi do Veiculo","",""}
//aHelpSpa :=	{"Informe o Chassi do Veiculo","",""}
//aHelpEng :=	{"Informe o Chassi do Veiculo","",""}
//PutHelp("VV1_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
RestArea(aArea)
Return
