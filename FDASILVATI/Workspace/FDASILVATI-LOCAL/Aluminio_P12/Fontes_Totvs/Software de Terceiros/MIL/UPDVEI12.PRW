#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdVEI12  ³ Autor ³Andre Luis Almeida     ³ Data ³ 30/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas                   					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Veiculos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdVEI12() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
							    //"Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas".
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

ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| VEIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIProc(lEnd)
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
			nModulo := 11 //SIGAVEI
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(11)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Indices...")
			VEIAtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Perguntes...")
			VEIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			VEIAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			VEIAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += VEIAtuSX3()
			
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
						SX6->X6_CONTEUD := LEFT(SX6->X6_CONTEUD,12)+"VEI12"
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
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local nj      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local lVAMCid := .f.
DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(xFilial("SX6")+"MV_CADCVAM")
	If Alltrim(SX6->X6_CONTEUD) == "S"
		lVAMCid := .t.
	EndIf
EndIf
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD"}
Aadd(aSX3,{'SF2','F2','F2_PREFORI','C',3,0,'Pref Origem','Pref Origem','Pref Origem','Prefixo de Origem','Prefixo de Origem','Prefixo de Origem','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(132)+Chr(128),'','','','N','A','R','','','','','','','','','','','','','','','',''})
Aadd(aSX3,{'SE1','E1','E1_PREFORI','C',3,0,'Pref Origem','Pref Origem','Pref Origem','Prefixo de Origem','Prefixo de Origem','Prefixo de Origem','@!','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(132)+Chr(128),'','','','N','A','R','','','','','','','','','','','','','','','',''})
Aadd(aSX3,{'SD1','D1','D1_CONBAR','C',1,0,'Conferencia','Conferencia','Conferencia','Conferencia Cod.Barras','Conferencia Cod.Barras','Conferencia Cod.Barras','','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(132)+Chr(128),'','','','N','V','R','','','','','','','','','','','N','','','N','N','N'})
Aadd(aSX3,{'SBM','BM','BM_FORMUL','C',6,0,'Formula','Formula','Formula','Formula','Formula','Formula','@!','Vazio().or.(FG_STRZERO("M->BM_FORMUL",6).and.FG_Seek("VEG","M->BM_FORMUL").and.FG_VPREGRU())',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','VEG',1,Chr(132)+Chr(128),'','','','N','','','','','','','','','','','','','S','','','N','N','N'})
Aadd(aSX3,{'SFJ','04','FJ_FORPED','C',2,0,'Forma Ped','Forma Ped','Forma Ped','Forma Pedido','Forma Pedido','Forma Pedido','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(132)+Chr(128),'','','','N','V','R','','','','','','','','','','','N','','','N','N','N'})
If lVAMCid
	DbSelectArea("SX3")
	DbSetOrder(2)
	DbSeek("A1_MUN")
	cOrd1 := strzero(Val(SX3->X3_ORDEM)-1,2)
	cRes1 := SX3->X3_RESERV
	DbSeek("A2_MUN")
	cOrd2 := strzero(Val(SX3->X3_ORDEM)-1,2)
	cRes2 := SX3->X3_RESERV
	Aadd(aSX3,{'SA1',,'A1_MUN',,,,,,,,,,,'FS_VLCIDEST(3)',,,'VAM',,,,,,,,,,,,,,,,,,,,,,,,})
	Aadd(aSX3,{'SA1',,'A1_EST',,,,,,,,,,,'FS_VLCIDEST(3)',,,,,,,,,,,,,,,,,,,,,,,,,,,})
	Aadd(aSX3,{'SA1',cOrd1,'A1_IBGE','C',11,0,'Cod.IBGE','Cod.IBGE','Cod.IBGE','Codigo do IBGE','Codigo do IBGE','Codigo do IBGE','@!','FS_VLCIDEST(4).and.(vazio().or.ExistCpo("VAM"))',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','AM1',1,cRes1,'','','','N','A','R','','','','','','','','','','1','','','','','',''})
	Aadd(aSX3,{'SA2',,'A2_MUN',,,,,,,,,,,'FS_VLCIDEST(5)',,,'VAM',,,,,,,,,,,,,,,,,,,,,,,,})
	Aadd(aSX3,{'SA2',,'A2_EST',,,,,,,,,,,'FS_VLCIDEST(5)',,,,,,,,,,,,,,,,,,,,,,,,,,,})
	Aadd(aSX3,{'SA2',cOrd2,'A2_IBGE','C',11,0,'Cod.IBGE','Cod.IBGE','Cod.IBGE','Codigo do IBGE','Codigo do IBGE','Codigo do IBGE','@!','FS_VLCIDEST(6).and.(vazio().or.ExistCpo("VAM"))',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','AM1',1,cRes2,'','','','N','A','R','','','','','','','','','','1','','','','','',''})
EndIf
Aadd( aSX3 , { 'VV9','31','VV9_NUMNFI','C',9,0,'Nro NFiscal',,,'Nro NFiscal',,,"@!",,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_NUMNFI"),"")',,,,,,'U','S','V','V',,,,,,,,'POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_NUMNFI")',,,,,,,, } )
Aadd( aSX3 , { 'VV9','32','VV9_SERNFI','C',3,0,'Serie NF',,,'Serie NF',,,"@!",,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_SERNFI"),"")',,,,,,'U','S','V','V',,,,,,,,'POSICIONE("VV0",1,xFilial("VV0")+VV9->VV9_NUMATE,"VV0_SERNFI")',,,,,,,, } )
Aadd( aSX3 , { 'VV9',,'VV9_TELVIS',,,,,,,,,,,,,'if(!Inclui,POSICIONE("SA1",1,xFilial("SA1")+VV9->VV9_CODCLI+VV9->VV9_LOJA,"A1_TEL"),"")',,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VO3',,'VO3_NUMDOC',,9,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VO3',,'VO3_FUNFEC',,,,,,,,,,,'FG_Seek("VAI","M->VO3_FUNFEC",1,.f.)',,,,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VO4',,'VO4_FUNFEC',,,,,,,,,,,'FG_Seek("VAI","M->VO4_FUNFEC",1,.f.)',,,,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VSL',,'VSL_CODINC',,,,,,,,,,,'Existchav("VSL",VE1->VE1_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FG_EK("VSL") .and. FS_GETINCON()',,,,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VSP',,'VSP_CODINC',,,,,,,,,,,'FG_Seek("VSL","M->VSO_CODMAR+M->VSP_CODGRU+M->VSP_CODINC",1,.f.,"VSP_DESINC","VSL_DESINC")',,,,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VG8',,'VG8_CHASSI',,,,,,,,,,,,,'if(!Inclui,Posicione("VV1",1,xFilial("VV1")+VG8->VG8_CHAINT,"VV1_CHASSI"),"")',,,,,,,,,,,,,,,,,,,,,,,,, } )
Aadd( aSX3 , { 'VG8','64','VG8_OBSERV','M',100,0,'OBSERVACAO','OBSERVACAO','NOTE','OBSERVACAO','OBSERVACAO','NOTE','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'E_MSMM(VG8->VG8_OBSMEM,100)','',1,Chr(254)+Chr(192),'','','','N','A','V','','','','','','','','','','','S','','','N','N','N'})
Aadd( aSX3 , { 'VV0','13','VV0_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Numero do Chassi','Numero de Chasis','Chassis Number','@!S25','GETKEYVEI(M->VV0_CHASSI,2) .AND. DADOS017()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,POSICIONE("VVA",1,xFilial("VVA")+VV0->VV0_NUMTRA,"VVA_CHASSI"),"")','V13',1,Chr(151)+Chr(128),'','','','S','A','V','','','','','','','M->VV0_SIMULA == "0"','POSICIONE("VVA",1,xFilial("VVA")+VV0->VV0_NUMTRA,"VVA_CHASSI")','','','S','','','N','N','N'})
Aadd( aSX3 , { 'VV0','39','VV0_IMPOST','N',12,2,'Impostos',,,'Impostos',,,'@E 999,999,999.99','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(129)+Chr(128),'','','','S','','','','','','','','','','','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VGA','49','VGA_OBSERV','M',80,0,'OBSERVACAO','OBSERVACAO','NOTE','OBSERVACAO','OBSERVACAO','NOTE','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'E_MSMM(VGA->VGA_OBSMEM,80)','',1,Chr(254)+Chr(192),'','','','N','A','V','','','','','','','','','','','S','','','N','N','N'})
Aadd( aSX3 , { 'VSK','01','VSK_FILIAL','C',2,0,'Filial','Sucursal','Branch','FILIAL','Sucursal','BRANCH','@E 99','',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(128)+Chr(128),'','','','N','','','','','','','','','','','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VSK','02','VSK_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_EK("VSK").And.FG_Seek("VE1","M->VSK_CODMAR",1,.f.,"VSK_DESMAR","VE1_DESMAR")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','VE1',1,Chr(129)+Chr(128),'','','','S','','','','','','','','','Inclui','','','','S','','','S','N','N' })
Aadd( aSX3 , { 'VSK','03','VSK_DESMAR','C',30,0,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Trademark Description','@!S30','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,Posicione("VE1",1,xFilial("VE1")+VSK->VSK_CODMAR,"VE1_DESMAR"),"")','',1,Chr(128)+Chr(128),'','','','N','V','V','','','','','','','','Posicione("VE1",1,xFilial("VE1")+VSK->VSK_CODMAR,"VE1_DESMAR")','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VSK','04','VSK_CODGRU','C',3,0,'Cod Grupo','Cod Grupo','Group Code','Cod Grp do Inconveniente','Cod Grp de Inconveniente','Inconvenient group code','@!S3','FG_STRZERO("M->VSK_CODGRU",3).and.FG_EK("VSK")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),'','',1,Chr(129)+Chr(128),'','','','S','','','','','','','','','Vazio()','','','','S','','','S','N','N' })
Aadd( aSX3 , { 'VSK','05','VSK_DESGRU','C',3,0,'Descr Grupo','Descr Grupo','Group Descr.','Descr Grp do Inconvenient','Descr Grp de Inconvenient','Inconvenient group descr.','@!S30','NaoVazio()',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'','',1,Chr(147)+Chr(128),'','','','S','','','','','','','','','','','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VEM',,'VEM_CENCUS',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'Posicione("CTT",1,xFilial("CTT")+VEM->VEM_CENCUS,"CTT_DESC01")',,,,,,,,})
Aadd( aSX3 , { 'VEM',,'VEM_DESCCC',,,,,,,,,,,,,'if(!Inclui,POSICIONE("CTT",1,xFilial("CTT")+VEM->VEM_CENCUS,"CTT_DESC01"),"")',,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd( aSX3 , { 'VE4',,'VE4_CENCUS',,,,,,,,,,,'Vazio().or.FG_Valida(Nil,"CTTT1M->VE4_CENCUS*")',,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd( aSX3 , { 'VS1',,'VS1_CENCUS',,,,,,,,,,,'Vazio().or.FG_Valida(Nil,"CTTT1M->VS1_CENCUS*","M->VS1_DESCCC:=CTT->CTT_DESC01")',,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd( aSX3 , { 'VS1',,'VS1_DESCCC',,,,,,,,,,,,,'if(!Inclui,POSICIONE("CTT",1,xFilial("CTT")+VS1->VS1_CENCUS,"CTT_DESC01"),"")',,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd( aSX3 , { 'VV1','98','VV1_RESERV','C',1,0,'Reservado',,,'Reservado',,,'@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(147)+Chr(128),'','','','S','','','','','0=Nao;1=Sim','','','','','','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VAI',,'VAI_CODTEC',,,,,,,,,,,,,,,,,,,,,,,,,,,,,'Inclui',,,,,,,,,})
Aadd( aSX3 , { 'VAI','33','VAI_AUTFAT','C',1,0,'Aut.Fat. Vei',,,'Aut.Fat. Vei',,,'@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(147)+Chr(128),'','','','S','','','','','0=Nao;1=Sim','','','','','','','','S','','','N','N','N' })
Aadd( aSX3 , { 'VAI','34','VAI_PEDAPR','C',1,0,'Ped. Aprovac',,,'Ped. Aprovac',,,'@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'','',1,Chr(147)+Chr(128),'','','','S','','','','','0=Nao;1=Sim','','','','','','','','S','','','N','N','N' })
Aadd(aSX3  , { 'VS9','06','VS9_DATPAG', , , , , , , , , , ,'M->VS9_DATPAG>=DDATABASE', , , , , , , , , , , , , , , , , , , , , , , , , , , })
Aadd(aSX3  , { 'VVF','17','VVF_SERNFI', , , , , , , , , , ,'VM000VERNF(M->VVF_NUMNFI+M->VVF_SERNFI+M->VVF_CODFOR+M->VVF_LOJA)', , , , , , , , , , , , , , , , , , , , , , , , , , , })
DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("VV6_CHAINT")
cRes1 := SX3->X3_RESERV
Aadd(aSX3  , { 'VV6','05','VV6_CODOPC', , , , , , , , , , , , , , , ,cRes1, , , , , , , , , , , , , , , , , , , , , , })
Aadd( aSX3 , {'VVA'       ,'C8'      ,'VVA_BONUS' ,'N'      ,12          ,2           ,'Vlr Bonus' ,           ,           ,'Valor do Bonus' ,            ,            ,'@E 999,999,999.99',''        ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),''          ,''     ,1         ,Chr(128)+Chr(128),''        ,''          ,''         ,'N'        ,''         ,''          ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         ,''      ,''          ,''         ,''          ,'N'         ,'N'        })
Aadd( aSX3 , {'VVA'       ,'C9'      ,'VVA_FRETE' ,'N'      ,12          ,2           ,'Vlr Frete' ,           ,           ,'Valor do Frete' ,            ,            ,'@E 999,999,999.99',''        ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),''          ,''     ,1         ,Chr(128)+Chr(128),''        ,''          ,''         ,'N'        ,''         ,''          ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         ,''      ,''          ,''         ,''          ,'N'         ,'N'        })
Aadd( aSX3 , {'VVA'       ,'D0'      ,'VVA_REBATE','N'      ,12          ,2           ,'Vlr Rebate',           ,           ,'Valor do Rebate',            ,            ,'@E 999,999,999.99',''        ,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),''          ,''     ,1         ,Chr(128)+Chr(128),''        ,''          ,''         ,'N'        ,''         ,''          ,''          ,''          ,''       ,''          ,''          ,''          ,''       ,''         ,''         ,''         ,''      ,''          ,''         ,''          ,'N'         ,'N'        })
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
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSIX()
	DbSelectArea("SIX")
	DbSetOrder(1)
	DbSeek("VV92")
	RecLock("SIX",.f.)
		(SIX->F3) := "SA1"
	MsUnLock()       
Return
                                                   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If DbSeek(xFilial("SX6")+"MV_FATMIN")
		RecLock("SX6",.f.)
			SX6->X6_TIPO := "N"
		MsUnLock()
	EndIf
	If !DbSeek(xFilial("SX6")+"MV_CADCVAM")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_CADCVAM"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "UTILIZA O CADASTRO DE CIDADES (VAM)"
			SX6->X6_DESC1   := "EXEMPLO: S"
			SX6->X6_CONTEUD := "N"
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME    := "S"
		MsUnLock()
	EndIf
Return
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 
Aadd( aSX1 , { 'OFI410','03',,,,,,,,,,'NaoVazio().and.FG_SEEK("VEG","MV_PAR03",1,.F.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFI600','02',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'@R 99:99',} )
Aadd( aSX1 , { 'OFI600','04',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'@R 99:99',} )
Aadd( aSX1 , { 'OFI130','02','Grupo do Modelo ?',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFP080','02',,,,,,,,,,'NaoVazio()',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFR250','10',,,,,,,,,,'OFR250VCOL()',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OIA280','03',,,,,,,,,,'(MV_PAR03 >= MV_PAR02)',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFP120','01',,,,,,,,,,'Val(MV_PAR01) <13.AND.(Val(MV_PAR01) >0)',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFP120','03',,,,,,,,,,'(Val(MV_PAR02) > 1999)',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFP130','03',,,,,,,,,,'FG_SEEK("VEG","MV_PAR03",1,.f.).AND.(VEG->VEG_GRUFOR=="04")',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,} )
Aadd( aSX1 , { 'OFR580','01','Periodo por','','','mv_ch1','N',1,0,1,'C','','mv_par01','Data Abertura','','','','','Data Status','','','','','','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','02','Data Inicial','','','mv_ch2','D',8,0,0,'G','','mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','03','Data Final','','','mv_ch3','D',8,0,0,'G','','mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','04','Status OS','','','mv_ch4','N',1,0,1,'C','','mv_par04','Faturadas','','','','','Nao-Faturadas','','','','','Todos','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','05','Cliente:de','','','mv_ch5','C',6,0,0,'G','','mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','SA1','','','','',''} )
Aadd( aSX1 , { 'OFR580','06','Loja:de','','','mv_ch6','C',2,0,0,'G','','mv_par06','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','07','Cliente:ate','','','mv_ch7','C',6,0,0,'G','','mv_par07','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','SA1','','','','',''} )
Aadd( aSX1 , { 'OFR580','08','Loja:ate','','','mv_ch8','C',2,0,0,'G','','mv_par08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
Aadd( aSX1 , { 'OFR580','09','Placa:de','','','mv_ch9','C',7,0,0,'C','','mv_par09','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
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
±±³Fun‡…o    ³VEIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - Consultas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
Aadd( aSXB , { 'VAI1  ','6','01','' } )
Aadd( aSXB , { 'VAI1  ','7','01','' } )
Aadd( aSXB , { 'VAI1  ','7','02','' } )
dbSelectArea("SXB")
DbSetOrder(1)
For ni:= 1 To Len(aSXB)
	if DbSeek(aSXB[ni,1]+aSXB[ni,2]+aSXB[ni,3]+aSXB[ni,4])
		RecLock("SXB",.f.,.t.)
        dbdelete()
		MsUnLock()
	endif
Next ni
aSXB := {}
Aadd( aSXB , { 'V06   ','6','01','01',,,,'VO6->VO6_GRUSER == M->VO4_GRUSER .and. ( Empty(VO6->VO6_CODMAR) .or. VO6->VO6_CODMAR == VE1->VE1_CODMAR )', } )
Aadd( aSXB , { 'VS3   ','6','01','01',,,,'VOS->VOS_CODMAR == VV1->VV1_CODMAR .or. Empty(VOS->VOS_CODMAR)',})
Aadd( aSXB , { 'VS3   ','4','01','03','Marca',,,'VOS->VOS_CODMAR',})
Aadd( aSXB , { 'VS3   ','4','02','03','Marca',,,'VOS->VOS_CODMAR',})
Aadd( aSXB , { 'A1A   ','1','01','DB','Habilidades Produtiv','Habilidades Mecanico','Mechanic Qualific.','VAI',''})
Aadd( aSXB , { 'A1A   ','2','01','01','Funcionario+Servico','Empleado+Servicio','Employee+Service','',''})
Aadd( aSXB , { 'A1A   ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01',''})
Aadd( aSXB , { 'A1A   ','4','01','01','Funcionario','Empleado','Employee','VAI_CODTEC',''})
Aadd( aSXB , { 'A1A   ','4','01','02','Nome','Nombre','Name','VAI_NOMTEC',''})
Aadd( aSXB , { 'A1A   ','5','01','','','','','VAI->VAI_CODTEC',''})
Aadd( aSXB , { 'A1A   ','6','01','','','','','VAI->VAI_FUNPRO == "1".And.FG_HABPRO(VAI->VAI_CODTEC,VV1->VV1_CODMAR,M->VO4_CODSER,.f.)',''})
Aadd( aSXB , { 'A1B   ','1','01','DB','Habilidades Produtiv','Habilidades Product.','Productive skills','VAI',''})
Aadd( aSXB , { 'A1B   ','2','01','01','Funcionario+Servico','Empleado+Servicio','Employee + Service','',''})
Aadd( aSXB , { 'A1B   ','4','01','01','Funcionario','Empleado','Employee','VAI_CODTEC',''})
Aadd( aSXB , { 'A1B   ','4','01','02','Nome','Nombre','Name','VAI_NOMTEC',''})
Aadd( aSXB , { 'A1B   ','4','01','03','Marca',,,'VOS->VOS_CODMAR',})
Aadd( aSXB , { 'A1B   ','4','02','03','Marca',,,'VOS->VOS_CODMAR',})
Aadd( aSXB , { 'A1B   ','5','01','','','','','VAI->VAI_CODTEC',})
Aadd( aSXB , { 'A1B   ','6','01','01',,,,'VOS->VOS_CODMAR == VV1->VV1_CODMAR .or. Empty(VOS->VOS_CODMAR)',})
Aadd( aSXB , { 'VI3   ','1','01','DB','Centro de Custo',,,'CTT',''})
Aadd( aSXB , { 'VI3   ','4','01','01','Codigo',,,'CTT_CUSTO',''})
Aadd( aSXB , { 'VI3   ','4','01','02','Descricao',,,'CTT_DESC01',''})
Aadd( aSXB , { 'VI3   ','5','01','  ','Codigo',,,'CTT->CTT_CUSTO',''})
Aadd( aSXB , { 'VI3   ','5','02','  ','Descricao',,,'CTT->CTT_DESC01',''})
Aadd( aSXB , { 'V01   ','1','01','DB','Ordem de Servico',,,'VO1','' } )
Aadd( aSXB , { 'V01   ','2','01','01','Ordem de Servico',,,'','' } )
Aadd( aSXB , { 'V01   ','2','02','05','Data Abertura',,,'','' } )
Aadd( aSXB , { 'V01   ','2','03','06','Placa',,,'','' } )
Aadd( aSXB , { 'V01   ','2','04','08','Chassi',,,'','' } )
Aadd( aSXB , { 'V01   ','4','01','01','Ordem de Servico',,,'VO1_NUMOSV','' } )
Aadd( aSXB , { 'V01   ','4','01','02','Data Abertura',,,'VO1_DATABE','' } )
Aadd( aSXB , { 'V01   ','4','01','03','Marca',,,'VO1_CODMAR','' } )
Aadd( aSXB , { 'V01   ','4','01','04','Placa',,,'VO1_PLAVEI','' } )
Aadd( aSXB , { 'V01   ','4','01','05','Chassi',,,'VO1_CHASSI','' } )
Aadd( aSXB , { 'V01   ','4','02','01','Ordem de Servico',,,'VO1_NUMOSV','' } )
Aadd( aSXB , { 'V01   ','4','02','02','Data Abertura',,,'VO1_DATABE','' } )
Aadd( aSXB , { 'V01   ','4','02','03','Marca',,,'VO1_CODMAR','' } )
Aadd( aSXB , { 'V01   ','4','02','04','Placa',,,'VO1_PLAVEI','' } )
Aadd( aSXB , { 'V01   ','4','02','05','Chassi',,,'VO1_CHASSI','' } )
Aadd( aSXB , { 'V01   ','4','03','01','Ordem de Servico',,,'VO1_NUMOSV','' } )
Aadd( aSXB , { 'V01   ','4','03','02','Data Abertura',,,'VO1_DATABE','' } )
Aadd( aSXB , { 'V01   ','4','03','03','Marca',,,'VO1_CODMAR','' } )
Aadd( aSXB , { 'V01   ','4','03','04','Placa',,,'VO1_PLAVEI','' } )
Aadd( aSXB , { 'V01   ','4','03','05','Chassi',,,'VO1_CHASSI','' } )
Aadd( aSXB , { 'V01   ','4','04','01','Ordem de Servico',,,'VO1_NUMOSV','' } )
Aadd( aSXB , { 'V01   ','4','04','02','Data Abertura',,,'VO1_DATABE','' } )
Aadd( aSXB , { 'V01   ','4','04','03','Marca',,,'VO1_CODMAR','' } )
Aadd( aSXB , { 'V01   ','4','04','04','Placa',,,'VO1_PLAVEI','' } )
Aadd( aSXB , { 'V01   ','4','04','05','Chassi',,,'VO1_CHASSI','' } )
Aadd( aSXB , { 'V01   ','5','01','  ','',,,'VO1->VO1_NUMOSV','' } )
dbSelectArea("SXB")
DbSetOrder(1)
For ni:= 1 To Len(aSXB)
	DbSeek(aSXB[ni,1]+aSXB[ni,2]+aSXB[ni,3]+aSXB[ni,4])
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
