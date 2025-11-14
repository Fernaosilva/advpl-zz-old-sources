#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
//#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'şÀ'
STATIC cCodOpe := SPACE(4)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSCR  ³ Autor ³ Daher		         ³ Data ³ 16.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSCU()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd  
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSCU"
Private cChamado  := "TPAHHB"
Private cRef      := "Criação dos anexos Quimioterapia, Radioterapia e OPME"
Private cRefB     := ""

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
AADD(aSays,STR0003) //"e demais ajustes referentes a FNC abaixo:"
AADD(aSays, "   CHAMADO: " + cChamado) //"   CHAMADO: "
AADD(aSays,STR0004 + cRef) //"   Referência: "
AADD(aSays,Space(23) + cRefB) //"   Referência: "
AADD(aSays,STR0005) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local cCodigo	:= ""


ProcRegua(1)
IncProc(STR0010) //"Verificando integridade dos dicionários...."
If Empty(cCodOpe)
	MsgStop("Informe uma operadora para processamento! O compatibilizador nao sera executado.")
    return
Endif
		
If lOpen
	
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf
		
		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Cria Tabela				      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")		
		cTexto += PLSAtuSX2()		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os dicionários        ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")		
		cTexto += PLSAtuSX3()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza as Consultas	      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSXB()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Indices		      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSIX()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Gatilhos		      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSX7()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Helps de Campo     ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	IncProc("Atualizando Help de Campo...")		
	    cTexto += PlsAtuHlp()
					          		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os dicionários        ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Pastas...")		
		cTexto += PLSAtuSXA()   

		
		IncProc("Limpando a stored procedure...")
		//limpo a stored procedure de sequencial de nro de autorizacao            
		cEmpAtu 		:= SM0->M0_CODIGO
		cCTB020 		:= IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
		cMSSTRZERO		:= IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAtu, "MSSTRZERO")
		cMSSOMA1  		:= IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAtu, "MSSOMA1")
		cPLNUMAUT		:= "PLNUMAUT" + SubStr(cMSSOMA1,Len(cMSSOMA1)-5,Len(cMSSOMA1))
		cNaoUsado	:= ""
		If TCSPExist(cPLNUMAUT)
			cStr:= 'DROP PROCEDURE '+ cPLNUMAUT
       		TCSqlExec(cStr)
		Endif  
		
		IncProc("Atualizando Menu Portal")
		
		
		aCodigo := {}
		aMenu2  := {}
		/*AAdd( aMenu2, { "000008","      ","Anexo Quimioterapia"	,"Anexo Quimioterapia"	,"Anexo Quimioterapia"	,"000120"	,"PLSXFUN" ,"W_PPLANQUI.APW",8 } )
		Aadd( aMenu2, { "000008","      ","Anexo Radioteraia"	,"Anexo Radioteraia"	,"Anexo Radioteraia"	,"000120"	,"PLSXFUN" ,"W_PPLANRAD.APW",8 } )
		AAdd( aMenu2, { "000008","      ","Anexo OPME"		 	,"Anexo OPME"			,"Anexo OPME"			,"000120"	,"PLSXFUN" ,"W_PPLANOPM.APW",8 } )
   
		
		For nX := 1 To Len(aMenu2)
		    
		    AI8->(DbSetORder(1))
		     nRecAI8 := 0
		     
		     cSql3 := " SELECT MAX(AI8_CODMNU) MAX FROM "+RetSqlName("AI8")	
			 cSql3 += " WHERE "
			 cSql3 += " D_E_L_E_T_ = ' ' "
			 PlsQuery(cSql3,'TrbAX1')
			    
		    lFound := .F.
		    cSql := 'SELECT R_E_C_N_O_ REC FROM '+RetSqlName('AI8')
			cSql += " WHERE AI8_FILIAL = '"+xFilial('AI8')+"'" 
			cSql += " AND AI8_PORTAL = '"+aMenu2[nX][1]+"'" 
		    cSql += " AND AI8_ROTINA like '%"+aMenu2[nX][8]+"%'" 	      
			cSql += " AND D_E_L_E_T_ = ' ' " 
			PlsQuery(cSql,'TrbSql')
			If !TrbSql->(Eof()) .and. TrbSql->REC <> 0
				lFound := .T.  
				nRecAI8 := TrbSql->REC
			Endif       
        
			cSql2 := " SELECT AI8_CODMNU FROM "+RetSqlName("AI8")+"	
			cSql2 += " WHERE "
			cSql2 += " AI8_PORTAL = '"+aMenu2[nX][1]+"' AND "
			cSql2 += " AI8_TEXTO LIKE '%Principal%' AND "
			cSql2 += " D_E_L_E_T_ = ' ' "
			PlsQuery(cSql2,'TrbAXX')
		            
			If lFound
				AI8->(DbGoTo(nRecAI8))
			Endif
			AI8->(RecLock("AI8",!lFound))
			AI8->AI8_FILIAL := xFilial("AI8")
			AI8->AI8_PORTAL := aMenu2[nX][1]
			If !lFound
				AI8->AI8_CODMNU := strzero(VAL(TrbAX1->MAX)+1,6)
			Endif
			AI8->AI8_TEXTO  := aMenu2[nX][3]
			If AI8->(FieldPos("AI8_TEXTOS"))<>0
				AI8->AI8_TEXTOS := aMenu2[nX][5]
			EndIf
			If AI8->(FieldPos("AI8_TEXTOE"))<>0			
				AI8->AI8_TEXTOE := aMenu2[nX][4]
			EndIf
			AI8->AI8_CODPAI := TrbAXX->AI8_CODMNU
			AI8->AI8_WEBSRV := aMenu2[nX][7]
			AI8->AI8_ROTINA := aMenu2[nX][8]
			
			If AI8->(FieldPos("AI8_ORDEM"))<>0			
				AI8->AI8_ORDEM := aMenu2[nX][9]
			endif
			AI8->(MsUnLock())
			
			TrbSql->(DbCloseArea())
			TrbAXX->(DbCloseArea())
			TrbAX1->(DbCloseArea())
		Next
		*/	
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]") // Atualizacao Concluida
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017, STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		IncProc("Atuaalizado layout de guias")		
		If !FindFunction('_xFAtuGAn')
			MSgAlert('Atualize o programa PLSLOAD.PRW e execute novamente o compatibilizador.')
		Else
			cTexto += _xFAtuGAn(cCodOpe)
		Endif     
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0026 //"Não foram selecionadas nenhuma empresa para Atualização"
		EndIf
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021 +" ["+cChamado+"]"+ STR0022  From 3,0 to 340,417 PIXEL //"   FNC: "###"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX2º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX2 -                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()

Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX2' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME'  , 'X2_NOMESPA', 'X2_NOMEENG', ;
			 'X2_DELET', 'X2_MODO', 'X2_TTS'    , 'X2_ROTINA', 'X2_PYME'   , 'X2_UNICO'  }

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )	// X2_CHAVE 

cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

AADD (aSX2,{	'B4A',; 	   							//X2_ALIAS 
			'',;										// X2_PATH
			'B4A'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			'Cabecalho Quimio/Radio/Opme' ,;							// X2_NOME //'Prod X Fx Salarial X Qtd'
			'Cabecalho Quimio/Radio/Opme' ,;							// X2_NOMESPA //'Prod X Fx Salarial X Qtd'
			'Cabecalho Quimio/Radio/Opme'  ,;								// X2_NOMEENG //'Prod X Fx Salarial X Qtd'
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'E',;										// X2_MODOUN
			'E',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'B4A_FILIAL+B4A_OPEMOV+B4A_ANOAUT+B4A_MESAUT+B4A_NUMAUT',;										// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY


AADD (aSX2,{	'B4C',; 	   							//X2_ALIAS 
			'',;										// X2_PATH
			'B4C'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			'Itens Quimio/Radio/Opme' ,;							// X2_NOME //'Prod X Fx Salarial X Qtd'
			'Itens Quimio/Radio/Opme' ,;							// X2_NOMESPA //'Prod X Fx Salarial X Qtd'
			'Criticas Quimio/Radio/Opme'  ,;								// X2_NOMEENG //'Prod X Fx Salarial X Qtd'
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'E',;										// X2_MODOUN
			'E',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'B4C_FILIAL+B4C_OPEMOV+B4C_ANOAUT+B4C_MESAUT+B4C_NUMAUT+B4C_SEQUEN',;										// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY

dbSelectArea( 'SX2' )
SX2->(dbSetOrder( 1 ))

For nI := 1 To Len( aSX2 )
	If !Empty(aSX2[nI][1])
		If !SX2->( MsSeek(aSX2[nI,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[nI,1]$cAlias)
			cAlias += aSX2[nI,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[nI,1])
		EndIf
		For nJ:=1 To Len(aSX2[nI])
			If SX2->( FieldPos(aEstrut[nJ]) ) >0 .And. aSX2[nI,nJ] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ]) )
			EndIf
		Next nJ
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados..."+aSX2[nI,1]+")") 
		ProcessMessage()
	EndIf
  
Next nI

If lSX2
	cTexto += "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

cTexto += CRLF + 'Final da Atualizacao dos Dicionários de Tabelas' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PLSAtuSX3 ³ Autor ³ Leonardo Candido      ³ Data ³16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX3()

Local aArea 		:= GetArea()
Local nI      		:= 0
Local nJ      		:= 0
Local aSX3  		:= {}                                          	
Local cTexto 		:= ""
//Local lInclui		:= .F.
Local cOrdemBAQ     := ""
Local cOrdemBAQ2    := ""
Local cOrdemBAU     := ""
Local cOrdem := '00'
Local lSX3			:= .F.
Local cAlias		:= ""   
Local cCampos		:= ""
Local aHelpB0X2     := {}
Local aHelpB0X3     := {}
Local aHelpBAQ1     := {}
Local aHelpBAQ2     := {}
Local aHelpBAU      := {}


aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


dbSelectArea("SX3")
//SX3->(dbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
SX3->( dbSetOrder(2)) // X3_CAMPO
                                                                                          

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO // //'Filial'
			'Filial',;		   							   				// X3_TITSPA //'Filial'
			'Filial',;									   				// X3_TITENG //'Filial'
			'Filial do Sistema',;						   				// X3_DESCRIC // //'Filial do Sistema'
			'Filial do Sistema',;						   				// X3_DESCSPA //'Filial do Sistema'
			'Filial do Sistema',;		   				   				// X3_DESCENG //'Filial do Sistema'
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'€€€€€€€€€€€€€€€',;							   				// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"şA",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   											// X3_TITULO // //'Filial'
			'Operadora',;													// X3_TITSPA //'Filial'
			'Operadora',;													// X3_TITENG //'Filial'
			'Operadora',;												// X3_DESCRIC // //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4A_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->B4A_OPEMOV,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'PlsintPad()',;		   												// X3_RELACAO
			'B89PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_STATUS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Status',;		   											// X3_TITULO // //'Filial'
			'Status',;													// X3_TITSPA //'Filial'
			'Status',;													// X3_TITENG //'Filial'
			'Status',;												// X3_DESCRIC // //'Filial do Sistema'
			'Status',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Status',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'"1"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("B4A_STATUS",B4A->B4A_STATUS)                                           ',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_AUDITO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Auditoria?',;		   											// X3_TITULO // //'Filial'
			'Auditoria?',;													// X3_TITSPA //'Filial'
			'Auditoria?',;													// X3_TITENG //'Filial'
			'Auditoria?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Auditoria?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Auditoria?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Sim;0=Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("B4A_AUDITO",B4A->B4A_AUDITO)',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CANCEL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cancelada?',;		   											// X3_TITULO // //'Filial'
			'Cancelada?',;													// X3_TITSPA //'Filial'
			'Cancelada?',;													// X3_TITENG //'Filial'
			'Cancelada?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cancelada?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cancelada?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Sim;0=Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'X3COMBO("B4A_CANCEL",B4A->B4A_CANCEL)',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NUMLIB',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			18,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   											// X3_TITULO // //'Filial'
			'Nro Autori',;													// X3_TITSPA //'Filial'
			'Nro Autori',;													// X3_TITENG //'Filial'
			'Nro Autorizacao',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Autorizacao',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Autorizacao',;		   										// X3_DESCENG //'Filial do Sistema'
			'@R !!!!.!!!!.!!.!!!!!!!!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'B4A->(B4A_OPEMOV+B4A_ANOAUT+B4A_MESAUT+B4A_NUMAUT)',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ANOAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Autori',;		   											// X3_TITULO // //'Filial'
			'Ano Autori',;													// X3_TITSPA //'Filial'
			'Ano Autori',;													// X3_TITENG //'Filial'
			'Ano Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_MESAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Autori',;		   											// X3_TITULO // //'Filial'
			'Mes Autori',;													// X3_TITSPA //'Filial'
			'Mes Autori',;													// X3_TITENG //'Filial'
			'Mes Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   											// X3_TITULO // //'Filial'
			'Nro Autori',;													// X3_TITSPA //'Filial'
			'Nro Autori',;													// X3_TITENG //'Filial'
			'Nro Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_REGANS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Reg Ans',;		   											// X3_TITULO // //'Filial'
			'Reg Ans',;													// X3_TITSPA //'Filial'
			'Reg Ans',;													// X3_TITENG //'Filial'
			'Registro ANS',;												// X3_DESCRIC // //'Filial do Sistema'
			'Registro ANS',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Registro ANS',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'Posicione("BA0",1,xFilial("B4A")+M->B4A_OPEMOV,"BA0_SUSEP")',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_GUIREF',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			18,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Gui.Ref',;		   											// X3_TITULO // //'Filial'
			'Nro.Gui.Ref',;													// X3_TITSPA //'Filial'
			'Nro.Gui.Ref',;													// X3_TITENG //'Filial'
			'Número da Guia Referenciada',;												// X3_DESCRIC // //'Filial do Sistema'
			'Número da Guia Referenciada',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Número da Guia Referenciada',;		   										// X3_DESCENG //'Filial do Sistema'
			'@R !!!!.!!!!.!!-!!!!!!!!',;														// X3_PICTURE
			'If(Empty(M->B4A_GUIREF),.T.,PLA09ALIB(M->B4A_GUIREF))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4A',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_SENHA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Senha',;		   											// X3_TITULO // //'Filial'
			'Senha',;													// X3_TITSPA //'Filial'
			'Senha',;													// X3_TITENG //'Filial'
			'Senha',;												// X3_DESCRIC // //'Filial do Sistema'
			'Senha',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Senha',;		   										// X3_DESCENG //'Filial do Sistema'
			'@R!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATPRO',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Data Aut.',;		   											// X3_TITULO // //'Filial'
			'Data Aut.',;													// X3_TITSPA //'Filial'
			'Data Aut.',;													// X3_TITENG //'Filial'
			'Data Autorização',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Autorização',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Autorização',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATSOL',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Data Sol.',;		   											// X3_TITULO // //'Filial'
			'Data Sol.',;													// X3_TITSPA //'Filial'
			'Data Sol.',;													// X3_TITENG //'Filial'
			'Data Solicitação',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Solicitação',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Solicitação',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'dDataBase',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'R',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_GUIOPE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			20,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nr.Guia Oper',;		   											// X3_TITULO // //'Filial'
			'Nr.Guia Oper',;													// X3_TITSPA //'Filial'
			'Nr.Guia Oper',;													// X3_TITENG //'Filial'
			'Numero da Guia na Operadora',;												// X3_DESCRIC // //'Filial do Sistema'
			'Numero da Guia na  Operadora',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Numero da Guia na  Operadora',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_USUARI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			17,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Matricula',;		   											// X3_TITULO // //'Filial'
			'Matricula',;													// X3_TITSPA //'Filial'
			'Matricula',;													// X3_TITENG //'Filial'
			'Matricula',;												// X3_DESCRIC // //'Filial do Sistema'
			'Matricula',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Matricula',;		   										// X3_DESCENG //'Filial do Sistema'
			'@R !!!!.!!!!.!!!!!!.!!-!',;														// X3_PICTURE
			'PLA09AUSU()',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'If(Inclui,"",B4A->(B4A_OPEUSR+B4A_CODEMP+B4A_MATRIC+B4A_TIPREG+B4A_DIGITO))',;		   												// X3_RELACAO
			'BY2PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'B4A->(B4A_OPEUSR+B4A_CODEMP+B4A_MATRIC+B4A_TIPREG+B4A_DIGITO)',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_MATANT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			17,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mat. Antiga',;		   											// X3_TITULO // //'Filial'
			'Mat. Antiga',;													// X3_TITSPA //'Filial'
			'Mat. Antiga',;													// X3_TITENG //'Filial'
			'Mat. Antiga',;												// X3_DESCRIC // //'Filial do Sistema'
			'Mat. Antiga',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Mat. Antiga',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_OPEUSR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   											// X3_TITULO // //'Filial'
			'Operadora',;													// X3_TITSPA //'Filial'
			'Operadora',;													// X3_TITENG //'Filial'
			'Operadora',;												// X3_DESCRIC // //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP



cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CODEMP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Empresa',;		   											// X3_TITULO // //'Filial'
			'Empresa',;													// X3_TITSPA //'Filial'
			'Empresa',;													// X3_TITENG //'Filial'
			'Empresa',;												// X3_DESCRIC // //'Filial do Sistema'
			'Empresa',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Empresa',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP
                     
cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CONEMP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			12,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Contrato',;		   											// X3_TITULO // //'Filial'
			'Contrato',;													// X3_TITSPA //'Filial'
			'Contrato',;													// X3_TITENG //'Filial'
			'Contrato',;												// X3_DESCRIC // //'Filial do Sistema'
			'Contrato',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Contrato',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_SUBCON',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			9,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Subcontrato',;		   											// X3_TITULO // //'Filial'
			'Subcontrato',;													// X3_TITSPA //'Filial'
			'Subcontrato',;													// X3_TITENG //'Filial'
			'Subcontrato',;												// X3_DESCRIC // //'Filial do Sistema'
			'Subcontrato',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Subcontrato',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_VERCON',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Versao Cont.',;		   											// X3_TITULO // //'Filial'
			'Versao Cont.',;													// X3_TITSPA //'Filial'
			'Versao Cont.',;													// X3_TITENG //'Filial'
			'Versao Cont.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Versao Cont.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Versao Cont.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_VERSUB',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ver.Sub.Con.',;		   											// X3_TITULO // //'Filial'
			'Ver.Sub.Con.',;													// X3_TITSPA //'Filial'
			'Ver.Sub.Con.',;													// X3_TITENG //'Filial'
			'Ver.Sub.Con.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ver.Sub.Con.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ver.Sub.Con.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_MATRIC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			6,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Matricula',;		   											// X3_TITULO // //'Filial'
			'Matricula',;													// X3_TITSPA //'Filial'
			'Matricula',;													// X3_TITENG //'Filial'
			'Matricula',;												// X3_DESCRIC // //'Filial do Sistema'
			'Matricula',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Matricula',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TIPREG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tipo Reg.',;		   											// X3_TITULO // //'Filial'
			'Tipo Reg.',;													// X3_TITSPA //'Filial'
			'Tipo Reg.',;													// X3_TITENG //'Filial'
			'Tipo Reg.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tipo Reg.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tipo Reg.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DIGITO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Digito',;		   											// X3_TITULO // //'Filial'
			'Digito',;													// X3_TITSPA //'Filial'
			'Digito',;													// X3_TITENG //'Filial'
			'Digito',;												// X3_DESCRIC // //'Filial do Sistema'
			'Digito',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Digito',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NOMUSR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			70,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Usr.',;		   											// X3_TITULO // //'Filial'
			'Nome Usr.',;													// X3_TITSPA //'Filial'
			'Nome Usr.',;													// X3_TITENG //'Filial'
			'Nome Usr.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nome Usr.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nome Usr.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
				{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_PESO',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Peso',;		   											// X3_TITULO // //'Filial'
			'Peso',;													// X3_TITSPA //'Filial'
			'Peso',;													// X3_TITENG //'Filial'
			'Peso (kg).',;												// X3_DESCRIC // //'Filial do Sistema'
			'Peso (kg)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Peso (kg)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ALTURA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Altura',;		   											// X3_TITULO // //'Filial'
			'Altura',;													// X3_TITSPA //'Filial'
			'Altura',;													// X3_TITENG //'Filial'
			'Altura (cm).',;												// X3_DESCRIC // //'Filial do Sistema'
			'Altrua (cm)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Altura (cm)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_SUPCOR',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Sup.Corp.',;		   											// X3_TITULO // //'Filial'
			'Sup.Corp.',;													// X3_TITSPA //'Filial'
			'Sup.Corp.',;													// X3_TITENG //'Filial'
			'Superficie Corporal (m2)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Superficie Corporal (m2)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Superficie Corporal (m2)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 99.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_IDADE',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Idade',;		   											// X3_TITULO // //'Filial'
			'Idade',;													// X3_TITSPA //'Filial'
			'Idade',;													// X3_TITENG //'Filial'
			'Idade',;												// X3_DESCRIC // //'Filial do Sistema'
			'Idade',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Idade',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_SEXO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			,;															// X3_DECIMAL
			'Sexo',;		   											// X3_TITULO // //'Filial'
			'Sexo',;													// X3_TITSPA //'Filial'
			'Sexo',;													// X3_TITENG //'Filial'
			'Sexo',;												// X3_DESCRIC // //'Filial do Sistema'
			'Sexo',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Sexo',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NOMSOL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			30,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nome Solic.',;		   											// X3_TITULO // //'Filial'
			'Nome Solic.',;													// X3_TITSPA //'Filial'
			'Nome Solic.',;													// X3_TITENG //'Filial'
			'Nome Prof. Solicitante',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nome Prof. Solicitante',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nome Prof. Solicitante',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TELSOL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			13,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tel. Solic.',;		   											// X3_TITULO // //'Filial'
			'Tel. Solic.',;													// X3_TITSPA //'Filial'
			'Tel. Solic.',;													// X3_TITENG //'Filial'
			'Telefone Prof. Solicitante',;												// X3_DESCRIC // //'Filial do Sistema'
			'Telefone Prof. Solicitante',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Telefone Prof. Solicitante',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_EMASOL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			60,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Email Solic.',;		   											// X3_TITULO // //'Filial'
			'Email Solic.',;													// X3_TITSPA //'Filial'
			'Email Solic.',;													// X3_TITENG //'Filial'
			'Email Prof. Solicitante',;												// X3_DESCRIC // //'Filial do Sistema'
			'Email Prof. Solicitante',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Email Prof. Solicitante',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TIPANE',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tipo Anexo',;		   											// X3_TITULO // //'Filial'
			'Tipo Anexo',;													// X3_TITSPA //'Filial'
			'Tipo Anexo',;													// X3_TITENG //'Filial'
			'Tipo Anexo',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tipo Anexo',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tipo Anexo',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1-Radioterapia;2-Quimioterapia;3-OPME',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TIPGUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tipo Guia',;		   											// X3_TITULO // //'Filial'
			'Tipo Guia',;													// X3_TITSPA //'Filial'
			'Tipo Guia',;													// X3_TITENG //'Filial'
			'Tipo Guia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tipo Guia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tipo Guia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATDIA',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Diag.',;		   											// X3_TITULO // //'Filial'
			'Dt. Diag.',;													// X3_TITSPA //'Filial'
			'Dt. Diag.',;													// X3_TITENG //'Filial'
			'Data Diagnostico',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Diagnostico',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Diagnostico',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CIDPRI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cid 10 Pri.',;		   											// X3_TITULO // //'Filial'
			'Cid 10 Pri.',;													// X3_TITSPA //'Filial'
			'Cid 10 Pri.',;													// X3_TITENG //'Filial'
			'Cid 10 Principal',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cid 10 Principal',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cid 10 Principal',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4A_CIDPRI),.T.,BA9->(ExistCpo("BA9",M->B4A_CIDPRI,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BA9PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CIDSEC',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cid 10 (2)',;		   											// X3_TITULO // //'Filial'
			'Cid 10 (2)',;													// X3_TITSPA //'Filial'
			'Cid 10 (2)',;													// X3_TITENG //'Filial'
			'Cid 10 (2)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cid 10 (2)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cid 10 (2)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4A_CIDSEC),.T.,BA9->(ExistCpo("BA9",M->B4A_CIDSEC,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BA9PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CIDTER',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cid 10 (3)',;		   											// X3_TITULO // //'Filial'
			'Cid 10 (3)',;													// X3_TITSPA //'Filial'
			'Cid 10 (3)',;													// X3_TITENG //'Filial'
			'Cid 10 (3)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cid 10 (3)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cid 10 (3)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4A_CIDTER),.T.,BA9->(ExistCpo("BA9",M->B4A_CIDTER,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BA9PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CIDQUA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cid 10 (4)',;		   											// X3_TITULO // //'Filial'
			'Cid 10 (4)',;													// X3_TITSPA //'Filial'
			'Cid 10 (4)',;													// X3_TITENG //'Filial'
			'Cid 10 (4)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cid 10 (4)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cid 10 (4)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4A_CIDQUA),.T.,BA9->(ExistCpo("BA9",M->B4A_CIDQUA,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'BA9PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DIAIMG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Diag. Img',;		   											// X3_TITULO // //'Filial'
			'Diag. Img',;													// X3_TITSPA //'Filial'
			'Diag. Img',;													// X3_TITENG //'Filial'
			'Diagnostico por Imagem',;												// X3_DESCRIC // //'Filial do Sistema'
			'Diagnostico por Imagem',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Diagnostico por Imagem',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ESTADI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Estadiamento',;		   											// X3_TITULO // //'Filial'
			'Estadiamento',;													// X3_TITSPA //'Filial'
			'Estadiamento',;													// X3_TITENG //'Filial'
			'Estadiamento tumor',;												// X3_DESCRIC // //'Filial do Sistema'
			'Estadiamento tumor',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Estadiamento tumor',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TIPQUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp. Quimio',;		   											// X3_TITULO // //'Filial'
			'Tp. Quimio',;													// X3_TITSPA //'Filial'
			'Tp. Quimio',;													// X3_TITENG //'Filial'
			'Tipo quimioterapia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tipo quimioterapia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tipo quimioterapia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ECOG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'ECOG',;		   											// X3_TITULO // //'Filial'
			'ECOG',;													// X3_TITSPA //'Filial'
			'ECOG',;													// X3_TITENG //'Filial'
			'ECOG',;												// X3_DESCRIC // //'Filial do Sistema'
			'ECOG',;		   										// X3_DESCSPA //'Filial do Sistema'
			'ECOG',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_FINALI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Finalidade',;		   											// X3_TITULO // //'Filial'
			'Finalidade',;													// X3_TITSPA //'Filial'
			'Finalidade',;													// X3_TITENG //'Filial'
			'Finalidade atendimento',;												// X3_DESCRIC // //'Filial do Sistema'
			'Finalidade atendimento',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Finalidade atendimento',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_PLATER',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Plano Terap.',;		   											// X3_TITULO // //'Filial'
			'Plano Terap.',;													// X3_TITSPA //'Filial'
			'Plano Terap.',;													// X3_TITENG //'Filial'
			'Plano Terapeutico',;												// X3_DESCRIC // //'Filial do Sistema'
			'Plano Terapeutico',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Plano Terapeutico',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DIAGCH',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Diag. Cit/Hist',;		   											// X3_TITULO // //'Filial'
			'Diag. Cit/Hist',;													// X3_TITSPA //'Filial'
			'Diag. Cit/Hist',;													// X3_TITENG //'Filial'
			'Diagnóstico Cito/Histopatológico',;												// X3_DESCRIC // //'Filial do Sistema'
			'Diagnóstico Cito/Histopatológico',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Diagnóstico Cito/Histopatológico',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_INFREL',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Inf. Relevante',;		   											// X3_TITULO // //'Filial'
			'Inf. Relevante',;													// X3_TITSPA //'Filial'
			'Inf. Relevante',;													// X3_TITENG //'Filial'
			'Informacoes Relevantes',;												// X3_DESCRIC // //'Filial do Sistema'
			'Informacoes Relevantes',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Informacoes Relevantes',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CIRURG',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cirurgia',;		   											// X3_TITULO // //'Filial'
			'Cirurgia',;													// X3_TITSPA //'Filial'
			'Cirurgia',;													// X3_TITENG //'Filial'
			'Cirurgia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Cirurgia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Cirurgia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP



cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATCIR',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Cir.',;		   											// X3_TITULO // //'Filial'
			'Dt. Cir.',;													// X3_TITSPA //'Filial'
			'Dt. Cir.',;													// X3_TITENG //'Filial'
			'Data Cirurgia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Cirurgia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Cirurgia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_QUIMIO',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Quimioterapia',;		   											// X3_TITULO // //'Filial'
			'Quimioterapia',;													// X3_TITSPA //'Filial'
			'Quimioterapia',;													// X3_TITENG //'Filial'
			'Quimioterapia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Quimioterapia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Quimioterapia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_AREA',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Area Irradiad',;		   											// X3_TITULO // //'Filial'
			'Area Irradiad',;													// X3_TITSPA //'Filial'
			'Area Irradiad',;													// X3_TITENG //'Filial'
			'Area Irradiad',;												// X3_DESCRIC // //'Filial do Sistema'
			'Area Irradiad',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Area Irradiad',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATQUI',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Quim.',;		   											// X3_TITULO // //'Filial'
			'Dt. Quim.',;													// X3_TITSPA //'Filial'
			'Dt. Quim.',;													// X3_TITENG //'Filial'
			'Data Quimioterapia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Quimioterapia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Quimioterapia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATIRR',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Aplic.',;		   											// X3_TITULO // //'Filial'
			'Dt. Aplic.',;													// X3_TITSPA //'Filial'
			'Dt. Aplic.',;													// X3_TITENG //'Filial'
			'Data Aplicacao',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Aplicacao',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Aplicacao',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NROCAM',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Campos',;		   											// X3_TITULO // //'Filial'
			'Nro Campos',;													// X3_TITSPA //'Filial'
			'Nro Campos',;													// X3_TITENG //'Filial'
			'Nro Campos',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Campos',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Campos',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DOSDIA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dose por Dia',;		   											// X3_TITULO // //'Filial'
			'Dose por Dia',;													// X3_TITSPA //'Filial'
			'Dose por Dia',;													// X3_TITENG //'Filial'
			'Dose Dia (Gy)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Dose Dia (Gy)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Dose Dia (Gy)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DOSTOT',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dose Total',;		   											// X3_TITULO // //'Filial'
			'Dose Total',;													// X3_TITSPA //'Filial'
			'Dose Total',;													// X3_TITENG //'Filial'
			'Dose Tot.(Gy)',;												// X3_DESCRIC // //'Filial do Sistema'
			'Dose Tot.(Gy)',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Dose Tot.(Gy)',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NRODIA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Dias',;		   											// X3_TITULO // //'Filial'
			'Nro Dias',;													// X3_TITSPA //'Filial'
			'Nro Dias',;													// X3_TITENG //'Filial'
			'Nro Dias',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Dias',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Dias',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_DATPRE',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt.Prv.Adm',;		   											// X3_TITULO // //'Filial'
			'Dt.Prv.Adm',;													// X3_TITSPA //'Filial'
			'Dt.Prv.Adm',;													// X3_TITENG //'Filial'
			'Dt.Prv.Adm',;												// X3_DESCRIC // //'Filial do Sistema'
			'Dt.Prv.Adm',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Dt.Prv.Adm',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ANOPAG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Pagto',;		   											// X3_TITULO // //'Filial'
			'Ano Pagto',;													// X3_TITSPA //'Filial'
			'Ano Pagto',;													// X3_TITENG //'Filial'
			'Ano Pagto',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ano Pagto',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ano Pagto',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_MESPAG',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Pagto',;		   											// X3_TITULO // //'Filial'
			'Mes Pagto',;													// X3_TITSPA //'Filial'
			'Mes Pagto',;													// X3_TITENG //'Filial'
			'Mes Pagto',;												// X3_DESCRIC // //'Filial do Sistema'
			'Mes Pagto',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Mes Pagto',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'2',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_JUSTTE',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Justificativa',;		   											// X3_TITULO // //'Filial'
			'Justificativa',;													// X3_TITSPA //'Filial'
			'Justificativa',;													// X3_TITENG //'Filial'
			'Justificativa Tecnica',;												// X3_DESCRIC // //'Filial do Sistema'
			'Justificativa Tecnica',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Justificativa Tecnica',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'3',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_OBSERV',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Obser.Justif.',;		   											// X3_TITULO // //'Filial'
			'Obser.Justif.',;													// X3_TITSPA //'Filial'
			'Obser.Justif.',;													// X3_TITENG //'Filial'
			'Observação Justificativa',;												// X3_DESCRIC // //'Filial do Sistema'
			'Observação Justificativa',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Observação Justificativa',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_TPGRV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp Gravacao ',;		   											// X3_TITULO // //'Filial'
			'Tp Gravacao ',;													// X3_TITSPA //'Filial'
			'Tp Gravacao ',;													// X3_TITENG //'Filial'
			'Tp Gravacao ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tp Gravacao ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tp Gravacao ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Remote Protheus;2=Web;3=POS;4=Importacao Manual',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_NROCIC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro.Cicl.Prv',;		   											// X3_TITULO // //'Filial'
			'Nro.Cicl.Prv',;													// X3_TITSPA //'Filial'
			'Nro.Cicl.Prv',;													// X3_TITENG //'Filial'
			'Nro.Cicl.Prv',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro.Cicl.Prv',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro.Cicl.Prv',;		   										// X3_DESCENG //'Filial do Sistema'
			'99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_CICATU',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ciclo Atual',;		   											// X3_TITULO // //'Filial'
			'Ciclo Atual',;													// X3_TITSPA //'Filial'
			'Ciclo Atual',;													// X3_TITENG //'Filial'
			'Ciclo Atual',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ciclo Atual',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ciclo Atual',;		   										// X3_DESCENG //'Filial do Sistema'
			'99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_INTCIC',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Intr.Ciclos',;		   											// X3_TITULO // //'Filial'
			'Intr.Ciclos',;													// X3_TITSPA //'Filial'
			'Intr.Ciclos',;													// X3_TITENG //'Filial'
			'Intr.Ciclos',;												// X3_DESCRIC // //'Filial do Sistema'
			'Intr.Ciclos',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Intr.Ciclos',;		   										// X3_DESCENG //'Filial do Sistema'
			'999',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ASSSOL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			80,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ass. Solici.',;		   											// X3_TITULO // //'Filial'
			'Ass. Solici.',;													// X3_TITSPA //'Filial'
			'Ass. Solici.',;													// X3_TITENG //'Filial'
			'Ass. Solici.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ass. Solici.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ass. Solici.',;		   										// X3_DESCENG //'Filial do Sistema'
			'',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ASSRES',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			80,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ass. Autori.',;		   											// X3_TITULO // //'Filial'
			'Ass. Autori.',;													// X3_TITSPA //'Filial'
			'Ass. Autori.',;													// X3_TITENG //'Filial'
			'Ass. Autori.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ass. Autori.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ass. Autori.',;		   										// X3_DESCENG //'Filial do Sistema'
			'',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza B4C                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOrdem := "00"
cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO // //'Filial'
			'Filial',;		   							   				// X3_TITSPA //'Filial'
			'Filial',;									   				// X3_TITENG //'Filial'
			'Filial do Sistema',;						   				// X3_DESCRIC // //'Filial do Sistema'
			'Filial do Sistema',;						   				// X3_DESCSPA //'Filial do Sistema'
			'Filial do Sistema',;		   				   				// X3_DESCENG //'Filial do Sistema'
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'€€€€€€€€€€€€€€€',;							   				// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"şA",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_OPEMOV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Operadora',;		   											// X3_TITULO // //'Filial'
			'Operadora',;													// X3_TITSPA //'Filial'
			'Operadora',;													// X3_TITENG //'Filial'
			'Operadora',;												// X3_DESCRIC // //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Operadora',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'If(Empty(M->B4C_OPEMOV),.T.,BA0->(ExistCpo("BA0",M->B4C_OPEMOV,1)))',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'B89PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP



cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_ANOAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			4,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ano Autori',;		   											// X3_TITULO // //'Filial'
			'Ano Autori',;													// X3_TITSPA //'Filial'
			'Ano Autori',;													// X3_TITENG //'Filial'
			'Ano Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ano Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_MESAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Mes Autori',;		   											// X3_TITULO // //'Filial'
			'Mes Autori',;													// X3_TITSPA //'Filial'
			'Mes Autori',;													// X3_TITENG //'Filial'
			'Mes Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Mes Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_NUMAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nro Autori',;		   											// X3_TITULO // //'Filial'
			'Nro Autori',;													// X3_TITSPA //'Filial'
			'Nro Autori',;													// X3_TITENG //'Filial'
			'Nro Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nro Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_NAOUSADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_IMGSTA',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			7,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'',;		   											// X3_TITULO // //'Filial'
			'',;													// X3_TITSPA //'Filial'
			'',;													// X3_TITENG //'Filial'
			'Image Status',;												// X3_DESCRIC // //'Filial do Sistema'
			'Image Status',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Image Status',;		   										// X3_DESCENG //'Filial do Sistema'
			'@BMP',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"ENABLE"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_TPGRV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp.Grv.',;		   											// X3_TITULO // //'Filial'
			'Tp.Grv.',;													// X3_TITSPA //'Filial'
			'Tp.Grv.',;													// X3_TITENG //'Filial'
			'Tp.Grv.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tp.Grv.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tp.Grv.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"1"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Remote Protheus;2=Internet(RPC);3=POS;4=Importacao Manual                                                                     ',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_SEQUEN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Seq.',;		   											// X3_TITULO // //'Filial'
			'Seq.',;													// X3_TITSPA //'Filial'
			'Seq.',;													// X3_TITENG //'Filial'
			'Sequencial',;												// X3_DESCRIC // //'Filial do Sistema'
			'Sequencial',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Sequencial',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'PLSA09ASEQ()                                                                                                                    ',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_DATPRO',;		   										// X3_CAMPO
			'D',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dt. Prev.',;		   											// X3_TITULO // //'Filial'
			'Dt. Prev.',;													// X3_TITSPA //'Filial'
			'Dt. Prev.',;													// X3_TITENG //'Filial'
			'Data Prevista',;												// X3_DESCRIC // //'Filial do Sistema'
			'Data Prevista',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Data Prevista',;		   										// X3_DESCENG //'Filial do Sistema'
			'@D',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'dDataBase',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP



cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_CODPAD',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Tp.Pad.',;		   											// X3_TITULO // //'Filial'
			'Tp.Pad.',;													// X3_TITSPA //'Filial'
			'Tp.Pad.',;													// X3_TITENG //'Filial'
			'Tabela',;												// X3_DESCRIC // //'Filial do Sistema'
			'Tabela',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Tabela',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (BR4->(ExistCpo("BR4",M->B4C_CODPAD,1)))                                                                           ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'GETMV("MV_PLSTBPD")                                                                                                             ',;		   												// X3_RELACAO
			'B41PLS',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_CODPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			16,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cod.Proc.',;		   											// X3_TITULO // //'Filial'
			'Cod.Proc.',;													// X3_TITSPA //'Filial'
			'Cod.Proc.',;													// X3_TITENG //'Filial'
			'Procedimento',;												// X3_DESCRIC // //'Filial do Sistema'
			'Procedimento',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Procedimento',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'Vazio() .Or. (PLSA090PRO())                                                                               ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4C',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_DESPRO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			50,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Descrição',;		   											// X3_TITULO // //'Filial'
			'Descrição',;													// X3_TITSPA //'Filial'
			'Descrição',;													// X3_TITENG //'Filial'
			'Descrição',;												// X3_DESCRIC // //'Filial do Sistema'
			'Descrição',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Descrição',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_QTDPRO',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Quantidade',;		   											// X3_TITULO // //'Filial'
			'Quantidade',;													// X3_TITSPA //'Filial'
			'Quantidade',;													// X3_TITENG //'Filial'
			'Quantidade',;												// X3_DESCRIC // //'Filial do Sistema'
			'Quantidade',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Quantidade',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999,999,999.99',;														// X3_PICTURE
			'Plsa090Pro()',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'1',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_QTDSOL',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Qtd.Solicit',;		   											// X3_TITULO // //'Filial'
			'Qtd.Solicit',;													// X3_TITSPA //'Filial'
			'Qtd.Solicit',;													// X3_TITENG //'Filial'
			'Qtd.Solicit',;												// X3_DESCRIC // //'Filial do Sistema'
			'Qtd.Solicit',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Qtd.Solicit',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999,999,999.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'1',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_NIVAUT',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nivel Autori',;		   											// X3_TITULO // //'Filial'
			'Nivel Autori',;													// X3_TITSPA //'Filial'
			'Nivel Autori',;													// X3_TITENG //'Filial'
			'Nivel Autori',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nivel Autori',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nivel Autori',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_DNIVAU',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			100,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Desc. Nivel ',;		   											// X3_TITULO // //'Filial'
			'Desc. Nivel ',;													// X3_TITSPA //'Filial'
			'Desc. Nivel ',;													// X3_TITENG //'Filial'
			'Desc. Nivel ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Desc. Nivel ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Desc. Nivel ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'IIf(Inclui,"",PLSRETNCRI(B4C->B4C_NIVCRI,B4C->B4C_CHVNIV,B4C->B4C_NIVAUT))',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_NIVCRI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nivel Criti.',;		   											// X3_TITULO // //'Filial'
			'Nivel Criti.',;													// X3_TITSPA //'Filial'
			'Nivel Criti.',;													// X3_TITENG //'Filial'
			'Nivel Criti.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nivel Criti.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nivel Criti.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_DNIVCR',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			100,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Dsc Niv Crit',;		   											// X3_TITULO // //'Filial'
			'Dsc Niv Crit',;													// X3_TITSPA //'Filial'
			'Dsc Niv Crit',;													// X3_TITENG //'Filial'
			'Dsc Niv Crit',;												// X3_DESCRIC // //'Filial do Sistema'
			'Dsc Niv Crit',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Dsc Niv Crit',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'IIf(Inclui,"",PLSRETNCRI(B4C->B4C_NIVCRI))',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'V',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_CHVNIV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			60,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Chave Nivel ',;		   											// X3_TITULO // //'Filial'
			'Chave Nivel ',;													// X3_TITSPA //'Filial'
			'Chave Nivel ',;													// X3_TITENG //'Filial'
			'Chave Nivel ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Chave Nivel ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Chave Nivel ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'A',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_STATUS',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Status      ',;		   											// X3_TITULO // //'Filial'
			'Status      ',;													// X3_TITSPA //'Filial'
			'Status      ',;													// X3_TITENG //'Filial'
			'Status      ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Status      ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Status      ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"1"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Autorizada;0=Nao Autorizada                                                                                                   ',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_AUDITO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Auditoria?  ',;		   											// X3_TITULO // //'Filial'
			'Auditoria?  ',;													// X3_TITSPA //'Filial'
			'Auditoria?  ',;													// X3_TITENG //'Filial'
			'Auditoria?  ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Auditoria?  ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Auditoria?  ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PERTENCE("01")                                                                                                                  ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'"0"',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'0=Nao;1=Sim                                                                                                                     ',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'M->B4C_STATUS=="0" ',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_NIVEL',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Nivel       ',;		   											// X3_TITULO // //'Filial'
			'Nivel       ',;													// X3_TITSPA //'Filial'
			'Nivel       ',;													// X3_TITENG //'Filial'
			'Nivel       ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Nivel       ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Nivel       ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_VIAADM',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Via Adm',;		   											// X3_TITULO // //'Filial'
			'Via Adm',;													// X3_TITSPA //'Filial'
			'Via Adm',;													// X3_TITENG //'Filial'
			'Via Administracao ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Via Administracao ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Via Administracao ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'PLSA09Aprt(.t.)[2]',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'PLSB4E',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_FREQUE',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			2,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Frequencia',;		   											// X3_TITULO // //'Filial'
			'Frequencia',;													// X3_TITSPA //'Filial'
			'Frequencia',;													// X3_TITENG //'Filial'
			'Frequencia',;												// X3_DESCRIC // //'Filial do Sistema'
			'Frequencia',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Frequencia',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_OBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_OPCAO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Opcão',;		   											// X3_TITULO // //'Filial'
			'Opcão',;													// X3_TITSPA //'Filial'
			'Opcão',;													// X3_TITENG //'Filial'
			'Opcão',;												// X3_DESCRIC // //'Filial do Sistema'
			'Opcão',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Opcão',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_VLRUNT',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Vlr.Unt.Sol',;		   											// X3_TITULO // //'Filial'
			'Vlr.Unt.Sol',;													// X3_TITSPA //'Filial'
			'Vlr.Unt.Sol',;													// X3_TITENG //'Filial'
			'Vlr Unit. Solic.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Vlr Unit. Solic.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Vlr Unit. Solic.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999,999,999.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_VLRUNA',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			17,;															// X3_TAMANHO
			2,;															// X3_DECIMAL
			'Vlr.Unt.Aut',;		   											// X3_TITULO // //'Filial'
			'Vlr.Unt.Aut',;													// X3_TITSPA //'Filial'
			'Vlr.Unt.Aut',;													// X3_TITENG //'Filial'
			'Vlr Unit. Aut.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Vlr Unit. Aut.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Vlr Unit. Aut.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@E 999,999,999.99',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP





cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_REGANV',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			15,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Reg.Anvisa',;		   											// X3_TITULO // //'Filial'
			'Reg.Anvisa',;													// X3_TITSPA //'Filial'
			'Reg.Anvisa',;													// X3_TITENG //'Filial'
			'Reg. ANVISA Mat.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Reg. ANVISA Mat.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Reg. ANVISA Mat.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_REFMAF',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			60,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Ref.Mat.Fab',;		   											// X3_TITULO // //'Filial'
			'Ref.Mat.Fab',;													// X3_TITSPA //'Filial'
			'Ref.Mat.Fab',;													// X3_TITENG //'Filial'
			'Ref. Material ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Ref. Material ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Ref. Material ',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_AUTFUN',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			30,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Aut.Funcion.',;		   											// X3_TITULO // //'Filial'
			'Aut.Funcion.',;													// X3_TITSPA //'Filial'
			'Aut.Funcion.',;													// X3_TITENG //'Filial'
			'Autorizacao Func.',;												// X3_DESCRIC // //'Filial do Sistema'
			'Autorizacao Func.',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Autorizacao Func.',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4A',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4A_ESPMAT',;		   										// X3_CAMPO
			'M',;														// X3_TIPO
			999,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Espec.Material',;		   											// X3_TITULO // //'Filial'
			'Espec.Material',;													// X3_TITSPA //'Filial'
			'Espec.Material',;													// X3_TITENG //'Filial'
			'Especificacao do Material',;												// X3_DESCRIC // //'Filial do Sistema'
			'Especificacao do Material',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Especificacao do Material',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'3',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'BA0',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'BA0_SENQUI',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Senha Quimio?',;		   											// X3_TITULO // //'Filial'
			'Senha Quimio?',;													// X3_TITSPA //'Filial'
			'Senha Quimio?',;													// X3_TITENG //'Filial'
			'Gerar Senha para Anexo Quimio?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Gerar Senha para Anexo Quimio?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Gerar Senha para Anexo Quimio?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1-Sim;0-Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'BA0',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'BA0_SENRAD',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Senha Radio?',;		   											// X3_TITULO // //'Filial'
			'Senha Radio?',;													// X3_TITSPA //'Filial'
			'Senha Radio?',;													// X3_TITENG //'Filial'
			'Gerar Senha para Anexo Radio?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Gerar Senha para Anexo Radio?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Gerar Senha para Anexo Radio?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1-Sim;0-Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'BA0',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'BA0_SENOPM',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Senha OPME?',;		   											// X3_TITULO // //'Filial'
			'Senha OPME?',;													// X3_TITSPA //'Filial'
			'Senha OPME?',;													// X3_TITENG //'Filial'
			'Gerar Senha para Anexo OPME?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Gerar Senha para Anexo OPME?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Gerar Senha para Anexo OPME?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1-Sim;0-Nao',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP


cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B4C',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B4C_SALDO',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			7,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Saldo  ',;		   											// X3_TITULO // //'Filial'
			'Saldo  ',;													// X3_TITSPA //'Filial'
			'Saldo  ',;													// X3_TITENG //'Filial'
			'Saldo  ',;												// X3_DESCRIC // //'Filial do Sistema'
			'Saldo  ',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Saldo  ',;		   										// X3_DESCENG //'Filial do Sistema'
			'9999999',;														// X3_PICTURE
			'                                                                                                                  ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'                                                                                                                     ',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			' ',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

SX3->(DbSetOrder(1))
SX3->(MsSeek("B7B"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B7B"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{	'B7B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B7B_MAXLEN',;		   										// X3_CAMPO
			'N',;														// X3_TIPO
			3,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Num Caracteres',;		   											// X3_TITULO // //'Filial'
			'Num Caracteres',;													// X3_TITSPA //'Filial'
			'Num Caracteres',;													// X3_TITENG //'Filial'
			'Num Caracteres Portal',;						// X3_DESCRIC // //'Filial do Sistema'
			'Num Caracteres',;		  										// X3_DESCSPA //'Filial do Sistema'
			'Num Caracteres',;		  										// X3_DESCENG //'Filial do Sistema'
			'999',;														// X3_PICTURE
			'                                                                                                                  ',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'                                                                                                                     ',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			' ',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP



AADD(aSX3,{	'BEA',; 	   												//X3_ARQUIVO 
			NIL,;														// X3_ORDEM
			'BEA_TIPO',;		   										// X3_CAMPO
			NIL,;														// X3_TIPO
			NIL,;															// X3_TAMANHO
			NIL,;															// X3_DECIMAL
			NIL,;		   											// X3_TITULO // //'Filial'
			NIL,;													// X3_TITSPA //'Filial'
			NIL,;													// X3_TITENG //'Filial'
			NIL,;						// X3_DESCRIC // //'Filial do Sistema'
			NIL,;		  										// X3_DESCSPA //'Filial do Sistema'
			NIL,;		  										// X3_DESCENG //'Filial do Sistema'
			NIL,;														// X3_PICTURE
			NIL,;		// X3_VALID
			NIL,;		  									// X3_USADO
			NIL,;		   												// X3_RELACAO
			NIL,;														// X3_F3
			NIL,;		   													// X3_NIVEL
			NIL,;		   												// X3_RESERV
			NIL,;														// X3_CHECK
			NIL,;		   												// X3_TRIGGER
			NIL,;		   												// X3_PROPRI
			NIL,;														// X3_BROWSE
			NIL,;		   												// X3_VISUAL
			NIL,;														// X3_CONTEXT
			NIL,;														// X3_OBRIGAT
			NIL,;		   												// X3_VLDUSER
			'1=Consulta;2=SADT;3=Internacao;4=Odontologico;7=Anexo Quimioterapia;8=Anexo Radioterapia;9=Anexo Opme',;		   												// X3_CBOX
			'1=Consulta;2=SADT;3=Internacao;4=Odontologico;7=Anexo Quimioterapia;8=Anexo Radioterapia;9=Anexo Opme',;		   												// X3_CBOXSPA
			'1=Consulta;2=SADT;3=Internacao;4=Odontologico;7=Anexo Quimioterapia;8=Anexo Radioterapia;9=Anexo Opme',;														// X3_CBOXENG
			NIL,;														// X3_PICTVAR
			NIL,;														// X3_WHEN
			NIL,;														// X3_INIBRW
			NIL,;		   												// X3_GRPSXG
			NIL,;		   												// X3_FOLDER
			NIL,;		   												// X3_PYME
			{}})													// X3_HELP


ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO	
dbSelectArea("SX3")	

For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		
		lSX3	:= .T.
		
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)
			AADD(aArqUpd,aSX3[nI,1])
		EndIf
		
		cCampos += aSX3[nI,3]+CHR(13)+CHR(10)
		
		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf	
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)   
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) 
EndIf
 
cTexto += 'Final da Atualizacao dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF
  
RestArea(aArea)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   		:= {}
Local aEstrut		:= {}
Local nI      		:= 0
Local nJ      		:= 0
Local cTexTo    	:= ""
//Local cAlias    	:= ""
Local aAliasAux 	:= {} 

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA


cTexTo := "Inicio da Atualização do SXB" + CHR(13) + CHR(10) 
	
AADD(aSXB,{	"PLSB4C",;  		  		//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'RE',; 					  		//XB_COLUNA
      'Tabela Padrao',;				//XB_DESCRI //'Grupo Empresa'
      'Tabela Padrao',; 				//XB_DESCSPA //'Grupo Empresa'
      'Tabela Padrao',; 				//XB_DESCENG //'Grupo Empresa'
      'BR8',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM
	
AADD(aSXB,{	"PLSB4C",; 					//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Descr. Procedimento ',; 					//XB_DESCRI //'Operadora + Codigo'
      'Descr. Procedimento ',;					//XB_DESCSPA //'Operadora + Codigo'
      'Descr. Procedimento ',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'PLSPESPROC(M->B4C_CODPAD,.F.)',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
                             	
AADD(aSXB,{	"PLSB4C",; 			  		//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      'BR8_CODPSA',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4A",;  		  		//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'RE',; 					  		//XB_COLUNA
      'Tabela Padrao',;				//XB_DESCRI //'Grupo Empresa'
      'Tabela Padrao',; 				//XB_DESCSPA //'Grupo Empresa'
      'Tabela Padrao',; 				//XB_DESCENG //'Grupo Empresa'
      'BE4',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM
	
AADD(aSXB,{	"PLSB4A",; 					//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Pesquisa Autorizacoes ',; 					//XB_DESCRI //'Operadora + Codigo'
      'Pesquisa Autorizacoes ',;					//XB_DESCSPA //'Operadora + Codigo'
      'Pesquisa Autorizacoes ',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'PLSPESAUT(M->B4A_GUIREF)',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
                             	
AADD(aSXB,{	"PLSB4A",; 			  		//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      '',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM


//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++	
AADD(aSXB,{	"PLSB4E",;  		  		//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'DB',; 					  		//XB_COLUNA
      'Tabela Dominio',;				//XB_DESCRI //'Grupo Empresa'
      'Tabela Dominio',; 				//XB_DESCSPA //'Grupo Empresa'
      'Tabela Dominio',; 				//XB_DESCENG //'Grupo Empresa'
      'BTQ',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM
	
AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Codigo',; 					//XB_DESCRI //'Operadora + Codigo'
      'Codigo',;					//XB_DESCSPA //'Operadora + Codigo'
      'Codigo',; 		   			//XB_DESCENG //'Operadora + Codigo'
      '',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
 
 AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '4',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Codigo',; 					//XB_DESCRI //'Operadora + Codigo'
      'Codigo',;					//XB_DESCSPA //'Operadora + Codigo'
      'Codigo',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'BTQ_CDTERM',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
      
      AADD(aSXB,{	"PLSB4E",; 					//XB_ALIAS
      '4',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '02',; 					 		//XB_COLUNA
      'Descricao',; 					//XB_DESCRI //'Operadora + Codigo'
      'Descricao',;					//XB_DESCSPA //'Operadora + Codigo'
      'Descricao',; 		   			//XB_DESCENG //'Operadora + Codigo'
      'BTQ_DESTER',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM                            	

AADD(aSXB,{	"PLSB4E",; 			  		//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      'BTQ_CDTERM',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB4E",; 			  		//XB_ALIAS
      '6',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '',; 					  		//XB_COLUNA
      '',;   				//XB_DESCRI //'Descricao'
      '',; 				//XB_DESCSPA //'Descricao'
      '',; 				//XB_DESCENG //'Descricao'
      '@#PLSA09Aprt()[1]',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

ProcRegua(Len(aSXB))

dbSelectArea("SXB") 
SXB->(DbSetOrder(1))	// XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
 
For nI := 1 To Len(aSXB)

	If !Empty(aSXB[nI][1])
		
		If !dbSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI,3]+aSXB[nI][4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf
		
		nPos := Ascan(aAliasAux, aSXB[nI,1])
		If nPos == 0 
			cTexto += aSXB[nI,1]+CHR(13)+CHR(10)
			AADD(aAliasAux, aSXB[nI,1])
		EndIf
		
	   	For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Consultas...")
					  
   	EndIf 
Next nI	
        
cTexto += "A consulta "+ aSXB[1][1] +" foi criada/alterada com sucesso..."+CHR(13)+CHR(10)

cTexto += CRLF + 'Final da Atualizacao da Consulta Padrao' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)
		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices SIX		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()

Local cTexto    := 'Inicio da Atualizacao do SIX' + CRLF + CRLF
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
//Local lAlt      := .F.
Local cAlias	:= ""


aEstrut := { 'INDICE', 'ORDEM', 'CHAVE', 'DESCRICAO', 'DESCSPA', 'DESCENG', 'PROPRI', 'F3', 'NICKNAME', 'SHOWPESQ' }

dbSelectarea("SIX")
SIX->(dbSetOrder(1)) // SIX_INDICE + SIX_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices B0X				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aSIX, { 	'B4A'								, ; //INDICE
				'1'									, ; //ORDEM
				'B4A_FILIAL + B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT'		   	, ; //CHAVE
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCRICAO
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCSPA
				'Operadora + Ano + Mes + Nro Solicitacao'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices B0X				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aSIX, { 	'B4A'								, ; //INDICE
				'2'									, ; //ORDEM
				'B4A_FILIAL + B4A_NOMUSR '		   	, ; //CHAVE
				'Nome Usuario'						, ; //DESCRICAO
				'Nome Usuario'						, ; //DESCSPA
				'Nome Usuario'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices B0X				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aSIX, { 	'B4A'								, ; //INDICE
				'3'									, ; //ORDEM
				'B4A_FILIAL + B4A_OPEUSR + B4A_CODEMP + B4A_MATRIC + B4A_TIPREG + B4A_DIGITO'		   	, ; //CHAVE
				'Matricula Usuario'						, ; //DESCRICAO
				'Matricula Usuario'						, ; //DESCSPA
				'Matricula Usuario'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices B0X				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aSIX, { 	'B4A'								, ; //INDICE
				'4'									, ; //ORDEM
				'B4A_FILIAL + B4A_GUIREF '		   	, ; //CHAVE
				'Guia Referenciada'						, ; //DESCRICAO
				'Guia Referenciada'						, ; //DESCSPA
				'Guia Referenciada'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices BAQ				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSIX, {	'B4C'								,;	// INDICE
				'1'									,;	// ORDEM
				'B4C_FILIAL + B4C_OPEMOV + B4C_ANOAUT + B4C_MESAUT + B4C_NUMAUT + B4C_SEQUEN'				,;	// CHAVE
				'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao 
				'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao Espanhol
		     	'Operadora + Ano + Mes + Nro Solicitacao + Sequencial'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices BAQ				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSIX, {	'B4C'								,;	// INDICE
				'2'									,;	// ORDEM
				'B4C_FILIAL + B4C_AUDITO + B4C_STATUS '				,;	// CHAVE
				'Auditoria + Status'							,;	// Descricao 
				'Auditoria + Status'							,;	// Descricao Espanhol
		     	'Auditoria + Status'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando os Indices	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) 

For nI := 1 To Len( aSIX )
	If !Empty(aSIX[nI,1])
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[nI,3])),160)
			AADD(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias := aSIX[nI,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10) 
			EndIf
			
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			
			If lDelInd
				TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...") 
	EndIf   
	cTexto  += ("Índice " + aSix[nI][2] + ": " + aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10)) 
Next nI

cTexto += CRLF + 'Final da Atualizacao dos Indices' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return (cTexto+CHR(13)+CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³PLSAtuSX7 ³ Autor ³ Leonardo Candido	    ³ Data ³ 22.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   	:= {}
Local aEstrut	:= {}
Local nI     	:= 0
Local nJ      	:= 0
Local cTexto    := ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

AADD(aSX7,{	'BAQ_CBOS',; 	  							// X7_CAMPO
			'001',;		   								// X7_SEQUENC
			'B0X->B0X_DESCBO',;		   					// X7_REGRA
			'BAQ_DESCBO',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'S',;										// X7_SEEK
			'B0X',;										// X7_ALIAS
			1,;		   									// X7_ORDEM
			'xFilial("B0X")+M->BAQ_CBOS',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})
     
dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For nI:= 1 To Len(aSX7)
	If !Empty(aSX7[nI][1])
		If !dbSeek(aSX7[nI,1]+aSX7[nI,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For nJ:=1 To Len(aSX7[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ])))
				FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf

cTexto += CRLF + 'Criacao dos Gatilhos: '+ aSX7[nI,1] + CRLF + CRLF

Next nI

cTexto += CRLF + 'Final da Atualizacao dos Gatilhos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF


Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     	:= Nil
Local oDlg     	:= Nil
Local cTitulo  	:= STR0027 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    	:= .F.
Local oOk      	:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      	:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     	:= Nil
Local bCode 	:= {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... [" //"Atenção!"
Local nI 		:=0
Local aRecSM0 	:={}

Private lChk    := .F.
Private oLbx 	:= Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	aRecSM0:=FWLoadSM0()
	
	
	For nI := 1 To Len(aRecSM0)
		AADD(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}
	
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////
	
	DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	@ 110,85 SAY "Codigo Operadora :" SIZE 100,010 PIXEL OF oDlg FONT oFontAutor
	@ 110,155 MSGET  oPlaOld  Var cCodOpe when .t.  PICTURE "@!" SIZE 020,08  OF oDlg PIXEL 

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER      
	
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXA ³ Autor ³ Microsiga			    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"} 

aAdd(aSXA,{	"B4A",; //XA_ALIAS
      '1',; //XA_ORDEM
      'Beneficiario/Profissional',; //XA_DESCRIC
      'Beneficiario/Profissional',; //XA_DESCSPA
      'Beneficiario/Profissional',; //XA_DESCENG
      'S'}) //XA_PROPRI

aAdd(aSXA,{	"B4A",; //XA_ALIAS
      '2',; //XA_ORDEM
      'Diagnostico Oncologico',; //XA_DESCRIC
      'Diagnostico Oncologico',; //XA_DESCSPA
      'Diagnostico Oncologico',; //XA_DESCENG
      'S'}) //XA_PROPRI

aAdd(aSXA,{	"B4A",; //XA_ALIAS
      '3',; //XA_ORDEM
      'Dados Cirurgia',; //XA_DESCRIC
      'Dados Cirurgia',; //XA_DESCSPA
      'Dados Cirurgia',; //XA_DESCENG
      'S'}) //XA_PROPRI

DBSELECTAREA("SXA")             
ProcRegua(Len(aSXA))

SXA->(DbSetOrder(1))
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1]+aSXA[i][2])
		If !MsSeek(aSXA[i][1]+aSXA[i][2])
			RecLock("SXA",.T.)
		Else
			RecLock("SXA",.F.)
		EndIf
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			cAlias += aSXA[i,1]
			aAdd(aArqUpd,aSXA[i,1])
		EndIf
		For j:=1 To Len(aSXA[i])
			If FieldPos(aEstrut[j])>0 .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...("+aSXA[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXA
	cTexto := 'As seguintes tabelas foram criadas/alteradas no SXA : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PlsAtuHlpº Autor ³ TOTVS              º Data ³ 14/10/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAPLS                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local cTexto := ''

PutHelp("PB4A_OPEMOV",{"Informe o codigo da operadora","",""}, {},{},.T.)
//PutHelp("PB4A_STATUS",{"","",""}, {},{},.T.)
PutHelp("PB4A_AUDITO",{"Indique se o procedimento devera","ser encaminhado para auditoria.",""}, {},{},.T.)
PutHelp("PB4A_CANCEL",{"Indica se o anexo foi cancelado","",""}, {},{},.T.)
PutHelp("PB4A_NUMLIB",{"Indica o nro da liberacao","",""}, {},{},.T.)
PutHelp("PB4A_ANOAUT",{"Ano base da transacao","",""}, {},{},.T.)
PutHelp("PB4A_MESAUT",{"Mes base da transacao","",""}, {},{},.T.)
PutHelp("PB4A_NUMAUT",{"Numero da transacao","",""}, {},{},.T.)
PutHelp("PB4A_REGANS",{"Registro da operadora de plano","privado de assistencia a saúde na ","ANS"}, {},{},.T.)
PutHelp("PB4A_GUIREF",{"Número da guia a qual o anexo","esta vinculado",""}, {},{},.T.)
PutHelp("PB4A_SENHA",{"Senha de autorização emitida","pela Operadora",""}, {},{},.T.)
PutHelp("PB4A_DATPRO",{"Data em que a autorização para","execução foi concedida pela Operadora",""}, {},{},.T.)
PutHelp("PB4A_DATSOL",{"Data em que o profissional esta","solicitando os procedimentos ou","itens assistenciais"}, {},{},.T.)
PutHelp("PB4A_GUIOPE",{"Número que identifica o anexo","atribuido pela Operadora",""}, {},{},.T.)
//PutHelp("PB4A_USUARI",{"","",""}, {},{},.T.)
//PutHelp("PB4A_MATANT",{"","",""}, {},{},.T.)
//PutHelp("PB4A_OPEUSR",{"","",""}, {},{},.T.)
//PutHelp("PB4A_CODEMP",{"","",""}, {},{},.T.)
//PutHelp("PB4A_CONEMP",{"","",""}, {},{},.T.)
//PutHelp("PB4A_SUBCON",{"","",""}, {},{},.T.)
//PutHelp("PB4A_VERCON",{"","",""}, {},{},.T.)
//PutHelp("PB4A_VERSUB",{"","",""}, {},{},.T.)
//PutHelp("PB4A_MATRIC",{"","",""}, {},{},.T.)
//PutHelp("PB4A_TIPREG",{"","",""}, {},{},.T.)
//PutHelp("PB4A_DIGITO",{"","",""}, {},{},.T.)
//PutHelp("PB4A_NOMUSR",{"","",""}, {},{},.T.)
PutHelp("PB4A_PESO",{"Peso do beneficiario em quilos","",""}, {},{},.T.)
PutHelp("PB4A_ALTURA",{"Altura do beneficiario em","centímetros",""}, {},{},.T.)
PutHelp("PB4A_SUPCOR",{"Superficie corporal do beneficiário","em metros quadrados",""}, {},{},.T.)
PutHelp("PB4A_IDADE",{"Idade do beneficiário em anos","",""}, {},{},.T.)
PutHelp("PB4A_SEXO",{"Sexo do beneficiario conforme","tabela de dominio nº 43",""}, {},{},.T.)
PutHelp("PB4A_NOMSOL",{"Nome do profissional que esta","solicitando o procedimento",""}, {},{},.T.)
PutHelp("PB4A_TELSOL",{"Telefone do profissional que esta","solicitando o procedimento",""}, {},{},.T.)
PutHelp("PB4A_EMASOL",{"Email do profissional que esta","solicitando o procedimento",""}, {},{},.T.)
//PutHelp("PB4A_TIPANE",{"","",""}, {},{},.T.)
PutHelp("PB4A_DATDIA",{"Data em que foi dado o ","diagnostico da doença.",""}, {},{},.T.)
PutHelp("PB4A_CIDPRI",{"Codigo do diagnostico 1 de","acordo com CID10",""}, {},{},.T.)
PutHelp("PB4A_CIDSEC",{"Codigo do diagnostico 2 de","acordo com CID10",""}, {},{},.T.)
PutHelp("PB4A_CIDTER",{"Codigo do diagnostico 3 de","acordo com CID10",""}, {},{},.T.)
PutHelp("PB4A_CIDQUA",{"Codigo do diagnostico 4 de","acordo com CID10",""}, {},{},.T.)
PutHelp("PB4A_DIAIMG",{"Tecnologia utilizada para","diagnostico conforme tabela de","dominio nº 29"}, {},{},.T.)
PutHelp("PB4A_ESTADI",{"Estadiamento do tumor conforme","tabela de dominio nº 31",""}, {},{},.T.)
PutHelp("PB4A_TIPQUI",{"Tipo de quimioterapia conforme","tabela de dominio nº 58",""}, {},{},.T.)
PutHelp("PB4A_ECOG",{"Escala de capacidade funcional","conforme tabela de dominio nº 30",""}, {},{},.T.)
PutHelp("PB4A_FINALI",{"Codigo da finalidade do tratamento","conforme tabela de dominio nº 33",""}, {},{},.T.)
PutHelp("PB4A_PLATER",{"Plano terapeutico proposto","pelo profissional solicitante",""}, {},{},.T.)
PutHelp("PB4A_DIAGCH",{"Descrição do diagnostico citopatologico","e histopatológico",""}, {},{},.T.)
PutHelp("PB4A_INFREL",{"Informações relevantes a serem","fornecidas pelo solicitante",""}, {},{},.T.)
PutHelp("PB4A_CIRURG",{"Descrição de procedimento cirurgico","relativo a patologia atual","ao qual ja foi submetido"}, {},{},.T.)
PutHelp("PB4A_DATCIR",{"Data em que o atendimento ou","procedimento foi realizado",""}, {},{},.T.)
PutHelp("PB4A_QUIMIO",{"Identificação de quimioterapia","utilizada anteriormente para","mesma patologia"}, {},{},.T.)
PutHelp("PB4A_AREA",{"Identificação de area irradiada","em tratamento anterior",""}, {},{},.T.)
PutHelp("PB4A_DATQUI",{"Identificação de quimioterapia","utilizada anteriormente para","a mesma patologia"}, {},{},.T.)
PutHelp("PB4A_DATIRR",{"Data em que foi realizada a","radioterapia anterior",""}, {},{},.T.)
PutHelp("PB4A_NROCAM",{"Número de campos de irradiação","",""}, {},{},.T.)
PutHelp("PB4A_DOSDIA",{"Dose de radioterápico, expressa","em Gy,por dia de tratamento",""}, {},{},.T.)
PutHelp("PB4A_DOSTOT",{"Dose total, expressa em Gy,","a ser utilizada considerando o número","de dias e dosagem diária."}, {},{},.T.)
PutHelp("PB4A_NRODIA",{"Número de dias de tratamento","previstos pelo profissional solicitante",""}, {},{},.T.)
PutHelp("PB4A_DATPRE",{"Data prevista para início da","administração da radioterapia.",""}, {},{},.T.)
//PutHelp("PB4A_ANOPAG",{"","",""}, {},{},.T.)
//PutHelp("PB4A_MESPAG",{"","",""}, {},{},.T.)
PutHelp("PB4A_JUSTTE",{"Campo utilizado para adicionar quaisquer","observações sobre o atendimento ou","justificativas que julgue necessário"}, {},{},.T.)
PutHelp("PB4A_OBSERV",{"Campo utilizado para adicionar quaisquer","observações sobre o atendimento ou","justificativas que julgue necessário"}, {},{},.T.)
//PutHelp("PB4A_TPGRV",{"","",""}, {},{},.T.)
PutHelp("PB4A_NROCIC",{"Número de ciclos previstos de tratamento","",""}, {},{},.T.)
PutHelp("PB4A_CICATU",{"Número do ciclo atual do tratamento","quimioterápico.",""}, {},{},.T.)
PutHelp("PB4A_INTCIC",{"Quantidade de dias entre os ciclos de","tratamento",""}, {},{},.T.)
//PutHelp("PB4A_ASSSOL",{"","",""}, {},{},.T.)
//PutHelp("PB4A_ASSRES",{"","",""}, {},{},.T.)
//PutHelp("PB4C_FILIAL",{"","",""}, {},{},.T.)
//PutHelp("PB4C_OPEMOV",{"","",""}, {},{},.T.)
//PutHelp("PB4C_ANOAUT",{"","",""}, {},{},.T.)
//PutHelp("PB4C_MESAUT",{"","",""}, {},{},.T.)
//PutHelp("PB4C_NUMAUT",{"","",""}, {},{},.T.)
//PutHelp("PB4C_IMGSTA",{"","",""}, {},{},.T.)
//PutHelp("PB4C_TPGRV",{"","",""}, {},{},.T.)
//PutHelp("PB4C_SEQUEN",{"","",""}, {},{},.T.)
PutHelp("PB4C_DATPRO",{"Data de solicitação do procedimento","ou itens assistenciais",""}, {},{},.T.)
PutHelp("PB4C_CODPAD",{"Código da tabela utilizada para identificar os","procedimentos ou itens assistenciais","conforme tabela de domínio nº 87."}, {},{},.T.)
PutHelp("PB4C_CODPRO",{"Código identificador do procedimento","conforme tabela de domínio.",""}, {},{},.T.)
//PutHelp("PB4C_DESPRO",{"","",""}, {},{},.T.)
PutHelp("PB4C_QTDPRO",{"Quantidade do procedimento executado","pelo Prestador",""}, {},{},.T.)
PutHelp("PB4C_QTDSOL",{"Quantidade do procedimento solicitado","pelo Prestador",""}, {},{},.T.)
//PutHelp("PB4C_NIVAUT",{"","",""}, {},{},.T.)
//PutHelp("PB4C_DNIVAU",{"","",""}, {},{},.T.)
//PutHelp("PB4C_NIVCRI",{"","",""}, {},{},.T.)
//PutHelp("PB4C_DNIVCR",{"","",""}, {},{},.T.)
//PutHelp("PB4C_CHVNIV",{"","",""}, {},{},.T.)
//PutHelp("PB4C_STATUS",{"","",""}, {},{},.T.)
PutHelp("PB4C_AUDITO",{"Indique se o procedimento devera","ser encaminhado para auditoria.",""}, {},{},.T.)
//PutHelp("PB4C_NIVEL",{"","",""}, {},{},.T.)
PutHelp("PB4C_VIAADM",{"Via de administração do medicamento,","conforme tabela de domínio nº 62.",""}, {},{},.T.)
PutHelp("PB4C_FREQUE",{"Quantidade de doses do medicamento a","serem administradas no dia",""}, {},{},.T.)
PutHelp("PB4C_OPCAO",{"Indica a ordem de preferência do","profissional solicitante em relação ao","fabricante do material solicitado"}, {},{},.T.)
PutHelp("PB4C_VLRUNT",{"Valor indicado pelo prestador para o","material solicitado",""}, {},{},.T.)
PutHelp("PB4C_VLRUNA",{"Valor autorizado pela operadora para o","material solicitado",""}, {},{},.T.)
PutHelp("PB4C_REGANV",{"Número de registro do material na ANVISA","",""}, {},{},.T.)
PutHelp("PB4C_REFMAF",{"Código de referência do material no","fabricante",""}, {},{},.T.)
PutHelp("PB4C_AUTFUN",{"Número da autorização de funcionamento","empresa da qual o material está sendo","comprado."}, {},{},.T.)
PutHelp("PB4A_ESPMAT",{"Especificação ou esclarecimento adicional do","profissional acerca do material solicitado",""}, {},{},.T.)
PutHelp("PBA0_SENQUI",{"Indique se deverá ser gerada","senha na inclusão do anexo","de quimioterapia"}, {},{},.T.)
PutHelp("PBA0_SENRAD",{"Indique se deverá ser gerada","senha na inclusão do anexo","de radioterapia"}, {},{},.T.)
PutHelp("PBA0_SENOPM",{"Indique se deverá ser gerada","senha na inclusão do anexo","de opme"}, {},{},.T.)
//PutHelp("PB4C_SALDO",{"","",""}, {},{},.T.)

cTexto += 'Atualizacao dos helps de campos' + CRLF

Return cTexto
