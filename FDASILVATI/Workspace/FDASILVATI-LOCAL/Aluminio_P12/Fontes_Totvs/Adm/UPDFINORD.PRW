#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"

#DEFINE NAME_PROC    "Dicionแrio de Campos (SX3)"
#DEFINE LAST_UPDATED "16/02/2011"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ UpdFinOrd บAutor  ณ Gustavo Henrique   บ Data ณ 31/01/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar o campo X3_ORDEM das tabelas atualizadas pelo    บฑฑ
ฑฑบ          ณ U_UPDFIN com ordenacao incorreta.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdFinOrd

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
			"Esta rotina tem como objetivo corrigir a ordem dos campos atualizados pelo compatibilizador "	+;
			"UPDFIN do m๓dulo Financeiro, que foram gravados com ordena็ใo incorreta. " + CRLF + CRLF		+;
			'Neste caso, serแ identificado o campo da tabela em que ocorreu o "salto" na ordena็ใo e a '	+;
			"partir deste campo, renumerar de forma correta os pr๓ximos campos."+ CRLF + CRLF +;
			"Para maior seguran็a, ้ importante realizar um backup completo dos dicionแrios e base de dados do sistema " +;
			"antes da execu็ใo desta rotina." + CRLF + CRLF +;
			"Esta rotina deverแ serแ executada no modo exclusivo."+CRLF, {"Continuar","Sair"}, 3 ) == 1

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
					"Deseja continuar com a atualiza็ใo do "+NAME_PROC+" agora ? ", "Aten็ใo")

		Processa( { || ProcOrdFin( @cTexto ) }, "Aguarde", "Processando atualiza็ใo do Dicionแrio SX3 ..." )
                                      
		cTexto :=	"Log de Atualiza็ใo" + CRLF + Replicate("-",128) + CRLF + cTexto
		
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
ฑฑบPrograma  ณ ProcOrdFin บAutor ณ Gustavo Henrique   บ Data ณ 31/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza o processamento de atualizacao do dicionario SX3   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcOrdFin( cTexto )

Local nI		:= 0
Local nX		:= 0
Local nY		:= 0
Local nLenCpo	:= 0
Local lOpen		:= .F.
Local aRecnoSM0	:= {}
Local aTabFin 	:= {}
Local aRecTab 	:= {}
Local aOrdSX3	:= RetOrdSX3()
Local nOrd		:= 0
Local cOrdem	:= ""

aTabFin := {	"CCO", "CN5", "FI2", "FI7", "FI8", "FI9", "FIE", "FIG", "FIJ", "FIM", "FIN", "FIO", "FIP", "FIQ", "FIR", "FIS", "FIT", "FIU", ;
				"FIV", "FIW", "FIX", "FIY", "FIZ", "FR0", "FR3", "FR9", "FRD", "LC8", "LC9", "SA1", "SA2", "SA6", "SB1", "SE1", "SE2", "SE3", ;
				"SE4", "SE5", "SE6", "SEB", "SED", "SEE", "SEF", "SEK", "SET", "SF1", "SF2", "SF4", "SFE", "SFF", "SFR", "SFQ" }

SM0->( dbGotop() )
Do While SM0->( !Eof() )
	Aadd(aRecnoSM0,SM0->(Recno()))
	SM0->( dbSkip() )
EndDo

For nI := 1 To Len(aRecnoSM0)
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
	
		If Select("SM0") == 0
			If !( lOpen := MyOpenSM0Ex() )
				Exit 
			EndIf                                          
		EndIf
				
		SM0->(dbGoto(aRecnoSM0[nI]))
		
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,,{"SX3"})
                    
  		nLenCpo := Len( SX3->X3_CAMPO )
                                              
		If ChkFile("SX3",.T.)
                                             
			cTexto += CRLF
			cTexto += "Empresa: " + RTrim( SM0->M0_CODIGO ) + " - " + RTrim( SM0->M0_NOME ) + CRLF 
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Percorre todas as tabelas atualizadas pelo update do Financeiro - UPDFIN ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			For nX := 1 To Len( aTabFin )
			
				aRecTab := {}
				nOrd	:= 1

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Identifica ocorrencias com ordenacao incorreta e armazena em aRecTab  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				SX3->( dbSeek( aTabFin[ nX ] ) )
				         
				Do While SX3->( ! EoF() ) .And. SX3->X3_ARQUIVO == aTabFin[ nX ]
                       
					cOrdem := aOrdSX3[ nOrd ]

					If SX3->X3_ORDEM <> cOrdem
						AAdd( aRecTab, { SX3->( Recno() ), SX3->X3_CAMPO, SX3->X3_ORDEM, cOrdem } )
					EndIf            

					nOrd ++
					
					SX3->( dbSkip() )
					
				EndDo	
			                         
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Percorre ocorrencias identificadas atualizando com a ordenacao correta ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				For nY := 1 To Len( aRecTab )
					                                                                  
					SX3->( dbGoTo( aRecTab[ nY, 1 ] ) )
					
					RecLock( "SX3", .F. )
					SX3->X3_ORDEM := aRecTab[ nY, 4 ] 
					SX3->( MsUnLock() )
					
					cTexto += CRLF
					cTexto += "  Campo: "        + PadR(  aRecTab[ nY, 2 ], nLenCpo ) + " / " 
					cTexto += "Ordem anterior: " + RTrim( aRecTab[ nY, 3 ] ) + " / "
					cTexto += "Ordem alterada: " + RTrim( aRecTab[ nY, 4 ] ) 

				Next nY
				
			Next nX
		
			If ! ( "Campo" $ cTexto )
				cTexto += "Nใo foram encontradas ocorr๊ncias para atualiza็ใo!"
			EndIf

			cTexto += CRLF
			               
		EndIf

		RpcClearEnv()

	Next nI

EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MyOpenSM0Ex บAutor ณ Gustavo Henrique บ Data ณ  31/01/11   บฑฑ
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

                         	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RetOrdSX3 บ Autor ณ Gustavo Henrique  บ Data ณ  02/01/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta array com a sequencia do campo X3_ORDEM especifico,  บฑฑ
ฑฑบ          ณ conforme ordem dos campos do SX3.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetOrdSX3()

Local aRet := {}     
Local cOrd := "00"

Do While cOrd < "Z9"

	cOrd := Soma1( cOrd )
	
	If SubStr( cOrd, 2, 1 ) == "A"
		Do While SubStr( cOrd, 2, 1 ) != "0" 
			cOrd := Soma1( cOrd )
		EndDo
	EndIf

	AAdd( aRet, cOrd )

EndDo

Return aRet