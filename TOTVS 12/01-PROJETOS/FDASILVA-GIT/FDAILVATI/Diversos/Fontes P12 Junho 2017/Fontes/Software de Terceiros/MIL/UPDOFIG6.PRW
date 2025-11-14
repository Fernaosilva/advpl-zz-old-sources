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
±±³Funcao    ³ UPDOFIG6 ³ Autor ³ Thiago                ³ Data ³ 27/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 00000013474/2011 ( PLANO DE REVISAO )                      ³±±
±±³          ³ - Exclusao dos Campos:                                     ³±±
±±³          ³ VF1_CODREV, VF1_KILREV, VF1_DESREV                         ³±±
±±³          ³ - Inclusao dos Campos:                                     ³±±
±±³          ³ VF1_CODGRU, VF1_DESGRU, VF1_CODINC, VF1_DESINC, VSO_KILOME ³±± 
±±³          ³ - Alteracao no valid do campo:                             ³±±
±±³          ³ VS1_KILOME                                                 ³±±
±±³          ³ - Alteracao nos 3 Indices                                  ³±±
±±³          ³ Tabela VF1                                                 ³±±
±±³          ³ Replica da versao 11(UPDOFIFP)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Veiculos                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDOFIG6()
						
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += OFIAtuSIX()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza consulta padrao          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += OFIAtuSXB()			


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
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
// €€€€€€€€€€€€€€   //todos os modulos
// €€€€€€€€€€€€€€€  //nenhum modulo
// €‰€€€‚€€€€€€€€€  //so os modulos de concessionaria

Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  := 1
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

/////////////////////////////////////////////////////////////
//                                                         //
// Excluir Campos que nao serao mais utilizados no Sistema //
//                                                         //
/////////////////////////////////////////////////////////////
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek('VF1_CODREV')
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
If DbSeek('VF1_KILREV')
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
If DbSeek('VF1_DESREV')
	RecLock("SX3",.f.,.t.)
		DbDelete()
	MsUnlock()
EndIf
/////////////////////////////////////////////////////////////

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VF1','04','VF1_CODGRU','C',3,0,'Cod do Grupo','Cod de Grupo','Group code','Codigo do Grupo','Codigo del Grupo','Group code','@!S3','FG_Seek("VSK","M->VF0_CODMAR+M->VF1_CODGRU",1,.f.,"VF1_DESGRU","VSK_DESGRU")',X3_USADO_EMUSO,,'VSK',1,X3_RES_EMUSO,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor := {"Informe o Grupo do Inconveniente."}
aHelpEng := {"Informe o Grupo do Inconveniente."}
aHelpSpa := {"Informe o Grupo do Inconveniente."}
PutHelp("PVF1_CODGRU",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VF1','04','VF1_DESGRU','C',30,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del Grupo','Group description','@!S30',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VSK",1,xFilial("VSK")+VF0->VF0_CODMAR+VF1->VF1_CODGRU,"VSK_DESGRU"),"")',,1,X3_RES_EMUSO,,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao do Grupo do","Inconveniente."}
aHelpEng := {"Informe a Descricao do Grupo do","Inconveniente."}
aHelpSpa := {"Informe a Descricao do Grupo do","Inconveniente."}
PutHelp("PVF1_DESGRU",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VF1','05','VF1_CODINC','C',15,0,'Cod Inconven','Cod Inconven','Inconv. Code','Codigo do Inconveniente','Codigo del Inconveniente','Inconvenience code','@!S15','FG_Seek("VSL","M->VF0_CODMAR+M->VF1_CODGRU+M->VF1_CODINC",1,.f.,"VF1_DESINC","VSL_DESINC")',X3_USADO_EMUSO,,'VSL',1,X3_RES_EMUSO,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor := {"Informe o Codigo do Inconveniente."}
aHelpEng := {"Informe o Codigo do Inconveniente."}
aHelpSpa := {"Informe o Codigo do Inconveniente."}
PutHelp("PVF1_CODINC",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VF1','05','VF1_DESINC','C',30,0,'Descr Inconv','Descr Inconv','Descr Inconv','Descr do Inconveniente','Descr do Inconveniente','Descr do Inconveniente','@!S30',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VSL",1,xFilial("VSL")+VF0->VF0_CODMAR+VF1->VF1_CODGRU+VF1->VF1_CODINC,"VSL_DESINC"),"")',,1,X3_RES_EMUSO,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao do Codigo do","Inconveniente."}
aHelpEng := {"Informe a Descricao do Codigo do","Inconveniente."}
aHelpSpa := {"Informe a Descricao do Codigo do","Inconveniente."}
PutHelp("PVF1_DESINC",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VV1','25','VV1_PLAREV','C',3,0,'Codigo Plano','Codigo Plan','Plan Code','Codigo Plano de Revisao','Codigo Plan de Revision','Revision Plan Code','@E 999','Vazio() .or. FG_Seek("VF0","M->VV1_CODMAR+M->VV1_PLAREV",1,.f.,"VV1_DESPLA","VF0_DESPLA")',X3_USADO_EMUSO,,'VF0',1,X3_RES_EMUSO,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Codigo do Plano de Revisao."}
aHelpEng := {"Informe o Codigo do Plano de Revisao."}
aHelpSpa := {"Informe o Codigo do Plano de Revisao."}
PutHelp("PVV1_PLAREV",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VV1','25','VV1_DESPLA','C',30,0,'Descricao','Descripcion','Description','Descricao do Plano','Descripcion del Plan','Descript. of Plan','@!S30',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VF0",1,xFilial("VF0")+VV1->VV1_CODMAR+VV1->VV1_PLAREV,"VF0_DESPLA"),"")',,1,X3_RES_EMUSO,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao do Plano de","Revisao."}
aHelpEng := {"Informe a Descricao do Plano de","Revisao."}
aHelpSpa := {"Informe a Descricao do Plano de","Revisao."}
PutHelp("PVV1_DESPLA",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VV2','25','VV2_PLAREV','C',3,0,'Codigo Plano','Codigo Plan','Plan Code','Codigo Plano de Revisao','Codigo Plan de Revision','Revision Plan Code','@E 999','Vazio() .or. FG_Seek("VF0","M->VV2_CODMAR+M->VV2_PLAREV",1,.f.,"VV2_DESPLA","VF0_DESPLA")',X3_USADO_EMUSO,,'VF1',1,X3_RES_EMUSO,,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Codigo do Plano de Revisao."}
aHelpEng := {"Informe o Codigo do Plano de Revisao."}
aHelpSpa := {"Informe o Codigo do Plano de Revisao."}
PutHelp("PVV2_PLAREV",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VV2','25','VV2_DESPLA','C',30,0,'Descricao','Descripcion','Description','Descricao do Plano','Descripcion del Plan','Descript. of Plan','@!S30',,X3_USADO_EMUSO,'if(!Inclui,Posicione("VF0",1,xFilial("VF0")+VV2->VV2_CODMAR+VV2->VV2_PLAREV,"VF0_DESPLA"),"")',,1,X3_RES_EMUSO,,,,'N','V','V',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao do Plano de","Revisao."}
aHelpEng := {"Informe a Descricao do Plano de","Revisao."}
aHelpSpa := {"Informe a Descricao do Plano de","Revisao."}
PutHelp("PVV2_DESPLA",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VSO','37','VSO_KILOME','N',8,,'Km Veiculo','Km Veiculo','Km Veiculo','Kilometragem do Veiculo' ,'Kilometragem do Veiculo' ,'Kilometragem do Veiculo' ,'@E 99,999,999','OM350KIL(M->VSO_GETKEY)',X3_USADO_EMUSO,,,1,X3_RES_EMUSO,,,,,,,,,,,,,,,,,,,,,,,})
aHelpPor :=	{"Informe a kilometragem do veiculo"}
aHelpSpa :=	{"Informe a kilometragem do veiculo"}
aHelpEng :=	{"Informe a kilometragem do veiculo"}
PutHelp("PVSO_KILOME",aHelpPor,aHelpEng,aHelpSpa,.T.) 

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek('VS1_KILOME')
	Aadd(aSX3,{'VS1',,'VS1_KILOME',,,,,,,,,,,'OX001KIL(M->VS1_CHASSI)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

Aadd(aSX3,{'VF0',,'VF0_TIPOPE',,,,,,,,,,,,,,,,,,,,,,,,,' ',' ',' ',,,,,,,,,,,,})
aHelpPor :=	{"Tipo de operação que este plano se","destina. O tipo de operação indica a","aplicação do veículo, que é fornecido","pela montadora no manual do veículo,","sendo mais utilizado por veículos","'comerciais'."}
aHelpSpa :=	{"Tipo de operação que este plano se","destina. O tipo de operação indica a","aplicação do veículo, que é fornecido","pela montadora no manual do veículo,","sendo mais utilizado por veículos","'comerciais'."}
aHelpEng :=	{"Tipo de operação que este plano se","destina. O tipo de operação indica a","aplicação do veículo, que é fornecido","pela montadora no manual do veículo,","sendo mais utilizado por veículos","'comerciais'."}
PutHelp("PVF0_TIPOPE",aHelpPor,aHelpEng,aHelpSpa,.T.) 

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
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
         
Static Function OFIAtuSXB()


Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

Aadd(aSXB,{'VF1','1','01','DB','Planos de Revisao','Planes de Revision','Revision Plan','VF0'}) 
Aadd(aSXB,{'VF1','2','01','01','CodPlano + Descricao','Cod.Plan + Descripc.','Plan Code+Descript.',''})
Aadd(aSXB,{'VF1','4','01','01','Codigo do Plano','Codigo del Plan','Plan Code','VF0_CODPLA'})
Aadd(aSXB,{'VF1','4','01','02','Descricao','Descripcion','Description','VF0_DESPLA'})
Aadd(aSXB,{'VF1','5','01','  ','','','','VF0->VF0_CODPLA'})
Aadd(aSXB,{'VF1','6','01','01','','','','VF0->VF0_CODMAR == VV2->VV2_CODMAR'})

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

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI         := 0
Local nJ         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{'VF1','1','VF1_FILIAL+VF1_CODMAR+VF1_CODPLA+VF1_ORDCRO+VF1_CODGRU+VF1_CODINC','Marca + Codigo Plano + Ordem + Grupo + Inconveniente','Marca + Codigo Plano + Ordem + Grupo + Inconveniente','Marca + Codigo Plano + Ordem + Grupo + Inconveniente','S','','',''})
Aadd(aSIX,{'VF1','2','VF1_FILIAL+VF1_CODMAR+VF1_CODPLA+VF1_CODGRU+VF1_CODINC','Marca + Codigo Plano + Grupo + Inconveniente','Marca + Codigo Plano + Grupo + Inconveniente','Marca + Codigo Plano + Grupo + Inconveniente','S','','',''})
Aadd(aSIX,{'VF1','3','VF1_FILIAL+VF1_CODMAR+VF1_CODGRU+VF1_CODINC+VF1_CODPLA','Marca + Grupo + Inconveniente + Codigo Plano','Marca + Grupo + Inconveniente + Codigo Plano','Marca + Grupo + Inconveniente + Codigo Plano','S','','',''})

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
		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[nI,3]))+"]"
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