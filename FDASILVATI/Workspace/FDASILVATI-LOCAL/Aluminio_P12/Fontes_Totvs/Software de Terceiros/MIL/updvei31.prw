#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDVEI31 ³ Autor ³ Rafael/MIL            ³ Data ³ 22/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Update Solocitado pelo Manoel - Acao de Vendas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEI31() 	// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 	// Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas.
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
			OFIAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Perguntes...")
//			OFIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// 			IncProc("Analisando Parametros...")
//			OFIAtuSX6()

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSX2()

Local cModo  := 'E'
   
//aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY'}

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
If DbSeek("VZ5")
	cModo := SX2->X2_MODO
EndIf
If DbSeek("VZ6")
	RecLock("SX2",.F.)
		SX2->X2_MODO := cModo
	MsUnlock()
EndIf
If DbSeek("VZ7")
	RecLock("SX2",.F.)
		SX2->X2_MODO := cModo
	MsUnlock()
EndIf

Return ""

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2|002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/   
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''                                    	
Local j:=1 
Local cRes := '' 
Local cUsa := ''
DbSelectArea("SX3")
DbSetOrder(2)
if DbSeek("VV1_CHASSI")
	cRes := X3_RESERV
	cUsa := X3_USADO 
EndIf
	
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'         ,'X3_DESCSPA'          ,'X3_DESCENG'     ,'X3_PICTURE','X3_VALID'                    ,'X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VZ5','01','VZ5_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','02','VZ5_CODACV','C',6,0,'Cod. Acoes','Cod. Accion.','Actions Cod.','Codigo das acos de vendas','Codigo de acc. de ventas','Sales actions code','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VZ5","VZ5_CODACV"),VZ5->VZ5_CODACV)',,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','03','VZ5_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand',,'FG_Seek("VE1","M->VZ5_CODMAR",1,.f.) .AND. (CCODMAR := M->VZ5_CODMAR)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','04','VZ5_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FS_VERACAO("G") .and. FS_V290PES("1") .and. FG_Seek("VVR","M->VZ5_CODMAR+M->VZ5_GRUMOD",2,.f.,"VZ5_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','05','VZ5_DESGRU','C',20,0,'Desc Grupo ','Desc Grupo ','Grupo Descr.','Descricao do Grupo ','Descripcion del Grupo ','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VZ5->VZ5_CODMAR+VZ5->VZ5_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VZ5->VZ5_CODMAR+VZ5->VZ5_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','06','VZ5_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','','FS_V290PES("2") .and. FG_Seek("VV2","M->VZ5_CODMAR+M->VZ5_MODVEI",1,.f.,"VZ5_DESMOD","VV2_DESMOD") .AND. FS_VERACAO("M")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2VZ5',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','07','VZ5_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VZ5->VZ5_CODMAR+VZ5->VZ5_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VZ5->VZ5_CODMAR+VZ5->VZ5_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','08','VZ5_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Chassi','Chasis','Chassis','@!','FG_POSVEI("M->VZ5_CHASSI",) .and. FS_V290PES("3") .and. FS_VERACAO("C")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'V1Z',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','09','VZ5_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','10','VZ5_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,'Empty(M->VZ5_CHASSI)',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','11','VZ5_AUTOR' ,'C',1,0,'Autor','Autor','Author','Autor da campanha','Autor de la Campana','Campaign author','@!','PERTENCE("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Montadora;1=Concessionaria','0=Ensambladora;1= Concesionario',"0=Assembler;1=Car dealer's",,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','12','VZ5_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,'Empty(M->VZ5_CHASSI)',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','13','VZ5_BONFAB','N',12,2,'Bonus Fab.','Bono Fab.','Fab. Bonus','Bonus Fabrica','Bonus Fabrica','Bonus Fabrica','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','14','VZ5_BONREG','N',12,2,'Bonus Reg.','Bono Reg.','Reg. Bonus','Bonus Regional','Bono Regional','Regional Bonus','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','15','VZ5_BONCON','N',12,2,'Bonus Conc.','Bono Conc.','Car.D.Bonus','Bonus concessionaria','Bono concesionario','Car Dealer Bonus','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','16','VZ5_PERGER','N',6,2,'% Gerente','% Gerente','Manager Perc','Percentual do gerente','Porcentaje del gerente','Manager percentage','@E 999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','17','VZ5_PERDES','N',6,2,'% Desconto','% Descuento','Disc. Perc.','Percentual de desconto','Porcentaje de descuento','Discount percentage','@E 999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','18','VZ5_DATINI','D',8,0,'Data Inicial','Fch Inicial','Initial date','Data Inicial','Fecha Inicial','Initial date','@D',,CUsa,,,1,cRes,,,,'S','A','R',,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ5','19','VZ5_DATFIN','D',8,0,'Data Final','Fch Final','Final date','Data Final','Fecha Final','Final date','@D','M->VZ5_DATFIN >= M->VZ5_DATINI',cRes,,,1,cRes,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZ5','20','VZ5_DATVER','C',1,0,'Data Verific','Data Verific','Data Verific','Data Verificacao','Data Verific','Data Verific','@!',,CUsa,,,0,cRes,,,,'N','A','R',,,'0=venda;1=compra','0=venda;1=compra','0=venda;1=compra',,'',,,,,,,,'N','N', } )

Aadd(aSX3,{'VZ6','01','VZ6_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','02','VZ6_CODACV','C',6,0,'Cod. Acao','Cod. Accion','Act. Code','Codigo da acao de vendas','Cod. de accion de ventas','Sales action code','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','03','VZ6_ITECAM','C',3,0,'Item Campan.','Item Campana','Camp. Item','Item campanha','Item campana','Campaign item','@!','FG_Seek("SX5","'+"'V3'"+'+M->VZ6_ITECAM",1,.f.,"VZ6_DESCAM","X5_DESCRI")',cUsa,,'V3',1,cRes		,,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','04','VZ6_DESCAM','C',20,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!Inclui,Posicione("SX5",1,xFilial("SX5")+"V3"+VZ6->VZ6_ITECAM,"X5_DESCRI"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','05','VZ6_VALITE','N',12,2,'Valor Item','Valor Item','Item value','Valor do Item','Valor del Item','Item value','@E 999,999,999.99','Positivo()',cUsa,,,1,cRes,,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','06','VZ6_TIPORC','C',1,0,'Gera Orcto?','¿Gen Presup?','Gen. quotat.','Gera Orcamento ?','¿Genera Presupuesto?','Generate quotation','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'S',,,,,'0=Nao;1=Pecas;2=Oficina','0=Nao;1=Pecas;2=Oficina','0=Nao;1=Pecas;2=Oficina',,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','07','VZ6_ALTVLR','C',1,0,'Altera Valor','Altera Valor','Altera Valor','Permite Alterar o Valor','Permite Alterar o Valor','Permite Alterar o Valor','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'S',,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,'',,,,,,,,'N','N', } )
Aadd(aSX3,{'VZ6','08','VZ6_OBRIGA','C',1,0,'Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'S',,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,'',,,,,,,,'N','N', } )
Aadd(aSX3,{'VZ6','09','VZ6_AGRVLR','C',1,0,'Agrega em','Agrega em','Agrega em','Agrega valor em','Agrega valor em','Agrega valor em','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'S',,,,,'0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente',,'',,,,,,,,'N','N', } )
Aadd(aSX3,{'VZ6','10','VZ6_TIPTIT','C',3,0,'Tipo Titulo','Tipo Titulo','Tipo Titulo','Tipo de Titulo','Tipo de Titulo','Tipo de Titulo','@!','Existcpo("SX5","05"+M->VZ6_TIPTIT) .and. FM_VALIDVAL("VZ6")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'05',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_AGRVLR<>"0"',,,,,,,'N','N', } )
Aadd(aSX3,{'VZ6','11','VZ6_TIPTEM','C',4,0,'Tipo Tempo','Tipo Tiempo','Time Type','Tipo de Tempo','Tipo de Tiempo','Time Type','@!','FG_Seek("VOI","M->VZ6_TIPTEM",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOI',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','12','VZ6_GRUITE','C',4,0,'Grupo','Grupo','Group','Grupo do Item','Grupo del Item','Item group','@!','FG_SEEK("SBM","M->VZ6_GRUITE",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'BM2',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="1"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','13','VZ6_CODITE','C',27,0,'Codigo','Codigo','Code','Codigo do Item','Codigo del Item','Item code','@!','FG_POSSB1("M->VZ6_CODITE","SB1->B1_CODITE", "M->VZ6_GRUITE").and.FS_AATUGRP()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VZ6SB1',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="1"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','14','VZ6_TIPSER','C',3,0,'Tipo Servico','Tipo Servic.','Service Type','Tipo de Servico','Tipo de Servicio','Service Type','@!','FG_Seek("VOK","M->VZ6_TIPSER",1,.f.).and.FS_SRVTEM()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOK2',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','15','VZ6_GRUSER','C',2,0,'Grupo Srv','Grupo Srv','Serv. Group','Grupo de servico','Grupo de servicio','Service Group','@!','ExistCpo("VOS", M->VZ5_CODMAR+M->VZ6_GRUSER,1)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOSVZ6',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','16','VZ6_CODSER','C',15,0,'Codigo Srv','Codigo Srv','Serv.Code','Codigo do servico','Codigo de servicio','Service Code','@!','ExistCpo("VO6", M->VZ5_CODMAR+M->VZ6_GRUSER+M->VZ6_CODSER,3)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VO6VZ6',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','17','VZ6_CODSEC','C',3,0,'Secao Ofic.','Seccion Tall','Rep.Shp.Sec,','Secao da oficina','Seccion del taller','Repair shop section','@!','FG_Seek("VOL","M->VZ6_TIPSER+M->VZ6_CODSEC",1,.f.).And. FG_Seek("VOD","M->VZ6_CODSEC",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOL',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ6','18','VZ6_DEPINT','C',1,0,'Depto Int OS','Depto Int OS','SO Int. Dept','Depto interno da OS','Depto interno de OS','SO internal department','@!','ExistCpo("SX5","VD"+M->VZ6_DEPINT,1)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VD',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ6_TIPORC=="2"',,,,'S',,,'N','N','N', } )
  
Aadd(aSX3,{'VZ7','01','VZ7_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','02','VZ7_NUMTRA','C',10,0,'Nro Transac','Nro Transac','Transac. nbr','Numero da transacao','Numero de transaccion','Transaction number','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,0,Chr(128)+Chr(128),,,,'S','V','R',,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','03','VZ7_CODACV','C',6,0,'Cod. Acao','Cod. Accion','Actiion Code','Codigo da acao de venda','Cod. de accion de venta','Sales action code','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'S','V',,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','04','VZ7_ITECAM','C',3,0,'Item Camp.','Item Camp.','Camp. Item','Item da campanha','Item de la campana','Campaign Item','@!','FS_VALITE()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'V3',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','05','VZ7_DESCAM','C',20,0,'Des.Campanha','Des.Campanha','Des.Campanha','Descricao campanha','Descricao campanha','Descricao campanha','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'Posicione("SX5",1,xFilial("SX5")+"V3"+VZ7->VZ7_ITECAM,"X5_DESCRI")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','06','VZ7_VALITE','N',12,2,'Valor Item','Valor Item','Item Value','Valor do Item','Valor del Item','Item Value','@E 999,999,999.99','Fs_ValIte()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(128)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','07','VZ7_TIPORC','C',1,0,'Gera Orcto?','Gen Presup?','Gen. quotat.','Gera Orcamento ?','Genera Presupuesto?','Generate quotation','@!','Pertence("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(128)+Chr(128),,,,'S',,,,,'0=Nao;1=Pecas;2=Oficina','0=Nao;1=Pecas;2=Oficina','0=Nao;1=Pecas;2=Oficina',,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','08','VZ7_ALTVLR','C',1,0,'Altera Valor','Altera Valor','Altera Valor','Permite Alterar o Valor','Permite Alterar o Valor','Permite Alterar o Valor','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(254)+Chr(65),,,,'S','V',,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','09','VZ7_OBRIGA','C',1,0,'Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','Obrigatorio','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"0"',,1,Chr(254)+Chr(65),,,,'S','V',,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','10','VZ7_AGRVLR','C',1,0,'Agrega em','Agrega em','Agrega em','Agrega valor em','Agrega valor em','Agrega valor em','@!','Pertence("01") .and. FS_ITECAM("A")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"1"',,1,Chr(128)+Chr(128),,,,'S',,,,,'0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente','0=Total da NF;1=Despesa c/ Cliente',,'',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','11','VZ7_TIPTIT','C',3,0,'Tipo Titulo','Tipo Titulo','Tipo Titulo','Tipo de Titulo','Tipo de Titulo','Tipo de Titulo','@!','Existcpo("SX5","05"+M->VZ7_TIPTIT) .and. FM_VALIDVAL("VZ7")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'05',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_AGRVLR<>"0"',,,,,,,'N','N', } )
Aadd(aSX3,{'VZ7','12','VZ7_TIPTEM','C',4,0,'Tipo Tempo','Tipo Tiempo','Time Type','Tipo de Tempo','Tipo de Tiempo','Time Type','@!','FG_Seek("VOI","M->VZ7_TIPTEM",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOI',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','13','VZ7_GRUITE','C',4,0,'Grupo','Grupo','Group','Grupo do Item','Grupo del Item','Item group','@!','FG_SEEK("SBM","M->VZ7_GRUITE",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'BM2',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="1"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','14','VZ7_CODITE','C',27,0,'Codigo','Codigo','Code','Codigo do Item','Codigo del Item','Item code','@!','FG_POSSB1("M->VZ7_CODITE","SB1->B1_CODITE", "M->VZ7_GRUITE")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VZ6SB1',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="1"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','15','VZ7_TIPSER','C',3,0,'Tipo Servico','Tipo Servic.','Service Type','Tipo de Servico','Tipo de Servicio','Service Type','@!','FG_Seek("VOK","M->VZ7_TIPSER",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOK',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','16','VZ7_GRUSER','C',2,0,'Grupo Srv','Grupo Srv','Serv. Group','Grupo de servico','Grupo de servicio','Service Group','@!','ExistCpo("VOS", VV1->VV1_CODMAR+M->VZ7_GRUSER,1)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOSVZ7',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','17','VZ7_CODSER','C',15,0,'Codigo Srv','Codigo Srv','Serv.Code','Codigo do servico','Codigo de servicio','Service Code','@!','ExistCpo("VO6", VV1->VV1_CODMAR+M->VZ7_GRUSER+M->VZ7_CODSER,3)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VO6VZ7',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','18','VZ7_CODSEC','C',3,0,'Secao Ofic.','Seccion Tall','Rep.Shp.Sec,','Secao da oficina','Seccion del taller','Repair shop section','@!','FG_Seek("VOL","M->VZ7_TIPSER+M->VZ7_CODSEC",1,.f.).And. FG_Seek("VOD","M->VZ7_CODSEC",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VOL',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )
Aadd(aSX3,{'VZ7','19','VZ7_DEPINT','C',1,0,'Depto Int OS','Depto Int OS','SO Int. Dept','Depto interno da OS','Depto interno de OS','SO internal department','@!','ExistCpo("SX5","VD"+M->VZ7_DEPINT,1)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VD',1,Chr(128)+Chr(128),,,,'S',,,,,,,,,'M->VZ7_TIPORC=="2"',,,,'S',,,'N','N','N', } )

Aadd(aSX3,{'VO6','21','VO6_VALSER','N',10,4,'Vlr Fixo Srv','Vlr Fixo Srv','Vlr Fixo Srv','Vlr Fixo Servico','Vlr Fixo Servico','Vlr Fixo Servico','@E 999,999.999',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(132)+Chr(128),,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
//adicionado 05/11 


		Aadd(aSX3,{'VVA','40','VVA_BONREG','N',12,2,'Bonus Regiao','Bonus Regiao','Bonus Regiao','Vlr Bonus por Regiao','Vlr Bonus por Regiao',"Vlr Bonus por Regiao",'@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aPHelpPor := {	"Informe o Valor do Bonus por Regiao."}
		aPHelpEng := aPHelpSpa := aPHelpPor
		PutHelp("PVVA_BONREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
		      
		Aadd(aSX3,{'VVA','41','VVA_BONCON','N',12,2,'Bonus Conces','Bonus Conces','Bonus Conces','Vlr Bonus por Concessionaria','Vlr Bonus por Concessionaria',"Vlr Bonus por Concessionaria",'@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aPHelpPor := {	"Informe o Valor do Bonus por",;
						"Concessionaria"}
		aPHelpEng := aPHelpSpa := aPHelpPor
		PutHelp("PVVA_BONCON",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
		Aadd(aSX3,{'VVA','43','VVA_BMFREG','N',12,2,'Bonus MF Reg','Bonus MF Reg','Bonus MF Reg','Vlr Bonus Regiao em MF','Vlr Bonus Regiao em MF','Vlr Bonus Regiao em MF','@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aPHelpPor := {	"Informe o Valor do Bonus Moeda",;
						"Forte Regiao."}
		aPHelpEng := aPHelpSpa := aPHelpPor
		PutHelp("PVVA_BMFREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
 
		Aadd(aSX3,{'VVA','44','VVA_BMFCON','N',12,2,'Bonus Fab MF','Bonos Fab MF','HC Bonus Man','Vlr Bonus Fabrica em MF','Vlr Bonus Fabrica en MF','HC Manuf. Bonus Value','@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aPHelpPor := {	"Informe o Valor do Bonus Moeda",;
						"Forte Concessionaria."}
		aPHelpEng := aPHelpSpa := aPHelpPor
		PutHelp("PVVA_BMFCON",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
 	
//falta atusx
	



dbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("VZ5_BONNAC")
	RecLock("SX3",.F.,.T.)
		dbdelete()
	MsUnlock()
   	dbSelectArea("SX3")
EndIf

                                                 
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
		IncProc("Atualizando Dicionario de Dados...") 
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
                         
Static Function OFIAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local cAlias    := ''
Local lDelInd   := .F.
lOCAL nOld := 0   
Local nJ := 0 
Local nI := 0 
lOCAL cDelInd := ''

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice da Tabela VZ5             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aSIX,{'VZ5','2','VZ5_FILIAL+VZ5_CODMAR+VZ5_GRUMOD+VZ5_MODVEI+VZ5_CHASSI','Marca + Grupo Modelo + Modelo + Chassi','Marca + Grupo Modelo + Modelo + Chassi','Marca + Grupo Modelo + Modelo + Chassi','S','','','S'})
Aadd(aSIX,{'VZ5','3','VZ5_FILIAL+DtoS(VZ5_DATFIN)','Data Final','Data Final','Data Final','S','','','S'})  

ProcRegua(Len(aSIX))


dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX)
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[nI,3]))
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias += aSIX[nI,1]+"/"
			EndIf
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto	 

/////////////////////
/*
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
Next i    */

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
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
	If DbSeek(xFilial("SX6")+"MV_GCPVCEV")
		RecLock("SX6",!Found())
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_GCPVCEV"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Define criterios para geracao de Agenda CEV na 1a."
			SX6->X6_DSCSPA  := SX6->X6_DESCRIC
			SX6->X6_DSCENG  := SX6->X6_DESCRIC
			SX6->X6_DESC1   := "gravacao do Atendimento. Ex.: XNNNVVVVVV, onde: X-"
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2   := "X-Tipo Agenda, N=Dias p/contato, V-Vendedor Agenda"
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := "X000555555"
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME    := "S"
		MsUnLock()
	EndIf	
Return*/
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±   *
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß     

Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 

aAdd(aSX1,{'OFP160','01','Codigo do Invetario?'})
aAdd(aSX1,{'OPM040','06','Valida contagens com estoque ?','','','MV_CH6','N',1,0,1,'C','','MV_PAR06','Sim','Sim','Sim','','','Nao','Nao','No','','','','','','','','','','','','','','','','','','S','','','',''})
aAdd(aSX1,{'OPM040','07','Qtde maxima de contagens ?','','','MV_CH7','N',1,0,1,'C','','MV_PAR07','3 Contagens','3 Contagens','3 Contagens','','','5 Contagens','5 Contagens','5 Contagens','','','','','','','','','','','','','','','','','','S','','','',''})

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
*/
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
Local aDeleta := {}

Aadd(aDeleta,'VOSVZ6')
Aadd(aDeleta,'VO6VZ6')
Aadd(aDeleta,'VO6VZ7')
Aadd(aDeleta,'VOL   ')
Aadd(aDeleta,'VS4   ')
Aadd(aDeleta,'VZ6SB1')
Aadd(aDeleta,'V1Z   ')
Aadd(aDeleta,'VOK2  ')
Aadd(aDeleta,'VOSVZ7')
Aadd(aDeleta,'VV2VZ5')

For ni := 1 to Len(aDeleta)
	dbSelectArea("SXB")
	dbSetOrder(1)
	
	DbSeek(aDeleta[ni])
	While !eof() .and. SXB->XB_ALIAS == aDeleta[ni]
		RecLock("SXB",.F.,.T.)
			dbdelete()
		MsUnlock()
	   	dbSelectArea("SXB")
		DBSkip()
	enddo
Next	


aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

Aadd(aSXB,{'VOSVZ6','1','01','DB','Grupos de Servico   ','Grupos de Servico   ','Grupos de Servico   ','VOS','' } )
Aadd(aSXB,{'VOSVZ6','2','01','01','Marca + Cod Grupo   ','Marca + Cod Grupo   ','Brand + Group Code  ','','' } )
Aadd(aSXB,{'VOSVZ6','4','01','01','Marca               ','Marca               ','Brand               ','VOS_CODMAR','' } )
Aadd(aSXB,{'VOSVZ6','4','01','02','Cod Grupo           ','Cod Grupo           ','Group Code          ','VOS_CODGRU','' } )
Aadd(aSXB,{'VOSVZ6','4','01','03','Descr Grupo         ','Descr Grupo         ','Group Descr.        ','VOS_DESGRU','' } )
Aadd(aSXB,{'VOSVZ6','5','01','','','','','VOS->VOS_CODGRU','' } )
Aadd(aSXB,{'VOSVZ6','6','01','','','','','VOS->VOS_CODMAR == M->VZ5_CODMAR','' } )

Aadd(aSXB,{'VO6VZ6','1','01','DB','Tabela de Servico   ','Tabela de Servico   ','Tabela de Servico   ','VO6','' } )
Aadd(aSXB,{'VO6VZ6','2','01','03','Marca + Grupo Servic','Marca + Grupo Servic','Brand + Serv.group +','','' } )
Aadd(aSXB,{'VO6VZ6','2','02','05','Descric Serv + Marca','Descric Serv + Marca','Serv.descr. + Brand ','','' } )
Aadd(aSXB,{'VO6VZ6','4','01','01','Marca               ','Marca               ','Brand               ','VO6_CODMAR','' } )
Aadd(aSXB,{'VO6VZ6','4','01','02','Grupo Servic        ','Grupo Servic        ','Serv.Group          ','VO6_GRUSER','' } )
Aadd(aSXB,{'VO6VZ6','4','01','03','Servico             ','Servicio            ','Service             ','VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ6','4','01','04','Descric Serv        ','Descric Serv        ','Serv.Descr.         ','VO6_DESSER','' } )
Aadd(aSXB,{'VO6VZ6','4','02','02','Marca               ','Marca               ','Brand               ','VO6_CODMAR','' } )
Aadd(aSXB,{'VO6VZ6','4','02','03','Grupo Servic        ','Grupo Servic        ','Serv.Group          ','VO6_GRUSER','' } )
Aadd(aSXB,{'VO6VZ6','4','02','04','Servico             ','Servicio            ','Service             ','VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ6','5','01','','','','','VO6->VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ6','6','01','','','','','VO6->VO6_CODMAR == M->VZ5_CODMAR .AND. VO6->VO6_GRUSER == M->VZ6_GRUSER','' } )

Aadd(aSXB,{'VO6VZ7','1','01','DB','Tabela de Servico','Tabla de Servicio','Service Table','VO6','' } )
Aadd(aSXB,{'VO6VZ7','2','01','03','Marca+Grupo+Servico','Marca+Grupo+Servicio','Trademark+Group+Serv','','' } )
Aadd(aSXB,{'VO6VZ7','2','01','05','Descricao','Descric Serv + Marca','Serv.descr. + Brand','','' } )
Aadd(aSXB,{'VO6VZ7','2','02','03','Marca + Grupo Servic','Marca + Grupo Servic','Brand + Serv.group +','','' } )
Aadd(aSXB,{'VO6VZ7','2','02','05','Descricao do Servico','Descripcion Servicio','Service description','','' } )
Aadd(aSXB,{'VO6VZ7','4','01','01','Codigo','Codigo','Code','VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ7','4','01','02','Descricao','Descripcion','Description','VO6_DESSER','' } )
Aadd(aSXB,{'VO6VZ7','4','01','03','Marca','Marca','Brand','VO6_CODMAR','' } )
Aadd(aSXB,{'VO6VZ7','4','01','04','Modelo','Modelo','Model','VO6_MODVEI','' } )
Aadd(aSXB,{'VO6VZ7','4','01','05','Segmento','Segmento','Segment','VO6_SEGMOD','' } )
Aadd(aSXB,{'VO6VZ7','4','01','06','Vlr Servico','Vlr Servico','Vlr Servico','Transform((VO6_TEMCON)*(VO4->VO4_VALHOR)/100,"999.99")','' } )
Aadd(aSXB,{'VO6VZ7','4','01','07','Grupo','Grupo Servic','Serv.Group','VO6_GRUSER','' } )
Aadd(aSXB,{'VO6VZ7','4','02','01','Codigo','Codigo','Code','VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ7','4','02','02','Descricao','Descripcion','Description','VO6_DESSER','' } )
Aadd(aSXB,{'VO6VZ7','4','02','03','Marca','Marca','Brand','VO6_CODMAR','' } )
Aadd(aSXB,{'VO6VZ7','4','02','04','Modelo','Modelo','Model','VO6_MODVEI','' } )
Aadd(aSXB,{'VO6VZ7','4','02','05','Segmento','Segmento','Segment','VO6_SEGMOD','' } )
Aadd(aSXB,{'VO6VZ7','4','02','06','Vlr Servico','Vlr de Hora','Hourly rate','Transform((VO6_TEMCON)*(VO4->VO4_VALHOR)/100,"999.99")','' } )
Aadd(aSXB,{'VO6VZ7','4','02','07','Grupo','Grupo Servic','Serv.Group','VO6_GRUSER','' } )
Aadd(aSXB,{'VO6VZ7','5','01','','','','','VO6->VO6_CODSER','' } )
Aadd(aSXB,{'VO6VZ7','7','01','01','','','','xFilial("VO6")+VE1->VE1_CODMAR+M->VZ7_GRUSER','' } )
Aadd(aSXB,{'VO6VZ7','7','02','02','','','','xFilial("VO6")+VE1->VE1_CODMAR+M->VZ7_GRUSER','' } )

Aadd(aSXB,{'VOL','1','01','DB','Tipo Servico / Secao','Tipo Serv / Seccion','Service Type/Section','VOL','' } )
Aadd(aSXB,{'VOL','2','01','01','Tipo de Servico','Tipo de Servicio','Service Type','','' } )
Aadd(aSXB,{'VOL','4','01','01','Tipo de Servico','Tipo de Servicio','Service Type','VOL_TIPSER','' } )
Aadd(aSXB,{'VOL','4','01','02','Secao','Seccion','Section','VOL_CODSEC','' } )
Aadd(aSXB,{'VOL','4','01','03','Descricao','Descripcion','Description','Posicione("VOD",1,xFilial("VOD")+VOL->VOL_CODSEC,"VOD_DESSEC")','' } )
Aadd(aSXB,{'VOL','5','01','','','','','VOL->VOL_CODSEC','' } )
Aadd(aSXB,{'VOL','6','01','01','','','','If(Type("M->VZ6_TIPSER")=="C",VOL->VOL_TIPSER==M->VZ6_TIPSER,VOL->VOL_TIPSER==M->VZ7_TIPSER)','' } )

Aadd(aSXB,{'VS4','1','01','DB','Grupos de Servico','Grupos de Servicio','Service Groups','VOS','' } )
Aadd(aSXB,{'VS4','2','01','01','Codigo do Grupo','Codigo del Grupo','Group Code','','' } )
Aadd(aSXB,{'VS4','4','01','01','Codigo','Codigo','Code','VOS_CODGRU','' } )
Aadd(aSXB,{'VS4','4','01','02','Descricao','Descripcion','Description','VOS_DESGRU','' } )
Aadd(aSXB,{'VS4','5','01','','','','','VOS->VOS_CODGRU','' } )

Aadd(aSXB,{'VZ6SB1','1','01','DB','Cadastro de Itens','Cadastro de Itens','Item File','SB1','' } )
Aadd(aSXB,{'VZ6SB1','2','01','07','Grp Item e Cod Item','Grp.Item y Cod.Item','Item Group/Code','','' } )
Aadd(aSXB,{'VZ6SB1','4','01','02','Codigo do Item','Codigo del Item','Item Code','B1_CODITE','' } )
Aadd(aSXB,{'VZ6SB1','4','01','03','Descricao','Descripcion','Description','B1_DESC','' } )
Aadd(aSXB,{'VZ6SB1','5','01','','','','','SB1->B1_CODITE','' } )
Aadd(aSXB,{'VZ6SB1','7','01','','','','','IF(TYPE("M->VZ6_GRUITE")=="C",xFilial("SB1")+M->VZ6_GRUITE,xfilial("SB1")+M->VZ7_GRUITE)','' } )
Aadd(aSXB,{'VZ6SB1','7','02','','','','','IF(TYPE("M->VZ6_GRUITE")=="C",xFilial("SB1")+M->VZ6_GRUITE,xfilial("SB1")+M->VZ7_GRUITE)','' } )

Aadd(aSXB,{'V1Z','1','01','DB','Cadastro de Veiculos','Archivo de Vehiculos','Cadastro de Veiculos','VV1',''})
Aadd(aSXB,{'V1Z','2','01','01','Chassi Interno','Chasis Vehiculo','Vehicle Chassis','',''})
Aadd(aSXB,{'V1Z','2','02','02','Chassi Veiculo','Chasis Veh¡culo','Vehicle Chassis','',''})
Aadd(aSXB,{'V1Z','4','01','01','Chassi Veiculo','Chasis Veh¡culo','Vehicle Chassis','VV1_CHASSI',''})
Aadd(aSXB,{'V1Z','4','01','02','Codigo de Marca','C¢digo de Marca','Trademark Code','VV1_CODMAR',''})
Aadd(aSXB,{'V1Z','4','01','03','Modelo do Veiculo','Modelo del Veh¡culo','Vehicle Model','VV1_MODVEI',''})
Aadd(aSXB,{'V1Z','4','01','04','Descricao','Descripci¢n','Description','POSICIONE("VV2",1,xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI,"VV2_DESMOD")',''})
Aadd(aSXB,{'V1Z','5','01','','','','','VV1->VV1_CHASSI',''})
Aadd(aSXB,{'V1Z','6','01','','','','','VV1->VV1_MODVEI== M->VZ5_MODVEI .and. VV1->VV1_SITVEI == "0"',''})

Aadd(aSXB,{'VOK2','1','01','DB','Tipo Servico','','','VOK',''})
Aadd(aSXB,{'VOK2','2','01','01','Tipo Servico','','','',''})
Aadd(aSXB,{'VOK2','4','01','01','Tipo Servico','','','VOK_TIPSER',''})
Aadd(aSXB,{'VOK2','4','01','02','Descricao','','','VOK_DESSER',''})
Aadd(aSXB,{'VOK2','5','01','','','','','VOK->VOK_TIPSER',''})

Aadd(aSXB,{'VOSVZ7','1','01','DB','Grupos de Servico   ','Grupos de Servico   ','Grupos de Servico   ','VOS','' } )
Aadd(aSXB,{'VOSVZ7','2','01','01','Marca + Cod Grupo   ','Marca + Cod Grupo   ','Brand + Group Code  ','','' } )
Aadd(aSXB,{'VOSVZ7','4','01','01','Marca               ','Marca               ','Brand               ','VOS_CODMAR','' } )
Aadd(aSXB,{'VOSVZ7','4','01','02','Cod Grupo           ','Cod Grupo           ','Group Code          ','VOS_CODGRU','' } )
Aadd(aSXB,{'VOSVZ7','4','01','03','Descr Grupo         ','Descr Grupo         ','Group Descr.        ','VOS_DESGRU','' } )
Aadd(aSXB,{'VOSVZ7','5','01','','','','','VOS->VOS_CODGRU','' } )
Aadd(aSXB,{'VOSVZ7','6','01','','','','','VOS->VOS_CODMAR == VV1->VV1_CODMAR','' } )
                    
Aadd(aSXB,{'VV2VZ5','1','01','DB','Modelo','Modelo','Model','VV2',''})
Aadd(aSXB,{'VV2VZ5','2','01','01','Modelo','Modelo','Model','',''})
Aadd(aSXB,{'VV2VZ5','3','01','01','Cadastra Novo','Registrar Nuevo','Add New','01',''})
Aadd(aSXB,{'VV2VZ5','4','01','01','Marca','Marca','Brand','VV2_CODMAR',''})
Aadd(aSXB,{'VV2VZ5','4','01','02','Modelo','Modelo','Model','VV2_MODVEI',''})
Aadd(aSXB,{'VV2VZ5','4','01','03','Descricao','Descripcion','Description','VV2_DESMOD',''})
Aadd(aSXB,{'VV2VZ5','5','01','','','','','VV2->VV2_MODVEI',''})
Aadd(aSXB,{'VV2VZ5','5','02','','','','','VV2->VV2_DESMOD',''})
Aadd(aSXB,{'VV2VZ5','6','01','','','','','VV2->VV2_GRUMOD=M->VZ5_GRUMOD',''})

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
Return(lOpen)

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

aHelpPor :=	{"Código que identifica a filial da      ","empre-sa usuária do sistema.             "}
aHelpSpa :=	{"Código que identifica a filial da      ","empre-sa usuária do sistema.             "}
aHelpEng :=	{"Código que identifica a filial da      ","empre-sa usuária do sistema.             "}
PutHelp("PVZ5_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Código que individualiza cada uma      ","das Ações de venda.                      "}
aHelpSpa :=	{"Código que individualiza cada uma      ","das Ações de venda.                      "}
aHelpEng :=	{"Código que individualiza cada uma      ","das Ações de venda.                      "}
PutHelp("PVZ5_CODACV",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Código da marca de veículo a qual esta ","ação de venda se refere.                 "}
aHelpSpa :=	{"Código da marca de veículo a qual esta ","ação de venda se refere.                 "}
aHelpEng :=	{"Código da marca de veículo a qual esta ","ação de venda se refere.                 "}
PutHelp("PVZ5_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Código do modelo de veículo a qual     ","esta ação de venda se refere.            "}
aHelpSpa :=	{"Código do modelo de veículo a qual     ","esta ação de venda se refere.            "}
aHelpEng :=	{"Código do modelo de veículo a qual     ","esta ação de venda se refere.            "}
PutHelp("PVZ5_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Descrição do modelo de veículo a qual  ","esta ação de venda se refere.            "}
aHelpSpa :=	{"Descrição do modelo de veículo a qual  ","esta ação de venda se refere.            "}
aHelpEng :=	{"Descrição do modelo de veículo a qual  ","esta ação de venda se refere.            "}
PutHelp("PVZ5_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Chassi do veículo a qual esta ação de  ","venda se refere.                         "}
aHelpSpa :=	{"Chassi do veículo a qual esta ação de  ","venda se refere.                         "}
aHelpEng :=	{"Chassi do veículo a qual esta ação de  ","venda se refere.                         "}
PutHelp("PVZ5_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe os opcionais do modelo de      ","veículo a qual esta ação de vendas se    ","refere.                                "}
aHelpSpa :=	{"Informe os opcionais do modelo de      ","veículo a qual esta ação de vendas se    ","refere.                                "}
aHelpEng :=	{"Informe os opcionais do modelo de      ","veículo a qual esta ação de vendas se    ","refere.                                "}
PutHelp("PVZ5_OPCION",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe de que origem foi criada       ","esta ação de vendas: Montadora ou        ","Concessionária.                        "}
aHelpSpa :=	{"Informe de que origem foi criada       ","esta ação de vendas: Montadora ou        ","Concessionária.                        "}
aHelpEng :=	{"Informe de que origem foi criada       ","esta ação de vendas: Montadora ou        ","Concessionária.                        "}
PutHelp("PVZ5_AUTOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Ano de fabricação/ modelo dos          ","veículos a qual esta ação de vendas      ","se refere.                             "}
aHelpSpa :=	{"Ano de fabricação/ modelo dos          ","veículos a qual esta ação de vendas      ","se refere.                             "}
aHelpEng :=	{"Ano de fabricação/ modelo dos          ","veículos a qual esta ação de vendas      ","se refere.                             "}
PutHelp("PVZ5_FABMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe aqui o valor de bônus           ","concedido pela Fabrica"}
aHelpSpa :=	{"Informe aqui o valor de bônus           ","concedido pela Fabrica"}
aHelpEng :=	{"Informe aqui o valor de bônus           ","concedido pela Fabrica"}
PutHelp("PVZ5_BONFAB",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe aqui o valor de bônus concedido ","para âmbito regional pelo autor desta   ","ação de vendas.                        "}
aHelpSpa :=	{"Informe aqui o valor de bônus concedido ","para âmbito regional pelo autor desta   ","ação de vendas.                        "}
aHelpEng :=	{"Informe aqui o valor de bônus concedido ","para âmbito regional pelo autor desta   ","ação de vendas.                        "}
PutHelp("PVZ5_BONREG",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe aqui o valor de bônus concedido ","pela concessionária para esta ação de   ","vendas.                                 "}
aHelpSpa :=	{"Informe aqui o valor de bônus concedido ","pela concessionária para esta ação de   ","vendas.                                 "}
aHelpEng :=	{"Informe aqui o valor de bônus concedido ","pela concessionária para esta ação de   ","vendas.                                 "}
PutHelp("PVZ5_BONCON",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"O percentual de gerente a ser agregado  ","ou descontado do valor do veículo, de   ","acordo com a Tabela de Preços.          "}
aHelpSpa :=	{"O percentual de gerente a ser agregado  ","ou descontado do valor do veículo, de   ","acordo com a Tabela de Preços.          "}
aHelpEng :=	{"O percentual de gerente a ser agregado  ","ou descontado do valor do veículo, de   ","acordo com a Tabela de Preços.          "}
PutHelp("PVZ5_PERGER",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"O percentual de desconto a ser calculado","do valor do veículo, de acordo com a    ","Tabela de Preços.                       "}
aHelpSpa :=	{"O percentual de desconto a ser calculado","do valor do veículo, de acordo com a    ","Tabela de Preços.                       "}
aHelpEng :=	{"O percentual de desconto a ser calculado","do valor do veículo, de acordo com a    ","Tabela de Preços.                       "}
PutHelp("PVZ5_PERDES",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe a data inicial a ser considerada","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
aHelpSpa :=	{"Informe a data inicial a ser considerada","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
aHelpEng :=	{"Informe a data inicial a ser considerada","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
PutHelp("PVZ5_DATINI",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe a data final a ser considerada  ","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
aHelpSpa :=	{"Informe a data final a ser considerada  ","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
aHelpEng :=	{"Informe a data final a ser considerada  ","pela filtragem dos veículos a serem     ","contemplados por esta ação de vendas.   "}
PutHelp("PVZ5_DATFIN",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Selecione se as datas inicial e final   ","considerarão a data de venda ou a compra","do veículo quando realizar a filtragem. "}
aHelpSpa :=	{"Selecione se as datas inicial e final   ","considerarão a data de venda ou a compra","do veículo quando realizar a filtragem. "}
aHelpEng :=	{"Selecione se as datas inicial e final   ","considerarão a data de venda ou a compra","do veículo quando realizar a filtragem. "}
PutHelp("PVZ5_DATVER",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
aHelpSpa :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
aHelpEng :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
PutHelp("PVZ6_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
aHelpSpa :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
aHelpEng :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
PutHelp("PVZ6_CODACV",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
aHelpSpa :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
aHelpEng :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
PutHelp("PVZ6_ITECAM",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Descrição do item de campanha."}
aHelpSpa :=	{"Descrição do item de campanha."}
aHelpEng :=	{"Descrição do item de campanha."}
PutHelp("PVZ6_DESCAM",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe o valor do item de campanha."}
aHelpSpa :=	{"Informe o valor do item de campanha."}
aHelpEng :=	{"Informe o valor do item de campanha."}
PutHelp("PVZ6_VALITE",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
aHelpSpa :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
aHelpEng :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
PutHelp("PVZ6_TIPORC",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
aHelpSpa :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
aHelpEng :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
PutHelp("PVZ6_ALTVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
aHelpSpa :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
aHelpEng :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
PutHelp("PVZ6_OBRIGA",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
aHelpSpa :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
aHelpEng :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
PutHelp("PVZ6_AGRVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
aHelpSpa :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
aHelpEng :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
PutHelp("PVZ6_TIPTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe o tipo de tempo.                "}
aHelpSpa :=	{"Informe o tipo de tempo.                "}
aHelpEng :=	{"Informe o tipo de tempo.                "}
PutHelp("PVZ6_TIPTEM",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o grupo do item (peça).         "}
aHelpSpa :=	{"Informe o grupo do item (peça).         "}
aHelpEng :=	{"Informe o grupo do item (peça).         "}
PutHelp("PVZ6_GRUITE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o código item da peça.          "}
aHelpSpa :=	{"Informe o código item da peça.          "}
aHelpEng :=	{"Informe o código item da peça.          "}
PutHelp("PVZ6_CODITE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o tipo de serviço.              "}
aHelpSpa :=	{"Informe o tipo de serviço.              "}
aHelpEng :=	{"Informe o tipo de serviço.              "}
PutHelp("PVZ6_TIPSER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o grupo de serviço.             "}
aHelpSpa :=	{"Informe o grupo de serviço.             "}
aHelpEng :=	{"Informe o grupo de serviço.             "}
PutHelp("PVZ6_GRUSER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o código do serviço.            "}
aHelpSpa :=	{"Informe o código do serviço.            "}
aHelpEng :=	{"Informe o código do serviço.            "}
PutHelp("PVZ6_CODSER",aHelpPor,aHelpEng,aHelpSpa,.T.)   

aHelpPor :=	{"Informe o código da seção da oficina.   "}
aHelpSpa :=	{"Informe o código da seção da oficina.   "}
aHelpEng :=	{"Informe o código da seção da oficina.   "}
PutHelp("PVZ6_CODSEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
aHelpSpa :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
aHelpEng :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
PutHelp("PVZ6_DEPINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
aHelpSpa :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
aHelpEng :=	{"Código que identifica a filial da       ","empresa usuária do sistema.             "}
PutHelp("PVZ7_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
aHelpSpa :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
aHelpEng :=	{"Código que individualiza cada uma das   ","Ações de venda.                         "}
PutHelp("PVZ7_CODACV",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
aHelpSpa :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
aHelpEng :=	{"Código do item de campanha a ser        ","considerado para uma venda que contemple","esta ação de venda.                     "}
PutHelp("PVZ7_ITECAM",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Descrição do item de campanha."}
aHelpSpa :=	{"Descrição do item de campanha."}
aHelpEng :=	{"Descrição do item de campanha."}
PutHelp("PVZ7_DESCAM",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe o valor do item de campanha."}
aHelpSpa :=	{"Informe o valor do item de campanha."}
aHelpEng :=	{"Informe o valor do item de campanha."}
PutHelp("PVZ7_VALITE",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
aHelpSpa :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
aHelpEng :=	{"Informe se este item de campanha        ","gerará um orçamento de oficina, peças ou","nenhum orçamento será gerado.           "}
PutHelp("PVZ7_TIPORC",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
aHelpSpa :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
aHelpEng :=	{"Define se o usuário poderá alterar este ","item de campanha durante a venda do     ","veículo, através da rotina de            ","Atendimento."}
PutHelp("PVZ7_ALTVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
aHelpSpa :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
aHelpEng :=	{"Define se este item de campanha é       ","obrigatório, ou seja, se poderá ser     ","excluído durante a venda do veículo,     ","através da rotina de Atendimento.      "}
PutHelp("PVZ7_OBRIGA",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
aHelpSpa :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
aHelpEng :=	{"Define se o valor relacionado ao item de","campanha será agregado ao total da nota ","fiscal ou a despesa com o cliente.       "}
PutHelp("PVZ7_AGRVLR",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
aHelpSpa :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
aHelpEng :=	{"Escolhe o tipo de título a ser informado","no título gerado referente a este item  ","de campanha.                             "}
PutHelp("PVZ7_TIPTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe o tipo de tempo.                "}
aHelpSpa :=	{"Informe o tipo de tempo.                "}
aHelpEng :=	{"Informe o tipo de tempo.                "}
PutHelp("PVZ7_TIPTEM",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o grupo do item (peça).         "}
aHelpSpa :=	{"Informe o grupo do item (peça).         "}
aHelpEng :=	{"Informe o grupo do item (peça).         "}
PutHelp("PVZ7_GRUITE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o código item da peça.          "}
aHelpSpa :=	{"Informe o código item da peça.          "}
aHelpEng :=	{"Informe o código item da peça.          "}
PutHelp("PVZ7_CODITE",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o tipo de serviço.              "}
aHelpSpa :=	{"Informe o tipo de serviço.              "}
aHelpEng :=	{"Informe o tipo de serviço.              "}
PutHelp("PVZ7_TIPSER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o grupo de serviço.             "}
aHelpSpa :=	{"Informe o grupo de serviço.             "}
aHelpEng :=	{"Informe o grupo de serviço.             "}
PutHelp("PVZ7_GRUSER",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o código do serviço.            "}
aHelpSpa :=	{"Informe o código do serviço.            "}
aHelpEng :=	{"Informe o código do serviço.            "}
PutHelp("PVZ7_CODSER",aHelpPor,aHelpEng,aHelpSpa,.T.)   

aHelpPor :=	{"Informe o código da seção da oficina.   "}
aHelpSpa :=	{"Informe o código da seção da oficina.   "}
aHelpEng :=	{"Informe o código da seção da oficina.   "}
PutHelp("PVZ7_CODSEC",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
aHelpSpa :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
aHelpEng :=	{"Informe o código do departamento interno","da Ordem de Serviço.                    "}
PutHelp("PVZ7_DEPINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Código Identificador do atendimento de  ","veículo (venda de veículos).            "}
aHelpSpa :=	{"Código Identificador do atendimento de  ","veículo (venda de veículos).            "}
aHelpEng :=	{"Código Identificador do atendimento de  ","veículo (venda de veículos).            "}
PutHelp("PVZ7_NUMTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe um valor fixo para este serviço."}
aHelpSpa :=	{"Informe um valor fixo para este serviço."}
aHelpEng :=	{"Informe um valor fixo para este serviço."}
PutHelp("PVO6_VALSER",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor := {"Informe o Grupo do Modelo","do Veiculo." }
aHelpSpa := {"Informe o Grupo do Modelo","do Veiculo." }
aHelpEng := {"Informe o Grupo do Modelo","do Veiculo." }
PutHelp("PVZ5_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informe aqui a descricao do grupo"}
aHelpSpa :=	{"Informe aqui a descricao do grupo"}
aHelpEng :=	{"Informe aqui a descricao do grupo"}
PutHelp("PVZ5_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.T.)  

aHelpPor :=	{"Informe Estado do Veiculo"}
aHelpSpa :=	{"Informe Estado do Veiculo"}
aHelpEng :=	{"Informe Estado do Veiculo"}
PutHelp("PVZ5_ESTVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)  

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
