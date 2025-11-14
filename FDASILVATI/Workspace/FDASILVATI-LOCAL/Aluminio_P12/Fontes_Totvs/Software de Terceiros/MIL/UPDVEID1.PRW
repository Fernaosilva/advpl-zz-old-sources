#INCLUDE "Protheus.ch" 

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"               // o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"         // nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"                  // deixa alterar a ordem
#DEFINE X3_RES	"€€"                    // nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
      
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDVEID1 ³ Autor ³ Thiago                ³ Data ³ 12/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Update para subir VEIXX (movimentação de veículos)         ³±±
±±³          ³ SX3/SXB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC       ³ 00000006100/2011 - Replica versao 11 - UPDVEICR            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Veiculos                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDVEID1()
						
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
±±³ Uso      ³ Atualizacao VEICULOS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Dicionario de Arquivos...")
//			VEIAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Perguntes...")
//			VEIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Parametros...")
//			VEIAtuSX6()   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//			IncProc("Analisando Help...")		
//			AjustaHelp()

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
±±³Fun‡…o    ³VEIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*
Static Function VEIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("VAW")
	RecLock("SX2", .F. )
	SX2->X2_PYME   := 'N'
	SX2->X2_MODULO := 11
	MsUnlock()
EndIf

aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY'}

ProcRegua(Len(aSX2))
 
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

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
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function VEIAtuSX3()  
Local aSX3    := {}
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}
Local j       := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local ni      := 0

aHelpPor:= {}
aHelpEng:= {}
aHelpSpa:= {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID'                                                                   ,'X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VVF',,'VVF_CODFOR',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",VX000VLDENC(),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_LOJA',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",VX000VLDENC(),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_FORPAG',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",FG_Seek("SE4","M->VVF_FORPAG",1,.f.,"VVF_DESFPG","E4_DESCRI") .and. VX000VLDENC(),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})

Aadd(aSX3,{'VVF',,'VVF_TESFRE',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",FG_Seek("SF4","M->VVF_TESFRE",1,.f.) .and. MaAvalTES("E",M->VVF_TESFRE),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_SERNFI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",VX000VLDENC(),VM000VERNF(M->VVF_NUMNFI+M->VVF_SERNFI+M->VVF_CODFOR+M->VVF_LOJA))',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_VALMOV',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_TOTAL","VX000",M->VVF_VALMOV),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_TOTSEG',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_SEGURO","VX000",M->VVF_VALSEG),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_TOTFRE',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_FRETE","VX000",M->VVF_VALFRE),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_DESACE',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_DESPESA","VVG00",M->VVF_DESACE).and.VX000ATUF1(),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_VBAIPI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_BASEIPI","VX000",M->VVF_VBAIPI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_VALIPI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALIPI","VX000",M->VVF_VALIPI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_VBAICM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_BASEICM","VX000",M->VVF_VBAICM),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_ALIICM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",.T.,VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_TOTICM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALICM","VX000",M->VVF_TOTICM),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_ICMRET',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("NF_VALSOL","VX000",M->VVF_ICMRET),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVF',,'VVF_CODBCO',,,,,,,,,,,'IIF(LEFT(FUNNAME(),4)=="VEIX",Vazio().or.FG_StrZero("M->VVF_CODBCO",3,.f.).and.FG_Seek("SA6","M->VVF_CODBCO",1,.f.),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_CHASSI',,,,,,,,,,,'IF(LEFT(FUNNAME(),5) == "VEIXA",VX000Inc("VV1",0,3),(FG_POSVEI("M->VVG_CHASSI",).or..t.).and.VE000Inc("VV1",0,3))',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_CODTES',,,,,,,,,,,'FG_Seek("SF4","M->VVG_CODTES",1,.f.).and.MaAvalTes("E",M->VVG_CODTES).and.MaFisRef("IT_TES","VVG00",M->VVG_CODTES).and.VM000TE()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_ESTVEI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",Pertence("01").and.VX000ALMVEI(),Pertence("01").and.FS_AlmVei())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VALUNI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALMERC","VVG00",M->VVG_VALUNI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VALDES',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_DESCONTO","VVG00",M->VVG_VALDES),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_TOTSEG',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_SEGURO","VVG00",M->VVG_TOTSEG),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_TOTFRE',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_FRETE","VVG00",M->VVG_TOTFRE),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_DESACE',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_DESPESA","VVG00",M->VVG_DESACE),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VBAIPI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASEIPI","VVG00",M->VVG_VBAIPI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_ALIIPI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_ALIQIPI","VVG00",M->VVG_ALIIPI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VALIPI',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALIPI","VVG00",M->VVG_VALIPI),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VBAICM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASEICM","VVG00",M->VVG_VBAICM),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_ALIICM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_ALIQICM","VVG00",M->VVG_ALIICM),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_ICMCOM',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALICM","VVG00",M->VVG_ICMCOM),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_VBICRT',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_BASESOL","VVG00",M->VVG_VBICRT),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_ICMRET',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALSOL","VVG00",M->VVG_ICMRET),VM000VLD())',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_PISENT',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALPS2","VVG00",M->VVG_PISENT),.T.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVG',,'VVG_COFENT',,,,,,,,,,,'IIF(LEFT(FUNNAME(),5)=="VEIXA",MaFisRef("IT_VALCF2","VVG00",M->VVG_COFENT),.T.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})


Aadd(aSX3,{'VV0',,'VV0_DATMOV',,,,,,,,,,,'If(INCLUI,M->VV0_DATMOV==DDATABASE,if(M->VV0_OPEMOV=="S",(M->VV0_DATMOV==DataValida(M->VV0_DATMOV)),M->VV0_DATMOV==VV0_DATMOV))'})
Aadd(aSX3,{'VV0',,'VV0_CODCLI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",VX001VLDENC(),FG_Seek("SA1","M->VV0_CODCLI",1,.f.) .AND. FS_VMCLI010())'})
Aadd(aSX3,{'VV0',,'VV0_LOJA'  ,,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",VX001VLDENC(),VM011VLDENC())'})
Aadd(aSX3,{'VV0',,'VV0_CHASSI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",FG_POSVEI("M->VV0_CHASSI") .AND. VX002VEIC(),GETKEYVEI(M->VV0_CHASSI,2) .AND. DADOS017())'})
Aadd(aSX3,{'VV0',,'VV0_VALMOV',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_VALMERC","VX001",M->VV0_VALMOV),M->VV0_VALMOV > 0 .and. FS_VALOR011())'})
Aadd(aSX3,{'VV0',,'VV0_DESACE',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_DESPESA","VX001",M->VV0_DESACE).AND.VX002VLDENC(),Positivo().AND.FS_VALOR011())'})
Aadd(aSX3,{'VV0',,'VV0_VALDES',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_DESCONTO","VX001",M->VV0_VALDES),FS_VALOR011())'})
Aadd(aSX3,{'VV0',,'VV0_VALTOT',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_TOTAL","VX001",M->VV0_VALMOV),.T.)'})
Aadd(aSX3,{'VV0',,'VV0_FORPAG',,,,,,,,,,,'FG_Seek("SE4","M->VV0_FORPAG",1,.f.,"VV0_DESFPG","E4_DESCRI") .and.IF(LEFT(FUNNAME(),4)="VEIX",VX001VLDENC(),FS_CALC011())'})
Aadd(aSX3,{'VV0',,'VV0_VBAICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_BASEICM","VX001",M->VV0_VBAICM),.T.)'})
Aadd(aSX3,{'VV0',,'VV0_TOTICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("NF_VALICM","VX001",M->VV0_TOTICM),.T.)'})
Aadd(aSX3,{'VV0',,'VV0_CODTES',,,,,,,,,,,'FG_Seek("SF4","M->VV0_CODTES",1,.f.) .AND. IF(LEFT(FUNNAME(),4)="VEIX",VX002VLDENC(),FS_VALTES011())'})
Aadd(aSX3,{'VVA',,'VVA_CHASSI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",VX001CHASSI(),.t.) .AND. VX001VNFE()'})
Aadd(aSX3,{'VVA',,'VVA_CODTES',,,,,,,,,,,'FG_Seek("SF4","VVA_CODTES",1,.f.) .And.IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_TES","VX001",M->VVA_CODTES),FS_CARTES())'})
Aadd(aSX3,{'VVA',,'VVA_VALDES',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_DESCONTO","VX001",M->VVA_VALDES),VM011VLDENC())'})
Aadd(aSX3,{'VVA',,'VVA_VALMOV',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALMERC","VX001",M->VVA_VALMOV),M->VV0_VALMOV > 0)'})
Aadd(aSX3,{'VVA',,'VVA_VBAICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_BASEICM","VX001",M->VVA_VBAICM),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_ALIICM',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_ALIQICM","VX001",M->VVA_ALIICM),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_VALVDA',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_TOTAL","VX001",M->VVA_VALVDA),M->VVA_VALVEI > 0)'})
Aadd(aSX3,{'VVA',,'VVA_ICMVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALICM","VX001",M->VVA_ICMVEN),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_ISSCVD',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALISS","VX001",M->VVA_ISSCVD),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_PISVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALPS3","VX001",M->VVA_PISVEN),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_COFVEN',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALCF3","VX001",M->VVA_COFVEN),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_SEGVIA',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_SEGURO","VX001",M->VVA_SEGVIA),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_VALFRE',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_FRETE","VX001",M->VVA_VALFRE),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_VALIRF',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_VALIRR","VX001",M->VVA_VALIRF),.t.)'})
Aadd(aSX3,{'VVA',,'VVA_ALIIPI',,,,,,,,,,,'IF(LEFT(FUNNAME(),4)="VEIX",MaFisRef("IT_ALIQIPI","VX001",M->VVA_ALIIPI),.t.)'})

If Len(aSX3) == 0
	Return ""
Endif
	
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
         
Static Function VEIAtuSXB()


Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{'SF1VEI','1','01','DB','Veic Fornecedor','Veic Fornecedor','Veic Fornecedor','SF1'}) 
Aadd(aSXB,{'SF1VEI','2','01','01','Numero+Serie+Fornec','Numero+Serie+Fornec','Numero+Serie+Fornec',''})
Aadd(aSXB,{'SF1VEI','4','01','01','Numero da NF','Numero da NF','Numero da NF','F1_DOC'})
Aadd(aSXB,{'SF1VEI','4','01','02','Serie da NF','Serie da NF','Serie da NF','F1_SERIE'})
Aadd(aSXB,{'SF1VEI','4','01','03','Fornecedor','Fornecedor','Fornecedor','F1_FORNECE+"-"+F1_LOJA+" "+left(POSICIONE("SA2",1,xFilial("SA2")+F1_FORNECE+F1_LOJA,"A2_NOME"),20)'})
Aadd(aSXB,{'SF1VEI','5','01','','','','','SF1->F1_DOC'})
Aadd(aSXB,{'SF1VEI','5','02','','','','','SF1->F1_SERIE'})
Aadd(aSXB,{'SF1VEI','5','03','','','','','SF1->F1_FORNECE'})
Aadd(aSXB,{'SF1VEI','5','04','','','','','SF1->F1_LOJA'}) 

Aadd(aSXB,{'SF2VEI','1','01','DB','Veic Cliente','Veic Clente','Veic Cliente','SF2'}) 
Aadd(aSXB,{'SF2VEI','2','01','01','Numero+Serie+Cliente','Numero+Serie+Cliente','Numero+Serie+Cliente',''})
Aadd(aSXB,{'SF2VEI','4','01','01','Numero da NF','Numero da NF','Numero da NF','F2_DOC'})
Aadd(aSXB,{'SF2VEI','4','01','02','Serie da NF','Serie da NF','Serie da NF','F2_SERIE'})
Aadd(aSXB,{'SF2VEI','4','01','03','Cliente','Cliente','Cliente','F2_CLIENTE+"-"+F2_LOJA+" "+left(POSICIONE("SA1",1,xFilial("SA1")+F2_CLIENTE+F2_LOJA,"A1_NOME"),20)'})
Aadd(aSXB,{'SF2VEI','5','01','','','','','SF2->F2_DOC'})
Aadd(aSXB,{'SF2VEI','5','02','','','','','SF2->F2_SERIE'})
Aadd(aSXB,{'SF2VEI','5','03','','','','','SF2->F2_CLIENTE'})
Aadd(aSXB,{'SF2VEI','5','04','','','','','SF2->F2_LOJA'}) 

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf



DbSelectArea("SXB")
DbSetOrder(1)
If DbSeek( Left("VV2VAR"+SPACE(6),6) + "6" + "01" ) // Alterar CONTEM do Filtro
	RecLock("SXB",.f.)
		SXB->XB_CONTEM := "IIF(!EMPTY(M->VAR_GRUMOD), Alltrim(VV2->VV2_GRUMOD) $ Alltrim(M->VAR_GRUMOD) ,.T.)"
	MSunLock()
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function VEIAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}


AADD(aSx6,{"  ","MV_xxxxxEI","C",;
				"Obrigatorio o preenchimento do pedido de compra   ",;
				"Obrigatorio o preenchimento do pedido de compra   ",;
				"Obrigatorio o preenchimento do pedido de compra   ",;
                "para veículos novos (0=Não, 1=Sim)",;
                "para veículos novos (0=Não, 1=Sim)",;
                "para veículos novos (0=Não, 1=Sim)",;
                "",;
                "",;
                "",;
                "0",;
                "0",;
                "0",;
                "S","S"})  



if Len(aSX6) == 0
	Return ""
Endif

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !Found()
				lSX6 := .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
			EndIf
			RecLock("SX6",!Found())
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc("Atualizando Parametros...") //
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto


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
	Aviso( "Atenção !", "Não foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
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