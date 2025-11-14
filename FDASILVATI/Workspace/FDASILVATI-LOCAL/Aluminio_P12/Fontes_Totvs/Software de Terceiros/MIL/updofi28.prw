#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdOFI28  ³ Autor ³Luis Delorme           ³ Data ³ 09/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Patch Campos do André Aprile e BOPS 152329 e 152402        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOFI28() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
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
±±³ Uso      ³ Atualizacao OFI                                            ³±±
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
			IncProc("Analisando Dicionario de Arquivos...")
			OFIAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Perguntes...")
			OFIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			OFIAtuSX6()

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


			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx ])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				else
					DbSelectArea("SX6")
					DbSetOrder(1)
					DBSeek(xFilial("SX6")+"MV_UPDMIL ")
					RecLock("SX6",!found())
						SX6->X6_FIL     := xFilial("SX6")
						SX6->X6_VAR     := "MV_UPDMIL "
						SX6->X6_TIPO    := "C"
						SX6->X6_DESCRIC := "UPDATE MIL"
						SX6->X6_DSCSPA  := "UPDATE MIL"
						SX6->X6_DSCENG  := "UPDATE MIL"
						SX6->X6_DESC1   := ""
						SX6->X6_DSCSPA1 := ""
						SX6->X6_DSCENG1 := ""
						SX6->X6_DESC2   := ""
						SX6->X6_DSCSPA2 := ""
						SX6->X6_DSCENG2 := ""
						SX6->X6_CONTEUD := LEFT(SX6->X6_CONTEUD,12)+"OFI14"
						SX6->X6_CONTSPA := SX6->X6_CONTEUD
						SX6->X6_CONTENG := SX6->X6_CONTEUD
					MsUnLock()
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
*/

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

ProcRegua(Len(aSX2))
		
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local nj      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''

DBSelectArea("SX3")
DBSetOrder(2)
if DBSeek("VV6_CODOPC")
	reclock("SX3",.f.)
	X3_OBRIGAT 	:= " "
	X3_USADO 	:= CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)
	X3_RESERV	:= CHR(150)+CHR(128)
	msunlock()
endif
cUsado := CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)
cReserv := CHR(150)+CHR(128)

aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
Aadd(aSX3,{'VV0','D4','VV0_BASSOL','N',14 ,2,'Base Solid',,,'Base Solidario' ,,,'@E 999,999,999.99','',cUsado,,,,cReserv,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VV0','D5','VV0_VALSOL','N',14 ,2,'Valor Solid',,,'Valor Solidario' ,,,'@E 999,999,999.99','',cUsado,,,,cReserv,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VV0','D6','VV0_NATFIN','C',10 ,0,'Natureza',,,'Natureza' ,,,'@!','',cUsado,,'SED',,cReserv,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VSA','04','VSA_FINANC','C',1,,'Financeira?','Financeira?','Financeira?','Financeira?','Financeira?','Financeira?','','PERTENCE("01")',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',,CHR(254)+CHR(192),'','','U','N','A','R','','','0=Nao;1=Sim','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VSA','05','VSA_CODCLI','C',6,,'Cliente','Cliente','Cliente','Cliente','Cliente','Cliente','','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','SA1',,CHR(254)+CHR(192),'','','U','N','A','R','','','','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VSA','06','VSA_LOJA','C',2,,'Loja','Loja','Loja','Loja','Loja','Loja','','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),'','',,CHR(254)+CHR(192),'','','U','N','A','R','','','','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','01','VH6_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!S2','',CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(128)+CHR(128),'','','','N','','','','','','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','02','VH6_CODMAR','C',3,,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VH6_CODMAR",1,.f.,"VH6_DESMAR","VE1_DESMAR")',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','VE1',1,CHR(151)+CHR(128),'','','','S','','','','','','','','','','','','','S','','','S','N','N',''})
Aadd(aSX3,{'VH6','03','VH6_DESMAR','C',30,,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Trademark Description','@!S30','',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'if(!Inclui,Posicione("VE1",1,xFilial("VE1")+VH6->VH6_CODMAR,"VE1_DESMAR"),"")','',1,CHR(150)+CHR(192),'','','','N','V','V','','','','','','','','Posicione("VE1",1,xFilial("VE1")+VH6->VH6_CODMAR,"VE1_DESMAR")','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','04','VH6_CODOPE','C',3,,'Cod Assunto','Cod Asunto','Subject Code','Codigo do Assunto','Codigo de Asunto','Subject Code','@!S3','FG_STRZERO("M->VH6_CODOPE",3,.f.) .and. ExistChav("VH6",M->VH6_CODMAR+M->VH6_CODOPE,1,"EXICODOPE")',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(201),'','',1,CHR(151)+CHR(128),'','','','S','','','','','','','','','','','','','S','','','S','N','N',''})
Aadd(aSX3,{'VH6','05','VH6_DESASS','C',30,,'Descricao','Descripcion','Description','Descricao dO Assunto','Descripcion de Asunto','Subject Description','@!S30','NaoVazio()',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(151)+CHR(128),'','','','S','','','','','','','','','','','','','S','','','S','N','N',''})
Aadd(aSX3,{'VH6','06','VH6_ORIGEM','C',1,,'Origem Arq','Origen Arch','File Origin','Origem do Arquivo','Origen de Archivo','File Origin','@!','PERTENCE("12")',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(151)+CHR(128),'','','','N','','','','','1=Fabrica;2=Concessionario/Loja','1=Fabrica;2=Concesionaria/Tienda','1=Factory;2=Dealer/Unit','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','07','VH6_PERGUN','C',1,,'Selec Itens','Selec Items','Select Items','Seleciona Itens','Seleciona Items','Select items','@!S1','PERTENCE("01")',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(150)+CHR(192),'','','','N','','','','','0=Nao;1=Sim','0=No;1=Si','0=No;1=Yes','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','08','VH6_ZERARQ','C',1,,'Zera Arquivo','Inic.Archivo','Empty File','Zera o Arquivo','Deja Archivo en cero','Leave File Empty','@!S1','pertence("01")',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(151)+CHR(128),'','','','N','','','','','0=Nao;1=Sim','0=No;1=Si','0=No;1=Yes','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','09','VH6_FILTRO','C',130,,'Filtro Assun','Filtro Asunt','Subj. Filter','Filtro Especial do Assunt','Filtro Especial de Asunto','Subject Special Filter','@!S130','',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(150)+CHR(192),'','','','N','','','','','','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VH6','10','VH6_FILBRO','C',130,,'Filtra Brows','Filtra Brows','Filter Brows','Filtra Brows','Filtra Brows','Filter brows','@!','',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(150)+CHR(192),'','','','N','A','R','','','','','','','','','','','S','','','N','N','N',''})
Aadd(aSX3,{'VS3','24','VS3_LOCAL','C',2,,'Armazem','Almacen','Warehouse','Armazem','Almacen','Warehouse','@!','',CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'','',1,CHR(150)+CHR(192),'','','','N','A','R','','','','','','','','','','','S','','','N','N','N',''})

Aadd(aSX3,{'VV1','01','VV1_FILIAL'})
Aadd(aSX3,{'VV1','02','VV1_CHAINT'})
Aadd(aSX3,{'VV1','03','VV1_CODMAR'})
Aadd(aSX3,{'VV1','04','VV1_NUMTRA'})
Aadd(aSX3,{'VV1','05','VV1_TRACPA'})
Aadd(aSX3,{'VV1','06','VV1_DESMAR'})
Aadd(aSX3,{'VV1','07','VV1_CHASSI'})
Aadd(aSX3,{'VV1','08','VV1_MODVEI'})
Aadd(aSX3,{'VV1','09','VV1_DESMOD'})
Aadd(aSX3,{'VV1','10','VV1_SEGMOD'})
Aadd(aSX3,{'VV1','11','VV1_COMMOD'})
Aadd(aSX3,{'VV1','12','VV1_FABMOD'})
Aadd(aSX3,{'VV1','13','VV1_CARROC'})
Aadd(aSX3,{'VV1','14','VV1_DESCAR'})
Aadd(aSX3,{'VV1','15','VV1_CORVEI'})
Aadd(aSX3,{'VV1','16','VV1_DESCOR'})
Aadd(aSX3,{'VV1','17','VV1_CORFXA'})
Aadd(aSX3,{'VV1','18','VV1_DESCFX'})
Aadd(aSX3,{'VV1','19','VV1_COMVEI'})
Aadd(aSX3,{'VV1','20','VV1_CODORI'})
Aadd(aSX3,{'VV1','21','VV1_PROVEI'})
Aadd(aSX3,{'VV1','22','VV1_ESTVEI'})
Aadd(aSX3,{'VV1','23','VV1_PLAVEI'})
Aadd(aSX3,{'VV1','24','VV1_INDCAL'})
Aadd(aSX3,{'VV1','25','VV1_TIPVEI'})
Aadd(aSX3,{'VV1','26','VV1_PROATU'})
Aadd(aSX3,{'VV1','27','VV1_LJPATU'})
Aadd(aSX3,{'VV1','28','VV1_NOMPRO'})
Aadd(aSX3,{'VV1','29','VV1_CODCON'})
Aadd(aSX3,{'VV1','30','VV1_SITVEI'})
Aadd(aSX3,{'VV1','31','VV1_NUMDIF'})
Aadd(aSX3,{'VV1','32','VV1_TIPDIF'})
Aadd(aSX3,{'VV1','33','VV1_RENAVA'})
Aadd(aSX3,{'VV1','34','VV1_PESBRU'})
Aadd(aSX3,{'VV1','35','VV1_RELDIF'})
Aadd(aSX3,{'VV1','36','VV1_CAMBIO'})
Aadd(aSX3,{'VV1','37','VV1_NUMMOT'})
Aadd(aSX3,{'VV1','38','VV1_CAPTRA'})
Aadd(aSX3,{'VV1','39','VV1_SERMOT'})
Aadd(aSX3,{'VV1','40','VV1_TIPCAB'})
Aadd(aSX3,{'VV1','41','VV1_VENSEG'})
Aadd(aSX3,{'VV1','42','VV1_QTDCIL'})
Aadd(aSX3,{'VV1','43','VV1_TIPCAM'})
Aadd(aSX3,{'VV1','44','VV1_NUMLOT'})
Aadd(aSX3,{'VV1','45','VV1_VENIPV'})
Aadd(aSX3,{'VV1','46','VV1_SUGVDA'})
Aadd(aSX3,{'VV1','47','VV1_CILMOT'})
Aadd(aSX3,{'VV1','48','VV1_TIPMOT'})
Aadd(aSX3,{'VV1','49','VV1_CODFRO'})
Aadd(aSX3,{'VV1','50','VV1_JUREST'})
Aadd(aSX3,{'VV1','51','VV1_BXAEST'})
Aadd(aSX3,{'VV1','52','VV1_QTDEIX'})
Aadd(aSX3,{'VV1','53','VV1_KILVEI'})
Aadd(aSX3,{'VV1','54','VV1_POTMOT'})
Aadd(aSX3,{'VV1','55','VV1_DISEIX'})
Aadd(aSX3,{'VV1','56','VV1_PROANT'})
Aadd(aSX3,{'VV1','57','VV1_LJPANT'})
Aadd(aSX3,{'VV1','58','VV1_NOMANT'})
Aadd(aSX3,{'VV1','59','VV1_ENDANT'})
Aadd(aSX3,{'VV1','60','VV1_CIDANT'})
Aadd(aSX3,{'VV1','61','VV1_CEPANT'})
Aadd(aSX3,{'VV1','62','VV1_ESTANT'})
Aadd(aSX3,{'VV1','63','VV1_TPGREX'})
Aadd(aSX3,{'VV1','64','VV1_OBSMEM'})
Aadd(aSX3,{'VV1','65','VV1_CODGAR'})
Aadd(aSX3,{'VV1','66','VV1_DESCRI'})
Aadd(aSX3,{'VV1','67','VV1_ARQIMG'})
Aadd(aSX3,{'VV1','68','VV1_GRTRIB'})
Aadd(aSX3,{'VV1','69','VV1_DTHRES'})
Aadd(aSX3,{'VV1','70','VV1_DOCIND'})
Aadd(aSX3,{'VV1','71','VV1_DTHVAL'})
Aadd(aSX3,{'VV1','72','VV1_BITMAP'})
Aadd(aSX3,{'VV1','73','VV1_PEDFAB'})
Aadd(aSX3,{'VV1','74','VV1_STATUS'})
Aadd(aSX3,{'VV1','75','VV1_LOCPAD'})
Aadd(aSX3,{'VV1','76','VV1_TIPOPE'})
Aadd(aSX3,{'VV1','77','VV1_DATVEN'})
Aadd(aSX3,{'VV1','78','VV1_GRASEV'})
Aadd(aSX3,{'VV1','79','VV1_OBSERV'})
Aadd(aSX3,{'VV1','80','VV1_PRIREV'})
Aadd(aSX3,{'VV1','81','VV1_VEIACO'})
Aadd(aSX3,{'VV1','82','VV1_HORRES'})
Aadd(aSX3,{'VV1','83','VV1_HORVEN'})
Aadd(aSX3,{'VV1','84','VV1_TIPENT'})
Aadd(aSX3,{'VV1','85','VV1_DTHEMI'})
Aadd(aSX3,{'VV1','86','VV1_PORTAS'})
Aadd(aSX3,{'VV1','87','VV1_KMS'   })
Aadd(aSX3,{'VV1','88','VV1_OPCFAB'})
Aadd(aSX3,{'VV1','89','VV1_PRCACO'})
Aadd(aSX3,{'VV1','90','VV1_BONFAB'})
Aadd(aSX3,{'VV1','91','VV1_LOCALI'})
Aadd(aSX3,{'VV1','92','VV1_DESLOC'})
Aadd(aSX3,{'VV1','93','VV1_MINVEN'})
Aadd(aSX3,{'VV1','94','VV1_MINGER'})
Aadd(aSX3,{'VV1','95','VV1_DESADM'})
Aadd(aSX3,{'VV1','96','VV1_DATPED'})
Aadd(aSX3,{'VV1','97','VV1_DATPRO'})
Aadd(aSX3,{'VV1','98','VV1_BLOQUE'})
Aadd(aSX3,{'VV1','99','VV1_BLOQMT'})


ProcRegua(Len(aSX3))                                                                                                                                                                                                                                                                                    
SX3->(DbSetOrder(2))	
For ni:= 1 To Len(aSX3)
	If DbSeek(aSX3[ni,3])
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
	EndIf
	RecLock("SX3",!Found())
	For nj:=1 To Len(aSX3[ni])
		If ( FieldPos(aEstrut[nj])>0 .and. aSX3[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrut[nj]),aSX3[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
	IncProc("Atualizando Dicionario de Dados...") //
Next ni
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
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSX6()

Return
       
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

Aadd(aSXB,{'A1A','1','01','DB','Habilidades Produtiv','Habilidades Mecanico','Mechanic Qualific.','VAI',''})
Aadd(aSXB,{'A1A','2','01','01','Funcionario+Servico','Empleado+Servicio','Employee+Service','',''})
Aadd(aSXB,{'A1A','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01',''})
Aadd(aSXB,{'A1A','4','01','01','Funcionario','Empleado','Employee','VAI_CODTEC',''})
Aadd(aSXB,{'A1A','4','01','02','Nome','Nombre','Name','VAI_NOMTEC',''})
Aadd(aSXB,{'A1A','5','01','','','','','VAI->VAI_CODTEC',''})
Aadd(aSXB,{'A1A','6','01','','','','','VAI->VAI_FUNPRO == "1".And.FG_HABPRO(VAI->VAI_CODTEC,VV1->VV1_CODMAR,M->VO4_CODSER,.f.)',''})

Aadd(aSXB,{'V1A','1','01','DB','Tipo de Produtivo','Tipo de Mecanico','Type of Mechanic','VAI',''})
Aadd(aSXB,{'V1A','2','01','01','Tipo de Produtivo','Tipo de Mecanico','Type of Mechanic','',''})
Aadd(aSXB,{'V1A','4','01','01','Codigo','Codigo','Code','VAI_CODTEC',''})
Aadd(aSXB,{'V1A','4','01','02','Nome','Nombre','Name','VAI_NOMTEC',''})
Aadd(aSXB,{'V1A','5','01','','','','','VAI->VAI_CODTEC',''})
Aadd(aSXB,{'V1A','6','01','','','','','VAI->VAI_FUNPRO=="1".And.VAI->VAI_REQPEC=="1".And.FG_PROTRA(VO1->VO1_NUMOSV,VAI->VAI_CODTEC,.f.)',''})

dbSelectArea("SXB")
dbSetOrder(1)
DBSeek("A1A")
while Alltrim(SXB->XB_ALIAS)  == "A1A"
	reclock("SXB",.f.,.t.)
	dbdelete()
	msunlock()
	dbskip()
enddo
//
DBSeek("V1A")
while Alltrim(SXB->XB_ALIAS)  == "V1A"
	reclock("SXB",.f.,.t.)
	dbdelete()
	msunlock()
	dbskip()
enddo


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
