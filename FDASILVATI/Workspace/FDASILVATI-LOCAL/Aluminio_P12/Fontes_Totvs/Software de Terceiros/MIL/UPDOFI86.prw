#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ UpdOfi86 ³ Autor ³ Rafael G. da Silva    ³ Data ³ 20/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o  ³ Codigo Analitico Item                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ Siga Oficina (Shark)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteraçõpes³ Boby - Adicionar Help/Mudar nome fonte de UpdCai para atual³±±
±±³           ³ FNC 1016 - 05/03/10                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOfi86() 	// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 		// Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas.
cArqEmp := "SigaMat.Emp"
nModulo		:= 14
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"
ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) ,If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())
	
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
Static Function OFIProc(lEnd,lOpen)           	
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     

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
//			IncProc("Analisando Consultas...")
//			OFIAtuSXB()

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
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
Aadd(aSX2,{'VPK','','VPK020','Giro de Estoque Off-Line','Giro de Estoque Off-Line','Giro de Estoque Off-Line','','E',0,'','','N',14,''})

ProcRegua(Len(aSX2))
dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  */
Static Function OFIAtuSX3()

Local aSX3      := {}
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aEstrut   := {}
Local ni        := 0
Local lSX3	    := .F.
Local cTexto    := ''
Local cAlias    := ''
Local j         :=1            
Local cResVF0   := "" 
Local cUsaVF0   := ""
Local cResVV1   := "" 
Local cUsaVV1   := "" 
Local cResVS1   := "" 
Local cUsaVS1   := "" 

//Cbox nao obrigatorio                     
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VE2_ITETOT')                           
	cResVF0 := SX3->X3_RESERV                   
	cUsaVF0 := SX3->X3_USADO                        
EndIf  
//FILIAL
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_FILIAL')                           
	cResVV1 := SX3->X3_RESERV                   
	cUsaVV1 := SX3->X3_USADO                        
EndIf 
//USADO TABELA VPK
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VS1_CODVEN')                           
	cUsaVS1 := SX3->X3_USADO                        
EndIf 
//RESERV TABELA VPK 
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VS1_HORORC')                           
	cResVS1 := SX3->X3_RESERV                   
EndIf                                          

aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'         ,'X3_DESCSPA'          ,'X3_DESCENG'     ,'X3_PICTURE','X3_VALID'       ,'X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX'               ,'X3_CBOXSPA'            ,'X3_CBOXENG'            ,'X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//Aadd(aSX3,{           ,          ,            ,         ,            ,            ,           ,           ,           ,            ,            ,            ,'@!'        ,          ,          ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,        })
//CAMPOS DA TEBELA VE2
Aadd(aSX3,{'VE2','07','VE2_TIPPEC','C',1,0,'Tipo Peca','Tipo Peca','Tipo Peca','Tipo da Peca','Tipo da Peca','Tipo da Peca','@!S1','PERTENCE("210")',cUsaVF0,,,1,cResVF0,,,,'N',,,,,'0=Pesada;1=Leve;2=Moto','0=Pesada;1=Leve;2=Moto','0=Pesada;1=Leve;2=Moto',,,,,,'S',,,'N','N','N', })
aHelpPor := {"Informe o Tipo da Peca"}
aHelpSpa := {"Informe o Tipo da Peca"}
aHelpEng := {"Informe o Tipo da Peca"}
PutHelp("PVE2_TIPPEC",aHelpPor,aHelpEng,aHelpSpa,.t.)   
//CAMPOS DA TEBELA VPK
Aadd(aSX3,{'VPK','01','VPK_FILIAL','C',2 ,0,'Filial'           ,'Sucursal'    ,'Branch'       ,'Filial'                  ,'Sucursal'                ,'Branch'                  ,'@!S2'                ,,cUsaVV1,,     ,1,cResVV1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','02','VPK_DATMOV','D',8 ,0,'Dt Movimento'     ,'Dt Movimento','Dt Movimento' ,'Data Movimento'          ,'Data Movimento'          ,'Data Movimento'          ,'@D'                  ,,cUsaVS1,,     ,1,cResVS1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','03','VPK_CODMAR','C',3 ,0,'Marca'            ,'Marca'       ,'Marca'        ,'Marca'                   ,'Marca'                   ,'Marca'                   ,'@!'                  ,,cUsaVS1,,'VE1',1,cResVS1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','04','VPK_GRUPO' ,'C',4 ,0,'Grupo'            ,'Grupo'       ,'Grupo'        ,'Grupo'                   ,'Grupo'                   ,'Grupo'                   ,'@!'                  ,,cUsaVS1,,'SBM',1,cResVS1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','05','VPK_CODCAI','C',6 ,0,'C.A.I.'           ,'C.A.I.'      ,'C.A.I.'       ,'Código Analítico do Item','Código Analítico do Item','Código Analítico do Item','@E 999999'           ,,cUsaVS1,,     ,1,cResVS1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','06','VPK_QTDEST','N',14,2,'Qtde Estoque'     ,'Qtde Estoque','Qtde Estoque' ,'Quantidade Estoque'      ,'Quantidade Estoque'      ,'Quantidade Estoque'      ,'@E 99,999,999,999.99',,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','07','VPK_CUSEST','N',14,4,'Custo Estoq.'     ,'Custo Estoq.','Custo Estoq.' ,'Custo Estoque'           ,'Custo Estoque'           ,'Custo Estoque'           ,'@E 999,999,999.9999' ,,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','08','VPK_QTDVDA','N',14,2,'Qtde Venda'       ,'Qtde Venda'  ,'Qtde Venda'   ,'Quantidade Vendas'       ,'Quantidade Vendas'       ,'Quantidade Vendas'       ,'@E 99,999,999,999.99',,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','09','VPK_CUSVDA','N',14,4,'Custo Venda'      ,'Custo Venda' ,'Custo Venda'  ,'Custo Vendas'            ,'Custo Vendas'            ,'Custo Vendas'            ,'@E 999,999,999.9999' ,,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','10','VPK_VALVDA','N',14,2,'Vlr Venda'        ,'Vlr Venda'   ,'Vlr Venda'    ,'Valor Vendas'            ,'Valor Vendas'            ,'Valor Vendas'            ,'@E 99,999,999,999.99',,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','11','VPK_VALLIQ','N',14,2,'Vlr Liquido'      ,'Vlr Líquido' ,'Vlr Líquido'  ,'Valor Líquido'           ,'Valor Líquido'           ,'Valor Liquido'           ,'@E 99,999,999,999.99',,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })
Aadd(aSX3,{'VPK','12','VPK_PRZMED','N', 4,0,'Prazo Medio'      ,'Prazo Médio' ,'Prazo Médio'  ,'Prazo Médio'             ,'Prazo Médio'             ,'Prazo Medio'             ,'@E 9999'             ,,cUsaVS1,,     ,1,cResVS1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N', })

aHelpPor := {"Informe a Filial"}
aHelpSpa := {"Informe a Filial"}
aHelpEng := {"Informe a Filial"}
PutHelp("PVPK_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.t.)     

aHelpPor :=	{"Informe a Data do Movimento"}
aHelpSpa :=	{"Informe a Data do Movimento"}
aHelpEng := {"Informe a Data do Movimento"}
PutHelp("PVPK_DATMOV",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor := {"Informe a Marca"}
aHelpSpa := {"Informe a Marca"}
aHelpEng := {"Informe a Marca"}
PutHelp("PVPK_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor := {"Informe o Grupo"}
aHelpSpa := {"Informe o Grupo"}
aHelpEng := {"Informe o Grupo"}
PutHelp("PVPK_GRUPO",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Código Analítico do Item"}
aHelpSpa :=	{"Informe o Código Analítico do Item"}	
aHelpEng := {"Informe o Código Analítico do Item"}
PutHelp("PVPK_CODCAI",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe a Quantidade de Estoque"}
aHelpSpa := {"Informe a Quantidade de Estoque"}	
aHelpEng := {"Informe a Quantidade de Estoque"} 
PutHelp("PVPK_QTDEST",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Custo de Estoque"}
aHelpSpa :=	{"Informe o Custo de Estoque"}
aHelpEng := {"Informe o Custo de Estoque"}
PutHelp("PVPK_CUSEST",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe a Quantidade de Vendas"}
aHelpSpa :=	{"Informe a Quantidade de Vendas"}
aHelpEng := {"Informe a Quantidade de Vendas"}
PutHelp("PVPK_QTDVDA",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Custo das Vendas"}
aHelpSpa :=	{"Informe o Custo das Vendas"}	
aHelpEng :=	{"Informe o Custo das Vendas"} 
PutHelp("PVPK_CUSVDA",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Valor das Vendas"}
aHelpSpa :=	{"Informe o Valor das Vendas"}	
aHelpEng :=	{"Informe o Valor das Vendas"} 
PutHelp("PVPK_VALVDA",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Valor Líquido"}
aHelpSpa :=	{"Informe o Valor Líquido"}	
aHelpEng :=	{"Informe o Valor Líquido"} 
PutHelp("PVPK_VALLIQ",aHelpPor,aHelpEng,aHelpSpa,.t.)  

aHelpPor :=	{"Informe o Prazo Médio"}
aHelpSpa :=	{"Informe o Prazo Médio"}
aHelpEng :=	{"Informe o Prazo Médio"} 
PutHelp("PVPK_PRZMED",aHelpPor,aHelpEng,aHelpSpa,.t.)  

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
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}
Aadd(aSIX,{'VPK','1','VPK_FILIAL+DTOS(VPK_DATMOV)+VPK_GRUPO+VPK_CODCAI','Data Movimento + Grupo + CAI','Data Movimento + Grupo + CAI','Data Movimento + Grupo + CAI','S','','','S'})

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
/*
Static Function OFIAtuSX6() 
Local cMail := GetNewPar("MV_EMCONTA")
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_EMGARAN")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_EMGARAN"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "E-mail do usuario que sera avisado quando o valor"
			SX6->X6_DSCSPA	 := SX6->X6_DESCRIC
			SX6->X6_DSCENG	 := SX6->X6_DESCRIC
			SX6->X6_DESC1   := "acumulado atingir o percentual informado no cadast"
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := "ro de valores de garantia por periodo."
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := cMail
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
		MsUnLock()
	EndIf 
	
		If !DbSeek(xFilial("SX6")+"MV_EXCTTPG")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_EXCTTPG"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Tipos de Tempo Garantia que nao serao considerados"
			SX6->X6_DSCSPA	 := SX6->X6_DESCRIC
			SX6->X6_DSCENG	 := SX6->X6_DESCRIC
			SX6->X6_DESC1   := "no valor acumulado para envio de garantias (PECAS "
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := "e SERVICOS). Ex. G2  /G3  /"
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
		MsUnLock()
	EndIf 
		If !DbSeek(xFilial("SX6")+"MV_EXCTTPR")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_EXCTTPR"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Tipos de Tempo Recall que nao serao considerados  "
			SX6->X6_DSCSPA	 := SX6->X6_DESCRIC
			SX6->X6_DSCENG	 := SX6->X6_DESCRIC
			SX6->X6_DESC1   := "no valor acumulado para envio de garantias (PECAS)"
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := " Ex. R1  /R2  /"
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2

		MsUnLock()
	EndIf 
	
	
	
Return
/*       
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 

Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}
Aadd(aSXB,{'EG2','1','01','DB','Grupo de Formulas','Grupo de Formulas','Formulas Group','VEG',''})
Aadd(aSXB,{'EG2','2','01','01','Codigo de Formulas','Codigo de Formulas','Formulas Code','',''})
Aadd(aSXB,{'EG2','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'EG2','4','01','01','Codigo da Formula','Codigo da Formula','Formula Code','VEG_CODIGO',''})
Aadd(aSXB,{'EG2','4','01','02','Descricao','Descripcion','Description','VEG_DESCRI',''})
Aadd(aSXB,{'EG2','5','01','  ','','','','VEG->VEG_CODIGO',''})
Aadd(aSXB,{'EG2','6','01','  ','','','','VEG->VEG_GRUFOR $ "04"',''})


dbSelectArea("SXB")
dbSetOrder(1)
DbSeek(Left("EG2"+SPACE(6),6))
While !eof() .and. Alltrim(SXB->XB_ALIAS) == "EG2"
	RecLock("SXB",.F.,.T.)
		dbdelete()
	MsUnlock()
   dbSelectArea("SXB")
	DBSkip()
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
Return*/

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
