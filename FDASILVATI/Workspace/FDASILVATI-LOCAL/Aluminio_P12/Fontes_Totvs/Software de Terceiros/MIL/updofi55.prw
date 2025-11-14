#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdOFI55  ³ Autor ³ RAFAEL G. SILVA       ³ Data ³ 20/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PATCH FNC 15139/2009                        		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOFI55() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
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
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			IncProc("Analisando Help...")		
			AjustaHelp()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Consultas...")
//			OFIAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Dicionario de Dados...")
//			cTexto += OFIAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Indices...")
//			VEIAtuSIX()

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

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j			:=1
//////////////////////////////////////////////////////
Local cUsaVV1 := ""                                 //
Local cResPB1 := ""                                 //
Local cObrigt := ""                                 //
						                                  //
DbSelectArea("SX3") //USADO  							  	 //
SX3->(DbSetOrder(2))	                               //
If DbSeek('VV1_CHASSI')                             //
	cUsaVV1 := SX3->X3_USADO                         //
EndIf                                               //
                                                    //
DbSelectArea("SX3") //OBRIGATORIO NOS CAMPOS        //
SX3->(DbSetOrder(2))	                               //
If DbSeek('VV1_PESBRU')                             //
	cResPB1 := SX3->X3_RESERV                        //
EndIf                                               //
                                                    //
DbSelectArea("SX3") //pega a prpriedade obrigat     //
SX3->(DbSetOrder(2))	                               //
If DbSeek('VAI_AUTFAT')                             //
	cObrigt := SX3->X3_OBRIGAT                       //
EndIf                                               //
//////////////////////////////////////////////////////

aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'     ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VPE','01','VPE_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2','',cUsaVV1,'','',1,cResPB1,'','','','N','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','02','VPE_CODIGO','C',6,0,'Codigo','Codigo','Code','Codigo Inventario','Codigo Inventario','Counting Code','@!','',cUsaVV1,'GetSx8Num("VPE","VPE_CODIGO")','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','03','VPE_FASE','C',2,0,'Fase Invent','Fase Conteo','Count. Phase','Fase Inventario','Fase Conteo','Counting phase','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','04','VPE_DATINI','D',8,0,'DtIni Invent','Fc Ini Conte','Count.IniDt.','Data Inicio Inventario','Fecha Inicio Conteo','Counting initial date','@D','',cUsaVV1,'DDATABASE','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','05','VPE_HORINI','N',4,0,'HrIni Invent','Hr Ini Conte','Count.IniHr.','Hora Inicio Inventario','Hora Inicio Conteo','Counting final hour','@R 99:99','',cUsaVV1,'val(left(time(),2)+substr(time(),4,2))','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','06','VPE_DATFIN','D',8,0,'DtFin Invent','Fch Final C ','Count.Fin.Dt','Data Final Inventario','Fecha Final Recuento','Counting final date','@D','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','07','VPE_HORFIN','N',4,0,'HrFin Invent','Hr Fin Conte','Count.FimHr.','Hora Final Inventario','Hora Final Conteo','Counting final hour','@R 99:99','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPE','08','VPE_GERAB7','C',1,0,'Gerado SB7','Gener.  SB7 ','SB7 generat.','Gerado SB7','Generado SB7','SB7 generated','@!','',cUsaVV1,'','',1,cResPB1,'','','','N','','','','','','','','','','','','','N','','','','N','N',''})
Aadd(aSX3,{'VPE','09','VPE_VALEST','C',1,0,'Valida Estoq','Valida Estoq','Valida Estoq','Valida contagens c/Estoq ','Valida contagens com Estq','Valida contagens com Estq','@!','',cUsaVV1,'','',0,cResPB1,'','','','N','A','R',cObrigt,'','1=Todas;2=Apenas a 1a.;3=Nao Valida','','','','','','','','','','','','N','N',''})
Aadd(aSX3,{'VPE','10','VPE_QTDCON','C',1,0,'Qtd max Cont','Qtd max cont','Qtd max cont','Qtd maxima de contagens','Qtd maxima de contagens','Qtd maxima de contagens','@!','',cUsaVV1,'','',0,cResPB1,'','','','N','A','R','','','1=3 contagens;2=5 contagens','','','','','','','','','','','','N','N',''})

Aadd(aSX3,{'VPF','01','VPF_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2','',cUsaVV1,'','',1,cResPB1,'','','','N','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','02','VPF_ALMOX','C',2,0,'Armazem','Almacen','Warehouse','Armazem','Sucursal','Warehouse','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','024','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','03','VPF_LOCAC','C',15,0,'Locacao','Alquiler','Location','Locacao','Alquiler','Location','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','04','VPF_NROREL','C',8,0,'Nro Folh/Ite','Nr Plani/Ite','Pag/It. Nbr.','Nro da Folha/Item','Nº de Planilla/Item','Page/Item number','@E 99999999','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','05','VPF_GRUITE','C',4,0,'Grupo Item','Grupo','Grupo','Grupo do Item','Grupo del Item','Item Group ','@!S4','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','06','VPF_CODITE','C',27,0,'Codigo Item ','Cod Item','Item code','Codigo do Item','Codigo del Item','Item code','@!S27','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','07','VPF_QTDEST','N',14,2,'Saldo Atual','Saldo Actual','CurrentBlnce','Saldo Atual','Saldo Actual','Current balance','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','08','VPF_CONTA1','N',14,2,'1a.Contagem','1a Conteo','1st count','1a.Contagem','1a Conteo','1st count','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','09','VPF_CONTA2','N',14,2,'2a.Contagem','2a Conteo','2nd count','2a.Contagem','2a.Contagem','2nd count','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','10','VPF_CONTA3','N',14,2,'3a.Contagem','3a.Contagem','3rd count','3a.Contagem','3a.Contagem','3rd count','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','11','VPF_CONTA4','N',14,2,'4a.Contagem','4a.Contagem','4a.Contagem','4a.Contagem','4a.Contagem','4a.Contagem','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','','','','','N','N',''})
Aadd(aSX3,{'VPF','12','VPF_CONTA5','N',14,2,'5a.Contagem','5a.Contagem','5a.Contagem','5a.Contagem','5a.Contagem','5a.Contagem','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','','','','','N','N',''})
Aadd(aSX3,{'VPF','13','VPF_OKDIG','C',1,0,'Digitacao OK','Digitac. OK','Input OK','Digitacao OK','Digitacion OK ','Input OK','9','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','14','VPF_OK','C',1,0,'Item OK','Item OK','Item OK ','Item OK ','Item OK ','Item OK ','9','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPF','15','VPF_ITEBLO','C',1,0,'Item Bloq','Item Bloq','Item Bloq','Item Bloqueado','Item Bloqueado','Item Bloqueado','@!','',cUsaVV1,'','',1,cResPB1,'','','U','N','A','R','','','1=Sim;0=Nao','','','','','','','','','','','','N','N',''})

Aadd(aSX3,{'VPG','01','VPG_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!','',cUsaVV1,'','',1,cResPB1,'','','','N','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','02','VPG_CODIGO','C',6,0,'Codigo','Codigo','Code','Codigo do Inventario','Codigo del Recuento','Counting Code','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','03','VPG_GRUITE','C',4,0,'Grupo','Grupo','Group','Grupo do Item','Grupo del Item','Item Group','@!S4','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','04','VPG_CODITE','C',27,0,'Cod Item','Cod Item','Item code','Codigo do Item','Codigo del Item','Item code','@!S27','',cUsaVV1,'','',1,cResPB1,'','','','S','V','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','05','VPG_ALMOX','C',2,0,'Armazem','Almacen','Warehouse','Armazem','Almacen','Warehouse','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','06','VPG_LOCAC','C',15,0,'Locacao','Alquiler','Location','Locacao','Alquiler','Location','@!','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','07','VPG_QTDEST','N',14,2,'Saldo Atual','Saldo Actual','CurrentBlnce','Saldo Atual','Saldo Actual','Current balance','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','08','VPG_CONTA','N',14,2,'Contagem','Conteo','Count','Contagem','Conteo','Count','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','09','VPG_DIVERG','N',14,2,'Divergencia','Divergencia','Divergence','Divergencia','Divergencia','Divergence','@E 99,999,999,999.99','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})
Aadd(aSX3,{'VPG','10','VPG_CUSTO','N',14,4,'Custo','Costo','Cost','Custo','Costo','cost','@E 999,999,999.9999','',cUsaVV1,'','',1,cResPB1,'','','','S','','','','','','','','','','','','','N','','','N','N','N',''})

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
Return cTexto/*/
               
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
Return
/*/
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
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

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
              */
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
Return /*/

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

aHelpPor :=	{"Indica se este Tipo de ","Servico é Externo, Interno, ","ou para Oficina."}
aHelpSpa :=	{"Indica se este Tipo de ","Servico é Externo, Interno, ","ou para Oficina."}
aHelpEng :=	{"Indica se este Tipo de ","Servico é Externo, Interno, ","ou para Oficina."}
PutHelp("PVOK_TIPHOR",aHelpPor,aHelpEng,aHelpSpa,.T.) 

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
