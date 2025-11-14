#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdOFI58  ³ Autor ³ RAFAEL G. SILVA       ³ Data ³ 03/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ FNC 00000016538                             		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdOFI58() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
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
//			IncProc("Analisando Help...")		
//			AjustaHelp()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			OFIAtuSXB()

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

Aadd(aSX2,{'VJA','','VJA990','HISTORICO DA DEMANDA-GM','HISTORICO DA DEMANDA-GM','HISTORICO DA DEMANDA-GM','','E',0,'','','S',14,''})
Aadd(aSX2,{'VJ9','','VJ9990','APLICACAO DO SERVICO-GM','APLICACAO DO SERVICO-GM','APLICACAO DO SERVICO-GM','','E',0,'','','S',14,''})
Aadd(aSX2,{'VIV','','VIV990','Nota Fiscal Veiculos GM','Nota Fiscal Veiculos GM','Nota Fiscal Veiculos GM','','E',0,'','','N',14,''})
Aadd(aSX2,{'VJ1','','VJ1990','PROGRESSO PEDIDO VEICULOS','PROGRESSO PEDIDO VEICULOS','PROGRESSO PEDIDO VEICULOS','','E',0,'','','S',14,''})
Aadd(aSX2,{'VJ2','','VJ2990','RETORNO AVISO VENDA VEICULO','RETORNO AVISO VENDA VEICULO','RETORNO AVISO VENDA VEICULO','','E',0,'','','S',14,''})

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

aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'     ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VJA','01','VJA_FILIAL'    ,'C'    ,2     ,0     ,'Filial'          ,'Sucursal'        ,'Branch'          ,'Filial'                     ,'Sucursal'                    ,'Branch'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','02','VJA_CODMAR'    ,'C'    ,3     ,0     ,'Marca'           ,'Marca'           ,'Brand'           ,'Marca'                      ,'Marca'                       ,'Brand'                       ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','03','VJA_COD'       ,'C'    ,15    ,0     ,'Codigo Item'     ,'Codigo Item'     ,'Item Code'       ,'Codigo Item'                ,'Codigo Item'                 ,'Item Code'                   ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','04','VJA_ANOPER'    ,'C'    ,4     ,0     ,'Ano'             ,'Ano'             ,'Year'            ,'Ano'                        ,'Ano'                         ,'Year'                        ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','05','VJA_MESPER'    ,'C'    ,2     ,0     ,'Mes'             ,'Mes'             ,'Month'           ,'Mes'                        ,'Mes'                         ,'Month'                       ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','06','VJA_QTDVEN'    ,'N'    ,7     ,0     ,'Quant Vendid'    ,'Cant Vendida'    ,'Quant. Sold'     ,'Quant Vendid'               ,'Cant Vendida'                ,'Quant. Sold'                 ,'@E 9999999'           ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','07','VJA_VENPER'    ,'N'    ,7     ,0     ,'Vendida Perd'    ,'Vendida Perd'    ,'Sold Lost'       ,'Vendida Perd'               ,'Vendida Perd'                ,'Sold Lost'                   ,'@E 9999999'           ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJA','08','VJA_INDICE'    ,'C'    ,6     ,0     ,'Indice'          ,'Indice'          ,'Index'           ,'Indice'                     ,'Indice'                      ,'Index'                       ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })

Aadd(aSX3,{'VJ9','01','VJ9_FILIAL'    ,'C'    ,2     ,0     ,'Filial'          ,'Sucursal'        ,'Branch'          ,'Filial'                     ,'Sucursal'                    ,'Branch'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','02','VJ9_CODMAR'    ,'C'    ,3     ,0     ,'Marca'           ,'Marca'           ,'Brand'           ,'Marca'                      ,'Marca'                       ,'Brand'                       ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','03','VJ9_CODSER'    ,'C'    ,15    ,0     ,'Servico'         ,'Servicio'        ,'Service'         ,'Servico'                    ,'Servicio'                    ,'Service'                     ,'@!'                   ,'FG_SEEK("VO6","M->VJ9_CODMAR+M->VJ9_CODSER",2,.F.)'    ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,'VO7'  ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','04','VJ9_APLICA'    ,'C'    ,6     ,0     ,'Aplicacao'       ,'Aplicacion'      ,'Application'     ,'Aplicacao'                  ,'Aplicacion'                  ,'Application'                 ,'@!'                   ,'NAOVAZIO()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','05','VJ9_TEMFAB'    ,'N'    ,5     ,0     ,'Tmpo Fabrica'    ,'Tmpo Fabrica'    ,'Factory time'    ,'Tmpo Fabrica'               ,'Tmpo Fabrica'                ,'Factory time'                ,'@R 999:99'            ,'Positivo()'                                            ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                       ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','06','VJ9_CONTRO'    ,'C'    ,5     ,0     ,'Controle'        ,'Control'         ,'Control'         ,'Controle'                   ,'Control'                     ,'Control'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','07','VJ9_MODENG'    ,'C'    ,6     ,0     ,'Mod Engenhar'    ,'Mod Ingenier'    ,'Engineer.Mod'    ,'Mod Engenhar'               ,'Mod Ingenieria'              ,'Engineering Mod.'            ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','08','VJ9_DETENG'    ,'C'    ,80    ,0     ,'Detalhe Eng'     ,'Detalle Ing'     ,'Eng. Detail'     ,'Detalhe Eng'                ,'Detalle Ing'                 ,'Eng. Detail'                 ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','09','VJ9_SRVADI'    ,'C'    ,3     ,0     ,'Srv Adiciona'    ,'Srv Adiciona'    ,'Addit. serv.'    ,'Srv Adiciona'               ,'Srv Adicional'               ,'Additional services'         ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','10','VJ9_TEMANT'    ,'N'    ,5     ,0     ,'Tpo Antigo'      ,'Tpo Antiguo'     ,'Former type'     ,'Tpo Antigo'                 ,'Tpo Antiguo'                 ,'Former type'                 ,'@R 999:99'            ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ9','11','VJ9_SERATI'    ,'C'    ,1     ,0     ,'Serv Ativo'      ,'Serv Activo'     ,'Active Serv'     ,'Serv Ativo'                 ,'Serv Activo'                 ,'Active Serv'                 ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })

Aadd(aSX3,{'VIV','01','VIV_FILIAL'    ,'C'    ,2     ,0     ,'Filial'          ,'Sucursal'        ,'Branch'          ,'Filial'                     ,'Sucursal'                    ,'Branch'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','02','VIV_CODMAR'    ,'C'    ,3     ,0     ,'Cod Marca'       ,'Cod Marca'       ,'Brand Code'      ,'Cod Marca'                  ,'Cod Marca'                   ,'Brand Code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(192),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','03','VIV_NUMNFI'    ,'C'    ,6     ,0     ,'Nro da NF'       ,'N¦ de Fact.'     ,'Invoice Nbr.'    ,'Numero da Nota Fiscal'      ,'Numero de Factura'           ,'Invoice Number'              ,'@E 99999999'          ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','04','VIV_SERNFI'    ,'C'    ,3     ,0     ,'Serie da NF'     ,'Serie de Fac'    ,'Invo. Series'    ,'Serie da Nota Fiscal'       ,'Serie de Factura'            ,'Invoice Series'              ,'@!S3'                 ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(133)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','05','VIV_FABRIC'    ,'C'    ,2     ,0     ,'Fabrica'         ,'Fabrica'         ,'Plant'           ,'Fabrica'                    ,'Fabrica'                     ,'Plant'                       ,'@!S2'                 ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','06','VIV_DATNFI'    ,'D'    ,8     ,0     ,'Data NF'         ,'Fch. Fact.'      ,'Invocie Date'    ,'Data da nota fiscal'        ,'Fecha de la factura'         ,'Invoice Date'                ,'@D'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','07','VIV_CNPJ'      ,'C'    ,14    ,0     ,'CNPJ'            ,'CNPJ'            ,'CNPJ'            ,'CNPJ'                       ,'CNPJ'                        ,'CNPJ'                        ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','08','VIV_CODPED'    ,'C'    ,7     ,0     ,'Cod Pedido'      ,'Cod Pedido'      ,'Order code'      ,'Cod Pedido'                 ,'Cod Pedido'                  ,'Order code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','09','VIV_MODVEI'    ,'C'    ,30    ,0     ,'Mod Veiculo'     ,'Mod Vehiculo'    ,'Vehic. Model'    ,'Modelo do Veiculo'          ,'Modelo del Vehiculo'         ,'Vehicle Model'               ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','10','VIV_FABMOD'    ,'C'    ,8     ,0     ,'Ano Fabr/Mod'    ,'Ano Fabr/Mod'    ,'Man.Yr./Mod.'    ,'Ano Fabricacao / Modelo'    ,'Ano Fabricacion / Modelo'    ,'Manufactur.Yr./Model'        ,'@R 9999/9999'         ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','11','VIV_CHASSI'    ,'C'    ,25    ,0     ,'Chassi'          ,'Chasis'          ,'Chassis Code'    ,'Codigo do chassi'           ,'Codigo del chasis'           ,'Chassis Code'                ,'@!S25'                ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','12','VIV_CABINA'    ,'C'    ,10    ,0     ,'Cabina'          ,'Cabina'          ,'Cockpit'         ,'Cabina'                     ,'Cabina'                      ,'Cockpit'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','13','VIV_CAMBIO'    ,'C'    ,10    ,0     ,'Cambio'          ,'Cambio'          ,'Gearbox'         ,'Cambio'                     ,'Cambio'                      ,'Gearbox'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','14','VIV_DIFERE'    ,'C'    ,20    ,0     ,'Diferencial'     ,'Diferencial'     ,'Differential'    ,'Diferencial'                ,'Diferencial'                 ,'Differential'                ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','15','VIV_MOTOR'     ,'C'    ,10    ,0     ,'Motor'           ,'Motor'           ,'Engine'          ,'Motor'                      ,'Motor'                       ,'Engine'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','16','VIV_COREXT'    ,'C'    ,48    ,0     ,'Cor Externa'     ,'Color Exter.'    ,'Extern.Color'    ,'Cor Externa'                ,'Color Externo'               ,'Exernal Color'               ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','17','VIV_CORINT'    ,'C'    ,48    ,0     ,'Cor Interna'     ,'Color Inter.'    ,'Intern.color'    ,'Cor Interna'                ,'Color Interno'               ,'Internal Color'              ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','18','VIV_OPCION'    ,'C'    ,72    ,0     ,'Opcionais'       ,'Opcionales'      ,'Optionals'       ,'Opcionais'                  ,'Opcionales'                  ,'Optionals'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','19','VIV_CODCHA'    ,'C'    ,10    ,0     ,'Cod Chave'       ,'Cod Clave'       ,'Key code'        ,'Cod Chave'                  ,'Cod Clave'                   ,'Key code'                    ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','20','VIV_VALOR'     ,'N'    ,13    ,2    ,'Valor'           ,'Valor'           ,'Value'           ,'Valor'                      ,'Valor'                       ,'Value'                       ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','21','VIV_BAICMS'    ,'N'    ,13    ,2    ,'Base ICMS'       ,'Base ICMS'       ,'ICMS base'       ,'Base ICMS'                  ,'Base ICMS'                   ,'ICMS base'                   ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','22','VIV_ALICMS'    ,'N'    ,5     ,2    ,'Aliq ICMS'       ,'Alic ICMS'       ,'ICMS rate'       ,'Aliq ICMS'                  ,'Alic ICMS'                   ,'ICMS rate'                   ,'@E 999.99'            ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','23','VIV_TOTICM'    ,'N'    ,13    ,2    ,'Total ICMS'      ,'Total ICMS'      ,'ICMS total'      ,'Total ICMS'                 ,'Total ICMS'                  ,'ICMS total'                  ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','24','VIV_ALIPI'     ,'N'    ,5     ,2    ,'Aliq IPI'        ,'Alic IPI'        ,'IPI rate'        ,'Aliq IPI'                   ,'Alic IPI'                    ,'IPI rate'                    ,'@E 999,99'            ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','25','VIV_TOTIPI'    ,'N'    ,13    ,2    ,'Total IPI'       ,'Total IPI'       ,'IPI total'       ,'Total IPI'                  ,'Total IPI'                   ,'IPI total'                   ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','26','VIV_ICMSUB'    ,'N'    ,13    ,2    ,'ICMS Subst'      ,'ICMS Sust'       ,'ICMSOverride'    ,'ICMS Subst'                 ,'ICMS Sust'                   ,'ICMS override'               ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','27','VIV_BICMSU'    ,'N'    ,13    ,2    ,'Base ICM Sub'    ,'Base ICM Sus'    ,'Sub ICM Base'    ,'Base ICM Sub'               ,'Base ICM Sus'                ,'Sub ICM Base'                ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','28','VIV_SEGURO'    ,'N'    ,13    ,2    ,'Seguro'          ,'Seguro'          ,'Insurance'       ,'Seguro'                     ,'Seguro'                      ,'Insurance'                   ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','29','VIV_TOTNFI'    ,'N'    ,13    ,2    ,'Total Nf'        ,'Total Fact.'     ,'Invoice Tota'    ,'Total da nota fiscal'       ,'Total factura'               ,'Invoice total'               ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','30','VIV_DESCON'    ,'N'    ,13    ,2    ,'Desconto'        ,'Descuento'       ,'Discount'        ,'Desconto'                   ,'Descuento'                   ,'Discount'                    ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','31','VIV_BPISSU'    ,'N'    ,13    ,2    ,'Base PIS Sub'    ,'Base PIS Sus'    ,'Sub PIS Base'    ,'Base PIS Sub'               ,'Base PIS Sus'                ,'Sub PIS Base'                ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','32','VIV_PISSUB'    ,'N'    ,13    ,2    ,'PIS Subst'       ,'PIS Sust.'       ,'Substit. PIS'    ,'PIS Subst'                  ,'PIS Sust.'                   ,'Substitute PIS'              ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','33','VIV_BCOFSU'    ,'N'    ,13    ,2    ,'Base COF Sub'    ,'Base COF Sus'    ,'Sub COF Base'    ,'Base COF Sub'               ,'Base COF Sus'                ,'Subst. COFINS Base'          ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','34','VIV_COFSUB'    ,'N'    ,13    ,2    ,'COFINS Subst'    ,'COFINS Sust.'    ,'Subst.COFINs'    ,'COFINS Subst'               ,'COFINS Sust.'                ,'Substitutive COFINS'         ,'@E 999,999,999.99'    ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','35','VIV_CONPAG'    ,'C'    ,3     ,0     ,'Cond Pagto'      ,'Cond Pago'       ,'Paymt.Term'      ,'Cond Pagto'                 ,'Cond Pago'                   ,'Payment Term'                ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','36','VIV_DESMOD'    ,'C'    ,40    ,0     ,'Desc modelo'     ,'Desc modelo'     ,'Model descr.'    ,'Desc modelo'                ,'Desc modelo'                 ,'Model description'           ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(160),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','37','VIV_OK'        ,'C'    ,2     ,0     ,'Iden.Selecao'    ,'Iden. Selec.'    ,'Select.Iden.'    ,'Iden.Selecao'               ,'Iden. Seleccion'             ,'Selection Identification'    ,                     ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                           ,       ,1    ,CHR(128)+CHR(128),     ,     ,     ,       ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'N'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VIV','38','VIV_TIPPLA'    ,'C'    ,1     ,0     ,'Tipo Plano'      ,'Tipo Plan'       ,'Plan type'       ,'Tipo Plano'                 ,'Tipo Plan'                   ,'Plan type'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','01','VJ1_FILIAL'    ,'C'    ,2     ,0     ,'Filial'          ,'Sucursal'        ,'Branch'          ,'Filial'                     ,'Sucursal'                    ,'Branch'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','02','VJ1_CODMAR'    ,'C'    ,3     ,0     ,'Cod. Marca'      ,'Cod. Marca'      ,'Brand code'      ,'Cod. Marca'                 ,'Cod. Marca'                  ,'Brand code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','03','VJ1_CODPED'    ,'C'    ,13    ,0     ,'Cod. Pedido'     ,'Cod. Pedido'     ,'Order code'      ,'Cod. Pedido'                ,'Cod. Pedido'                 ,'Order code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','04','VJ1_TIPPED'    ,'N'    ,2     ,0     ,'Tipo Pedido'     ,'Tipo Pedido'     ,'Order type'      ,'Tipo Pedido'                ,'Tipo Pedido'                 ,'Order type'                  ,'@E 99'                ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','05','VJ1_PRIPED'    ,'N'    ,3     ,0     ,'Prioridade'      ,'Prioridad'       ,'Priority'        ,'Prioridade'                 ,'Prioridad'                   ,'Priority'                    ,'@E 999'               ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','06','VJ1_ORDPRO'    ,'C'    ,8     ,0     ,'Ord Producao'    ,'Ord Produc.'     ,'Prod. order'     ,'Ord Producao'               ,'Ord Produccion'              ,'Production order'            ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','07','VJ1_MODVEI'    ,'C'    ,30    ,0     ,'Modelo'          ,'Modelo'          ,'Model'           ,'Modelo'                     ,'Modelo'                      ,'Model'                       ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','08','VJ1_CHASSI'    ,'C'    ,17    ,0     ,'Chassi'          ,'Chasis'          ,'Chassis'         ,'Chassi'                     ,'Chasis'                      ,'Chassis'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','09','VJ1_CABINA'    ,'C'    ,10    ,0     ,'Cabina'          ,'Cabina'          ,'Cockpit'         ,'Cabina'                     ,'Cabina'                      ,'Cockpit'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','10','VJ1_CAMBIO'    ,'C'    ,10    ,0     ,'Cambio'          ,'Cambio'          ,'Gearbox'         ,'Cambio'                     ,'Cambio'                      ,'Gearbox'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','11','VJ1_DIFERE'    ,'C'    ,20    ,0     ,'Diferencial'     ,'Diferencial'     ,'Differential'    ,'Diferencial'                ,'Diferencial'                 ,'Differential'                ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','12','VJ1_MOTOR'     ,'C'    ,10    ,0     ,'Motor'           ,'Motor'           ,'Engine'          ,'Motor'                      ,'Motor'                       ,'Engine'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','13','VJ1_COREXT'    ,'N'    ,2     ,0     ,'Cor Externa'     ,'Color Extern'    ,'Ext. color'      ,'Cor Externa'                ,'Color Externo'               ,'External color'              ,'@E 99'                ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','14','VJ1_CORINT'    ,'N'    ,2     ,0     ,'Cor Interna'     ,'Color Intern'    ,'Int. color'      ,'Cor Interna'                ,'Color Interno'               ,'Internal color'              ,'@E 99'                ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','15','VJ1_OPC001'    ,'C'    ,3     ,0     ,'Opcional 01'     ,'Opcional 01'     ,'Option 01'       ,'Opcional 01'                ,'Opcional 01'                 ,'Option 01'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','16','VJ1_OPC002'    ,'C'    ,3     ,0     ,'Opcional 02'     ,'Opcional 02'     ,'Option 02'       ,'Opcional 02'                ,'Opcional 02'                 ,'Option 02'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','17','VJ1_OPC003'    ,'C'    ,3     ,0     ,'Opcional 03'     ,'Opcional 03'     ,'Option 03'       ,'Opcional 03'                ,'Opcional 03'                 ,'Option 03'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','18','VJ1_OPC004'    ,'C'    ,3     ,0     ,'Opcional 04'     ,'Opcional 04'     ,'Option 04'       ,'Opcional 04'                ,'Opcional 04'                 ,'Option 04'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','19','VJ1_OPC005'    ,'C'    ,3     ,0     ,'Opcional 05'     ,'Opcional 05'     ,'Option 05'       ,'Opcional 05'                ,'Opcional 05'                 ,'Option 05'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','20','VJ1_OPC006'    ,'C'    ,3     ,0     ,'Opcional 06'     ,'Opcional 06'     ,'Option 06'       ,'Opcional 06'                ,'Opcional 06'                 ,'Option 06'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','21','VJ1_OPC007'    ,'C'    ,3     ,0     ,'Opcional 07'     ,'Opcional 07'     ,'Option 07'       ,'Opcional 07'                ,'Opcional 07'                 ,'Option 07'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','22','VJ1_OPC008'    ,'C'    ,3     ,0     ,'Opcional 08'     ,'Opcional 08'     ,'Option 08'       ,'Opcional 08'                ,'Opcional 08'                 ,'Option 08'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','23','VJ1_OPC009'    ,'C'    ,3     ,0     ,'Opcional 09'     ,'Opcional 09'     ,'Option 09'       ,'Opcional 09'                ,'Opcional 09'                 ,'Option 09'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','24','VJ1_OPC010'    ,'C'    ,3     ,0     ,'Opcional 10'     ,'Opcional 10'     ,'Option 10'       ,'Opcional 10'                ,'Opcional 10'                 ,'Option 10'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','25','VJ1_OPC011'    ,'C'    ,3     ,0     ,'Opcional 11'     ,'Opcional 11'     ,'Option 11'       ,'Opcional 11'                ,'Opcional 11'                 ,'Option 11'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','26','VJ1_OPC012'    ,'C'    ,3     ,0     ,'Opcional 12'     ,'Opcional 12'     ,'Option 12'       ,'Opcional 12'                ,'Opcional 12'                 ,'Option 12'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','27','VJ1_OPC013'    ,'C'    ,3     ,0     ,'Opcional 13'     ,'Opcional 13'     ,'Option 13'       ,'Opcional 13'                ,'Opcional 13'                 ,'Option 13'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','28','VJ1_OPC014'    ,'C'    ,3     ,0     ,'Opcional 14'     ,'Opcional 14'     ,'Option 14'       ,'Opcional 14'                ,'Opcional 14'                 ,'Option 14'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','29','VJ1_OPC015'    ,'C'    ,3     ,0     ,'Opcional 15'     ,'Opcional 15'     ,'Option 15'       ,'Opcional 15'                ,'Opcional 15'                 ,'Option 15'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','30','VJ1_OPC016'    ,'C'    ,3     ,0     ,'Opcional 16'     ,'Opcional 16'     ,'Option 16'       ,'Opcional 16'                ,'Opcional 16'                 ,'Option 16'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','31','VJ1_OPC017'    ,'C'    ,3     ,0     ,'Opcional 17'     ,'Opcional 17'     ,'Option 17'       ,'Opcional 17'                ,'Opcional 17'                 ,'Option 17'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','32','VJ1_OPC018'    ,'C'    ,3     ,0     ,'Opcional 18'     ,'Opcional 18'     ,'Option 18'       ,'Opcional 18'                ,'Opcional 18'                 ,'Option 18'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','33','VJ1_OPC019'    ,'C'    ,3     ,0     ,'Opcional 19'     ,'Opcional 19'     ,'Option 19'       ,'Opcional 19'                ,'Opcional 19'                 ,'Option 19'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','34','VJ1_OPC020'    ,'C'    ,3     ,0     ,'Opcional 20'     ,'Opcional 20'     ,'Option 20'       ,'Opcional 20'                ,'Opcional 20'                 ,'Option 20'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','35','VJ1_OPC021'    ,'C'    ,3     ,0     ,'Opcional 21'     ,'Opcional 21'     ,'Option 21'       ,'Opcional 21'                ,'Opcional 21'                 ,'Option 21'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','36','VJ1_OPC022'    ,'C'    ,3     ,0     ,'Opcional 23'     ,'Opcional 23'     ,'Option 23'       ,'Opcional 23'                ,'Opcional 23'                 ,'Option 23'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','37','VJ1_OPC023'    ,'C'    ,3     ,0     ,'Opcional 23'     ,'Opcional 23'     ,'Option 23'       ,'Opcional 23'                ,'Opcional 23'                 ,'Option 23'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','38','VJ1_OPC024'    ,'C'    ,3     ,0     ,'Opcional 24'     ,'Opcional 24'     ,'Option 24'       ,'Opcional 24'                ,'Opcional 24'                 ,'Option 24'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','39','VJ1_DATPED'    ,'D'    ,8     ,0     ,'Dt Pedido'       ,'Fch Pedido'      ,'Order date'      ,'Dt Pedido'                  ,'Fch Pedido'                  ,'Order date'                  ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','40','VJ1_DATPRO'    ,'D'    ,8     ,0     ,'Dt Provavel'     ,'Fch Probable'    ,'Likely date'     ,'Dt Provavel'                ,'Fch Probable'                ,'Likely date'                 ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','41','VJ1_DATPGD'    ,'D'    ,8     ,0     ,'Dt Programad'    ,'Fch Programa'    ,'Sched. date'     ,'Dt Programad'               ,'Fch Programad'               ,'Sched. date'                 ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','42','VJ1_DATLIB'    ,'D'    ,8     ,0     ,'Dt Liberacao'    ,'Fch Liberac.'    ,'Release date'    ,'Dt Liberacao'               ,'Fch Liberacion'              ,'Release date'                ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','43','VJ1_DATFAT'    ,'D'    ,8     ,0     ,'Dt Faturamen'    ,'Fch Facturac'    ,'Inv. date'       ,'Dt Faturamen'               ,'Fch Facturacion'             ,'Invoicing date'              ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','44','VJ1_DATFUN'    ,'D'    ,8     ,0     ,'Dt Funilaria'    ,'Fch Chapist.'    ,'Carbody date'    ,'Dt Funilaria'               ,'Fch Chapisteria'             ,'Car body date'               ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','45','VJ1_DATMON'    ,'D'    ,8     ,0     ,'Dt Montagem'     ,'Fch Montaje'     ,'Assembly dt.'    ,'Dt Montagem'                ,'Fch Montaje'                 ,'Assembly date'               ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','46','VJ1_NUMNFI'    ,'C'    ,9     ,0     ,'Nota Fiscal'     ,'Factura'         ,'Invoice'         ,'Nota Fiscal'                ,'Factura'                     ,'Invoice'                     ,'@9'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ1','47','VJ1_CODCHA'    ,'C'    ,10    ,0     ,'Cod Chave'       ,'Cod Llave'       ,'Key code'        ,'Cod Chave'                  ,'Cod Llave'                   ,'Key code'                    ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','01','VJ2_FILIAL'    ,'C'    ,2     ,0     ,'Filial'          ,'Sucursal'        ,'Branch'          ,'Filial'                     ,'Sucursal'                    ,'Branch'                      ,'@!'                   ,                                                      ,CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'N'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','02','VJ2_CODMAR'    ,'C'    ,3     ,0     ,'Cod. Marca'      ,'Cod. Marca'      ,'Brand code'      ,'Cod. Marca'                 ,'Cod. Marca'                  ,'Brand code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','03','VJ2_NUMNFI'    ,'C'    ,6     ,0     ,'Nota Fiscal'     ,'Factura'         ,'Invoice'         ,'Nota Fiscal'                ,'Factura'                     ,'Invoice'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','04','VJ2_DATENV'    ,'D'    ,8     ,0     ,'Dt Envio'        ,'Fch Envio'       ,'Send date'       ,'Dt Envio'                   ,'Fch Envio'                   ,'Send date'                   ,'@D'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'date()'                                                                 ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','05','VJ2_HORENV'    ,'C'    ,25    ,0     ,'Hora Envio'      ,'Hora Envio'      ,'Send time'       ,'Hora Envio'                 ,'Hora Envio'                  ,'Send time'                   ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'Substr(time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2)'               ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','06','VJ2_CHASSI'    ,'C'    ,17    ,0     ,'Chassi'          ,'Chasis'          ,'Chassis'         ,'Chassi'                     ,'Chasis'                      ,'Chassis'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'A'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','07','VJ2_ERRO'      ,'C'    ,2     ,0     ,'Cod Erro'        ,'Cod Error'       ,'Error code'      ,'Cod Erro'                   ,'Cod Error'                   ,'Error code'                  ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),                                                                         ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })
Aadd(aSX3,{'VJ2','08','VJ2_MENSAG'    ,'C'    ,80    ,0     ,'Mensagem'        ,'Mensaje'         ,'Message'         ,'Mensagem'                   ,'Mensaje'                     ,'Message'                     ,'@!'                   ,                                                      ,CHR(128)+CHR(137)+CHR(128)+CHR(128)+CHR(128)+CHR(130)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128)+CHR(128),'"AVISO DE VENDAS DIGITADO NO SETI - Usuario.: "+Substr(cUsuario,7,15)'  ,       ,1    ,CHR(132)+CHR(128),     ,     ,     ,'S'    ,'V'    ,'R'    ,     ,     ,     ,     ,     ,     ,     ,     ,     ,     ,'S'    ,     ,     ,'N'    ,'N'    ,'N'    ,     })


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
              /*/ 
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß /*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0
aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

Aadd(aSXB,{'XE2','5','02','','','','','VE1->VE1_DESMAR','' } )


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

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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

Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  

///////////////////////////////////////////////
// Exemplo de HELP de Programa               //
///////////////////////////////////////////////
//aHelpPor :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpSpa :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpEng :=	{"Rotina de Inventario de Estoque.","",""}
//PutHelp("OFIPM040",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
// Exemplo de HELP de Parametros da Pergunte //
///////////////////////////////////////////////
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
///////////////////////////////////////////////
//aHelpPor :=	{"Informe o Chassi do Veiculo","",""}
//aHelpSpa :=	{"Informe o Chassi do Veiculo","",""}
//aHelpEng :=	{"Informe o Chassi do Veiculo","",""}
//PutHelp("PVV1_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
RestArea(aArea)
Return
/*/          