#INCLUDE "PROTHEUS.CH"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_USADO_USADOKEY "€€€€€€€€€€€€€€°"
#DEFINE X3_OBRIGATORIO "Á€"
#DEFINE X3_RESER "þÀ"
#DEFINE X3_RESERKEY "ƒ€"
#DEFINE X3_RESER_NUMERICO "øÇ"
#DEFINE X3_RES	"€€"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDSPED  ³ Autor ³Liber De Esteban       ³ Data ³13/08/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao do ambiente SIGAFIS para o SPED    ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao do SIGAFIS                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdSPED()

Local lProcessa
Local cMsg 				:= ""
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd			:= {}
PRIVATE aREOPEN	 		:= {}
PRIVATE oMainWnd
PRIVATE lImpSped		:= .F.
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.
PRIVATE nTamDoc 	 	:= 9
PRIVATE nTamProd 		:= 15
PRIVATE nTamCli  		:= 6
PRIVATE nTamLoja 		:= 2
PRIVATE aArqTmp			:= {}

Set Dele On

lProcessa 	:= MsgYesNo("Caso utilize Gestão de Empresa deve executar o compatibilizador UPDSIGAFIS! Deseja executar assim mesmo?", "Atenção")

IIF(lProcessa, lProcessa 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario para o SPED Fiscal? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção"),.F.)

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario - SPED Fiscal"

ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lProcessa,(Processa({|lEnd| SPEDProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) ,If(lOpen,Final("Atualizacao concluida!"),oMainWnd:End())),oMainWnd:End())

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDProc  ³ Autor ³Liber de Esteban       ³ Data ³13/08/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao do SIGAFIS                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDProc(lEnd,lOpen)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo   := "DM"
Local nRecno    := 0
Local nI        := 0
Local aRecnoSM0 := {}     
Local aRecnoOK	:= {}
Local nX		:= 0
Local cDirFiles	:= Space(120)

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

If MyOpenSm0Ex()

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		//Adiciona todas as empresas num array
		If (nPos := aScan (aRecnoSM0, {|aX| aX[3]==SM0->M0_CODIGO})) == 0
			Aadd(aRecnoSM0,{.F.,SM0->(RECNO()),SM0->M0_CODIGO,SM0->M0_NOME})
		EndIf
		dbSkip()
	EndDo
	
	If lOpen
	
		//Empresas selecionadas pelo usuario para atualizacao
		aRecnoOK := SpedEmps(aRecnoSM0)
		
		If len(aRecnoOK) > 0
		
			For nI := 1 To Len(aRecnoOK)
				SM0->(dbGoto(aRecnoOK[nI]))
				RpcSetType(3)
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
				
				nTamDoc  := TAMSX3("F3_NFISCAL")[1]
				nTamProd := TAMSX3("B1_COD")[1]
				nTamCli  := TAMSX3("A1_COD")[1]
				nTamLoja := TAMSX3("A1_LOJA")[1]
				
				cTexto += CHR(13)+CHR(10)+Replicate("-",128)+CHR(13)+CHR(10)
				cTexto += "Empresa : "+SM0->M0_CODIGO+ " - " +SM0->M0_NOME+CHR(13)+CHR(10)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de arquivos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Arquivos...")
				cTexto += SPEDAtuSX2()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Dicionario de Dados...")
				cTexto += SPEDAtuSX3()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza indices                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando indices...")
				cTexto += SPEDAtuSIX()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza tabelas genericas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Tabelas Genericas...")
				cTexto += SPEDAtuSX5()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os parametros.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Parametros...")
				cTexto += SPEDAtuSX6()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza as triggers          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Gatilhos...")
				cTexto += SPEDAtuSX7()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza as consultas padroes ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc("Analisando Consultas Padroes...")
				cTexto += SPEDAtuSXB()	
	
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
		Else
			lOpen := .F.
			cTexto += CHR(13)+CHR(10)+"Nenhuma empresa foi selecionada para a atualização"
		EndIf
		
		If lOpen
			
			cTexto := "Log da atualizacao "+cTexto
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

If lImpSped
	
	cMsg	:=	"Deseja efetuar a importação das informações cadastrais do Sped-Fiscal ? Estas informações são necessárias "
	cMsg	+=	"para criar um ambiente conforme requisitos da legislação de que trata o Sped-Fiscal."
	
	If MsgYesNo(cMsg, "Atenção")
		RpcClearEnv()
		DlgImpLan(AllTrim(@cDirFiles))
		ImpSPEDFis(.T.,.F.,(AllTrim(cDirFiles)))
	EndIf
	
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

Return( lOpen )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Mary C. Hergert     º Data ³  10/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))

Return cProxOrdem
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SpedEmps ³Autor  ³Liber De Esteban    ³ Data ³  13/08/08   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Apresenta uma tela para o usuario selecionar as empresas    ³±±
±±³          ³que deverao sofrer a atualizacao de dicionario para o SPED  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com as empresas selecionadas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Array com todas as empresas do SIGAMAT                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDSPED                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SpedEmps(aRecnoSM0)

Local oDlgSel
Local oLbEmp
Local oBtnAll
Local oBtnInv
Local oOk      	:= LoadBitmap( GetResources(), "LBOK" )
Local oNo      	:= LoadBitmap( GetResources(), "LBNO" )
Local aRecnoOK	:= {}
Local nI		:= 0
Local lOk		:= .F.

If len(aRecnoSM0) > 0
	DEFINE MSDIALOG oDlgSel TITLE "Selecione as Empresas para as quais deseja efetuar a atualização" FROM 0,0 TO 250,450 PIXEL OF oMainWnd
	
	@ .3,.4 LISTBOX oLbEmp FIELDS HEADER "", "Empresa","Nome";
	COLSIZES 15,30,90;
	SIZE 220,100 OF oDlgSel ;
	ON DBLCLICK (MarcaEmp(@aRecnoSM0, oLbEmp:nAt), oLbEmp:Refresh())
	
	oLbEmp:SetArray(aRecnoSM0)
	oLbEmp:bLine   := { || { Iif(aRecnoSM0[oLbEmp:nAt,1],oOk,oNo), aRecnoSM0[oLbEmp:nAt,3], aRecnoSM0[oLbEmp:nAt,4] } }
	
	@ 109,005	BUTTON oBtnAll PROMPT "Marca Todas" SIZE 40,11 PIXEL ACTION(MarcaTodos(@aRecnoSM0),oLbEmp:Refresh())
	@ 109,048	BUTTON oBtnInv PROMPT "Inverter Seleção" SIZE 45,11 PIXEL ACTION(Inv_Selecao(@aRecnoSM0),oLbEmp:Refresh())
	DEFINE SBUTTON FROM 109,160  TYPE 1 ACTION (oDlgSel:End(),lOk := .T.) ENABLE OF oDlgSel
	DEFINE SBUTTON FROM 109,190  TYPE 2 ACTION oDlgSel:End() ENABLE OF oDlgSel
	
	ACTIVATE DIALOG oDlgSel CENTERED
Else
	MsgInfo("Não possivel carregar arquivo de empresas","Atenção")
EndIf

If lOk
	For nI := 1 To Len(aRecnoSM0)
		If aRecnoSM0[nI][1]
			SM0->(dbGoto(aRecnoSM0[nI][2]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf
			Aadd(aRecnoOK,aRecnoSM0[nI][2])
		EndIf
	Next nI
EndIf

Return aRecnoOK
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ MarcaEmp  ºAutor ³Liber De Esteban    º Data ³  18/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Selecao de Empres no listBOX para atualização               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPDSPED                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MarcaEmp(aRecnoSM0, nLin)

If aRecnoSM0[nLin, 1]
	aRecnoSM0[nLin, 1] := .F.
Else
	aRecnoSM0[nLin, 1] := .T.
Endif

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³MarcaTodos ºAutor ³Liber De Esteban    º Data ³  18/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marcar todas as linhas de um listbox.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPDSPED                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MarcaTodos(aRecnoSM0)
Local nX	:=	0

for nX:=1 to Len(aRecnoSM0)
	aRecnoSM0[nX][1] := .T.
Next

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Inv_SelecaoºAutor ³Liber De Esteban    º Data ³  18/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inverter a selecao das linhas de um listbox.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPDSPED                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Inv_Selecao(aRecnoSM0)
Local nX	:=	0

For nX:=1 to Len(aRecnoSM0)
	aRecnoSM0[nX][1] := !aRecnoSM0[nX][1]
Next

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSX2³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

dbSelectArea("SX2")
dbSetOrder(1)

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO"}

//CC4 - Classifica energia/comunicação
AADD(aSX2,{"CC4","","","Classifica energia/comunicação","Classifica energia/comunicação","Classifica energia/comunicação",0,"C","","",""})

//CC5 - Classes de consumo
AADD(aSX2,{"CC5","","","Classes de consumo","Classes de consumo","Classes de consumo",0,"C","","",""})

//CC6 - Ajustes da Apuração de ICMS
AADD(aSX2,{"CC6","","","Ajustes da Apuração de ICMS","Ajustes da Apuração de ICMS","Ajustes da Apuração de ICMS",0,"E","","",""})

//CC7 - Amarração TES X Ajuste ICMS
AADD(aSX2,{"CC7","","","Amarração TES X Ajuste ICMS","Amarração TES X Ajuste ICMS","Amarração TES X Ajuste ICMS",0,"E","","",""})

//CC8 - Cadastro de Ajustes ICMS
AADD(aSX2,{"CC8","","","Cadastro de Ajustes","Cadastro de Ajustes","Cadastro de Ajustes",0,"C","","","CC8_FILIAL+CC8_UF+CC8_CODIGO"})

//CCK - Cadastro de Ajustes IPI
AADD(aSX2,{"CCK","","","Cadastro Ajustes IPI","Cadastro Ajustes IPI","Cadastro Ajustes IPI",0,"C","","","CCK_FILIAL+CCK_CODAJU"})

//CC9 - Reflexo na Apuração de ICMS
AADD(aSX2,{"CC9","","","Reflexo na Apuração de ICMS","Reflexo na Apuração de ICMS","Reflexo na Apuração de ICMS",0,"C","","",""})

//CCA - Tipo de Apuração de ICMS
AADD(aSX2,{"CCA","","","Tipo de Apuração de ICMS","Tipo de Apuração de ICMS","Tipo de Apuração de ICMS",0,"C","","",""})

//CCB - Responsabilidade do ICMS
AADD(aSX2,{"CCB","","","Responsabilidade do ICMS","Responsabilidade do ICMS","Responsabilidade do ICMS",0,"C","","",""})

//CCC - Influência no recolhimento
AADD(aSX2,{"CCC","","","Influência no recolhimento","Influência no recolhimento","Influência no recolhimento",0,"C","","",""})

//CCD - Origem da tributação
AADD(aSX2,{"CCD","","","Origem da tributação","Origem da tributação","Origem da tributação",0,"C","","",""})

//CCE - Informações complementares
AADD(aSX2,{"CCE","","","Informações complementares","Informações complementares","Informações complementares",0,"E","","",""})

//CCF - Processos referenciados
AADD(aSX2,{"CCF","","","Processos referenciados","Processos referenciados","Processos referenciados",0,"E","","",""})

//CCH - Países do Banco Central
AADD(aSX2,{"CCH","","","Países do Banco Central","Países do Banco Central","Países do Banco Central",0,"C","","",""})

//CD3 - Complemento de gás canalizado
AADD(aSX2,{"CD3","","","Complemento de gás canalizado","Complemento de gás canalizado","Complemento de gás canalizado",0,"E","","",""})

//CD4 - Complemento de água canalizada
AADD(aSX2,{"CD4","","","Complemento de água canalizada","Complemento de água canalizada","Complemento de água canalizada",0,"E","","",""})

//CD5 - Complemento de importação
AADD(aSX2,{"CD5","","","Complemento de importação","Complemento de importação","Complemento de importação",0,"E","","",""})

//CD6 - Complemento de combustíveis
AADD(aSX2,{"CD6","","","Complemento de combustíveis","Complemento de combustíveis","Complemento de combustíveis",0,"E","","",""})

//CD7 - Complemento de medicamentos
AADD(aSX2,{"CD7","","","Complemento de medicamentos","Complemento de medicamentos","Complemento de medicamentos",0,"E","","",""})

//CD8 - Complemento de armas de fogo
AADD(aSX2,{"CD8","","","Complemento de armas de fogo","Complemento de armas de fogo","Complemento de armas de fogo",0,"E","","",""})

//CD9 - Complemento veículo automotor
AADD(aSX2,{"CD9","","","Complemento veículo automotor","Complemento veículo automotor","Complemento veículo automotor",0,"E","","",""})

//CDA - Lançamentos documento fiscal
AADD(aSX2,{"CDA","","","Lançamentos documento fiscal","Lançamentos documento fiscal","Lançamentos documento fiscal",0,"E","","",""})

//CDB - Log dos complementos de NF
AADD(aSX2,{"CDB","","","Log dos complementos de NF","Log dos complementos de NF","Log dos complementos de NF",0,"E","","",""})

//CDC - Guias recolhimento referenc.
AADD(aSX2,{"CDC","","","Guias recolhimento referenc.","Guias recolhimento referenc.","Guias recolhimento referenc.",0,"E","","",""})

//CDD - Documentos referenciados
AADD(aSX2,{"CDD","","","Documentos referenciados","Documentos referenciados","Documentos referenciados",0,"E","","",""})

//CDE - Cupom fiscal referenciado
AADD(aSX2,{"CDE","","","Cupom fiscal referenciado","Cupom fiscal referenciado","Cupom fiscal referenciado",0,"E","","",""})

//CDF - Locais referenciados
AADD(aSX2,{"CDF","","","Locais referenciados","Locais referenciados","Locais referenciados",0,"E","","",""})

//CDG - Processos refer. no documento
AADD(aSX2,{"CDG","","","Processos refer. no documento","Processos refer. no documento","Processos refer. no documento",0,"E","","",""})

//CDH - Apuracoes de ICMS
AADD(aSX2,{"CDH","","","Apuracoes de ICMS","Apuracoes de ICMS","Apuracoes de ICMS",0,"E","","","CDH_FILIAL+CDH_TIPOIP+CDH_TIPOPR+CDH_PERIOD+DTOS(CDH_DTINI)+CDH_LIVRO+CDH_SEQUEN+CDH_LINHA+CDH_SUBITE+CDH_CODLAN"})

//CDL - Complemento de Exportação
AADD(aSX2,{"CDL","","","Complemento de Exportação","Complemento de Exportação","Complemento de Exportação",0,"E","","","CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR"})

//CDR - Complemento Cabeçalho Alfavea
AADD(aSX2,{"CDR","","","Complemento Cabeçalho ANFAVEA","Complemento Cabeçalho ANFAVEA","Complemento Cabeçalho ANFAVEA",0,"E","","","CDR_FILIAL+CDR_TPMOV+CDR_DOC+CDR_SERIE+CDR_CLIFOR+CDR_LOJA"})

//CDS - Complemento Alfavea
AADD(aSX2,{"CDS","","","Complemento Itens ANFAVEA","Complemento Itens ANFAVEA","Complemento Itens ANFAVEA",0,"E","","","CDS_FILIAL+CDS_TPMOV+CDS_SERIE+CDS_DOC+CDS_CLIFOR+CDS_LOJA+CDS_ITEM+CDS_PRODUT"})

//SFU - Informacao complementar NFCEE            ³
AADD(aSX2,{"SFU","","","Informacao Compl. NFCEE","Informacion Compl. FCEE","NFCEE Suppl. Info",0,"E","","",""})

//SFX - Informacao complementar NFSC/NTSC/NTST   ³
AADD(aSX2,{"SFX","","","Inf. Compl. NFSC, NTSC e NTST","Inf. Compl. NFSC, NTSC e NTST","NFSC, NTSC e NTST Suppl. Inf.",0,"E","","",""})

//AIF - Historico alteracoes Cli/For  ³
AADD(aSX2,{"AIF","","","Historico alteracoes Cli/For","Hist. modificaciones Cli/Prov","Historical changes Cust./Sup.",0,"E","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDN - Relacionamento Cod Servico               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CDN","","","Relacionamento Cod. Serviço","Relacionamento Cod. Serviço","Relacionamento Cod. Serviço",0,"C","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDO - Ajustes manuais de apuracao              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CDO","","","Ajustes manuais de Apuracao","Ajustes manuais de Apuracao","Ajustes manuais de Apuracao",0,"C","","",""})


//CDP - Apuracoes de IPI
AADD(aSX2,{"CDP","","","Apuracoes de IPI","Apuracoes de IPI","Apuracoes de IPI",0,"E","","","CDP_FILIAL+CDP_TIPOIP+CDP_TIPOPR+CDP_PERIOD+DTOS(CDP_DTINI)+CDP_LIVRO+CDP_SEQUEN+CDP_LINHA+CDP_SEQLIN+CDP_CODLAN"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteração da chave unica da tabela CD5.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("CD5")
If SX2->(dbSeek("CD5"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> 'CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP+STR(CD5_ALPIS,5,2)+STR(CD5_ALCOF,5,2)'
		RecLock("SX2",.F.)
		X2_UNICO := 'CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP+STR(CD5_ALPIS,5,2)+STR(CD5_ALCOF,5,2)'
		MsUnLock()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao da chave unica da CDL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek("CDL")
If SX2->(dbSeek("CDL"))
	If Empty(X2_UNICO) .Or. Alltrim(X2_UNICO) <> "CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR"
		RecLock("SX2",.F.)
		X2_UNICO := "CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR"
		MsUnLock()   
		AADD(aArqUpd,"CDL")
	EndIf
EndIf

ProcRegua(Len(aSX2))

dbSeek("AF8")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			If !(aSX2[i,1]$cAlias)
				If lSx2
					cAlias += " / "
				EndIf
				cAlias += aSX2[i,1]
			EndIf
			lSX2	:= .T.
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
			IncProc("Atualizando Dicionario de Arquivos...")
		EndIf
	EndIf
Next i

If !Empty(cAlias)
	cTexto := "Foram criadas as tabelas: " + cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSIX³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{"CC4","1",;
	"CC4_FILIAL+CC4_GRUPO+CC4_COD",;
	"Grupo + Codigo","Grupo + Codigo","Grupo + Codigo",;
	"S","","","S"})
	
Aadd(aSIX,{"CC5","1",;
	"CC5_FILIAL+CC5_TIPO+CC5_CODIGO",;
	"Tp. Classe + Cod.Clas.Con","Tp. Classe + Cod.Clas.Con","Tp. Classe + Cod.Clas.Con",;
	"S","","","S"})

Aadd(aSIX,{"CC6","1",;
	"CC6_FILIAL+CC6_CODLAN",;
	"Cod. Lanc.","Cod. Lanc.","Cod. Lanc.",;
	"S","","","S"})

Aadd(aSIX,{"CC7","1",;
	"CC7_FILIAL+CC7_TES+CC7_SEQ+CC7_CODLAN",;
	"Codigo TES + Seq. Lanc. + Cod Lanc",;
	"Codigo TES + Seq. Lanc. + Cod Lanc",;
	"Codigo TES + Seq. Lanc. + Cod Lanc",;
	"S","","","S"})

Aadd(aSIX,{"CC8","1",;
	"CC8_FILIAL+CC8_UF+CC8_CODIGO",;
	"Uf+Codigo","Uf+Codigo","Uf+Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CC9","1",;
	"CC9_FILIAL+CC9_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})
	
Aadd(aSIX,{"CCA","1",;
	"CCA_FILIAL+CCA_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CCB","1",;
	"CCB_FILIAL+CCB_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CCC","1",;
	"CCC_FILIAL+CCC_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})
	
Aadd(aSIX,{"CCD","1",;
	"CCD_FILIAL+CCD_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CCE","1",;
	"CCE_FILIAL+CCE_COD",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CCF","1",;
	"CCF_FILIAL+CCF_NUMERO+CCF_TIPO",;
	"Numero + Tp.Processo","Numero + Tp.Processo","Numero + Tp.Processo",;
	"S","","","S"})
	
Aadd(aSIX,{"CCH","1",;
	"CCH_FILIAL+CCH_CODIGO",;
	"Codigo","Codigo","Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CCH","2",;
	"CCH_FILIAL+CCH_PAIS",;
	"Pais","Pais","Pais",;
	"S","","","S"})
	
Aadd(aSIX,{"CD3","1",;
	"CD3_FILIAL+CD3_TPMOV+CD3_SERIE+CD3_DOC+CD3_CLIFOR+CD3_LOJA+CD3_ITEM+CD3_COD",;
	"Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo loja + Num. ite",;
	"Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo loja + Num. ite",;
	"Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo loja + Num. ite",;
	"S","","","S"})

Aadd(aSIX,{"CD3","2",;
	"CD3_FILIAL+CD3_ESPEC+CD3_TPMOV+CD3_SERIE+CD3_DOC+CD3_CLIFOR+CD3_LOJA+CD3_ITEM+CD3_COD",;
	"Especie NF + Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo",;
	"Especie NF + Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo",;
	"Especie NF + Tipo movimen + Serie NF + Numero NF + Cli/For + Codigo",;
	"S","","","S"})

Aadd(aSIX,{"CD3","3",;
	"CD3_FILIAL+CD3_TPCLAS+CD3_CLASCO",;
	"Tp. Class. + Classe Cons.","Tp. Class. + Classe Cons.","Tp. Class. + Classe Cons.",;
	"S","","","S"})
	
Aadd(aSIX,{"CD4","1",;
	"CD4_FILIAL+CD4_TPMOV+CD4_SERIE+CD4_DOC+CD4_CLIFOR+CD4_LOJA+CD4_ITEM+CD4_COD",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Codigo Loja + Num.Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Codigo Loja + Num.Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Codigo Loja + Num.Item",;
	"S","","","S"})

Aadd(aSIX,{"CD4","2",;
	"CD4_FILIAL+CD4_TPMOV+CD4_ESPEC+CD4_SERIE+CD4_DOC+CD4_CLIFOR+CD4_LOJA+CD4_ITEM+CD4_COD",;
	"Tipo Movim. + Especie NF + Serie NF + Numero NF + Cli/For + Loja",;
	"Tipo Movim. + Especie NF + Serie NF + Numero NF + Cli/For + Loja",;
	"Tipo Movim. + Especie NF + Serie NF + Numero NF + Cli/For + Loja",;
	"S","","","S"})
	
Aadd(aSIX,{"CD4","3",;
	"CD4_FILIAL+CD4_TPCLAS+CD4_CLASCO",;
	"Tp. Class. + Classe Cons.","Tp. Class. + Classe Cons.","Tp. Class. + Classe Cons.",;
	"S","","","S"})
	
Aadd(aSIX,{"CD5","1",;
	"CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP",;
	"Numero NF + Srrie NF + Fornecedor + Codigo loja + Doc.Imp.",;
	"Numero NF + Serie NF + Fornecedor + Codigo loja + Doc.Imp.",;
	"Numero NF + Serie NF + Fornecedor + Codigo loja + Doc.Imp.",;
	"S","","","S"})

Aadd(aSIX,{"CD5","2",;
	"CD5_FILIAL+CD5_DOCIMP",;
	"Doc. Imp.","Doc. Imp.","Doc. Imp.",;
	"S","","","S"})

Aadd(aSIX,{"CD5","3",;
	"CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_DOCIMP+Str(CD5_ALPIS,5,2)+Str(CD5_ALCOF,5,2)",;
	"Numero NF + Srrie NF + Fornecedor + Codigo loja + Doc.Imp. + Alq Pis + Alq Cof",;
	"Numero NF + Serie NF + Fornecedor + Codigo loja + Doc.Imp. + Alq Pis + Alq Cof",;
	"Numero NF + Serie NF + Fornecedor + Codigo loja + Doc.Imp. + Alq Pis + Alq Cof",;
	"S","","","S"})
Aadd(aSIX,{"CD6","1",;
	"CD6_FILIAL+CD6_TPMOV+CD6_SERIE+CD6_DOC+CD6_CLIFOR+CD6_LOJA+CD6_ITEM+CD6_COD",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"S","","","S"})

Aadd(aSIX,{"CD7","1",;
	"CD7_FILIAL+CD7_TPMOV+CD7_SERIE+CD7_DOC+CD7_CLIFOR+CD7_LOJA+CD7_ITEM+CD7_COD",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"S","","","S"})

Aadd(aSIX,{"CD8","1",;
	"CD8_FILIAL+CD8_TPMOV+CD8_SERIE+CD8_DOC+CD8_CLIFOR+CD8_LOJA+CD8_ITEM+CD8_COD",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"S","","","S"})
	
Aadd(aSIX,{"CD9","1",;
	"CD9_FILIAL+CD9_TPMOV+CD9_SERIE+CD9_DOC+CD9_CLIFOR+CD9_LOJA+CD9_ITEM+CD9_COD",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"Tipo Movim. + Serie NF + Numero NF + Cli/For + Loja + Num. Item",;
	"S","","","S"})
	
Aadd(aSIX,{"CDA","1",;
	"CDA_FILIAL+CDA_TPMOVI+CDA_ESPECI+CDA_FORMUL+CDA_NUMERO+CDA_SERIE+CDA_CLIFOR+CDA_LOJA+CDA_NUMITE+CDA_SEQ+CDA_CODLAN+CDA_CALPRO",;
	"Tp.Mov.+Especie+Formul+Doc+Serie+Cli/For+Loja+Ite.+Seq.+CodLan+CalPro",;
	"Tp.Mov.+Especie+Formul+Doc+Serie+Cli/For+Loja+Ite.+Seq.+CodLan+CalPro",;
	"Tp.Mov.+Especie+Formul+Doc+Serie+Cli/For+Loja+Ite.+Seq.+CodLan+CalPro",;
	"S","","","S"})

Aadd(aSIX,{"CDB","1",;
	"CDB_FILIAL+CDB_TPMOV+CDB_DOC+CDB_SERIE+CDB_CLIFOR+CDB_LOJA+CDB_ITEM+CDB_COD+CDB_COMPL",;
	"Tp.Mov. + Documento + Serie + Clie/For + Loja + Item + Cod.Prod.",;
	"Tp.Mov. + Documento + Serie + Clie/For + Loja + Item + Cod.Prod.",;
	"Tp.Mov. + Documento + Serie + Clie/For + Loja + Item + Cod.Prod.",;
	"S","","","S"})

Aadd(aSIX,{"CDC","1",;
	"CDC_FILIAL+CDC_TPMOV+CDC_DOC+CDC_SERIE+CDC_CLIFOR+CDC_LOJA+CDC_GUIA+CDC_UF",;
	"Tp. movto. + NF + Serie + Cli/for + Serie + Numero guia + UF guia",;
	"Tp. movto. + NF + Serie + Cli/for + Serie + Numero guia + UF guia",;
	"Tp. movto. + NF + Serie + Cli/for + Serie + Numero guia + UF guia",;
	"S","","","S"})

Aadd(aSIX,{"CDC","2",;
	"CDC_FILIAL+CDC_GUIA+CDC_UF",;
	"Numero guia + UF guia",;
	"Numero guia + UF guia",;
	"Numero guia + UF guia",;
	"S","","","S"})
	
Aadd(aSIX,{"CDD","1",;
	"CDD_FILIAL+CDD_TPMOV+CDD_DOC+CDD_SERIE+CDD_CLIFOR+CDD_LOJA+CDD_DOCREF+CDD_SERREF+CDD_PARREF+CDD_LOJREF",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Docto.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Docto.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Docto.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"S","","","S"})
	
Aadd(aSIX,{"CDE","1",;
	"CDE_FILIAL+CDE_TPMOV+CDE_DOC+CDE_SERIE+CDE_CLIFOR+CDE_LOJA+CDE_CPREF+CDE_SERREF+CDE_PARREF+CDE_LOJREF",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Cupom.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Cupom.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"Tp.Mov.+NF+Serie+Cli/for+Loja+Cupom.Ref.+Serie Ref.+Part.Ref.+Loj.Ref.",;
	"S","","","S"})
	
Aadd(aSIX,{"CDF","1",;
	"CDF_FILIAL+CDF_TPMOV+CDF_DOC+CDF_SERIE+CDF_CLIFOR+CDF_LOJA+CDF_ENTREG+CDF_LOJENT",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Entrega + Loja entr.",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Entrega + Loja entr.",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Entrega + Loja entr.",;
	"S","","","S"})
	
Aadd(aSIX,{"CDG","1",;
	"CDG_FILIAL+CDG_TPMOV+CDG_DOC+CDG_SERIE+CDG_CLIFOR+CDG_LOJA+CDG_PROCES+CDG_TPPROC",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Num processo + Tp. Processo",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Num processo + Tp. Processo",;
	"Tp. Mov. + NF + Serie + Cli/for + Loja + Num processo + Tp. Processo",;
	"S","","","S"})

Aadd(aSIX,{"CDH","1",;
	"CDH_FILIAL+CDH_TIPOIP+CDH_TIPOPR+CDH_PERIOD+DTOS(CDH_DTINI)+CDH_LIVRO+CDH_SEQUEN+CDH_LINHA+CDH_SUBITE",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+SubItem",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+SubItem",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+SubItem",;
	"S","","","S"})
	
Aadd(aSIX,{"CDH","2",;
	"CDH_FILIAL+CDH_ESTGNR+CDH_GNRE",;
	"Estado GNRE + GNRE",;
	"Estado GNRE + GNRE",;
	"Estado GNRE + GNRE",;
	"S","","","S"})
	
Aadd(aSIX,{"CDH","3",;
	"CDH_FILIAL+CDH_PRETIT+CDH_NUMTIT+CDH_PARTIT+CDH_TPTIT+CDH_FORTIT+CDH_LOJTIT",;
	"Prefixo Tit + Titulo + Parcela + Tipo Titulo + Fornecedor + Loja",;
	"Prefixo Tit + Titulo + Parcela + Tipo Titulo + Fornecedor + Loja",;
	"Prefixo Tit + Titulo + Parcela + Tipo Titulo + Fornecedor + Loja",;
	"S","","","S"})

Aadd(aSIX,{"CDP","1",;
	"CDP_FILIAL+CDP_TIPOIP+CDP_TIPOPR+CDP_PERIOD+DTOS(CDP_DTINI)+CDP_LIVRO+CDP_SEQUEN+CDP_LINHA+CDP_SEQLIN",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+Seq Linha",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+Seq Linha",;
	"Tp.Imp.+Tp.Periodo+Periodo+Dt.Ini.+Nr.Livro+Seq+Linha+Seq Linha",;
	"S","","","S"})
	
Aadd(aSIX,{"CDL","1",;
	"CDL_FILIAL+CDL_DOC+CDL_SERIE+CDL_CLIENT+CDL_LOJA+CDL_NUMDE+CDL_DOCORI+CDL_SERORI+CDL_FORNEC+CDL_LOJFOR",;
	"Numero NF + Serie NF + Cliente + Loja + Num Dec + Doc Ori + Ser Ori + Fornec + Loja",;
	"Numero NF + Serie NF + Cliente + Loja + Num Dec + Doc Ori + Ser Ori + Fornec + Loja",;
	"Numero NF + Serie NF + Cliente + Loja + Num Dec + Doc Ori + Ser Ori + Fornec + Loja",;
	"S","","","S"})

Aadd(aSIX,{"CDR","1",;
	"CDR_FILIAL+CDR_TPMOV+CDR_DOC+CDR_SERIE+CDR_CLIFOR+CDR_LOJA",;
	"Tp Mov + Numero NF + Serie NF + Cliente + Loja",;
	"Tp Mov + Numero NF + Serie NF + Cliente + Loja",;
	"Tp Mov + Numero NF + Serie NF + Cliente + Loja",;
	"S","","","S"})

Aadd(aSIX,{"CDS","1",;
	"CDS_FILIAL+CDS_TPMOV+CDS_SERIE+CDS_DOC+CDS_CLIFOR+CDS_LOJA+CDS_ITEM+CDS_PRODUT",;
	"Tp Mov + Serie NF + Numero NF + Cliente + Loja + Item + Produto",;
	"Tp Mov + Serie NF + Numero NF + Cliente + Loja + Item + Produto",;
	"Tp Mov + Serie NF + Numero NF + Cliente + Loja + Item + Produto",;
	"S","","","S"})

Aadd(aSIX,{"SFU","1",;
	"FU_FILIAL+FU_TIPOMOV+FU_SERIE+FU_DOC+FU_CLIFOR+FU_LOJA+FU_ITEM+FU_COD",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"S","","","S"})
	
Aadd(aSIX,{"SFX","1",;
	"FX_FILIAL+FX_TIPOMOV+FX_SERIE+FX_DOC+FX_CLIFOR+FX_LOJA+FX_ITEM+FX_COD",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"Tipo Movimento + Serie NF + Numero NF + Cli/For + Loja + Item + Cod",;
	"S","","","S"})

Aadd(aSIX,{"AIF","1",;
	"AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODIGO+AIF_LOJA+DTOS(AIF_DATA)",;
	"Filial+Fil.da Tabela+Alias da Tabela+Cli/For+Loja Cli/For+Dt alteracao",;
	"Sucursal+Sucur.de la Tabla+Alias+Cli/Prov+Loja Cli/Prov+Fecha de modif.",;
	"Branch+Branch Tab.+Alias+Cust./Sup.+Unit Code+Date of the alteration",;
	"S","","","S"})

Aadd(aSIX,{"AIF","2",;
	"AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_CODPRO+DTOS(AIF_DATA)",;
	"Filial+Fil.da Tabela+Alias da Tabela+Cod.Prod.+Dt alteracao",;
	"Sucursal+Sucur.de la Tabla+Alias+Cod.Prod.+Fecha de modif.",;
	"Branch+Branch Tab.+Alias+Product Code+Date of the alteration",;
	"S","","","S"})

Aadd(aSIX,{"AIF","3",;
	"AIF_FILIAL+AIF_FILTAB+AIF_TABELA+AIF_TRANSP+DTOS(AIF_DATA)",;
	"Filial+Fil.da Tabela+Alias da Tabela+Cod.Transp.+Dt alteracao",;
	"Sucursal+Sucur.de la Tabla+Alias+Cod.Transp.+Fecha de modif.",;
	"Branch+Branch Tab.+Alias+Carrier Code+Date of the alteration",;
	"S","","","S"})

Aadd(aSIX,{"CDN",;
	"1",;
	"CDN_FILIAL+CDN_CODISS",;
	"Cod.Serviço",;
	"Cod.Serviço",;
	"Cod.Serviço",;
	"S",;
	"",;
	"",;
	"S"})
	
Aadd(aSIX,{"CDN",;
	"2",;
	"CDN_FILIAL+CDN_CODLST",;
	"Cod.Serviço LC 116/03",;
	"Cod.Serviço LC 116/03",;
	"Cod.Serviço LC 116/03",;
	"S",;
	"",;
	"",;
	"S"})
	
Aadd(aSIX,{"CDO",;
	"1",;
	"CDO_FILIAL+CDO_CODAJU",;
	"Cod.Ajuste",;
	"Cod.Ajuste",;
	"Cod.Ajuste",;
	"S",;
	"",;
	"",;
	"S"})	

Aadd(aSIX,{"CCK",;
	"1",;
	"CCK_FILIAL+CCK_CODAJU",;
	"Cod.Ajuste",;
	"Cod.Ajuste",;
	"Cod.Ajuste",;
	"S",;
	"",;
	"",;
	"S"})	

ProcRegua(Len(aSIX))

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If MsSeek(aSIX[i,1]+aSIX[i,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[i,1]				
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
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			If !MsSeek(aSIX[i,1]+aSIX[i,2])
				RecLock("SIX",.T.)
			Else
				RecLock("SIX",.F.)
			EndIf
			aAdd(aArqUpd,aSIX[i,1])
			If !(aSIX[i,1]+"-"+aSIX[i,2]$cAlias)
				If lSix
					cAlias += " / "
				EndIf
				cAlias += aSIX[i,1]+"-"+aSIX[i,2]
			EndIf
			lSix := .T.
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados: "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSX3³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSX3()

Local aSX3   	:= {}
Local aPHelpPor	:= {}
Local aPHelpEng	:= {}
Local aPHelpSpa	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local lLock		:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cOrdem 	:= ""

//Estrutura para gravacao dos itens no SX3
Local aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
		"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
		"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGATORIO","X3_VLDUSER",;
		"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

	
//Funcao de revisao/criacao das tabelas de lancamento de apuração de ICMS
RevTabLanc(@aSX3,@cAlias,@cTexto)

IncProc("Analisando Dicionario de Dados...")

dbSelectArea("SX3")
dbSetOrder(2)     

If dbSeek("FU_CLASSIF") .And. Alltrim(SX3->X3_VALID)=='ExistCpo("CC4,GDFieldGet("FU_GRPCLAS")+M->FU_CLASSIF)'
	RecLock("SX3",.F.)
	SX3->X3_VALID 	:= 'ExistCpo("CC4",GDFieldGet("FU_GRPCLAS")+M->FU_CLASSIF)'
	MsUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CC4 - Classifica energia/comunicação  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CC4","","CC4_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC4_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC4","","CC4_GRUPO","C",2,0,"Grupo","Grupo","Grupo",;
		"Grupo de classificação","Grupo de classificação","Grupo de classificação",;
		"@!",'Pertence("123456789A")',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"1=Assinatura;2=Habilitacao;3=Medido;4=Pre Pago;5=Outros;6=Energia;7=Equipamento;8=Cobranca;9=Deducao;A=Nao medido",;
		"1=Assinatura;2=Habilitacao;3=Medido;4=Pre Pago;5=Outros;6=Energia;7=Equipamento;8=Cobranca;9=Deducao;A=Nao medido",;
		"1=Assinatura;2=Habilitacao;3=Medido;4=Pre Pago;5=Outros;6=Energia;7=Equipamento;8=Cobranca;9=Deducao;A=Nao medido",;
		"","","","",""})

aPHelpPor := {"Grupo de Classificação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC4_GRUPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC4","","CC4_COD","C",02,0,"Codigo","Codigo","Codigo",;
		"Codigo da classificação","Codigo da classificação","Codigo da classificação",;
		"@!",'ExistChav("CC4",M->CC4_GRUPO+M->CC4_COD,1)',;
		X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"","","","","","","",""})

aPHelpPor := {"Código de classificação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC4_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC4","","CC4_NOME","C",100,0,"Descrição","Descrição","Descrição",;
		"Descrição Classificação","Descrição Classificação","Descrição Classificação",;
		"@!",'',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"","","","","","","",""})

aPHelpPor := {"Código de classificação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC4_NOME",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CC5 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CC5","","CC5_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC5_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC5","","CC5_TIPO","C",1,0,"Tp.Classe","Tp.Classe","Tp.Classe",;
		"Tipo de classe de consumo","Tipo de classe de consumo","Tipo de classe de consumo",;
		"99",'Pertence(" 12349")',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"1=Agua canalizada;2=Gas Canalizado;3=Comunicação/Telecomunicação;4=Energia Eletrica;9=Outros",;
		"1=Agua canalizada;2=Gas Canalizado;3=Comunicação/Telecomunicação;4=Energia Eletrica;9=Outros",;
		"1=Agua canalizada;2=Gas Canalizado;3=Comunicação/Telecomunicação;4=Energia Eletrica;9=Outros",;
		"","","","",""})

aPHelpPor := {"Tipo de classe de consumo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC5_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC5","","CC5_CODIGO","C",2,0,"Cod.Classe","Cod.Classe","Cod.Classe",;
		"Codigo classe de consumo","Codigo classe de consumo","Codigo classe de consumo",;
		"99",'ExistChav("CC5",M->CC5_TIPO+M->CC5_CODIGO,1)',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"","","","","","","",""})

aPHelpPor := {"Codigo da classe de consumo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC5_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CC5","","CC5_DESCRI","C",100,0,"Descrição","Descrição","Descrição",;
		"Descrição classe consumo","Descrição classe consumo","Descrição classe consumo",;
		"@!",'',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"","","","","","","",""})

aPHelpPor := {"Descrição classe consumo"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCC5_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CCE -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CCE","","CCE_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCE_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCE","","CCE_COD","C",6,0,"Codigo","Codigo","Codigo",;
		"Codigo da informação","Codigo da informação","Codigo da informação",;
		"@!",'EXISTCHAV("CCE")',;
		X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"","","","","","","",""})

aPHelpPor := {"Código da Origem de tributação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCE_COD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCE","","CCE_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
		"Descrição da informação","Descrição da informação","Descrição da informação",;
		"@!",'',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"","","","","","","",""})

aPHelpPor := {"Decrição da informação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCE_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CCF -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CCF","","CCF_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCF_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCF","","CCF_TIPO","C",1,0,"Tp.Processo","Tp.Processo","Tp.Processo",;
		"Tipo de ajuste","Tipo de ajuste","Tipo de ajuste",;
		"9",'Pertence(" 01239")',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"0=Sefaz;1=Justiça Federal;2=Justiça Estadual;3=Secex/SRF;9=Outros",;
		"0=Sefaz;1=Justiça Federal;2=Justiça Estadual;3=Secex/SRF;9=Outros",;
		"0=Sefaz;1=Justiça Federal;2=Justiça Estadual;3=Secex/SRF;9=Outros",;
		"","","","",""})

aPHelpPor := {"Selecione o tipo de ajustes"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCF_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCF","","CCF_NUMERO","C",10,0,"Numero","Numero","Numero",;
		"Numero do processo","Numero do processo","Numero do processo",;
		"@!",'ExistChav("CCF",M->CCF_NUMERO+M->CCF_TIPO)',;
		X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"","","","","","","",""})

aPHelpPor := {"Numero do processo referenciado"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCF_NUMERO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CCH -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CCH","","CCH_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCH_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCH","","CCH_CODIGO","C",6,0,"Codigo","Codigo","Codigo",;
		"Codigo do Pais","Codigo do Pais","Codigo do Pais",;
		"9999","",;
		X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"","","","","","","",""})

aPHelpPor :=	{"Código do Pais, segundo tabela do     ",;
				"Banco central do Brasil                "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCH_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCH","","CCH_PAIS","C",50,0,"Pais","Pais","Pais",;
		"Nome do Pais","Nome do Pais","Nome do Pais",;
		"@!","",;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"","","","","","","",""})

aPHelpPor := {"Nome do Pais"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCH_PAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD3 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD3","","CD3_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD3_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CD3","02","CD3_TPMOV","C","1","","Tipo movimen","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"CD3","03","CD3_DOC","C",nTamDoc,"","Numero NF","Num.Fact.","Inv. Number","Numero da NF","Numero de la Fact.","Invoice Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD3","04","CD3_SERIE","C","3","","Serie NF","Serie Fact","Inv. Series","Serie da NF","Serie de la Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD3","05","CD3_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD3","06","CD3_CLIFOR","C",nTamCli,"","Cli/For","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD3","07","CD3_LOJA","C",nTamLoja,"","Codigo loja","Cod tienda","Unit Code","Codigo da loja do cli/for","Cod. de tda. del cli/prov","Cust/supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD3","08","CD3_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","S","A","R","","","","","","","","","",""})
If dbSeek("CD3_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD3"$cAlias)
		cAlias += " / "
		cAlias += "CD3"
		aAdd(aArqUpd,"CD3")
	EndIf
Else
	AADD(aSX3,{"CD3","09","CD3_COD","C",nTamProd,"","Cod.prod.","Cod.prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","S","A","R","","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD3","10","CD3_TPCLAS","C","1","","Tp. class.","Tipo clase","Class. type","Tipo classe de consumo","Tipo clase de consumo","Consumption class type","",'Pertence(" 2")',X3_USADO_EMUSO,'"2"',"","1","","","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD3","11","CD3_CLASCO","C","2","","Classe cons.","Clase cons.","Cons. Class","Classe de consumo","Clase de consumo","Consumption class","99",'ExistCpo("CC5","2"+M->CD3_CLASCO)',X3_USADO_EMUSO,"","CC5","1","","","","","S","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD3","12","CD3_VLTERC","N","14","2","Val. terc.","Val. terc.","Third p.val.","Valor cobrado terceiros","Valor cobrado terceros","Val. charged  third party","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD3","13","CD3_TPREC","C","1","","Tipo rec.","Tipo ingreso","Rev. type","Tipo de receita","Tipo de ingreso","Revenue type","9",'Pertence(" 01")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Propria;1=Terceiros","0=Propios;1=Terceros","0=Own;1=Third parties","","","","",""})
AADD(aSX3,{"CD3","14","CD3_RECEP","C",nTamCli,"","Recep. rec.","Recep. Ing.","Inc. Rec.","Receptor da receita","Receptor del ingreso","Income recipient","@!",'ExistCpo("SA1")',X3_USADO_EMUSO,"","SA1","1","","","","","N","A","R","","","","","","","","","001",""})
AADD(aSX3,{"CD3","15","CD3_LOJARE","C",nTamLoja,"","Loja recep.","Tienda rec.","Rec. Unit","Loja do receptor receita","Tienda receptor ingresos","Inc. recipient unit","@!",'ExistCpo("SA1",GDFieldGet("CD3_RECEP")+M->CD3_LOJARE)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD4 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD4","","CD4_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD4_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD4","02","CD4_TPMOV","C","1","","Tipo movim.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"CD4","03","CD4_DOC","C",nTamDoc,"","Numero NF","Numero Fact.","Inv. Number","Numero da NF","Numero de la Fact.","Invoice Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD4","04","CD4_SERIE","C","3","","Serie NF","Serie Fact.","Inv. Series","Serie da NF","Serie de la Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD4","05","CD4_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD4","06","CD4_CLIFOR","C",nTamCli,"","Cli/For","Cli/Prov","Cust./Supp.","Cliente/fornecedor","Cliente/Proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD4","07","CD4_LOJA","C",nTamLoja,"","Codigo loja","CodigoTienda","Unit Code","Codigo da loja Cli/For","Cod. tienda cliente/prov.","Cust/supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD4","08","CD4_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","S","A","R","","","","","","","","","",""})
If dbSeek("CD4_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD4"$cAlias)
		cAlias += " / "
		cAlias += "CD4"
		aAdd(aArqUpd,"CD4")
	EndIf
Else
	AADD(aSX3,{"CD4","09","CD4_COD","C",nTamProd,"","Cod. prod.","Cod. prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","N","A","R","","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD4","10","CD4_TPCLAS","C","1","","Tp. class.","Tipo clase","Class. type","Tipo classe de consumo","Tipo clase de consumo","Consumption class type","",'Pertence(" 1")',X3_USADO_EMUSO,'"1"',"","1","","","","","N","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD4","11","CD4_CLASCO","C","2","","Classe cons.","Clase cons.","Cons. Class","Classe de consumo","Clase de consumo","Consumption class","99",'ExistCpo("CC5","1"+M->CD4_CLASCO)',X3_USADO_EMUSO,"","CC5","1","","","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD4","12","CD4_VLTERC","N","14","2","Val. terc.","Val. terc.","Third p.val.","Valor cobrado terceiros","Valor cobrado terceros","Val. charged  third party","@E 99,999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD5 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD5","","CD5_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD5_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD5","02","CD5_DOC","C",nTamDoc,"","Numero NF","Numero fact.","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD5","03","CD5_SERIE","C","3","","Serie NF","Serie fact.","Inv. Series","Serie da NF","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","04","CD5_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","05","CD5_FORNEC","C",TamSx3("A2_COD")[1],"","Fornecedor","Proveedor","Supplier","Fornecedor do documento","Proveedor del documento","Document Supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD5","06","CD5_LOJA","C",TamSx3("A2_LOJA")[1],"","Codigo loja","CodigoTienda","Unit Code","Codigo da loja Cli/For","Cod. tienda cliente/prov.","Cust/supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD5","07","CD5_TPIMP","C","1","","Tp. doc. imp","Tp. doc. imp","Imp. Doc. Tp","Tipo documento importaçao","Tipo documento importac.","Type of import document","999999999",'Pertence(" 0123")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Declaraçao de importaçao;1=Declaraçao simplificada de importaçao;2=Recof - Declaraçao de admissao;3=Outros","0=Declaracion de importacion;1=Declaracion simplificada de importacion;2=RECOF - Declaracion de admision;3=Otros","0=Import statement;1=Simplified import statement;2=RECOF - Statement of Admission;3=Other","","","","",""})
//
If dbSeek("CD5_DOCIMP") .And. SX3->X3_PICTURE<>"@R 9999999999"
	RecLock("SX3",.F.) 
	SX3->X3_PICTURE := "@R 9999999999"
	MsUnLock()
Else
	AADD(aSX3,{"CD5","08","CD5_DOCIMP","C","50","","Doc. imp.","Doc. imp.","Imp. Doc.","Numero doc. importaçao","Numero doc. importacion","Import document number","@R 9999999999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
EndIf
//
AADD(aSX3,{"CD5","09","CD5_BSPIS","N","14","2","Base PIS","Base PIS","PIS Basis","Base PIS importaçao","Base PIS importacion","Import PIS Basis","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","10","CD5_ALPIS","N","5","2","Aliq. PIS","Alic. PIS","PIS Rate","Aliquota PIS importaçao","Alicuota PIS importacion","Import PIS Rate","@E 99.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","11","CD5_VLPIS","N","14","2","Val. PIS","Val. PIS","PIS Value","Valor PIS importaçao","Valor PIS importacion","Import PIS Value","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","12","CD5_BSCOF","N","14","2","Base Cofins","Base COFINS","COFINS Basis","Base Cofins importaçao","Base COFINS importacion","Import COFINS Basis","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","13","CD5_ALCOF","N","5","2","Aliq. Cofins","Alic. COFINS","COFINS Rate","Aliquota Cofins importa.","Alicuota COFINS import.","Import COFINS Rate","@E 99.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD5","14","CD5_VLCOF","N","14","2","Val. Cofins","Val. COFINS","COFINS Value","Valor Cofins importaçao","Valor COFINS importacion","Import COFINS Value","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD6 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD6","","CD6_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD6_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD6","02","CD6_TPMOV","C","1","","Tipo movim.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"CD6","03","CD6_DOC","C",nTamDoc,"","Numero NF","Numero fact.","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD6","04","CD6_SERIE","C","3","","Serie NF","Serie fact.","Inv. Series","Serie da NF","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","05","CD6_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","06","CD6_CLIFOR","C",nTamCli,"","Cli/For","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD6","07","CD6_LOJA","C",nTamLoja,"","Codigo loja","CodigoTienda","Unit Code","Codigo da loja do Cli/For","Cod. tienda cliente/prov.","Cust./Supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD6","08","CD6_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","N","A","R","","","","","","","","","",""})
If dbSeek("CD6_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD6"$cAlias)
		cAlias += " / "
		cAlias += "CD6"
		aAdd(aArqUpd,"CD6")
	EndIf
Else
	AADD(aSX3,{"CD6","09","CD6_COD","C",nTamProd,"","Cod. prod.","Cod. prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","N","A","R","","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD6","10","CD6_TRANSP","C","6","","Transp.","Transp.","Carrier","Codigo da transportadora","Codigo de transportista","Carrier code","@!",'ExistCpo("SA4")',X3_USADO_EMUSO,"","SA4","1","","","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","11","CD6_PLACA","C","8","","Placa","Placa","Plate","Placa do veiculo","Placa del vehiculo","Vehicle plate","@R XXX-9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","12","CD6_SEFAZ","C","50","","Cod. Sefaz","Cod. SEFAZ","SEFAZ Code","Codigo de autoriza. Sefaz","Cod. autorizacion SEFAZ","SEFAZ Authorization Code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","13","CD6_PASSE","C","50","","Passe","Pase","Authoriz.","Numero do passe fiscal","Numero de pase fiscal","Fiscal Authorization Nbr.","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","14","CD6_HORA","C","5","","Hora saida","Hora salida","Out. Time","Hora da saida mercadorias","Hora salida mercaderias","Goods outflow time","@R 99:99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","15","CD6_TEMP","N","6","","Temperatura","Temperatura","Temperature","Temperatura em Celsius","Temperatura en Celsius","Temperature in Celsius","999999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","16","CD6_VOLUME","N","6","","Num. vol.","Nº volum.","Nbr. of vol.","Numero de volumes","Numero de volumenes","Number of volumes","999999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","17","CD6_PBRUTO","N","11","4","Peso bruto","Peso bruto","Gross Weight","Peso bruto em quilos","Peso bruto en kilos","Gross weight in kilogram","@E 999999.9999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","18","CD6_PLIQUI","N","11","4","Peso liquido","Peso neto","Net Weight","Peso liquido em quilos","Peso neto en kilos","Net weight in kilograms","@E 999999.9999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","19","CD6_MOTOR","C","100","","Nome motor.","Nombre Cond.","Driver name","Nome do motorista","Nombre del conductor","Driver name","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","20","CD6_CPFMOT","C","11","","CPF mot.","CPF conduc.","Driver CPF","CPF motorista","CPF conductor","Driver CPF","@R 999.999.999-99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
//
If dbSeek("CD6_TANQUE") .And. SX3->X3_TAMANHO<>3
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := 3
	MsUnLock()
	If !("CD6"$cAlias)
		cAlias += " / "
		cAlias += "CD6"
		aAdd(aArqUpd,"CD6")
	EndIf
Else
	AADD(aSX3,{"CD6","21","CD6_TANQUE","C","3","","Tanque","Tanque","Tank Nbr.","Numero do tanque","Numero de tanque","Tank number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
EndIf
//
AADD(aSX3,{"CD6","22","CD6_QTDE","N","17","4","Volume","Volumen","Volume","Volume armazenado","Volumen almacenado","Volume stored","@E 9999999999999.9999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","23","CD6_CODANP","C","9","","Cod ANP","Cod. ANP","ANP Code","Codigo da tabela ANP","Codigo de la tabla ANP","ANP Table Code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD6","24","CD6_UFPLAC","C","2","","UF Placa","UF Placa","UF Placa","Uf da Placa do veiculo","Uf da Placa do veiculo","Uf da Placa do veiculo","@!",'ExistCpo("SX5","12"+M->CD6_UFPLAC)',X3_USADO_EMUSO,"","12","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD7 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD7","","CD7_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD7_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD7","02","CD7_TPMOV","C","1","","Tipo movim.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"CD7","03","CD7_DOC","C",nTamDoc,"","Numero NF","Numero fact.","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD7","04","CD7_SERIE","C","3","","Serie NF","Serie fact.","Inv. Series","Serie da NF","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","05","CD7_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","06","CD7_CLIFOR","C",nTamCli,"","Cli/For","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD7","07","CD7_LOJA","C",nTamLoja,"","Codigo loja","CodigoTienda","Unit code","Codigo da loja do cli/for","Cod. tienda cliente/prov.","Cust./Supplier Unit Code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD7","08","CD7_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","N","A","R","","","","","","","","","",""})
If dbSeek("CD7_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD7"$cAlias)
		cAlias += " / "
		cAlias += "CD7"
		aAdd(aArqUpd,"CD7")
	EndIf
Else
	AADD(aSX3,{"CD7","09","CD7_COD","C",nTamProd,"","Cod. prod.","Cod. prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","N","A","R","","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD7","10","CD7_LOTE","C","50","","Lote","Lote","Lot","Lote de fabricaçao","Lote de fabricacion","Manufacturing lot","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","11","CD7_QTDLOT","N","6","","Qtde. lote","Ctd. lote","Lot qty.","Quantidade item por lote","Cantidad item por lote","Lot Quantity","999999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","12","CD7_FABRIC","D","8","","Dt. fabrica.","Fecha fabr.","Manuf. date","Data de fabricaçao","Fecha de fabricacion","Manufacturing date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","13","CD7_VALID","D","8","","Dt. validade","Fecha Valid.","Validity dat","Data de validade","Fecha de validez","Validity date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD7","14","CD7_REFBAS","C","1","","Ref. base","Ref. base","Basis Ref.","Referencia base ST","Referencia base ST","ST basis reference","",'Pertence("01234")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Preço tabelado/maximo;1=Valor agregado;2=Lista negativa;3=Lista positiva;4=Lista neutra","0=Precio tabulado/maximo;1=Valor agregado;2=Lista negativa;3=Lista positiva;4=Lista neutra","0=Fixed/maximum price;1=Added value;2=Negative list;3=Positive list;4=Neutral list","","","","",""})
AADD(aSX3,{"CD7","15","CD7_TPPROD","C","1","","Tipo medic.","Tipo medic.","Medic. Type","Tipo de medicamento","Tipo de medicamento","Medication type","",'Pertence(" 012")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Similar;1=Generico;2=Etico ou de marca","0=Similar;1=Generico;2=Etico o de marca","0=Similar;1=Generic;2=Ethical or brand","","","","",""})
AADD(aSX3,{"CD7","16","CD7_PRECO","N","14","2","Tab./max.","Tab./max.","Max./Fixed","Preço tabelado/maximo","Precio tabulado/maximo","Fixed/maximum price","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD8 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD8","","CD8_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD8_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD8","02","CD8_TPMOV","C","1","","Tipo movim.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"CD8","03","CD8_DOC","C",nTamDoc,"","Numero NF","Numero fact.","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"CD8","04","CD8_SERIE","C","3","","Serie NF","Serie fact.","Inv. Series","Serie da NF","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD8","05","CD8_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","","",""})
AADD(aSX3,{"CD8","06","CD8_CLIFOR","C",nTamCli,"","Cli/for","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"CD8","07","CD8_LOJA","C",nTamLoja,"","Codigo loja","CodigoTienda","Unit code","Codigo da loja cli/for","Cod. tienda cliente/prov.","Cust./supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"CD8","08","CD8_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","N","A","R","","","","","","","","","",""})
If dbSeek("CD8_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD8"$cAlias)
		cAlias += " / "
		cAlias += "CD8"
		aAdd(aArqUpd,"CD8")
	EndIf
Else
	AADD(aSX3,{"CD8","09","CD8_COD","C",nTamProd,"","Cod. prod.","Cod. prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","N","A","R","","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD8","10","CD8_TPARMA","C","1","","Tipo arma","Tipo arma","Arm type","Tipo de arma de fogo","Tipo de arma de fuego","Firearm type","",'Pertence(" 01")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Uso permitido;1=Uso restrito","0=Uso permitido;1=Uso restricto","0=Allowed use;1=Restricted use","","","","",""})
AADD(aSX3,{"CD8","11","CD8_NUMARM","C","50","","Num. arma","Num. arma","St. Number","Numero serie fabricaçao","Numero serie fabricacion","Manufac. Series Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"CD8","12","CD8_DESCR","C","100","","Descr. comp.","Descr. comp.","Compl.Desc.","Descriçao complementar","Descripcion complementari","Complementary Description","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CD9 -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CD9","","CD9_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCD9_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CD9","02","CD9_TPMOV","C","1","","Tipo movim.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","",""})
AADD(aSX3,{"CD9","03","CD9_DOC","C",nTamDoc,"","Numero NF","Numero fact.","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CD9","04","CD9_SERIE","C","3","","Serie NF","Serie fact.","Inv. Series","Serie da NF","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CD9","05","CD9_ESPEC","C","5","","Especie NF","Especie fact","Inv. Type","Especie da NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","",""})
AADD(aSX3,{"CD9","06","CD9_CLIFOR","C",nTamCli,"","Cli/for","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CD9","07","CD9_LOJA","C",nTamLoja,"","Codigo loja","CodigoTienda","Unit Code","Codigo da loja do cli/for","Cod. tienda cliente/prov.","Cust./Supplier unit code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CD9","08","CD9_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","N","A","R","","","","","","","","",""})
If dbSeek("CD9_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CD9"$cAlias)
		cAlias += " / "
		cAlias += "CD9"
		aAdd(aArqUpd,"CD9")
	EndIf
Else
	AADD(aSX3,{"CD9","09","CD9_COD","C",nTamProd,"","Cod. prod.","Cod. prod.","Product code","Codigo do produto","Codigo de producto","Product code","",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","N","A","R","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD9","10","CD9_TPOPER","C","1","","Tipo oper.","Tipo oper.","Oper. Type","Tipo de operaçao","Tipo de operacion","Operation type","",'Pertence(" 01239")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Venda concessionaria;1=Faturamento direto;2=Venda direta;3=Venda da concessionaria;9=Outros","0=Venta concesionaria;1=Facturacion directa;2=Venta directa;3=Venta de concesionaria;9=Otros","0=Car Dealer Sales;1=Direct invoicing;2=Direct sales;3=Car Dealer sales;9=Other","","","",""})
If dbSeek("CD9_CHASSI") .And. SX3->X3_TAMANHO<>17
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := 17
	MsUnLock()
	If !("CD9"$cAlias)
		cAlias += " / "
		cAlias += "CD9"
		aAdd(aArqUpd,"CD9")
	EndIf
Else
	AADD(aSX3,{"CD9","11","CD9_CHASSI","C","17","","Chassi","Chasis","Chassis","Chassi do veiculo","Chasis del vehiculo","Vehicle chassis","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","","","","","","","","",""})
EndIf
AADD(aSX3,{"CD9","12","CD9_CODCOR","C","4","","Codigo Cor","Codigo Cor","Codigo Cor","Codigo Cor","Codigo Cor","Codigo Cor","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","13","CD9_DSCCOR","C","40","","Descr. Cor","Descr. Cor","Descr. Cor","Descricao da Cor","Descricao da Cor","Descricao da Cor","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","14","CD9_POTENC","C","4","","Potencia Mot","Potencia Mot","Potencia Mot","Potencia Motor","Potencia Motor","Potencia Motor","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","15","CD9_CM3POT","C","4","","CM3 Potencia","CM3 Potencia","CM3 Potencia","CM3 Potencia","CM3 Potencia","CM3 Potencia","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","16","CD9_PESOLI","N","9","4","Peso Liquido","Peso Liquido","Peso Liquido","Peso Liquido","Peso Liquido","Peso Liquido","@E 9999.9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","17","CD9_PESOBR","N","9","4","Peso Bruto","Peso Bruto","Peso Bruto","Peso Bruto","Peso Bruto","Peso Bruto","@E 9999.9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","18","CD9_SERIAL","C","9","","Serial","Serial","Serial","Serial","Serial","Serial","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","19","CD9_TPCOMB","C","8","","Tipo Combust","Tipo Combust","Tipo Combust","Tipo Combustivel","Tipo Combustivel","Tipo Combustivel","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","20","CD9_NMOTOR","C","21","","Num. Motor","Num. Motor","Num. Motor","Numero do Motor","Numero do Motor","Numero do Motor","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","21","CD9_CMKG","C","9","","CMKG","CMKG","CMKG","CMKG","CMKG","CMKG","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","22","CD9_DISTEI","C","4","","Distanc Eixo","Distanc Eixo","Distanc Eixo","Distancia entre eixos","Distancia entre eixos","Distancia entre eixos","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","23","CD9_RENAVA","N","9","","RENAVAM","RENAVAM","RENAVAM","RENAVAN","RENAVAN","RENAVAN","@E 999999999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","24","CD9_ANOMOD","N","4","","Ano Modelo","Ano Modelo","Ano Modelo","Ano Modelo","Ano Modelo","Ano Modelo","@E 9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","25","CD9_ANOFAB","N","4","","Ano Fabricac","Ano Fabricac","Ano Fabricac","Ano Fabricacao","Ano Fabricacao","Ano Fabricacao","@E 9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","",""})
AADD(aSX3,{"CD9","26","CD9_TPPINT","C","1","","Tipo Pintura","Tipo Pintura","Tipo Pintura","Tipo Pintura","Tipo Pintura","Tipo Pintura","@!",'Pertence(" 12")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","1=Solida;2=Metalica","1=Solida;2=Metalica","1=Solida;2=Metalica","","",""})
AADD(aSX3,{"CD9","27","CD9_TPVEIC","C","2","","Tipo Veiculo","Tipo Veiculo","Tipo Veiculo","Tipo Veiculo","Tipo Veiculo","Tipo Veiculo","@!",'Pertence("06,14,07,08,10,17")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","06=Automovel;14=Caminhao;07=Microonibus;08=Onibus;10=Reboque;17=C Trator","06=Automovel;14=Caminhao;07=Microonibus;08=Onibus;10=Reboque;17=C Trator","06=Automovel;14=Caminhao;07=Microonibus;08=Onibus;10=Reboque;17=C Trator","","","",""})
AADD(aSX3,{"CD9","28","CD9_ESPVEI","C","2","","Especie Veic","Especie Veic","Especie Veic","Especie Veiculo","Especie Veiculo","Especie Veiculo","@!",'Pertence("02,04,06,03,01,05")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","02=Carga;04=Corrida;06=Especial;03=Misto;01=Passageiro;05=Tracao","02=Carga;04=Corrida;06=Especial;03=Misto;01=Passageiro;05=Tracao","02=Carga;04=Corrida;06=Especial;03=Misto;01=Passageiro;05=Tracao","","","",""})
AADD(aSX3,{"CD9","29","CD9_CONVIN","C","1","","Condicao VIN","Condicao VIN","Condicao VIN","Condicao VIN","Condicao VIN","Condicao VIN","@!",'Pertence(" 12")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","1=Importado;2=Nacional","1=Importado;2=Nacional","1=Importado;2=Nacional","","","",""})
AADD(aSX3,{"CD9","30","CD9_CONVEI","C","1","","Condicao Vei","Condicao Vei","Condicao Vei","Condicao Veiculo","Condicao Veiculo","Condicao Veiculo","@!",'Pertence(" 123")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","1=Acabado;2=Inacabado;3=Semi-acabado","1=Acabado;2=Inacabado;3=Semi-acabado","1=Acabado;2=Inacabado;3=Semi-acabado","","","",""})
AADD(aSX3,{"CD9","31","CD9_CODMOD","C","6","","Cod Marca/Mo","Cod Marca/Mo","Cod Marca/Mo","Cod Marca/Modelo","Cod Marca/Modelo","Cod Marca/Modelo","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","S","N","","","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDB -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDB","","CDB_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDB_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDB","02","CDB_TPMOV","C","1","","Tp. movto.","Tipo movim.","Trans. type","Tipo do movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
AADD(aSX3,{"CDB","03","CDB_DOC","C",nTamDoc,"","Documento","Documento","Document","Documento","Documento","Document","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDB","04","CDB_SERIE","C","3","","Serie","Serie","Series","Serie NF","Serie factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDB","05","CDB_ESPEC","C","5","","Especie","Especie","Type","Especie NF","Especie de factura","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDB","06","CDB_CLIFOR","C",nTamCli,"","Clie/For","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/Supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDB","07","CDB_LOJA","C",nTamLoja,"","Loja","Tienda","Unit","Loja cliente/fornecedor","Tienda cliente/proveedor","Customer/supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDB","08","CDB_ITEM","C","4","","Item","Item","Item","Item no documento","Item en documento","Document item","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","",""})
If dbSeek("CDB_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("CDB"$cAlias)
		cAlias += " / "
		cAlias += "CDB"
		aAdd(aArqUpd,"CDB")
	EndIf
Else
	AADD(aSX3,{"CDB","09","CDB_COD","C",nTamProd,"","Cod. produto","Cod.producto","Product code","Codigo do produto","Codigo de producto","Product code","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","",""})
EndIf
AADD(aSX3,{"CDB","10","CDB_COMPL","C","1","","Tipo compl.","Tipo compl.","Comp. Type","Tipo de complemento","Tipo de complemento","Complement type","",'Pertence(" 123456789")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","1=Agua;2=Armas;3=Combustiveis;4=Comunicaçao/Telecomunicaçao;5=Energia;6=Gas;7=Importaçao;8=Medicamentos;9=Veiculos","1=Agua;2=Armas;3=Combustibles;4=Comunicacion/Telecomunicacion;5=Energia;6=Gas;7=Importacion;8=Medicamentos;9=Vehiculos","1=Water;2=Gun;3=Fuel;4=Communication/Telecommunication;5=Power;6=Gas;7=Import;8=Medications;9=Vehicles","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDC -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDC","","CDC_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDC_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDC","02","CDC_TPMOV","C","1","","Tp. movto.","Tipo movim.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence( " ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
AADD(aSX3,{"CDC","03","CDC_DOC","C",nTamDoc,"","NF","Factura","Inv. number","Numero da NF","Numero de factura","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDC","04","CDC_SERIE","C","3","","Serie","Serie","Series","Serie NF","Serie factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDC","05","CDC_CLIFOR","C",nTamCli,"","Cli/for","Cl./Prov.","Cust./Supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDC","06","CDC_LOJA","C",nTamLoja,"","Serie","Serie","Series","Serie NF","Serie factura","Invoice Series","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDC","07","CDC_GUIA","C","12","","Numero guia","Nº formul.","Form Number","Numero guia recolhimento","Nº formulario de pago","Tax payment form number","@!","",X3_USADO_EMUSO,"","SF6","1","","","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDC","08","CDC_UF","C","2","","UF guia","Estado form.","Form State","Unidade de Federaçao","Estado","State","@!",'ExistCpo("SX5","12"+M->CDC_UF)',X3_USADO_EMUSO,"","12","1","","","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDC","09","CDC_IFCOMP","C","6","","Inf. comp.","Inf. comp.","Comp. Inf.","Codigo da informaçao","Codigo de informacion","Information code","",'ExistCpo("CCE")',X3_USADO_EMUSO,"","CCE","1","","","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDD -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDD","","CDD_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDD_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDD","02","CDD_TPMOV","C","1","","Tp. movto.","Tp. movto.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
AADD(aSX3,{"CDD","03","CDD_DOC","C",nTamDoc,"","NF","Fact.","Inv. number","Numero da NF","Numero de la Fact.","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDD","04","CDD_SERIE","C","3","","Serie","Serie","Series","Serie da NF","Serie de la Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDD","05","CDD_CLIFOR","C",nTamCli,"","Cli/for","Cli/prov","Cust./Suppl.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDD","06","CDD_LOJA","C",nTamLoja,"","Loja","Tienda","Unit","Loja cliente/fornecedor","Tienda cliente/proveedor","Customer/supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDD","07","CDD_DOCREF","C",nTamDoc,"","Docto. ref.","Docto. aut.","Ref. doc.","Documento referenciado","Documento autorizado","Referred document","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","018"})
AADD(aSX3,{"CDD","08","CDD_SERREF","C","3","","Serie ref.","Serie aut.","Ref. series","Serie documento refer.","Serie documento autor.","Series of refer. document","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","","","","","","","","","","",""})
AADD(aSX3,{"CDD","09","CDD_PARREF","C",nTamCli,"","Cli/for ref.","Cl/prov. ref","Ref. cus/sup","Cliente/fornecedor ref.","Cliente/proveedor ref.","Ref. customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","001"})
AADD(aSX3,{"CDD","10","CDD_LOJREF","C",nTamLoja,"","Loja ref.","Tienda aut.","Ref. unit","Loja cli/for referenciado","Tienda cli/prov autorizad","Ref. cust./supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","002"})
AADD(aSX3,{"CDD","11","CDD_IFCOMP","C","6","","Inf. compl.","Inf. compl.","Add. Inf.","Informaçao complementar","Informacion complementari","Additional information","",'ExistCpo("CCE")',X3_USADO_EMUSO,"","CCE","1","","","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDE -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDE","","CDE_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDE_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDE","02","CDE_TPMOV","C","1","","Tp. movto.","Tp. movto.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
AADD(aSX3,{"CDE","03","CDE_DOC","C",nTamDoc,"","NF","Fact.","Inv. number","Numero NF","Numero Fact.","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDE","04","CDE_SERIE","C","3","","Serie","Serie","Series","Serie NF","Serie Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDE","05","CDE_CLIFOR","C",nTamCli,"","Cli/for","Cli/prov","Cust./Suppl.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDE","06","CDE_LOJA","C",nTamLoja,"","Loja","Tienda","Unit","Loja","Tienda","Unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDE","07","CDE_CPREF","C",nTamDoc,"","Cp. refer.","CP refer.","Refer. vouc.","Cupom fiscal referenciado","Cupon fiscal referido","Refer. fiscal voucher","@!","",X3_USADO_EMUSO,"","DOCRCP","1","","","","","N","A","R","","","","","","","","","018"})
AADD(aSX3,{"CDE","08","CDE_SERREF","C","3","","Serie ref.","Serie autor.","Ref. series","Serie cupom referenciado","Serie comprob. autorizado","Series of refer. voucher","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDE","09","CDE_PARREF","C",nTamCli,"","Cli/for ref.","Cli/prov aut","Ref. cus/sup","Cliente/fornecedor ref.","Cliente/proveedor aut.","Ref. customer/supplier","@!",'ExistCpo("SA1")',X3_USADO_EMUSO,"","SA1","1","","","","","","","","","","","","","","","","","001"})
AADD(aSX3,{"CDE","10","CDE_LOJREF","C",nTamLoja,"","Loja ref.","Tienda autor","Ref. unit","Loja cli/for referenciado","Tienda cli/prov autoriz.","Ref. cust./supplier unit","@!",'ExistCpo("SA1",GDFieldGet("CDE_PARREF")+M->CDE_LOJREF)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","002"})
AADD(aSX3,{"CDE","11","CDE_IFCOMP","C","6","","Inf. comp.","Inf. comp.","Add. Inf.","Informaçao complementar","Informacion complement.","Additional information","",'ExistCpo("CCE")',X3_USADO_EMUSO,"","CCE","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDE","12","CDE_ECFFAB","C","20","","Serie ECF","Serie ECF","ECF Series","Nr de Serie ECF","Nº de Serie ECF","ECF Serial Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDE","13","CDE_ECFCX","C","10","","Nr Caixa ECF","Nº Caja ECF","ECF Cash Nbr","Numero de Caixa ECF","Numero de Caja ECF","ECF Cash Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDF -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDF","","CDF_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDF_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDF","02","CDF_TPMOV","C","1","","Tp. mov.","Tp. mov.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
AADD(aSX3,{"CDF","03","CDF_DOC","C",nTamDoc,"","NF","Fact.","Inv. number","Numero NF","Numero Fact.","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDF","04","CDF_SERIE","C","3","","Serie","Serie","Series","Serie NF","Serie Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDF","05","CDF_CLIFOR","C",nTamCli,"","Cli/for","Cli/prov.","Cust./Suppl.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDF","06","CDF_LOJA","C",nTamLoja,"","Loja","Tienda","Unit","Loja cli/for","Tienda cli/prov","Customer/supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDF","07","CDF_TPTRAN","C","1","","Tp. transp.","Tp. transp.","Transp. type","Tipo de transporte","Tipo de transporte","Transport Type","9",'Pertence(" 0123459")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Rodoviario;1=Ferroviario;2=Rodo-ferroviario;3=Aquaviario;4=Dutoviario;5=Aereo;9=Outros","0=Carretera;1=Ferroviario;2=Carretera y ferroviario;3=Acuaviario;4=Ductoviario;5=Aereo;9=Otros","0=Road;1=Rail;2=Road/Rail;3=Water;4=Pipeline;5=Air;9=Others","","",""})
AADD(aSX3,{"CDF","08","CDF_COLETA","C",nTamCli,"","Local coleta","Local recol.","Coll. loc.","Cli/for local da coleta","Cli/prov loc. recolecc.","Cust/sup. coll. location","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","001"})
AADD(aSX3,{"CDF","09","CDF_LOJCOL","C",nTamLoja,"","Loja col.","Tienda rec.","Coll. unit","Loja do cli/for coleta","Tienda cli/prov recolecc.","Coll. cust./supp. unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002"})
AADD(aSX3,{"CDF","10","CDF_ENTREG","C",nTamCli,"","Entrega","Entrega","Delivery","Cli/for entrega","Cli/prov entrega","Delivery cust./supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","001"})
AADD(aSX3,{"CDF","11","CDF_LOJENT","C",nTamLoja,"","Loja entr.","Tienda entr.","Del. unit","Loja cli/for entrega","Tienda cli/prov. entrega","Delivery cust/supp. unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002"})
AADD(aSX3,{"CDF","12","CDF_IFCOMP","C","6","","Inf. compl.","Inf. compl.","Add. Inf.","Informaçao complementar","Informacion complementari","Additional information","",'ExistCpo("CCE")',X3_USADO_EMUSO,"","CCE","1","","","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDG -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDG","","CDG_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDG_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDG","02","CDG_TPMOV","C","1","","Tp. Mov.","Tp. Mov.","Trans. type","Tipo de movimento","Tipo de movimiento","Transaction type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDG","03","CDG_DOC","C",nTamDoc,"","NF","Factura","Inv. number","Numero NF","Numero Fact.","Invoice number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018"})
AADD(aSX3,{"CDG","04","CDG_SERIE","C","3","","Serie","Serie","Series","Serie NF","Serie Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"CDG","05","CDG_CLIFOR","C",nTamCli,"","Cli/for","Cli/prov","Cust./supp.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001"})
AADD(aSX3,{"CDG","06","CDG_LOJA","C",nTamLoja,"","Loja","Tienda","Unit","Loja cliente/fornecedor","Tienda cliente/proveedor","Customer/supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002"})
AADD(aSX3,{"CDG","07","CDG_IFCOMP","C","6","","Inf. compl.","Inf. compl.","Add. Inf.","Informaçao complementar","Informacion complementari","Additional information","@!",'ExistCpo("CCE")',X3_USADO_EMUSO,"","CCE","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDG","08","CDG_PROCES","C","10","","Num processo","Nº proceso","Process Nbr.","Numero do processo","Numero del proceso","Process Number","@!",'ExistCpo("CCF")',X3_USADO_EMUSO,"","CCF","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDG","09","CDG_TPPROC","C","1","","Tp. processo","Tipo juicio","Proc. type","Tipo de processo","Tipo de juicio","Process type","",'Pertence(" 0123459") .And. ExistCpo("CCF",GDFieldGet("CDG_PROCES")+M->CDG_TPPROC)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Sefaz;1=Justiça Federal;2=Justiça Estadual;3=Secex/SRF;9=Outros","0=Sefaz;1=Justicia Federal;2=Justicia Estatal;3=Secex/SRF;9=Otros","0=SEFAZ;1=Federal Justice;2=State Justice;3=SECEX/SRF;9=Others","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDH -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDH","","CDH_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDH_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDH","02","CDH_TIPOIP","C","2","","Tipo Imposto","Tipo de Imp.","Tax type","Tipo Imposto","Tipo de impuesto","Tax type","","",X3_USADO_EMUSO,"","1","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","03","CDH_TIPOPR","C","1","","Tipo Periodo","Tipo Periodo","Per. type","Tipo Periodo","Tipo Periodo","Period Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","1=Descendial;2=Quinzenal;3=Mensal;4=Semestral;5=Anual","1=Decendial;2=Quincenal;3=Mensual;4=Semestral;5=Anual","1=Ten-year period;2=Fortnightly ;3=Monthly;4=Semestral;5=Annual","","",""})
AADD(aSX3,{"CDH","04","CDH_PERIOD","C","1","","Periodo","Periodo","Period","Periodo Apuraçao","Periodo calculo","Calculation period","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","1=1º;2=2º;3=3º;4=1º e 2º","1=1º;2=2º;3=3º;4=1º y 2º","1=1st;2=2nd;3=3rd;4=1st and 2nd","","",""})
AADD(aSX3,{"CDH","05","CDH_LIVRO","C","1","","Nr. Livro","Nº Libro","Ledger Nbr.","Numero do Livro","Numero del Libro","Ledger Number","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","06","CDH_SEQUEN","C","3","","Sequencial","Secuencial","Sequential","Sequencia de Apuraçao","Secuencia de Calculo","Calculation sequence","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","07","CDH_DTINI","D","8","","Data Inicial","FechaInicial","Initial date","Data Inicial da Apuraçao","Fecha inicial de calculo","Calculation initial date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","08","CDH_DTFIM","D","8","","Data Final","Fch Final","Final date","Data Final","Fecha Final","Final date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","09","CDH_CONSO","N","1","","Consolida UF","Consolida UF","Consol. St.","Consolidaçao na mesma UF","Consolid. en la misma UF","Consolid. in the same sta","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","",""})
AADD(aSX3,{"CDH","10","CDH_FILDE","C","2","","Filial De","De Sucursal","From branch","De Filial","De Sucursal","From branch","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","11","CDH_FILATE","C","2","","Filial Ate","A Sucursal","To branch","Ate Filial","A Sucursal","To branch","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","12","CDH_LINHA","C","3","","Linha","Linea","Row","Linha","Linea","Row","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","13","CDH_SUBITE","C","10","","SubItem","Subitem","Sub-Item","SubItem","SubItem","Sub-Item","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","14","CDH_CODLAN","C","22","","Codigo Ajust","Codigo Ajust","Adjust. Code","Codigo do Ajuste","Codigo de Ajuste","Adjustment Code","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","15","CDH_DESC","C","50","","Desciçao","Descripcion","Description","Descriçao do Ajuste","Descripcion del ajuste","Adjustment description","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","16","CDH_VALOR","N","15","2","Valor Ajuste","Valor Ajuste","Adjust. Val.","Valor do Ajuste","Valor del ajuste","Adjustment Value","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","17","CDH_CLVENC","C","6","","Class Venc","Clase Venc.","Valid. Class","Classe de Vencimento","Clase de vencimiento","Validity Class","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","18","CDH_ESTGNR","C","2","","Estado GNRE","Estado GNRE","GNRE State","Estado da GNRE","Estado de GNRE","GNRE State","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","010"})
AADD(aSX3,{"CDH","19","CDH_GNRE","C","12","","GNRE","GNRE","GNRE","Numero da GNRE","Numero de GNRE","GNRE Number","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","20","CDH_PRETIT","C","3","","Prefixo Tit","Prefijo Tit","Bill Prf.","Prefixo do titulo","Prefijo del titulo","Bill prefix","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","21","CDH_NUMTIT","C",nTamDoc,"","Titulo","Titulo","Bill","Numero do titulo","Numero del titulo","Bill number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","018"})
AADD(aSX3,{"CDH","22","CDH_PARTIT","C","1","","Parcela","Cuota","Installment","Parcela do titulo","Cuota del titulo","Bill installment","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","23","CDH_TPTIT","C","3","","Tipo Titulo","Tipo Titulo","Bill type","Tipo do Titulo","Tipo de Titulo","Bill type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDH","24","CDH_FORTIT","C",TamSx3("A2_COD")[1],"","Fornecedor","Proveedor","Supplier","Fornecedor do titulo","Proveedor del titulo","Bill Supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","001"})
AADD(aSX3,{"CDH","25","CDH_LOJTIT","C",TamSx3("A2_LOJA")[1],"","Loja","Tienda","Unit","Loja do Fornecedor titulo","Tienda del prov. titulo","Bill supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDP -                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDP","","CDP_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDP_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDP","02","CDP_TIPOIP","C","2","","Tipo Imposto","Tipo de Imp.","Tax type","Tipo Imposto","Tipo de impuesto","Tax type","","",X3_USADO_EMUSO,"","1","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","03","CDP_TIPOPR","C","1","","Tipo Periodo","Tipo Periodo","Per. type","Tipo Periodo","Tipo Periodo","Period Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","1=Descendial;2=Quinzenal;3=Mensal;4=Semestral;5=Anual","1=Decendial;2=Quincenal;3=Mensual;4=Semestral;5=Anual","1=Ten-year period;2=Fortnightly ;3=Monthly;4=Semestral;5=Annual","","",""})
AADD(aSX3,{"CDP","04","CDP_PERIOD","C","1","","Periodo","Periodo","Period","Periodo Apuraçao","Periodo calculo","Calculation period","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","1=1º;2=2º;3=3º;4=1º e 2º","1=1º;2=2º;3=3º;4=1º y 2º","1=1st;2=2nd;3=3rd;4=1st and 2nd","","",""})
AADD(aSX3,{"CDP","05","CDP_LIVRO","C","1","","Nr. Livro","Nº Libro","Ledger Nbr.","Numero do Livro","Numero del Libro","Ledger Number","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","06","CDP_SEQUEN","C","3","","Sequencial","Secuencial","Sequential","Sequencia de Apuraçao","Secuencia de Calculo","Calculation sequence","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","07","CDP_DTINI","D","8","","Data Inicial","FechaInicial","Initial date","Data Inicial da Apuraçao","Fecha inicial de calculo","Calculation initial date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","08","CDP_DTFIM","D","8","","Data Final","Fch Final","Final date","Data Final","Fecha Final","Final date","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","09","CDP_CONSF","N","1","","Cons. Filiais","Cons. Filiais","Cons. Filiais","Considera Filiais","Considera Filiais","Considera Filiais","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","",""})
AADD(aSX3,{"CDP","10","CDP_FILDE","C","2","","Filial De","De Sucursal","From branch","De Filial","De Sucursal","From branch","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","11","CDP_FILATE","C","2","","Filial Ate","A Sucursal","To branch","Ate Filial","A Sucursal","To branch","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","12","CDP_LINHA","C","3","","Linha","Linea","Row","Linha","Linea","Row","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","13","CDP_CODLAN","C","22","","Codigo Ajust","Codigo Ajust","Adjust. Code","Codigo do Ajuste","Codigo de Ajuste","Adjustment Code","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","12","CDP_SEQLIN","C","3","","Seq. Linha","Sec. Linea","Seq. Row","Sequencia Linha","Secuencia Linea","Row sequence","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","14","CDP_DESC","C","50","","Desciçao","Descripcion","Description","Descriçao do Ajuste","Descripcion del ajuste","Adjustment description","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","15","CDP_VALOR","N","15","2","Valor Ajuste","Valor Ajuste","Adjust. Val.","Valor do Ajuste","Valor del ajuste","Adjustment Value","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","16","CDP_NUMDOC","C","20","","Num. Doc.","Num. Doc.","Num. Doc.","Numero Documento","Numero Documento","Numero Documento","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","17","CDP_INDDOC","C","1","","Origem Doc.","Origem Doc.","Origem Doc.","Origem do Documento","Origem do Documento","Origem do Documento","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","0=Processo Judicial;1=Processo Administrativo;2=PER/DCOMP;9=Outros","","","","","",""})
AADD(aSX3,{"CDP","18","CDP_PRETIT","C","3","","Prefixo Tit","Prefijo Tit","Bill Prf.","Prefixo do titulo","Prefijo del titulo","Bill prefix","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","19","CDP_NUMTIT","C",nTamDoc,"","Titulo","Titulo","Bill","Numero do titulo","Numero del titulo","Bill number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","018"})
AADD(aSX3,{"CDP","20","CDP_PARTIT","C","1","","Parcela","Cuota","Installment","Parcela do titulo","Cuota del titulo","Bill installment","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"CDP","21","CDP_TPTIT","C","3","","Tipo Titulo","Tipo Titulo","Bill type","Tipo do Titulo","Tipo de Titulo","Bill type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDL - Complementos exportacao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDL","","CDL_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_DOC","C",nTamDoc,0,"Numero NF","Numero NF","Numero NF",;
		"Numero NF","Numero NF","Numero NF","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESERKEY,"","","","N","","","","","","","","","","","018",""})

aPHelpPor := {"Numero da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_SERIE","C",03,0,"Serie NF","Serie NF","Serie NF",;
		"Serie NF","Serie NF","Serie NF","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Serie da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_SERIE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_ESPEC","C",05,0,"Especie","Especie","Especie",;
		"Especie do documento","Especie do documento","Especie do documento","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Especie do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_ESPEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_CLIENT","C",nTamCli,0,"Cliente","Cliente","Cliente",;
		"Cliente do documento","Cliente do documento","Cliente do documento","",;
		"",X3_USADO_EMUSO,"","SA1",1,;
		X3_RESER,"","","","N","","","","","","","","","","","001",""})

aPHelpPor := {"Cliente do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_CLIENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_LOJA","C",nTamLoja,0,"Loja","Loja","Loja",;
		"Loja do Cliente","Loja do Cliente","Loja do Cliente","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","002",""})

aPHelpPor := {"Loja do Cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_LOJA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_INDDOC","C",1,0,"Tipo Doc","Tipo Doc","Tipo Doc",;
		"Tipo de documento","Tipo de documento","Tipo de documento","@!",;
		'Pertence(" 01")',X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","0=Declaração de Exportação;1=Declaração simplificada de exportação",;
		"0=Declaração de Exportação;1=Declaração simplificada de exportação",;
		"0=Declaração de Exportação;1=Declaração simplificada de exportação","","","","",""})

aPHelpPor := {"Selecione o tipo do documento de exportação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_INDDOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_NUMDE","C",12,0,"Num Dec","Num Dec","Num Dec",;
		"Numero da declaracao","Numero da declaracao","Numero da declaracao","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Numero da declaração de exportação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_NUMDE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_DTDE","D",8,0,"Dt Declara","Dt Declara","Dt Declara",;
		"Data da declaracao","Data da declaracao","Data da declaracao","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data da declaração de exportação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DTDE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_NATEXP","C",1,0,"Nat Exp","Nat Exp","Nat Exp",;
		"Natureza da Exportacao","Natureza da Exportacao","Natureza da Exportacao","",;
		'Pertence(" 01")',X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","0=Exportação Direta;1=Exportação Indireta",;
		"0=Exportação Direta;1=Exportação Indireta",;
		"0=Exportação Direta;1=Exportação Indireta","","","","",""})

aPHelpPor := {"Selecione a natureza da exportação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_NATEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_NRREG","C",12,0,"Nr Registro","Nr Registro","Nr Registro",;
		"Numero Registro de Exp","Numero Registro de Exp","Numero Registro de Exp","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Numero do registro de exportacao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DTREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_DTREG","D",8,0,"Dt Registro","Dt Registro","Dt Registro",;
		"Data Registro Exp","Data Registro Exp","Data Registro Exp","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data do registro de exportação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DTREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_CHCEMB","C",16,0,"Nr Conhec","Nr Conhec","Nr Conhec",;
		"Conhecimento Embarque","Conhecimento Embarque","Conhecimento Embarque","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Numero do conhecimento de Embarque"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_CHCEMB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_DTCHC","D",8,0,"Data Conhec","Data Conhec","Data Conhec",;
		"Data do Conhecimento","Data do Conhecimento","Data do Conhecimento","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data do Conhecimento de Embarque"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DTCHC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_DTAVB","D",8,0,"Data Averb.","Data Averb.","Data Averb.",;
		"Data da Averbacao","Data da Averbacao","Data da Averbacao","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data da Averbação"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DTAVB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_TPCHC","C",2,0,"Tipo Conhec.","Tipo Conhec.","Tipo Conhec.",;
		"Tp Conhecimento SISCOMEX","Tp Conhecimento SISCOMEX","Tp Conhecimento SISCOMEX","",;
		'ExistCpo("SX5","SV"+M->CDL_TPCHC)',X3_USADO_EMUSO,"","SV",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Tipo de conhecimento, segundo tabela SISCOMEX"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_TPCHC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_PAIS","C",3,0,"Cod Pais","Cod Pais","Cod Pais",;
		"Cod Pais SISCOMEX","Cod Pais SISCOMEX","Cod Pais SISCOMEX","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código do país, segundo tabela SISCOMEX"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_TPCHC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_NRMEMO","C",16,0,"Nr Memorando","Nr Memorando","Nr Memorando",;
		"Numero do memorando","Numero do memorando","Numero do memorando","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Numero do memorando"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_NRMEMO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_FORNEC","C",TamSx3("A2_COD")[1],0,"Cod Fornec.","Cod Fornec.","Cod Fornec.",;
		"Codigo do Fornecedor","Codigo do Fornecedor","Codigo do Fornecedor","@!",;
		'ExistCPO("SA2")',X3_USADO_EMUSO,"","SA2",1,;
		X3_RESER,"","","","N","","","","","","","","","","","001",""})

aPHelpPor := {"Cliente do fornecedor da mercadoria, no caso de exportação indireta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_FORNEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDL","","CDL_LOJFOR","C",TamSx3("A2_LOJA")[1],0,"Loja","Loja","Loja",;
		"Loja do Fornecedor","Loja do Fornecedor","Loja do Fornecedor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","002",""})

aPHelpPor := {"Loja do Fornecedor da mercadoria, no caso de exportacao indireta"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_LOJFOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//

AADD(aSX3,{"CDL","","CDL_DOCORI","C",TamSx3("F1_DOC")[1],0,"Doc.Orig.","Doc.Orig.","Doc.Orig.",;
		"Documento Original","Documento Original","Documento Original","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Número do documento fiscal de en-  ",;
				"trada das mercadorias, no caso de  ",;
				"exportação indireta                "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_DOCORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CDL","","CDL_SERORI","C",TamSx3("F1_SERIE")[1],0,"Ser.Orig.","Ser.Orig.","Ser.Orig.",;
		"Série do Doc. Original","Série do Doc. Original","Série do Doc. Original","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Série do documento fiscal de en-   ",;
				"trada das mercadorias, no caso de  ",;
				"exportação indireta                "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_SERORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_NFEXP","C",TamSX3("FT_NFISCAL")[01],0,"NF Exp.","NF Exp.","NF Exp.",;
		"NF Exportação","NF Exportação","NF Exportação","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Número da nota fiscal de          ",;
				"exportação. Esse campo somente     ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a espécie da nota fiscal de ",;
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
PutHelp("PCDL_NFEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_SEREXP","C",TamSX3("FT_SERIE")[01],0,"Serie Exp.","Serie Exp.","Serie Exp.",;
		"Serie NF Exportação","Serie NF Exportação","Serie NF Exportação","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Série da nota fiscal de           ",;
				"exportação. Esse campo somente     ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a espécie da nota fiscal de ",;
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
PutHelp("PCDL_SEREXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_ESPEXP","C",TamSX3("FT_ESPECIE")[01],0,"Especie","Especie","Especie",;
		"Especie NF Exportação","Especie NF Exportação","Especie NF Exportação","@!",;
		'Vazio() .or. ExistCpo("SX5","42"+M->CDL_ESPEXP)',X3_USADO_EMUSO,"","42",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Espécie da nota fiscal de          ",;
				"exportação. Esse campo somente     ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a espécie da nota fiscal de ",;
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_ESPEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_EMIEXP","D",8,0,"Emissao Exp.","Emissao Exp.","Emissao Exp.",;
		"Emissao NF Exportação","Emissao NF Exportação","Emissao NF Exportação","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Emissão da nota fiscal de         ",;
				"exportação. Esse campo somente     ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a espécie da nota fiscal de ",;
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_EMIEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_CHVEXP","C",TamSX3("FT_CHVNFE")[01],0,"Chv. NFe","Chv. NFe","Chv. NFe",;
		"Chave NF-e Exporta.","Chave NF-e Exporta.","Chave NF-e Exporta.","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Chave da nota fiscal eletrônica de ",;
				"exportação. Esse campo somente     ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a espécie da nota fiscal de ",;
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDL_CHVEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"CDL","","CDL_QTDEXP","N",TamSX3("FT_QUANT")[01],TamSX3("FT_QUANT")[02],"Qtde. Exp.","Qtde. Exp.","Qtde. Exp.",;
		"Qtde. Exportada","Qtde. Exportada","Qtde. Exportada",PesqPict("SFT","FT_QUANT"),;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})
aPHelpPor := 	{"Quantidade efetivamente exportada.",;
				"Esse campo somente                 ",;
				"necessita ser informado para       ",;
				"complementos de remessas com fim   ",;
				"expecífico de exportação e deve    ",;
				"conter a quantidade total dos itens",;
				"que constam na nota fiscal de      ",; 				
				"exportação emitida pela empresa que",; 
				"efetivou o processo de exportação. "}
PutHelp("PCDL_QTDEXP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDR - Complementos Cabeçalho ANFAVEA	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDR","","CDR_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})
                                                                
aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_TPMOV","C",01,"","Tp. movto.","Tipo movim.","Trans. type",;
	"Tipo do movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',;
	X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","",;
	"E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})

aPHelpPor := {"Tipo do movimento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_TPMOV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_DOC","C",nTamDoc,0,"Numero NF","Numero NF","Numero NF",;
		"Numero NF","Numero NF","Numero NF","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESERKEY,"","","","N","","","","","","","","","","","018",""})

aPHelpPor := {"Numero da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_DOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_SERIE","C",TamSX3("FT_SERIE")[01],0,"Serie NF","Serie NF","Serie NF",;
		"Serie NF","Serie NF","Serie NF","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Serie da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_SERIE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_ESPEC","C",TamSX3("FT_ESPECIE")[01],0,"Especie","Especie","Especie",;
		"Especie do documento","Especie do documento","Especie do documento","@!",;
		'Vazio() .or. ExistCpo("SX5","42"+M->CDR_ESPEC)',X3_USADO_EMUSO,"","42",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Especie do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_ESPEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_CLIFOR","C",nTamCli,0,"Cli/For","Cli/For","Cli/For",;
		"Cliente / Fornecedor","Cliente / Fornecedor","Cliente / Fornecedor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","001",""})

aPHelpPor := {"Cliente / Fornecedor do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_CLIFOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_LOJA","C",nTamLoja,0,"Loja","Loja","Loja",;
		"Loja do Cliente","Loja do Cliente","Loja do Cliente","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","002",""})

aPHelpPor := {"Loja do Cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_LOJA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_VERSAO","C",02,0,"Versao","Versao","Versao",;
		"Versao do Documento","Versao do Documento","Versao do Documento","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Versao do Documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_VERSAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_CDTRAN","C",20,0,"Cód. Transm.","Cód. Transm.","Cód. Transm.",;
		"Código do Transmissor","Código do Transmissor","Código do Transmissor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código Interno do Transmissor"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_CDTRAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_NMTRAN","C",20,0,"Nome Transm.","Nome Transm.","Nome Transm.",;
		"Nome do Transmissor","Nome do Transmissor","Nome do Transmissor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Nome do Transmissor"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_NMTRAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_CDRECP","C",20,0,"Cód. Recep.","Cód. Recep.","Cód. Recep.",;
		"Código do Receptor","Código do Receptor","Código do Receptor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código Interno do Receptor"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_CDRECP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_NMRECP","C",20,0,"Nome Recep.","Nome Recep.","Nome Recep.",;
		"Nome do Receptor","Nome do Receptor","Nome do Receptor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Nome do Receptor"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_NMRECP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_CDENT","C",4,0,"Cód. Entrega","Cód. Entrega","Cód. Entrega",;
		"Cód. Fábrica de Entrega","Cód. Fábrica de Entrega","Cód. Fábrica de Entrega","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código da Fábrica de Entrega"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_CDENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_DTENT","D",8,0,"Dt Entrega","Dt Entrega","Dt Entrega",;
		"Data da previsão entrega","Data da previsão entrega","Data da previsão entrega","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data da previsão de entrega"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_DTENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDR","","CDR_NUMINV","C",20,0,"Nr Invoice","Nr Invoice","Nr Invoice",;
		"Número da Invoice","Número da Invoice","Número da Invoice","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Número da Invoice"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDR_NUMINV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CDS - Complementos itens ANFAVEA	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CDS","","CDS_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})
                                                                
aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_TPMOV","C",01,"","Tp. movto.","Tipo movim.","Trans. type",;
	"Tipo do movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',;
	X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","",;
	"E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})

aPHelpPor := {"Tipo do movimento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_TPMOV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_DOC","C",nTamDoc,0,"Numero NF","Numero NF","Numero NF",;
		"Numero NF","Numero NF","Numero NF","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESERKEY,"","","","N","","","","","","","","","","","018",""})

aPHelpPor := {"Numero da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_DOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_SERIE","C",TamSX3("FT_SERIE")[01],0,"Serie NF","Serie NF","Serie NF",;
		"Serie NF","Serie NF","Serie NF","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Serie da NF"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_SERIE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_ESPEC","C",TamSX3("FT_ESPECIE")[01],0,"Especie","Especie","Especie",;
		"Especie do documento","Especie do documento","Especie do documento","@!",;
		'Vazio() .or. ExistCpo("SX5","42"+M->CDS_ESPEC)',X3_USADO_EMUSO,"","42",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Especie do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_ESPEC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_CLIFOR","C",nTamCli,0,"Cli/For","Cli/For","Cli/For",;
		"Cliente / Fornecedor","Cliente / Fornecedor","Cliente / Fornecedor","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","001",""})

aPHelpPor := {"Cliente / Fornecedor do documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_CLIFOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_LOJA","C",nTamLoja,0,"Loja","Loja","Loja",;
		"Loja do Cliente","Loja do Cliente","Loja do Cliente","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","002",""})

aPHelpPor := {"Loja do Cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_LOJA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_ITEM","C",TamSX3("FT_ITEM")[01],0,"Item","Item","Item",;
	"Item no documento","Item en documento","Document item","@!","",;
	X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","",""})

aPHelpPor := {"Item no Documento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_ITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_PRODUT","C",nTamProd,"","Produto","Produto","Produto",;
	"Código do Produto","Código do Produto","Código do Produto","@!",'ExistCpo("SB1")',;
	X3_USADO_EMUSO,"","SB1","1",;
	X3_RESER,"","","","N","V","R","","","","","","","","","030",""})

aPHelpPor := {"Código do Produto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_PRODUT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//

AADD(aSX3,{"CDS","","CDS_PEDCOM","C",12,0,"Ped. Compra","Ped. Compra","Ped. Compra",;
		"Pedido de Compra","Pedido de Compra","Pedido de Compra","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Pedido de Compra"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_PEDCOM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_SGLPED","C",2,0,"Sigla Pedido","Sigla Pedido","Sigla Pedido",;
		"Sigla Pedido de Compra","Sigla Pedido de Compra","Sigla Pedido de Compra","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Sigla do Pedido de Compra"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_SGLPED",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_SEPPEN","C",10,0,"Seppen","Seppen","Seppen",;
		"Alt. Técnica Item/Seppen","Alt. Técnica Item/Seppen","Alt. Técnica Item/Seppen","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Alteração Técnica do Item ou Seppen"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_SEPPEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_TPFORN","C",1,0,"Tp Forn.","Tp Forn.","Tp Forn.",;
		"Tipo de Fornecimento","Tipo de Fornecimento","Tipo de Fornecimento","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Tipo de Fornecimento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_TPFORN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_UM","C",3,0,"Unid. Med.","Unid. Med.","Unid. Med.",;
		"Unidade de medida","Unidade de medida","Unidade de medida","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Unidade de medida"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_UM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_DTVALI","D",8,0,"Dt Validade","Dt Validade","Dt Validade",;
		"Data de Validade Desenho","Data de Validade Desenho","Data de Validade Desenho","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data de Validade do Desenho"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_DTVALI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_PEDREV","C",13,0,"Ped. Revenda","Ped. Revenda","Ped. Revenda",;
		"Pedido de Revenda","Pedido de Revenda","Pedido de Revenda","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Pedido de Revenda"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_PEDREV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_CDPAIS","C",4,0,"Cód. País","Cód. País","Cód. País",;
		"Código do País","Código do País","Código do País","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código do País"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_CDPAIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_PBRUTO","N",TAMSX3("B1_PESO")[1],TAMSX3("B1_PESO")[2],"Peso bruto","Peso bruto","Gross Weight",;
	"Peso bruto em quilos","Peso bruto en kilos","Gross weight in kilogram",;
	"@E 999999.9999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,;
	"","","","N","A","R","","","","","","","","","",""})

aPHelpPor := {"Peso Bruto"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_PBRUTO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_PLIQUI","N",TAMSX3("B1_PESO")[1],TAMSX3("B1_PESO")[2],"Peso liquido","Peso neto","Net Weight",;
	"Peso liquido em quilos","Peso neto en kilos","Net weight in kilograms",;
	"@E 999999.9999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,;
	"","","","N","A","R","","","","","","","","","",""})

aPHelpPor := {"Peso Líquido"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_PLIQUI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_TPCHAM","C",3,0,"Tp Chamada","Tp Chamada","Tp Chamada",;
		"Tipo Chamada","Tipo Chamada","Tipo Chamada","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","JIT=JIT;KB =Kanban;SEQ=Sequenciado;CKD=Exportação;PeA=PeA",;
		"JIT=JIT;KB =Kanban;SEQ=Sequenciado;CKD=Exportação;PeA=PeA",;
		"JIT=JIT;KB =Kanban;SEQ=Sequenciado;CKD=Exportação;PeA=PeA","","","","",""})

aPHelpPor := {"Tipo de Chamada"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_TPCHAM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_NUMCHA","C",14,0,"Nr Chamada","Nr Chamada","Nr Chamada",;
		"Número da Chamada","Número da Chamada","Número da Chamada","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Número da Chamada"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_NUMCHA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_DTCHAM","C",12,0,"Dt Chamada","Dt Chamada","Dt Chamada",;
		"Data / Hora da Chamada","Data / Hora da Chamada","Data / Hora da Chamada","",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Data / Hora da Chamada"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_DTCHAM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_QTDEMB","N",TamSX3("FT_QUANT")[01],TamSX3("FT_QUANT")[02],"Qtde. Emb.","Qtde. Emb.","Qtde. Emb.",;
		"Qtde. Embalagens","Qtde. Embalagens","Qtde. Embalagens",PesqPict("SFT","FT_QUANT"),;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := 	{"Quantidade de embalagens da chamada."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_QTDEMB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_QTDIT","N",TamSX3("FT_QUANT")[01],TamSX3("FT_QUANT")[02],"Qtde. Itens","Qtde. Itens","Qtde. Itens",;
		"Qtde. Itens","Qtde. Itens","Qtde. Itens",PesqPict("SFT","FT_QUANT"),;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := 	{"Quantidade de itens da chamada."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_QTDIT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_LOCENT","C",7,0,"Local Entrega","Local Entrega","Local Entrega",;
		"Local de Entrega","Local de Entrega","Local de Entrega","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Local de Entrega"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_LOCENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_PTUSO","C",15,0,"Ponto Uso","Ponto Uso","Ponto Uso",;
		"Ponto de Uso","Ponto de Uso","Ponto de Uso","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Ponto de Uso"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_PTUSO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_TPTRAN","C",4,0,"Tp Trans.","Tp Trans.","Tp Trans.",;
		"Tipo de Transporte","Tipo de Transporte","Tipo de Transporte","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Tipo de Transporte"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_TPFORN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_LOTE","C",16,0,"Lote","Lote","Lote",;
		"Lote de Produção","Lote de Produção","Lote de Produção","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Lote de Produção / corrida"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_LOTE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_CPI","C",3,0,"CPI","CPI","CPI",;
		"Controle Ini. Produção","Controle Ini. Produção","Controle Ini. Produção","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Controle Inicial de Produção"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_CPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_NFEMB","C",nTamDoc,0,"Num NF Emb","Num NF Emb","Num NF Emb",;
		"Numero NF Embalagem","Numero NF Embalagem","Numero NF Embalagem","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","018",""})

aPHelpPor := {"Numero NF de Embalagem associada"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_NFEMB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_SEREMB","C",TamSX3("FT_SERIE")[01],0,"Ser NF Emb","Ser NF Emb","Ser NF Emb",;
		"Serie NF Embalagem","Serie NF Embalagem","Serie NF Embalagem","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Serie da NF de Embalagem associada"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDS_SEREMB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_CDEMB","C",30,0,"Cód. Emb","Cód. Emb","Cód. Emb",;
		"Código da embalagem","Código da embalagem","Código da embalagem","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código da embalagem"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_CDEMB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_AUTFAT","C",30,0,"Aut. Fat.","Aut. Fat.","Aut. Fat.",;
		"Aut. Faturamento","Aut. Faturamento","Aut. Faturamento","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Autorização de faturamento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_AUTFAT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CDS","","CDS_CDITEM","C",30,0,"Cód. Item Cli","Cód. Item Cli","Cód. Item Cli",;
		"Código do item do cliente","Código do item do cliente","Código do item do cliente","@!",;
		"",X3_USADO_EMUSO,"","",1,;
		X3_RESER,"","","","N","","","","","","","","","","","",""})

aPHelpPor := {"Código do item do cliente"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor  
PutHelp("PCDS_CDITEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SFU -                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"SFU","01","FU_FILIAL","C","2","","Filial","Sucursal","Branch","Filial do sistema","Sucursal del sistema","System branch","","","","","","1","","","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","02","FU_TIPOMOV","C","1","","Tipo movim.","Tipo movim.","Trans. Type","Tipo de movimento","Tipo de movimiento","Transaction Type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","","",""})
AADD(aSX3,{"SFU","03","FU_DOC","C",nTamDoc,"","Numero NF","Numero Fact.","Inv. Number","Numero da NF","Numero de la Fact.","Invoice Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"SFU","04","FU_SERIE","C","3","","Serie NF","Serie Fact.","Inv. Series","Serie da NF","Serie de la Fact.","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","05","FU_ESPECIE","C","5","","Especie NF","Especie Fact","Inv. Type","Especie da NF","Tipo de Fact.","Invoice Type","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","06","FU_CLIFOR","C",nTamCli,"","Cli/For","Cl./Prov.","Cust./Sup.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"SFU","07","FU_LOJA","C",nTamLoja,"","Codigo loja","Cod. tienda","Unit Code","Codigo da loja do For/Cli","Cod Tda Prov/Cli","Supp/Cust Unit Code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"SFU","08","FU_ITEM","C","4","","Num. item","Nº item","Item number","Numero do item documento","Nº del item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","S","A","R","","","","","","","","",""})
If dbSeek("FU_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("SFU"$cAlias)
		cAlias += " / "
		cAlias += "SFU"
		aAdd(aArqUpd,"SFU")
	EndIf
Else
	AADD(aSX3,{"SFU","09","FU_COD","C",nTamProd,"","Cod.prod.","Cod. prod.","Product code","Codigo do produto","Codigo del producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","S","A","R","","","","","","","","",""})
EndIf
If dbSeek("FU_TPCLASS") .And. !Empty(SX3->X3_RELACAO)
	RecLock("SX3",.F.) 
	SX3->X3_RELACAO := ""
	MsUnLock()
	If !("SFU"$cAlias)
		cAlias += " / "
		cAlias += "SFU"
		aAdd(aArqUpd,"SFU")
	EndIf
Else
	AADD(aSX3,{"SFU","10","FU_TPCLASS","C","1","","Tp. class.","Tipo clase","Class. type","Tipo classe de consumo","Tipo clase de consumo","Consumption class type","","",X3_USADO_EMUSO,"","","1","","","","","N","A","R","","","","","","","","",""})
EndIf
AADD(aSX3,{"SFU","11","FU_CLASCON","C","2","","Classe cons.","Clase cons.","Cons. Class","Classe de consumo","Clase de consumo","Consumption Class","99",'ExistCpo("CC5","4"+M->FU_CLASCON)',X3_USADO_EMUSO,"","CC5","1","","","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFU","12","FU_GRPCLAS","C","1","","Grp. class.","Grupo clasif","Class. Group","Grupo da classificação","Grupo de clasificacion","Classification group","@!",'ExistCpo("CC4")',X3_USADO_EMUSO,"","CC4","1","","","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","13","FU_CLASSIF","C","2","","Classifica","Clasifica","Classif.","Codigo de classificação","Codigo de clasificacion","Classification code","99",'ExistCpo("CC4",GDFieldGet("FU_GRPCLAS")+M->FU_CLASSIF)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","14","FU_VALTERC","N","14","2","Val. terc.","Val. terc.","Third p.val.","Valor cobrado terceiros","Valor cobrado terceros","Val. charged  third party","@E 999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","15","FU_TIPOREC","C","1","","Tipo rec.","Tipo ingreso","Rev. type","Tipo de receita","Tipo de ingreso","Revenue type","9",'Pertence(" 01")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Propria;1=Terceiros","0=Propios;1=Terceros","0=Own;1=Third parties","","","","",""})
AADD(aSX3,{"SFU","16","FU_RECEP","C",nTamCli,"","Recep. rec.","Recep. ingr.","Inc. Rec.","Receptor da receita","Receptor de ingresos","Income recipient","@!",'ExistCpo("SA1")',X3_USADO_EMUSO,"","SA1","1","","","","","N","A","R","","","","","","","","","001",""})
AADD(aSX3,{"SFU","17","FU_LOJAREC","C",nTamLoja,"","Loja recep.","Tienda rec.","Rec. Unit","Loja do receptor receita","Tienda receptor ingresos","Inc. rec. unit","@!",'ExistCpo("SA1",GDFieldGet("FU_RECEP")+M->FU_LOJAREC)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002",""})
AADD(aSX3,{"SFU","18","FU_CONSTOT","N","10","","Cons. total","Cons. total","Total Cons.","Consumo total KWH","Consumo total KWH","Total Consumption KWH","@E 9999999999","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","19","FU_VOL115","C","15","","Vol.Cv.115","Vol.Cv.115","Agr.115 Vol.","Volume Convenio 115/03","Volumen Convenio 115/03","Agreement 115/03 Volume","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","20","FU_CHV115","C","32","","Chave 115","Clave 115","Agr.115 Vol.","Chave Convenio 115","Clave Convenio 115","Agreement 115/03 Key","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","",""})
AADD(aSX3,{"SFU","21","FU_CLASSIT","C","2","","Class. Item","Class. Item","Class. Item","Classificacao do Item","Classificacao do Item","Classificacao do Item","@!","Vazio() .Or. ExistCpo('SX5','S5'+M->FU_CLASSIT)",X3_USADO_EMUSO,"","S5","1","","","","","N","","","","","","","","","","","",""})

//eÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SFX -                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"SFX","01","FX_FILIAL","C","2","","Filial","Sucursal","Branch","Filial do sistema","Sucursal del sistema","System branch","","","","","","1","","","","","N","V","R","","","","","","","","",""})
AADD(aSX3,{"SFX","02","FX_TIPOMOV","C","1","","Tipo movim.","Tipo movim.","Trans. Type","Tipo de movimento","Tipo de movimiento","Transaction Type","",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","",'Pertence ("ES")',"E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","","",""})
AADD(aSX3,{"SFX","03","FX_DOC","C",nTamDoc,"","Numero NF","Numero Fact.","Inv. Number","Numero da Nota Fiscal","Numero de Factura","Invoice Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","V","R","","","","","","","","","018",""})
AADD(aSX3,{"SFX","04","FX_SERIE","C","3","","Serie NF","Serie Fact.","Inv. Series","Serie da nota fiscal","Serie de factura","Invoice Series","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"SFX","05","FX_ESPECIE","C","5","","Especie NF","Tipo Fact.","Inv. Type","Especie da NF","Tipo de Fact.","Invoice Type","","",X3_USADO_EMUSO,"","42","1","","","","","S","V","R","","","","","","","","",""})
AADD(aSX3,{"SFX","06","FX_CLIFOR","C",nTamCli,"","Cli/For","Cl./Prov.","Cust./Sup.","Cliente/fornecedor","Cliente/proveedor","Customer/supplier","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
AADD(aSX3,{"SFX","07","FX_LOJA","C",nTamLoja,"","Codigo loja","Cod. tienda","Unit Code","Loja cliente/fornecedor","Tienda cliente/proveedor","Customer/supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
AADD(aSX3,{"SFX","08","FX_ITEM","C","4","","Num. item","Num. item","Item number","Numero do item documento","Numero de item documento","Document item number","@!","",X3_USADO_EMUSO,"","SFTFIL","1","","","","","S","A","R","","","","","","","","",""})
If dbSeek("FX_COD") .And. SX3->X3_TAMANHO<>nTamProd
	RecLock("SX3",.F.) 
	SX3->X3_TAMANHO := nTamProd
	MsUnLock()
	If !("SFX"$cAlias)
		cAlias += " / "
		cAlias += "SFX"
		aAdd(aArqUpd,"SFX")
	EndIf
Else
	AADD(aSX3,{"SFX","09","FX_COD","C",nTamProd,"","Cod.prod.","Cod.prod.","Product code","Codigo do produto","Codigo de producto","Product code","@!",'ExistCpo("SB1")',X3_USADO_EMUSO,"","SB1","1","","","","","S","A","R","","","","","","","","",""})
EndIf
If dbSeek("FX_TPCLASS") .And. !Empty(SX3->X3_RELACAO)
	RecLock("SX3",.F.) 
	SX3->X3_RELACAO := ""
	MsUnLock()
	If !("SFX"$cAlias)
		cAlias += " / "
		cAlias += "SFX"
		aAdd(aArqUpd,"SFX")
	EndIf
Else
	AADD(aSX3,{"SFX","10","FX_TPCLASS","C","1","","Tp. class.","Tp. clas.","Class. type","Tipo de classe de consumo","Tipo de clase de consumo","Cons. class type","","",X3_USADO_EMUSO,"","","1","","","","","N","A","R","","","","","","","","",""})
EndIf
AADD(aSX3,{"SFX","11","FX_CLASCON","C","2","","Classe cons.","Clase cons.","Cons. class","Classe de consumo","Clase de consumo","Consumption class","99",'ExistCpo("CC5","3"+M->FX_CLASCON)',X3_USADO_EMUSO,"","CC5","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","12","FX_GRPCLAS","C","1","","Grp. class.","Grupo clasif","Class. Group","Grupo da classificação","Grupo de clasificacion","Classification group","@!",'ExistCpo("CC4")',X3_USADO_EMUSO,"","CC4","1","","","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","13","FX_CLASSIF","C","2","","Classifica","Clasifica","Classif.","Codigo de classificação","Codigo de clasificacion","Classification code","99",'ExistCpo("CC4",GDFieldGet("FX_GRPCLAS")+M->FX_CLASSIF)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","14","FX_VALTERC","N","14","2","Val. terc.","Val. terc.","Third p.val.","Valor cobrado terceiros","Valor cobrado terceros","Val. charged  third party","@E 99,999,999,999.99","Positivo()",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","15","FX_TIPOREC","C","1","","Tipo rec.","Tipo ingreso","Inc. Type","Tipo de receita","Tipo de ingreso","Income Type","9",'Pertence(" 0123459")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","0=Serv.Prestados;1=Cob.Debito;2=Venda Mercador.;3=Pre-pago;4=Outras proprias;5=Co-faturamento;9=Outras terceiros","0=Serv. prestados;1=Cob. debito;2=Venta mercaderia.;3=Prepago;4=Otras propias;5=Co-facturacion;9=Otras terceros","0=Serv.Provided;1=Debt Collection;2=Market Sales;3=Pre-paid;4=Other;5=Co-invoicing;9=Other third-parties","","","",""})
AADD(aSX3,{"SFX","16","FX_RECEP","C",nTamCli,"","Recep. rec.","Recep. ingr.","Inc. Rec.","Receptor da receita","Receptor de ingresos","Income recipient","@!",'ExistCpo("SA1")',X3_USADO_EMUSO,"","SA1","1","","","","","N","A","R","","","","","","","","","001",""})
AADD(aSX3,{"SFX","17","FX_LOJAREC","C",nTamLoja,"","Loja recep.","Tienda rec.","Rec. Unit","Loja do receptor receita","Tienda receptor ingresos","Inc. rec. unit","@!",'ExistCpo("SA1",GDFieldGet("FX_RECEP")+M->FX_LOJAREC)',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","002",""})
AADD(aSX3,{"SFX","18","FX_TIPSERV","C","1","","Tipo serviço","Tipo servici","Serv. Type","Tipo de serviço prestado","Tipo de servicio prestado","Type of service rendered","",'Pertence(" 012349")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","0=Telefonia;1=Comunicação dados;2=TV assinatura;3=Internet;4=Multimidia;9=Outros","0=Telefonia;1=Comunicacion datos;2=TV paga;3=Internet;4=Multimedio;9=Otros","0=Telephony;1=Data communication;2=Subscription TV;3=Internet;4=Multimedia;9=Other","","","",""})
AADD(aSX3,{"SFX","19","FX_DTINI","D","8","","Ini.pst.serv","Ini.pst.serv","Beg srv rend","Inicio prestação serviço","Inicio prestac. servicio","Begin. of serv rendering","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","20","FX_DTFIM","D","8","","Fin.pst.serv","Fin.pst.serv","End srv rend","Termino prestação serviço","Termino prestacion servic","End of service rendering","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","21","FX_PERFIS","C","7","","Per. fiscal","Per. fiscal","Fiscal Per.","Periodo Fiscal","Periodo Fiscal","Fiscal Period","@R 99/9999","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","22","FX_AREATER","C","2","","Cod. area","Cod. area","Area code","Codigo de area","Codigo de area","Area code","99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","23","FX_TERMINA","C","10","","Num. term.","Num. term.","Term. number","Numero terminal faturado","Numero terminal facturado","Nbr of terminal invoiced","","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","24","FX_VOL115","C","15","","Vol.Cv.115","Vol.Cv.115","Agr.115 Vol.","Volume Convenio 115/03","Volumen Convenio 115/03","Agreement 115/03 Volume","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})
AADD(aSX3,{"SFX","25","FX_CHV115","C","32","","Chave 115","Clave 115","Key 115","Chave Convenio 115/03","Clave Convenio 115/03","Agreement 115/03 Key","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AIF - Historico de Alteracoes Cli/For, Produtos e Transportadoras ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"AIF","01","AIF_FILIAL"	,"C","2","","Filial"		,"Sucursal"		,"Branch"		,"Filial do sistema"			,"Sucursal del sistema"					,"System branch"				,""		,"","","","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Filial do Sistema."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","02","AIF_FILTAB"	,"C","2","","Filial Tab."	,"Sucursal Tab.","Branch Tab."	,"Filial da Tabela SA1/SA2"		,"Filial da Tabela SA1/SA2"				,"Branch of the table"			,""		,"",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Código da filial referente a tabela SA1/SA2."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_FILTAB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","03","AIF_TABELA"	,"C","3","","Tabela"		,"Tabla"		,"Table"		,"Alias da Tabela (SA1/SA2)"	,"Alias de la Tabla SA1/SA2"			,"Alias of the table"			,"@!"	,"",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Código da Tabela (SA1/SA2)."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_TABELA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","04","AIF_CODIGO"	,"C",nTamCli,"","Cli/For"		,"Cl./Prov."	,"Cust./Sup."	,"Cliente/fornecedor"			,"Cliente/proveedor"					,"Customer/supplier"			,"@!"	,"",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","001",""})
aPHelpPor := {"Código do cliente/fornecedor."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","05","AIF_LOJA"	,"C",nTamLoja,"","Codigo Loja"	,"Cod. tienda"	,"Unit Code"	,"Loja Cliente/Fornecedor"		,"Tienda cliente/proveedor"				,"Customer/supplier unit"		,"@!"	,"",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","V","R","","","","","","","","","002",""})
aPHelpPor := {"Loja do cliente/fornecedor."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_LOJA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","06","AIF_CODPRO"	,"C",nTamProd,"","Cod. prod."	,"Cod. prod."	,"Product code"	,"Codigo do produto"			,"Codigo del producto"					,"Product code"					,"@!"	,"",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","A","R","","","","","","","","","030",""})
aPHelpPor := {"Código do produto que foi alterado."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_CODPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","07","AIF_TRANSP"	,"C",TamSx3("A4_COD")[1],"","Transp."		,"Transp."		,"Carrier"		,"Codigo da Transportadora"		,"Codigo del Transportador"			,"Carrier Code"			,"@!"	,"",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Código da transportadora que foi alterado."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_TRANSP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","08","AIF_CAMPO"	,"C","10","","Campo"		,"Campo"		,"Field"		,"Campo alterado"				,"Campo modificado"						,"Modified Field"				,"@!"	,"",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Nome do campo que sofreu alteração (ex.: A1_END, A1_TEL, A2_END, etc)."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_CAMPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","09","AIF_CONTEU"	,"C","60","","Conteudo"		,"Contenido"	,"Content"		,"Conteudo antes alteracao"		,"Contiene antes de la modificacion"	,"Content before alteration"	,"@!"	,"",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Conteúdo do campo antes da alteração."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_CONTEU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","10","AIF_DATA"	,"D","08","","Data"			,"Fecha"		,"Date"			,"Data da Alteracao"			,"Fecha del cambio"						,"Date of the alteration"		,""		,"",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Data em que a alteração foi feita."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_DATA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

AADD(aSX3,{"AIF","11","AIF_HORA"	,"C","05","","Hora"			,"Horas"		,"Hour"			,"Hora da Alteracao"			,"Hora de cambio"						,"Hour of the alteration"		,"99:99","",X3_USADO_EMUSO,"","","1","","","","","N","V","R","","","","","","","","",""})
aPHelpPor := {"Hora em que a alteração foi feita."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("AIF_HORA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CDN - Tabela de relacionamento Cod.ISS com Cod.Iss LC 116/03 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CDN_FILIAL
AADD(aSX3,{"CDN",cOrdem,"CDN_FILIAL","C",02,0,;
"Filial","Filial","Filial",;
"Filial do sistema","Filial do sistema","Filial do sistema",;
"@!",'',X3_USADO_NAOUSADO,;
"","",1,"","","",;
"S","N","A",;
"R","","",;
"","","",;                    
"","","",;
"",""})          
aPHelpPor := 	{"Filial do sistema"}
aPHelpEng := aPHelpSpa := aPHelpPor                        
PutHelp("PCDN_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

//CDN_CODISS
AADD(aSX3,{"CDN",cOrdem,"CDN_CODISS","C",TAMSX3("B1_CODISS")[1],0,;
"Cod.ISS","Cod.ISS","Cod.ISS",;
"Cod.Serv.ISS","Cod.Serv.ISS","Cod.Serv.ISS",;
"@!","",X3_USADO_EMUSO,;
"","60",1,;
X3_RESER,"","",;
"S","S","A",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor := 	{"Cod.de Serviço ISS"}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCDN_CODISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDN_CODISS
AADD(aSX3,{"CDN",cOrdem,"CDN_CODLST","C",04,0,;
"Cod.LST","Cod.LST","Cod.LST",;
"Cod.Serv. LC116/03","Cod.Serv. LC116/03","Cod.Serv. LC116/03",;
"@!","",X3_USADO_EMUSO,;
"","",1,;
X3_RESER,"","",;
"S","S","A",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor := {"Codigo de Serviço segundo ",;
				"Lei Complementar 116/03"}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCDN_CODLST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDN_DESCR
AADD(aSX3,{"CDN",cOrdem,"CDN_DESCR","C",60,0,;
"Descrição","Descrição","Descrição",;
"Descr. Serviço","Descr. Serviço","Descr. Serviço",;
"@!","",X3_USADO_EMUSO,;
"","",1,;
X3_RESER,"","",;
"S","S","A",;
"R","","",;
"","","",;
"","","",;
"",""})
aPHelpPor := 	{"Descrição do Serviço"}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCDN_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CDO - Ajustes Manuais da apuração de ICMS                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CDO_FILIAL
AADD(aSX3,{"CDO",cOrdem,"CDO_FILIAL","C",02,0,;
"Filial","Filial","Filial",;
"Filial do sistema","Filial do sistema","Filial do sistema",;
"@!",'',X3_USADO_NAOUSADO,;
"","",1,"","","",;
"S","N","A",;
"R","","",;
"","","",;                    
"","","",;
"",""})          
aPHelpPor := 	{"Filial do sistema"}
aPHelpEng := aPHelpSpa := aPHelpPor                        
PutHelp("PCDN_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

//CDO_CODAJU
AADD(aSX3,{"CDO",cOrdem,"CDO_CODAJU","C",08,0,;
"Cod.Ajuste","Cod.Ajuste","Cod.Ajuste",;
"Codigo do Ajuste","Codigo do Ajuste","Codigo do Ajuste",;
"@!","",X3_USADO_USADOKEY,;
"","",1,;
X3_RESERKEY,"","",;
"","S","V",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor :=	{"Código do Ajuste, conforme publicado ",;
 	  			 "no Ato Cotepe 09/2008                "}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCDO_CODAJU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_UF
AADD(aSX3,{"CDO",cOrdem,"CDO_UF","C",2,0,"UF Ajuste","UF Ajuste","UF Ajuste",;
		"UF Ajuste","UF Ajuste","UF Ajuste",;
		"@!",'CODCDO().AND.ExistCpo("SX5","12"+M->CDO_UF).And.EXISTCHAV("CDO",M->CDO_CODAJU)',;
		X3_USADO_USADOKEY,"","12",1,X3_RESERKEY,"","","","S","A","R",X3_OBRIGATORIO,;
		"","","","","","","",""})

aPHelpPor := {"UF do ajuste de apuracao"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_TPAPUR
AADD(aSX3,{"CDO",cOrdem,"CDO_TPAPUR","C",1,0,"Tipo Apur","Tipo Apur","Tipo Apur",;
		"Tipo de Apuração","Tipo de Apuração","Tipo de Apuração",;
		"@!",'CODCDO().AND.Pertence("01").And.EXISTCHAV("CDO",M->CDO_CODAJU)',;
		X3_USADO_USADOKEY,"","",1,X3_RESERKEY,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"0=ICMS;1=ICMS ST","0=ICMS;1=ICMS ST","0=ICMS;1=ICMS ST",;
		"","","","",""})

aPHelpPor := {"Selecione o tipo de apuração"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_TPAPUR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_UTILI
AADD(aSX3,{"CDO",cOrdem,"CDO_UTILI","C",1,0,"Util.","Util.","Util.",;
		"Utilização","Utilização","Utilização",;
		"@!",'CODCDO().AND.Pertence("012345").And.EXISTCHAV("CDO",M->CDO_CODAJU)',;
		X3_USADO_USADOKEY,"","",1,X3_RESERKEY,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"0=Outros Debitos;1=Estorno de Creditos;2=Outros Creditos;3=Estorno de Debitos;4=Deduções;5=Debitos Especiais",;
		"0=Outros Debitos;1=Estorno de Creditos;2=Outros Creditos;3=Estorno de Debitos;4=Deduções;5=Debitos Especiais",;
		"0=Outros Debitos;1=Estorno de Creditos;2=Outros Creditos;3=Estorno de Debitos;4=Deduções;5=Debitos Especiais",;
		"","","","",""})

aPHelpPor := {"Selecione o tipo de utilização"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_UTILI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_SEQUEN
AADD(aSX3,{"CDO",cOrdem,"CDO_SEQUEN","C",04,0,;
"Sequencia","Sequencia","Sequencia",;
"Sequencia","Sequencia","Sequencia",;
"@!",'CODCDO().And.EXISTCHAV("CDO",M->CDO_CODAJU)',X3_USADO_USADOKEY,;
"","",1,;
X3_RESERKEY,"","",;
"","N","A",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor :=	{"Sequencia do ajuste"}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCDO_SEQUEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_DESCR
AADD(aSX3,{"CDO",cOrdem,"CDO_DESCR","C",47,0,"Descrição","Descrição","Descrição",;
		"Descrição do ajuste","Descrição do ajuste","Descrição do ajuste",;
		"@!",'',;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
		"","","","","","","",""})

aPHelpPor := {"Descrição do ajuste"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_DESCD
AADD(aSX3,{"CDO","","CDO_DESCD","M",999,0,"Descr. Det.","Descr. Det.","Descr. Det.",;
		"Descrição Detalhada","Descrição Detalhada","Descrição Detalhada",;
		"@!",'',;
		X3_USADO_EMUSO,"IIF(INCLUI,'',MSMM(CDO->CDO_DESCR2))","",1,X3_RESER,"","","","N","A","V","","",;
		"","","","","","","",""})

aPHelpPor := {"Decrição detalhada do lançamento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_DESCD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_DESCR2
AADD(aSX3,{"CDO","","CDO_DESCR2","C",6,0,"Descr2","Descr2","Descr2",;
		"Descr2","Descr2","Descr2",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESERKEY,"","","","N","A","R","","",;
		"","","","","","","",""})
		
aPHelpPor := {"Decrição detalhada do lançamento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_DESCR2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//CDO_VERSAO
AADD(aSX3,{"CDO","","CDO_VERSAO","C",5,0,"Versao","Versao","Versao",;
		"Versao","Versao","Versao",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESERKEY,"","","","N","V","R","","",;
		"","","","","","","",""})
		
aPHelpPor := {	"Controle de versao do lancamento"	}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCDO_VERSAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CCK                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX3,{"CCK","01","CCK_FILIAL","C",02,0,"Filial","Filial","Filial",;
		"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
		"",X3_USADO_NAOUSADO,"","",1,;
		"","","","","N","","","","","","","","","","","",""})
aPHelpPor := {"Filial do Sistema"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CCK","02","CCK_CODAJU","C",03,0,;
"Cod.Ajuste","Cod.Ajuste","Cod.Ajuste",;
"Codigo do Ajuste","Codigo do Ajuste","Codigo do Ajuste",;
"@!","",X3_USADO_USADOKEY,;
"","",1,;
X3_RESERKEY,"","",;
"","S","V",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor :=	{"Código do Ajuste, conforme publicado ",;
 	  			 "no Ato Cotepe 09/2008                "}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCCK_CODAJU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CCK","03","CCK_DESCR","C",90,0,"Descrição","Descrição","Descrição",;
			"Descrição","Descrição","Descrição",;
			"@!",'',;
			X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","",;
			"","","","","","","",""})
aPHelpPor := {"Decrição"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCK","04","CCK_DESCD","M",999,0,"Descr. Det.","Descr. Det.","Descr. Det.",;
		"Descrição Detalhada","Descrição Detalhada","Descrição Detalhada",;
		"@!",'',;
		X3_USADO_EMUSO,"IIF(INCLUI,'',MSMM(CCK->CCK_DESCR2))","",1,X3_RESER,"","","","N","A","V","","",;
		"","","","","","","",""})
aPHelpPor := {"Decrição detalhada do lançamento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_DESCD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
//
AADD(aSX3,{"CCK","05","CCK_DESCR2","C",6,0,"Descr2","Descr2","Descr2",;
		"Descr2","Descr2","Descr2",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","A","R","","",;
		"","","","","","","",""})
aPHelpPor := {"Decrição detalhada do lançamento"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_DESCR2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CCK","06","CCK_VERSAO","C",5,0,"Versao","Versao","Versao",;
		"Versao","Versao","Versao",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})
		
aPHelpPor := {	"Controle de versao do lancamento"	}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_VERSAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CCK","07","CCK_TPUTI","C",1,0,"Tipo Util.","Tipo Util.","Tipo Util.",;
		"Tipo Utilização","Tipo Utilização","Tipo Utilização",;
		"@!",'CODCCK().AND.Pertence("CD").And.EXISTCHAV("CCK",M->CCK_CODAJU)',;
		X3_USADO_USADOKEY,"","",1,X3_RESERKEY,"","","","S","A","R",X3_OBRIGATORIO,"",;
		"C=Crédito;D=Débito",;
		"C=Crédito;D=Débito",;
		"C=Crédito;D=Débito",;
		"","","","",""})

aPHelpPor := {"Selecione o tipo de utilização"}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PCCK_TPUTI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//
AADD(aSX3,{"CCK","08","CCK_SEQUEN","C",03,0,;
"Sequencia","Sequencia","Sequencia",;
"Sequencia","Sequencia","Sequencia",;
"@!",'CODCCK().And.EXISTCHAV("CCK",M->CCK_CODAJU)',X3_USADO_USADOKEY,;
"","",1,;
X3_RESERKEY,"","",;
"","N","A",;
"R",X3_OBRIGATORIO,"",;
"","","",;
"","","",;
"",""})
aPHelpPor :={"Sequencia do ajuste"}
aPHelpEng := aPHelpSpa := aPHelpPor
PutHelp("PCCK_SEQUEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

// Problema
aPHelpPor := {"A nota fiscal de entrada para ",;
				"exportação indireta não     ",;
				"existe."}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("PA926AchDoc",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
// Solucao
aPHelpPor := {"Somente podem ser lançadas     ",;
				"fiscais que já existam na",;
				"base de dados.         "}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor
PutHelp("SA926AchDoc",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	 

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))) .Or. ;
		   ( IIF(Valtype(aSX3[i,5])=="C",Val(aSX3[i,5]),aSX3[i,5]) <> SX3->X3_TAMANHO )
			lLock := !dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Determina ordem no momento da gravacao                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lLock
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			//
			If !(aSX3[i,1]$cAlias)
				If lSx3
					cAlias += " / "
				EndIf
				cAlias += aSX3[i,1]
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			lSX3	:= .T.
			//Se achou o campo deve dar o reclock com .F. para alterar
			//Caso o contrario o reclock deve ser .T. para criar o campo
			RecLock("SX3",lLock)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					If aEstrut[j] $ "X3_NIVEL/X3_TAMANHO/X3_DECIMAL" .And. Valtype(aSX3[i,j]) == "C"
						FieldPut(FieldPos(aEstrut[j]),Val(aSX3[i,j]))
					Else
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...")
		EndIf
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSX5³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSX5

Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local cFilX5	:= xFilial("SX5")
Local cTexto 	:= ''
Local cAlias 	:= ''

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela de Tipo de Conhecimento - SISCOMEX         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx5,{cFilX5,'SV','01','AWB','AWB','AWB'})
AADD(aSx5,{cFilX5,'SV','02','MAWB','MAWB','MAWB'})
AADD(aSx5,{cFilX5,'SV','03','HAWB','HAWB','HAWB'})
AADD(aSx5,{cFilX5,'SV','04','COMAT','COMAT','COMAT'})
AADD(aSx5,{cFilX5,'SV','06','R.EXPRESSAS','R.EXPRESSAS','R.EXPRESSAS'})
AADD(aSx5,{cFilX5,'SV','07','ETIQ.REXPRESSAS','ETIQ.REXPRESSAS','ETIQ.REXPRESSAS'})
AADD(aSx5,{cFilX5,'SV','08','HR.EXPRESSAS','HR.EXPRESSAS','HR.EXPRESSAS'})
AADD(aSx5,{cFilX5,'SV','09','AV7','AV7','AV7'})
AADD(aSx5,{cFilX5,'SV','10','BL','BL','BL'})
AADD(aSx5,{cFilX5,'SV','11','MBL','MBL','MBL'})
AADD(aSx5,{cFilX5,'SV','12','HBL','HBL','HBL'})
AADD(aSx5,{cFilX5,'SV','13','CRT','CRT','CRT'})
AADD(aSx5,{cFilX5,'SV','14','DSIC','DSIC','DSIC'})
AADD(aSx5,{cFilX5,'SV','16','COMAT BL','COMAT BL','COMAT BL'})
AADD(aSx5,{cFilX5,'SV','17','RWB','RWB','RWB'})
AADD(aSx5,{cFilX5,'SV','18','HRWB','HRWB','HRWB'})
AADD(aSx5,{cFilX5,'SV','19','TIF/DTA','TIF/DTA','TIF/DTA'})
AADD(aSx5,{cFilX5,'SV','20','CP2','CP2','CP2'})
AADD(aSx5,{cFilX5,'SV','91','NAO IATA','NAO IATA','NAO IATA'})
AADD(aSx5,{cFilX5,'SV','92','MNAO IATA','MNAO IATA','MNAO IATA'})
AADD(aSx5,{cFilX5,'SV','93','HNAO IATA','HNAO IATA','HNAO IATA'})
AADD(aSx5,{cFilX5,'SV','99','OUTROS','OUTROS','OUTROS'})

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			If !(aSX5[i,2]$cAlias)
				If lSx5
					cAlias += " / "
				EndIf
				cAlias += aSX5[i,2]
			EndIf
			lSX5	:= .T.
			RecLock("SX5",.T.)
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Tabelas...")
		EndIf
	EndIf
Next i

If lSX5
	cTexto := 'Tabelas genericas atualizadas: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSX6³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSX6

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{	"  ","MV_USASPED","L",;
			"Indica uso do SPED - Fiscal",;
			"Indica uso do SPED - Fiscal",;
			"Indica uso do SPED - Fiscal",;
			"","","","","","","T","T","T","S","S"})
			
AADD(aSx6,{	"  ","MV_COMPFRT","C",;
			"Array com os codigos de componentes que serao", "Array com os codigos de componentes que serao", "Array com os codigos de componentes que serao",;
			"relacionados com registros do DT8, no seguinte ","relacionados com registros do DT8, no seguinte ","relacionados com registros do DT8, no seguinte ",;
			"formato:{'FretePV','SEC/CAT','Despacho','Pedagio'}","formato:{'FretePV','SEC/CAT','Despacho','Pedagio'}","formato:{'FretePV','SEC/CAT','Despacho','Pedagio'}",;
			"{'','','',''}","{'','','',''}","{'','','',''}","S","S"})

AADD(aSx6,{	"  ","MV_MEDICA","C",;
			"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
			"identifica Medicamentos","identifica Medicamentos","identifica Medicamentos",;
			"","","","","","","S","S"})

AADD(aSx6,{	"  ","MV_ARMFOG","C",;
			"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
			"identifica Armas de Fogo","identifica Armas de Fogo","identifica Armas de Fogo",;
			"","","","","","","S","S"})

AADD(aSx6,{	"  ","MV_VEICNV","C",;
			"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
			"identifica Veiculos Novos","identifica Veiculos Novos","identifica Veiculos Novos",;
			"","","","","","","S","S"})
                 
AADD(aSx6,{	"  ","MV_COMBUS","C",;
			"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
			"identifica Combustiveis","identifica Combustiveis","identifica Combustiveis",;
			"","","","","","","S","S"})

AADD(aSx6,{"  ","MV_NGD162","C",;
           "Identifica os CFOP's, que não gera regsitro D162.", "Identifica os CFOP's, que não gera regsitro D162.","Identifica os CFOP's, que não gera regsitro D162.",;
           "","","",;
           "","","","5359/6359","5359/6359","5359/6359","S","S"})

AADD(aSx6,{	"  ","MV_HISTTAB","L",;
			"Habilita (.T.) ou desabilita (.F.) o historico das", "Activa o desactiva la historia de los cambios en el","Enables (.T.) or disables (.F.) the history of",;
			"alteracoes do cadastro de clientes/fornecedores,","registro de clientes / proveedores,","changes in the register of customers / suppliers,",;
			"produtos e transportadora.","productos y transportador.","products and carrier.","F","F","F","S","S"})
			           
AADD(aSx6,{"  ","MV_OPSEMF","C",;
           "Identifica quais os CFOP's, de entrada e saida, ", "Identifica quais os CFOP's, de entrada e saida, ","Identifica quais os CFOP's, de entrada e saida, ",;
           "indicam as operações sem frete.","indicam as operações sem frete.","indicam as operações sem frete.",;
           "","","","","","","S","S"})
		   
AADD(aSx6,{	"  ","MV_CONV115","L",;
			"Identifica se o contribuinte esta enquadrado no ", "Identifica se o contribuinte esta enquadrado no ","Identifica se o contribuinte esta enquadrado no ",;
			"Convenio de ICMS 115/03","Convenio de ICMS 115/03","Convenio de ICMS 115/03",;
			"","","","F","F","F","S","S"})
			
AADD(aSx6,{	"  ","MV_P9SPED","L",;
			"Indica se os arquivos P9AUTOTEXT devem ser  ", "Indica se os arquivos P9AUTOTEXT devem ser  ","Indica se os arquivos P9AUTOTEXT devem ser  ",;
			"processados quando o parametro MV_USASPED   ","processados quando o parametro MV_USASPED   ","processados quando o parametro MV_USASPED   ",;
			"estiver configurado como T (True).          ","estiver configurado como T (True).          ","estiver configurado como T (True).          ",;
			".F.",".F.",".F.","S","S"})
			
AADD(aSx6,{	"  ","MV_EXPIND","C",;
			"CFOPs utilizados para remessa com fim especifico d", "CFOPs utilizados para remessa com fim especifico d","CFOPs utilizados para remessa com fim especifico d",;
			"e exportacao para geracao do Sped-Fiscal.         ","e exportacao para geracao do Sped-Fiscal.          ","e exportacao para geracao do Sped-Fiscal.         ",;
			"                                                  ","                                                   ","                                                  ",;
			"5501/5502/6501/6502","5501/5502/6501/6502","5501/5502/6501/6502","S","S"})

AADD(aSx6,{	"  ","MV_ANFAVEA","C",;
			"Grupos de produtos separados por '/' que ", "Grupos de produtos separados por '/' que ","Grupos de produtos separados por '/' que ",;
			"identifica Complementos ANFAVEA","identifica Complementos ANFAVEA","identifica Complementos ANFAVEA",;
			"","","","","","","S","S"})

AADD(aSx6,{	"  ","MV_ANFPROD","L",;
			"Indica se a tag 'item' do xml terá a inf. ", "Indica se a tag 'item' do xml terá a inf. ","Indica se a tag 'item' do xml terá a inf. ",;
			"da tab. SB1(Cód. Produto), se definido como ","da tab. SB1(Cód. Produto), se definido como ","da tab. SB1(Cód. Produto), se definido como ",;
			".T., ou da tab. CDS (Cód. Item Cliente) ",".T., ou da tab. CDS (Cód. Item Cliente) ",".T., ou da tab. CDS (Cód. Item Cliente) ",;
			".T.",".T.",".T.","S","S"})

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...")
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades: '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSX7³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSX7()

Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cFields := ""
Local cTexto  := ""
Local lSx7	  := .F.

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho da CC7                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX7,{"CC7_CODLAN","001","M->CC7_DESCR:=CC6->CC6_DESCR","CC7_DESCR","P","S","CC6",1,'xFilial("CC6")+M->CC7_CODLAN',"S","!EMPTY(M->CC7_CODLAN)"})

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			If lSx7
				cAlias += " / "
			EndIf
			cFields += aSX7[i,1]
			lSX7	:= .T.
			RecLock("SX7",.T.)

			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[i,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"          
				
				dbCommit()
			    MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)			
			IncProc("Atualizando Gatilhos...")
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i

If lSx7
	cTexto := "Foram autlizados os gatilhos: " + cFields + CHR(13)+CHR(10)
EndIf

Return cTexto
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SPEDAtuSXB³ Autor ³Liber De Esteban       ³ Data ³13/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SPEDFIS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SPEDAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

dbSelectArea("SXB")
dbSetOrder(1)

Aadd(aSXB,{"DOCRCP","1","01","DB","Cupons fiscais","Comprob. fiscales","Fiscal Voucher","SF2"})
Aadd(aSXB,{"DOCRCP","2","01","01","Numero + Serie Docto","Numero + Serie Docto","Number + Doc.Series",""})
Aadd(aSXB,{"DOCRCP","4","01","01","Cupom fiscal","Comprobante fiscal","Fiscal Voucher","F2_DOC"})
Aadd(aSXB,{"DOCRCP","4","01","02","Serie","Serie","Series","F2_SERIE"})
Aadd(aSXB,{"DOCRCP","4","01","03","Cliente","Cliente","Customer","F2_CLIENTE"})
Aadd(aSXB,{"DOCRCP","4","01","04","Loja","Tienda","Unit","F2_LOJA"})
Aadd(aSXB,{"DOCRCP","5","01","","","","","SF2->F2_DOC"})
Aadd(aSXB,{"DOCRCP","5","02","","","","","SF2->F2_SERIE"})
Aadd(aSXB,{"DOCRCP","5","03","","","","","SF2->F2_CLIENTE"})
Aadd(aSXB,{"DOCRCP","5","04","","","","","SF2->F2_LOJA"})
Aadd(aSXB,{"DOCRCP","6","01","","","","","SpedDoc(3)"})

Aadd(aSXB,{"DOCREN","1","01","DB","Docto. ref. entrada","Docto. ref. entrada","Infl.Ref.Doc.","SF1"})
Aadd(aSXB,{"DOCREN","2","01","01","Numero + Serie + For","Numero + Serie + For","No. + Series + Suppl",""})
Aadd(aSXB,{"DOCREN","4","01","01","Documento","Documento","Document","F1_DOC"})
Aadd(aSXB,{"DOCREN","4","01","02","Serie","Serie","Series","F1_SERIE"})
Aadd(aSXB,{"DOCREN","4","01","03","Fornecedor","Proveedor","Supplier","F1_FORNECE"})
Aadd(aSXB,{"DOCREN","4","01","04","Loja","Tienda","Unit","F1_LOJA"})
Aadd(aSXB,{"DOCREN","5","01","","","","","SF1->F1_DOC"})
Aadd(aSXB,{"DOCREN","5","02","","","","","SF1->F1_SERIE"})
Aadd(aSXB,{"DOCREN","5","03","","","","","SF1->F1_FORNECE"})
Aadd(aSXB,{"DOCREN","5","04","","","","","SF1->F1_LOJA"})
Aadd(aSXB,{"DOCREN","6","01","","","","","SpedDoc(1)"})

Aadd(aSXB,{"DOCRS","1","01","DB","Doc. ref. saida","Doc. ref. salida","Outf.Ref.Doc.","SF2"})
Aadd(aSXB,{"DOCRS","2","01","01","Numero + Serie Docto","Numero + Serie Docto","Number + Doc.Series",""})
Aadd(aSXB,{"DOCRS","4","01","01","Documento","Documento","Document","F2_DOC"})
Aadd(aSXB,{"DOCRS","4","01","02","Serie","Serie","Series","F2_SERIE"})
Aadd(aSXB,{"DOCRS","4","01","03","Cliente","Cliente","Customer","F2_CLIENTE"})
Aadd(aSXB,{"DOCRS","4","01","04","Loja","Tienda","Unit","F2_LOJA"})
Aadd(aSXB,{"DOCRS","5","01","","","","","SF2->F2_DOC"})
Aadd(aSXB,{"DOCRS","5","02","","","","","SF2->F2_SERIE"})
Aadd(aSXB,{"DOCRS","5","03","","","","","SF2->F2_CLIENTE"})
Aadd(aSXB,{"DOCRS","5","04","","","","","SF2->F2_LOJA"})
Aadd(aSXB,{"DOCRS","6","01","","","","","SpedDoc(2)"})

Aadd(aSXB,{"SFTFIL","1","01","DB","Itens escrituracao","Items registro","Registration items","SFT"})
Aadd(aSXB,{"SFTFIL","2","01","01","Tipo Mov.+Serie NF+D","Tipo Mov.+Serie F+D","Mov.Tp.+Inv.Sr+D",""})
Aadd(aSXB,{"SFTFIL","4","01","01","Item","Item","Item","FT_ITEM"})
Aadd(aSXB,{"SFTFIL","4","01","02","Produto","Producto","Product","FT_PRODUTO"})
Aadd(aSXB,{"SFTFIL","5","01","","","","","SFT->FT_ITEM"})
Aadd(aSXB,{"SFTFIL","5","02","","","","","SFT->FT_PRODUTO"})
Aadd(aSXB,{"SFTFIL","6","01","","","","","SpedItem()"})

Aadd(aSXB,{"CC3","1","01","DB","CNAE","CNAE","CNAE","CC3"})
Aadd(aSXB,{"CC3","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"CC3","2","02","02","Descricao","Descripcion","Description",""})
Aadd(aSXB,{"CC3","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CC3","4","01","01","Codigo","Codigo","Code","CC3_COD"})
Aadd(aSXB,{"CC3","4","01","02","Descricao","Descripcion","Description","CC3_DESC"})
Aadd(aSXB,{"CC3","4","02","03","Descricao","Descripcion","Description","CC3_DESC"})
Aadd(aSXB,{"CC3","4","02","04","Codigo","Codigo","Code","CC3_COD"})
Aadd(aSXB,{"CC3","5","01","","","","","CC3_COD"})

Aadd(aSXB,{"CC4","1","01","DB","Classificacao EE/Com","Clasificacion EE/Com","EE/Com. Classifict.","CC4"})
Aadd(aSXB,{"CC4","2","01","01","Grupo + codigo","Grupo + codigo","Group + Code",""})
Aadd(aSXB,{"CC4","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CC4","4","01","01","Grupo","Grupo","Group","CC4_GRUPO"})
Aadd(aSXB,{"CC4","4","01","02","Codigo","Codigo","Code","CC4_COD"})
Aadd(aSXB,{"CC4","4","01","03","Descricao","Descripcion","Description","CC4_NOME"})
Aadd(aSXB,{"CC4","5","01","","","","","CC4->CC4_GRUPO"})
Aadd(aSXB,{"CC4","5","02","","","","","CC4->CC4_COD"})

Aadd(aSXB,{"CC5","1","01","DB","Classe de consumo","Clase de consumo","Consumption Class","CC5"})
Aadd(aSXB,{"CC5","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"CC5","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CC5","4","01","01","Codigo","Codigo","Code","CC5_CODIGO"})
Aadd(aSXB,{"CC5","4","01","02","Descriçao","Descripcion","Description","CC5_DESCRI"})
Aadd(aSXB,{"CC5","5","01","","","","","CC5->CC5_CODIGO"})
Aadd(aSXB,{"CC5","5","02","","","","","CC5->CC5_TIPO"})
Aadd(aSXB,{"CC5","6","01","","","","","SpedClas()"})

Aadd(aSXB,{"CC6","1","01","DB","LANÃAMENTO FISCAL","ASIENTO FISCAL","TAX ENTRY","CC6"})
Aadd(aSXB,{"CC6","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CC6","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CC6","4","01","01","CODIGO","CODIGO","CODE","CC6_CODLAN"})
Aadd(aSXB,{"CC6","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CC6_DESCR"})
Aadd(aSXB,{"CC6","5","01","","","","","CC6->CC6_CODLAN"})

Aadd(aSXB,{"CDO","1","01","DB","LANÃAMENTO FISCAL","ASIENTO FISCAL","TAX ENTRY","CDO"})
Aadd(aSXB,{"CDO","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CDO","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CDO","4","01","01","CODIGO","CODIGO","CODE","CDO_CODAJU"})
Aadd(aSXB,{"CDO","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CDO_DESCR"})
Aadd(aSXB,{"CDO","5","01","","","","","CDO->CDO_CODAJU"})

Aadd(aSXB,{"CC8","1","01","DB","AJUSTES APURACAO ICM","AJUSTES CALCULO ICM","ICMS CALC.ADJST.","CC8"})
Aadd(aSXB,{"CC8","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CC8","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CC8","4","01","01","CODIGO","CODIGO","CODE","CC8_CODIGO"})
Aadd(aSXB,{"CC8","4","01","02","UF","UF","UF","CC8_UF"})
Aadd(aSXB,{"CC8","4","01","03","DESCRICAO","DESCRIPCION","DESCRIPTION","CC8_DESCR"})
Aadd(aSXB,{"CC8","5","01","","","","","CC8_CODIGO"})

Aadd(aSXB,{"AJCCK","1","01","DB","AJUSTES APURACAO IPI","AJUSTES CALCULO IPI","IPI CALC.ADJST.","CCK"})
Aadd(aSXB,{"AJCCK","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"AJCCK","4","01","01","CODIGO","CODIGO","CODE","CCK_CODAJU"})
Aadd(aSXB,{"AJCCK","4","01","03","DESCRICAO","DESCRIPCION","DESCRIPTION","CCK_DESCR"})
Aadd(aSXB,{"AJCCK","5","01","","","","","CCK_CODAJU"})

Aadd(aSXB,{"CC9","1","01","DB","REFLEXO APURACAO ICM","REFLEJO CALCULO ICM","ICMS CALC.REFLEX","CC9"})
Aadd(aSXB,{"CC9","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CC9","4","01","01","CODIGO","CODIGO","CODE","CC9_CODIGO"})
Aadd(aSXB,{"CC9","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CC9_DESCR"})
Aadd(aSXB,{"CC9","5","01","","","","","CC9_CODIGO"})

Aadd(aSXB,{"CCA","1","01","DB","TIPO APURACAO ICMS","TIPO CALCULO ICMS","ICMS CALC.TYPE","CCA"})
Aadd(aSXB,{"CCA","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CCA","4","01","01","CODIGO","CODIGO","CODE","CCA_CODIGO"})
Aadd(aSXB,{"CCA","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CCA_DESCR"})
Aadd(aSXB,{"CCA","5","01","","","","","CCA_CODIGO"})

Aadd(aSXB,{"CCB","1","01","DB","RESPONSABILIDADES","RESPONSABILIDADES","RESPONSIBILITIES","CCB"})
Aadd(aSXB,{"CCB","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CCB","4","01","01","CODIGO","CODIGO","CODE","CCB_CODIGO"})
Aadd(aSXB,{"CCB","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CCB_DESCR"})
Aadd(aSXB,{"CCB","5","01","","","","","CCB_CODIGO"})

Aadd(aSXB,{"CCC","1","01","DB","INFL RECOLHIMENTO","INFL RECAUDACION","INFL WITHHOLD.","CCC"})
Aadd(aSXB,{"CCC","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CCC","4","01","01","CODIGO","CODIGO","CODE","CCC_CODIGO"})
Aadd(aSXB,{"CCC","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CCC_DESCR"})
Aadd(aSXB,{"CCC","5","01","","","","","CCC_CODIGO"})

Aadd(aSXB,{"CCD","1","01","DB","ORIGEM TRIBUTACAO","ORIGEN TRIBUTACION","TAXATION SOURCE","CCD"})
Aadd(aSXB,{"CCD","2","01","01","CODIGO","CODIGO","CODE",""})
Aadd(aSXB,{"CCD","4","01","01","CODIGO","CODIGO","CODE","CCD_CODIGO"})
Aadd(aSXB,{"CCD","4","01","02","DESCRICAO","DESCRIPCION","DESCRIPTION","CCD_DESCR"})
Aadd(aSXB,{"CCD","5","01","","","","","CCD_CODIGO"})

Aadd(aSXB,{"CCE","1","01","DB","Informacoes complem.","Informaciones compl.","Additional info","CCE"})
Aadd(aSXB,{"CCE","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"CCE","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CCE","4","01","01","Codigo","Codigo","Code","CCE_COD"})
Aadd(aSXB,{"CCE","4","01","02","Descricao","Descripcion","Description","CCE_DESCR"})
Aadd(aSXB,{"CCE","5","01","","","","","CCE->CCE_COD"})

Aadd(aSXB,{"CCF","1","01","DB","Processos refer.","Procesos refer.","Ref.Processes","CCF"})
Aadd(aSXB,{"CCF","2","01","01","Tipo+Codigo","Tipo+Codigo","Type+Code",""})
Aadd(aSXB,{"CCF","3","01","01","Cadastra Novo","Registra Nuevo","Add New","01"})
Aadd(aSXB,{"CCF","4","01","01","Tipo","Tipo","Type","CCF_TIPO"})
Aadd(aSXB,{"CCF","4","01","02","Numero","Numero","Number","CCF_NUMERO"})
Aadd(aSXB,{"CCF","5","01","","","","","CCF->CCF_NUMERO"})
Aadd(aSXB,{"CCF","5","02","","","","","CCF->CCF_TIPO"})

Aadd(aSXB,{"CCH","1","01","DB","Paises Banco Central","Paises Banco Central","Central Bank Countr.","CCH"})
Aadd(aSXB,{"CCH","2","01","01","Codigo + Pais","Codigo + Pais","Code + Country",""})
Aadd(aSXB,{"CCH","2","02","02","Pais + Codigo","Pais + Codigo","Country + Code",""})
Aadd(aSXB,{"CCH","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"CCH","4","01","01","Codigo","Codigo","Code","CCH_CODIGO"})
Aadd(aSXB,{"CCH","4","01","02","Pais","Pais","Country","CCH_PAIS"})
Aadd(aSXB,{"CCH","4","02","03","Pais","Pais","Country","CCH_PAIS"})
Aadd(aSXB,{"CCH","4","02","04","Codigo","Codigo","Code","CCH_CODIGO"})
Aadd(aSXB,{"CCH","5","01","","","","","CCH_CODIGO"})

Aadd(aSXB,{"SF6","1","01","DB","Guias recolhimento","Guias recolhimento","Guias recolhimento","SF6"})
Aadd(aSXB,{"SF6","2","01","01","Estado + Numero","Estado + Numero","Estado + Numero",""})
Aadd(aSXB,{"SF6","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"SF6","4","01","01","Numero","Numero","Numero","F6_NUMERO"})
Aadd(aSXB,{"SF6","4","01","02","Estado","Estado","Estado","F6_EST"})
Aadd(aSXB,{"SF6","4","01","03","Tipo imposto","Tipo imposto","Tipo imposto","F6_TIPOIMP"})
Aadd(aSXB,{"SF6","4","01","04","Vencimento","Vencimento","Vencimento","F6_DTVENC"})
Aadd(aSXB,{"SF6","4","01","05","Nota Fiscal","Nota Fiscal","Nota Fiscal","F6_DOC"})
Aadd(aSXB,{"SF6","4","01","06","Serie","Serie","Serie","F6_SERIE"})
Aadd(aSXB,{"SF6","5","01","","","","","SF6->F6_NUMERO"})
Aadd(aSXB,{"SF6","5","02","","","","","SF6->F6_EST"})


ProcRegua(Len(aSXB))

For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(PADR(aSXB[i,1],6)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			If !(aSXB[i,1]$cAlias)
				If lSxb
					cAlias += " / "
				EndIf
				cAlias += aSXB[i,1]
			Endif
			lSXB := .T.
			RecLock("SXB",.T.)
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RevTabLanc³ Autor ³Liber De Esteban       ³ Data ³ 02/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Re-estruturacao das tabelas de lancamentos de apuracao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao do SIGAFIS - SPED                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RevTabLanc(aSX3,cAlias,cTexto)

	Local nX		:= 0
	Local lContinua	:= .T.
	Local aArqDel	:= {} 

	#IFNDEF TOP
		Local cDelInd	:=	""
	#ENDIF
	
	dbSelectArea("SX2")
	SX2->(dbSetOrder(1))
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))
	dbSelectArea("SXB")
	SXB->(dbSetOrder(1))
	
	//Cria campos de identificação e ajusta indices nas tabelas que vao passar pelo processo de conversao
	If AliasIndic("CC6") .And. SIX->(dbSeek("CC6")) .And. SX3->(dbSeek("CC6_FILIAL")) .And. SX3->(dbSeek("CC6_CODLAN")) .And.;
	   AliasIndic("CC7") .And. SIX->(dbSeek("CC7")) .And. SX3->(dbSeek("CC7_FILIAL")) .And. SX3->(dbSeek("CC7_CODLAN")) .And.;
	   AliasIndic("CDA") .And. SIX->(dbSeek("CDA")) .And. SX3->(dbSeek("CDA_FILIAL")) .And. SX3->(dbSeek("CDA_CODLAN"))
		//So deve fazer esse procedimento se as tabelas ja tiverem sido criadas anteriormente
		If !CpClassRec()
			lContinua := .F.
			Alert("Favor executar novamente o compatibilizador")
		EndIf
	EndIf
	
	If lContinua
		
		If SX3->(dbSeek("CC8_CODIGO")) .And. (SX3->X3_TAMANHO <> 3)
			aAdd(aArqDel,"CC8")
		EndIf
		If SX3->(dbSeek("CC9_CODIGO")) .And. (SX3->X3_TAMANHO <> 1)
			aAdd(aArqDel,"CC9")
		EndIf
		If SX3->(dbSeek("CCA_CODIGO")) .And. (SX3->X3_TAMANHO <> 1)
			aAdd(aArqDel,"CCA")
		EndIf
		If SX3->(dbSeek("CCB_CODIGO")) .And. (SX3->X3_TAMANHO <> 1)
			aAdd(aArqDel,"CCB")
		EndIf
		If SX3->(dbSeek("CCC_CODIGO")) .And. (SX3->X3_TAMANHO <> 1)
			aAdd(aArqDel,"CCC")
		EndIf
		If SX3->(dbSeek("CCD_CODIGO")) .And. (SX3->X3_TAMANHO <> 1)
			aAdd(aArqDel,"CCD")
		EndIf
		
		//Limpa as tabelas de codigos fixos para alterar a estrutura.
		//Estas tabelas serao preenchidas novamente com o IMPSPED no final do processamento.
		For nX := 1 to len(aArqDel)
			If AliasIndic(aArqDel[nX]) .And. SIX->(dbSeek(aArqDel[nX]))
				dbSelectArea(aArqDel[nX])
				If (aArqDel[nX])->(RecCount()) > 0
					dbGoTop()
					While !(aArqDel[nX])->(EOF())
						RecLock(aArqDel[nX],.F.)
						dbDelete()
						MsUnLock()
						dbSkip()
					EndDo
					If !(aArqDel[nX]$cAlias)
						cAlias += " / "
						cAlias += aArqDel[nX]
					EndIf
				EndIf
			EndIf
		Next
		
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CC6                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CC6","01","CC6_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_STUF") .And. (SX3->X3_VALID<>'CODCC6().AND.ExistCpo("SX5","12"+M->CC6_STUF).AND.EXISTCHAV("CC6",M->CC6_CODLAN)' .Or. SX3->X3_RELACAO <> 'GetMv("MV_ESTADO")')
			RecLock("SX3",.F.)
			SX3->X3_VALID	:= 'CODCC6().AND.ExistCpo("SX5","12"+M->CC6_STUF).AND.EXISTCHAV("CC6",M->CC6_CODLAN)'
			SX3->X3_RELACAO	:= 'GetMv("MV_ESTADO")'
			SX3->X3_ORDEM	:= "02"
			SX3->X3_TITULO	:= "UF"
			SX3->X3_DESCRIC	:= "UF do Lançamento"
			SX3->X3_RESERV	:= X3_RESERKEY
			SX3->X3_BROWSE	:= "S"
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","02","CC6_STUF","C",2,0,"UF","UF","UF",;
					"UF do lançamento","UF do lançamento","UF do lançamento",;
					"@!",'CODCC6().AND.ExistCpo("SX5","12"+M->CC6_STUF).AND.EXISTCHAV("CC6",M->CC6_CODLAN)',;
					X3_USADO_USADOKEY,'GetMv("MV_ESTADO")',"12",1,X3_RESERKEY,"","","","S","A","R","","",;
					"","","","","","","010",""})
		EndIf
		aPHelpPor := {"UF do Lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_STUF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_REFLEX") .And. SX3->X3_TAMANHO<>1
			RecLock("SX3",.F.) 
			SX3->X3_TAMANHO	:= 1
			SX3->X3_ORDEM	:= "03"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","03","CC6_REFLEX","C",1,0,"Refl. Apur.","Refl. Apur.","Refl. Apur.",;
					"Reflexo Apuração","Reflexo Apuração","Reflexo Apuração",;
					"@!",'CODCC6().AND.EXISTCPO("CC9")',;
					X3_USADO_USADOKEY,"","CC9",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Reflexo do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_REFLEX",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_TPAPUR") .And. SX3->X3_TAMANHO<>1
			RecLock("SX3",.F.) 
			SX3->X3_TAMANHO	:= 1
			SX3->X3_ORDEM	:= "04"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","04","CC6_TPAPUR","C",1,0,"Tp Apuração","Tp Apuração","Tp Apuração",;
					"Tipo Apuração","Tipo Apuração","Tipo Apuração",;
					"@!",'CODCC6().AND.EXISTCPO("CCA")',;
					X3_USADO_USADOKEY,"","CCA",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Tipo do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_TPAPUR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_RESPON") .And. SX3->X3_TAMANHO<>1
			RecLock("SX3",.F.) 
			SX3->X3_TAMANHO	:= 1
			SX3->X3_ORDEM	:= "05"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","05","CC6_RESPON","C",1,0,"Responsab.","Responsab.","Responsab.",;
					"Responsabilidade","Responsabilidade","Responsabilidade",;
					"@!",'CODCC6().AND.EXISTCPO("CCB")',;
					X3_USADO_USADOKEY,"","CCB",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Responsabilidade do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_RESPON",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_INFLUE") .And. SX3->X3_TAMANHO<>1
			RecLock("SX3",.F.) 
			SX3->X3_TAMANHO	:= 1
			SX3->X3_ORDEM	:= "06"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","06","CC6_INFLUE","C",1,0,"Infl. Rec.","Infl. Rec.","Infl. Rec.",;
				"Influencia Recolhimento","Influencia Recolhimento","Influencia Recolhimento",;
				"@!",'CODCC6().AND.EXISTCPO("CCC")',;
				X3_USADO_USADOKEY,"","CCC",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
				"","","","","","","",""})
		EndIf
		aPHelpPor := {"Influencia do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_INFLUE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_ORIGEM") .And. SX3->X3_TAMANHO<>1
			RecLock("SX3",.F.) 
			SX3->X3_TAMANHO	:= 1
			SX3->X3_ORDEM	:= "07"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","07","CC6_ORIGEM","C",1,0,"Orig. Trib.","Orig. Trib.","Orig. Trib.",;
				"Origem da Tributação","Origem da Tributação","Origem da Tributação",;
				"@!",'CODCC6().AND.EXISTCPO("CCD")',;
				X3_USADO_USADOKEY,"","CCD",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
				"","","","","","","",""})
		EndIf
		aPHelpPor := {"Origem do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_ORIGEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_CODAJU") .And. (SX3->X3_TAMANHO<>3 .Or. SX3->X3_VALID<>'CODCC6().AND.ExistCpo("CC8",M->CC6_STUF+M->CC6_CODAJU).AND.EXISTCHAV("CC6",M->CC6_CODLAN)')
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 3
			SX3->X3_ORDEM	:= "08"
			SX3->X3_VALID	:= 'CODCC6().AND.ExistCpo("CC8",M->CC6_STUF+M->CC6_CODAJU).AND.EXISTCHAV("CC6",M->CC6_CODLAN)'
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","08","CC6_CODAJU","C",3,0,"Cod Ajuste","Cod Ajuste","Cod Ajuste",;
				"Codigo do Ajuste","Codigo do Ajuste","Codigo do Ajuste",;
				"@!",'CODCC6().AND.ExistCpo("CC8",M->CC6_STUF+M->CC6_CODAJU).AND.EXISTCHAV("CC6",M->CC6_CODLAN)',;
				X3_USADO_USADOKEY,"","CC8",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
				"","","","","","","",""})
		EndIf
		aPHelpPor := {"Codigo do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_CODAJU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_CODLAN") .And. SX3->X3_TAMANHO<>10
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 10
			SX3->X3_ORDEM	:= "09"
			SX3->X3_BROWSE	:= "S"
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","09","CC6_CODLAN","C",10,0,"Cod. Lanc.","Cod. Lanc.","Cod. Lanc.",;
				"Codigo Lançamento","Codigo Lançamento","Codigo Lançamento",;
				"@!",'',;
				X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","","",;
				"","","","","","","",""})
		EndIf
		aPHelpPor := {"Codigo do lancamento de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_CODLAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_DESCR") .And. (SX3->X3_TAMANHO <> 47)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 45
			SX3->X3_ORDEM	:= "10"
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","10","CC6_DESCR","C",47,0,"Descr. Res.","Descr. Res.","Descr. Res.",;
					"Descrição Resumida","Descrição Resumida","Descrição Resumida",;
					"@!",'',;
					X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição resumida do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_DESCD") .And. (SX3->X3_RELACAO<>"IIF(INCLUI,'',MSMM(CC6->CC6_DESCR2))" .Or. SX3->X3_CONTEXT	<> "V")
			RecLock("SX3",.F.) 
			SX3->X3_ORDEM	:= "11"
			SX3->X3_CONTEXT	:= "V"
			SX3->X3_RELACAO	:= "IIF(INCLUI,'',MSMM(CC6->CC6_DESCR2))"
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","11","CC6_DESCD","M",999,0,"Descr. Det.","Descr. Det.","Descr. Det.",;
					"Descrição Detalhada","Descrição Detalhada","Descrição Detalhada",;
					"@!",'',;
					X3_USADO_EMUSO,"IIF(INCLUI,'',MSMM(CC6->CC6_DESCR2))","",1,X3_RESER,"","","","N","A","V","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição detalhada do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_DESCD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC6_DESCR2") .And. SX3->X3_USADO<>X3_USADO_NAOUSADO .And. SX3->X3_TAMANHO<>6
			RecLock("SX3",.F.) 
			SX3->X3_USADO	:= X3_USADO_NAOUSADO
			SX3->X3_TAMANHO	:= 6
			SX3->X3_ORDEM	:= "12"
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		Else
			AADD(aSX3,{"CC6","12","CC6_DESCR2","C",6,0,"Descr2","Descr2","Descr2",;
					"Descr2","Descr2","Descr2",;
					"@!",'',;
					X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","A","R","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição detalhada do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_DESCR2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CC6","","CC6_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
				"Tipo Registro","Tipo Registro","Tipo Registro",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
				
		aPHelpPor := {	"Tipo de registro: NA = Nao Ativo, ",;
						"IM = IMPORTADO, CO = Convertido   "	}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_TPREG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CC6","","CC6_VERSAO","C",5,0,"Versao","Versao","Versao",;
				"Versao","Versao","Versao",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
				
		aPHelpPor := {	"Controle de versao do lancamento"	}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC6_VERSAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If SX3->(dbSeek("CC6_TIPOAJ"))
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CC6") == 0
				If !("CC6"$cAlias)
					cAlias += " / "
					cAlias += "CC6"
				EndIf
				aAdd(aArqUpd,"CC6")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da Tabela CC7                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CC7","","CC7_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC7_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CC7","","CC7_TES","C",3,0,"Codigo TES","Codigo TES","Codigo TES",;
				"Codigo da TES","Codigo da TES","Codigo da TES",;
				"@!",'EXISTCPO("SF4")',;
				X3_USADO_EMUSO,"","SF4",1,X3_RESER,"","","","S","A","R","","",;
				"","","","","","","",""})
		
		aPHelpPor := {"Código do ajuste de apuração"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC7_TES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CC7","","CC7_SEQ","C",3,0,"Seq. Lanc.","Seq. Lanc.","Seq. Lanc.",;
				"Sequencia do Laçamento","Sequencia do Laçamento","Sequencia do Laçamento",;
				"@!",'',;
				X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
				"","","","","","","",""})
		
		aPHelpPor := {"Sequencia do Lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC7_SEQ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC7_CODLAN") .And. (SX3->X3_TAMANHO<>10 .Or. SX3->X3_F3=="CC6NF")
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 10
			SX3->X3_F3		:= "CC6"
			MsUnLock()
			If aScan(aArqUpd,"CC7") == 0
				If !("CC7"$cAlias)
					cAlias += " / "
					cAlias += "CC7"
				EndIf
				aAdd(aArqUpd,"CC7")
			EndIf
		Else
			AADD(aSX3,{"CC7","","CC7_CODLAN","C",10,0,"Cod. Lanc","Cod. Lanc","Cod. Lanc",;
				"Codigo Lançamento","Codigo Lançamento","Codigo Lançamento",;
				"@!",'EXISTCPO("CC6")',;
				X3_USADO_EMUSO,"","CC6",1,X3_RESER,"","S","","S","A","R","","",;
				"","","","","","","",""})
		EndIf
		aPHelpPor := {"Codigo do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC7_CODLAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CC7","","CC7_DESCR","C",100,0,"Descr. Res.","Descr. Res.","Descr. Res.",;
				"Descrição Resumida","Descrição Resumida","Descrição Resumida",;
				"@!",'',;
				X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","","",;
				"","","","","","","",""})
		aPHelpPor := {"Descricao do lancamento de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC7_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
				
		AADD(aSX3,{"CC7","","CC7_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
				"Tipo Registro","Tipo Registro","Tipo Registro",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
				
		AADD(aSX3,{"CC7","","CC7_CODOLD","C",22,0,"Cod.Lan.Ant","Cod.Lan.Ant","Cod.Lan.Ant",;
				"Cod.Lanc Anterior","Cod.Lanc Anterior","Cod.Lanc Anterior",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CC8                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CC8","01","CC8_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC8_UF") .And. (SX3->X3_ORDEM <> "02")
			RecLock("SX3",.F.)
			SX3->X3_ORDEM	:= "02"
			SX3->X3_OBRIGAT	:= X3_OBRIGATORIO
			SX3->X3_RESERV	:= X3_RESERKEY
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			MsUnLock()
			If aScan(aArqUpd,"CC8") == 0
				If !("CC8"$cAlias)
					cAlias += " / "
					cAlias += "CC8"
				EndIf
				aAdd(aArqUpd,"CC8")
			EndIf
		Else
			AADD(aSX3,{"CC8","02","CC8_UF","C",2,0,"UF Ajuste","UF Ajuste","UF Ajuste",;
					"UF Ajuste","UF Ajuste","UF Ajuste",;
					"@!",'ExistCpo("SX5","12"+M->CC8_UF) .And. ExistChav("CC8",M->CC8_UF+M->CC8_CODIGO)',;
					X3_USADO_USADOKEY,"","12",1,X3_RESERKEY,"","","","S","A","R",,;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"UF do ajuste de apuracao"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_UF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC8_CODIGO") .And. (SX3->X3_TAMANHO <> 3 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY .Or. SX3->X3_VISUAL <> "A" .Or. SX3->X3_VALID <> 'ExistChav("CC8",M->CC8_UF+M->CC8_CODIGO)')
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 3
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_ORDEM	:= "03"
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			SX3->X3_VISUAL	:= "A"
			SX3->X3_RELACAO	:= ""
			SX3->X3_VALID	:= 'ExistChav("CC8",M->CC8_UF+M->CC8_CODIGO)'
			MsUnLock()
			If aScan(aArqUpd,"CC8") == 0
				If !("CC8"$cAlias)
					cAlias += " / "
					cAlias += "CC8"
				EndIf
				aAdd(aArqUpd,"CC8")
			EndIf
		Else
			AADD(aSX3,{"CC8","03","CC8_CODIGO","C",3,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'ExistChav("CC8",M->CC8_UF+M->CC8_CODIGO)',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Código do ajuste de apuração"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC8_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY .Or. SX3->X3_ORDEM <> "04")
			RecLock("SX3",.F.)
			SX3->X3_ORDEM	:= "04"
			SX3->X3_TAMANHO	:= 47
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CC8") == 0
				If !("CC8"$cAlias)
					cAlias += " / "
					cAlias += "CC8"
				EndIf
				aAdd(aArqUpd,"CC8")
			EndIf
		Else
			AADD(aSX3,{"CC8","04","CC8_DESCR","C",47,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_EMUSO,"","",1,X3_RESER,"","","","S","A","R","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC8_DESCD") .And. (SX3->X3_RELACAO<>"IIF(INCLUI,'',MSMM(CC8->CC8_DESCR2))" .Or. SX3->X3_CONTEXT	<> "V")
			RecLock("SX3",.F.) 
			SX3->X3_RELACAO	:= "IIF(INCLUI,'',MSMM(CC8->CC8_DESCR2))"
			SX3->X3_ORDEM	:= "05"
			SX3->X3_CONTEXT	:= "V"
			MsUnLock()
			If aScan(aArqUpd,"CC8") == 0
				If !("CC8"$cAlias)
					cAlias += " / "
					cAlias += "CC8"
				EndIf
				aAdd(aArqUpd,"CC8")
			EndIf
		Else
			AADD(aSX3,{"CC8","05","CC8_DESCD","M",999,0,"Descr. Det.","Descr. Det.","Descr. Det.",;
					"Descrição Detalhada","Descrição Detalhada","Descrição Detalhada",;
					"@!",'',;
					X3_USADO_EMUSO,"IIF(INCLUI,'',MSMM(CC8->CC8_DESCR2))","",1,X3_RESER,"","","","N","A","V","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição detalhada do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_DESCD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC8_DESCR2") .And. SX3->X3_USADO<>X3_USADO_NAOUSADO .And. SX3->X3_TAMANHO<>6
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_NAOUSADO
			SX3->X3_TAMANHO	:= 6
			SX3->X3_ORDEM	:= "06"
			MsUnLock()
			If aScan(aArqUpd,"CC8") == 0
				If !("CC8"$cAlias)
					cAlias += " / "
					cAlias += "CC8"
				EndIf
				aAdd(aArqUpd,"CC8")
			EndIf
		Else
			AADD(aSX3,{"CC8","06","CC8_DESCR2","C",6,0,"Descr2","Descr2","Descr2",;
					"Descr2","Descr2","Descr2",;
					"@!",'',;
					X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","A","R","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição detalhada do lançamento"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC8_DESCR2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CC9                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CC9","","CC9_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC9_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC9_CODIGO") .And. (SX3->X3_TAMANHO <> 1 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 1
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			MsUnLock()
			If aScan(aArqUpd,"CC9") == 0
				If !("CC9"$cAlias)
					cAlias += " / "
					cAlias += "CC9"
				EndIf
				aAdd(aArqUpd,"CC9")
			EndIf
		Else
			AADD(aSX3,{"CC9","","CC9_CODIGO","C",1,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'EXISTCHAV("CC9")',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R",X3_OBRIGATORIO,;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Código do reflexo de apuração"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC9_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		If dbSeek("CC9_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CC9") == 0
				If !("CC9"$cAlias)
					cAlias += " / "
					cAlias += "CC9"
				EndIf
				aAdd(aArqUpd,"CC9")
			EndIf
		Else
			AADD(aSX3,{"CC9","","CC9_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCC9_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CC9_DESCD")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CC9") == 0
				If !("CC9"$cAlias)
					cAlias += " / "
					cAlias += "CC9"
				EndIf
				aAdd(aArqUpd,"CC9")
			EndIf
		EndIf
		//
		If dbSeek("CC9_DESCR2")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CC9") == 0
				If !("CC9"$cAlias)
					cAlias += " / "
					cAlias += "CC9"
				EndIf
				aAdd(aArqUpd,"CC9")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CCA                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CCA","","CCA_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCA_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCA_CODIGO") .And. (SX3->X3_TAMANHO <> 1 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 1
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			MsUnLock()
			If aScan(aArqUpd,"CCA") == 0
				If !("CCA"$cAlias)
					cAlias += " / "
					cAlias += "CCA"
				EndIf
				aAdd(aArqUpd,"CCA")
			EndIf
		Else
			AADD(aSX3,{"CCA","","CCA_CODIGO","C",1,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'EXISTCHAV("CCA")',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Código do Tipo de Apuração"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCA_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCA_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CCA") == 0
				If !("CCA"$cAlias)
					cAlias += " / "
					cAlias += "CCA"
				EndIf
				aAdd(aArqUpd,"CCA")
			EndIf
		Else
			AADD(aSX3,{"CCA","","CCA_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","","",;
					"","","","","","","",""})
		EndIf
		aPHelpPor := {"Decrição"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCA_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCA_DESCD")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCA") == 0
				If !("CCA"$cAlias)
					cAlias += " / "
					cAlias += "CCA"
				EndIf
				aAdd(aArqUpd,"CCA")
			EndIf
		EndIf
		//
		If dbSeek("CCA_DESCR2")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCA") == 0
				If !("CCA"$cAlias)
					cAlias += " / "
					cAlias += "CCA"
				EndIf
				aAdd(aArqUpd,"CCA")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CCB                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CCB","","CCB_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCB_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCB_CODIGO") .And. (SX3->X3_TAMANHO <> 1 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 1
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			MsUnLock()
			If aScan(aArqUpd,"CCB") == 0
				If !("CCB"$cAlias)
					cAlias += " / "
					cAlias += "CCB"
				EndIf
				aAdd(aArqUpd,"CCB")
			EndIf
		Else
			AADD(aSX3,{"CCB","","CCB_CODIGO","C",1,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'EXISTCHAV("CCB")',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
			
			aPHelpPor := {"Código da Responsabilidade"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCB_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCB_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CCB") == 0
				If !("CCB"$cAlias)
					cAlias += " / "
					cAlias += "CCB"
				EndIf
				aAdd(aArqUpd,"CCB")
			EndIf
		Else
			AADD(aSX3,{"CCB","","CCB_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","","",;
					"","","","","","","",""})
			
			aPHelpPor := {"Decrição"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCB_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCB_DESCD")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCB") == 0
				If !("CCB"$cAlias)
					cAlias += " / "
					cAlias += "CCB"
				EndIf
				aAdd(aArqUpd,"CCB")
			EndIf
		EndIf
		//
		If dbSeek("CCB_DESCR2")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCB") == 0
				If !("CCB"$cAlias)
					cAlias += " / "
					cAlias += "CCB"
				EndIf
				aAdd(aArqUpd,"CCB")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CCC                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CCC","","CCC_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCC_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCC_CODIGO") .And. (SX3->X3_TAMANHO <> 1 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 1
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			MsUnLock()
			If aScan(aArqUpd,"CCC") == 0
				If !("CCC"$cAlias)
					cAlias += " / "
					cAlias += "CCC"
				EndIf
				aAdd(aArqUpd,"CCC")
			EndIf
		Else
			AADD(aSX3,{"CCC","","CCC_CODIGO","C",1,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'EXISTCHAV("CCC")',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
			
			aPHelpPor := {"Código da Influencia"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCC_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCC_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CCC") == 0
				If !("CCC"$cAlias)
					cAlias += " / "
					cAlias += "CCC"
				EndIf
				aAdd(aArqUpd,"CCC")
			EndIf
		Else
			AADD(aSX3,{"CCC","","CCC_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","","",;
					"","","","","","","",""})
			
			aPHelpPor := {"Decrição"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCC_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCC_DESCD")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCC") == 0
				If !("CCC"$cAlias)
					cAlias += " / "
					cAlias += "CCC"
				EndIf
				aAdd(aArqUpd,"CCC")
			EndIf
		EndIf
		//
		If dbSeek("CCC_DESCR2")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCC") == 0
				If !("CCC"$cAlias)
					cAlias += " / "
					cAlias += "CCC"
				EndIf
				aAdd(aArqUpd,"CCC")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da tabela CCD                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CCD","","CCD_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCCD_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		If dbSeek("CCD_CODIGO") .And. (SX3->X3_TAMANHO <> 1 .Or. SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 1
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT := X3_OBRIGATORIO
			MsUnLock()
			If aScan(aArqUpd,"CCD") == 0
				If !("CCD"$cAlias)
					cAlias += " / "
					cAlias += "CCD"
				EndIf
				aAdd(aArqUpd,"CCD")
			EndIf
		Else
			AADD(aSX3,{"CCD","","CCD_CODIGO","C",1,0,"Codigo","Codigo","Codigo",;
					"Codigo","Codigo","Codigo",;
					"@!",'EXISTCHAV("CCD")',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","A","R",X3_OBRIGATORIO,"",;
					"","","","","","","",""})
			
			aPHelpPor := {"Código da Origem de tributação"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCD_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCD_DESCR") .And. (SX3->X3_USADO <> X3_USADO_USADOKEY)
			RecLock("SX3",.F.)
			SX3->X3_USADO	:= X3_USADO_USADOKEY
			SX3->X3_OBRIGAT	:= ""
			MsUnLock()
			If aScan(aArqUpd,"CCD") == 0
				If !("CCD"$cAlias)
					cAlias += " / "
					cAlias += "CCD"
				EndIf
				aAdd(aArqUpd,"CCD")
			EndIf
		Else
			AADD(aSX3,{"CCD","","CCD_DESCR","C",100,0,"Descrição","Descrição","Descrição",;
					"Descrição","Descrição","Descrição",;
					"@!",'',;
					X3_USADO_USADOKEY,"","",1,X3_RESER,"","","","S","V","R","","",;
					"","","","","","","",""})
			
			aPHelpPor := {"Decrição"}
			aPHelpEng := aPHelpPor
			aPHelpSpa := aPHelpPor
			PutHelp("PCCD_DESCR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		EndIf
		//
		If dbSeek("CCD_DESCD")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCD") == 0
				If !("CCD"$cAlias)
					cAlias += " / "
					cAlias += "CCD"
				EndIf
				aAdd(aArqUpd,"CCD")
			EndIf
		EndIf
		//
		If dbSeek("CCD_DESCR2")
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			If aScan(aArqUpd,"CCD") == 0
				If !("CCD"$cAlias)
					cAlias += " / "
					cAlias += "CCD"
				EndIf
				aAdd(aArqUpd,"CCD")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Revisao da Tabela CDA                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(aSX3,{"CDA","","CDA_FILIAL","C",02,0,"Filial","Filial","Filial",;
				"Filial do Sistema","Filial do Sistema","Filial do Sistema","@!",;
				"",X3_USADO_NAOUSADO,"","",1,;
				"","","","","N","","","","","","","","","","",""})
		
		aPHelpPor := {"Filial do Sistema"}
		aPHelpEng := aPHelpPor
		aPHelpSpa := aPHelpPor
		PutHelp("PCDA_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		//
		AADD(aSX3,{"CDA","","CDA_TPMOVI","C","1","","Tp movimento","Tipo movim.","Trans. type","Tipo de Movimento","Tipo de movimiento","Transaction type","@!",'Pertence(" ES")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","E=Entrada;S=Saida","E=Entrada;S=Salida","E=Inflow;S=Outflow","","",""})
		AADD(aSX3,{"CDA","","CDA_ESPECI","C","5","","Espec. Doc.","Espec. Doc.","Doc. Type","Especie Documento","Especie Documento","Document Type","@!",'ExistCpo("SX5","42"+M->CDA_ESPECI)',X3_USADO_EMUSO,"","42","1","","","","","S","A","R","","","","","","","","",""})
		AADD(aSX3,{"CDA","","CDA_FORMUL","C","1","","Formul. Prop","Form. Propio","Own form","Formulatio Proprio","Formulario propio","Own form","@!",'Pertence(" SN")',X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","S=Sim;N=Nao","S=Si;N=No","S=Yes;N=No","","",""})
		AADD(aSX3,{"CDA","","CDA_NUMERO","C",nTamDoc,"","Num. Doc.","Num. Doc.","Doc. number","Numero documento","Numero documento","Document number","@!","",X3_USADO_EMUSO,"","","1",X3_RESERKEY,"","","","S","A","R","","","","","","","","","018"})
		AADD(aSX3,{"CDA","","CDA_SERIE","C","3","","Serie Doc.","Serie Doc.","Doc. Series","Serie Documento","Serie Documento","Document Series","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		AADD(aSX3,{"CDA","","CDA_CLIFOR","C",nTamCli,"","Cod. Cli/For","Cod.Cli/Prov","Cus/Sup. Cod","Codigo Cliente/Fornecedor","Codigo cliente/proveedor","Customer/Supplier Code","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","001"})
		AADD(aSX3,{"CDA","","CDA_LOJA","C",nTamLoja,"","Loja Cli/For","Tienda Cl/Pr","Cust/Sup un.","Loja Cliente/Fornecedor","Tienda cliente/proveedor","Customer/Supplier unit","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","","002"})
		AADD(aSX3,{"CDA","","CDA_NUMITE","C","4","","Num. Item","Num. Item","Item Number","Numero Item","Numero item","Item Number","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		AADD(aSX3,{"CDA","","CDA_SEQ","C","3","","Seq. Manut.","Sec. Mant.","Maint. seq.","Sequencia Manutençao","Secuencia Mantenimiento","Maintenance sequence","@!","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		//
		If dbSeek("CDA_CODLAN") .And. (SX3->X3_TAMANHO<>10 .Or. SX3->X3_F3=="CC6NF")
			RecLock("SX3",.F.)
			SX3->X3_TAMANHO	:= 10
			SX3->X3_F3		:= "CC6"
			MsUnLock()
			If aScan(aArqUpd,"CDA") == 0
				If !("CDA"$cAlias)
					cAlias += " / "
					cAlias += "CDA"
				EndIf
				aAdd(aArqUpd,"CDA")
			EndIf
		Else
			AADD(aSX3,{"CDA","","CDA_CODLAN","C","10","","Cod. Lanc.","Cod. asiento","Entry code","Codigo do Lançamento","Codigo de asiento","Entry code","@!",'ExistCpo("CC6")',X3_USADO_EMUSO,"","CC6","1","","","","","S","A","R","","","","","","","","",""})
		EndIf
		AADD(aSX3,{"CDA","","CDA_CALPRO","C","1","","Calc Sistema","Calc.Sistema","System calc.","Calculo Sistema","Calculo Sistema","System calculation","@!",'Pertence(" 12")',X3_USADO_EMUSO,'"2"',"","1","","","","","S","A","R","","","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","",""})
		AADD(aSX3,{"CDA","","CDA_BASE","N","16","2","Valor Base","Valor Base","Base Value","Valor da Base","Valor de la base","Base Value","@E 9,999,999,999.99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		AADD(aSX3,{"CDA","","CDA_ALIQ","N","5","2","Aliquota","Alicuota","Tax rate","Aliquota","Alicuota","Tax rate","@E 99.99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		AADD(aSX3,{"CDA","","CDA_VALOR","N","16","2","Valor","Valor","Value","Valor","Valor","Value","@E 9,999,999,999.99","",X3_USADO_EMUSO,"","","1",X3_RESER,"","","","S","A","R","","","","","","","","",""})
		
		AADD(aSX3,{"CDA","","CDA_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
				"Tipo Registro","Tipo Registro","Tipo Registro",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
				
		AADD(aSX3,{"CDA","","CDA_CODOLD","C",22,0,"Cod.Lan.Ant","Cod.Lan.Ant","Cod.Lan.Ant",;
				"Cod.Lanc Anterior","Cod.Lanc Anterior","Cod.Lanc Anterior",;
				"@!",'',;
				X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
				"","","","","","","",""})
		
		//Altera flag para chamar IMPSPED no final do processamento do UPDSPED
		lImpSped  := .T.
		
		//Altera SX2, SIX e SXB para inserir o campo CC8_UF
		If SX2->(dbSeek("CC8")) .And. Empty(SX2->X2_UNICO) .Or. Alltrim(SX2->X2_UNICO) <> "CC8_FILIAL+CC8_UF+CC8_CODIGO"
			RecLock("SX2",.F.)
			SX2->X2_UNICO := "CC8_FILIAL+CC8_UF+CC8_CODIGO"
			MsUnLock()
		EndIf
		
		If SIX->(dbSeek("CC81")) .And. SIX->CHAVE <> "CC8_FILIAL+CC8_UF+CC8_CODIGO"
			RecLock("SIX")
			SIX->CHAVE 		:= "CC8_FILIAL+CC8_UF+CC8_CODIGO"
			SIX->DESCRICAO 	:= "Uf+Codigo"
			MsUnLock()
			If !("CC8"$cAlias)
				cAlias += " / "
				cAlias += "CC8"
				aAdd(aArqUpd,"CC8")
			EndIf
			#IFDEF TOP
				TcInternal(60,RetSqlName("CC8") + "|" + RetSqlName("CC8") + "1") //Exclui sem precisar baixar o TOP
			#ELSE
				cDelInd += "CC8"+"/"
			#ENDIF
		EndIf
		
		If SXB->(dbSeek(PADR("CC8",6)+"4"+"01"+"02")) .And. SXB->XB_CONTEM <> "CC8_UF"
			RecLock("SXB",.F.)
			SXB->XB_DESCRI := "UF"
			SXB->XB_CONTEM := "CC8_UF"
			MsUnLock()
		EndIf
	
	EndIf
	
Return lContinua

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CpClassRec³ Autor ³Liber De Esteban       ³ Data ³ 02/05/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria o campo TPREG nas tabelas CC6, CC7 e CDA               ³±±
±±³          ³ Nesse campo sera gravado:                                   ³±±
±±³          ³ CO - registros Convertidos pelo UPDSPED                     ³±±
±±³          ³ IS - registros Importados da receita, com calculo homologado³±±
±±³          ³      via MATXFIS                                            ³±±
±±³          ³ IN - registros Importados da receita, com calculo nao       ³±±
±±³          ³      homologado                                             ³±±
±±³          ³ NA - registros Nao Ativos                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao do SIGAFIS                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CpClassRec()

Local lOk		:= .T.
Local lUpdTbl	:= .F.
Local i			:= 0
Local j			:= 0
Local nX		:= 0
Local aSX3		:= {}
Local aUpdRec	:= {"CC6","CC7","CDA"}
Local aEstrut:= {	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
					"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGATORIO","X3_VLDUSER",;
					"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	}

AADD(aSX3,{"CC6","","CC6_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
		"Tipo Registro","Tipo Registro","Tipo Registro",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})
		
AADD(aSX3,{"CC7","","CC7_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
		"Tipo Registro","Tipo Registro","Tipo Registro",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})
		
AADD(aSX3,{"CC7","","CC7_CODOLD","C",22,0,"Cod.Lan.Ant","Cod.Lan.Ant","Cod.Lan.Ant",;
		"Cod.Lanc Anterior","Cod.Lanc Anterior","Cod.Lanc Anterior",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})
		
AADD(aSX3,{"CDA","","CDA_TPREG","C",2,0,"Tp Registro","Tp Registro","Tp Registro",;
		"Tipo Registro","Tipo Registro","Tipo Registro",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})
		
AADD(aSX3,{"CDA","","CDA_CODOLD","C",22,0,"Cod.Lan.Ant","Cod.Lan.Ant","Cod.Lan.Ant",;
		"Cod.Lanc Anterior","Cod.Lanc Anterior","Cod.Lanc Anterior",;
		"@!",'',;
		X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","","N","V","R","","",;
		"","","","","","","",""})

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(dbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Determina ordem no momento da gravacao                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aSX3[i,2])
				cOrdem		:= ProxOrdem(aSX3[i,1])
				aSX3[i,2] 	:= cOrdem
			EndIf
			
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					If aEstrut[j] $ "X3_NIVEL/X3_TAMANHO/X3_DECIMAL" .And. Valtype(aSX3[i,j]) == "C"
						FieldPut(FieldPos(aEstrut[j]),Val(aSX3[i,j]))
					Else
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			lOk 	:= .T.
			lUpdTbl	:= .T.
		EndIf
	EndIf
Next i

If lUpdTbl
	__SetX31Mode(.F.)
	For nX := 1 to len(aUpdRec)
		dbSelecTArea(aUpdRec[nx])
		dbCloseArea()
		X31UpdTable(aUpdRec[nX])
		If __GetX31Error()
			lOk := .F.
			//Adiciona no aArqUpd para atualizar no final do processamento
			AADD(aArqUpd,aUpdRec[nX])
		EndIf
	Next
EndIf

If lOk

	SX3->(dbSetOrder(2))

	#IFDEF TOP
		If ( TcSrvType()!="AS/400" )
			Begin Transaction
				If SX3->(dbSeek("CDA_CODLAN")) .And. SX3->X3_TAMANHO==22 .And. TcCanOpen(RetSqlName("CDA"))
					cQuery := " UPDATE "+RetSqlName("CDA")
					cQuery += " SET CDA_CODOLD = CDA_CODLAN, "
					cQuery += " CDA_CODLAN = '', "
					cQuery += " CDA_TPREG = 'NA'"
					cQuery += " WHERE CDA_TPREG = '' "
					TCSqlExec(cQuery)
				EndIf
				
				If SX3->(dbSeek("CC7_CODLAN")) .And. SX3->X3_TAMANHO==22 .And. TcCanOpen(RetSqlName("CC7"))
					cQuery := " UPDATE "+RetSqlName("CC7")
					cQuery += " SET CC7_CODOLD = CC7_CODLAN, "
					cQuery += " CC7_CODLAN = '', "
					cQuery += " CC7_TPREG = 'NA'"
					cQuery += " WHERE CC7_TPREG = '' "
					TCSqlExec(cQuery)
				EndIf
				
			End Transaction
		Else
	#ENDIF
			If SX3->(dbSeek("CDA_CODLAN")) .And. SX3->X3_TAMANHO==22
				dbSelectArea("CDA")
				dbGotop()
				While !CDA->(EOF())
					If Empty(CDA->CDA_TPREG)
						RecLock("CDA",.F.)
						CDA->CDA_CODOLD	:= CDA->CDA_CODLAN
						CDA->CDA_CODLAN	:= ''
						CDA->CDA_TPREG	:= "NA"
						MsUnLock()
					EndIf
					dbSkip()
				EndDo
			EndIf
			
			If SX3->(dbSeek("CC7_CODLAN")) .And. SX3->X3_TAMANHO==22
				dbSelectArea("CC7")
				dbGotop()
				While !CC7->(EOF())
					If Empty(CC7->CC7_TPREG)
						RecLock("CC7",.F.)
						CC7->CC7_CODOLD := CC7->CC7_CODLAN
						CC7->CC7_CODLAN := ''
						CC7->CC7_TPREG  := "NA"
						MsUnLock()
					EndIf
					dbSkip()
				EndDo
			EndIf
			
	#IFDEF TOP
		EndIf
	#ENDIF
	
	If SX3->(dbSeek("CC6_CODLAN")) .And. SX3->X3_TAMANHO==22
		dbSelectArea("CC6")
		dbGotop()
		While !CC6->(EOF())
			If Empty(CC6->CC6_TPREG)
				RecLock("CC6",.F.)
				dbDelete()
				MsUnLock()
			EndIf
			CC6->(dbSkip())
		EndDo
	EndIf

EndIf

Return lOk
