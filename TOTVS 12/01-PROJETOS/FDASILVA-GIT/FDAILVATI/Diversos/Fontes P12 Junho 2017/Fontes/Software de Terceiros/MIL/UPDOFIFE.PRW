#INCLUDE "Protheus.ch" 

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"               // o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"         // nao deixa alterar a ordem
#DEFINE X3_RES_EMUSO "þÀ"              // deixa alterar a ordem
#DEFINE X3_RES	"€€"                    // nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
      
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDOFIFE ³ Autor ³ Antonio C. Damaceno   ³ Data ³ 20/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC       ³ 00000029533/2010  (Update Replica do UPDOFIF6 p/subir M11) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Opcao para o usuario definir se Bloqueia ou nao os Itens   ³±±
±±³          ³ a inventariar no SB1                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDOFIFE()
						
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
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIProc(lEnd)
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
			nModulo := 14 //SIGAOFI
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
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as perguntes.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Perguntes...") //
		    OFIAtuSX1()				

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
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function OFIAtuSX1()
Local cPergInvent := "OPM040"
Local aRegs := {}
Local i,j
dbSelectArea("SX1") //corrigir SX1 (pergunte)
dbSetOrder(1)
cPergInvent := left(cPergInvent+space(15),len(SX1->X1_GRUPO))
aAdd(aRegs,{cPergInvent,'01','Armazem inicial ?'              ,'Almacen Inicial ?'              ,'Initial warehouse ?'            ,'MV_CH1','C', 2,0,0,'G','','MV_PAR01',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','','SBF','' ,'024','','',''})
aAdd(aRegs,{cPergInvent,'02','Armazem final ?'                ,'Almacen Final ?'                ,'Final warehouse ?'              ,'MV_CH2','C', 2,0,0,'G','','MV_PAR02',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','','SBF','' ,'024','','',''})
aAdd(aRegs,{cPergInvent,'03','Exceto armazens ?'              ,'Excepto Almacenes ?'            ,'Except warehouses ?'            ,'MV_CH3','C',90,0,0,'G','','MV_PAR03',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'04','Grupos a considerar ?'          ,'Grupos a considerar ?'          ,'Groups to consider ?'           ,'MV_CH4','C',90,0,0,'G','','MV_PAR04',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'05','Exceto grupos ?'                ,'Excepto grupos ?'               ,'Except groups ?'                ,'MV_CH5','C',90,0,0,'G','','MV_PAR05',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'06','Codigo CAI inicial ?'           ,'Codigo CAI inicial ?'           ,'Codigo CAI inicial ?'           ,'MV_CH6','C', 6,0,0,'G','','MV_PAR06',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','','E2V','' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'07','Codigo CAI final ?'             ,'Codigo CAI final ?'             ,'Codigo CAI final ?'             ,'MV_CH7','C', 6,0,0,'G','','MV_PAR07',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','','E2V','' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'08','Localização inicial ?'          ,'Localizacao inicial ?'          ,'Localizacao inicial ?'          ,'MV_CH8','C',15,0,0,'G','','MV_PAR08',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'09','Localização final ?'            ,'Localizacao final ?'            ,'Localizacao final ?'            ,'MV_CH9','C',15,0,0,'G','','MV_PAR09',''            ,''            ,''            ,'',''    ,''             ,''             ,''             ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'' ,''   ,'','',''})
aAdd(aRegs,{cPergInvent,'10','Valida contagens com estoque ?' ,'Valida contagens com estoque ?' ,'Valida contagens com estoque ?' ,'MV_CHA','N', 1,0,1,'C','','MV_PAR10','Todas'       ,'Todas'       ,'Todas'       ,'',''    ,'Apenas a 1a.' ,'Apenas a 1a.' ,'Apenas a 1a.' ,'','','Nao Valida','Nao Valida','Nao Valida','','','','','','','','','','','',''   ,'S',''   ,'','',''})
aAdd(aRegs,{cPergInvent,'11','Qtde maxima de contagens ?'     ,'Qtde maxima de contagens ?'     ,'Qtde maxima de contagens ?'     ,'MV_CHB','N', 1,0,1,'C','','MV_PAR11','3 Contagens' ,'3 Contagens' ,'3 Contagens' ,'',''    ,'5 Contagens'  ,'5 Contagens'  ,'5 Contagens'  ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'S',''   ,'','',''})
aAdd(aRegs,{cPergInvent,'12','Lista Itens com saldo zerado ?' ,'Lista Itens com saldo zerado ?' ,'Lista Itens com saldo zerado ?' ,'MV_CHC','N', 1,0,1,'C','','MV_PAR12','Sim'         ,'Sim'         ,'Sim'         ,'',''    ,'Nao'          ,'Nao'          ,'Nao'          ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'S',''   ,'','',''})
aAdd(aRegs,{cPergInvent,'13','Bloqueia Itens a inventariar ?' ,'Bloqueia Itens a inventariar ?' ,'Bloqueia Itens a inventariar ?' ,'MV_CHD','N', 1,0,1,'C','','MV_PAR13','Sim'         ,'Sim'         ,'Sim'         ,'',''    ,'Nao'          ,'Nao'          ,'Nao'          ,'','',''          ,''          ,''          ,'','','','','','','','','','','',''   ,'S',''   ,'','',''})
For i:=1 to Len(aRegs)
	dbSeek(cPergInvent+aRegs[i,2])
	RecLock("SX1",!Found())
	For j:=1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
Next
Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
// €€€€€€€€€€€€€€   //todos os modulos
// €€€€€€€€€€€€€€€  //nenhum modulo
// €‰€€€‚€€€€€€€€€  //so os modulos de concessionaria

Static Function OFIAtuSX3()
Local aSX3     := {}
Local aEstrut  := {}
Local ni       := 0
Local lSX3	   := .F.
Local cTexto   := ''
Local cAlias   := '' 
Local j		   := 1
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV' ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VPE','11','VPE_BLOQB1','C',1,0,'Bloqueia SB1','Bloqueia SB1','Bloqueia SB1','Bloqueia Itens SB1','Bloqueia Itens SB1','Bloqueia Itens SB1','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_RES_EMUSO,,,,'S',,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'1','S',,,'N','N','N',})
aHelpPor :=	{"Informe se os itens serao","bloqueados ou nao durante a","contagem de estoque."}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVPE_BLOQB1",aHelpPor,aHelpEng,aHelpSpa,.T.)

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VPE_VALEST")
	Aadd(aSX3,{'VPE',,'VPE_VALEST',,,,,,,,,,,,,,,,,,,,,,,,,'1=Todas;2=Apenas a 1a.;3=Nao Valida','1=Todas;2=Apenas a 1a.;3=Nao Valida','1=Todas;2=Apenas a 1a.;3=Nao Valida',,,,,,,,,,,,})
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
			If ( FieldPos(aEstrut[j])>0 .and. aSX3[ni,j] # NIL )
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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