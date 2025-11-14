#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"

#DEFINE NAME_PROC    "Cadastro de Bancos"
#DEFINE LAST_UPDATED "16/03/2010"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ UpdFinBco บAutor  ณ Gustavo Henrique   บ Data ณ 16/03/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar campo A6_MOEDA para moeda 1 se o conteudo for    บฑฑ
ฑฑบ          ณ igual a zero para correta utilizacao da melhoria de        บฑฑ
ฑฑบ          ณ "Controle de Saldos em Multiplas Moedas"                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdFinBco

Local lOk		:= .F.
Local lContinua	:= .T.
Local cArqLog	:= ""
Local cTexto	:= ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cFile     := ""

Private oDlg
Private oMainWnd
Private lMsFinalAuto := .F.

If Aviso(	"Atualiza็ใo do " + NAME_PROC + " Release " + LAST_UPDATED,;
			"Esta rotina tem como objetivo atualizar os bancos que foram cadastrados antes da aplica็ใo do" +;
			"boletim t้cnico Controle de Saldos Bancแrios em M๚ltiplas Moedas e estใo com moeda igual a zero. " +;
			'Nestes casos, serแ atualizado o campo "Moeda" com o valor "1".' + CRLF + CRLF +;
			"Para maior seguran็a, ้ importante realizar um backup completo dos dicionแrios e base de dados do sistema "+;
			"antes da execu็ใo desta rotina." + CRLF + CRLF +;
			"Esta rotina deverแ serแ executada no modo exclusivo.", {"Continuar","Sair"}, 3 ) == 1

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Abre o arquivo de Empresas em modo exclusivo      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Do While lContinua
		lOpen := MyOpenSM0Ex()
		If !lOpen
			lContinua := MsgYesNo(	"Nao foi possivel a abertura da tabela de empresas de forma exclusiva." + CRLF +;
									"Tenta novamente ?", "Atencao !" ) 
		Else
			Exit
		EndIf	
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processa atualizacao dos bancos com moeda zero    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If	lContinua .And.;
		MsgYesNo(	"Sistema em modo exclusivo - Ok !" + CRLF +;
					"Deseja continuar com a atualiza็ใo do "+NAME_PROC+" neste momento ? ", "Aten็ใo")

		Processa( { || ProcMdaBco( @cTexto ) }, "Aguarde", "Processando atualiza็ใo dos bancos ..." )
                                      
		cTexto :=	"Log de Atualiza็ใo" + CRLF + Replicate("-",128) + CRLF + CRLF +;
					"Atualiza็ใo de moeda realizada para: " + CRLF + CRLF + cTexto
		
		cArqLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
		DEFINE FONT oFont NAME "Mono AS" SIZE 6,14
		
		DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida" From 3,0 to 340,417 PIXEL 

		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL

		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont

		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

		ACTIVATE MSDIALOG oDlg CENTER

	EndIf
	
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ProcMdaBco บAutor ณ Gustavo Henrique   บ Data ณ 15/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza o processamento de atualizacao das moedas          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcMdaBco( cTexto )

Local nI		:= 0
Local lOpen		:= .F.
Local aRecnoSM0	:= {}
Local lMoeda	:= .F.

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
		IncProc()
		If Select("SM0") == 0
			If !( lOpen := MyOpenSM0Ex() )
				Exit 
			EndIf                                          
		EndIf
				
		SM0->(dbGoto(aRecnoSM0[nI]))
		
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,,{"SA6"})
                                              
		If ChkFile("SA6",.T.)

			// Verifica se existe o campo A6_MOEDA no dicionario
			SX3->( dbSetOrder( 2 ) )
			lMoeda := SX3->( MsSeek( "A6_MOEDA" ) ) .And. SX3->X3_USADO == X3_USADO_EMUSO

			If cPaisLoc == "BRA" .And. lMoeda

				cTexto += "Empresa : " + RTrim( SM0->M0_CODIGO ) + " - " + RTrim( SM0->M0_NOME ) + CRLF + CRLF
	
				SA6->( dbSetOrder( 1 ) )
				SA6->( MsSeek( xFilial("SA6") ) )
				
				Do While SA6->( ! EoF() .And. A6_FILIAL == xFilial( "SA6" ) )
					If Empty( SA6->A6_MOEDA )
						cTexto += "   Banco/Ag./Conta: "	+ RTrim( SA6->A6_COD ) +;
													" / "	+ RTrim( SA6->A6_AGENCIA ) +;
													" / " 	+ RTrim( SA6->A6_NUMCON ) + CRLF
						RecLock( "SA6", .F. )
						SA6->A6_MOEDA := 1
						SA6->( MsUnLock() )
					EndIf	
					SA6->( dbSkip() )
				EndDo
			
				cTexto += CRLF
			
			EndIf
			               
		EndIf	          

		RpcClearEnv()
		     
	Next nI

EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MyOpenSM0Ex บAutor ณ Microsiga        บ Data ณ  16/03/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Abre tabela de empresas em modo exclusivo. Retorna .T.     บฑฑ
ฑฑบ          ณ se houve sucesso na abertura ou .F. se houve falha.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()
                  
Local nLoop := 0 
Local lOpen	:= .F.

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	SET DELETE ON
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 100 ) 
Next nLoop 

Return( lOpen )