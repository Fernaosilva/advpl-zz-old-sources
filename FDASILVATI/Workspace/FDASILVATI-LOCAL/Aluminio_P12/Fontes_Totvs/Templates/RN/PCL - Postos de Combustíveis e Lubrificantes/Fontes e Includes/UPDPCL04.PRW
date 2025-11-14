#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDPCL04.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdPcl04  ³ Autor ³Microsiga S/A		    ³ Data ³20/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao do Template PCL/PAF-ECF			  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdPCL04() //Template de PCL - Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002))	 //"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atualizacao das tabelas do Template Posto de Combustiveis/PAF-ECF"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) //"Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())//"Processando","Aguarde , processando preparacao dos arquivos","Atualizacao efetuada!"
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcDic   ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcDic(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi(STR0007))//"Verificando integridade dos dicionários...."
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
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT')
			nModulo := 12 //SIGALOJA
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX2()
			
			cTexto += AtuSX3() 

			cTexto += AtuSX7()
			
			cTexto += AtuSIX()
			
			cTexto += AtuSXB()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0010)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0011 + aArqUpd[nx] + STR0012,{STR0013},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0014 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX
			
			//Efetua a atualização do campo LEJ_MOTIVO pois se foi criado como campo Memo deve passar pro campo caracter			
			AtuMotivo()
			
			//Inclua o novo processo nas tabelas de controle de processos
			IncProcess()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
		Next nI 
		   
		If lOpen
			
			cTexto := STR0015 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AtuSX2() 	 ºAutor  ³MICROSIGA           º Data ³  11/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza Tabela(SX2)   			   						 	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UpDate                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX2()
Local aSX2   	:= {}							//Array que contem as informacoes das tabelas
Local aEstrut	:= {}							//Array que contem a estrutura da tabela SX2
Local i      	:= 0							//Contador para laco
Local j      	:= 0							//Contador para laco
Local cAlias 	:= ""     						//Nome da tabela
Local cNome     := ""							//String para nome da empresa e filial
Local cTexto    := ""
Local lSX2		:= .F.

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cNome := Substr(AllTrim(SX2->X2_ARQUIVO),4,5)

aEstrut := { "X2_CHAVE"  , "X2_PATH"   	, "X2_ARQUIVO"	,"X2_NOME"  , "X2_NOMESPA"	, "X2_NOMEENG"	, 	;
             "X2_DELET"  , "X2_MODO"   	, "X2_MODOUN"	,"X2_MODOEMP", "X2_TTS"    , "X2_ROTINA"	,	;
             "X2_PYME"   , "X2_UNICO"  	, "X2_MODULO" 	}			


aAdd(aSX2,	{	"LEJ" 			,; 	//X2_CHAVE
				""    			,;	//X2_PATH
				"LEJ"+cNome	,;	//X2_ARQUIVO
				STR0017		,;  //X2_NOME	 - "Subs. Placa Eletronica"
				STR0017		,;  //X2_NOMESPA - "Subs. Placa Eletronica"
				STR0017		,;  //X2_NOMEENG - "Subs. Placa Eletronica"
				0				, ; //X2_DELET
				"E"				, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				"E"				, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				"E"				, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
				''				, ; //X2_TTS
				''				, ; //X2_ROTINA
				'S'				, ; //X2_PYME
				''				, ; //X2_UNICO
				0				} ) //X2_MODULO				


For i := 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->(DbSeek(aSX2[i,1]))
			lSX2 := .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j := 1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->(MsUnLock())
		EndIf
	Endif
Next i  

If lSX2
	cTexto := STR0049 +cAlias+CHR(13)+CHR(10)//"Foram criadas as seguintes tabelas : "
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³10/05/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local cCampos		:= ''  
Local cTexto		:= ''
Local cAlias		:= ''   
Local cOrdem		:= '01'
Local cOrdAux		:= ''
Local aSX3			:= {}
Local aEstrut		:= {}
Local aTpUso		:= {}
Local aPHelpPor	:= {}
Local aPHelpEng	:= {}
Local aPHelpSpa	:= {}
Local lSX3			:= .F.
Local i			:= 0
Local j			:= 0

//aTpUso[1] := Obrigatorio 
//aTpUso[2] := Pode Alterar obrigatorio
//aTpUso[3] := Opcional
//aTpUso[4] := Pode alterar opcional   
//aTpUso[5] := Nao Usado
//aTpUso[6] := Nao Reservado
aTpUso := VerTipoUso()

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

//Colar aqui os campos de todas as tabelas--------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("LEJ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "LEJ"
	cOrdem  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("LEJ_FILIAL",Len(SX3->X3_CAMPO)))))
	cOrdem  := "01"
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_FILIAL',;
				'C',;
				FwSizeFilial(),;
				0,;
				STR0019,;//"Filial"
				STR0019,;//"Filial"
				STR0019,;//"Filial"
				STR0020,;//"Filial do Sistema"
				STR0020,;//"Filial do Sistema"
				STR0020,;//"Filial do Sistema"
				'',;
				'',;
				aTpUso[5],;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'T',;
				'N',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'033',;
				'',;
				'S'})								
EndIf
PutHelpArr("LEJ_FILIAL", STR0020, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Filial do Sistema"

If !(SX3->(DbSeek(PadR("LEJ_BOMBA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_BOMBA',;
				'C',;
				2,;
				0,;
				STR0021,;//"Bomba"
				STR0021,;//"Bomba"
				STR0021,;//"Bomba"
				STR0022,;//"Bomba do Abastecimento"
				STR0022,;//"Bomba do Abastecimento"
				STR0022,;//"Bomba do Abastecimento"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEJ_BOMBA", STR0057 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Codigo da Bomba da Substituicao"


If !(SX3->(DbSeek(PadR("LEJ_BICO",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_BICO',;
				'C',;
				2,;
				0,;
				STR0023,;//"Bico"
				STR0023,;//"Bico"
				STR0023,;//"Bico"
				STR0024,;//"Bico do Abastecimento"
				STR0024,;//"Bico do Abastecimento"
				STR0024,;//"Bico do Abastecimento"
				'',;
				'ExistCpo("LEI",M->LEJ_BICO)',;
				aTpUso[1],;
				'',;
				'LEI',;
				1,;
				aTpUso[2],;
				'',;
				'S',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
Else
	//Atualiza o campo LEJ_BICO ativa a execução do gatilho	
	RecLock("SX3",.F.)
	REPLACE SX3->X3_TRIGGER	WITH	"S"	
	SX3->(MsUnlock())
	Conout("Alterado Campo LEJ_BICO") 
EndIf

PutHelpArr("LEJ_BICO", STR0058, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Codigo do Bico da Substituicao"

If !(SX3->(DbSeek(PadR("LEJ_TANQUE",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_TANQUE',;
				'C',;
				2,;
				0,;
				STR0055,;//"Tanque"
				STR0055,;//"Tanque"
				STR0055,;//"Tanque"
				STR0056,;//"Tanque do Abastecimento"
				STR0056,;//"Tanque do Abastecimento"
				STR0056,;//"Tanque do Abastecimento"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'V',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEJ_TANQUE", STR0056, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Tanque do Abastecimento"


If !(SX3->(DbSeek(PadR("LEJ_DTSUB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_DTSUB',;
				'D',;
				8,;
				0,;
				STR0025,;//"Data"
				STR0025,;//"Data"
				STR0025,;//"Data"
				STR0026,;//"Data da Substituicao"
				STR0026,;//"Data da Substituicao"
				STR0026,;//"Data da Substituicao"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEJ_DTSUB", STR0059, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Data da substituição da Placa"


If !(SX3->(DbSeek(PadR("LEJ_HRSUB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_HRSUB',;
				'C',;
				5,;
				0,;
				STR0027,;//"Hora"
				STR0027,;//"Hora"
				STR0027,;//"Hora"
				STR0028,;//"Hora da Substituicao"
				STR0028,;//"Hora do Abastecimento"
				STR0028,;//"Hora do Abastecimento"
				'@! 99:99',;
				'VALHORA(M->LEJ_HRSUB)',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEJ_HRSUB", STR0060, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Hora da substituição da Placa"


//Valida este campo pois foi necessária alteração referente ao tipo do campo e seu tamanho 
If !(SX3->(DbSeek(PadR("LEJ_MOTIVO",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
Else
	cOrdAux  := SX3->X3_ORDEM	
EndIf
	
	Aadd(aSX3,{;
				'LEJ',;
				IIf( Empty(AllTrim(cOrdAux)),cOrdem,cOrdAux),;
				'LEJ_MOTIVO',;
				'C',;
				50,;
				0,;
				STR0029,;//"Motivo"
				STR0029,;//"Motivo"
				STR0029,;//"Motivo"
				STR0030,;//"Motivo da Substituicao"
				STR0030,;//"Motivo da Substituicao"
				STR0030,;//"Motivo da Substituicao"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
PutHelpArr("LEJ_MOTIVO", STR0061, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Detalhe dos motivos da substituição"


If !(SX3->(DbSeek(PadR("LEJ_CNPJEM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_CNPJEM',;
				'C',;
				18,;
				0,;
				STR0031,;//"CNPJ Emp"
				STR0031,;//"CNPJ Emp"
				STR0031,;//"CNPJ Emp"
				STR0032,;//"CNPJ Emp. Substituicao"
				STR0032,;//"CNPJ Emp. Substituicao"
				STR0032,;//"CNPJ Emp. Substituicao"
				'@R 99.999.999/9999-99',;
				'Vazio() .Or. CGC(M->LEJ_CNPJEM)',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf

PutHelpArr("LEJ_CNPJEM", STR0063, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CNPJ da empresa que fez a substituição"

If !(SX3->(DbSeek(PadR("LEJ_CPFTEC",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_CPFTEC',;
				'C',;
				14,;
				0,;
				STR0033,;//"CPF"
				STR0033,;//"CPF"
				STR0033,;//"CPF"
				STR0034,;//"CPF do Tecnico"
				STR0034,;//"CPF do Tecnico"
				STR0034,;//"CPF do Tecnico"
				'@R 999.999.999-99',;
				'Vazio() .Or. CGC(M->LEJ_CPFTEC)',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf

PutHelpArr("LEJ_CPFTEC", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CPF do técnico que fez a substituição"

If !(SX3->(DbSeek(PadR("LEJ_LACREM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_LACREM',;
				'N',;
				14,;
				0,;
				STR0035,;//"Lacres Rem"
				STR0035,;//"Lacres Rem"
				STR0035,;//"Lacres Rem"
				STR0036,;//"Qtde Lacres Removidos"
				STR0036,;//"Qtde Lacres Removidos"
				STR0036,;//"Qtde Lacres Removidos"
				'@E 99999999999999',;
				'Positivo()',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf

PutHelpArr("LEJ_LACREM", STR0065, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Quantidade de lacres removidos"

If !(SX3->(DbSeek(PadR("LEJ_LACAPL",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_LACAPL',;
				'N',;
				14,;
				0,;
				STR0037,;//"Lacres Apli"
				STR0037,;//"Lacres Apli"
				STR0037,;//"Lacres Apli"
				STR0038,;//"Qtde Lacres Aplicados"
				STR0038,;//"Qtde Lacres Aplicados"
				STR0038,;//"Qtde Lacres Aplicados"
				'@E 99999999999999',;
				'Positivo()',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf

PutHelpArr("LEJ_LACAPL", STR0066, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Quantidade de lacres aplicados"

If !(SX3->(DbSeek(PadR("LEJ_ENCINI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_ENCINI',;
				'N',;
				18,;
				4,;
				STR0039,;//"Enc. Ant"
				STR0039,;//"Enc. Ant"
				STR0039,;//"Enc. Ant"
				STR0040,;//"Encerrante Anterior"
				STR0040,;//"Encerrante Anterior"
				STR0040,;//"Encerrante Anterior"
				'@E 9,999,999,999,999.9999',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf

PutHelpArr("LEJ_ENCINI", STR0067, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Encerrante Anterior a substituição"

If !(SX3->(DbSeek(PadR("LEJ_ENCFIM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_ENCFIM',;
				'N',;
				18,;
				4,;
				STR0041,;//"Enc Final"
				STR0041,;//"Enc Final"
				STR0041,;//"Enc Final"
				STR0042,;//"Encerrante Final"
				STR0042,;//"Encerrante Final"
				STR0042,;//"Encerrante Final"
				'@E 9,999,999,999,999.9999',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'V',;
				'R',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
Else
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VISUAL WITH "V" 	
	REPLACE SX3->X3_CONTEXT WITH "R"
	SX3->(MsUnlock())
EndIf

PutHelpArr("LEJ_ENCFIM", STR0068, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Encerrante Posterior a substituição"

If !(SX3->(DbSeek(PadR("LEJ_NOMTEC",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_NOMTEC',;
				'C',;
				30,;
				0,;
				STR0071,;//'Nome Tecnico'
				STR0071,;//'Nome Tecnico'
				STR0071,;//'Nome Tecnico'
				STR0072,;//'Nome do Tecnico'
				STR0072,;//'Nome do Tecnico'
				STR0072,;//'Nome do Tecnico'
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})         
EndIf
PutHelpArr("LEJ_NOMTEC", STR0072 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Nome do Tecnico"

If !(SX3->(DbSeek(PadR("LEJ_SITUA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEJ',;
				cOrdem,;
				'LEJ_SITUA',;
				'C',;
				2,;
				0,;
				STR0073,;//'Situacao'
				STR0073,;//'Situacao'
				STR0073,;//'Situacao'
				STR0074,;//'Situacao do Registro'
				STR0074,;//'Situacao do Registro'
				STR0074,;//'Situacao do Registro'
				'',;
				'',;
				aTpUso[5],;
				'',;
				'',;
				1,;
				aTpUso[6],;
				'',;
				'',;
				'T',;
				'N',;
				'A',;
				'R',;
				'€',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})         
EndIf
PutHelpArr("LEJ_SITUA", STR0074, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Situação do Registro"



//****************************
//Campos da LEI
//****************************
SX3->(DbSetOrder(1))
SX3->(DbSeek("LEI"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "LEI"
	cOrdem  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("LEI_SERBOM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_SERBOM',;
				'C',;
				50,;
				0,;
				STR0075,;//"Série Bomba"
				STR0075,;//"Série Bomba"
				STR0075,;//"Série Bomba"
				STR0076,;//"Série da Bomba"
				STR0076,;//"Série da Bomba"
				STR0076,;//"Série da Bomba"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_SERBOM", STR0076 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série da Bomba"

If !(SX3->(DbSeek(PadR("LEI_FABBOM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_FABBOM',;
				'C',;
				60,;
				0,;
				STR0077,;//"Fabricante"
				STR0077,;//"Fabricante"
				STR0077,;//"Fabricante"
				STR0078,;//"Fabricante da Bomba"
				STR0078,;//"Fabricante da Bomba"
				STR0078,;//"Fabricante da Bomba"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_FABBOM", STR0078 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Fabricante da Bomba"

If !(SX3->(DbSeek(PadR("LEI_MODBOM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_MODBOM',;
				'C',;
				60,;
				0,;
				STR0079,;//"Modelo"
				STR0079,;//"Modelo"
				STR0079,;//"Modelo"
				STR0080,;//"Modelo da Bomba"
				STR0080,;//"Modelo da Bomba"
				STR0080,;//"Modelo da Bomba"
				'',;
				'',;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_MODBOM", "Modelo da Bomba", @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Modelo da Bomba"

If !(SX3->(DbSeek(PadR("LEI_TPBOMB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_TPBOMB',;
				'C',;
				1,;
				0,;
				STR0081,;//"Tipo Med"
				STR0081,;//"Tipo Med"
				STR0081,;//"Tipo Med"
				STR0082,;//"Tipo de Medição"
				STR0082,;//"Tipo de Medição"
				STR0082,;//"Tipo de Medição"
				'',;
				"PERTENCE('01')",;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				STR0083,; //'0=Analogico;1=Digital'
				STR0083,; //'0=Analogico;1=Digital'
				STR0083,; //'0=Analogico;1=Digital'
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_TPBOMB", STR0084 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Tipo de Medição da Bomba"


If !(SX3->(DbSeek(PadR("LEI_NUMLAC",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_NUMLAC',;
				'C',;
				20,;
				0,;
				STR0085,;//"Lacre Bomba"
				STR0085,;//"Lacre Bomba"
				STR0085,;//"Lacre Bomba"
				STR0086,;//"Num Lacre da Bomba"
				STR0086,;//"Num Lacre da Bomba"
				STR0086,;//"Num Lacre da Bomba"
				'',;
				"",;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_NUMLAC", STR0087 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Número do Lacre da Bomba"

If !(SX3->(DbSeek(PadR("LEI_DTLAC",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_DTLAC',;
				'D',;
				8,;
				0,;
				STR0088,;//"Data Lacre"
				STR0088,;//"Data Lacre"
				STR0088,;//"Data Lacre"
				STR0089,;//"Data Lacre da Bomba"
				STR0089,;//"Data Lacre da Bomba"
				STR0089,;//"Data Lacre da Bomba"
				'',;
				"",;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_DTLAC", STR0090 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Data do Lacre da Bomba"

//Atualiza o campo LEI_BOMBA para que seja obrigatório seu preenchimento 
//pois este campo é utilizado para geração do Sped Fiscal
If SX3->(DbSeek(PadR("LEI_BOMBA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH	aTpUso[1]
	REPLACE SX3->X3_RESERV	WITH	aTpUso[2]
	REPLACE SX3->X3_PROPRI	WITH	"T"
	SX3->(MsUnlock())
	Conout(STR0091) 
EndIf

/*
LEI_TPCOMB - criado para a DIEF do PARA - SPED
*/
If !(SX3->(DbSeek(PadR("LEI_TPCOMB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEI',;
				cOrdem,;
				'LEI_TPCOMB',;
				'C',;
				1,;
				0,;
				STR0102,;//"Tipo Combust."
				STR0102,;//"Tipo Combust."
				STR0102,;//"Tipo Combust."
				STR0103,;//"Tipo de Combustivel"
				STR0103,;//"Tipo de Combustivel"
				STR0103,;//"Tipo de Combustivel"
				'',;
				"PERTENCE('012345')",;
				aTpUso[1],;
				'',;
				'',;
				1,;
				aTpUso[2],;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				STR0104,; //"0=Alcool Comum;1=Alcool Aditivado;2=Diesel Comum;3=Diesel Aditivado;4=Gasolina Comum;5=Gasolina Aditivada"
				STR0104,; //"0=Alcool Comum;1=Alcool Aditivado;2=Diesel Comum;3=Diesel Aditivado;4=Gasolina Comum;5=Gasolina Aditivada"
				STR0104,; //"0=Alcool Comum;1=Alcool Aditivado;2=Diesel Comum;3=Diesel Aditivado;4=Gasolina Comum;5=Gasolina Aditivada"
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEI_TPCOMB", STR0103 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Tipo de Combustivel"


//********************
//Campos da LEG
//********************
SX3->(DbSetOrder(1))
SX3->(DbSeek("LEG"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "LEG"
	cOrdem  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("LEG_PAFMD5",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEG',;
				cOrdem,;
				'LEG_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0053,;//"MD5"
				STR0053,;//"MD5"
				STR0053,;//"MD5"
				STR0054,;//"Chave MD5 do Registro"
				STR0054,;//"Chave MD5 do Registro"
				STR0054,;//"Chave MD5 do Registro"
				'@!',;
				'',;
				"€€€€€€€€€€€€€€€",;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEG_PAFMD5", STR0069, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave MD5 para validação do registro"


If !(SX3->(DbSeek(PadR("LEG_TANQUE",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEG',;
				cOrdem,;
				'LEG_TANQUE',;
				'C',;
				2,;
				0,;
				STR0055,;//"Tanque"
				STR0055,;//"Tanque"
				STR0055,;//"Tanque"
				STR0056,;//"Tanque do Abastecimento"
				STR0056,;//"Tanque do Abastecimento"
				STR0056,;//"Tanque do Abastecimento"
				'@!',;
				'',;
				"€€€€€€€€€€€€€€€",;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEG_TANQUE", STR0056, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Tanque do Abastecimento"


If !(SX3->(DbSeek(PadR("LEG_BOMBA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'LEG',;
				cOrdem,;
				'LEG_BOMBA',;
				'C',;
				32,;
				0,;
				STR0021,;//"Bomba"
				STR0021,;//"Bomba"
				STR0021,;//"Bomba"
				STR0022,;//"Bomba do Abastecimento"
				STR0022,;//"Bomba do Abastecimento"
				STR0022,;//"Bomba do Abastecimento"
				'@!',;
				'',;
				"€€€€€€€€€€€€€€€",;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'T',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'S'})
EndIf
PutHelpArr("LEG_BOMBA", STR0022, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Bomba do Abastecimento"


//********************************
//Efetua a criação dos campos
//********************************
cCampos := "Campos Criados: "+CHR(13)+CHR(10)
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])		
		lSX3	:= .T.
		cCampos+= aSX3[i,3]+CHR(13)+CHR(10)
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf

		If aSX3[i,3] == "LEJ_MOTIVO" .AND. SX3->(DbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
			RecLock("SX3",.F.)
		Else
			RecLock("SX3",.T.)
		Endif
		
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0043) //"Atualizando Dicionario de Dados..."
	EndIf
Next i

//Corrige a ordem dos primeiros campos da tabela LEJ, devido ao gatilho do campo LEJ_BICO
i := 0
aEstrut := {}
Aadd( aEstrut , {"LEJ_FILIAL","01"} )
Aadd( aEstrut , {"LEJ_BOMBA","02" } )
Aadd( aEstrut , {"LEJ_BICO","03"} )
Aadd( aEstrut , {"LEJ_TANQUE","04"} )
Conout(STR0092)

SX3->(DbSetOrder(2))

For j:= 1 to Len(aEstrut)
	
	If (SX3->(DbSeek(PadR(aEstrut[j][1],Len(SX3->X3_CAMPO)))))
		RecLock("SX3",.F.)
		REPLACE SX3->X3_ORDEM WITH aEstrut[j][2]
		SX3->(MsUnlock())
	EndIf
	
Next j

SX3->(DbSetOrder(1))
SX3->(MsSeek("LEJ"))
cOrdem := "04" //ultima posição do x3_ordem

While !SX3->(Eof()) .AND. AllTrim(SX3->X3_ARQUIVO) == "LEJ"
	
	If !AllTrim(SX3->X3_CAMPO) $ "LEJ_FILIAL|LEJ_BOMBA|LEJ_BICO|LEJ_TANQUE"
		cOrdem := Soma1(cOrdem)
		RecLock("SX3",.F.)
		REPLACE SX3->X3_ORDEM WITH cOrdem
		SX3->(MsUnlock())
	EndIf
	
	SX3->(DbSkip())
EndDo

If lSX3
	cTexto := STR0018+cAlias+CHR(13)+CHR(10)+cCampos//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSIX       ºAutor  ³Vendas CRM       º Data ³  10/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''						//String para msg ao fim do processo
Local lSix      := .F.                      //Verifica se houve atualizacao
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local cAlias    := ''						//Alias para tabelas
Local lDelInd   := .F.
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

//Tabela LEJ - Substituição da Placa eletrônica
AAdd(aSIX,{	"LEJ",; 							//INDICE
			"1",;								//ORDEM 
			"LEJ_FILIAL+LEJ_BOMBA+LEJ_BICO",;	//CHAVE
			STR0093,;							//DESCRICAO - "Filial + Bomba + Bico"
			STR0093,;							//DESCSPA   - "Filial + Bomba + Bico"
			STR0093,;							//DESCENG   - "Filial + Bomba + Bico"
			"T",;  								//PROPRI
			"",;								//F3
			"",;								//NICKNAME
			"S"})								//SHOWPESQ

AAdd(aSIX,{"LEJ",; 							//INDICE
			"2",;								//ORDEM 
			"LEJ_FILIAL+LEJ_SITUA",;			//CHAVE
			STR0094,;			//DESCRICAO - "Filial + Situacao"
			STR0094,;			//DESCSPA   - "Filial + Situacao"
			STR0094,;			//DESCENG   - "Filial + Situacao"
			"T",;  								//PROPRI
			"",;								//F3
			"",;								//NICKNAME
			"S"})								//SHOWPESQ

AAdd(aSIX,{	"LEG",; 							//INDICE
			"2",;								//ORDEM 
			"LEG_FILIAL+LEG_NUM",;				//CHAVE
			STR0100,;							//DESCRICAO - "Filial+Num. Orc"
			STR0100,;							//DESCSPA   - "Filial+Num. Orc"
			STR0100,;							//DESCENG   - "Filial+Num. Orc"
			"S",;  								//PROPRI
			"",;								//F3
			"",;								//NICKNAME
			"S"})								//SHOWPESQ

AAdd(aSIX,{	"LEG",; 							//INDICE
			"3",;								//ORDEM 
			"LEG_FILIAL+DTOS(LEG_DATACO)+LEG_CODBIA",;	//CHAVE
			STR0101,;							//DESCRICAO - "Filial + Data + Cod Bico Ab"
			STR0101,;							//DESCSPA   - "Filial + Data + Cod Bico Ab"
			STR0101,;							//DESCENG   - "Filial + Data + Cod Bico Ab"
			"S",;  								//PROPRI
			"",;								//F3
			"",;								//NICKNAME
			"S"})								//SHOWPESQ


//Tabela LEH - Amarração Placa x Cliente
AAdd(aSIX,{	"LEH",; 							//INDICE
			"3",;								//ORDEM 
			"LEH_FILIAL+LEH_CLIENT+LEH_LOJA",;	//CHAVE
			STR0048,;							//DESCRICAO - "Filial + Cod Cliente + Loja Cliente"
			STR0048,;							//DESCSPA   - "Filial + Cod Cliente + Loja Cliente"
			STR0048,;							//DESCENG   - "Filial + Cod Cliente + Loja Cliente"
			"T",;  								//PROPRI
			"",;								//F3
			"",;								//NICKNAME
			"S"})								//SHOWPESQ
			
/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !SIX->(DbSeek(aSIX[i,1]+aSIX[i,2]))
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If !(UPPER(AllTrim(CHAVE)) == UPPER(Alltrim(aSIX[i,3])))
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

			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP 
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ENDIF	
			EndIf	
		EndIf     

		dbCommit()
		MsUnLock()
		IncProc(STR0045) //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0046 + " " +cAlias+CHR(13)+CHR(10) // "Indices atualizados"
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ AtuSX7 º Autor ³ TOTVS Protheus     º Data ³  10/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ AtuSX7   - 												        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX7()
Local aEstrut	:= {}
Local aSX7		:= {}
Local cTexto	:= ""
Local cAux		:= ""
Local nI       := 0
Local nX       := 0
Local lSX7		:= .F.

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }			 
			 
// Campo LEJ_BICO
aAdd( aSX7, { ;
	'LEJ_BICO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'IIF(!Empty(AllTrim(M->LEJ_BICO)), T_TpPcCEnc(M->LEJ_BICO),0)'	, ; //X7_REGRA
	'LEJ_ENCFIM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'T'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'LEJ_BICO'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'IIF(!Empty(AllTrim(M->LEJ_BICO)), LEI->LEI_TANQUE,"")'			, ; //X7_REGRA
	'LEJ_TANQUE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'T'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
ProcRegua(Len(aSX7))
dbSelectArea("SX7")
SX7->(dbSetOrder(1))

For ni := 1 To Len(aSX7)
	If !Empty(aSX7[ni][1])
		If !SX7->(dbSeek(Padr(aSX7[nI,1],Len(SX7->X7_CAMPO)) + aSX7[nI,2]))
			lSX7 := .T.
			cAux := "- Inclusão do gatilho : " + aSX7[nI][1] + "-" + aSX7[nI][2] //"- Inclusão do gatilho : "
			If !cAux $ cTexto
				cTexto += cAux + CHR(10) + CHR(13)
			Endif			
			RecLock("SX7",.T.)
			For nX := 1 To Len(aSX7[ni])
				If !Empty(FieldName(FieldPos(aEstrut[nX])))
					FieldPut(FieldPos(aEstrut[nX]),aSX7[nI,nX])
				EndIf
			Next nx
			dbCommit()
			MsUnLock()
			IncProc(STR0070)  //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next ni

If !Empty(cTexto)
	cTexto := Replicate("-",125) + CHR(10) + CHR(13) + "AJUSTES NO SX7 : " + CHR(10) + CHR(13) + cTexto  //"AJUSTES NO SX7 : "
Endif
	
Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³AtuaSXB       ºAutor  ³Vendas Clientes     º Data ³  01/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o SXB														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³							                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                      	                                     º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Static Function AtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto   := ""

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

aAdd(aSXB,{"LEI","5","02","","","","","LEI->LEI_TANQUE"})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			cTexto := Replicate("-",125) + CHR(10) + CHR(13) + "AJUSTES NO SXB : " + CHR(10) + CHR(13) + aSXB[i,1]  //"AJUSTES NO SXB : "
			
			RecLock("SXB",.T.)	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j	  
			dbCommit()        
			MsUnLock()			
		EndIf
	EndIf
Next i

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Microsiga S/A         ³ Data ³06/09/2007³±±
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
	Aviso( STR0002, STR0047, { "Ok" }, 2 ) //"Atencao","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return lOpen


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerTipoUso³ Autor ³Microsiga S/A         ³ Data ³01/03/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa o tipo de Uso e se o campo eh obrigatorio		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao LOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VerTipoUso()
Local aRet := {}
	//aRet[1] := Obrigatorio 
	//aRet[2] := Pode Alterar obrigatorio
	//aRet[3] := Opcional
	//aRet[4] := Pode alterar opcional   
	//aRet[5] := Nao Usado
	//aRet[6] := Nao Reservado

	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	If SX3->( DbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
		Aadd(aRet , SX3->X3_USADO )
		Aadd(aRet , SX3->X3_RESERV)
	EndIf
	
	If SX3->( DbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
		Aadd(aRet , SX3->X3_USADO)
		Aadd(aRet , SX3->X3_RESERV)
	EndIf
	
	If SX3->( DbSeek("A1_FILIAL") ) //Este campo nao eh usado
		Aadd(aRet , SX3->X3_USADO)
		Aadd(aRet , SX3->X3_RESERV)
	EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PutHelpArr ³ Autor ³Microsiga S/A         ³ Data ³01/03/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inserção de Help											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao LOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PutHelpArr(cCampo, cTexto , aHlpPor , aHlpSpa , aHlpEng)

Local cHelp 	 := "P"+cCampo //Por definição da função PutHelp deve-se por o P ou S na frente do campo, neste caso ponho P
Local cTxtFormat := AllTrim(cTexto)

DEFAULT cCampo := ""
DEFAULT cTexto := ""
DEFAULT aHlpPor:= {}
DEFAULT aHlpSpa:= {}
DEFAULT aHlpEng:= {}

If !Empty(cCampo) .AND. !Empty(cTexto)

	cTxtFormat := IIf(Len(cTxtFormat) > 40, Substr(cTxtFormat,1,40), cTxtFormat)
	
	AAdd(aHlpPor,cTxtFormat)
	AAdd(aHlpSpa,cTxtFormat) 
	AAdd(aHlpEng,cTxtFormat) 
	
	PutHelp(cHelp,aHlpPor,aHlpEng,aHlpSpa,.T.)
EndIf
	
aHlpPor	 := {}
aHlpSpa	 := {}
aHlpEng	 := {}

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuMotivo ³ Autor ³Microsiga S/A         ³ Data ³09/10/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o campo motivo com o conteúdo da SYP devido a mu-  ³±±
±±³ 			dança do tipo do campo de Memo para Caracter  				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao LOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuMotivo()
Local lRet		:= .T.
Local cAux		:= ""
Local nI		:= 0
Local nTamMot	:= TamSx3("LEJ_MOTIVO")[1]
Local aIndSYP	:= {}

Conout(STR0096) //" UPDPCL04 - Inicio AtuMOTIVO "

DbSelectArea("LEJ")
DbSelectArea("SYP")
LEJ->(DbSetOrder(1))

//na primeira versão deste UPD foi criado este campo mas devido a 
//alteração não foi necessário mante-lo
If LEJ->(FieldPos("LEJ_CODMOT")) > 0
	While !LEJ->(Eof())
		If SYP->(DbSeek(xFilial("SYP")+LEJ->LEJ_CODMOT))
			
			cAux		:= ""
			aIndSYP	:= {}
			
			While Alltrim(SYP->YP_CHAVE) ==  AllTrim(LEJ->LEJ_CODMOT)
				Aadd(aIndSYP ,SYP->(Recno()))
				cAux += SYP->YP_TEXTO
				SYP->(DbSkip())
			EndDo
			
			RecLock("LEJ",.F.)
			REPLACE LEJ->LEJ_MOTIVO WITH Substr(cAux,1,nTamMot) 		
			LEJ->(MsUnlock())
			
			//Delete os registros da SYP para não ficar pesquisando caso registro jah tenha sido acumulado
			For nI := 1 to Len(aIndSYP)
				SYP->(DbGoTo(aIndSYP[nI]))
				RecLock("SYP",.F.)
				SYP->(DbDelete())
				SYP->(MsUnlock())
			Next nI
			
			Conout(STR0095)	//" UPDPCL04 - Atualiza LEJ_MOTIVO "
		EndIf
		LEJ->(DbSkip())
	EndDo
EndIf

Conout(STR0097) //" UPDPCL04 - Finaliza AtuMOTIVO "

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IncProcess³ Autor ³Microsiga S/A         ³ Data ³07/11/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o campo motivo com o conteúdo da SYP devido a mu-  ³±±
±±³ 			dança do tipo do campo de Memo para Caracter  				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao LOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IncProcess()
Local lRet		:= .T.
Local lFound	:= .F.


//Somente atualiza se for a retaguarda PAF-ECF
If FindFunction("LjNfPafEcf") .AND. FindFunction("LjxBGetPaf") .AND.;
	LjNfPafEcf(SM0->M0_CGC) .AND. !LjxBGetPaf()[2]

	//MD1 - Cadastro de Processos	
	Conout(STR0098)
	DbSelectArea("MD1")
	MD1->(DbSetOrder(1))
	
	lFound := MD1->(DbSeek(xFilial("MD1")+"036"))
	RecLock("MD1",!lFound)
	REPLACE MD1->MD1_FILIAL	WITH	xFilial("MD1")
	REPLACE MD1->MD1_CODIGO	WITH	"036"
	REPLACE MD1->MD1_DESCRI	WITH	"TABELAS TPL PCL"
	REPLACE MD1->MD1_TIPO	WITH	"I"
	REPLACE MD1->MD1_ENABLE	WITH	.T.
	MD1->(MsUnlock())
	
	//MD2 - Cadastro de Processos x Tabelas
	Conout(STR0099)
	DbSelectArea("MD2")
	MD2->(DbSetOrder(1))
	
	lFound := MD2->(DbSeek(xFilial("MD2")+"036"+"LEI"))
	RecLock("MD2",!lFound)
	REPLACE MD2->MD2_FILIAL	WITH	xFilial("MD2")
	REPLACE MD2->MD2_PROCESS	WITH	"036"
	REPLACE MD2->MD2_TABELA	WITH	"LEI"
	REPLACE MD2->MD2_ENABLE	WITH	.T.
	MD2->(MsUnlock())
	
	
	lFound := MD2->(DbSeek(xFilial("MD2")+"036"+"LEH"))
	RecLock("MD2",!lFound)
	REPLACE MD2->MD2_FILIAL	WITH	xFilial("MD2")	
	REPLACE MD2->MD2_PROCESS	WITH	"036"
	REPLACE MD2->MD2_TABELA	WITH	"LEH"
	REPLACE MD2->MD2_ENABLE	WITH	.T.
	MD2->(MsUnlock())
EndIf
	
Return lRet