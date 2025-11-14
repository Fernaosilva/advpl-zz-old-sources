#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_OBRIGATR "Á€"
#DEFINE X3_RESER "şÀ"
#DEFINE X3_RESER_NUMERICO "øÇ"
#DEFINE X3_RES	"€€"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Updofi69  ³ Autor ³ Luis Delorme          ³ Data ³ 28/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Update PL 8.15 - VIAMAR Descontos e promocoes.             ³±±
±±³          ³ Cria os campos no VEN/VEN e um no VS3. Altera os indices   ³±±
±±³          ³ das tabelas e cria os parametros MV_FORMALU e MV_MARMIN    ³±±
±±³          ³ SX3 (VS3/VS7/VEM/VEN) - Helps                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Veiculos                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Updofi69() 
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
			IncProc("Analisando Dicionario de Arquivos...")
			OFIAtuSX2()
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
			OFIAtuSIX()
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
/*/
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

Aadd(aSX2,{'VPE','','','Inventario de Estoque','','',                                     '','E',0,'','',                                        'N',14,''})
Aadd(aSX2,{'VPF','','','Itens do Inventario','','',                                       '','E',0,'','',                                        'N',14,''})
Aadd(aSX2,{'VPG','','','Itens Divergentes do Inventario','','',                           '','E',0,'','',                                        'N',14,''})
AADD(aSX2,{"VZN",'','',"Tipo de Negocio","Tipo de Negocio","Tipo de Negocio"             ,'',"E",0,"","VZN_FILIAL+VZN_TIPO",                     'N',14,''})
AADD(aSX2,{"VZO",'','',"Negocios do Cliente","Negocios do Cliente","Negocios do Cliente" ,'',"E",0,"","VZO_FILIAL+VZO_TIPO+VZO_CLIENT+VZO_LOJA",'N',14,''})
Aadd(aSX2,{'VPE','','','Inventario de Estoque','','',                                     '','E',0,'','',                                        'N',14,''})
Aadd(aSX2,{'VPF','','','Itens do Inventario','','',                                       '','E',0,'','',                                        'N',14,''})
Aadd(aSX2,{'VPG','','','Itens Divergentes do Inventario','','',                           '','E',0,'','',                                        'N',14,''})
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
			IncProc("Atualizando Dicionario de Arquivos...") 
		EndIf
	EndIf
Next i

Return cTexto

/*/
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
/*/
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  :=1
Local cUsa := ""                                 
Local cRes := ""                                 

DbSelectArea("SX3") //COLOCAR COMO OBRIGATORIO 							  	 
SX3->(DbSetOrder(2))	                               
If DbSeek('VE6_INDREG')                            
	cUsa := SX3->X3_USADO 
	cRes := SX3->X3_RESERV                       
EndIf                                              
//
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'     ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//
//Aadd(aSX3,{/*X3_ARQUIVO*/,/*X3_ORDEM'*/,/*X3_CAMPO'*/,/*X3_TIPO'*/,/*X3_TAMANHO'*/,/*X3_DECIMAL'*/,/*X3_TITULO'*/,/*X3_TITSPA'*/,/*X3_TITENG'*/,/*X3_DESCRIC'*/,/*X3_DESCSPA'*/,/*X3_DESCENG'*/,/*X3_PICTURE'*/,/*X3_VALID'*/,/*X3_USADO'*/,/*X3_RELACAO'*/,/*X3_F3'*/,/*X3_NIVEL'*/,/*X3_RESERV'*/,/*X3_CHECK'*/,/*X3_TRIGGER'*/,/*X3_PROPRI'*/,/*X3_BROWSE'*/,/*X3_VISUAL'*/,/*X3_CONTEXT'*/,/*X3_OBRIGAT'*/,/*X3_VLDUSER'*/,/*X3_CBOX'*/,/*X3_CBOXSPA'*/,/*X3_CBOXENG'*/,/*X3_PICTVAR'*/,/*X3_WHEN'*/,/*X3_INIBRW'*/,/*X3_GRPSXG'*/,/*X3_FOLDER'*/,/*X3_PYME'*/,/*X3_CONDSQL'*/,/*X3_CHKSQL'*/,/*X3_IDXSRV'*/,/*X3_ORTOGRA'*/,/*X3_IDXFLD'*/,/*X3_TELA'})
Aadd(aSX3,{'VAI','37','VAI_ALTPAR','C',1,0,'Alt.Parcelas','Alt.Parcelas','Alt.Parcelas','Altera Parcelas de Pgto','Altera Parcelas de Pgto','Altera Parcelas de Pgto','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao;1=Sim',,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAI','38','VAI_FATBAL','C',1,0,'Fat.Balcao','Fat.Balcao','Fat.Balcao','Fatura Venda Balcao?','Fatura Venda Balcao?','Fatura Venda Balcao?','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao;1=Sim',,,,,,,'2','S',,,'N','N','N',})
Aadd(aSX3,{'VAI','39','VAI_FASORC','C',10,0,'Fases Orc.','Fases Orc.','Fases Orc.','Fases visiveis orc.?','Fases visiveis orc.?','Fases visiveis orc.?','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,'2','S',,,'N','N','N',})
Aadd(aSX3,{'VAI','40','VAI_TIPTEC','C',1,0,'Tipo Tecnico','Tipo Tecnico','Tipo Tecnico','Tipo de Tecnico','Tipo de Tecnico','Tipo de Tecnico','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,'1=Diretor;2=Gerente;3=Supervisor;4=Vendedor;5=Faturista',,,,,,,,,,,'N','N','N',})
Aadd(aSX3,{'VAI','41','VAI_MVFASE','C',1,0,'Par.de Fase','Par.de Fase','Par.de Fase','Parametro de Fases','Parametro de Fases','Parametro de Fases','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,'2','S',,,'N','N','N',})
Aadd(aSX3,{'VAI',,'VAI_TIPVEN',,,,,,,,,,,'Vazio() .or. Pertence("0123")',,,,,,,,,,,,,,'0=Consultor Tecnico;1=Vend.Varejo;2=Vend.Atacado;3=Vend.Varejo/Atac.'})
Aadd(aSX3,{'VS1','18','VS1_CODVE2','C',6,0,'Vendedor 2','Vendedor 2','Sales Repr.','Codigo do Vendedor 2','Codigo de Vendedor 2','Sales Represent.Code 2','@!','FG_Seek("SA3","M->VS1_CODVE2",1,.f.,"VS1_NOMVE2","A3_NOME")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SA3',1,Chr(132)+Chr(128),,,,'N','A',,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VS1','19','VS1_NOMVE2','C',15,0,'Nome Vended','Nomb.Vended.','Sl.Repr.Name','Nome do Vendedor','Nombre de Vendedor','Sales Representative Name','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("SA3",1,xFilial("SA3")+M->VS1_CODVE2,"A3_NOME")',,1,Chr(132)+Chr(128),,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','20','VS1_CODVE3','C',6,0,'Vendedor 3','Vendedor 3','Sales Repr.','Codigo do Vendedor 3','Codigo de Vendedor 3','Sales Represent.Code 3','@!','FG_Seek("SA3","M->VS1_CODVE3",1,.f.,"VS1_NOMVE3","A3_NOME")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SA3',1,Chr(132)+Chr(128),,,,'N','A',,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VS1','21','VS1_NOMVE3','C',15,0,'Nome Vended','Nomb.Vended.','Sl.Repr.Name','Nome do Vendedor','Nombre de Vendedor','Sales Representative Name','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("SA3",1,xFilial("SA3")+M->VS1_CODVE3,"A3_NOME")',,1,Chr(132)+Chr(128),,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','22','VS1_CODVE4','C',6,0,'Vendedor 4','Vendedor 4','Sales Repr.','Codigo do Vendedor 4','Codigo de Vendedor 4','Sales Represent.Code 4','@!','FG_Seek("SA3","M->VS1_CODVE4",1,.f.,"VS1_NOMVE4","A3_NOME")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SA3',1,Chr(132)+Chr(128),,,,'N','A',,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VS1','23','VS1_NOMVE4','C',15,0,'Nome Vended','Nomb.Vended.','Sl.Repr.Name','Nome do Vendedor','Nombre de Vendedor','Sales Representative Name','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("SA3",1,xFilial("SA3")+M->VS1_CODVE4,"A3_NOME")',,1,Chr(132)+Chr(128),,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','24','VS1_CODVE5','C',6,0,'Vendedor 5','Vendedor 5','Sales Repr.','Codigo do Vendedor 5','Codigo de Vendedor 5','Sales Represent.Code 5','@!','FG_Seek("SA3","M->VS1_CODVE5",1,.f.,"VS1_NOMVE5","A3_NOME")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SA3',1,Chr(132)+Chr(128),,,,'N','A',,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VS1','25','VS1_NOMVE5','C',15,0,'Nome Vended','Nomb.Vended.','Sl.Repr.Name','Nome do Vendedor','Nombre de Vendedor','Sales Representative Name','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("SA3",1,xFilial("SA3")+M->VS1_CODVE5,"A3_NOME")',,1,Chr(132)+Chr(128),,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','90','VS1_CARTEI','C',1,0,'Carteira','Carteira','Carteira','Carteira','Carteira','Carteira','@!','Vazio() .Or. ExistCpo("SX5","07"+M->VS1_CARTEI)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'07',0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS1','91','VS1_TRANSP','C',6,0,'Transport.','Transport.','Transport.','Codigo da transportadora','Codigo da transportadora','Codigo da transportadora','@!','Vazio() .or. ExistCpo("SA4")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SA4',0,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS1','92','VS1_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(128)+Chr(128),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS1','93','VS1_MENNOT','C',60,0,'Mens.p/ Nota','Mens.p.Fact.','NF Message','Mensagem para Nota Fiscal','Mensaje para la Factura','Message for Invoice','@S45','texto().Or.Vazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(134)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','94','VS1_MENPAD','C',3,0,'Mens. Padrao','Mens.Estand.','Std Message','Mensagem Padrao 1','Mensaje Estandar 1','Standard Message 1','@!','Vazio().Or.ExistCpo("SM4")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'SM4',1,Chr(134)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','95','VS1_MVFASE','C',1,0,'Par.de Fase','Par.de Fase','Par.de Fase','Parametro de Fases','Parametro de Fases','Parametro de Fases','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VS1','96','VS1_CFNF'  ,'C',1,0,'Cupom/Nota','Cupom/Nota','Cupom/Nota','Cupom/Nota','TCupom/Nota','Cupom/Nota','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'IIF(Substr(GetMv("MV_LOJAVEI",,"NNNNNNFFF"),4,1)=="C","2","1")',,0,Chr(254)+Chr(65),,,,'N','A','R',,,'1=Nota Fiscal;2=Cupom Fiscal',,,,,,,,,,,'N','N','N',})
Aadd(aSX3,{'VS1','97','VS1_TIPCLI','C',1,0,'Tipo Cliente','Tipo Cliente','Tipo Cliente','Tipo Cliente','Tipo Cliente','Tipo Cliente','@!','OX001VLDENC()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,'pertence("FLRSX")','F=Cons.Final;L=Produtor Rural;R=Revendedor;S=Solidario;X=Exportacao',,,,,,,,,,,'N','N','N',})
Aadd(aSX3,{'VS1','98','VS1_TIPTSV','C',4,0,'TT Servicos','TT Servicos','TT Servicos','Tipo de Tempo para Servicos','Tipo de Tempo para Servicos','Tipo de Tempo para Servicos','@!','FS_TIPTEM100()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'VOI',1,Chr(146)+Chr(65),,,,'N',,,,,,,,,'M->VS1_TIPORC == "2"',,,,'S',,,'N','N',,})
Aadd(aSX3,{'VS1',,'VS1_TIPORC',,,,,,,,,,,'Pertence("12").AND.IIF(FUNNAME()=="OFIXA011",OX001TPTPO() .AND. OX001VLDENC(),OM110TPTPO())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_GETKEY',,,,,,,,,,,'FS_GETCHA().and.FS_VALINTE()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_CLIFAT',,,,,,,,,,,'EMPTY(M->VS1_CLIFAT) .or. IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),FS_PREFAT() .and. FS_VALINTE())',,,,,,,,,,,,,'IF(FUNNAME()=="OFIXA011",.T.,FG_CKCLINI(M->VS1_CLIFAT+M->VS1_LOJA,.t.))',,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_LOJA'  ,,,,,,,,,,,'EMPTY(M->VS1_LOJA) .or. IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),FS_PREFAT() .and. FS_VALINTE())',,,,,,,,,,,,,'IF(FUNNAME()=="OFIXA011",.T.,FG_CKCLINI(M->VS1_CLIFAT+M->VS1_LOJA,.t.))',,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_TIPVEN',,,,,,,,,,,'IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),.T.)',,'IIF(FUNNAME()=="OFIXA011",OX001PRETIP(),"")'})
Aadd(aSX3,{'VS1',/*X3_ORDEM'*/,'VS1_NCLIFT',/*X3_TIPO'*/,/*X3_TAMANHO'*/,/*X3_DECIMAL'*/,/*X3_TITULO'*/,/*X3_TITSPA'*/,/*X3_TITENG'*/,/*X3_DESCRIC'*/,/*X3_DESCSPA'*/,/*X3_DESCENG'*/,/*X3_PICTURE'*/,/*X3_VALID'*/,/*X3_USADO'*/,/*X3_RELACAO'*/,/*X3_F3'*/,/*X3_NIVEL'*/,/*X3_RESERV'*/,/*X3_CHECK'*/,/*X3_TRIGGER'*/,/*X3_PROPRI'*/,/*X3_BROWSE'*/,' ',' ',/*X3_OBRIGAT'*/,/*X3_VLDUSER'*/,/*X3_CBOX'*/,/*X3_CBOXSPA'*/,/*X3_CBOXENG'*/,/*X3_PICTVAR'*/,'!(FUNNAME()=="OFIXA011")',/*X3_INIBRW'*/,/*X3_GRPSXG'*/,/*X3_FOLDER'*/,/*X3_PYME'*/,/*X3_CONDSQL'*/,/*X3_CHKSQL'*/,/*X3_IDXSRV'*/,/*X3_ORTOGRA'*/,/*X3_IDXFLD'*/,/*X3_TELA'*/})
Aadd(aSX3,{'VS1',,'VS1_CHASSI',,,,,,,,,,,,,'if(!Inclui ,POSICIONE("VV1",1,xFilial("VV1")+VS1->VS1_CHAINT,"VV1_CHASSI"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_CODVEN',,,,,,,,,,,'FG_Seek("SA3","M->VS1_CODVEN",1,.f.,"VS1_NOMVEN","A3_NOME")',,'Posicione("SA3",7,xFilial("SA3")+__cUserID,"A3_COD")','SA3',,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_NOMVEN',,,,,,,,,,,,,'Posicione("SA3",1,xFilial("SA3")+M->VS1_CODVEN,"A3_NOME")',,,,,,,,,,,,,,,,,'Posicione("SA3",7,xFilial("SA3")+__cUserID,"A3_NOME")',,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_FORPAG',,,,,,,,,,,'Vazio() .or. FG_Seek("SE4","M->VS1_FORPAG",1,.f.,"VS1_DESFPG","E4_DESCRI").and.FS_MUDAFPG(1).and.FS_VALINTE().and.ox001vldenc()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_CENCUS',,,,,,,,,,,'Vazio().or.FG_Valida(Nil,"CTTT1M->VS1_CENCUS*","M->VS1_DESCCC:=CTT->CTT_DESC01")',,,'VI3',,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_CODBCO',,,,,,,,,,,,,,'A62',,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_PLAVEI',,,,,,,,,,,,,'if(!Inclui ,POSICIONE("VV1",1,xFilial("VV1")+VS1->VS1_CHAINT,"VV1_PLAVEI"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_DESACE',,,,,,,,,,,'MaFisRef("NF_DESPESA","VS100",M->VS1_DESACE).and.FS_CALCVAL("N",.F.).and.IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_VALFRE',,,,,,,,,,,'FS_CALCVAL("N",.F.).and.IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_PERDES',,,,,,,,,,,'FS_TOTPEC().and.OX001VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_VALSEG',,,,,,,,,,,'FS_CALCVAL("N",.F.).and.IIF(FUNNAME()=="OFIXA011",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS3','40','VS3_QTDINI','N',8,2,'Qtd.Inicial','Qtd.Inicial','Qtd.Inicial','Quantidade Inicial','Quantidade Inicial','Quantidade Inicial','@E 99999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,'U','N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','41','VS3_QTDCON','N',8,0,'Qtd.Conferid','Qtd.Conferid','Qtd.Conferid','Quantidade Conferida','Quantidade Conferida','Quantidade Conferida','@E999,999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,'U','N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','42','VS3_OPER','C',2,0,'Tip Operacao','Tip Operacao','Tip Operacao','Tipo de Operacao','Tipo de Operacao','Tipo de Operacao','@!','Existcpo("SX5","DJ"+M->VS3_OPER)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'DJ',1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','43','VS3_BASPIS','N',14,2,'Base PIS','Base PIS','Base PIS','Base PIS','Base PIS','Base PIS','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','44','VS3_BASCOF','N',14,2,'Base COFINS','Base COFINS','Base COFINS','Base COFINS','Base COFINS','Base COFINS','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','45','VS3_VALPIS','N',14,2,'Valor PIS','Valor PIS','Valor PIS','Valor PIS','Valor PIS','Valor PIS','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','46','VS3_VALCOF','N',14,2,'Valor COFINS','Valor COFINS','Valor COFINS','Valor COFINS','Valor COFINS','Valor COFINS','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','47','VS3_ALQPIS','N',14,2,'Aliq. PIS','Aliq. PIS','Aliq. PIS','Aliq. PIS','Aliq. PIS','Aliq. PIS','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3','48','VS3_ALQCOF','N',14,2,'Aliq.Cofins','Aliq.Cofins','Aliq.Cofins','Aliq.Cofins','Aliq.Cofins','Aliq.Cofins','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS3',,'VS3_CODITE',,,,,,,,,,,'OFIOA520C() .AND. (FG_POSSB1("M->VS3_CODITE","SB1->B1_CODITE","M->VS3_GRUITE")).and.FS_BATUGRP().and.FS_VERPEC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS3','49','VS3_MARLUC','N',7,2,'Marg.Lucro','Marg.Lucro','Marg.Lucro','Margem de Lucro','Margem de Lucro','Margem de Lucro','@E 9999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS3','12','VS3_SITTRI','C',3,0,'Sit.Trib.','Sit.Trib.','Sit.Trib.','Situação Tributaria','Situação Tributaria','Situação Tributaria','@!',' ',X3_USADO_EMUSO,,'S0',1,X3_RESER,,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe a situacao tributaria da peca."}
	aHelpSpa :=	{"Informe a situacao tributaria da peca."}
	aHelpEng :=	{"Informe a situacao tributaria da peca."}
	PutHelp("PVS3_SITTRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VS4',,'VS4_CODSER',,,,,,,,,,,'FG_Seek("VO6","FG_MARSRV(VV1->VV1_CODMAR)+M->VS4_CODSER",2,.f.,"VS4_DESSER","VO6_DESSER").AND.FS_PRECPO("S").And.FG_CHEREV()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS4','15','VS4_CODSEC','C',3,0,'Secao Ofi','Seccion T','Works.Sec','Secao da','Seccion d','Workshop','@!','FG_Seek("VOD","M->VS4_CODSEC",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOD',1,Chr(130)+Chr(65),,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VS7','16','VS7_MARLUC','N',7,2,'Marg.Lucro','Marg.Lucro','Marg.Lucro','Margem de Lucro','Margem de Lucro','Margem de Lucro','@E 9999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS7','17','VS7_MARPER','N',7,2,'Marg.Perm.','Marg.Perm.','Marg.Perm.','Margem Permitida','Margem Permitida','Margem Permitida','@E 9999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS7','18','VS7_QTDITE','N',8,2,'Quant.Sol.','Quant.Sol.','Quant.Sol.','Quant. Solicitada','Quant. Solicitada','Quant. Solicitada','@E 99999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VS7',,'VS7_DESPER',,,,,,,,,,'@E 999.999'})
Aadd(aSX3,{'VS7',,'VS7_DESDES',,,,,,,,,,'@E 999.999'})
Aadd(aSX3,{'VEM','01','VEM_CODMAR',,,,,,,,,,,,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,,Chr(254)+Chr(65)})
Aadd(aSX3,{'VEM','02','VEM_DESMAR'})
Aadd(aSX3,{'VEM','03','VEM_CENCUS',,,,,,,,,,,'vazio().or.ctb105cc().and.FG_SEEK("CTT","M->VEM_CENCUS",1,.f.,"VEM_DESCCC","CTT_DESC01")',,,'VI3'})
Aadd(aSX3,{'VEM','04','VEM_DESCCC',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'POSICIONE("CTT",1,XFILIAL("CTT")+VEM->VEM_CENCUS,"CTT_DESC01")'})
Aadd(aSX3,{'VEM',,'VEM_ORDPRI',,5})
Aadd(aSX3,{'VEM','08','VEM_CODCLI','C',6,0,'Cliente','Cliente','Cliente','Codigo Cliente','Codigo Cliente','Codigo Cliente','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VSA',0,Chr(254)+Chr(65),,,,'N','A',,,,,,,,,,,,,,,'S','N','N',})
Aadd(aSX3,{'VEM','09','VEM_LOJA','C',2,0,'Loja','Loja','Loja','Loja','Loja','Loja','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A',,,,,,,,,,,,,,,'S','N','N',})
Aadd(aSX3,{'VEM','10','VEM_NOMCLI','C',40,0,'Nome Cliente','Nome Cliente','Nome Cliente','Nome do Cliente','Nome do Cliente','Nome do Cliente','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'S','A','V',})
Aadd(aSX3,{'VEM','11','VEM_TIPVEN','C',1,0,'Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,0,Chr(254)+Chr(65),,,,'N','A',,,,'1=Varejo;2=Atacado;T=Todos','1=Varejo;2=Atacado;T=Todos','1=Varejo;2=Atacado;T=Todos',,,,,,,,,'S','N','N',})
Aadd(aSX3,{'VEM','12','VEM_TIPNEG','C',6,0,'Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','@!','ExistCpo("VZN")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,"VZN",0,Chr(254)+Chr(65),,,,'N','A',,,,,,,,,,,,,,,'S','N','N',})
Aadd(aSX3,{'VEN',,'VEN_GRUKIT',,,,,,,,,,,,,,'VEHA'})
Aadd(aSX3,{'VEN',,'VEN_CODKIT',,,,,,,,,,,,,,'VEHB'})
Aadd(aSX3,{'VEN','22','VEN_MARMIN','N',7,2,'%Margem Min.','%Margem Min.','%Margem Min.','Margem de Lucro Minima','Margem de Lucro Minima','Margem de Lucro Minima','9999.99',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VEN','24','VEN_CODCLI','C',6,0,'Cliente','Cliente','Cliente','Cliente','Cliente','Cliente','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEN','25','VEN_LOJA','C',2,0,'Loja','Loja','Loja','Loja','Loja','Loja','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEN','26','VEN_TIPVEN','C',1,0,'Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','Tipo Venda','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEN','27','VEN_FORMUL','C',6,0,'Formula ML','Formula ML','Formula ML','Formula Margem de Lucro','Formula Margem de Lucro','Formula Margem de Lucro','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VEG',0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VEN','28','VEN_TIPNEG','C',6,0,'Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','Grupo Cliente','@!','ExistCpo("VZN")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,"VZN",0,Chr(254)+Chr(65),,,,'N','A',,,,,,,,,,,,,,,'S','N','N',})
Aadd(aSX3,{'VZN','01','VZN_FILIAL','C',2,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RES,,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VZN','02','VZN_TIPO','C',6,0,'Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','@!','ExistChav("VZN")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe o codigo do tipo","de negocio."}
	aHelpSpa :=	{"Informe o codigo do tipo","de negocio."}
	aHelpEng :=	{"Informe o codigo do tipo","de negocio."}
	PutHelp("PVZN_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VZN','03','VZN_DESCRI','C',40,0,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe o local (patio) para estocagem","de veiculos."}
	aHelpSpa :=	{"Informe o local (patio) para estocagem","de veiculos."}
	aHelpEng :=	{"Informe o local (patio) para estocagem","de veiculos."}
	PutHelp("PVZL_LOCAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VZO','01','VZO_FILIAL','C',2,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RES,,,,'N','A','R','  ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VZO','02','VZO_CLIENT','C',6,0,'Cliente','Cliente','Cliente','Cliente','Cliente','Cliente','@!','ExistCpo("SA1",M->VZO_CLIENT)',X3_USADO_EMUSO,,'VSA',1,X3_OBRIGATR,,,,'S','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe o codigo do cliente.",""}
	aHelpSpa :=	{"Informe o codigo do cliente.",""}
	aHelpEng :=	{"Informe o codigo do cliente.",""}
	PutHelp("PVZO_CLIENT",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VZO','03','VZO_LOJA','C',2,0,'Loja','Loja','Loja','Loja','Loja','Loja','@!','ExistCpo("SA1",M->VZO_CLIENT+M->VZO_LOJA)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe a loja do cliente.",""}
	aHelpSpa :=	{"Informe a loja do cliente.",""}
	aHelpEng :=	{"Informe a loja do cliente.",""}
	PutHelp("PVZO_LOJA",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VZO','04','VZO_NOME','C',30,0,'Nome','Nome','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,'IIF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+VZO->(VZO_CLIENT+VZO_LOJA),"A1_NOME"),"")',,1,X3_RESER,,,,'S','V','V','  ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VZO','05','VZO_TIPO','C',6,0,'Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','Tipo Neg.','@!','ExistCpo("VZN")',X3_USADO_EMUSO,,'VZN',1,X3_OBRIGATR,,,,'S','A','R','  ',,,,,,,,,,,,,,'N','N',})
	aHelpPor :=	{"Informe o codigo do tipo","de negocio."}
	aHelpSpa :=	{"Informe o codigo do tipo","de negocio."}
	aHelpEng :=	{"Informe o codigo do tipo","de negocio."}
	PutHelp("PVZN_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VZO','06','VZO_DESCRI','C',40,0,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!',,X3_USADO_EMUSO,'IIF(!INCLUI,POSICIONE("VZN",1,XFILIAL("VZN")+VZO->VZO_TIPO,"VZN_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V','  ',,,,,,,,,,,,,,'N','N',})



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

Aadd(aSIX,{'VEM','1','VEM_FILIAL+VEM_CODMAR+VEM_CENCUS+VEM_TIPVEN+VEM_TIPNEG+VEM_CODCLI+VEM_LOJA','Marca + Cent.Receita','Marca + Cent.Ingreso','Brand + Income Cent.','S','','','S'})
Aadd(aSIX,{'VEN','1','VEN_FILIAL+VEN_CODMAR+VEN_CENCUS+VEN_TIPVEN+VEN_TIPNEG+VEN_CODCLI+VEN_LOJA+VEN_GRUITE+VEN_CODITE','Marca + Cent.Receita','Marca + Cent.Ingreso','Brand + Income Cent.','S','','','S'})
Aadd(aSIX,{'VZN','1','VZN_FILIAL+VZN_TIPO','Tp.Negoc','Tp.Negoc.','Tp.Negoc.','S','','','S'})
Aadd(aSIX,{'VZN','2','VZN_FILIAL+VZN_DESCRI','Descricao','Descricao','Descricao','S','','','S'})
Aadd(aSIX,{'VZO','1','VZO_FILIAL+VZO_CLIENT+VZO_LOJA+VZO_TIPO','Cliente+Loja+Tp.Negoc.','Cliente+Loja+Tp.Negoc.','	Cliente+Loja+Tp.Negoc.','S','','','S'})
Aadd(aSIX,{'VZO','2','VZO_FILIAL+VZO_TIPO+VZO_CLIENT+VZO_LOJA','Tp.Negoc.+Cliente+Loja','Tp.Negoc.+Cliente+Loja','Tp.Negoc.+Cliente+Loja','S','','','S'})
Aadd(aSIX,{'VPE','1','VPE_FILIAL+VPE_CODIGO','Codigo','Codigo','Code','S','','','S'})
Aadd(aSIX,{'VPE','2','VPE_FILIAL+DTOS(VPE_DATFIN)','Data Final','Fch Final','Count.Fin.Dt','S','','','S'})
Aadd(aSIX,{'VPF','1','VPF_FILIAL+VPF_ALMOX+VPF_LOCAC+VPF_GRUITE+VPF_CODITE','Armazem + Locacao + Grupo + Cod Item','Almacen + Alquiler + Grupo + Cod Item','Warehouse + Location + Group + Item code','S','','','S'})
Aadd(aSIX,{'VPF','2','VPF_FILIAL+VPF_NROREL','Nro Folh/Ite','Nº Plani/Ite','Pag/It. Nbr.','S','','','S'})
Aadd(aSIX,{'VPF','3','VPF_FILIAL+VPF_ALMOX+VPF_LOCAC+VPF_CODITE','Armazem + Locacao + Cod Item','Almacen + Alquiler + Cod Item','Warehouse + Location + Item code','S','','','S'})
Aadd(aSIX,{'VPG','1','VPG_FILIAL+VPG_CODIGO+VPG_GRUITE+VPG_CODITE+VPG_ALMOX+VPG_LOCAC','Codigo + Grupo + Cod Item + Armazem + Locacao','Codigo + Grupo + Cod Item + Almacen + Alquiler','Code + Group + Item code + Warehouse + Location','S','','','S'})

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

/*/                                                 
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
/*/
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_FORMALU")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_FORMALU"
			SX6->X6_TIPO    := "C"
			//                 	"12345678901234567890123456789012345678901234567890"
			SX6->X6_DESCRIC := 	"Formula padrao para calculo da margem de lucro de "
			SX6->X6_DSCSPA	 := SX6->X6_DESCRIC
			SX6->X6_DSCENG	 := SX6->X6_DESCRIC
			SX6->X6_DESC1   := "pecas."
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := ""
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := ""
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME 	 := "N"
		MsUnLock()
	EndIf   
	//
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_MARMIN")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_CONTAGE"
			SX6->X6_TIPO    := "C"
			//                 	"12345678901234567890123456789012345678901234567890"
			SX6->X6_DESCRIC := 	"Margem de Lucro Minima padrao para venda de pecas."
			SX6->X6_DSCSPA	 := SX6->X6_DESCRIC 
			SX6->X6_DSCENG	 := SX6->X6_DESCRIC 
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
/*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0

aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}
   
Aadd(aSXB,{left("VZN"+space(10),len(SXB->XB_ALIAS)),"1","01","DB","Tipos de Negocio","Tipos de Negocio","Tipos de Negocio","VZN"})
Aadd(aSXB,{left("VZN"+space(10),len(SXB->XB_ALIAS)),"2","01","01","Tipos de Negocio","Tipos de Negocio" ,"Tipos de Negocio" ,""})
Aadd(aSXB,{left("VZN"+space(10),len(SXB->XB_ALIAS)),"4","01","01","Tipos de Negocio","Tipos de Negocio" ,"Tipos de Negocio" ,"VZN_TIPO"})
Aadd(aSXB,{left("VZN"+space(10),len(SXB->XB_ALIAS)),"4","01","02","Descricao","Descricao" ,"Descricao" ,"VZN_DESCRI"})
Aadd(aSXB,{left("VZN"+space(10),len(SXB->XB_ALIAS)),"5","01","  ","","","","VZN->VZN_TIPO"})
//criado
Aadd(aSXB,{'E04','1','01','DB','Grupo de Itens','Grupo de Itemes','Item Group','SBM',''})
Aadd(aSXB,{'E04','2','01','01','Item','Item','Item','',''})
Aadd(aSXB,{'E04','4','01','01','Item','Item','Item','BM_GRUPO',''})
Aadd(aSXB,{'E04','4','01','02','Descricao','Descripcion','Description','BM_DESC',''})
Aadd(aSXB,{'E04','4','01','03','Marca','Marca','Trademark','BM_CODMAR',''})
Aadd(aSXB,{'E04','5','01','','','','','SBM->BM_GRUPO',''})
Aadd(aSXB,{'E04','6','01','01','','','','SBM->BM_CODMAR == M->VG8_CODMAR',''})

Aadd(aSXB,{'OX6','1','01','DB','Tabela de Servico','Tabla de Servicio','Service Table','VO6',''})
Aadd(aSXB,{'OX6','2','01','02','Marca+Servico','Marca+Servicio','Trademark+Serv','',''})
Aadd(aSXB,{'OX6','4','01','01','Marca','Marca','Trademark','VO6_CODMAR',''})
Aadd(aSXB,{'OX6','4','01','02','Servico','Servicio','Service','VO6_CODSER',''})
Aadd(aSXB,{'OX6','4','01','03','Cod. Interno','Cod. Interno','Internal Code','VO6_SERINT',''})
Aadd(aSXB,{'OX6','5','01','','','','','VO6->VO6_CODSER',''})
Aadd(aSXB,{'OX6','7','01','01','','','','xFilial("VO6")+M->VG8_CODMAR',''})
Aadd(aSXB,{'OX6','7','02','01','','','','xFilial("VO6")+M->VG8_CODMAR',''})

Aadd(aSXB,{'VG3','1','01','DB','Reclamacoes','Reclamos','Complaints','VG3',''})
Aadd(aSXB,{'VG3','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'VG3','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'VG3','4','01','01','Codigo da Reclamacao','Codigo de Queja','Complaint Code','VG3_CODREC',''})
Aadd(aSXB,{'VG3','4','01','02','Descricao','Descripcion','Description','VG3_DESREC',''})
Aadd(aSXB,{'VG3','5','01','','','','','VG3->VG3_CODREC',''})
Aadd(aSXB,{'VG3','6','01','01','','','','VG3->VG3_CODMAR==M->VG8_CODMAR',''})

Aadd(aSXB,{'VG4','1','01','DB',"Numeracao RR's",'Numeracion RR','Complaint Rec.Numb.','VG4',''})
Aadd(aSXB,{'VG4','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'VG4','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'VG4','4','01','01','Ano da RR','Ano de RR','Complaint Rec.Year','VG4_ANONRO',''})
Aadd(aSXB,{'VG4','4','01','02','Numero da RR','Numero de RR','Complaint Record No.','VG4_NUMERO',''})
Aadd(aSXB,{'VG4','5','01','','','','','VG4->VG4_NUMERO',''})
Aadd(aSXB,{'VG4','6','01','01','','','','VG4->VG4_CODMAR==M->VG8_CODMAR',''})

Aadd(aSXB,{'XG0','1','01','DB','Defeitos','Defectos','Malfunction','VG0',''})
Aadd(aSXB,{'XG0','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'XG0','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'XG0','4','01','01','Codigo do Defeito','Codigo del Defecto','Malfunction Code','VG0_CODDEF',''})
Aadd(aSXB,{'XG0','4','01','02','Descricao','Descripcion','Description','VG0_DESDEF',''})
Aadd(aSXB,{'XG0','5','01','','','','','VG0->VG0_CODDEF',''})
Aadd(aSXB,{'XG0','6','01','01','','','','VG0->VG0_CODMAR==M->VG8_CODMAR',''})

Aadd(aSXB,{'XG1','1','01','DB','Garantias','Garantias','Warranties','VG1',''})
Aadd(aSXB,{'XG1','2','01','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'XG1','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'XG1','4','01','01','Codigo da Garantia','Codigo de Garantia','Warranty Code','VG1_CODGAR',''})
Aadd(aSXB,{'XG1','4','01','02','Descricao','Descripcion','Description','VG1_DESGAR',''})
Aadd(aSXB,{'XG1','5','01','','','','','VG1->VG1_CODGAR',''})
Aadd(aSXB,{'XG1','6','01','01','','','','VG1->VG1_CODMAR==M->VG8_CODMAR',''})
                     
Aadd(aSXB,{'V6O','1','01','DB','Tabela de Servico','Tabla de Servicio','Service Table','VO6',''})
Aadd(aSXB,{'V6O','2','01','02','Marca+Servico','Marca+Servicio','Trademark+Service','',''})
Aadd(aSXB,{'V6O','4','01','01','Marca','Marca','Brand','VO6_CODMAR',''})
Aadd(aSXB,{'V6O','4','01','02','Servico','Servicio','Service','VO6_CODSER',''})
Aadd(aSXB,{'V6O','4','01','03','Cod. Interno','Cod. Interno','Internal Code','VO6_SERINT',''})
Aadd(aSXB,{'V6O','5','01','','','','','VO6->VO6_CODSER',''})
Aadd(aSXB,{'V6O','6','01','01','','','','VO6->VO6_CODMAR==M->VG8_CODMAR.and.M->VG8_GRUSER==VO6->VO6_GRUSER',''})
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


aHelpPor :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpSpa :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpEng :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
PutHelp('PVEM_CODCLI',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indique a loja do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpSpa :=	{"Indique a loja  do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpEng :=	{"Indique a loja  do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
PutHelp('PVEM_LOJA',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
aHelpSpa :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
aHelpEng :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
PutHelp('PVEM_TIPVEN',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indica a margem minima de lucro a ","ser comparada com a formula de margem","para validacao de descontos aplicados. "}
aHelpSpa :=	{"Indica a margem minima de lucro a ","ser comparada com a formula de margem","para validacao de descontos aplicados. "}
aHelpEng :=	{"Indica a margem minima de lucro a ","ser comparada com a formula de margem","para validacao de descontos aplicados. "}
PutHelp('PVEN_MARMIN',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpSpa :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpEng :=	{"Indique o codigo do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
PutHelp('PVEN_CODCLI',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indique a loja do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpSpa :=	{"Indique a loja do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
aHelpEng :=	{"Indique a loja do cliente caso","queira definir criterios de desconto/","promocoes especiais para o cliente. "}
PutHelp('PVEN_LOJA',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
aHelpSpa :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
aHelpEng :=	{"Indica o tipo de venda que a promo-","cao/desconto sera aplicada.",""}
PutHelp('PVEN_TIPVEN',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indica o codigo da formula para","calculo da margem de lucro da peca.",""}
aHelpSpa :=	{"Indica o codigo da formula para","calculo da margem de lucro da peca.",""}
aHelpEng :=	{"Indica o codigo da formula para","calculo da margem de lucro da peca.",""}
PutHelp('PVEN_FORMUL',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Indica se o funcionario pode alterar ","as datas e valores de parcelas do Como ","Pagar do Orcamento de Pecas e Servicos. "}
aHelpSpa :=	{"Indica se o funcionario pode alterar ","as datas e valores de parcelas do Como ","Pagar do Orcamento de Pecas e Servicos. "}
aHelpEng :=	{"Indica se o funcionario pode alterar ","as datas e valores de parcelas do Como ","Pagar do Orcamento de Pecas e Servicos. "}
PutHelp("PVAI_ALTPAR",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica se o funcionario pode faturar ","Orcamentos de Pecas.",""}
aHelpSpa :=	{"Indica se o funcionario pode faturar ","Orcamentos de Pecas.",""}
aHelpEng :=	{"Indica se o funcionario pode faturar ","Orcamentos de Pecas.",""}
PutHelp("PVAI_FATBAL",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica quais fases o usuario pode ","visualizar no Orcamento de ","Pecas e Servicos"}
aHelpSpa :=	{"Indica quais fases o usuario pode ","visualizar no Orcamento de ","Pecas e Servicos"}
aHelpEng :=	{"Indica quais fases o usuario pode ","visualizar no Orcamento de ","Pecas e Servicos"}
PutHelp("PVAI_FASORC",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica a atribuicao do funcionario.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
aHelpSpa :=	{"Indica a atribuicao do funcionario.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
aHelpEng :=	{"Indica a atribuicao do funcionario.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
PutHelp("PVAI_TIPTEC",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica o tipo de vendedor.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
aHelpSpa :=	{"Indica o tipo de vendedor.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
aHelpEng :=	{"Indica o tipo de vendedor.","Utilizado para concessao de permissoes ","na realizacao de determinadas operacoes. "}
PutHelp("PVAI_TIPVEN",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica as fases que o ","vendedor pode visualizar no orçamento ","fases."}
aHelpSpa :=	{"Indica as fases que o ","vendedor pode visualizar no orçamento ","fases."}
aHelpEng :=	{"Indica as fases que o ","vendedor pode visualizar no orçamento ","fases."}
PutHelp("PVAI_FASEORC",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Preencha o codigo do segundo vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Preencha o codigo do segundo vendedor ","do Orcamento.",""}
aHelpEng :=	{"Preencha o codigo do segundo vendedor ","do Orcamento.",""}
PutHelp("PVS1_CODVE2",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica o nome do segundo vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Indica o nome do segundo vendedor ","do Orcamento.",""}
aHelpEng :=	{"Indica o nome do segundo vendedor ","do Orcamento.",""}
PutHelp("PVS1_NOMVE2",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Preencha o codigo do terceiro vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Preencha o codigo do terceiro vendedor ","do Orcamento.",""}
aHelpEng :=	{"Preencha o codigo do terceiro vendedor ","do Orcamento.",""}
PutHelp("PVS1_CODVE3",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica o nome do terceiro vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Indica o nome do terceiro vendedor ","do Orcamento.",""}
aHelpEng :=	{"Indica o nome do terceiro vendedor ","do Orcamento.",""}
PutHelp("PVS1_NOMVE3",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Preencha o codigo do quarto vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Preencha o codigo do quarto vendedor ","do Orcamento.",""}
aHelpEng :=	{"Preencha o codigo do quarto vendedor ","do Orcamento.",""}
PutHelp("PVS1_CODVE4",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica o nome do quarto vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Indica o nome do quarto vendedor ","do Orcamento.",""}
aHelpEng :=	{"Indica o nome do quarto vendedor ","do Orcamento.",""}
PutHelp("PVS1_NOMVE4",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Preencha o codigo do quinto vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Preencha o codigo do quinto vendedor ","do Orcamento.",""}
aHelpEng :=	{"Preencha o codigo do quinto vendedor ","do Orcamento.",""}
PutHelp("PVS1_CODVE5",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica o nome do quinto vendedor ","do Orcamento.",""}
aHelpSpa :=	{"Indica o nome do quinto vendedor ","do Orcamento.",""}
aHelpEng :=	{"Indica o nome do quinto vendedor ","do Orcamento.",""}
PutHelp("PVS1_NOMVE5",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica a carteira utilizada no ","Orcamento.",""}
aHelpSpa :=	{"Indica a carteira utilizada no ","Orcamento.",""}
aHelpEng :=	{"Indica a carteira utilizada no ","Orcamento.",""}
PutHelp("PVS1_CARTEI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Informe, caso haja, o codigo", "da transportadora que executara", "o frete das mercadorias."}
aHelpSpa :=	{"Informe, caso haja, o codigo", "da transportadora que executara", "o frete das mercadorias."}
aHelpEng :=	{"Informe, caso haja, o codigo", "da transportadora que executara", "o frete das mercadorias."}
PutHelp("PVS1_TRANSP",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indicador de status/fase ","do Orcamento.",""}
aHelpSpa :=	{"Indicador de status/fase ","do Orcamento.",""}
aHelpEng :=	{"Indicador de status/fase ","do Orcamento.",""}
PutHelp("PVS1_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indica qual parametro de","sequencia de fases sera utilizado","para o vendedor."}
aHelpSpa :=	{"Indica qual parametro de","sequencia de fases sera utilizado","para o vendedor."}
aHelpEng :=	{"Indica qual parametro de","sequencia de fases sera utilizado","para o vendedor."}
PutHelp("PVAI_MVFASE",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Informar a mensagem que devera","constar na nota fiscal.",""}
aHelpSpa :=	{"Informar a mensagem que devera","constar na nota fiscal.",""}
aHelpEng :=	{"Informar a mensagem que devera","constar na nota fiscal.",""}
PutHelp("PVS1_MENNOT",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Informe a mensagem padrão para","impressão na Nota Fiscal.",""}
aHelpSpa :=	{"Informe a mensagem padrão para","impressão na Nota Fiscal.",""}
aHelpEng :=	{"Informe a mensagem padrão para","impressão na Nota Fiscal.",""}
PutHelp("PVS1_MENPAD",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Quantidade Inicial da Peca","Solicitada no Orçamento.",""}
aHelpSpa :=	{"Quantidade Inicial da Peca","Solicitada no Orçamento.",""}
aHelpEng :=	{"Quantidade Inicial da Peca","Solicitada no Orçamento.",""}
PutHelp("PVS3_QTDINI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Quantidade Conferida da Peca","Solicitada no Orçamento.",""}
aHelpSpa :=	{"Quantidade Conferida da Peca","Solicitada no Orçamento.",""}
aHelpEng :=	{"Quantidade Conferida da Peca","Solicitada no Orçamento.",""}
PutHelp("PVS1_QTDCON",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Informe o tipo de operacao","para TES inteligente",""}
aHelpSpa :=	{"Informe o tipo de operacao","para TES inteligente",""}
aHelpEng :=	{"Informe o tipo de operacao","para TES inteligente",""}
PutHelp("PVS3_OPER",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Base de Calculo de PIS","",""}
aHelpSpa :=	{"Base de Calculo de PIS","",""}
aHelpEng :=	{"Base de Calculo de PIS","",""}
PutHelp("PVS3_BASPIS",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Base de Calculo de COFINS","",""}
aHelpSpa :=	{"Base de Calculo de COFINS","",""}
aHelpEng :=	{"Base de Calculo de COFINS","",""}
PutHelp("PVS3_BASCOF",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
//
aHelpPor :=	{"Valor de PIS","",""}
aHelpSpa :=	{"Valor de PIS","",""}
aHelpEng :=	{"Valor de PIS","",""}
PutHelp("PVS3_VALPIS",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Valor de COFINS","",""}
aHelpSpa :=	{"Valor de COFINS","",""}
aHelpEng :=	{"Valor de COFINS","",""}
PutHelp("PVS3_VALCOF",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Aliquota de PIS","",""}
aHelpSpa :=	{"Aliquota de PIS","",""}
aHelpEng :=	{"Aliquota de PIS","",""}
PutHelp("PVS3_ALQPIS",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Aliquota de COFINS","",""}
aHelpSpa :=	{"Aliquota de COFINS","",""}
aHelpEng :=	{"Aliquota de COFINS","",""}
PutHelp("PVS3_ALQCOF",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Indique se o orcamento ira gerar","Nota Fiscal ou Cupom Fiscal",""}
aHelpSpa :=	{"Indique se o orcamento ira gerar","Nota Fiscal ou Cupom Fiscal",""}
aHelpEng :=	{"Indique se o orcamento ira gerar","Nota Fiscal ou Cupom Fiscal",""}
PutHelp("PVS1_CFNF",aHelpPor,aHelpEng,aHelpSpa,.T.) 
//
aHelpPor :=	{"Informe o Tipo de Tempo para Servicos.","",""}
aHelpSpa :=	{"Informe o Tipo de Tempo para Servicos.","",""}
aHelpEng :=	{"Informe o Tipo de Tempo para Servicos.","",""}
PutHelp("PVS1_TIPTSV",aHelpPor,aHelpEng,aHelpSpa,.T.)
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
