#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH136653  ³ Autor ³ MICROSIGA             ³ Data ³ 06/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH136653()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP
Private lAtuGF5  := .F., lAtuGF6  := .F., lAtuGF7  := .F., lAtuGN4 := .F. // Status se criou os campos

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH136653]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
			cTexto += GeraSIX()

			End Transaction
	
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
				dbSelectArea(aArqUpd[nx])
			Next nX		

			// Atualiza a Tabela GFs_FILATE
 		If lAtuGF5
			 cSql := " UPDATE "+ RetSqlName("GF5")
			 cSql += " SET GF5_FILATE = GF5_FILIAL "
			 cSql += " WHERE D_E_L_E_T_ <> '*' AND GF5_FILATE = ' ' AND GF5_FILIAL <> '  ' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GF5")
			  Return(nil)
			 EndIf
				lAtuGF5 := .F.
			Endif 
			
			If lAtuGF6
			 cSql := " UPDATE "+ RetSqlName("GF6")
			 cSql += " SET GF6_FILATE = GF6_FILIAL "
			 cSql += " WHERE D_E_L_E_T_ <> '*' AND GF6_FILATE = ' ' AND GF6_FILIAL <> '  ' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GF6")
			  Return(nil)
			 EndIf
				lAtuGF6 := .F.
			Endif
			
			If lAtuGF7
			 cSql := " UPDATE "+ RetSqlName("GF7")
			 cSql += " SET GF7_FILATE = GF7_FILIAL "
			 cSql += " WHERE D_E_L_E_T_ <> '*' AND GF7_FILATE = ' ' AND GF7_FILIAL <> '  ' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GF7")
			  Return(nil)
			 EndIf
				lAtuGF7 := .F.
			Endif
			
			// Atualiza a Tabela GN4 - Gera Valor
 		If lAtuGN4
			 cSql := " UPDATE " + RetSqlName("GN4")
			 cSql += " SET GN4_GERVAL = '1' "
			 cSql += " WHERE D_E_L_E_T_ <> '*' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GN4")
			  Return(nil)
			 EndIf
				lAtuGF5 := .F.
			Endif 

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH136653] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local aRegs  		:= {}
Local cTexto 		:= ''
Local aCReord  := {}
Local aHelp    := {}, aHelpI := {}, aHelpE := {}

/***********************************************************************************************************/
aCReord  := {{"GCZ_FILATE", "GCZ_FILFAT"}}

aRegs  := {}
AADD(aRegs,{"GCZ","27","GCZ_FILATE","C",02,00,"Fil. Atendim","            ","            ","Filial de Atendimento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GCZ_FILATE")
 DbSetOrder(1)
 DBSkip(-1)
 If SX3->X3_CAMPO <> "GCZ_FILFAT" 
  HS_Reorden("GCZ", aCReord,, @aRegs)
  HS_Ajusta(aRegs, @aArqUpd, @cTexto)
 EndIf
EndIf


/***********************************************************************************************************/
aCReord  := {{"GF5_FILATE", "GF5_FILIAL"}}

aRegs  := {}
AADD(aRegs,{"GF5","02","GF5_FILATE","C",02,00,"Fil. Atendim","            ","            ","Filial de Atendimento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GF5_FILATE")
 HS_Reorden("GF5", aCReord,, @aRegs)
 lAtuGF5 := .T.
EndIf

AADD(aRegs,{"GF5","24","GF5_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38PAC(GF5->GF5_NRSEQG, GF5->GF5_FILATE)                                                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC(GF5->GF5_NRSEQG)                                                      ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","13","GF5_DSMGLO","C",40,00,"Descricao   ","Descripcion ","Description ","Descricao do motivo glosa","Descripcion motivo glosa ","Description of cut reason","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_IniPadR('GDM', 1, GF5->GF5_CDMGLO, 'GDM_DESC',, .F.,, GF5->GF5_FILATE)                                                       ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GDM',1,xFilial('GDM')+GF5->GF5_CDMGLO,'GDM_DESC')                    ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","21","GF5_DSJGLO","C",40,00,"Descricao   ","Descricao   ","Descricao   ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GG9', 1, GF5->GF5_CDJGLO, 'GG9_DSJGLO',, .F.,, GF5->GF5_FILATE)                                                     ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","POSICIONE('GG9',1,XFILIAL('GG9')+GF5->GF5_CDJGLO,'GG9_DSJGLO')                  ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","22","GF5_REGATE","C",06,00,"Atendimento ","Atencion    ","Service     ","Atendimento              ","Atencion                 ","Service                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF5->GF5_NRSEQG, 'GCZ_REGATE',, .F.,, GF5->GF5_FILATE)                                                     ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38ATE(GF5->GF5_NRSEQG)                                                      ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","23","GF5_NRGUIA","C",20,00,"Nr. Guia    ","Nr. Form.   ","Form number ","Nr. Guia                 ","Nr. Formulario           ","Form number              ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF5->GF5_NRSEQG, 'GCZ_NRGUIA',, .F.,, GF5->GF5_FILATE)                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38GUIA( GF5->GF5_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","25","GF5_DATATE","D",08,00,"Dt.Atendim. ","Fc.Atenc.   ","Service Date","Data de Atendimento      ","Fecha de Atencion        ","Service Date             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38DATE( GF5->GF5_NRSEQG, GF5->GF5_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38DATE( GF5->GF5_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","26","GF5_HORATE","C",05,00,"Hora Atendim","Hora Atenc. ","Service Hour","Hora do Atendimento      ","Hora do Atencion         ","Service Hour             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38HATE( GF5->GF5_NRSEQG, GF5->GF5_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38HATE( GF5->GF5_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","03","GF5_NRSEQG","C",06,00,"Nro.Seq.Guia","NºSec.Form. ","Form Seq.Nbr","Numero sequencial da guia","Numero secuencial form.  ","Form Sequential Number   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"•À"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF5","06","GF5_DDESPE","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao do Mat/Med     ","Descripcion del Mat/Med. ","Mat/Med Description      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('SB1', 1, GF5->GF5_CODDES, 'B1_DESC',, .F.)                                                                          ","      ",01,"”À"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('SB1', 1, xFilial('SB1') + GF5->GF5_CODDES, 'B1_DESC')                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

/***********************************************************************************************************/
aCReord  := {{"GF6_FILATE", "GF6_FILIAL"}}

aRegs  := {}
AADD(aRegs,{"GF6","02","GF6_FILATE","C",02,00,"Fil. Atendim","            ","            ","Filial de Atendimento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GF6_FILATE")
 HS_Reorden("GF6", aCReord,, @aRegs)
 lAtuGF6 := .T.
EndIf

AADD(aRegs,{"GF6","06","GF6_DDESPE","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao do Mat/Med     ","Descripcion del Mat/Med  ","Mat/Med Description      ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GAA', 1, GF6->GF6_CODDES, 'GAA_DESC',, .F.,, GF6->GF6_FILATE)                                                       ","      ",01,"”À"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GAA', 1, xFilial('GAA') + GF6->GF6_CODDES, 'GAA_DESC')               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","13","GF6_DSMGLO","C",40,00,"Descricao   ","Descripcion ","Description ","Descricao do motivo glosa","Descripcion motivo glosa ","Description of cut reason","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GDM', 1, GF6->GF6_CDMGLO, 'GDM_DESC',, .F.,, GF6->GF6_FILATE)                                                       ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GDM',1,xFilial('GDM')+GF6->GF6_CDMGLO,'GDM_DESC')                    ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","21","GF6_DSJGLO","C",40,00,"Descricao   ","Descricao   ","Descricao   ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GG9', 1, GF6->GF6_CDJGLO, 'GG9_DSJGLO',, .F.,, GF6->GF6_FILATE)                                                     ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","POSICIONE('GG9',1,XFILIAL('GG9')+GF6->GF6_CDJGLO,'GG9_DSJGLO')                  ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","23","GF6_REGATE","C",06,00,"Atendimento ","Atencion    ","Service     ","Atendimento              ","Atencion                 ","Service                  ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF6->GF6_NRSEQG, 'GCZ_REGATE',, .F.,, GF6->GF6_FILATE)                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38ATE( GF6->GF6_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","24","GF6_NRGUIA","C",20,00,"Nr. Guia    ","Nr. Form.   ","Form number ","Nr. Guia                 ","Nr. Form.                ","Form number              ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF6->GF6_NRSEQG, 'GCZ_NRGUIA',, .F.,, GF6->GF6_FILATE)                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38GUIA( GF6->GF6_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","25","GF6_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38PAC( GF6->GF6_NRSEQG, GF6->GF6_FILATE )                                                                                   ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC( GF6->GF6_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","26","GF6_DATATE","D",08,00,"Dt.Atendim. ","Fc.Atenc.   ","Service Date","Data de Atendimento      ","Fecha de Atenc.          ","Service Date             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38DATE( GF6->GF6_NRSEQG, GF6->GF6_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38DATE( GF6->GF6_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","27","GF6_HORATE","C",05,00,"Hora Atendim","Hora Atendim","Service Hour","Hora do Atendimento      ","Hora do Atencion         ","Service Hour             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38HATE( GF6->GF6_NRSEQG, GF6->GF6_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38HATE( GF6->GF6_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF6","03","GF6_NRSEQG","C",06,00,"Nro.Seq.Guia","Nro.Sec. For","Guia Seq.No.","Numero sequencial da guia","Numero secuencial Form.  ","Guia Seq.Number          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"•À"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

/***********************************************************************************************************/
aCReord  := {{"GF7_FILATE", "GF7_FILIAL"}}

aRegs  := {}
AADD(aRegs,{"GF7","02","GF7_FILATE","C",02,00,"Fil. Atendim","            ","            ","Filial de Atendimento    ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","                                                                                                                                ","      ",01,"şÀ"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GF7_FILATE")
 HS_Reorden("GF7", aCReord,, @aRegs)
 lAtuGF7 := .T.
EndIf

AADD(aRegs,{"GF7","07","GF7_DDESPE","C",30,00,"Descricao   ","Descripcion ","Description ","Descricao do Mat/Med     ","Descripcion del Mat/Med  ","Description of Mat/Med   ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GA7', 1, GF7->GF7_CODDES, 'GA7_DESC',, .F.,, GF7->GF7_FILATE)                                                       ","      ",01,"”À"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GA7', 1, xFilial('GA7') + GF7->GF7_CODDES, 'GA7_DESC')               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","14","GF7_DSMGLO","C",40,00,"Descricao   ","Descripcion ","Description ","Descricao do motivo glosa","Descripcion motivo glosa ","Description of cut reason","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€€","HS_IniPadR('GDM', 1, GF7->GF7_CDMGLO, 'GDM_DESC',, .F.,, GF7->GF7_FILATE)                                                       ","      ",01,"şÀ"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GDM',1,xFilial('GDM')+GF7->GF7_CDMGLO,'GDM_DESC')                    ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","20","GF7_DSJGLO","C",40,00,"Descricao   ","Descricao   ","Descricao   ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","Desc. Just. Glosa        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GG9', 1, GF7->GF7_CDJGLO, 'GG9_DSJGLO',, .F.,, GF7->GF7_FILATE)                                                     ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","POSICIONE('GG9',1,XFILIAL('GG9')+GF7->GF7_CDJGLO,'GG9_DSJGLO')                  ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","27","GF7_REGATE","C",06,00,"Atendimento ","Atencion    ","Service     ","Atendimento              ","Atencion                 ","Service                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF7->GF7_NRSEQG, 'GCZ_REGATE',, .F.,, GF7->GF7_FILATE)                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38ATE( GF7->GF7_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","28","GF7_NRGUIA","C",20,00,"Nr. Guia    ","Nr. Form.   ","Form number ","Nr. Guia                 ","Nr. Form.                ","Form number              ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('GCZ', 1, GF7->GF7_NRSEQG, 'GCZ_NRGUIA',, .F.,, GF7->GF7_FILATE)                                                     ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38GUIA( GF7->GF7_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","29","GF7_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38PAC( GF7->GF7_NRSEQG, GF7->GF7_FILATE )                                                                                   ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC( GF7->GF7_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","30","GF7_DATATE","D",08,00,"Dt.Atendim. ","Fcha atenc. ","Service Date","Data de Atendimento      ","Fecha de Atencion        ","Service Date             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38DATE( GF7->GF7_NRSEQG, GF7->GF7_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38DATE( GF7->GF7_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","31","GF7_HORATE","C",05,00,"Hora Atendim","Hora Atenc. ","Service Hour","Hora do Atendimento      ","Hora do Atencion         ","Service Hour             ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_M38HATE( GF7->GF7_NRSEQG, GF7->GF7_FILATE )                                                                                  ","      ",01,"–À"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38HATE( GF7->GF7_NRSEQG )                                                   ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GF7","03","GF7_NRSEQG","C",06,00,"Nro.Seq.Guia","NºSec.Form  ","Seq Num Guid","Numero sequencial da guia","Numero secuencial formul.","Sequential Number Guide  ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"•À"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

/***********************************************************************************************************/
aRegs  := {}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GN4_GERVAL")
 lAtuGN4 := .T.
EndIf

AADD(aRegs,{"GN4","27","GN4_GERVAL","C",01,00,"Gera Valor  ","            ","            ","Gera Valor Plantao       ","                         ","                         ","@!                                           ","Pertence('01') .And. HS_VLDAC3() .And. HS_GDAtrib(oGN4 , {{nGN4STAREG, 'BR_AMARELO', 'BR_VERDE'}})                              ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"şÀ"," "," ","S","S","A","R","€","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})  

//HELP - GN4_GERVAL
aHelp := { "Informe 'Sim' para que o apontamento ",;
           "de platão seja pago ao médico. Ou informe 'Não'",;
           "para que o apontamento não seja repassado",;
	          "ao médico na rotina de Pagamento de Plantão"}									

cHelp := "GN4_GERVAL"

PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}

AADD(aRegs,{"GF5","8","GF5_FILATE + GF5_NREXTC + GF5_SEQDES + GF5_STATUS                                                                                                               ","Codigo + Seq.Despesa + Status                                         "," +  +                                                                 "," +  +                                                                 ","S","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GF6","8","GF6_FILATE + GF6_NREXTC + GF6_SEQDES + GF6_STATUS                                                                                                               ","Codigo + Seq.Despesa + Status                                         "," +  +                                                                 "," +  +                                                                 ","S","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GF7","9","GF7_FILATE + GF7_NREXTC + GF7_SEQDES + GF7_ORIDES                                                                                                               ","Codigo + Seq.Despesa + Origem                                         ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

AADD(aRegs,{"GCZ","P","GCZ_FILFAT+GCZ_NREXTC+GCZ_NRSEQG                                                                                                                                ","Fil. Faturam+Ext.Convenio+Nro.Seq.Guia                                ","Ext.Convenio+Nro.Sec.Form                                             ","H.Care Stat+Nro.Sec.Form                                              ","S","                                                                                                                                                                ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))
