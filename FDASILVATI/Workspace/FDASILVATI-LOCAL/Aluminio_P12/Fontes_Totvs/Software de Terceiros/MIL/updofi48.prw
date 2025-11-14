#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDOFI48 ³ Autor ³ Rafael G. da Silva    ³ Data ³ 22/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ UPDATE geral agendamento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Oficina                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDOFI48() 	// Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
Aadd(aSX2,{'VSK','','VSK020','Grupo de Inconvenientes','Grupo de Inconvenientes','Grupo de Inconvenientes','','E',0,'','','S',14,''})
Aadd(aSX2,{'VSL','','VSL020','Inconvenientes','Inconvenientes','Inconvenientes','','E',0,'','','S',14,''})
Aadd(aSX2,{'VAJ','','VAJ020','Servicos/Pecas por Incidente','Servicos/Pecas por Incidente','Servicos/Pecas por Incidente','','E',0,'','','S',14,''})
Aadd(aSX2,{'VSP','','VSP020','Inconvenientes da Agenda','Inconvenientes da Agenda','Inconvenientes da Agenda','','E',0,'','','S',14,''})
Aadd(aSX2,{'VSO','','VSO020','Agendamento de Clientes','Agendamiento de Clientes','Customer Schedule','','E',0,'','','S',14,''})
Aadd(aSX2,{'VZB','','VZB020','Possiveis Agendas','POSIBLES AGENDAS','LIKELY SCHEDULES','','E',0,'','','N',14,''})
Aadd(aSX2,{'VSM','','VSM020','Inconvenientes da OS','Inconvenientes de la OS','SO Inconvenients','','E',0,'','','S',14,''})
Aadd(aSX2,{'VVL','','VVL020','Periodo de Garantia do Modelo ','Periodo de Garantia del Modelo','Model Guarantee Period','','E',0,'','','S',14,''})
Aadd(aSX2,{'VVN','','VVN020','Tabela de Garantia Estendida','Tabla de Garantya Extendida','Extended Guarantee Table','','E',0,'','','S',14,''})
Aadd(aSX2,{'VOU','','VOU020','Itens da Campanha Tecnica','Items de la Campana Tecnica','Technical Campaign Items','','E',0,'','','S',14,'VOU_CHASSI+VOU_NUMOSV'})
Aadd(aSX2,{'VOP','','VOP020','Campanha Pendencia Tecnica','Campana Pendencia Tecnica','Technical Holdover Campaign','','E',0,'','','S',14,'VOP_CODMAR'})
Aadd(aSX2,{'VON','','VON020','Box da Oficina','Box del Taller','Repair Shop Box','','E',0,'','','S',14,''})
Aadd(aSX2,{'VSR','','VSR020','Itens Checklist Oficina','Items Checklist Taller','Repair Shop Checklist Items','','E',0,'','','S',14,''})
Aadd(aSX2,{'VA8','','VA8020','Cabecalho Checklist Oficina','Encabezamiento Checklist Talle','Repair Shop Checklist Header','','E',0,'','','S',14,'VA8_NUMOSV'})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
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
*/
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''                                    	
Local j:=1    
Local cUsaFil := ''
Local cResFil := ''
Local cResVS1 := ''
Local cResVV1 := ''
Local cUsaVV1 := ''
Local cUsaV1  := ''
Local cResV1  := ''
Local cResDES := ''
Local cUsaVV0 := ''
Local cUsaSeg := ''
Local cResPES := ''
Local cUsaVSJ := ''
Local cUsaVS1 := ''   
Local cResCar := ''
Local cUsaVV1Pro := ''
Local cResSeg := ''
//Filial
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_FILIAL')
	cUsaFil := SX3->X3_USADO
	cResFil := SX3->X3_RESERV 
EndIf                  

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VSJ_PROIMP')
	cUsaVSJ := SX3->X3_USADO 
EndIf   
 
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV2_VERSAO')
	cResCar := SX3->X3_RESERV
EndIf   
 
DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VS1_CODVEN')
	cUsaVS1 := SX3->X3_USADO 
	cResVS1 := SX3->X3_RESERV                     
EndIf  

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_PROATU')
	cUsaVV1Pro := SX3->X3_USADO 
EndIf     

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV9_CODCLI')
	cResVV9 := SX3->X3_RESERV                     
EndIf      

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_PESBRU')
	cUsaPES := SX3->X3_RESERV
	cResPES := SX3->X3_RESERV
EndIf      

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_CHASSI') 
	cUsaVV1 := SX3->X3_USADO 
	cResVV1 := SX3->X3_RESERV
EndIf 

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_CODMAR')
	cUsaV1 := SX3->X3_USADO 
	cResV1 := SX3->X3_RESERV                     
EndIf      

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_DESMAR')
//	cUsaDES := SX3->X3_USADO 
	cResDES := SX3->X3_RESERV                     
EndIf   

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VO1_DESMAR')
	cUsaVO1DES := SX3->X3_USADO 
	cResVO1DES := SX3->X3_RESERV                     
EndIf   

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_PROATU')
	cUsaVV1PRO := SX3->X3_USADO 
	cResVV1PRO := SX3->X3_RESERV                     
EndIf   

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV0_CODTRA')
	cUsaVV0 := SX3->X3_USADO 
	cResVV0 := SX3->X3_USADO 
EndIf   

DbSelectArea("SX3")
SX3->(DbSetOrder(2))	                           
If DbSeek('VV1_SEGMOD')
	cResSeg := SX3->X3_RESERV 
	cUsaSeg := SX3->X3_USADO 
EndIf  

aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'         ,'X3_DESCSPA'          ,'X3_DESCENG'     ,'X3_PICTURE','X3_VALID'                    ,'X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//Aadd(aSX3,{           ,          ,            ,         ,            ,            ,           ,           ,           ,            ,            ,            ,'@!'        ,          ,          ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,        })
//TABELA VON
Aadd(aSX3,{'VON','01','VON_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','02','VON_NUMBOX','C',3,0,'Nro do Box','Nro do Box','Box Number','Numero do Box','Numero de Estand','Box Number','@E 999','FG_STRZERO("M->VON_NUMBOX",3).And.ExistChav("VON",,,)',cUsaV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','03','VON_CODSEC','C',3,0,'Sec Oficina','Sec Taller','Workshop Sec','Secao da Oficina','Seccion de Taller','Workshop Section','@!S3','FG_Seek("VOD","M->VON_CODSEC",1,.f.,"VON_DESSEC","VOD_DESSEC")',cUsaVV1,,'VOD',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','04','VON_DESSEC','C',20,0,'Descricao','Descripcion','Description','Descricao Secao Oficina','Descripc.Seccion Taller','Descript.Workshop Section','@!S20',,cUsaVV1,'if(!Inclui,Posicione("VOD",1,xFilial("VOD")+VON->VON_CODSEC,"VOD_DESSEC"),"")',,1,cUsaSeg,,,,'S','V','V',,,,,,,,'Posicione("VOD",1,xFilial("VOD")+VON->VON_CODSEC,"VOD_DESSEC")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','05','VON_NOVBOX','C',3,0,'Novo Box','Nuevo Box','New Box','Numero do NOVO Box','Numero de NUEVO Estand','New Box Number','@E 999','FS_NOVBOX()',cUsaVV1,,'BOX',1,cResVV1,,,,'N',,'V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','06','VON_DATABE','D',8,0,'Dt Abertura','Fc Apertura','Opening Date','Data da Abertura da OS','Fecha de Apertura de OS','SO Opening Date','@D',,cUsaVV1,'VO1->VO1_DATABE',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','07','VON_HORABE','N',4,0,'Hr Abertura','Hr Apertura','Opening Time','Hora da Abertura da OS','Hora de Apertura de OS','SO Opening Time','@R 99:99',,cUsaVV1,'VO1->VO1_HORABE',,1,cResPES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','08','VON_DATENT','D',8,0,'Dt Prev Entr','Dt Prev Entr','Del.Forecast','Data Previsao de Entrega','Fch.Prevision de Entrega','Delivery Date Forecast','@D',,cUsaVV1,'VO1->VO1_DATENT',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','09','VON_HORENT','N',4,0,'Hr Prev Entr','Hr Prev Entr','Del.Forecast','Hora Previsao de Entrega','Hora Prevision de Entrega','Delivery Time Forecast','@R 99:99',,cUsaVV1,'VO1->VO1_HORENT',,1,cResPES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','10','VON_KILOME','N',8,0,'Kilometragem','Kilometraje','Mileage','Kilometragem','Kilometraje','Mileage','@E 99,999,999',,cUsaVV1,'VO1->VO1_KILOME',,1,cResPES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','11','VON_DESMAR','C',30,0,'Marca','Marca','Brand','Marca','Marca','Brand','@!S30',,cUsaVV1,'If(FG_SEEK("VV1","VO1->VO1_CHAINT",1,.f.),Posicione("VE1",1,xFilial("VE1")+VV1->VV1_CODMAR,"VE1_DESMAR"),"")',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','12','VON_DESMOD','C',30,0,'Modelo','Modelo','Model','Modelo','Modelo','Model','@!S30',,cUsaVV1,'Posicione("VV2",1,xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI,"VV2_DESMOD")',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})  
Aadd(aSX3,{'VON','13','VON_CHASSI','C',25,0,'Chassi','Chassi','Chassi','Chassi do Veiculo','Chassi do Veiculo','Vehicle Chassis','@!S25',,cUsaVV1,'VV1->VV1_CHASSI',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','14','VON_PLAVEI','C',10,0,'Placa','Chapa','Numberplate','Placa do Veiculo','Chassi do Veiculo','Vehicle License Plate','@!S10',,cUsaVV1,'VV1->VV1_PLAVEI',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','15','VON_CODFRO','C',6,0,'Cod Frota','Cod Flota','Fleet Code','Codigo da Frota','Codigo de Flota','Fleet Code','@!S6',,cUsaVV1,'VV1->VV1_CODFRO',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','16','VON_PROVEI','C',6,0,'Proprietario','Proprietario','Owner','Proprietario do Veiculo','Propietario de Vehiculo','Vehicle Owner','@!S6',,cUsaVV1,'VO1->VO1_PROVEI',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','17','VON_LJPVEI','C',2,0,'Loja Pro Vei','Tda.Pro.Veh.','Veh.Owner Ut','Loja do Proprietario','Negocio de Propietario','Owners Unit','@!',,cUsaVV1,'VO1->VO1_LOJPRO',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,'002',,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','18','VON_NOMPRO','C',20,0,'Nome Propr','Nomb Prop','Owner Name','Nome do Proprietario','Nombre  Proprietario','Name of the Owner','@!S20',,cUsaVV1,'Posicione("SA1",1,xFilial("SA1")+VO1->VO1_PROVEI+VO1->VO1_LOJPRO,"A1_NOME")',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','19','VON_ENDPRO','C',30,0,'End Propr','Dir Prop.','Owners Add.','Endereco do Proprietario','Direccion de Propietario','Owners Address','@!S30',,cUsaVV1,'SA1->A1_END',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','20','VON_CIDPRO','C',20,0,'Cidade','Ciudad','City','Cidade','Ciudad','City','@!S20',,cUsaVV1,'POSICIONE("VAM",1,SA1->A1_IBGE,"VAM_DESCID")',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','21','VON_ESTPRO','C',2,0,'UF.','Prov.','State','Estado','Provincia','State','@!S2',,cUsaVV1,'POSICIONE("VAM",1,SA1->A1_IBGE,"VAM_ESTADO")',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','22','VON_FONPRO','C',15,0,'Telefone','Telefono','Phone Number','Telefone','Telefono','Telephone','@!S8',,cUsaVV1,'SA1->A1_TEL',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','23','VON_DATSAI','D',8,0,'Data Saida','Fecha Salida','Outflow Date','Data da Saida do Veiculo','Fch.Salida de Vehiculo','Vehicle Outflow Date','@D',,cUsaVV1,'date()',,1,cUsaSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','24','VON_HORSAI','N',4,0,'Hora Saida','Hora Salida','Outflow Time','Hora da Saida do Veiculo','Hora Salida de Vehiculo','Vehicle Outflow Time','@R 99:99',,cUsaVV1,'val(left(time(),2)+substr(time(),4,2))',,1,cResPES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VON','25','VON_CODPRO','C',6,0,'Cod Produt','Cod Mecanico','MechanicCode','Codigo do produtivo','Codigo del mecanico','Mechanic code','@!',,cUsaVV0,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
//TABELA VSR
Aadd(aSX3,{'VSR','01','VSR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','02','VSR_NUMOSV','C',8,0,'Numero OS','Numero OS','SO Number','Numero da Ordem de Serv.','Numero Orden de Serv.','Service Order Number','@E 99999999',,cUsaVV1,,,1,cResVV1,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','03','VSR_CODGRU','C',6,0,'Grupo Gener.','Grupo Gener.','Gener. Group','Codigo do Grupo Generico','Codigo de Grupo Generico','Generic Group Code','@!','Existcpo("VA0",M->VSR_CODGRU,1,"")',cUsaVV1,,'VR6',1,cResVV1,,,,'S',,,,,,,,,'Vazio() .or. Inclui',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','04','VSR_DESGRU','C',40,0,'Desc Grupo','Desc Grupo','Group Desc.','Descricao do Grupo Gener.','Descripc.de Grupo Gener.','Generic Group Description','@!',,cUsaVV1,,,1,cResSeg,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','05','VSR_ITEM','C',6,0,'Item','Item','Item','Codigo do Item no Grupo','Cod de Item en Grupo','Group item code','@!','ExistCpo("VA0",M->VSR_ITEM,1,"")',cUsaVV1,,'VR7',1,cResPES,,,,'S',,,,,,,,,'Vazio() .or. Inclui',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','06','VSR_DESITE','C',40,0,'Desc Item','Desc Item','Item Desc.','Descricao do Item no Grup','Descripc.de Item en Grupo','Group Item Description','@!',,cUsaVV1,,,1,cResSeg,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','07','VSR_AVARIA','C',6,0,'Avaria','Averia','Damage','Codigo da Avaria','Codigo de Averia','Damage Code','@!','ExistCpo("VA4",M->VSR_AVARIA)',cUsaVV1,,'VA4',1,cResVV1,,,,'N',,,,,,,,,'Vazio() .or. Inclui',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSR','08','VSR_DESAVA','C',40,0,'Desc Avaria','Desc. Averia','Damage Desc.','Descricao da Avaria','Descripcion de Averia','Damage Description','@!','NaoVazio()',cUsaVV1,,,1,cResSeg,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VA8
Aadd(aSX3,{'VA8','01','VA8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,'"1"',,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','02','VA8_NUMOSV','C',8,0,'Numero OS','Numero OS','SO Number','Numero ordem de servico','Numero orden de servicio','Service Order Number','@E 99999999','ExistCpo("VO1",M->VA8_NUMOSV)',cUsaVV1,,'VO1',1,cResSeg,,,,'S','A','R',,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VA8','03','VA8_CODAVA','C',6,0,'Avaliacao','Evaluacion','Evaluation','Codigo da Avaliacao','Codigo de Evaluacion','Evaluation Code','@!',,cUsaVV1,,,1,cResSeg,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','04','VA8_COMBUS','C',1,0,'Nivel Comb.','Nivel Comb.','Fuel Level','Nivel do Combustibel','Nivel de Combustible','Fuel Level','@!','Pertence("012345")',cUsaVV1,,,1,cResSeg,,,,'S','A','R',,,'0=Vazio;1=Reserva;2=1/4;3=1/2;4=3/4;5=Cheio','0=Vacio;1=Reserva;2=1/4;3=1/2;4=3/4;5=Lleno','0=Empty;1=Reserve;2=1/4;3=1/2;4=3/4;5=Full',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','05','VA8_CODGRU','C',6,0,'Grupo Gener.','Grupo Gener.','Gener. Group','Codigo do Grupo Generico','Codigo de Grupo Generico','Generic Group Code','@!',,cUsaVV1,,,1,cResSeg,,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','06','VA8_ESTEPE','C',1,0,'Estepe','Neum Repuest','Spare wheel','Possui Estepe','Tiene Neum de Repusto','Has Spare wheel','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S','A','R',,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','07','VA8_CODITE','C',6,0,'Item Gener.','Item Gener.','Gener. Item','Codigo do Item Generico','Codigo de Item Generico','Generic Item Code','@!',,cUsaVV1,,,1,cResSeg,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','08','VA8_TOCACD','C',1,0,'Possui CD','Tiene CD','CD','Possui CD','Tiene CD','Has CD player','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','09','VA8_TOCAFT','C',1,0,'Toca Fitas','Autoestereo','Tape player','Possui Toca Fitas','Tiene Autoestereo','Has tape player','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','10','VA8_SOMFR','C',1,0,'Frente Rem.','Panel Desm.','Dettach.Fron','Frente Removivel','Panel Frontal Desmontable','Detachable front','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','11','VA8_MODULO','C',1,0,'Modulo Som','Modulo Sonid','Sound Module','Possui Modulo para o Som','Tiene Modulo de Sonido','Has module for sound','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','12','VA8_TRIANG','C',1,0,'Triangulo','Triangulo','Triangle','Possui Triangulo','Tiene Triangulo','Has triangle','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','13','VA8_DVD','C',1,0,'Possui DVD','Tiene DVD','DVD','Possui DVD','Tiene DVD','Has DVD','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','14','VA8_RODA','C',1,0,'Rodas L.Leve','Llant Deport','L.AlloyWheel','Possui Roda de Liga Leve','Tiene Llantas Deportivas','Has light alloy wheels','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','15','VA8_ANTENA','C',1,0,'Antena','Antena','Antaenna','Possui Antena de Radio','Tiene Antena de Radio','Has radio antaenna','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','16','VA8_DISQUE','C',1,0,'Possui Disq.','CD Multiple','Disk','Possui Disqueteira','Tiene CD Multiple','Has disk drive','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','17','VA8_ESPELD','C',1,0,'Espelho Dir.','Espejo Der.','Right Mirror','Possui Espelho Lado Dir.','Tiene Espejo Lado Der.','Has right-side mirror','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','18','VA8_CALOTA','C',1,0,'Calota','Tapacubos','Hubcap','Possui Calota nas Rodas','Tiene Tapacubos','Has hubcaps on wheels','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','19','VA8_FAROLM','C',1,0,'Farol Milha','Faro Antinie','Mile light','Possui Farol de Milha','Tiene Faro Antiniebla','Has mile light','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','20','VA8_TAPETE','C',1,0,'Tapete','Alfombra','Carpet','Possui Tapete','Tiene Alfombra','Has carpet','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','21','VA8_ACENDE','C',1,0,'Acendedor C.','Encendedor','Lighter','Possui Acendedor Cigarros','Tiene Encendedor Cigar.','Has cigarette lighter','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','22','VA8_BANCO','C',1,0,'Banco Couro','Asiento Cuer','Leather seat','Possui Banco de Couro','Tiene Asientos de Cuero','Does it have leather seat','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','23','VA8_MACACO','C',1,0,'Macaco','Gato','Jack','Possui Macaco','Tiene Gato','Has jack','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','24','VA8_INSULF','C',1,0,'Insulfilm','V. Polarizad','Insu film','Possui Insulfilm','Tiene Vidr. Polarizados','Has insu film','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','25','VA8_ALARME','C',1,0,'Alarme','Alarma','Alarm','Possui Alarme','Tiene Alarma','Has alarm','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','26','VA8_CORTAC','C',1,0,'Corta-Comb.','Corta-Comb.','Fuel lock','Possui Corta Combustivel','Tiene Corta Combustible','Has fuel lock','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','27','VA8_VIDROS','C',1,0,'Vidro Verde','Vidrio Verde','Green glass','Possui Vidros Verdes','Tiene Vidrios Verdes','Has green glasses','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S',,,,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VA8','28','VA8_VIDROE','C',1,0,'Vidro Elet.','Vidrio Elect','Elect.Window','Possui Vidros Eletricos','Tiene Alzavidrios Electr.','Has electric windos','@!','Pertence("01")',cUsaVV1,'"1"',,1,cResSeg,,,,'S','A','R',,,'0=Sim;1=Nao','0=Si;1=No','0=Yes;1=No',,,,,,'S',,,'N','N','N',})
//TABELA VSM
Aadd(aSX3,{'VSM','01','VSM_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','02','VSM_NUMOSV','C',8,0,'Nro da OS','Nro da OS','SO Number','Numero da OS','Numero da OS','SO Number','@E 99999999','FG_Seek("VO1","M->VSM_NUMOSV",1,.f.)',cUsaV1,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','03','VSM_SEQUEN','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','@E 999',,cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','04','VSM_TIPAGR','C',1,0,'Agrupador','Agrupador','Grouper','Agrupador','Agrupador','Grouper','@!','FS_OM010FOK()',cUsaVV1,'FS_SEQ010("2")',,1,cResV1,,,,'S',,,,,'1=Inconveniente;2=Kit Pecas;3=Srv Agrupado;4=Pecas;5=Servicos','1=Inconveniente;2=Repuestos;3=Servicios','1=Inconvenience;2=Parts;3=Services',,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','05','VSM_CODGRU','C',3,0,'Cod do Grupo','Cod de Grupo','Group code','Codigo do Grupo','Codigo del Grupo','Group code','@!S3','FG_Seek("VSK","VE1->VE1_CODMAR+M->VSM_CODGRU",1,.f.)',cUsaV1,,'VSK',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSM','06','VSM_DESGRU','C',30,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group description','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VSK",1,xFilial("VSK")+VE1->VE1_CODMAR+VSM->VSM_CODGRU,"VSK_DESGRU"),"")',,1,cUsaVSJ,,,,'N','V','V',,,,,,,,'Posicione("VSK",1,xFilial("VSK")+VE1->VE1_CODMAR+VSM->VSM_CODGRU,"VSK_DESGRU")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','07','VSM_CODINC','C',15,0,'Inconvenient','Inconvenient','Inconvenient','Codigo do Inconveniente','Codigo do Inconveniente','Code of inconvenient','@!S15','FG_VALIDA(,"VSLTVE1->VE1_CODMAR+M->VSM_CODGRU+M->VSM_CODINC*","M->VSM_DESINC:=VSL->VSL_DESINC,M->VSM_TIPTEM:=VSL->VSL_TIPTEM")',cUsaV1,,'VSK',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSM','08','VSM_DESINC','C',30,0,'Descr Inconv','Descr Inconv','Descr Inconv','Descr do Inconveniente','Descr. del Inconveniente','Descr. of inconvenient','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VSL",1,xFilial("VSL")+VE1->VE1_CODMAR+VSM->VSM_CODGRU+VSM->VSM_CODINC,"VSL_DESINC"),"")',,1,cResVV9,,,,'N',,,,,,,,,'Posicione("VSL",1,xFilial("VSL")+VSM->VSM_CODGRU+VSM->VSM_CODINC,"VSL_DESINC")',,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSM','09','VSM_TIPTEM','C',4,0,'Tipo Tempo','Tipo Tiempo','Type Time','Tipo de Tempo','Tipo de Tiempo','Type of Time','@!','FG_SEEK("VOI","M->VSM_TIPTEM",1,.F.)',cUsaVV1,,'VOI',1,cResV1,,,,'N',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSM','10','VSM_GRUITE','C',4,0,'Grupo Item','Grupo Item','Item group','Grupo Item','Grupo Item','Item group','@!',,cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','11','VSM_CODITE','C',27,0,'Cod. Item','Cod. Item','item code','Codigo do item','Codigo del item','Item code','@!','FG_VALIDA(,"SB1T7M->VSM_GRUITE+M->VSM_CODITE*","M->VSM_DESITE:=SB1->B1_DESC,M->VSM_TIPTEM:=VSL->VSL_TIPTEM")',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','12','VSM_DESITE','C',30,0,'Desc Item','Desc Item','Item descr.','Descricao do Item','Descripcion del Item','Item description','@!',,cUsaVV1,'if(!Inclui,Posicione("SB1",7,xFilial("SB1")+VSM->VSM_GRUITE+VSM->VSM_CODITE,"B1_DESC"),"")',,1,cResVV1,,,,'S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','13','VSM_CODSER','C',15,0,'Servico','Servico','Service','Servico','Servico','Service','@!','FG_VALIDA(,"VO6T2VE1->VE1_CODMAR+M->VSM_CODSER*","M->VSM_DESSER:=VO6->VO6_DESSER") .And. FG_FAPLGM().and. OFC250_AUT()',cUsaVV1,,'VO6SRV',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','14','VSM_DESSER','C',30,0,'Desc Servico','Desc Servico','Serv. Descr.','Descricao do Servico','Descripcion del Servicio','Service description','@!',,cUsaVV1,'if(!Inclui,Posicione("VO6",2,xFilial("VO6")+VE1->VE1_CODMAR+VSM->VSM_CODSER,"VO6_DESSER"),"")',,1,cResVV1,,,,'S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','15','VSM_QTDITE','N',6,0,'Qtd item','Ctd item','Item qty.','Quantidade de itens','Cantidad de items','Number of items','999999',,cUsaVV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','16','VSM_QTDEST','N',6,0,'Qtd Estoque','Ctd. Stock','Qty. in stoc','Quantidade em estoque','Cantidad en stock','Quantity in stock','999999',,cUsaVV1,,,1,cResVV1,,,,'S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','17','VSM_TIPSER','C',3,0,'Tipo Servico','Tipo Servico','Service type','Tipo de Servico','Tipo de Servicio','Service type','@!S3','FG_Seek("VOK","M->VSM_TIPSER",1,.f.)',cUsaVV1,,'VK1',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','18','VSM_CODSEC','C',3,0,'Sec Ofi','Sec Taller','WrkshpSect.','Secao da Oficina','Seccion del Taller','Workshop section','@!S3','FG_Seek("VOD","M->VSM_CODSEC",1,.f.)',cUsaVV1,,'VOD',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','19','VSM_CODPRO','C',6,0,'Cod Produtiv','Cod Mecanico','Product. cod','Codigo do produtivo','Codigo del mecanico','Productive Code','@!','FG_StrZero("M->VSM_CODPRO",6).AND.FG_Seek("VAI","M->VSM_CODPRO",1,.f.).AND.VAI->VAI_FUNPRO=="1"',cUsaVV1,,'A1C',1,cResVV1,,,,'N','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','20','VSM_DATINI','D',8,0,'Data inicial','Fch Inicial','Initial date','Data inicial','Fecha Inicial','Initial date','@D','(dDataBase-M->VSM_DATINI) <= GETMV("MV_DIAALT")',cUsaFil,'Ctod("  /  /  ")',,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','21','VSM_HORINI','N',4,0,'Hora inicial','Hora inicial','Initial time','Hora inicial','Hora inicial','Initial time','@R 99:99','Positivo() .And. M->VSM_HORINI < 2400 .And. Val(right(str(M->VSM_HORINI,4),2)) < 60',cUsaFil,,,1,cResFil,,,,,,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','22','VSM_DATFIN','D',8,0,'Data final','Fecha Final','Final date','Data final','Fecha Final','Final date','@D','M->VSM_DATFIN>=M->VSM_DATINI',cUsaFil,'Ctod("  /  /  ")',,1,cResFil,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','23','VSM_HORFIN','N',4,0,'Hora final','Hora final','Final time','Hora final','Hora final','Final time','@R 99:99','Positivo() .And. M->VSM_HORFIN < 2400 .And. Val(Right(Str(M->VSM_HORFIN,4),2)) < 60',cUsaFil,,,1,cResFil,,,'S',,,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','24','VSM_IMPORT','C',1,0,'Importado','Importado','Imported','Inconveniente importado','Inconveniente importado','Imported inconvenience','@!','Pertence("01")',cUsaVV1,,,1,cResVV1,,,,'S','V',,,,'0=Nao;1=Sim','0=No;1=Si','0=No;1=Yes',,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','25','VSM_CODCAM','C',6,0,'Campanha','Campana','Campaign','Campanha','Campana','Campaign','@!',,cUsaVS1,,'VOP',1,cResVV1,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','26','VSM_IDLIST','N',10,0,'id lista','id lista','List ID','id lista','id lista','List ID','',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','27','VSM_CODFAS','C',3,0,'Fase Produca','Fase Produc.','Produc.Phase','Fase de producacao','Fase de produccion','Production phase','@!','FG_Seek("VZC","M->VSM_CODFAS",1,.f.,"VSM_DESFAS","VZC_DESFAS")',cUsaVS1,,,1,cResVV1,,,,'N','A','R',,,,,,,'M->VSM_TIPAGR=="3"',,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','28','VSM_IDTREE','C',7,0,'id tree','id tree','id tree','id tree','id tree','id tree','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','29','VSM_DESFAS','C',30,0,'Desc Fase','Desc Fase','Phase Descr.','Descricao da Fase','Descripcion de Fase','Phase Description','@!',,cUsaVS1,'IF(!INCLUI,POSICIONE("VZC",1,XFILIAL("VZC")+VSM->VSM_CODFAS,"VZC_DESFAS"),"")',,1,cResVV1,,,,'S','V','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','30','VSM_IDCODE','C',7,0,'id code','id code','Code ID','id code','id code','CodeID','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','31','VSM_ISTREE','C',1,0,'is tree','is tree','is tree','is tree','is tree','is tree','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','32','VSM_PROMPT','C',200,0,'prompt','prompt','prompt','prompt','prompt','prompt','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','33','VSM_CARGO' ,'C',200,0,'Cargo','Cargo','Position','Cargo','Cargo','Position','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSM','34','VSM_CLIENT','C',10,0,'client','client','client','client','client','client','@!',,cUsaFil,,,1,cResFil,,,,'N','A','R',,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','35','VSM_NUMORC','C',8,0,'Nro do Orcto','Nº de Presup','Budget nbr.','Nro do Orcto','Nº de Presupuesto','Budget nbr.','@E 99999999',,cUsaVS1,,,1,cResVV1,,,,'S','V',,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','36','VSM_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de la Marca','Brand code','@!S3',,cUsaVS1,,'VE1',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSM','37','VSM_VALOR','N',14,2,'Valor','Valor','Amount','Valor da peca / servico','Val. de la pieza/servicio','Part/Service amount','@E 999,999,999.99','Positivo()',cUsaVS1,,,1,cResVV1,,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','38','VSM_PERDES','N',6,2,'2% desc','2% desc','2% discount','Perc. de desconto','Porc. de descuento','Discount percentage','999.99','Positivo()',cUsaVS1,,,1,cResVV1,,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','39','VSM_VALDES','N',12,2,'Valor desc','Valor desc','Disc. amount','Valor do desconto','Valor del descuento','Discount amount','@E 999,999,999.99','Positivo()',cUsaVS1,,,1,cResVV1,,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','40','VSM_TOTAL','N',12,2,'Total','Total','Total','Total','Total','Total','@E 999,999,999.99',,cUsaVS1,,,1,cResVV1,,,,,'V','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','41','VSM_OBSERV','M',70,0,'Observacao','Observacion','Notes','Observacao','Observacion','Notes','@!',,cUsaVS1,'IF(!INCLUI,E_MSMM(VSM->VSM_OBSMEM,70),"")',,1,cResVV1,,,,,,'V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','42','VSM_OBSMEM','C',6,0,'Obs','Obs','Notes','Observacao','Observacion','Notes','',,cUsaFil,,,1,cResFil,,,,,,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSM','43','VSM_APROVA','C',1,0,'Aprovado','Aprovado','Aprovado','Aprovado','Aprovado','Aprovado','@!',,cUsaVS1,,,1,cResCar,,,'U','N','A','R',,,'0=Nao;1=Sim',,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VSM','14','VSM_TEMPAD','N',5,0,'Tempo Padrao','Tiemp.Estand','Stand.Time','Tempo Padrao','Tiempo Estandar','Standard Time','@R 999:99','Positivo()',cUsaVV1Pro,,,1,cResPES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VZB
Aadd(aSX3,{'VZB','01','VZB_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VZB','02','VZB_STATUS','C',1,0,'Contato','Contacto','Contact','Contato','Contacto','Contact','@!','ML500A()',	cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,'1=A realizar;2=Realizado;3=Nao sugerir','1=Por realizar;2=Realizado;3=No sugerir','1=To be made;2=Made;3=Do not suggest',,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','03','VZB_DATA','D',8,0,'Data Levant','Fch. Analis.','Survey date','Data do levantamento','Fecha del analisis','Survey date','@D',,cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','04','VZB_CHASSI','C',25,0,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!',,cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','05','VZB_CODGRU','C',3,0,'Cod do Grupo','Cod do Grupo','Group code','Codigo do Grupo','Codigo del Grupo','Group code','@!S3',,cUsaVV1,,'VSK',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','06','VZB_DESGRU','C',30,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group description','@!S30',,cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','07','VZB_CODINC','C',15,0,'Cod Inconven','Cod Inconven','Inconv. code','Codigo do Inconveniente','Codigo del Inconveniente','Inconvenience code','@!S15',,cUsaVV1,,'VSL',1,cResVV1,,,,,,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','08','VZB_DESINC','C',30,0,'Descr Inconv','Descr Inconv','Inconv.descr','Descr do Inconveniente','Descr del Inconveniente','Inconvenience description','@!S30',,cUsaVV1,,,1,cResVV1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','09','VZB_CODCLI','C',6,0,'Cod Cliente','Cod Cliente','CustomerCode','codigo do cliente','codigo del cliente','Customer code','@!',,cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','10','VZB_LOJA','C',2,0,'Loja','Tienda','Store','Loja do cliente','Tienda del cliente','Customer store','@!',,cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','11','VZB_NOMCLI','C',20,0,'Nome','Nombre','Name','Nome do cliente','Nombre del cliente','Customer name','@!',,cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','12','VZB_TEL','C',15,0,'Telefone','Telefono','Telephone','Telefone do cliente','Telefono del cliente','Customer telephone','@!',,cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','13','VZB_DTPRAG','D',8,0,'Dt Prox Agen','Fch Prox Ag.','NextSched.Dt','data proxima agenda','fecha proxima agenda','Next schedule date','@D',,cUsaVV1,,,1,cResVV1,,,,'S','A','R',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VZB','14','VZB_NOMFIL','C',30,0,'Nome Filtro','NombreFiltro','Filter name','Nome do Filtro','Nombre del filtro','Filter name','@!',,cUsaVV1,,,1,cResVV1,,,,,'A','R',,,,,,,,,,,'N',,,'N','N','N',})
//TABELA VSO
Aadd(aSX3,{'VSO','01','VSO_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','02','VSO_DATAGE','D',8,0,'Dt Agenda/o','Fch Agenda/o','Sched. date','Data do Agendamento','Fecha Agendamiento','Schedule date','@D','NaoVazio() .and. FS_MUDADATA()',cUsaV1,'DDATABASE',,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','03','VSO_HORAGE','C',4,0,'Hora Agenda','Hora Agenda','Agenda Time','Hora da Agenda','Hora da Agenda','Agenda Time','@R 99:99','FG_STRZERO("M->VSO_HORAGE",4).AND.Val(M->VSO_HORAGE) < 2400 .And. Val(right(str(Val(M->VSO_HORAGE),4),2)) < 60.and.FS_HORAGE()',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','04','VSO_NUMBOX','C',3,0,'Num Box','Num Box','Box number','Numero do box','Numero de box','Box number','@!','FS_VALAGE()',cUsaVV1,,'BOX',1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSO','05','VSO_STATUS','C',1,0,'Status','Estatus','Status','Status do agendamento','Estatus de agendamiento','Schedule status','@!','FS_OM350ST()',cUsaVV1,'"1"',,1,cResVV1,,,,'S',,,,,'1=Agendado;2=Iniciado;3=Finalizado;4=Cancelado','1=Programado;2=Iniciado;3=Finalizado;4=Anulado','1=Scheduled;2=Started;3=Finished;4=Cancelled',,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','06','VSO_GETKEY','C',25,0,'Chv Veiculo','Clav.Vehicul','Clav.Vehicul','Chave do Veiculo','Clave de Vehiculo','Vehicle s Key','@!S25','FS_GETKEYA()',cUsaVV1,,'V14',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSO','07','VSO_PROVEI','C',6,0,'Proprietario','Proprietario','Owner','Proprietario do Veiculo','Propietario de Vehiculo','Vehicles Owner','@!S6',,cUsaVV1,,'VSA',1,cResDES,,,,'S',,,,,,,,,,'Posicione("VV1",1,xFilial("VV1")+VO1->VO1_CHAINT,"VV1_PROATU")',,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSO','08','VSO_LOJPRO','C',2,0,'Loja','Negocio','Unit','Loja do Proprietario','Negocio del Propietario','Owners Unit','@!','FG_Seek("SA1","M->VSO_PROVEI+M->VSO_LOJPRO",1,.f.,"VSO_NOMPRO","A1_NREDUZ")',cUsaVV1,,,1,cResDES,,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','09','VSO_NOMPRO','C',20,0,'Nome Propr','Nomb Propr','Owner Name','Nome do Proprietario','Nombre de Propietario','Name of Owner','@!S20',,cUsaVV1,'If(!Inclui,Posicione("SA1",1,xFilial("SA1")+M->VSO_PROVEI+M->VSO_LOJPRO,"A1_NREDUZ"),"")',,1,cResPES,,,,'S',,,,,,,,,,'Posicione("SA1",1,xFilial("SA1")+VSO->VSO_PROVEI+VSO->VSO_LOJPRO,"A1_NOME")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','10','VSO_ENDPRO','C',30,0,'End Propr','Dir Propr','Owners Addr','Endereco do Proprietario','Direccion de Propietario','Owners Address','@!S30',,cUsaVV1,'If(!Inclui,SA1->A1_END,"")',,1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','11','VSO_CIDPRO','C',20,0,'Cidade','Ciudad','City','Cidade','Ciudad','City','@!S20',,cUsaVV1,'If(!Inclui,Posicione("VAM",1,SA1->A1_IBGE,"VAM_DESCID"),"")',,1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','12','VSO_ESTPRO','C',2,0,'UF','Prov.','State','Estado','Provincia','State','@!S2',,cUsaVV1,'If(!Inclui,Posicione("VAM",1,SA1->A1_IBGE,"VAM_ESTADO"),"")',,1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','13','VSO_FONPRO','C',15,0,'Telefone','Telefono','Phone Number','Telefone','Telefono','Telephone','@!S8',,cUsaVV1,'If(!Inclui,SA1->A1_TEL,"")',,1,cResPES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','14','VSO_EMAIL','C' ,50,0,'E-Mail','E-Mail','E-Mail','E-Mail','E-Mail','E-Mail','',,cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'S','N','N',})
Aadd(aSX3,{'VSO','15','VSO_PLAVEI','C',10,0,'Placa Veic','Chapa Vehic','Vehic.Plate','Placa do Veiculo','Chapa de Vehiculo','Vehicles Plate','@!S10',,cUsaVV1,'If(!Inclui,VV1->VV1_PLAVEI,"")',,1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','16','VSO_CODFRO','C',6 ,0,'Cod Frota','Cod Flota','Fleet Code','Codigo da Frota','Codigo de Flota','Code of Fleet','@!S6',,cUsaVV1,'If(!Inclui,VV1->VV1_CODFRO,"")',,1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','17','VSO_CHAINT','C',6 ,0,'Chassi Inter','Chassi Inter','Intern Chass','Numero Interno do Chassi','Numero Interno de Chasis','Internal Number of Chassi','@!S6',,cUsaV1,,,1,cResDES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','18','VSO_CODMAR','C',3 ,0,'Cod Marca','Cod Marca','Brand code','Codigo da marca','Codigo de la marca','Brand code','@!','fg_seek("VE1","M->VSO_CODMAR",1,.f.,"VSO_DESMAR","VE1_DESMAR")',cUsaVV1,,'VE1',1,cResPES,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','19','VSO_DESMAR','C',30,0,'Marca','Marca','Brand','marca','marca','Marca','@!S30',,cUsaVV1,'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VSO->VSO_CODMAR,"VE1_DESMAR"),"")',,1,cResDES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','20','VSO_MODVEI','C',30,0,'Mod Veiculo','Mod Vehiculo','VehicleModel','Modelo do Veiculo','Modelo de Vehiculo','Vehicle model','@!S20','FG_Seek("VV2","M->VSO_CODMAR+M->VSO_MODVEI",1,.f.,"VSO_DESMOD","VV2_DESMOD")',cUsaVV1,,'VV2',1,cResPES,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','21','VSO_SEGMOD','C',10,0,'Segmento','Segmento','Segment','Segmento do Modelo','Segmento del Modelo','Model segment','@!S10','Vazio() .or. FG_Seek("VVX","M->VSO_CODMAR+M->VSO_SEGMOD",1,.f.)',cUsaVV1,,,1,cResPES,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','22','VSO_DESMOD','C',30,0,'Modelo','Modelo','Model','Modelo','Modelo','Model','@!S30',,cUsaVV1,'If(!Inclui,Posicione("VV2",1,xFilial("VV2")+VSO->VSO_CODMAR+VSO->VSO_MODVEI,"VV2_DESMOD"),"")',,1,cResPES,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','23','VSO_DESCOR','C',30,0,'Cor','Color','Color','Descricao da Cor','Descripcion de Color','Description of Color','@S20',,cUsaVV1,'If(!Inclui,Posicione("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI,"VVC_DESCRI"),"")',,1,cResDES,,,,'N','V','V',,,,,,,,'POSICIONE("VVC",1,xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI,"VVC_DESCRI")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','24','VSO_TEMPAD','N',5 ,0,'Tp Padrao','Tp Estandar','StandardTime','Tempo padrao','Tempo padrao','Standard Time','@R 999:99','FS_VALAGE()',cUsaVV1,,,1,cResPES,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','25','VSO_OBSMEM','C',6 ,0,'OCO-MEM','OCO-MEM','OCO-MEM','OCO-MEM','OCO-MEM','OCO-MEM','@!',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','26','VSO_OBSERV','M',70,0,'Observacao','Observacao','Note','Observacao','Observacao','Note','',,cUsaVV1,'E_MSMM(VSO->VSO_OBSMEM,70)',,1,cResPES,,,,'S','A','V',,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','27','VSO_NUMOSV','C',8,0,'Nro da OS','Nro da OS','SO Number','Numero da OS','Numero da OS','SO Number','@E 99999999',,cUsaVSJ,,,1,cResVV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','28','VSO_NUMIDE','C',6,0,'Num Identif','Num Identif','ID number','Numero de Identificacao','Numero Identificacion','Identification number','@E 999999',,cUsaVV1,,,1,cResVV1,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','29','VSO_DATREG','D',8,0,'Dt Registro','Fch Registro','Regist. date','Data de registro','Fecha de registro','Registration date','@D',,cUsaVV1,'DDATABASE',,1,cResPES,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','30','VSO_HORREG','N',5,0,'Hr Registro','Hr Registro','Record time','Hora de registro','Hora de registro','Record time','@R 999:99',,cUsaVV1,'VAL(SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2))',,1,cResPES,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSO','31','VSO_FUNAGE','C',6,0,'Agendado por','Agendado por','Scheduled by','Agendamento realizado por','Agendamiento realizado p/','Scheduled by','@!S6',,cUsaVV1,'Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC")','VAI1',1,cResDES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','32','VSO_NOMAGE','C',20,0,'Nome','Nombre','Name','Pessoa realizou contato','Persona realizo contato','Person who contacted','@!S20',,cUsaVV1,'VAI->VAI_NOMTEC',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("VAI",1,xFilial("VAI")+VSO->VSO_FUNAGE,"VAI_NOMTEC")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSO','33','VSO_NUMORC','C',8,0,'Nro Orcament','N. Presup','Budget Nbr.','Numero do Orcamento','Numero del Presupuesto','Budget Number','@!',,cUsaVV1,,,1,cResPES,,,,,'V','R',,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VSP
Aadd(aSX3,{'VSP','01','VSP_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSP','02','VSP_NUMIDE','C',6,0,'Num Identif','Num Identif','ID Nbr.','Numero de Identificacao','Numero Identificacion','Identification number','@E 999999',,cUsaV1,,,1,cResPES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSP','03','VSP_CODGRU','C',3,0,'Cod do Grupo','Cod de Grupo','Group code','Codigo do Grupo','Codigo del Grupo','Group code','@!S3','FG_Seek("VSK","M->VSO_CODMAR+M->VSP_CODGRU",1,.f.,"VSP_DESGRU","VSK_DESGRU")',cUsaV1,,'VSK',1,cResPES,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSP','04','VSP_DESGRU','C',30,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group description','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VSK",1,xFilial("VSK")+VE1->VE1_CODMAR+VSP->VSP_CODGRU,"VSK_DESGRU"),"")',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("VSK",1,xFilial("VSK")+VSP->VSP_CODGRU,"VSK_DESGRU")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSP','05','VSP_CODINC','C',15,0,'Cod Inconven','Cod Inconven','Inconv. Code','Codigo do Inconveniente','Codigo del Inconveniente','Inconvenience code','@!S15','FG_Seek("VSL","M->VSO_CODMAR+M->VSP_CODGRU+M->VSP_CODINC",1,.f.,"VSP_DESINC","VSL_DESINC")',cUsaV1,,'VSL',1,cResVV9,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSP','06','VSP_DESINC','C',30,0,'Descr Inconv','Descr Inconv','Descr Inconv','Descr do Inconveniente','Descr do Inconveniente','Descr do Inconveniente','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VSL",1,xFilial("VSL")+VE1->VE1_CODMAR+VSP->VSP_CODGRU+VSP->VSP_CODINC,"VSL_DESINC"),"")',,1,cResVV9,,,,'N','V','V',,,,,,,,'Posicione("VSL",1,xFilial("VSL")+VSP->VSP_CODGRU+VSP->VSP_CODINC,"VSL_DESINC")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSP','07','VSP_TEMPAD','N',5,0,'tp padrao','tp estandar','StandardTime','Tempo padrao','Tiempo estandar','Standard Time','@R 999:99',,cUsaVV1,,,1,cResPES,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSP','08','VSP_GARANT','C',1,0,'Garantia','Garantia','Garantia','Garantia','Garantia','Garantia','@!',,cUsaSeg,'"0"',,1,cResDES,,,,'N','A','R',,,'0=Nao;1=Sim',,,,,,,,'S',,,'N','N','N',})
//TABELA VSK
Aadd(aSX3,{'VSK','01','VSK_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSK','02','VSK_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo da Marca','Brand Code','@!S3','FG_EK("VSK").And.FG_Seek("VE1","M->VSK_CODMAR",1,.f.,"VSK_DESMAR","VE1_DESMAR")',cUsaVV1,,'VE1',1,cResVV1,,,,'S',,,,,,,,,'Inclui',,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSK','03','VSK_DESMAR','C',30,0,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Trademark Description','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VE1",1,xFilial("VE1")+VSK->VSK_CODMAR,"VE1_DESMAR"),"")',,1,cResFil,,,,'N','V','V',,,,,,,,'Posicione("VE1",1,xFilial("VE1")+VSK->VSK_CODMAR,"VE1_DESMAR")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSK','04','VSK_CODGRU','C',3,0,'Cod Grupo','Cod Grupo','Group Code','Cod Grp do Inconveniente','Cod Grp de Inconveniente','Inconvenient group code','@!S3','FG_STRZERO("M->VSK_CODGRU",3).and.FG_EK("VSK")',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,'Vazio()',,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSK','05','VSK_DESGRU','C',30,0,'Descr Grupo','Descr Grupo','Group Descr.','Descr Grp do Inconvenient','Descr Grp de Inconvenient','Inconvenient group descr.','@!S30','NaoVazio()',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VSL
Aadd(aSX3,{'VSL','01','VSL_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','02','VSL_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VSL_CODMAR",1,.f.,"VSL_DESMAR","VE1_DESMAR") .and. FG_EK("VSL")',cUsaVV0,,'VE1',1,cResVV1,,,,'S',,,,,,,,,'inclui',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','03','VSL_DESMAR','C',30,0,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Trademark Description','@!S30',,cUsaVV0,'if(!Inclui,Posicione("VE1",1,xFilial("VE1")+VSL->VSL_CODMAR,"VE1_DESMAR"),"")',,1,cResFil,,,,'N','V','V',,,,,,,,'Posicione("VE1",1,xFilial("VE1")+VSL->VSL_CODMAR,"VE1_DESMAR")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','04','VSL_CODGRU','C',3,0,'Cod do Grupo','Cod de Grupo','Group code','Codigo do Grupo','Codigo del Grupo','Group code','@!S3','FG_Seek("VSK","VE1->VE1_CODMAR+M->VSL_CODGRU",1,.f.,"VSL_DESGRU","VSK_DESGRU") .and. FG_EK("VSL")',cUsaV1,,'VSK',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','05','VSL_DESGRU','C',30,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group description','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VSK",1,xFilial("VSK")+VSL->VSL_CODMAR+VSL->VSL_CODGRU,"VSK_DESGRU"),"")',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("VSK",1,xFilial("VSK")+VSL->VSL_CODMAR+VSL->VSL_CODGRU,"VSK_DESGRU")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','06','VSL_CODINC','C',15,0,'Inconvenient','Inconvenient','Inconvenient','Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente','@!S15','Existchav("VSL",VE1->VE1_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FG_EK("VSL") .and. FS_GETINCON()',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSL','07','VSL_DESINC','C',30,0,'Descr Inconv','Descr Inconv','Descr Inconv','Descr do Inconveniente','Descr do Inconveniente','Descr do Inconveniente','@!S30','NaoVazio()',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSL','08','VSL_TIPTEM','C',4,0,'Tp de Tempo','Tp de Tempo','Tp de Tempo','Tipo de Tempo','Tipo de Tempo','Tipo de Tempo','@!','FG_Seek("VOI","M->VSL_TIPTEM",1,.f.,"VSL_DESTEM","VOI_DESTTE")',cUsaVV1,,'VOI',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VSL','09','VSL_DESTEM','C',30,0,'Descricao','Descripcion','Description','Descricao do Tp de Tempo','Descripcion de Tp Tiempo','Time type description','@!S30',,cUsaVV1,'if(!Inclui,Posicione("VOI",1,xFilial("VOI")+VSL->VSL_TIPTEM,"VOI_DESTTE"),"")',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("VOI",1,xFilial("VOI")+VSL->VSL_TIPTEM,"VOI_DESTTE")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','10','VSL_TEMPAD','N',5,0,'Tp padrao','Tp estandar','StandardTime','Tempo padrao','Tiempo estandar','Standard Time','@R 999:99','M->VSL_TEMPAD >= 0',cUsaVV1,,,1,cResVV1,,,,'N',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSL','11','VSL_KILOME','N',8,0,'Km Inicial','Km Inicial','Km Inicial','Km Inicial','Km Inicial','Km Inicial','@E 99,999,999','M->VSL_KILOME >= 0',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VSL','12','VSL_KILFIN','N',8,0,'Km Final','Km Final','Km Final','Km Final','Km Final','Km Final','@E 99,999,999','M->VSL_KILFIN >= 0',cUsaVV1,,,1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','13','VSL_PERINI','N',5,0,'Dias Inicial','Dias Inicial','Dias Inicial','Dias Inicial valid Dt Vda','Dias Inicial valid Dt Vda','Dias Inicial valid Dt Vda','99999','M->VSL_PERINI >= 0',cUsaVV1,,,1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','14','VSL_PERFIN','N',5,0,'Dias Final','Dias Final','Dias Final','Dias Final valid Dt Venda','Dias Final valid Dt Venda','Dias Final valid Dt Venda','99999','M->VSL_PERFIN >= 0',cUsaVV1,,,1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','15','VSL_TPCONC','C',4,0,'TpTempo Conc','TpTempo Conc','TpTempo Conc','Tipo Tempo Concessionaria','Tipo Tempo Concessionaria','Tipo Tempo Concessionaria','@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPCONC",1,.f.)',cUsaVV1,,'VOI',1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','16','VSL_TPFABR','C',4,0,'TpTempo Fabr','TpTempo Fabr','TpTempo Fabr','Tipo Tempo Fabrica','Tipo Tempo Fabrica','Tipo Tempo Fabrica','@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPFABR",1,.f.)',cUsaVV1,,'VOI',1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','17','VSL_TPOUTR','C',4,0,'TpTempo Outr','TpTempo Outr','TpTempo Outr','Tipo Tempo Outros','Tipo Tempo Outros','Tipo Tempo Outros','@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPOUTR",1,.f.)',cUsaVV1,,'VOI',1,cResVV1,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VSL','18','VSL_APROVA','C',1,0,'Aprovado','Aprobado','Approved','Aprovado','Aprobado','Approved','@!','Pertence("01")',cUsaVV1,,,1,cResVV1,,,,,'A','R',,,'0=Nao;1=Sim','0=No;1=Si','0=No;1=Yes',,,,,,'S',,,'N','N','N',})
//TABELA VAJ
Aadd(aSX3,{'VAJ','01','VAJ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','02','VAJ_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo da Marca','Codigo da Marca','@!S3',,cUsaV1,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','03','VAJ_CODGRU','C',3,0,'Cod do Grupo','Cod do Grupo','Group Cod','Codigo do Grupo','Codigo del Grupo','Group Code','@!S3',,cUsaV1,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','04','VAJ_CODINC','C',15,0,'Inconvenient','Inconvenient','Inconvenient','Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente','@!S15',,cUsaV1,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','05','VAJ_TIPTEM','C',4,0,'Tp de Tempo','Tp de Tiempo','Time type','Tipo de Tempo','Tipo de Tiempo','Time type','@!',,cUsaFil,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','06','VAJ_CODMOD','C',30,0,'Mod Veiculo','Mod Vehiculo','Vehic.Model','Modelo do Veiculo','Modelo de Vehiculo','Vehicle Model','@!','vazio() .or. ExistCpo("VV2",M->VSL_CODMAR+M->VAJ_CODMOD,1)',cUsaV1,,'VAA',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','07','VAJ_CODSEG','C',10,0,'Segmento','Segmento','Segment','Segmento do Modelo','Segmento de Modelo','Model Segment','@!S10','vazio() .or. FG_Seek("VVX","M->VSL_CODMAR+M->VAJ_CODSEG",1,.f.)',cUsaSeg,,'VAB',1,cResDES,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','08','VAJ_TIPSER','C',3,0,'Tipo Servico','Tip.Servicio','Type Service','Tipo de Servico','Tipo de Servicio','Type of Service','@!S3','FG_Seek("VOK","M->VAJ_TIPSER",1,.f.,"VAJ_DESSER","VOK_DESSER").And.FS_TPSTPT(VSL->VSL_TIPTEM,M->VAJ_TIPSER)',cUsaSeg,,'VK1',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','09','VAJ_CODSEC','C',3,0,'Sec Oficina','Sec.Taller','Workshop Sec','Secao da Oficina','Seccion de Taller','Section of Workshop','@!S3','FG_Seek("VOD","M->VAJ_CODSEC",1,.f.,"VAJ_DESSEC","VOD_DESSEC")',cUsaVV1,,'VOD',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','10','VAJ_CODSER','C',15,0,'Cod Servico','Cod Servico','Serv.Code','Codigo do Servico','Codigo de Servicio','Code of Service','@!S15','FS_DESSERX()',cUsaVV1,,'VO7',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','11','VAJ_DESSER','C',20,0,'Descricao','Descripcion','Description','Descricao do Servico','Descripcion del Servicio','Descript. of  Service','@!S20',,cUsaVV1,'Posicione("VO6",2,xFilial("VO6")+FG_MARSRV(VAJ->VAJ_CODMAR,VAJ->VAJ_CODSER)+VAJ->VAJ_CODSER,"VO6_DESSER")',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("VO6",2,xFilial("VO6")+VAJ->VAJ_CODMAR+VAJ->VAJ_CODSER,"VO6_DESSER")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','12','VAJ_GRUPEC','C',4,0,'Grupo Item','Grupo Item','Item Group','Grupo do Item','Grupo do Item','Item Group','@!S4','FG_Seek("SBM","M->VAJ_GRUPEC",1,.f.).And.FG_GRUTEM(M->VSL_TIPTEM).and.SBM->BM_CODMAR==VSL->VSL_CODMAR',cUsaVV1,,'E11',1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','13','VAJ_CODPEC','C',27,0,'Codigo Item','Codigo Item','Item Code','Codigo do Item','Codigo do Item','Item Code','@!S27','FG_Seek("SB1","M->VAJ_GRUPEC+M->VAJ_CODPEC",7,.f.,"VAJ_DESPEC","B1_DESC")',cUsaV1,,'B21',1,cResVV1,,,,'S',,,,,,,,'RtPict("VAJ_GRUPEC")',,,,,'S',,,'S','N','N',})
Aadd(aSX3,{'VAJ','14','VAJ_DESPEC','C',30,0,'Descricao','Descripcion','Description','Descricao do Item','Descripcion del Item','Descript. of Item','@!S30',,cUsaVV1,'Posicione("SB1",7,xFilial("SB1")+VAJ->VAJ_GRUPEC+VAJ->VAJ_CODPEC,"B1_DESC")',,1,cResDES,,,,'S','V','V',,,,,,,,'Posicione("SB1",7,xFilial("SB1")+VAJ->VAJ_GRUPEC+VAJ->VAJ_CODPEC,"B1_DESC")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VAJ','15','VAJ_QTDPEC','N',6,0,'Qtd Requisit','Ctd Requerid','Qty Request.','Qtde Requisitada','Ctd Requerida','Quantity Requested','@E 999,999','M->VAJ_QTDPEC > 0',cUsaVV1,,,1,cResVV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VVL
Aadd(aSX3,{'VVL','01','VVL_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','02','VVL_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VVL_CODMAR",1,.f.)',cUsaV1,,'VE1',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','03','VVL_MODVEI','C',30,0,'Mod Veiculo','Mod Vehiculo','Vehic. Model','Modelo do Veiculo','Modelo de Vehiculo',"Vehicle's Model",'@!','FG_Seek("VV2","M->VVL_CODMAR+M->VVL_MODVEI",1,.f.,"VVL_DESMOD","VV2_DESMOD")',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','04','VVL_SEGMOD','C',10,0,'Segmento','Segmento','Segment','Segmento do Modelo','Segmento de Modelo','Model Segmentl','@!S10','Vazio() .or. FG_Seek("VVX","M->VVL_CODMAR+M->VVL_SEGMOD",1,.f.)',cUsaV1,,'VVX',1,cResDES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','05','VVL_DESMOD','C',30,0,'Descricao','Descripcion','Description','Descricao do Modelo','Descripcion de Modelo','Description of Model','@!S30','',cUsaVV1,,,1,cResDES,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','06','VVL_DATGAR','D',8,0,'Dt Garantia','Fc. Garantia','Warranty Dt.','Data a garantia do modelo','Fch.garantia de modelo',"Model`s Warranty Date",'@D','EXISTCHAV("VVL",M->VV2_CODMAR+M->VV2_MODVEI+M->VV2_SEGMOD+Dtos(M->VVL_DATGAR))',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','07','VVL_PERGAR','N',8,0,'Prazo Valid','Plazo Valid.','Valid.Term','Prazo Validade Garantia','Plazo Validez Garantia','Warranty Term','@E 99999999','',cUsaVV1,,,1,cResPES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVL','08','VVL_KILGAR','N',8,0,'Km garantia','Km garantia','Warranty Km.','Kilometragem da Garantia','Kilometraje de Garantia','Warranty Mileage','@E 99,999,999','',cUsaVV1,,,1,cResPES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VVN
Aadd(aSX3,{'VVN','01','VVN_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','02','VVN_TPGREX','C',1,0,'Tp Gar Esten','Tp Gar Exten','Ext.War.Tp.','Tipo Garantia Estendida','Tipo Garantia Extendida','Type of Extended Warranty','@!S1','PERTENCE("12").and.FG_EK("VVN",,,"EXITPGREX")',cUsaVV1,,,1,cResVV0,,,,'S',,,,,'1=Fabrica;2=Concessionaria','1=Fabrica;2=Concesionaria','1=Factory;2=Car dealer',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','03','VVN_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','FG_Seek("VE1","M->VVN_CODMAR",1,.f.,"VVN_DESMAR","VE1_DESMAR").AND.FG_EK("VVN",,,"EXITPGREX")',cUsaV1,,'VE1',1,cResDES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','04','VVN_DESMAR','C',30,0,'Descricao','Descripcion','Description','Descricao da Marca','Descripcion de Marca','Trademark Description','@!S30',,cUsaVV1PRO,'If(!Inclui,Posicione("VE1",1,xFilial("VE1")+VVN->VVN_CODMAR,"VE1_CODMAR"),"")',,1,cResVO1DES,,,,'S','V','V',,,,,,,,'Posicione("VE1",1,xFilial("VE1")+VVN->VVN_CODMAR,"VE1_DESMAR")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','05','VVN_MODVEI','C',30,0,'Mod Veiculo','Mod Vehiculo','Vehic. Model','Modelo do Veiculo','Modelo de Vehiculo',"Vehicle's Model",'@!','FG_Seek("VV2","M->VVN_CODMAR+M->VVN_MODVEI",1,.f.,"VVN_DESMOD","VV2_DESMOD").AND.M->VVN_CODMAR==VE1->VE1_CODMAR',cUsaV1,,'VV2',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','06','VVN_DESMOD','C',30,0,'Descricao','Descripcion','Description','Descricao do Modelo','Descripcion de Modelo','Description of Model','@!S30','',cUsaVV1,,,1,cResDES,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','07','VVN_CODGAR','C',15,0,'Cod Garantia','Cod Garantia','Warrant.Code','Codigo da Garantia','Codigo de Garantia','Warranty Code','@!S15','FG_EK("VVN",,,"EXITPGREX")',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','08','VVN_DESCRI','C',30,0,'Descr Garant','Descr Garant','Warran.Desc.','Descr Garantia Estendida','Descr Garantia Extendida','Extend. Warran. Descript.','@!S30','NaoVazio()',cUsaVV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','09','VVN_COBPEC','C',1,0,'Cobre Pecas','Cubre Piezas','Cover Parts','Cobert de Pecas Garantia','Cobert de Piezas Garantia','Cover Guarantee parts','@!S1','PERTENCE("01")',cUsaVV1,,,1,cResV1,,,,'S',,,,,'1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','10','VVN_COBSRV','C',1,0,'Cobre Srvs','Cubre Srvs','Cover Srvs','Cobert de Srvs Garantia','Cobert de Srvs Garantia','Cover Guarantee Srvc','@!S1','PERTENCE("01")',cUsaVV1,,,1,cResV1,,,,'S',,,,,'1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','11','VVN_PRZGAR','N',4,0,'Prz Validade','Plazo Valid.','Valid.Term','Prazo Valid Garant Estend','Plazo Valid Garant Extend','Ext.Warr.Valid.Term','@E 9999','M->VVN_PRZGAR > 0',cUsaVV1,,,1,cResVV9,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','12','VVN_KILGAR','N',8,0,'Km Gar Esten','Km Gar Exten','Ext.Warr.Odo','Km da Garantia Estendida','Km Garantia Extendida','Extended Warran. Odometer','@E 99,999,999','M->VVN_KILGAR > 0',cUsaVV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','13','VVN_DATPRC','D',8,0,'Dt Apl Preco','Fc Apl Prec.','Price Ap.Dt.','Dt da Aplicacao do Preco','Fch.Aplicacion Precio','Price Applying Date','@D','',cUsaV1,,,1,cResDES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','14','VVN_SEGMOD','C',10,0,'Segmento','Segmento','Segment','Segmento do Modelo','Segmento de Modelo','Model Segment','@!S10','Vazio() .or. FG_Seek("VVX","M->VVN_CODMAR+M->VVN_SEGMOD",1,.f.)',cUsaV1,,'VVS',1,cResDES,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VVN','15','VVN_VALMOD','N',12,2,'Valor','Valor','Value','Valor do Modelo','Valor de Modelo','Model Value','@E 999,999,999.99','',cUsaVV1PRO,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VOU
Aadd(aSX3,{'VOU','01','VOU_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','02','VOU_NUMINT','C',8,0,'Nro Interno','Nro Interno','Internal Num','Numero Interno','Numero Interno','Internal Number','@!S8','',cUsaV1,,,1,cResV1,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','03','VOU_CHASSI','C',25,0,'Chassi','Chasis','Chassis','Chassi','Chasis','Chassis','@!S25','NaoVazio()',cUsaV1,,'V15',1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','04','VOU_KILVEI','N',8,0,'Kilometragem','Kilometraje','Kilometers','Kilometragem da execucao','Kilometraje de ejecucion','Kilometers Repair Perfor.','@E 99,999,999',,cUsaVV1,,,1,cResPES,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','05','VOU_NUMOSV','C',8,0,'Nro da OS','Nro da OS','SO Number','Numero da OS','Numero da OS','SO Number','@E 99999999',,cUsaVV1,,,1,cResVV1PRO,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','06','VOU_DATEXE','D',8,0,'Dt Execucao','Fc.Ejecucion','Dt Perform.','Dt Execucao do Reparo','Fch Ejecucion de Arreglo','Date of Repair Perform.','@D',,cUsaVV1,'Ctod("  /  /  ")',,1,cResVV1PRO,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','07','VOU_EXECUT','C',6,0,'Executor','Ejecutor','Performer','Identificacao do Executor','Identificac de Ejecutor','Identif. of Performer','@E 999999',,cUsaVV1,,,1,cResVV1PRO,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOU','08','VOU_CRMOK ','C',1,0,'Flag CRM','Flag CRM','Flag CRM','Indica se foi gerado CRM','Indica si genero CRM','Indicates if CRM generate','@!',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
//TABELA VOP
Aadd(aSX3,{'VOP','01','VOP_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','02','VOP_NUMINT','C',8,0,'Nro Interno','Nro Interno','Internal Num','Numero Interno','Numero Interno','Internal Number','@E 99999999','',cUsaV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','03','VOP_TIPPEN','C',1,0,'Tp Pendencia','Tp Pendiente','Type pend it','Tipo de Pendencia','Tipo de Pendiente','Type of Pending Item','@!S1','PERTENCE("123")',cUsaVV1,,,1,cResV1,,,,'S',,,,,'1=Campanha Tecnica;2=Pendencia Tecnica;3=Assunto Tecnico','1=Campana Tecnica;2=Pendiente Tecnico;3=Asunto Tecnico','1=Technical Campaign;2=Technical Pending;3=Technical Subject',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','04','VOP_DATCAM','D',8,0,'Dt Campanha','Fc.Campana','Dt Campaign','Data da Campanha','Fecha de Campana','Date of Campaign','@D',,cUsaVV1,'dDataBase',,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','05','VOP_NUMCAM','C',6,0,'Nro Campanha','Nro Campana','Campaign Nr.','Numero da Campanha','Numero de Campana','Number of Campaign','@!',,cUsaVV1,,,1,cResVV1PRO,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','06','VOP_DATVEN','D',8,0,'Dt Vencto','Fc Vencto','Date Matur.','Data Vencto da Campanha','Fecha Vencto de Campana','Date of Mat. of Campaign','@D','vazio().or.If(M->VOP_DATVEN>M->VOP_DATCAM,.t.,.f.)',cUsaVV1,,,1,cResV1,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','07','VOP_PEREXE','N',5,1,'Perc Execut','Porc Ejecut','Perc Perform','Percentual Executado','Porcentaje Ejecutado','Percentage Performed','@E 999.9',,cUsaVV1,,,1,cResPES,,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','08','VOP_NOMCAM','C',40,0,'Nome Campanh','Nomb Campana','Campaign Nm.','Nome da Campanha','Nombre de Campana','Name of Campaign','@!',,cUsaVV1,,,1,cResVV1PRO,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','09','VOP_CODMAR','C',3,0,'Marca','Marca','Brand','Codigo da Marca','Codigo de Marca','Brand Code','@!S3','Vazio() .or. FG_Seek("VE1","M->VOP_CODMAR",1,.f.)',cUsaVV1,,'VE1',1,cResVV1PRO,,,,'S',,,,,,,,,'M->VOP_TIPPEN == "1"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','10','VOP_ASSCAM','M',70,0,'Ass Campanha','As Campana','Campaign Sub','Assunto da Campanha','Asunto de Campana','Subject of Campaign','@!','',cUsaVV1,'E_MSMM(VOP->VOP_ASSMEM,70)',,1,cResV1,,,,'N',,'V',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','11','VOP_ASSMEM','C',6,0,'Aux ass','Aux as','Ass.Aux.','Aux ass','Aux as','Aux Ass','@!S6',,cUsaFil,,,1,cResFil,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','12','VOP_CHAINI','C',25,0,'Chassi Inic','Chasis Inic','Init.Chassis','Chassi Inicial','Chasis Inicial','Initial chassis','@!',,cUsaVV1,,,1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','13','VOP_CHAFIN','C',25,0,'Chassi Final','Chasis Final','Final Chassis','Chassi Final','Chasis Final','Final Chassis','@!',,cUsaVV1,,,1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','14','VOP_MODINI','C',30,0,'Mod Inicial','Mod Inicial','Initi. Model','Mod Inicial','Mod Inicial','Initial Model','@!',,cUsaVV1,,"VV2",1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','15','VOP_MODFIN','C',30,0,'Mod Final','Mod Final','Final Model','Mod Final','Mod Final','Final Model','@!',,cUsaVV1,,"VV2",1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','16','VOP_DATINI','D',8,0,'Data Inicial','Data Inicial','Initial Date','Data Inicial','Fecha Inicial','Initial Date','@D',,cUsaVV1,,,1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','17','VOP_DATFIN','D',8,0,'Data Final','Data Final','Final Date','Data Final','Fecha Final','Final Date','@D',,cUsaVV1,,,1,cResCar,,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VOP','18','VOP_OBRIGA','C',1,0,'Obrigatorio','Obligatorio','Compulsory','Obrigatorio','Obligatorio','Compulsory','@!',,cUsaFil,,,1,cResV1,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})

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
Aadd(aSIX,{'VSK','1','VSK_FILIAL+VSK_CODMAR+VSK_CODGRU','Marca + Cod Grupo','Marca + Cod Grupo','Marca + Cod Grupo','S','','','S'})
Aadd(aSIX,{'VSL','1','VSL_FILIAL+VSL_CODMAR+VSL_CODGRU+VSL_CODINC','Marca + Cod do Grupo + Inconvenient','Marca + Cod do Grupo + Inconvenient','Marca + Cod do Grupo + Inconvenient','S','','','S'})
Aadd(aSIX,{'VSL','2','VSL_FILIAL+VSL_CODINC','Inconvenient','Inconvenient','Inconvenient','S','','','S'})
Aadd(aSIX,{'VAJ','1','VAJ_FILIAL+VAJ_CODMAR+VAJ_CODGRU+VAJ_CODINC+VAJ_TIPTEM+VAJ_CODMOD+VAJ_CODSEG+VAJ_TIPSER+VAJ_CODSER+VAJ_GRUPEC+VAJ_CODPEC','Marca + Cod do Grupo + Inconvenient + Tp de Tempo + Mod Veiculo + Segm','Marca + Cod do Grupo + Inconvenient + Tp de Tempo + Mod Veiculo + Segm','Marca + Cod do Grupo + Inconvenient + Tp de Tempo + Mod Veiculo + Segm','S','','','S'})
Aadd(aSIX,{'VSP','1','VSP_FILIAL+VSP_NUMIDE+VSP_CODGRU+VSP_CODINC','Num Identif + Cod do Grupo + Cod Inconven','Num Identif + Cod do Grupo + Cod Inconven','Num Identif + Cod do Grupo + Cod Inconven','S','','','S'})
Aadd(aSIX,{'VSO','1','VSO_FILIAL+VSO_NUMIDE','Num Identif','Num Identif','Num Identif','S','','','S'})
Aadd(aSIX,{'VSO','2','VSO_FILIAL+DTOS(VSO_DATAGE)+VSO_HORAGE+VSO_GETKEY','Dt Agenda/o + Hora Agenda + Chv Veiculo','Fch Agenda/o + Hora Agenda + Clav.Vehicul','Sched. date + Agenda Time + Vehicle Key','S','','','S'})
Aadd(aSIX,{'VSO','3','VSO_FILIAL+VSO_GETKEY+DTOS(VSO_DATAGE)','Chv Veiculo + Dt Agenda/o','Clav.Vehicul + Fch Agenda/o','Vehicle Key + Sched. date','S','','','S'})
Aadd(aSIX,{'VSO','4','VSO_FILIAL+VSO_NUMBOX+DTOS(VSO_DATAGE)+VSO_HORAGE','Num Box + Dt Agenda/o + Hora Agenda','Nro Box + Fch Agenda/o + Hora Agenda','Box number + Sched. date + Agenda Time','S','','','S'})
Aadd(aSIX,{'VSO','5','VSO_FILIAL+VSO_NUMOSV','Nro da OS','Nro da OS','Nro da OS','S','','','S'})
Aadd(aSIX,{'VZB','1','VZB_FILIAL+DTOS(VZB_DATA)+VZB_CHASSI','Data Levant + Chassi','Data Levant + Chassi','Data Levant + Chassi','S','','','S'})
Aadd(aSIX,{'VZB','2','VZB_FILIAL+VZB_CHASSI+VZB_CODGRU+VZB_CODINC','Chassi + Cod do Grupo + Cod Inconven','Chassi + Cod do Grupo + Cod Inconven','Chassi + Cod do Grupo + Cod Inconven','S','','','S'})
Aadd(aSIX,{'VSM','1','VSM_FILIAL+VSM_NUMOSV+VSM_SEQUEN+VSM_CODGRU+VSM_CODINC','Nro da OS + Sequencia + Cod do Grupo + Inconvenient','NºOS + Secuencia + Cod de Grupo + Inconvenient','SO Number + Sequence + Group code + Inconvenient','S','','','S'})
Aadd(aSIX,{'VSM','2','VSM_FILIAL+VSM_NUMOSV+VSM_CODGRU+VSM_CODINC','Nro da OS + Cod do Grupo + Inconvenient','NºOS + Cod de Grupo + Inconvenient','SO Number + Group code + Inconvenient','S','','','S'})
Aadd(aSIX,{'VSM','3','VSM_FILIAL+VSM_NUMOSV+VSM_SEQUEN+VSM_TIPAGR+VSM_CODGRU+VSM_CODINC','Nro da OS + Sequencia + Agrupador + Cod do Grupo + Inconvenient','NºOS + Secuencia + Agrupador + Cod de Grupo + Inconvenient','SO Number + Sequence + Grouping + Group code + Inconvenient','S','','','S'})
Aadd(aSIX,{'VSM','4','VSM_FILIAL+VSM_NUMOSV+VSM_SEQUEN+VSM_TIPAGR+VSM_GRUITE+VSM_CODITE','Nro da OS + Sequencia + Agrupador + Grupo Item + Cod. Item','NºOS + Secuencia + Agrupador + Grupo Item + Cod. Item','SO Number + Sequence + Grouping + Item group + item code','S','','','S'})
Aadd(aSIX,{'VSM','5','VSM_FILIAL+VSM_NUMOSV+VSM_SEQUEN+VSM_TIPAGR+VSM_CODSER','Nro da OS + Sequencia + Agrupador + Servico','NºOS + Secuencia + Agrupador + Servicio','SO Number + Sequence + Grouping + Service','S','','','S'})
Aadd(aSIX,{'VSM','6','VSM_FILIAL+VSM_NUMORC+VSM_IDTREE+VSM_IDCODE','Nro do Orcto + id tree + id code','Nº de Presup + id tree + id code','Budget nbr. + id tree + Code ID','S','','','N'})
Aadd(aSIX,{'VSM','7','VSM_FILIAL+VSM_NUMORC+VSM_IDCODE+VSM_IDTREE','Nro do Orcto + id code + id tree','Nº de Presup + id code + id tree','Budget nbr. + Code ID + id tree','S','','','N'})
Aadd(aSIX,{'VSM','8','VSM_FILIAL+VSM_NUMORC+VSM_PROMPT','Nro do Orcto + prompt','Nº de Presup + prompt','Budget nbr. + prompt','S','','','N'})
Aadd(aSIX,{'VSM','9','VSM_FILIAL+VSM_DESINC','Descr Inconv','Descr Inconv','Descr Inconv','S','','','N'})
Aadd(aSIX,{'VSM','A','VSM_FILIAL+VSM_NUMORC+VSM_SEQUEN+VSM_TIPAGR+VSM_CODGRU+VSM_CODINC','Nro do Orcto + Sequencia + Agrupador + Cod do Grupo + Inconvenient','Nº de Presup + Secuencia + Agrupador + Cod de Grupo + Inconvenient','Budget nbr. + Sequence + Grouping + Group code + Inconvenient','S','','','S'})
Aadd(aSIX,{'VSM','B','VSM_FILIAL+VSM_NUMORC+VSM_SEQUEN+VSM_TIPAGR+VSM_GRUITE+VSM_CODITE','Nro do Orcto + Sequencia + Agrupador + Grupo Item + Cod. Item','Nº de Presup + Secuencia + Agrupador + Grupo Item + Cod. Item','Budget nbr. + Sequence + Grouping + Item group + item code','S','','','S'})
Aadd(aSIX,{'VSM','C','VSM_FILIAL+VSM_NUMORC+VSM_SEQUEN+VSM_TIPAGR+VSM_CODSER','Nro do Orcto + Sequencia + Agrupador + Servico','Nº de Presup + Secuencia + Agrupador + Servicio','Budget nbr. + Sequence + Grouping + Service','S','','','S'})
Aadd(aSIX,{'VVL','1','VVL_FILIAL+VVL_CODMAR+VVL_MODVEI+VVL_SEGMOD+DTOS(VVL_DATGAR)','Marca + Mod Veiculo + Segmento + Dt Garantia','Marca + Mod Vehiculo + Segmento + Fc. Garantia','Brand + Vehic. Model + Segment + Warranty Dt.','S','','','S'})
Aadd(aSIX,{'VVN','1','VVN_FILIAL+VVN_TPGREX+VVN_CODMAR+VVN_CODGAR','Tp Gar Esten + Marca + Cod Garantia','Tp Gar Exten + Marca + Cod Garantia','Ext.War.Tp. + Brand + Warrant.Code','S','','','S'})
Aadd(aSIX,{'VA8','1','VA8_FILIAL+VA8_NUMOSV','Numero da OS','Numero OS','SO Number','S','','','S'})
Aadd(aSIX,{'VON','1','VON_FILIAL+VON_NUMBOX','Nro do Box','Nro Box','Box Number','S','','','S'})
Aadd(aSIX,{'VON','2','VON_FILIAL+VON_CODSEC+VON_NUMBOX','Sec Oficina + Nro do Box','Sec Taller + Nro Box','Workshop Sec + Box Number','S','','','S'})
Aadd(aSIX,{'VOP','1','VOP_FILIAL+VOP_NUMINT','Nro Interno','Nro Interno','Inter Number','S','','','S'})
Aadd(aSIX,{'VOP','2','VOP_FILIAL+VOP_TIPPEN+VOP_NUMINT','Tipo Pendencia + Nro Interno','Tp Pendiente + Nro Interno','Type pend it + Inter Number','S','','','S'})
Aadd(aSIX,{'VOP','3','VOP_FILIAL+VOP_NUMCAM+VOP_TIPPEN','Nro Campanha + Tp Pendencia','Nro Campana + Tp Pendiente','Campaign Nr. + Type pend it','S','','','S'})
Aadd(aSIX,{'VOP','4','VOP_FILIAL+VOP_CHAFIN','Chassi Final','Chasis Final','Final Chassis','S','','','S'})
Aadd(aSIX,{'VOP','5','VOP_FILIAL+VOP_MODFIN','Modelo Final','Mod Final','Final Model','S','','','S'})
Aadd(aSIX,{'VOP','6','VOP_FILIAL+DTOS(VOP_DATFIN)','Data Final','Data Final','Final Date','S','','','S'})
Aadd(aSIX,{'VOU','1','VOU_FILIAL+VOU_NUMINT+VOU_CHASSI','Nro Interno + Chassi','Nro Interno + Chasis','Internal Num + Chassis','S','','','S'})
Aadd(aSIX,{'VOU','2','VOU_FILIAL+VOU_CHASSI','Chassi','Chasis','Chassis','S','','','S'})
Aadd(aSIX,{'VSR','1','VSR_FILIAL+VSR_NUMOSV+VSR_CODGRU+VSR_ITEM+VSR_AVARIA','Numero OS + Grupo Gener. + Item + Avaria','Numero OS + Grupo Gener. + Item + Averia','SO Number + Gener. Group + Item + Damage','S','','','S'})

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
	DbSelectArea("SX6")
	DbSetOrder(1)
	If DbSeek(xFilial("SX6")+"MV_OPESPGA")
		RecLock("SX6",!Found())
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_OPESPGA"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Codigo de Operacao Especial para Garantia. Ex: 61"
			SX6->X6_DSCSPA  := SX6->X6_DESCRIC
			SX6->X6_DSCENG  := SX6->X6_DESCRIC
			SX6->X6_DESC1   := ""
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2   := ""
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := "61"
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME    := "S"
		MsUnLock()
	EndIf	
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
Aadd(aSXB,{'VB1A','1','01','DB','Itens Alternativos','Itens Alternativos','Itens Alternativos','SB1',''})
Aadd(aSXB,{'VB1A','2','01','01','Codigo','Codigo','Codigo','',''})
Aadd(aSXB,{'VB1A','4','01','01','Codigo','Codigo','Codigo','B1_COD',''})
Aadd(aSXB,{'VB1A','4','01','02','Grupo','Grupo','Grupo','B1_GRUPO',''})
Aadd(aSXB,{'VB1A','4','01','03','Descricao','Descricao','Descricao','B1_DESC',''})
Aadd(aSXB,{'VB1A','5','01','','','','','SB1->B1_COD',''})
Aadd(aSXB,{'VB1A','5','02','','','','','SB1->B1_GRUPO',''})
Aadd(aSXB,{'VB1A','5','03','','','','','SB1->B1_CODITE',''})
Aadd(aSXB,{'VB1A','5','04','','','','','SB1->B1_DESC',''})

Aadd(aSXB,{'VB1B','1','01','DB','Itens Alternativos','Itens Alternativos','Itens Alternativos','VB1',''})
Aadd(aSXB,{'VB1B','2','01','02','Filial + Codigo Alte','Filial + Codigo Alte','Filial + Codigo Alte','',''})
Aadd(aSXB,{'VB1B','4','01','01','Ch. It. Alt.','Ch. It. Alt.','Ch. It. Alt.','VB1_KEYALT',''})
Aadd(aSXB,{'VB1B','4','01','02','Cod. Mestre','Cod. Mestre','Cod. Mestre','VB1_COD',''})
Aadd(aSXB,{'VB1B','4','01','03','Grupo','Grupo','Grupo','VB1_GRUPO',''})
Aadd(aSXB,{'VB1B','4','01','04','Cod Item','Cod Item','Cod Item','VB1_CODITE',''})
Aadd(aSXB,{'VB1B','4','01','05','Descricao','Descricao','Descricao','VB1_DESC',''})
Aadd(aSXB,{'VB1B','5','01','','','','','VB1->VB1_KEYALT',''})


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
Return(lOpen)

