#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdOFI61  ³ Autor ³ RAFAEL GONCALVES      ³ Data ³ 27/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ FNC - 00000017677/2009-00  e 00000017687/2009              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOFI61() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 // "Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas".
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFICINA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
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
//			IncProc("Analisando Parametros...")
//			OFIAtuSX6()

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
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			IncProc("Analisando Help...")		
			AjustaHelp()


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Indices...")
			VEIAtuSIX()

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

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
/*/


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß   */
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j			:=1
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'     ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VGA','04','VGA_NUMOSV',,,,,,,,,,,'FG_EK("VGA").And.FG_Strzero("M->VGA_NUMOSV",8).And.ExistCpo("VO1")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'VO1VGA',1,Chr(147)+Chr(128),,,,'S','A',,,,,,,,'FunName()=="OFIGM000"'})
Aadd(aSX3,{'VGA','10','VGA_CHAINT',,,,,,,,,,,,,,'V17',,,,,,'N','A'})
Aadd(aSX3,{'VGA','02','VGA_CODMAR',,,,,,,,,,,'FG_EK("VGA").And.FG_Seek("VE1","M->VGA_CODMAR",1,.f.,"VGA_DESMAR","VE1_DESMAR").AND.OFIGM000VAL("M->VGA_CODMAR")'})
Aadd(aSX3,{'VGA','03','VGA_DESMAR'})
Aadd(aSX3,{'VGA','05','VGA_SERIEN'})
Aadd(aSX3,{'VGA','06','VGA_NUMNFI'})

Aadd(aSX3,{'VG5','09','VG5_GRUITE',,,,,,,,,,,'Vazio() .or.(FG_Seek("SBM","M->VG5_GRUITE",1,.f.,"VG5_DESGRU","BM_DESC"))'})
Aadd(aSX3,{'VG5','20','VG5_DESSER',,,,'Desc.Servico','Descripcion','Description','Descricao do Servico','Descripcion de Servicio','Description of Service'})
Aadd(aSX3,{'VG5','32','VG5_GRUINC',,,,,,,,,,,'FG_Seek("VSK","M->VGA_CODMAR+M->VG5_GRUINC",1,.f.)'})
Aadd(aSX3,{'VG5','33','VG5_CODINC',,,,,,,,,,,'FG_Seek("VSL","M->VGA_CODMAR+M->VG5_GRUINC+M->VG5_CODINC",1,.f.)'})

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
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSIX()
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

Aadd(aSIX,{'VO1','A','VO1_FILIAL+VO1_CODMAR+VO1_NUMOSV','Cod. Marca+Nro OS','Cod. Marca+Nr OS','Brand Code+Nr OS','U','','','S'})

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
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

                                              
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_CONTAGE")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_CONTAGE"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Coordenadores para o Inventario de Estoque"
			SX6->X6_DSCSPA	 := "Coordinadores para Conteo de Stock "
			SX6->X6_DSCENG	 := "Coordinators for Inventorying "
			SX6->X6_DESC1   := ""
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := ""
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := "000000"
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME 	 := "N"
		MsUnLock()
	EndIf   
	If !DbSeek(xFilial("SX6")+"MV_CONTAGR")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_CONTAGR"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Indica ao sistema se agrupa ou nao itens com mesmo"
			SX6->X6_DSCSPA	 := "Indica al sistema si agrupa items con el mismo "
			SX6->X6_DSCENG	 := "Indicates to the system whether to group or not"
			SX6->X6_DESC1   := "codigo e grupos diferentes para a contagem de esto"
			SX6->X6_DSCSPA1 := "codigo y grupos diferentes para el conteo de stock"
			SX6->X6_DSCENG1 := "items with the same code from different groups to "
			SX6->X6_DESC2	 := "que. Ex: S=Agrupa / N=Nao agrupa"
			SX6->X6_DSCSPA2 := ". Ej: S=Agrupa / N=No agrupa"
			SX6->X6_DSCENG2 := "calculate stock. E.g.: S=Group / N=Do not group   "
			SX6->X6_CONTEUD := ""
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME 	 := "N"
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

aAdd(aSX1,{'OPM040','01','Armazem inicial ?','Almacen Inicial ?','Initial warehouse ?','MV_CH1','C',2,0,2,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SBF','','024','','',''})
aAdd(aSX1,{'OPM040','02','Armazem final ?','Almacen Final ?','Final warehouse ?','MV_CH2','C',2,0,2,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','SBF','','024','','',''})
aAdd(aSX1,{'OPM040','03','Exceto armazens ?','Excepto Almacenes ?','Except warehouses ?','MV_CH3','C',90,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''})
aAdd(aSX1,{'OPM040','04','Grupos a considerar ?','Grupos a considerar ?','Groups to consider ?','MV_CH4','C',90,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''})
aAdd(aSX1,{'OPM040','05','Exceto grupos ?','Excepto grupos ?','Except groups ?','MV_CH5','C',90,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''})
aAdd(aSX1,{'OPM040','06','Valida contagens com estoque ?','','','MV_CH6','N',1,0,2,'C','','MV_PAR06','Todas','Todas','Todas','','','Apenas a 1a.','Apenas a 1a.','Apenas a 1a.','','','Nao Valida','Nao Valida','Nao Valida','','','','','','','','','','','','','S','','','',''})
aAdd(aSX1,{'OPM040','07','Qtde maxima de contagens ?','','','MV_CH7','N',1,0,2,'C','','MV_PAR07','3 Contagens','3 Contagens','3 Contagens','','','5 Contagens','5 Contagens','5 Contagens','','','','','','','','','','','','','','','','','','S','','','',''})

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
Return/*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - Consultas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß /*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

Aadd(aSXB,{'VG1','1','01','DB','Garantias','Garantias','Warranty','VG1',''})
Aadd(aSXB,{'VG1','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'VG1','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'VG1','4','01','01','Codigo da Garantia','Codigo de Garantia','Warranty Code','VG1_CODGAR',''})
Aadd(aSXB,{'VG1','4','01','02','Descricao','Descripcion','Description','VG1_DESGAR',''})
Aadd(aSXB,{'VG1','5','01','','','','','VG1->VG1_CODGAR',''})
Aadd(aSXB,{'VG1','6','01','01','','','','VG1->VG1_CODMAR==M->VGA_CODMAR',''})
Aadd(aSXB,{'VO1VGA','1','01','DB','Ordem de Servico','Datos Vehic.p/Taller','Service Order','VO1',''})
Aadd(aSXB,{'VO1VGA','2','01','10','Ordem de Servico','Chasis Interno','Service Order','',''})
Aadd(aSXB,{'VO1VGA','4','01','01','Marca','Chas.Intern.y Normal','Trademark','VO1_CODMAR',''})
Aadd(aSXB,{'VO1VGA','4','01','02','Ordem de Servico','Chasis del Vehiculo','Service Order','VO1_NUMOSV',''})
Aadd(aSXB,{'VO1VGA','5','01','','','','','VO1->VO1_NUMOSV',''})
Aadd(aSXB,{'VO1VGA','7','01','','','','','xFilial("VO1")+M->VGA_CODMAR',''})
Aadd(aSXB,{'VO1VGA','7','02','','','','','xFilial("VO1")+M->VGA_CODMAR+REPL("9",LEN(M->VGA_NUMOSV))',''})
Aadd(aSXB,{'XE1','1','01','DB','Marca','Marca','Trademark','VE1',''})
Aadd(aSXB,{'XE1','2','01','01','Codigo Marca','Codigo Marca','Trademark Code','',''})
Aadd(aSXB,{'XE1','4','01','01','Codigo','Codigo','Code','VE1_CODMAR',''})
Aadd(aSXB,{'XE1','4','01','02','Descricao','Descripcion','Description','VE1_DESMAR',''})
Aadd(aSXB,{'XE1','5','01','','','','','VE1->VE1_CODMAR',''})
Aadd(aSXB,{'XE1','6','01','01','','','','(VE1->VE1_CODMAR == FG_MARCA("FORD",,.F.)) .or. (VE1->VE1_CODMAR == FG_MARCA("VOLKS",,.F.))',''})
Aadd(aSXB,{'V17','1','01','DB','Cadastro de Veiculos','Cadastro de Veiculos','Cadastro de Veiculos','VV1',''})
Aadd(aSXB,{'V17','2','01','01','Chassi Int','Chasis Int','Int Chassis','',''})
Aadd(aSXB,{'V17','2','02','02','Chassi','Chasis','Chassis','',''})
Aadd(aSXB,{'V17','2','03','10','Chassi Reduzido','','Chassi Reduzido','',''})
Aadd(aSXB,{'V17','4','01','01','Chassi Int','Chasis Int','Int Chassis','VV1_CHAINT',''})
Aadd(aSXB,{'V17','4','01','02','Chassi','Chasis','Chassis','VV1_CHASSI',''})
Aadd(aSXB,{'V17','4','01','03','Marca','Marca','Brand','VV1_CODMAR',''})
Aadd(aSXB,{'V17','4','01','04','Mod Veiculo','Mod Vehiculo','Vehic.Model','VV1_MODVEI',''})
Aadd(aSXB,{'V17','4','02','01','Chassi','Chasis','Chassis','VV1_CHASSI',''})
Aadd(aSXB,{'V17','4','02','02','Chassi Int','Chasis Int','Int Chassis','VV1_CHAINT',''})
Aadd(aSXB,{'V17','4','02','03','Marca','Marca','Brand','VV1_CODMAR',''})
Aadd(aSXB,{'V17','4','02','04','Mod Veiculo','Mod Vehiculo','Vehic.Model','VV1_MODVEI',''})
Aadd(aSXB,{'V17','4','03','01','Chassi','Chasis','Chassis','VV1_CHASSI',''})
Aadd(aSXB,{'V17','4','03','02','Chassi Int','Chasis Int','Int Chassis','VV1_CHAINT',''})
Aadd(aSXB,{'V17','4','03','03','Marca','Marca','Brand','VV1_CODMAR',''})
Aadd(aSXB,{'V17','4','03','04','Mod Veiculo','Mod Vehiculo','Vehic.Model','VV1_MODVEI',''})
Aadd(aSXB,{'V17','5','01','','','','','VV1->VV1_CHAINT',''})
Aadd(aSXB,{'E03','1','01','DB','Grupo de Itens','Grupo de Itemes','Item Group','SBM',''})
Aadd(aSXB,{'E03','2','01','01','Item','Item','Item','',''})
Aadd(aSXB,{'E03','4','01','01','Item','Item','Item','BM_GRUPO',''})
Aadd(aSXB,{'E03','4','01','02','Descricao','Descripcion','Description','BM_DESC',''})
Aadd(aSXB,{'E03','4','01','03','Marca','Marca','Trademark','BM_CODMAR',''})
Aadd(aSXB,{'E03','5','01','','','','','SBM->BM_GRUPO',''})
Aadd(aSXB,{'E03','6','01','01','','','','SBM->BM_CODMAR == M->VGA_CODMAR',''})
Aadd(aSXB,{'VG0','1','01','DB','Defeitos','Defectos','Malfunction','VG0',''})
Aadd(aSXB,{'VG0','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'VG0','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'VG0','4','01','01','Codigo do Defeito','Codigo del Defecto','Malfunction Code','VG0_CODDEF',''})
Aadd(aSXB,{'VG0','4','01','02','Descricao','Descripcion','Description','VG0_DESDEF',''})
Aadd(aSXB,{'VG0','5','01','','','','','VG0->VG0_CODDEF',''})
Aadd(aSXB,{'VG0','6','01','01','','','','VG0->VG0_CODMAR==M->VGA_CODMAR',''})





dbSelectArea("SXB")
dbSetOrder(1)
if DbSeek(Left("B21"+SPACE(6),6))
	While !Eof() .and. Alltrim(SXB->XB_ALIAS) == "B21"
		reclock("SXB",.f.,.t.)
		dbdelete()
		msunlock()
	dbSkip()
	EndDo
EndIf

dbSelectArea("SXB")
dbSetOrder(1)
For ni:= 1 To Len(aSXB)
	DbSeek(Left(aSXB[ni,1]+SPACE(6),6)+aSXB[ni,2]+aSXB[ni,3]+Left(aSXB[ni,4]+SPACE(2),2))
	RecLock("SXB",!Found())
	For nj:=1 To Len(aSXB[ni])
		If ( FieldPos(aEstrSXB[nj])>0 .and. aSXB[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSXB[nj]),aSXB[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni
Return
              /*/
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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

aHelpPor :=	{"Informe a identificação do ","Romaneio"}
aHelpSpa :=	{"Informe a identificação do ","Romaneio"}
aHelpEng :=	{"Informe a identificação do ","Romaneio"}
PutHelp("PVGA_ROMANE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a data do Lançamento"}
aHelpSpa :=	{"Informe a data do Lançamento"}
aHelpEng :=	{"Informe a data do Lançamento"}
PutHelp("PVGA_DATLAN",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Código do DN (Distribuidor ","Nacional) que executa o serviço da","garantia"}
aHelpSpa :=	{"Informe o Código do DN (Distribuidor ","Nacional) que executa o serviço da","garantia"}
aHelpEng :=	{"Informe o Código do DN (Distribuidor ","Nacional) que executa o serviço da","garantia"}
PutHelp("PVGA_DNEXEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o numero de identificação do ","Lançamento"}
aHelpSpa :=	{"Informe o numero de identificação do ","Lançamento"}
aHelpEng :=	{"Informe o numero de identificação do ","Lançamento"}
PutHelp("PVG5_LANCRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Informe a data do retorno"}
aHelpSpa := {"Informe a data do retorno"}
aHelpEng := {"Informe a data do retorno"}
PutHelp("PVG5_DATRET",aHelpPor,aHelpEng,aHelpSpa,.T.)
  
aHelpPor :=	{"Informe a data do crédito"}
aHelpSpa := {"Informe a data do crédito"}
aHelpEng := {"Informe a data do crédito"}
PutHelp("PVG5_DATCRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Informe a quantidade recall"}
aHelpSpa :=	{"Informe a quantidade recall"}
aHelpEng :=	{"Informe a quantidade recall"}
PutHelp("PVG5_QTDREC",aHelpPor,aHelpEng,aHelpSpa,.T.)
 
aHelpPor :=	{"Informe o numero da Nota Fiscal de ","Entrada"}
aHelpSpa :=	{"Informe o numero da Nota Fiscal de ","Entrada"}
aHelpEng :=	{"Informe o numero da Nota Fiscal de ","Entrada"}
PutHelp("PVG5_NFIENT",aHelpPor,aHelpEng,aHelpSpa,.T.)
  
aHelpPor :=	{"Informe a série da Nota Fiscal de ","Entrada"}
aHelpSpa :=	{"Informe a série da Nota Fiscal de ","Entrada"}
aHelpEng :=	{"Informe a série da Nota Fiscal de ","Entrada"}
PutHelp("PVG5_SERENT",aHelpPor,aHelpEng,aHelpSpa,.T.)
  
aHelpPor :=	{"Informe o Grupo de Inconveniente"}
aHelpSpa :=	{"Informe o Grupo de Inconveniente"}
aHelpEng :=	{"Informe o Grupo de Inconveniente"}
PutHelp("PVG5_GRUINC",aHelpPor,aHelpEng,aHelpSpa,.T.)
    
aHelpPor :=	{"Informe o código do Inconveniente"}
aHelpSpa :=	{"Informe o código do Inconveniente"}
aHelpEng :=	{"Informe o código do Inconveniente"}
PutHelp("PVG5_CODINC",aHelpPor,aHelpEng,aHelpSpa,.T.)
     
aHelpPor :=	{"Informe se envia o item"}
aHelpSpa :=	{"Informe se envia o item"}
aHelpEng :=	{"Informe se envia o item"}
PutHelp("PVG5_ENVGAR",aHelpPor,aHelpEng,aHelpSpa,.T.)
       
aHelpPor :=	{"Informe o tempo padrão para o reparo"}
aHelpSpa := {"Informe o tempo padrão para o reparo"}
aHelpEng :=	{"Informe o tempo padrão para o reparo"}
PutHelp("PVGA_TEMPAD",aHelpPor,aHelpEng,aHelpSpa,.T.)
  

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
