#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ72.CH"

#DEFINE X3_USADO_EMUSO 		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
								Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
								Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)

#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡…o    ³UpdLoj72  ³ Autor ³Microsiga S/A		    ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do PAF-ECF						    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLoj72() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002)) //"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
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
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3()
			
			
			//Atualiza os parâmetros (SX6)
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX6()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0010)+ STR0008 +SM0->M0_CODIGO+ STR0011 +SM0->M0_CODFIL+"-"+SM0->M0_NOME) //"Analisando arquivos de Indices. ","Empresa : "," Filial : "	
		   	cTexto += AtuSIX()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0016)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0017 + aArqUpd[nx] + STR0018,{STR0019},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0020 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX
			
			/*Atualiza MD-5s apos a criação dos campos*/
			/*
				Fiz essa alteração pois a função ajusta o MD-5 dos campos mas não é
				necessário atualizar em ambiente de produção, somente em homologação do PAF
			*/
			If File(GetClientDir()+"SIGALOJA.INI") .And. (AllTrim(GetPvProfString( "PAF-ECF","AtuMD5","",GetClientDir()+"SIGALOJA.INI")) == "S")
				IncProc(STR0055) //"Atualizando MD-5..."
				cTexto += AtuMD5()
			EndIf
					
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0021 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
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
±±³Fun‡…o    ³AtuSX2    ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local n1Cnt  := 0
Local n2Cnt  := 0
Local cTexto := ''
Local lSX2		:= .F.
Local lLock	:= .F.
Local cAlias	:= ''
Local cPath
Local cNome

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"    , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_MODOUN" , "X2_MODOEMP" , "X2_TTS"     , "X2_ROTINA",;
             "X2_PYME"   , "X2_UNICO"  , "X2_MODULO" }

ProcRegua(Len(aSX2))

DbSelectArea('SX2')
SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4)

Aadd(aSX2,{;
			'MDZ',;
			cPath,;
			'MDZ' + cNome,;
			STR0012,;//'MOVIMENTO POR ECF'
			STR0012,;//'MOVIMENTO POR ECF'
			STR0012,;//'MOVIMENTO POR ECF'
			0,;
			'E',;
			'E',;
			'E',;
			'',;
			'',;			
			'S',;
			'MDZ_FILIAL+MDZ_NUM',;
			0})
 						
For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		lLock := SX2->(DbSeek(aSX2[n1Cnt,1]))
		
		lSX2	:= .T.
		If	!(aSX2[n1Cnt,1]$cAlias)
			cAlias += aSX2[n1Cnt,1]+'/'
		EndIf

		RecLock('SX2',!lLock)
		For n2Cnt := 1 To Len(aSX2[n1Cnt])
			If FieldPos(aEstrut[n2Cnt]) > 0
				If AllTrim( aEstrut[n2Cnt] ) == "X2_ARQUIVO"
					FieldPut(FieldPos(aEstrut[n2Cnt]), SubStr( aSX2[n1Cnt,n2Cnt], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
				EndIf
			EndIf
		Next
		
		DbCommit()
		MsUnLock()

		#IFDEF TOP  		
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[n1Cnt][12]  ) ), " ", "" ) )
				If MSFILE( RetSqlName( aSX2[n1Cnt][1] ),RetSqlName( aSX2[n1Cnt][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[n1Cnt][1] ) + "|" + RetSqlName( aSX2[n1Cnt][1] ) + "_UNQ" )
					cTexto += STR0048 + aSX2[n1Cnt][1] + CRLF //"Foi alterada chave unica da tabela "
				Else
					cTexto += STR0049 + aSX2[n1Cnt][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf  
		#ENDIF
		
		IncProc(STR0035)
	EndIf
Next

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local aSX3			:= {}
Local a2SX3			:= {}
Local aEstrut		:= {}
Local a2Estrut		:= {}
Local i				:= 0
Local j				:= 0
Local lSX3			:= .F.
Local cTexto		:= ''
Local cAlias		:= ''   
Local cOrdem		:= '01'
Local aPHelpPor		:= {}
Local aPHelpSpa 	:= {}
Local aPHelpEng		:= {}
   

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

//Colar aqui os campos de todas as tabelas--------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDZ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDZ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("MDZ_FILIAL",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_FILIAL',;
				'C',;
				2,;
				0,;
				STR0013,;//"Filial"
				STR0013,;//"Filial"
				STR0013,;//"Filial"
				STR0014,;//"Filial do Sistema"
				STR0014,;//"Filial do Sistema"
				STR0014,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("MDZ_FILIAL", STR0055 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Filial da Empresa"

If (SX3->(DbSeek(PadR("MDZ_COO",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: MDZ_COO" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	
	If aScan(aArqUpd, "MDZ") == 0
		aAdd(aArqUpd,"MDZ")
	EndIf
Else
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_COO',;
				'C',;
				9,;
				0,;
				STR0015,;//'COO'
				STR0015,;//'COO'
				STR0015,;//'COO'
				STR0015 + STR0016,;//'COO do Cupom'
				STR0015 + STR0016,;//'COO do Cupom'
				STR0015 + STR0016,;//'COO do Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				'018',;
				'',;
				''})         
EndIf
PutHelpArr("MDZ_COO", STR0056, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Número de COO do Cupom Fiscal"

If (SX3->(DbSeek(PadR("MDZ_GNF",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: MDZ_GNF" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "MDZ") == 0
		aAdd(aArqUpd,"MDZ")
	EndIf	
Else
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_GNF',;
				'C',;
				9,;
				0,;
				STR0017,;//'GNF'
				STR0017,;//'GNF'
				STR0017,;//'GNF'
				STR0017+STR0016,;//'GNF do Cupom'
				STR0017+STR0016,;//'GNF do Cupom'
				STR0017+STR0016,;//'GNF do Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				'018',;
				'',;
				''})         
EndIf
PutHelpArr("MDZ_GNF",STR0057, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"GNF do Documento Emitido pelo ECF"

If (SX3->(DbSeek(PadR("MDZ_GRG",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: MDZ_GRG" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "MDZ") == 0
		aAdd(aArqUpd,"MDZ")
	EndIf
Else
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_GRG',;
				'C',;
				9,;
				0,;
				STR0018,;//'GRG'
				STR0018,;//'GRG'
				STR0018,;//'GRG'
				STR0018 + STR0016,;//'GRG do Cupom'
				STR0018 + STR0016,;//'GRG do Cupom'
				STR0018 + STR0016,;//'GRG do Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				'018',;
				'',;
				''})         
EndIf
PutHelpArr("MDZ_GRG", STR0058, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"GRG do documento emitido pelo ECF"

If (SX3->(DbSeek(PadR("MDZ_CDC",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: MDZ_CDC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "MDZ") == 0
		aAdd(aArqUpd,"MDZ")
	EndIf
Else
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_CDC',;
				'C',;
				9,;
				0,;
				STR0019,;//'CDC'
				STR0019,;//'CDC'
				STR0019,;//'CDC'
				STR0019 + STR0016,;//'CDC do Cupom'
				STR0019 + STR0016,;//'CDC do Cupom'
				STR0019 + STR0016,;//'CDC do Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				'018',;
				'',;
				''})         
EndIf
PutHelpArr("MDZ_CDC", STR0059, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CDC do documento emitido pelo ECF"

If !(SX3->(DbSeek(PadR("MDZ_SIMBOL",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_SIMBOL',;
				'C',;
				2,;
				0,;
				STR0020,;//'Simbolo'
				STR0020,;//'Simbolo'
				STR0020,;//'Simbolo'
				STR0021,;//'Simbolo do Registro'
				STR0021,;//'Simbolo do Registro'
				STR0021,;//'Simbolo do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_SIMBOL", STR0060, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Simbolo que identifica o tipo de Movimento do ECF"
                                                
If !(SX3->(DbSeek(PadR("MDZ_VALOR",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_VALOR',;
				'N',;
				15,;
				2,;
				STR0022,;//'Valor'
				STR0022,;//'Valor'
				STR0022,;//'Valor'
				STR0022,;//'Valor'
				STR0022,;//'Valor'
				STR0022,;//'Valor'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_VALOR", STR0061, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Valor do Documento emitido pelo ECF"

If !(SX3->(DbSeek(PadR("MDZ_SERPDV",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_SERPDV", STR0062, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

If !(SX3->(DbSeek(PadR("MDZ_PDV",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_PDV',;
				'C',;
				10,;
				0,;				
				STR0024,;//'PDV'
				STR0024,;//'PDV'
				STR0024,;//'PDV'
				STR0024,;//'PDV'
				STR0024,;//'PDV'
				STR0024,;//'PDV'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_PDV", STR0063, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"PDV que originou o Movimento no ECF"
  
If !(SX3->(DbSeek(PadR("MDZ_PAFMD5",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("MDZ_PAFMD5",STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If !(SX3->(DbSeek(PadR("MDZ_HORA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_HORA',;
				'C',;
				5,;
				0,;
				STR0027,;//'Hora'
				STR0027,;//'Hora'
				STR0027,;//'Hora'
				STR0027,;//'Hora'
				STR0027,;//'Hora'
				STR0027,;//'Hora'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_HORA",STR0065 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Hora do ECF no ato da emissão do Movimento"

If !(SX3->(DbSeek(PadR("MDZ_DATA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_DATA',;
				'D',;
				8,;
				0,;
				STR0028,;//'Data'
				STR0028,;//'Data'
				STR0028,;//'Data'
				STR0028,;//'Data'
				STR0028,;//'Data'
				STR0028,;//'Data'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_DATA", STR0066, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //	"Data do ECF que inseriu o Movimento"
     
If !(SX3->(DbSeek(PadR("MDZ_TIPO",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_TIPO',;
				'C',;
				15,;
				0,;
				STR0029,;//'Tipo do Registro'
				STR0029,;//'Tipo do Registro'
				STR0029,;//'Tipo do Registro'
				STR0029,;//'Tipo do Registro'
				STR0029,;//'Tipo do Registro'
				STR0029,;//'Tipo do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_TIPO", STR0067, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Tipo do Registro(Cancelamento/Suprimento/Sangria)"

If !(SX3->(DbSeek(PadR("MDZ_CCF",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_CCF',;
				'C',;
				6,;
				0,;
				STR0030,;//'CCF'
				STR0030,;//'CCF'
				STR0030,;//'CCF'
				STR0030 + STR0016,;//'CCF do Cupom'
				STR0030 + STR0016,;//'CCF do Cupom'
				STR0030 + STR0016,;//'CCF do Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_CCF", STR0068, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CCF do cupom emitido pelo ECF"

If !(SX3->(DbSeek(PadR("MDZ_NOMCLI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_NOMCLI',;
				'C',;
				40,;
				0,;
				STR0031,;//'Cliente'
				STR0031,;//'Cliente'
				STR0031,;//'Cliente'
				STR0032,;//'Nome do Cliente'
				STR0032,;//'Nome do Cliente'
				STR0032,;//'Nome do Cliente'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_NOMCLI", STR0069, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Nome do Cliente informado no Cupom, pode não possuir cadastro"

If !(SX3->(DbSeek(PadR("MDZ_CGCCLI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_CGCCLI',;
				'C',;
				14,;
				0,;
				STR0033,;//'CNPJ/CPF'
				STR0033,;//'CNPJ/CPF'
				STR0033,;//'CNPJ/CPF'
				STR0034,;//'CNPJ/CPF do Cliente no Cupom'
				STR0034,;//'CNPJ/CPF do Cliente no Cupom'
				STR0034,;//'CNPJ/CPF do Cliente no Cupom'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_CGCCLI", STR0070, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CNPJ/CPF Informado no ato da impressão do Cupom Fiscal"

If !(SX3->(DbSeek(PadR("MDZ_SITUA",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;
				cOrdem,;
				'MDZ_SITUA',;
				'C',;
				2,;
				0,;
				STR0035,;//'Situacao'
				STR0035,;//'Situacao'
				STR0035,;//'Situacao'
				STR0036,;//'Situacao do Registro'
				STR0036,;//'Situacao do Registro'
				STR0036,;//'Situacao do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'þÀ',;
				'',;
				'',;
				'U',;
				'S',;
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
				''})         
EndIf
PutHelpArr("MDZ_SITUA", STR0071, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Situação do Registro"

//Campo necessário para geração da nova chave unica da tabela
If !(SX3->(DbSeek(PadR("MDZ_NUM",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDZ',;			//X3_ARQUIVO
				cOrdem,;		//X3_ORDEM
				'MDZ_NUM',;			//X3_CAMPO
				'C',; //X3_TIPO
				6,;  //X3_TAMANHO
				0,;  //X3_DECIMAL
				'Num MDZ',; //X3_TITULO
				'Num MDZ',; //X3_TITSPA
				'Num MDZ',; //X3_TITENG
				'Numero Registro',; //X3_DESCRIC
				'Numero Registro',; //X3_DESCSPA
				'Numero Registro',; //X3_DESCENG
				'',; //X3_PICTURE
				'',; //X3_VALID
				X3_USADO_EMUSO,; //X3_USADO
				'',; //X3_RELACAO
				'',; //X3_F3
				1,;  //X3_NIVEL
				'þÀ',; //X3_RESERV
				'',; //X3_CHECK
				'',; //X3_TRIGGER
				'S',; //X3_PROPRI
				'S',; //X3_BROWSE
				'A',; //X3_VISUAL
				'R',; //X3_CONTEXT
				'',; //X3_OBRIGAT
				'',; //X3_VLDUSER
				'',; //X3_CBOX
				'',; //X3_CBOXSPA
				'',; //X3_CBOXENG
				'',; //X3_PICTVAR
				'',; //X3_WHEN
				'',; //X3_INIBRW
				'',; //X3_GRPSXG
				'',; //X3_FOLDER
				'S'}) //X3_PYME        
EndIf
PutHelpArr("MDZ_NUM", 'Numero do Registro', @aPHelpPor, @aPHelpSpa , @aPHelpEng)

//=============================================
//Campos da SLX
//=============================================
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLX"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLX"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  

If !(SX3->(DbSeek(PadR("LX_DESCON",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLX',;
				cOrdem,;
				'LX_DESCON',;
				'N',;
				18,;
				2,;
				'Desc Item',;
				'Desc Item',;
				'Desc Item',;
				'Desconto no Item',;
				'Desconto no Item',;
				'Desconto no Item',;
				'@E 9,999,999,999,999.99',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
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
				''})         
EndIf
PutHelpArr("LX_DESCON", 'Desconto no Item', @aPHelpPor, @aPHelpSpa , @aPHelpEng)

If !(SX3->(DbSeek(PadR("LX_VRUNIT",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLX',;
				cOrdem,;
				'LX_VRUNIT',;
				'N',;
				14,;
				2,;
				'Vlr Unt',;
				'Vlr Unt',;
				'Vlr Unt',;
				'Valor Unitário',;
				'Valor Unitário',;
				'Valor Unitário',;				
				'@E 99,999,999,999.99',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'S',;
				'S',;
				'A',;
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
				''})         
EndIf
PutHelpArr("LX_VRUNIT", 'Valor Unitário', @aPHelpPor, @aPHelpSpa , @aPHelpEng)

//===============================================================================================================
//Campos da SL1
//===============================================================================================================
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If (SX3->(DbSeek(PadR("L1_COODAV",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L1_COODAV" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SL1") == 0
		aAdd(aArqUpd,"SL1")
	EndIf
Else
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL1',;
				cOrdem,;
				'L1_COODAV',;
				'C',;
				9,;
				0,;
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("L1_COODAV", STR0072, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Armazena COO do Relatório Gerencial(ECF) utilizado para emissão da DAV por ECF"


If !(SX3->(DbSeek(PadR("L1_PAFMD5",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL1',;
				cOrdem,;
				'L1_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L1_PAFMD5", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro'

If !(SX3->(DbSeek(PadR("L1_SERPDV",Len(SX3->X3_CAMPO)))))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL1',;
				cOrdem,;
				'L1_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L1_SERPDV", STR0062, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

SX3->(DbSetOrder(1))
SX3->(DbSeek("SL2"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL2"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If !(SX3->(DbSeek(PadR("L2_SERPDV",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'SL2',;
				cOrdem,;
				'L2_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L2_SERPDV", STR0062, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

If (SX3->(DbSeek(PadR("L2_CONTDOC",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L2_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SL2") == 0
		aAdd(aArqUpd,"SL2")
	EndIf
Else
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL2',;
				cOrdem,;
				'L2_CONTDOC',;
				'C',;
				9,;
				0,;
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("L2_CONTDOC", STR0073, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Armazena o Contador de documento do ECF"

If !(SX3->(DbSeek(PadR("L2_PAFMD5",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL2',;
				cOrdem,;
				'L2_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L2_PAFMD5", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"
     
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If (SX3->(DbSeek(PadR("LQ_COODAV",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: LQ_COODAV" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SLQ") == 0
		aAdd(aArqUpd,"SLQ")
	EndIf
Else
	Aadd(aSX3,{;
				'SLQ',;
				cOrdem,;
				'LQ_COODAV',;
				'C',;
				9,;
				0,;
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				STR0037,;//"COO DAV"
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("LQ_COODAV", STR0072, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Armazena COO do Relatório Gerencial(ECF) utilizado para emissão da DAV por ECF'


If !(SX3->(DbSeek(PadR("LQ_PAFMD5",Len(SX3->X3_CAMPO)))))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLQ',;
				cOrdem,;
				'LQ_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LQ_PAFMD5", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If !(SX3->(DbSeek(PadR("LQ_SERPDV",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLQ',;
				cOrdem,;
				'LQ_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LQ_SERPDV", STR0062, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

SX3->(DbSetOrder(1))
SX3->(DbSeek("SLR"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLR"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If !(SX3->(DbSeek(PadR("LR_SERPDV",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLR',;
				cOrdem,;
				'LR_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LR_SERPDV", STR0062 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

If (SX3->(DbSeek(PadR("LR_CONTDOC",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: LR_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SLR") == 0
		aAdd(aArqUpd,"SLR")
	EndIf
Else 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLR',;
				cOrdem,;
				'LR_CONTDOC',;
				'C',;
				9,;
				0,;
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("LR_CONTDOC", STR0073, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Armazena o Contador de documento do ECF'

If !(SX3->(DbSeek(PadR("LR_PAFMD5",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLR',;
				cOrdem,;
				'LR_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LR_PAFMD5", STR0064 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

SX3->(DbSetOrder(1))
SX3->(DbSeek("SL4"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL4"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If !(SX3->(DbSeek(PadR("L4_SERPDV",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L4_SERPDV", STR0062 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

If !(SX3->(DbSeek(PadR("L4_PAFMD5",Len(SX3->X3_CAMPO)))))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("L4_PAFMD5", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If (SX3->(DbSeek(PadR("L4_DOC",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L4_DOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SL4") == 0
		aAdd(aArqUpd,"SL4")
	EndIf
Else 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_DOC',;
				'C',;
				9,;
				0,;
				STR0039,;//"DOC"
				STR0039,;//"DOC"
				STR0039,;//"DOC"
				STR0039,;//"DOC"
				STR0039,;//"DOC"
				STR0039,;//"DOC"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("L4_DOC",STR0074, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Armazena COO do ECF"

If (SX3->(DbSeek(PadR("L4_CONTDOC",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L4_CONTDOC" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SL4") == 0
		aAdd(aArqUpd,"SL4")
	EndIf
Else 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_CONTDOC',;
				'C',;
				9,;
				0,;
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038,;//"CONTDOC"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				STR0038 + STR0016,;//"CONTDOC do Cupom"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("L4_CONTDOC", STR0068, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"CCF do cupom emitido pelo ECF"

If (SX3->(DbSeek(PadR("L4_CONTONF",Len(SX3->X3_CAMPO)))))
	a2Estrut:= {"X3_TAMANHO","X3_GRPSXG"}
	a2SX3	:= {}
	aAdd(a2SX3, { 9	,	"018"	})
	For i:= 1 to Len(a2SX3)
		RecLock("SX3",.F.)
		For j := 1 to Len(a2SX3[i])
			If FieldPos(a2Estrut[j]) > 0 .And. a2SX3[i,j] <> NIL
				FieldPut(FieldPos(a2Estrut[j]),a2SX3[i,j])
			EndIf
		Next j
		SX3->(MsUnLock())
	Next i
	cTexto += "		Campo: L4_CONTONF" +CHR(13)+CHR(10)
	cTexto += "		Alterado " +CHR(13)+CHR(10)
	If aScan(aArqUpd, "SL4") == 0
		aAdd(aArqUpd,"SL4")
	EndIf
Else
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_CONTONF',;
				'C',;
				9,;
				0,;
				STR0040,;//"CONTONF"
				STR0040,;//"CONTONF"
				STR0040,;//"CONTONF"
				STR0040,;//"CONTONF"
				STR0040,;//"CONTONF"
				STR0040,;//"CONTONF"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'018',;
				'',;
				''})
EndIf
PutHelpArr("L4_CONTONF", STR0075, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Armazena conteúdo do campo L1_CONTONF (Contador de Op. Não Fiscal do ECF), para validação de alteração no Registro'

SX3->(DbSetOrder(1))
SX3->(DbSeek("SB1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SB1"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  

If !(SX3->(DbSeek(PadR("B1_PAFMD5",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SB1',;
				cOrdem,;
				'B1_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("B1_PAFMD5", STR0064 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If !(SX3->(DbSeek(PadR("B1_QATUPAF",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SB1',;
				cOrdem,;
				'B1_QATUPAF',;
				'N',;
				14,;
				2,;
				"Qtde Atu",;//"Qtde Atu"
				"Qtde Atu",;//"Qtde Atu"
				"Qtde Atu",;//"Qtde Atu"
				"Qtde Atual do Paf",;//"Qtde Atual do Paf"
				"Qtde Atual do Paf",;//"Qtde Atual do Paf"
				"Qtde Atual do Paf",;//"Qtde Atual do Paf"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("B1_QATUPAF", STR0076, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Quantidade Atual em estoque do produto"
				                              				                              
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLG"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLG"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  

If !(SX3->(DbSeek(PadR("LG_PAFMD5",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLG',;
				cOrdem,;
				'LG_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LG_PAFMD5", STR0064 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If !(SX3->(DbSeek(PadR("LG_SERPDV",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SLG',;
				cOrdem,;
				'LG_SERPDV',;
				'C',;
				20,;
				0,;
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				STR0023,;//'Serie ECF'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'S',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("LG_SERPDV", STR0062 , @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Série do ECF que emitiu o documento"

SX3->(DbSetOrder(1))
SX3->(DbSeek("SFI"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SFI"
	cOrdem  := SX3->X3_ORDEM
EndIf 

SX3->(DbSetOrder(2))  

If !(SX3->(DbSeek(PadR("FI_PAFMD5",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_PAFMD5',;
				'C',;
				32,;
				0,;
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0025,;//'MD5'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				STR0026,;//'Chave MD5 do Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_PAFMD5", STR0064, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //"Chave para validar o registro"

If !(SX3->(DbSeek(PadR("FI_COD7",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_COD7',;
				'C',;
				5,;
				0,;
				STR0041,;//"Aliq.BAS7"
				STR0041,;//"Aliq.BAS7"
				STR0041,;//"Aliq.BAS7"
				STR0042,;//"Cod. Aliq. da FI_BAS7"
				STR0042,;//"Cod. Aliq. da FI_BAS7"
				STR0042,;//"Cod. Aliq. da FI_BAS7"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("FI_COD12",Len(SX3->X3_CAMPO)))))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_COD12',;
				'C',;
				5,;
				0,;				
				STR0043,;//"Aliq.BAS12"
				STR0043,;//"Aliq.BAS12"
				STR0043,;//"Aliq.BAS12"
				STR0044,;//"Cod. Aliq. da FI_BAS12"
				STR0044,;//"Cod. Aliq. da FI_BAS12"
				STR0044,;//"Cod. Aliq. da FI_BAS12"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("FI_COD18",Len(SX3->X3_CAMPO))))) 
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_COD18',;
				'C',;
				5,;
				0,;
				STR0045,;//"Aliq.BAS18"
				STR0045,;//"Aliq.BAS18"
				STR0045,;//"Aliq.BAS18"
				STR0046,;//"Cod. Aliq. da FI_BAS18"
				STR0046,;//"Cod. Aliq. da FI_BAS18"
				STR0046,;//"Cod. Aliq. da FI_BAS18"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("FI_COD25",Len(SX3->X3_CAMPO)))))
    cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_COD25',;
				'C',;
				5,;
				0,;
				STR0047,;//"Aliq.BAS25"
				STR0047,;//"Aliq.BAS25"
				STR0047,;//"Aliq.BAS25"
				STR0048,;//"Cod. Aliq. da FI_BAS25"
				STR0048,;//"Cod. Aliq. da FI_BAS25"
				STR0048,;//"Cod. Aliq. da FI_BAS25"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("FI_ICOD3",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)    
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_ICOD3',;
				'C',;
				5,;
				0,;
				"Aliq.ISS3",;//"Aliq.ISS3"
				"Aliq.ISS3",;//"Aliq.ISS3"
				"Aliq.ISS3",;//"Aliq.ISS3"
				"Cod. Aliq. ISS 3",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 3",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 3",;//"Cod. Aliq. ISS 3"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_ICOD3", STR0077, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Código da Alíquota de ISS 3%'

If !(SX3->(DbSeek(PadR("FI_ICOD5",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)    
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_ICOD5',;
				'C',;
				5,;
				0,;
				"Aliq.ISS5",;//"Aliq.ISS3"
				"Aliq.ISS5",;//"Aliq.ISS3"
				"Aliq.ISS5",;//"Aliq.ISS3"
				"Cod. Aliq. ISS 5",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 5",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 5",;//"Cod. Aliq. ISS 3"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_ICOD5", STR0078, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Código da Alíquota de ISS 5%'

If !(SX3->(DbSeek(PadR("FI_ICOD7",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)    
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_ICOD7',;
				'C',;
				5,;
				0,;
				"Aliq.ISS7",;//"Aliq.ISS3"
				"Aliq.ISS7",;//"Aliq.ISS3"
				"Aliq.ISS7",;//"Aliq.ISS3"
				"Cod. Aliq. ISS 7",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 7",;//"Cod. Aliq. ISS 3"
				"Cod. Aliq. ISS 7",;//"Cod. Aliq. ISS 3"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_ICOD7", STR0079, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Código da Alíquota de ISS 7%'

If !(SX3->(DbSeek(PadR("FI_MD5TRIB",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_MD5TRIB',;
				'C',;
				32,;
				0,;
				"MD5 Trib",;//"Aliq.ISS3"
				"MD5 Trib",;//"Aliq.ISS3"
				"MD5 Trib",;//"Aliq.ISS3"
				"MD5 Tributacoes",;//"Cod. Aliq. ISS 3"
				"MD5 Tributacoes",;//"Cod. Aliq. ISS 3"
				"MD5 Tributacoes",;//"Cod. Aliq. ISS 3"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_MD5TRIB", STR0080, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Campo que contem MD5 das tributações'

If !(SX3->(DbSeek(PadR("FI_DESISS",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_DESISS',;
				'N',;
				14,;
				2,;
				"Desc ISS",;//"Desc Iss"
				"Desc ISS",;//"Desc Iss"
				"Desc Iss",;//"Desc Iss"
				"Desconto de ISS",;//"Desconto de ISS"
				"Desconto de ISS",;//"Desconto de ISS"
				"Desconto de ISS",;//"Desconto de ISS"
				'@E 99,999,999,999.99',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_DESISS", STR0081, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Valor dos descontos de ISS'
				
If !(SX3->(DbSeek(PadR("FI_CANISS",Len(SX3->X3_CAMPO)))))
	cOrdem	:= Soma1(cOrdem)
	Aadd(aSX3,{;
				'SFI',;
				cOrdem,;
				'FI_CANISS',;
				'N',;
				14,;
				2,;
				"Canc ISS",;//"Canc ISS"
				"Canc ISS",;//"Canc ISS"
				"Canc ISS",;//"Canc ISS"
				"Cancelamento de ISS",;//"Cancelamento de ISS"
				"Cancelamento de ISS",;//"Cancelamento de ISS"
				"Cancelamento de ISS",;//"Cancelamento de ISS"
				'@E 99,999,999,999.99',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'þÀ',;
				'',;
				'',;
				'U',;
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
				'',;
				'',;
				''})
EndIf
PutHelpArr("FI_CANISS", STR0082, @aPHelpPor, @aPHelpSpa , @aPHelpEng) //'Valor dos cancelamentos de ISS'

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(DbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0050) //"Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0049 +cAlias+CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSIX    ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//Colar aqui todos os indices------------------------------------------------------------------------------
 
 
Aadd(aSIX,{;
			'MDZ',;
			'1',;
			'MDZ_FILIAL+DTOS(MDZ_DATA)',;
			STR0028,;//'Data'
			STR0028,;//'Data'
			STR0028,;//'Data'
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MDZ',;
			'2',;
			'MDZ_FILIAL+MDZ_SITUA',;
			STR0035,;//'Situacao'
			STR0035,;//'Situacao'
			STR0035,;//'Situacao'
			'S',;
			'',;
			'',;
			'S'})



Aadd(aSIX,{;
			'MDZ',;
			'3',;
			'MDZ_FILIAL+MDZ_COO+MDZ_GNF+MDZ_GRG+MDZ_CDC',;
			'COO + GNF + GRG + CDC',;//'COO + GNF + GRG + CDC'
			'COO + GNF + GRG + CDC',;//'COO + GN; + GRG + CDC'
			'COO + GNF + GRG + CDC',;//'COO + GNF + GRG + CDC'
			'S',;
			'',;
			'',;
			'S'})

aAdd( aSIX, { ;
	'MDZ'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MDZ_FILIAL + MDZ_SERPDV + MDZ_SERIE + MDZ_COO'					, ; //CHAVE
	'Serie PDV + Serie + COO'											, ; //DESCRICAO
	'Serie PDV + Serie + COO'											, ; //DESCSPA
	'Serie PDV + Serie + COO'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
			
Aadd(aSIX,{;
			'MDZ',;
			'5',;
			'MDZ_FILIAL+MDZ_NUM',;
			'Num Registro',;//'Filial + Num Reg'
			'Num Registro',;//'Filial + Num Reg'
			'Num Registro',;//'Filial + Num Reg'
			'S',;
			'',;
			'',;
			'S'})

If HasTemplate("PCL") .AND. AliasInDic("LEG")
	Aadd(aSIX,{;
				'LEG',;
				'3',;
				'LEG_FILIAL+DTOS(LEG_DATACO)+LEG_CODBIA+LEG_CODIGO',;
				STR0053,;//Data Complet+Cod. Bico Ab+Codigo
				STR0053,;//Data Complet+Cod. Bico Ab+Codigo
				STR0053,;//Data Complet+Cod. Bico Ab+Codigo
				'U',;
				'',;
				'',;
				'S'})                       
			
		
	Aadd(aSIX,{;
				'LEG',;
				'4',;
				'LEG_FILIAL+DTOS(LEG_DATACO)',;
				STR0054,;//Data Complet
				STR0054,;//Data Complet
				STR0054,;//Data Complet
				'U',;
				'',;
				'',;
				'S'})
EndIf

//------------------------------------------------------------------------------------------------------------------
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
    		#IFDEF Top
				If lDelInd
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				Endif	
			#ENDIF
		EndIf
		IncProc(STR0051)//"Atualizando Indices..."
	EndIf
Next i

If lSix
	cTexto += "Dicionário atualizado: "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 10/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Parametros SX6                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local cEOL	 := CHR(13)+CHR(10)

aEstrut:= { "X6_FIL"	,"X6_VAR"		,"X6_TIPO"		,"X6_DESCRIC","X6_DSCSPA"	,"X6_DSCENG"	,"X6_DESC1"		,"X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD","X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}

AADD(aSx6,{'  ','MV_LJCCRDF','L',STR0083,'','','','','','','','','.F.','.F.','.F.','S','S'})//"Determina se está habilitado para programa de concessão de credito do Distrito Federal"

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0085) //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0086 +cAlias+cEOL//'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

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
	Aviso( STR0002, STR0052, { "Ok" }, 2 ) //"Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return lOpen 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡…o    ³AtuMD5 ³ Autor ³Microsiga S/A          ³ Data ³13/05/2013   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualização dos MD5s dos campos							    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao LOJA                                           ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuMD5()
Local aTabelas	:= {"SL1","SL2","SL4","MDZ","LEG","SFI","SB1"} //Tabelas que terão MD5 alterado 
Local cAlias		:= ""
Local cMD5			:= ""
Local cFieldPaf	:= ""
Local cTabela		:= "" 
Local cDadoAdic	:= ""
Local cEOL			:= CHR(13)+CHR(10)
Local nX			:= 0
Local nCountReg	:= 0
Local lFieldSFI	:= .F.
Local lLjxPAFMD5	:= FindFunction("LjxPAFMD5")

If lLjxPAFMD5

	For nX := 1 to Len(aTabelas)
		cAlias := aTabelas[nX]

		If AliasInDic(cAlias)
				
			If cAlias $ "MDZ|LEG"
				cFieldPaf := cAlias + "_PAFMD5"
			Else
				cFieldPaf := SubStr(cAlias,2,2) + "_PAFMD5"
			EndIf
			
			DbSelectArea(cAlias)
			(cAlias)->(DbSetOrder(1))
			(cAlias)->(dbgotop())
			
			If (cAlias)->(FieldPos(cFieldPaf)) > 0
				
				If cAlias == "SL2"
					DbSelectArea("SL1")
					SL1->(DbSetOrder(1))
					
				ElseIf cAlias == "SFI"	
					lFieldSFI := ((cAlias)->(FieldPos("FI_MD5TRIB")) > 0)
				Else
					lFieldSFI := .F.	
				EndIf
				
				nCountReg := 0
				While !(cAlias)->(Eof())
					If cAlias == "SL2"
						
						If SL1->(dbseek((cAlias)->L2_FILIAL+(cAlias)->L2_NUM))
							cDadoAdic := AllTrim(SL1->L1_NUMORC)
						EndIf
					Else
						cDadoAdic := ""	
					EndIf
					
					cMD5 := LjxPAFMD5(cAlias , cDadoAdic) 
					
					RecLock(cAlias,.F.)
					REPLACE (&(cAlias))->(&(cFieldPaf)) WITH cMD5
					
					If (cAlias) == "SFI" .AND. lFieldSFI
						cMD5 := LjxPAFMD5("SFI" , "" , "2")
						REPLACE SFI->FI_MD5TRIB WITH cMD5
					EndIf
					
					nCountReg++ 
					(cAlias)->(MsUnlock())
					(cAlias)->(DbSkip())
				EndDo
				
				If cAlias == "SL2"
					SL1->(DbCloseArea())
				EndIf
				
				cTabela += IIf( At(cAlias,cTabela) > 0 , "" , cAlias + ": " + AllTrim(cValToChar(nCountReg)) + " Registros Alterados" + cEOL )
			EndIf
			
			(cAlias)->(DbCloseArea())
		EndIf
	Next nX
	
EndIf

cTabela := cEOL + STR0087 + cEOL + cTabela + cEOL //"Md-5s atualizados: "

Return cTabela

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