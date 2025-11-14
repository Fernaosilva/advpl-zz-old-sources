#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdCom03  ³ Autor ³Microsiga S/A		    ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do Com              				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdCom03(lWizard) //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

Local cLog		:= ""

PRIVATE cArqEmp := "SigaMat.Emp"
PRIVATE __cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

DEFAULT lWizard	:= .F. 

Set Dele On

lEmpenho	:= .F.
lAtuMnu		:= .F.

If lWizard

	cLog := ComProc(,lWizard)
	Return cLog
	
Else

	lHistorico 	:= MsgYesNo(OemToAnsi("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"), OemToAnsi("Atenção"))

	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Atualização do Dicionário")

	ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ComProc(@lEnd)},OemToAnsi("Processando"),OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.) , Final(OemToAnsi("Atualização efetuada!"))),oMainWnd:End())

Endif
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComProc   ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComProc(lEnd,lWizard)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.
Local aMyOpen	:= {}

Default lWizard := .F.

aMyOpen := MyOpenSm0Ex(lWizard)
lOpen   := aMyOpen[1]

If !lOpen .And. lWizard
	Return aMyOpen[2]
Endif   


If !lWizard
	ProcRegua(1)
	IncProc(OemToAnsi("Verificando integridade dos dicionários...."))
Endif

If lOpen

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI,1]))
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		nModulo := 02 //SIGACOM
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
		If !lWizard
			ProcRegua(8)
		Endif  
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados (SX2) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lWizard
			IncProc(OemToAnsi('Analisando Dicionario de Dados...'))
		Endif
		cTexto += ComAtuSX2(lWizard)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados (SX3) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lWizard
			IncProc(OemToAnsi("Analisando Dicionario de Dados..."))
		Endif
		cTexto += ComAtuSX3(lWizard)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os indices (SIX) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lWizard
			IncProc(OemToAnsi("Analisando arquivos de índices. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
		Endif 
		cTexto += ComAtuSIX(lWizard)
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Consultas Padroes (SXB)   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lWizard
			IncProc("Criando Consultas Padroes...")
		Endif
		cTexto += CHR(13)+ CHR(10) +'CONSULTAS CRIADAS COM SUCESSO: ' + CHR(13)+ CHR(10)
		cTexto += ComAtuSXB() + CHR(13)+ CHR(10)
			
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			If !lWizard
				IncProc(OemToAnsi("Atualizando estruturas. Aguarde... [")+aArqUpd[nx]+"]")
			Endif
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				If !lWizard
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
				Endif
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
		Next nX		
		RpcClearEnv()
		aMyOpen := MyOpenSm0Ex(lWizard)
		lOpen   := aMyOpen[1]
		If !lOpen
			If lWizard
				RpcClearEnv(.T.)
				Return cTexto
			Endif
			Exit 
		EndIf 
	Next nI 
		   
	If lOpen
			
		cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
		If !lWizard
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		Endif
		
		If lWizard
			RpcClearEnv(.T.)
			Return cTexto
		Else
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
±±³Fun‡…o    ³ComAtuSX2 ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ComAtuSX2(lWizard)
Local aSX2   := {}
Local aEstrut:= {}
Local n1Cnt  := 0
Local n2Cnt  := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

Default lWizard := .F.

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

If !lWizard
	ProcRegua(Len(aSX2))
Endif

DbSelectArea('SX2')
DbSetOrder(1)
MsSeek('SD8')
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

AAdd(aSX2,	{	'AIE',;									//Chave
				cPath,;									//Path
				'AIE'+cNome,;							//Nome do Arquivo
				'CALCULO DAS NECESSIDADES      ',;		//Nome Port
				'CALCULO DAS NECESSIDADES      ',;		//Nome Esp
				'CALCULO DAS NECESSIDADES      ',;		//Nome Ing
				0,;										//Delete
				'E',;									//Modo - (C)Compartilhado ou (E)Exclusivo
				'',;									//TTS
				'',;									//Rotina
				'S'})									//Pyme
		
For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		If !MsSeek(aSX2[n1Cnt,1])
			lSX2	:= .T.
			If	!(aSX2[n1Cnt,1]$cAlias)
				cAlias += aSX2[n1Cnt,1]+'/'
			EndIf
			RecLock('SX2',.T.)
			For n2Cnt := 1 To Len(aSX2[n1Cnt])
				If FieldPos(aEstrut[n2Cnt]) > 0
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
				EndIf
			Next
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
			DbCommit()
			MsUnLock()
			If !lWizard
				IncProc('Atualizando Dicionario de Arquivos...')
			Endif
		EndIf
	EndIf
Next
Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSX3 ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSX3(lWizard)
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cReserv        := ''
Local cUsado         := ''
Local nI             := 0
Local lRet			 := .T.

Default lWizard		 := .F.

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}


dbSelectArea("SX3")
SX3->(DbSetOrder(2))

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("B1_GRUPO")) 
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf

//Criacao de novos campos na tabela SB1
If lRet
		//01 - AIE_FILIAL
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"01",;						//Ordem
					"AIE_FILIAL",;				//Campo
					"C",;						//Tipo
					2,;						   	//Tamanho
					0,;							//Decimal
					"Filial",;				    //Titulo
					"Sucursal",;				//Titulo SPA
					"Branch",;			  	    //Titulo ENG
					"Filial do Sistema",;		//Descricao
					"Sucursal",;				//Descricao SPA
					"Branch of the System",;	//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//02 - AIE_NUM
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"02",;						//Ordem
					"AIE_NUM",;					//Campo
					"C",;						//Tipo
					15,;					   	//Tamanho
					0,;							//Decimal
					"Nr. Calculo",;			    //Titulo
					"Nr. Calculo",;				//Titulo SPA
					"Nr. Calculo",;		  	    //Titulo ENG
					"Numero do Calculo",;		//Descricao
					"Numero do Calculo",;		//Descricao SPA
					"Numero do Calculo",;		//Descricao ENG
					"@9",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//03 - AIE_FILCEN
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"03",;						//Ordem
					"AIE_FILCEN",;				//Campo
					"C",;						//Tipo
					2,;						   	//Tamanho
					0,;							//Decimal
					"Filial Centr",;		    //Titulo
					"Filial Centr",;			//Titulo SPA
					"Filial Centr",;	  	    //Titulo ENG
					"Filial Centralizadora",;	//Descricao
					"Filial Centralizadora",;	//Descricao SPA
					"Filial Centralizadora",;	//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME

		//04 - AIE_FILNEC
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"04",;						//Ordem
					"AIE_FILNEC",;				//Campo
					"C",;						//Tipo
					2,;						   	//Tamanho
					0,;							//Decimal
					"Filial Neces",;		    //Titulo
					"Filial Neces",;			//Titulo SPA
					"Filial Neces",;	  	    //Titulo ENG
					"Filial da Necessidade",;	//Descricao
					"Filial da Necessidade",;	//Descricao SPA
					"Filial da Necessidade",;	//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//05 - AIE_CODPRO
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"05",;						//Ordem
					"AIE_CODPRO",;				//Campo
					"C",;						//Tipo
					15,;					   	//Tamanho
					0,;							//Decimal
					"Produto",;				    //Titulo
					"Producto",;				//Titulo SPA
					"Product",;			  	    //Titulo ENG
					"Codigo do Produto",;		//Descricao
					"Codigo del Producto",;		//Descricao SPA
					"Product Code",;			//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					

		//06 - AIE_DESPRO
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"06",;						//Ordem
					"AIE_DESPRO",;				//Campo
					"C",;						//Tipo
					30,;					   	//Tamanho
					0,;							//Decimal
					"Descricao",;				//Titulo
					"Descripcion",;				//Titulo SPA
					"Description",;			    //Titulo ENG
					"Descricao",;				//Descricao
					"Descripcion",;				//Descricao SPA
					"Description",;				//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					
					
		//07 - AIE_NECESC
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"07",;						//Ordem
					"AIE_NECESC",;				//Campo
					"N",;						//Tipo
					12,;					   	//Tamanho
					2,;							//Decimal
					"Necess. Calc",;			//Titulo
					"Necess. Calc",;			//Titulo SPA
					"Necess. Calc",;		    //Titulo ENG
					"Necessidade Calculada",;	//Descricao
					"Necessidade Calculada",;	//Descricao SPA
					"Necessidade Calculada",;	//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					
					
		//08 - AIE_NECESD
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"08",;						//Ordem
					"AIE_NECESD",;				//Campo
					"N",;						//Tipo
					12,;					   	//Tamanho
					2,;							//Decimal
					"Necess. Digi",;			//Titulo
					"Necess. Digi",;			//Titulo SPA
					"Necess. Digi",;		    //Titulo ENG
					"Necessidade Digitada",;	//Descricao
					"Necessidade Digitada",;	//Descricao SPA
					"Necessidade Digitada",;	//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					
					
		//09 - AIE_DTPROC
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"09",;						//Ordem
					"AIE_DTPROC",;				//Campo
					"D",;						//Tipo
					8,;						   	//Tamanho
					0,;							//Decimal
					"Dt. Proc.",;				//Titulo
					"Dt. Proc.",;				//Titulo SPA
					"Dt. Proc.",;			    //Titulo ENG
					"Data do Processamento",;	//Descricao
					"Data do Processamento",;	//Descricao SPA
					"Data do Processamento",;	//Descricao ENG
					"",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME				
					
		//10 - AIE_LOCPAD
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"10",;						//Ordem
					"AIE_LOCPAD",;				//Campo
					"C",;						//Tipo
					2,;						   	//Tamanho
					0,;							//Decimal
					"Armazem Pad.",;			//Titulo
					"Depos.Estand",;			//Titulo SPA
					"Std.Warehous",;		    //Titulo ENG
					"Armazem Padrao p/Requis.",;//Descricao
					"Deposito Estandarp/sol.",;	//Descricao SPA
					"Standard Warehouse",;		//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME				
					
		//11 - AIE_TE
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"11",;						//Ordem
					"AIE_TE",;					//Campo
					"C",;						//Tipo
					3,;						   	//Tamanho
					0,;							//Decimal
					"TE Padrao",;				//Titulo
					"TE Estandar",;		  		//Titulo SPA
					"Stan.TE",;		  		    //Titulo ENG
					"Codigo de Entrada padrao",;//Descricao
					"Codigo Entrada Estandar",;	//Descricao SPA
					"Standard Inflow Code",;	//Descricao ENG
					"@9",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME				
					
		//12 - AIE_TS
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"12",;						//Ordem
					"AIE_TS",;					//Campo
					"C",;						//Tipo
					3,;						   	//Tamanho
					0,;							//Decimal
					"TE Padrao",;				//Titulo
					"TE Estandar",;		  		//Titulo SPA
					"Stan.TS",;		  		    //Titulo ENG
					"Codigo de Saida padrao",;	//Descricao
					"Codigo Saida Estandar",;	//Descricao SPA
					"Standard Outflow Code",;	//Descricao ENG
					"@9",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME									
					
		//13 - AIE_QE
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"13",;						//Ordem
					"AIE_QE",;					//Campo
					"N",;						//Tipo
					9,;						   	//Tamanho
					0,;							//Decimal
					"Qtd.Embalag.",;			//Titulo
					"Ctd.Embalaje",;	  		//Titulo SPA
					"Qty.Package ",;		    //Titulo ENG
					"Qtde por Embalagem",;		//Descricao
					"Cantidad por Embalaje",;	//Descricao SPA
					"Quantity per Package",;	//Descricao ENG
					"@E 999,999,999",;		   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME								

		//14 - AIE_EMIN
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"14",;						//Ordem
					"AIE_EMIN",;				//Campo
					"N",;						//Tipo
					12,;					   	//Tamanho
					2,;							//Decimal
					"Ponto Pedido",;			//Titulo
					"Punto Pedido",;	  		//Titulo SPA
					"Order Point",;			    //Titulo ENG
					"Ponto de Pedido",;			//Descricao
					"Punto de Pedido",;			//Descricao SPA
					"Order Point",;				//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					

		//15 - AIE_CUSTD
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"15",;						//Ordem
					"AIE_CUSTD",;				//Campo
					"N",;						//Tipo
					12,;					   	//Tamanho
					2,;							//Decimal
					"Custo Stand.",;			//Titulo
					"Costo Estand",;	  		//Titulo SPA
					"Std.Cost",;			    //Titulo ENG
					"Custo Standard",;			//Descricao
					"Costo Estandar",;			//Descricao SPA
					"Standard Cost",;			//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME				

		//16 - AIE_UCALST
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"16",;						//Ordem
					"AIE_UCALST",;				//Campo
					"D",;						//Tipo
					8,;			 			   	//Tamanho
					0,;							//Decimal
					"Ult. Calculo",;			//Titulo
					"Ult. Calculo",;	  		//Titulo SPA
					"Last Calc.",;			    //Titulo ENG
					"Dta Ult Calc do Custo Std",;//Descricao
					"Fcha Ult Calc Costo Est. ",;//Descricao SPA
					"Date Last Std Cost Calc  ",;//Descricao ENG
					"",;	 				  	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Moeda1;2=Moeda2;3=Moeda3;4=Moeda4;5=Moeda5",;//CBOX
					"1=Moneda1;2=Moneda2;3=Moneda3;4=Moneda4;5=Moneda5",;//CBOX SPA
					"1=Currency1;2=Currency2;3=Currency3;4=Currency4;5=Currency5",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME				
					
		//17 - AIE_MCUSTD
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"17",;						//Ordem
					"AIE_MCUSTD",;				//Campo
					"C",;						//Tipo
					1,;			 			   	//Tamanho
					0,;							//Decimal
					"Moeda C.Std",;				//Titulo
					"Moneda C.Est",;	  		//Titulo SPA
					"Std.Cost Cur",;			//Titulo ENG
					"Moeda do Custo Standard",;	//Descricao
					"Moneda del Costo Estandar",;//Descricao SPA
					"Standard Cost Currency",;	//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME									
					
		//18 - AIE_UCOM
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"18",;						//Ordem
					"AIE_UCOM",;				//Campo
					"D",;						//Tipo
					8,;			 			   	//Tamanho
					0,;							//Decimal
					"Ult. Compra",;				//Titulo
					"Ult. Compra",;	  			//Titulo SPA
					"Last Purch.",;				//Titulo ENG
					"Data da Ultima Compra",;	//Descricao
					"Fecha de Ultima Compra",;	//Descricao SPA
					"Last Purchase Date",;		//Descricao ENG
					"",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME									
					
		//19 - AIE_ESTSEG
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"19",;						//Ordem
					"AIE_ESTSEG",;				//Campo
					"N",;						//Tipo
					12,;		 			   	//Tamanho
					2,;							//Decimal
					"Seguranca",;				//Titulo
					"Seguridad",;	  			//Titulo SPA
					"Safety Inv.",;				//Titulo ENG
					"Estoque de Seguranca",;	//Descricao
					"Stock de Seguridad",; 		//Descricao SPA
					"Security Inventory",;		//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME

		//20 - AIE_ESTFOR
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"20",;						//Ordem
					"AIE_ESTFOR",;				//Campo
					"C",;						//Tipo
					3,;			 			   	//Tamanho
					0,;							//Decimal
					"Form.Est.Seg",;			//Titulo
					"For.Stc.Seg.",;  			//Titulo SPA
					"Secur. Form.",;			//Titulo ENG
					"Formula Estoque Seguranca",;//Descricao
					"Formula Stock Seguridad  ",;//Descricao SPA
					"Security Invent. Formula ",;//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME														
					
		//21 - AIE_FORPRZ
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"21",;						//Ordem
					"AIE_FORPRZ",;				//Campo
					"C",;						//Tipo
					3,;			 			   	//Tamanho
					0,;							//Decimal
					"Form. Prazo",;				//Titulo
					"Form. Plazo",;  			//Titulo SPA
					"Term Form.",;				//Titulo ENG
					"Formula Calculo do Prazo",;//Descricao
					"Formula Calculo del Plazo",;//Descricao SPA
					"Term Calculation formula",;//Descricao ENG
					"@!",;					   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME

		//22 - AIE_PE
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"22",;						//Ordem
					"AIE_PE",;					//Campo
					"N",;						//Tipo
					5,;			 			   	//Tamanho
					0,;							//Decimal
					"Entrega",;					//Titulo
					"Entrega",;		  			//Titulo SPA
					"Deliv.Term",;				//Titulo ENG
					"Prazo de Entrega",;		//Descricao
					"Plazo de Entrega",;		//Descricao SPA
					"Delivery Term",;			//Descricao ENG
					"@E 99999",;			   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//23 - AIE_TIPE
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"23",;						//Ordem
					"AIE_TIPE",;				//Campo
					"C",;						//Tipo
					1,;			 			   	//Tamanho
					0,;							//Decimal
					"Tipo Prazo",;				//Titulo
					"Tipo Plazo",;	  			//Titulo SPA
					"Type of Term",;			//Titulo ENG
					"Tipo Prazo entrega",;		//Descricao
					"Tipo Plazo Entrega",;		//Descricao SPA
					"Type of Deliv.Term(D/M/Y)",;//Descricao ENG
					"@!",;	  				   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"H=Horas;D=Dias;S=Semana;M=Mes;A=Ano",;//CBOX
					"H=Horas;D=Dias;S=Semana;M=Mes;A=Ano",;//CBOX SPA
					"H=Hours;D=Days;S=Week;M=Month;A=Year",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//24 - AIE_LE
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"24",;						//Ordem
					"AIE_LE",;					//Campo
					"N",;						//Tipo
					12,;		 			   	//Tamanho
					2,;							//Decimal
					"Lote Econom.",;			//Titulo
					"Lote Econom.",;  			//Titulo SPA
					"Economic Lot",;			//Titulo ENG
					"Lote Economico",;			//Descricao
					"Lote Economico",;			//Descricao SPA
					"Economic Lot",;			//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//25 - AIE_LM
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"25",;						//Ordem
					"AIE_LM",;					//Campo
					"N",;						//Tipo
					12,;		 			   	//Tamanho
					2,;							//Decimal
					"Lote Minimo",;				//Titulo
					"Lote Minimo",;  			//Titulo SPA
					"Minimum Lot",;				//Titulo ENG
					"Lote Minimo",;				//Descricao
					"Lote Minimo",;				//Descricao SPA
					"Minimum Lot",;				//Descricao ENG
					"@E 999,999,999.99",;	   	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//26 - AIE_TOLER
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"26",;						//Ordem
					"AIE_TOLER",;				//Campo
					"N",;						//Tipo
					3,;			 			   	//Tamanho
					0,;							//Decimal
					"Tolerancia",;				//Titulo
					"Tolerancia",;  			//Titulo SPA
					"Tolerance",;				//Titulo ENG
					"Tolerancia",;				//Descricao
					"Tolerancia",;				//Descricao SPA
					"Tolerance",;				//Descricao ENG
					"999",;	 				  	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//27 - AIE_CONINI
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"27",;						//Ordem
					"AIE_CONINI",;				//Campo
					"D",;						//Tipo
					8,;			 			   	//Tamanho
					0,;							//Decimal
					"Cons.Inicial",;			//Titulo
					"Cons.Inicial",;  			//Titulo SPA
					"Init.Consump",;			//Titulo ENG
					"Data do Consumo Inicial",; //Descricao
					"Fecha de Consumo Inicial",;//Descricao SPA
					"Initial Consumption Date",;//Descricao ENG
					"",;	 				  	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME					

		//28 - AIE_DATREF
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"28",;						//Ordem
					"AIE_DATREF",;				//Campo
					"D",;						//Tipo
					8,;			 			   	//Tamanho
					0,;							//Decimal
					"Dt. Referenc",;			//Titulo
					"Fch Referenc",;  			//Titulo SPA
					"Reference Dt",;			//Titulo ENG
					"Data referencia do Custo",;//Descricao
					"Fecha Referencia de Costo",;//Descricao SPA
					"Cost reference date",;		//Descricao ENG
					"",;	 				  	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
					
		//29 - AIE_EMAX
		Aadd(aSX3,{	"AIE",;						//Arquivo
					"29",;						//Ordem
					"AIE_EMAX",;				//Campo
					"N",;						//Tipo
					12,;		 			   	//Tamanho
					2,;							//Decimal
					"Estoq Maximo",;			//Titulo
					"Stock Maximo",;  			//Titulo SPA
					"Maxim. Stock",;			//Titulo ENG
					"Estoque Maximo",;			//Descricao
					"Stock Maximo",;			//Descricao SPA
					"Maximum Stock",;			//Descricao ENG
					"@E 999,999,999.99",;	  	//Picture
					"",;						//VALID
					cUsado,;					//USADO
					"",;						//RELACAO
					"",;						//F3
					1,;							//NIVEL
					cReserv,;					//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER			
					"N"})						//PYME
EndIf

If !lWizard
	ProcRegua(Len(aSX3))
Endif

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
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
			If !lWizard
				IncProc("Atualizando Dicionario de Dados...") //
			Endif
		Endif
	EndIf
Next i

//Corrige When do campo AL_APROV
If SX3->(dbSeek("AL_APROV"))
	If AllTrim(SX3->X3_WHEN) <> 'IIF(!INCLUI .AND. !Empty(M->AL_APROV),.F.,.T.)'
		RecLock("SX3",.F.)
		SX3->X3_WHEN  := 'IIF(!INCLUI .AND. !Empty(M->AL_APROV),.F.,.T.)'
		SX3->(MsUnlock())
	EndIf
Endif

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSIX ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSIX(lWizard)
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

Default lWizard := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aadd(aSIX,{"AIE",;   															//Indice
				"1",;                 												//Ordem
				"AIE_FILIAL+AIE_NUM",; 				 								//Chave
				"Nr. Calculo",;				            							//Descicao Port.
				"Nr. Calculo",;														//Descicao Spa.
				"Nr. Calculo",;														//Descicao Eng.
				"S",; 																//Proprietario
				"",;  																//F3
				"",;  																//NickName
				"S"}) 																//ShowPesq
				

				
If !lWizard
	ProcRegua(Len(aSIX))
Endif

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
		If !lWizard
			IncProc("Atualizando índices...")
		Endif
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSXB ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSXB()
Local cTexto := ""
Local cAlias := 'AIE'
DbSelectArea('SXB')
DbSetOrder(1)

If !DbSeek(cAlias)
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '1'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With 'DB'
	Replace XB_DESCRI	With 'Calc Nesc'
	Replace XB_CONTEM	With cAlias
	MsUnLock()
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '2'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '01'
	Replace XB_DESCRI	With 'Nr. Calculo'         
	MsUnLock()

	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '01'
	Replace XB_DESCRI	With 'Filial'
	Replace XB_CONTEM	With 'AIE_FILIAL'                                                                                                                                                                                                                                                
	MsUnLock()

	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '02'
	Replace XB_DESCRI	With 'Nr Calculo'
	Replace XB_CONTEM	With 'AIE_NUM'                                                                                                                                                                                                                                                
	MsUnLock()
	
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '03'
	Replace XB_DESCRI	With 'Filial Centr'
	Replace XB_CONTEM	With 'AIE_FILCEN'                                                                                                                                                                                                                                                
	MsUnLock()                           
	
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '04'
	Replace XB_DESCRI	With 'Filial Neces'
	Replace XB_CONTEM	With 'AIE_FILNEC'                                                                                                                                                                                                                                                
	MsUnLock()                           
	
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '05'
	Replace XB_DESCRI	With 'Descricao'
	Replace XB_CONTEM	With 'AIE_DESPRO'                                                                                                                                                                                                                                                
	MsUnLock()                  
	
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '4'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '06'
	Replace XB_DESCRI	With 'Dt. Proc.'
	Replace XB_CONTEM	With 'AIE_DTPROC'                                                                                                                                                                                                                                                
	MsUnLock()                           
	
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With cAlias
	Replace XB_TIPO		With '5'
	Replace XB_SEQ		With '01'
	Replace XB_CONTEM	With 'AIE_NUM'                                                                                                                                                                                                                                                
	MsUnLock()
	
EndIf


cTexto += "Consultas atualizadas  : "+cAlias+CHR(13)+CHR(10)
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
Static Function MyOpenSM0Ex(lWizard)

Local lOpen := .F. 
Local nLoop := 0
Local cTexto:= ""

Default lWizard := .F.

If Select("SM0") > 0
	SM0->(dbCloseArea())
Endif 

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
	If lWizard
		cTexto += "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	Else
		Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
	Endif 
EndIf                                 

Return( {lOpen,cTexto} )
