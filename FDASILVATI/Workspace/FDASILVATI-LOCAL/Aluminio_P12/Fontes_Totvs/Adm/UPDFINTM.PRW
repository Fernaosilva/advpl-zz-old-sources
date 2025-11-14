#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

#DEFINE NAME_PROC		"Aumento dos Campos de Taxa de Moeda"
#DEFINE LAST_UPDATED	"04/10/2011"
#DEFINE N_TAMANHO 		11
#DEFINE N_TAM_DEC		6
#DEFINE C_PICTURE		"@E 9999.999999"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ UpdFinTM  ºAutor  ³ Gustavo Henrique   º Data ³ 26/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Aumentar o tamanho das casas decimais dos campos referentesº±±
±±º          ³ a taxa de moeda, passando de quatro casas decimais para    º±±
±±º          ³ seis casas decimais.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdFinTM

Local lOk		:= .F.
Local lContinua	:= .T.
Local cArqLog	:= ""
Local cLog		:= ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cFile     := ""

Private oDlg
Private oMainWnd
Private lMsFinalAuto := .F.
Private aArqUpd		 := {}


If Aviso(	NAME_PROC + " - Release " + LAST_UPDATED,;
			"Esta rotina tem como objetivo aumentar o tamanho das casas decimais dos campos referentes à " +;
			"taxa de moeda, passando de 4 (quatro) casas decimais para 6 (seis) casas decimais. " +;
			"Nestes casos, os valores já gravados nos campos de taxa de moeda não sofrerão alteração. " + CRLF + CRLF +;
			"Para maior segurança, é importante realizar um backup completo dos dicionários e base de dados do sistema "+;
			"antes da execução desta rotina." + CRLF + CRLF +;
			"Esta rotina deverá será executada no modo exclusivo.", {"Continuar","Sair"}, 3 ) == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo de Empresas em modo exclusivo      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Set Dele On
	Do While lContinua
		lOpen := MyOpenSM0Ex()
		If !lOpen
			lContinua := MsgYesNo(	"Nao foi possivel a abertura da tabela de empresas de forma exclusiva." + CRLF +;
									"Tenta novamente ?", "Atencao !" ) 
		Else
			Exit
		EndIf	
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa atualizacao dos bancos com moeda zero    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	lContinua .And.;
		MsgYesNo(	"Sistema em modo exclusivo - Ok !" + CRLF +;
					"Deseja continuar com a atualização do "+NAME_PROC+" neste momento ? ", "Atenção")

		Processa( { || ProcTxMda( @cLog ) }, "Aguarde", "Processando atualização de decimais ..." )
                                      
		cLog :=	"Log de Atualização" + CRLF + Replicate("-",128) + CRLF + CRLF +;
					"Atualização de moeda realizada para: " + CRLF + CRLF + cLog
		
		cArqLog := MemoWrite( Criatrab(,.F.) + ".LOG", cLog )
			
		DEFINE FONT oFont NAME "Mono AS" SIZE 6,14
		
		DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida" From 3,0 to 340,417 PIXEL 

		@ 5,5 GET oMemo  VAR cLog MEMO SIZE 200,145 OF oDlg PIXEL

		oMemo:bRClicked := {|| AllwaysTrue() }
		oMemo:oFont := oFont

		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cLog))) ENABLE OF oDlg PIXEL

		ACTIVATE MSDIALOG oDlg CENTER

	EndIf
	
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ProcTxMda  ºAutor ³ Gustavo Henrique   º Data ³ 26/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza o processamento de atualizacao dos campos de taxa  º±±
±±º          ³ das moedas                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcTxMda( cLog )

Local nI		:= 0
Local nX		:= 0
Local lOpen		:= .F.
Local aRecnoSM0	:= {}      

SM0->( dbGotop() )
Do While SM0->( !Eof() )
	Aadd(aRecnoSM0,SM0->(Recno()))
	SM0->( dbSkip() )
EndDo

ProcRegua(Len(aRecnoSM0)*2)

For nI := 1 To Len(aRecnoSM0)
	IncProc()
	SM0->(dbGoto(aRecnoSM0[nI]))
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	RpcClearEnv()
	If !( lOpen := MyOpenSM0Ex() )
		Exit 
	EndIf 
Next nI

If lOpen
	
	For nI := 1 To Len(aRecnoSM0)                     

		SM0->(dbGoto(aRecnoSM0[nI]))

		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

		nModulo		 := 22 //SIGAFIN
		lMsFinalAuto := .F.

		cLog += Replicate("-",128) + CRLF
		cLog += "Empresa : " + SM0->M0_CODIGO + SM0->M0_NOME + CRLF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza grupo de perguntas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando Grupo de Perguntas ...")
		cLog += AtuTMSX1( cLog )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando Dicionario de Dados...")
		cLog += AtuTMSX3( cLog )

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
				cLog += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] + CRLF
			EndIf
		Next nX		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI

EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AtuTMSX3 ºAutor  ³ Gustavo Henrique   º Data ³  26/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processa aumento dos campos de taxa de moeda               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuTMSX3()

Local cLog		:= ''
Local cAlias	:= ''
Local aCampos	:= {}
Local nX		:= 0
                      
// SM2
aCampos := RetCposMoeda( "SM2", "M2_MOED" )
                                            
For nX := 1 To Len( aCampos )
	FINX3Field( aCampos[ nX ], "X3_DECIMAL", N_TAM_DEC )
	FINX3Field( aCampos[ nX ], "X3_PICTURE", C_PICTURE )
Next nX

cAlias += "SM2/"
aAdd( aArqUpd, "SM2" )

// SE1
FINX3Field( "E1_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "E1_TXMOEDA", "X3_PICTURE", C_PICTURE )

FINX3Field( "E1_TXMDCOR", "X3_TAMANHO", N_TAMANHO )
FINX3Field( "E1_TXMDCOR", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "E1_TXMDCOR", "X3_PICTURE", C_PICTURE )

cAlias += "SE1/"
aAdd( aArqUpd, "SE1" )

// SE2
FINX3Field( "E2_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "E2_TXMOEDA", "X3_PICTURE", C_PICTURE )

FINX3Field( "E2_TXMDCOR", "X3_TAMANHO", N_TAMANHO )
FINX3Field( "E2_TXMDCOR", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "E2_TXMDCOR", "X3_PICTURE", C_PICTURE )
                   
cAlias += "SE2/"
aAdd( aArqUpd, "SE2" )

// SE5
FINX3Field( "E5_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "E5_TXMOEDA", "X3_PICTURE", C_PICTURE )

cAlias += "SE5/"
aAdd( aArqUpd, "SE5" )

// SEL
aCampos := RetCposMoeda( "SEL", "EL_TXMOE" )

For nX := 1 To Len( aCampos )
	FINX3Field( aCampos[ nX ], "X3_DECIMAL", N_TAM_DEC )
	FINX3Field( aCampos[ nX ], "X3_PICTURE", C_PICTURE )
Next nX
                      
cAlias += "SEL/"
aAdd( aArqUpd, "SEL" )

// SEI
FINX3Field( "EI_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "EI_TXMOEDA", "X3_PICTURE", C_PICTURE )

cAlias += "SEI/"
aAdd( aArqUpd, "SEI" )

// CTP
FINX3Field( "CTP_TAXA", "X3_TAMANHO", N_TAMANHO )
FINX3Field( "CTP_TAXA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "CTP_TAXA", "X3_PICTURE", C_PICTURE )

cAlias += "CTP/"
aAdd( aArqUpd, "CTP" )

// SF1
FINX3Field( "F1_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "F1_TXMOEDA", "X3_PICTURE", C_PICTURE )

cAlias += "SF1/"
aAdd( aArqUpd, "SF1" )

// SF2
FINX3Field( "F2_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "F2_TXMOEDA", "X3_PICTURE", C_PICTURE )
                   
cAlias += "SF2/"
aAdd( aArqUpd, "SF2" )

// SC7
FINX3Field( "C7_TXMOEDA", "X3_DECIMAL", N_TAM_DEC )
FINX3Field( "C7_TXMOEDA", "X3_PICTURE", C_PICTURE )

cAlias += "SC7/"
aAdd( aArqUpd, "SC7" )

cLog := CRLF + "Foram alteradas as estruturas das seguintes tabelas : " + cAlias + CRLF 

Return( cLog )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AtuTMSX1 ºAutor  ³ Gustavo Henrique   º Data ³  27/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza decimais das perguntas referentes a taxa de moeda º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuTMSX1()

Local aAreaSX1	:= SX1->( GetArea() )
Local lSX1		:= .F.
Local cLog		:= ""
Local cAlias	:= ""          
Local nTamGrp	:= Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
dbSetOrder( 1 )
   
If MsSeek(PadR("AFI350",nTamGrp)+"08")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := N_TAMANHO
	SX1->X1_DECIMAL := N_TAM_DEC
	MsUnLock()
	cAlias += "AFI35008/"
	lSX1 := .T.
EndIf

If MsSeek(PadR("AFI350",nTamGrp)+"09")
	RecLock("SX1",.F.)
	SX1->X1_TAMANHO := N_TAMANHO
	SX1->X1_DECIMAL := N_TAM_DEC
	MsUnLock()
	cAlias += "AFI35009/"
	lSX1 := .T.
EndIf

If lSX1
	cLog := CRLF + "Foram alteradas as seguintes perguntas no SX1 : " + cAlias + CRLF
EndIf

RestArea( aAreaSX1 )

Return cLog


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MyOpenSM0Ex ºAutor ³ Microsiga        º Data ³  16/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Abre tabela de empresas em modo exclusivo. Retorna .T.     º±±
±±º          ³ se houve sucesso na abertura ou .F. se houve falha.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
                  
Local nLoop := 0 
Local lOpen	:= .F.

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 100 ) 
Next nLoop 

Return( lOpen )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RetCposMoeda ºAutor ³ Gustavo Henrique º Data ³ 27/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna todos os campos de taxa de moeda a partir de um    º±±
±±º          ³ alias e string parcial do nome do campo.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Alias da tabela que possui os campos de taxa moeda º±±
±±º          ³ EXPC2 - String com o nome parcial do campo de taxa         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetCposMoeda( cAlias, cStrCpo )
  
Local aCampos	:= {}
Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->( GetArea() )
      
SX3->( dbSetOrder( 1 ) )
SX3->( MsSeek( cAlias ) )

Do While SX3->( ! EoF() .And. X3_ARQUIVO == cAlias )

	If cStrCpo $ SX3->X3_CAMPO
 		AAdd( aCampos, SX3->X3_CAMPO )
	EndIf
	
	SX3->( dbSkip() )

EndDo
                 
RestArea( aAreaSX3 )
RestArea( aArea )

Return( aCampos )