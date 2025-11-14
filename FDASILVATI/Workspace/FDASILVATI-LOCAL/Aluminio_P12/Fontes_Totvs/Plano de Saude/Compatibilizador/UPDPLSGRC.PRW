#INCLUDE "protheus.ch"

#DEFINE X3_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_USADO "€€€€€€€€€€€€€€ "
#DEFINE X3_RESERV "þÀ"

User Function UPDPLSGRC()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSGRC"
Private cFNC      := "" 
Private cRef      := "Adição de campos e tabelas para integração com GRC"
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,") 
aadd(aSays,"e demais ajustes referentes a integração entre o PLS e o GRC:")
//aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,"   Referência: " + cRef) 
aadd(aSays," ")
aadd(aSays, "Atenção: Efetuar backup dos dicionários e do banco de dados previamente ") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)
  Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return ()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)} 
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		
		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Nao existe bancos a consultar", {"Ok"} )
	   	Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; 
    	     ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif 

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Yves 						    ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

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
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf            

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(4)

		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Indice...")
		ProcessMessage()		
		cTexto += PLSAtuSIX()
			
		IncProc("Analisando Arquivo de Parametros...")
		ProcessMessage()		
		cTexto += PLSAtuSX6()
	   		
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			dbSelectArea(aArqUpd[nx])
	  
		Next nX
		
	
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI 
	   
	If lOpen
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto 
		if !lSel 
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf 
EndIf
		
Return(.T.)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ""
LOCAL cAlias         := ""

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
						"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
						"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}
                   
DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BA1") )
cPath := SX2->X2_PATH   

aAdd(aSX2,{"BIZ",; 										 //X2_ALIAS 
			"",;															 // X2_PATH
			"BIZ"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"HISTORICO DE TRANSACOES",;				 // X2_NOME 
			"HISTORIAL DE TRANSACCIONES",;		 // X2_NOMESPA
			"TRANSACTION HISTORY",;						 // X2_NOMEENG 
			"",;															 // X2_ROTINA
			"C",;															 // X2_MODO
			"C",;		 													 // X2_MODOUN
			"C",;		                           // X2_MODOEMP
			0,;																 // X2_DELET
			"",;															 // X2_TTS
			"",;															 // X2_UNICO
			"N",;															 // X2_PYME
			33,;															 // X2_MODULO
			"",;															 // X2_DISPLAY
			"",;															 // X2_SYSOBJ
			""})															 //X2_USROBJ
				
ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->( MsSeek(aSX2[i,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If SX2->( FieldPos(aEstrut[j]) ) >0 .And. aSX2[i,j] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[j]),aSX2[i,j]) )
			EndIf
		Next j
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados..."+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea 		:= GetArea()
Local aSX3          := {}                                        
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""
Local cOrdem				:= "00"

    
aEstrut:= {"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
					 "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					 "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
					 "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME", "X3_HELP"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada BIZ..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BIZ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BIZ"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_FILIAL" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_FILIAL" + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	"BIZ"									, ; //X3_ARQUIVO
	cOrdem								, ; //X3_ORDEM
	"BIZ_FILIAL"					, ; //X3_CAMPO
	"C"										, ; //X3_TIPO
	8											, ; //X3_TAMANHO
	0											, ; //X3_DECIMAL
	"Filial"							, ; //X3_TITULO
	"Sucursal"						, ; //X3_TITSPA
	"Branch"							, ; //X3_TITENG
	"Filial do Sistema"		, ; //X3_DESCRIC
	"Sucursal"						, ; //X3_DESCSPA
	"Branch of the System", ; //X3_DESCENG
	"@!"									, ; //X3_PICTURE
	""										, ; //X3_VALID
	X3_NAOUSADO					  , ; //X3_USADO
	"0"									, ; //X3_RELACAO
	""										, ; //X3_F3
	1											, ; //X3_NIVEL
	X3_RESERV							, ; //X3_RESERV
	""										, ; //X3_CHECK
	""										, ; //X3_TRIGGER
	"U"										, ; //X3_PROPRI
	"N"										, ; //X3_BROWSE
	""										, ; //X3_VISUAL
	""										, ; //X3_CONTEXT
	""										, ; //X3_OBRIGAT
	""										, ; //X3_VLDUSER
	""										, ; //X3_CBOX
	""										, ; //X3_CBOXSPA
	""										, ; //X3_CBOXENG
	""										, ; //X3_PICTVAR
	""										, ; //X3_WHEN
	""										, ; //X3_INIBRW
	""										, ; //X3_GRPSXG
	""										, ; //X3_FOLDER
	"N"										, ; //X3_PYME
	""										} )//X3_HELP
	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_COD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_COD" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_COD" + CHR(13) + CHR(10) 
EndIf	

aadd( aSX3,{ ;
	"BIZ"																		, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	"BIZ_COD"																, ; //X3_CAMPO
	"N"																			, ; //X3_TIPO
	8																				, ; //X3_TAMANHO
	0																				, ; //X3_DECIMAL
	"Cd.Transacao"													, ; //X3_TITULO
	""																			, ; //X3_TITSPA
	""																			, ; //X3_TITENG
	"Codigo da transacao"										, ; //X3_DESCRIC
	""																			, ; //X3_DESCSPA
	""																			, ; //X3_DESCENG
	"@E 99,999,999"											, ; //X3_PICTURE
	""																			, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	"GETSX8NUM('BIZ','BIZ_COD')"						, ; //X3_RELACAO 	                                                                                                      
	""																			, ; //X3_F3
	1																				, ; //X3_NIVEL
	X3_RESERV																, ; //X3_RESERV
	""																			, ; //X3_CHECK
	""																			, ; //X3_TRIGGER
	"U"																			, ; //X3_PROPRI
	"S"																			, ; //X3_BROWSE
	"A"																			, ; //X3_VISUAL
	"R"																			, ; //X3_CONTEXT
	"€"																			, ; //X3_OBRIGAT
	""																			, ; //X3_VLDUSER
	""																			, ; //X3_CBOX
	""																			, ; //X3_CBOXSPA
	""																			, ; //X3_CBOXENG
	""																			, ; //X3_PICTVAR
	""												   							, ; //X3_WHEN
	""																			, ; //X3_INIBRW
	""																			, ; //X3_GRPSXG
	""																			, ; //X3_FOLDER
	"N"																	 		, ; //X3_PYME
	"Código da transação de leitura/geração "								, ;//X3_HELP1
	"do arquivo XML."															} )//X3_HELP2
	

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_NOARQ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_NOARQ" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_NOARQ" + CHR(13) + CHR(10) 
EndIf  

aAdd( aSX3, { ;
	"BIZ"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BIZ_NOARQ"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	100																 , ; //X3_TAMANHO
	0																	 , ; //X3_DECIMAL
	"Nome Arq."												 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""											 					 , ; //X3_TITENG
	"Nome do Arquivo"									 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""											 					 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_USADO													 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"S"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Nome do arquivo gerado ou lido"							, ;//X3_HELP1
	" na transação ocorrida."							 		} ) //X3_HELP2



SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_ACAO" + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_ACAO"														, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Acao"																, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Tipo de acao da transacao"						, ; //X3_DESCRIC
	""					 													, ; //X3_DESCSPA
	""				 														, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Tipo de  ação realizada pelo arquivo"								, ;//X3_HELP1
	" gerado/lido."														} ) //X3_HELP2
	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_CONTEU")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_CONTEU" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_CONTEU" + CHR(13) + CHR(10) 
EndIf
                                                       
aadd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_CONTEU"													, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Conteudo XML"												, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Conteudo do arquivo XML"							, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Conteúdo do arquivo XML."} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_TXLOG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_TXLOG" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_TXLOG" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_TXLOG"														, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Texto Log"														, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Texto do Log"											 	, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Log referente a transação ocorrida."	} ) //X3_HELP    
	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_TPARQ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_TPARQ" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_TPARQ" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_TPARQ"														, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																			, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Tp. Arquivo"													, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Tipo de Arquivo"											, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Tipo de Arquivo referente a mensagem XML:"						,;//X3_HELP1
	"R - RDA (Prestador)"												,;//X3_HELP2
	"LA - Local de Atendimento (Endereço)"								,;//X3_HELP3
	"E - Especialidade"													,;//X3_HELP4
	"ER - Especialidades que a RDA" 									,;//X3_HELP5
	" atende em um LA"					 								})//X3_HELP6	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_OWNER")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_OWNER" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_OWNER" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_OWNER"														, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																			, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Proprietario"												, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""													 					, ; //X3_TITENG
	"Proprietario do arquivo"							, ; //X3_DESCRIC
	""		 																, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Indica qual sistema foi o responsável "							,;//X3_HELP1
	"pela geração do arquivo XML (PLS/GRC)."							})//X3_HELP2		

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_DTTRAN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_DTTRAN" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_DTTRAN" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_DTTRAN"													, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Dt.Transacao"												, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Data da Transacao"										, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Data em que ocorreu a transação, ou" 								, ;//X3_HELP1
	"seja, geração/leitura do arquivo XML."							} )//X3_HELP2
	
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_HRTRAN")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_HRTRAN" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_HRTRAN" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BIZ_HRTRAN"													, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Hr.Transacao"												, ; //X3_TITULO
	"" 																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Hora da transacao"										, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_USADO															, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Hora em que ocorreu a transação, ou"	 							, ;//X3_HELP1
	"seja, geração/leitura do arquivo XML."							}) //X3_HELP2 
	 
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BIZ_CARINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BIZ_CARINI" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BIZ_CARINI" + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	"BIZ"															, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	"BIZ_CARINI"											, ; //X3_CAMPO
	"C"																, ; //X3_TIPO
	1																	, ; //X3_TAMANHO
	0 																, ; //X3_DECIMAL
	"Car.Inicial?"										, ; //X3_TITULO
	""			 													, ; //X3_TITSPA
	""																, ; //X3_TITENG
	"Carga incial"										, ; //X3_DESCRIC
	""																, ; //X3_DESCSPA
	""																, ; //X3_DESCENG
	""																, ; //X3_PICTURE
	""																, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	""																, ; //X3_RELACAO
	""															  , ; //X3_F3
	1																	, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	""																, ; //X3_CHECK
	""																, ; //X3_TRIGGER
	"U"																, ; //X3_PROPRI
	"N"																, ; //X3_BROWSE
	"A"																, ; //X3_VISUAL
	"R"																, ; //X3_CONTEXT
	""																, ; //X3_OBRIGAT
	""																, ; //X3_VLDUSER
	"N=Nao;S=Sim"								  					, ; //X3_CBOX
	""													 			, ; //X3_CBOXSPA
	""													 			, ; //X3_CBOXENG
	""																, ; //X3_PICTVAR
	""																, ; //X3_WHEN
	""																, ; //X3_INIBRW
	""																, ; //X3_GRPSXG
	""																, ; //X3_FOLDER
	"N"																, ; //X3_PYME
	"Indica se a transação é de carga"+;
	"inicial."												} ) //X3_HELP	   
	
	
	
	

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criação de campos para controle das transações de integração para as entidades:³
//³BAQ, BAU, BAW, BB8, BAX, BBN, BR8                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÿäXÿäXÿ¿
//³Especialidades³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÿäXÿäXÿÙ
ENDDOC*/        
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAQ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAQ"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAQ_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAQ_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAQ_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAQ"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BAQ_AOINT"														, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																			, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Integrado ?"													, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Integrado com GRC?"									, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_NAOUSADO														, ; //X3_USADO
	"N"																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Indica se o registro já foi integrado " , ;
	"com o GRC.(S-SIM/N-NÃO)"							} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAQ_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAQ_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAQ_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAQ"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BAQ_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO										, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " + ;
	"(3-create/4-update/5-remove)"} ) //X3_HELP	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAQ_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAQ_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAQ_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAQ"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAQ_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "		 						 , ;//X3_HELP1
	"integração do registro com o GRC."						} ) //X3_HELP2

 

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rede de Atendimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAU_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAU_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAU"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAU_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi  " 	 , ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"} ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAU_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAU_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAU"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BAU_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO										, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " , ;//X3_HELP1
	"(3-create/4-update/5-remove)"} ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo 'BAU_DTINT'" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo 'BAU_DTINT'" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAU"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAU_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a " 					,;//X3_HELP1
	"integração do registro com o GRC."				} ) //X3_HELP2	 


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÊ€Ê€Ê4¿
//³Operadoras da RDA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÊ€Ê€Ê4Ù
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAW"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAW"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAW_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAW_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAW_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAW"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAW_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi "		 						 , ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"						 } ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAW_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAW_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAW_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAW"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BAW_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO										, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " 						, ;//X3_HELP1
	"(3-create/4-update/5-remove)"						} ) //X3_HELP2	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAW_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAW_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAW_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAW"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAW_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "    							 , ;//X3_HELP1
	"integração do registro com o GRC."						} ) //X3_HELP2



/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
//³Local de Atendimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BB8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB8"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BB8_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BB8_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BB8"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BB8_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi "	   							 , ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"						} ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BB8_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BB8_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BB8"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BB8_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO										, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " 						, ;//X3_HELP1
	"(3-create/4-update/5-remove)"						} ) //X3_HELP2	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BB8_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BB8_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BB8"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BB8_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "		 						, ;//X3_HELP1
	"integração do registro com o GRC."						} ) //X3_HELP2	   



/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶
¿
//³Especialidades atendidas no Local de Atendimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶
Ù
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAX"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAX"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAX_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAX_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAX_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAX"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAX_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi "		 						, ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"						} ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAX_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAX_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAX_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAX"																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	"BAX_ACAO"														, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																			, ; //X3_TAMANHO
	0 																		, ; //X3_DECIMAL
	"Acao integra"												, ; //X3_TITULO
	""																		, ; //X3_TITSPA
	""																		, ; //X3_TITENG
	"Acao realizada na integ"							, ; //X3_DESCRIC
	""																		, ; //X3_DESCSPA
	""																		, ; //X3_DESCENG
	""											 							, ; //X3_PICTURE
	""																		, ; //X3_VALID
	X3_NAOUSADO														, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""															  		, ; //X3_F3
	1																			, ; //X3_NIVEL
	X3_RESERV															, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"U"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""													  				, ; //X3_CBOX
	""													 					, ; //X3_CBOXSPA
	""													 					, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	"N"																		, ; //X3_PYME
	"Ação realizada no registro "										, ;//X3_HELP1
	"(3-create/4-update/5-remove)"										} ) //X3_HELP2	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAX_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAX_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAX_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAX"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BAX_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "		 						 , ;//X3_HELP1
	"integração do registro com o GRC."						 } ) //X3_HELP2



/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedimentos não autorizados à RDA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BBN"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBN"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBN_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BBN_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BBN_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BBN"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BBN_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO				 								 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi " 		 						 , ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"						 } ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBN_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BBN_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BBN_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BBN"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BBN_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO				 						, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " 						, ;//X3_HELP1
	"(3-create/4-update/5-remove)"						} ) //X3_HELP2	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBN_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BBN_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BBN_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BBN"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BBN_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "		 						 , ;//X3_HELP1
	"integração do registro com o GRC."						 } ) //X3_HELP2


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedimentos Tabela Padrão³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BR8_AOINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BR8_AOINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BR8_AOINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BR8"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BR8_AOINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	1																	 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Integrado ?"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Integrado com GRC?"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Indica se o registro já foi " 		 						 , ;//X3_HELP1
	"integrado com o GRC.(S-SIM/N-NÃO)"						 } ) //X3_HELP2
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BR8_ACAO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BR8_ACAO" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BR8_ACAO" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BR8"													, ; //X3_ARQUIVO
	cOrdem												, ; //X3_ORDEM
	"BR8_ACAO"										, ; //X3_CAMPO
	"C"														, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 														, ; //X3_DECIMAL
	"Acao integra"								, ; //X3_TITULO
	""														, ; //X3_TITSPA
	""														, ; //X3_TITENG
	"Acao realizada na integ"			, ; //X3_DESCRIC
	""														, ; //X3_DESCSPA
	""														, ; //X3_DESCENG
	""														, ; //X3_PICTURE
	""														, ; //X3_VALID
	X3_NAOUSADO										, ; //X3_USADO
	""														, ; //X3_RELACAO
	""														, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV											, ; //X3_RESERV
	""														, ; //X3_CHECK
	""														, ; //X3_TRIGGER
	"U"														, ; //X3_PROPRI
	"N"														, ; //X3_BROWSE
	"A"														, ; //X3_VISUAL
	"R"														, ; //X3_CONTEXT
	""														, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""													  , ; //X3_CBOX
	""													 	, ; //X3_CBOXSPA
	""													 	, ; //X3_CBOXENG
	""														, ; //X3_PICTVAR
	""														, ; //X3_WHEN
	""														, ; //X3_INIBRW
	""														, ; //X3_GRPSXG
	""														, ; //X3_FOLDER
	"N"														, ; //X3_PYME
	"Ação realizada no registro " 						, ;//X3_HELP1
	"(3-create/4-update/5-remove)"						} ) //X3_HELP2	  
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BR8_DTINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BR8_DTINT" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BR8_DTINT" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BR8"															 , ; //X3_ARQUIVO
	cOrdem														 , ; //X3_ORDEM
	"BR8_DTINT"												 , ; //X3_CAMPO
	"C"																 , ; //X3_TIPO
	20																 , ; //X3_TAMANHO
	0 																 , ; //X3_DECIMAL
	"Dt Integra"											 , ; //X3_TITULO
	""																 , ; //X3_TITSPA
	""																 , ; //X3_TITENG
	"Data da integracao"							 , ; //X3_DESCRIC
	""																 , ; //X3_DESCSPA
	""																 , ; //X3_DESCENG
	""																 , ; //X3_PICTURE
	""																 , ; //X3_VALID
	X3_NAOUSADO												 , ; //X3_USADO
	""																 , ; //X3_RELACAO
	""															   , ; //X3_F3
	1																	 , ; //X3_NIVEL
	X3_RESERV													 , ; //X3_RESERV
	""																 , ; //X3_CHECK
	""																 , ; //X3_TRIGGER
	"U"																 , ; //X3_PROPRI
	"N"																 , ; //X3_BROWSE
	"A"																 , ; //X3_VISUAL
	"R"																 , ; //X3_CONTEXT
	""																 , ; //X3_OBRIGAT
	""																 , ; //X3_VLDUSER
	""													  		 , ; //X3_CBOX
	""													 			 , ; //X3_CBOXSPA
	""													 			 , ; //X3_CBOXENG
	""																 , ; //X3_PICTVAR
	""																 , ; //X3_WHEN
	""																 , ; //X3_INIBRW
	""																 , ; //X3_GRPSXG
	""																 , ; //X3_FOLDER
	"N"																 , ; //X3_PYME
	"Data e hora em que ocorreu a "    							 , ;//X3_HELP1
	"integração do registro com o GRC."						 } ) //X3_HELP2			
	
	
/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|bäHÈˆ¢ˆ¿
//³Criação dos campos de-para de RDA e Local de Atendimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|bäHÈˆ¢ˆÙ
ENDDOC*/
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_B2B")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BAU_B2B" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BAU_B2B" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BAU"																, ; //X3_ARQUIVO
	cOrdem															, ; //X3_ORDEM
	"BAU_B2B"														, ; //X3_CAMPO
	"C"																	, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0 																	, ; //X3_DECIMAL
	"B2B"																, ; //X3_TITULO
	"B2B"																, ; //X3_TITSPA
	"B2B"																, ; //X3_TITENG
	"Codigo De-Para"										, ; //X3_DESCRIC
	"Codigo De-Para"										, ; //X3_DESCSPA
	"Codigo De-Para"										, ; //X3_DESCENG
	"@!"																, ; //X3_PICTURE
	""																	, ; //X3_VALID
	X3_NAOUSADO													, ; //X3_USADO
	""																	, ; //X3_RELACAO
	""															  	, ; //X3_F3
	1																		, ; //X3_NIVEL
	X3_RESERV														, ; //X3_RESERV
	""																	, ; //X3_CHECK
	""																	, ; //X3_TRIGGER
	"U"																	, ; //X3_PROPRI
	"N"																	, ; //X3_BROWSE
	"A"																	, ; //X3_VISUAL
	"R"																	, ; //X3_CONTEXT
	""																	, ; //X3_OBRIGAT
	""																	, ; //X3_VLDUSER
	""													  			, ; //X3_CBOX
	""													 				, ; //X3_CBOXSPA
	""													 				, ; //X3_CBOXENG
	""																	, ; //X3_PICTVAR
	""																	, ; //X3_WHEN
	""																	, ; //X3_INIBRW
	""																	, ; //X3_GRPSXG
	""																	, ; //X3_FOLDER
	"N"																	, ; //X3_PYME
	"Código utilizado para fazer o "								, ; //X3_HELP1
	"de-para da RDA integrada com o GRC"							} ) //X3_HELP2   

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BB8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB8"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_B2B")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += "Foi incluído o campo BB8_B2B" + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += "Foi alterado o campo BB8_B2B" + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	"BB8"																			, ; //X3_ARQUIVO
	cOrdem																		, ; //X3_ORDEM
	"BB8_B2B"																	, ; //X3_CAMPO
	"C"																				, ; //X3_TIPO
	8																					, ; //X3_TAMANHO
	0 																				, ; //X3_DECIMAL
	"B2B"																			, ; //X3_TITULO
	"B2B"																			, ; //X3_TITSPA
	"B2B"																			, ; //X3_TITENG
	"Codigo De-Para"													, ; //X3_DESCRIC
	"Codigo De-Para"													, ; //X3_DESCSPA
	"Codigo De-Para"													, ; //X3_DESCENG
	"@!"																			, ; //X3_PICTURE
	""																				, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
	""																				, ; //X3_RELACAO
	""																	  		, ; //X3_F3
	1																		 			, ; //X3_NIVEL
	X3_RESERV																	, ; //X3_RESERV
	""																				, ; //X3_CHECK
	""																				, ; //X3_TRIGGER
	"U"																				, ; //X3_PROPRI
	"N"																				, ; //X3_BROWSE
	"A"																				, ; //X3_VISUAL
	"R"																				, ; //X3_CONTEXT
	""																				, ; //X3_OBRIGAT
	""																				, ; //X3_VLDUSER
	""													  						, ; //X3_CBOX
	""													 							, ; //X3_CBOXSPA
	""															 					, ; //X3_CBOXENG
	""																				, ; //X3_PICTVAR
	""																				, ; //X3_WHEN
	""																				, ; //X3_INIBRW
	""																				, ; //X3_GRPSXG
	""																				, ; //X3_FOLDER
	"N"																				, ; //X3_PYME
	"Código utilizado para fazer o de-para do "								, ; //X3_HELP1
	"Local de Atendimento integrado com o GRC"								} ) //X3_HELP2		


ProcRegua(Len(aSX3))
SX3->( DbSetOrder(2) )	
dBSelectArea("SX3")	
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+" "
			aAdd(aArqUpd,aSX3[i,1])
		EndIf                      
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
			If j <= 36
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				If aSX3[i,j] != NIL
					// Grava Help
					cHelp1 := Iif(Len(aSX3[i])>36,aSX3[i,37],"")
					cHelp2 := Iif(Len(aSX3[i])>37,aSX3[i,38],"")
					cHelp3 := Iif(Len(aSX3[i])>38,aSX3[i,39],"")
					cHelp4 := Iif(Len(aSX3[i])>39,aSX3[i,40],"")
					cHelp5 := Iif(Len(aSX3[i])>40,aSX3[i,41],"")
					cHelp6 := Iif(Len(aSX3[i])>41,aSX3[i,42],"")  
					cCampo := aSX3[i,3]
					
					PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)	
				Endif	
			Endif
		Next j
				
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i  

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
	cTexto += "Sendo criados/alterados os seguintes campos: " + CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) 
EndIf

RestArea(aArea)
Return("SX3 : " + cTexto  + CHR(13) + CHR(10))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SIX                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSIX()

Local cTexto    := ""
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ""
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

    
aAdd(aSIX,{	"BIZ" ,;				// INDICE
			"1",;									// ORDEM
			"BIZ_FILIAL+BIZ_COD",;// CHAVE
			"Cd.Transacao",;			// DESCRICAO 
			"",;	 								// DESCSPA
			"",;									// DESCENG
			"S",;									// PROPRI
			"",;									// F3
			"",;									// NICKNAME
			"S"})									//SHOWPESQ    
			 
aAdd(aSIX,{	"BIZ" ,;					// INDICE
			"2",;										// ORDEM
			"BIZ_FILIAL+BIZ_TPARQ+BIZ_CARINI",;// CHAVE
			"Tp. Arquivo+Car.Inicial?",;// DESCRICAO 
			"",;										// DESCSPA
			"",;										// DESCENG
			"S",;										// PROPRI
			"",;										// F3
			"",;										// NICKNAME
			"S"})										//SHOWPESQ		
			
SIX->( dbSetorder(01) )
If SIX->( dbSeek("BIZ") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "BIZ"
		SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
		SIX->( MsUnlock() )
		                             	
		SIX->( dbSkip() )
	Enddo
Endif

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += "Indices atualizados  : " +CHR(13)+CHR(10)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias := aSIX[i,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10)
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...")
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX6  ³ Autor ³ Yves 						      ³ Data ³ 22.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX6()
Local aArea  := GetArea()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ""
Local cAlias := ""


aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )	
If !SX6->(MsSeek(xFilial("SX6")+"MV_PLINGRC"))
	aAdd(aSX6,{xFilial("SX6"),;						// Filial
				"MV_PLINGRC",;				   				// Var
				"L",;														// Tipo
				"Parametro que indica se a integracao do PLS com o ",; 			// Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"GRC esta ativa",;		// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				".T.",;									// Conteudo Portugues
				".T.",;						   		// Conteudo Espanhol
				".T.",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLRDAD"))
	aAdd(aSX6,{xFilial("SX6"),;		// Filial
				"MV_PLRDAD",;				   	// Var
				"C",;										// Tipo
				"Codigo de bloqueio para realizar o de-para da situ",; 	// Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"acao da RDA junto ao GRC - (DESCREDENCIADO)",;					// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif 

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLRDAA"))
	aAdd(aSX6,{xFilial("SX6"),;	// Filial
				"MV_PLRDAA",;				  // Var
				"C",;									// Tipo
				"Codigo de bloqueio para realizar o de-para da situ",; 			// Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"situacao da RDA junto ao GRC - (CREDENCIADO-ATIVO)",;			// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif 

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLRDAI"))
	aAdd(aSX6,{xFilial("SX6"),;	// Filial
				"MV_PLRDAI",;				  // Var
				"C",;									// Tipo
				"Codigo de bloqueio para realizar o de-para da situ",; 			// Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"acao da RDA junto ao GRC - (CREDENCIADO - INATIVO)",;			// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif  

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLCALIM"))
	aAdd(aSX6,{xFilial("SX6"),;	// Filial
				"MV_PLCALIM",;				// Var
				"C",;									// Tipo
				"Valor padrao para o campo BAU_CALIMP na insercao",; 	// Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"de novas RDA na integracao com o GRC",;							// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif  

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLFORPG"))
	aAdd(aSX6,{xFilial("SX6"),;	// Filial
				"MV_PLFORPG",;				// Var
				"C",;									// Tipo
				"Valor padrao para o campo BAU_FORPGT na insercao",; // Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"de novas RDA na integracao com o GRC",;						// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLCALIR"))
	aAdd(aSX6,{xFilial("SX6"),;	// Filial
				"MV_PLCALIR",;				// Var
				"C",;									// Tipo
				"Valor padrao para o campo BAU_CALIRF na insercao",; // Desc Portugues
				"",;									// Desc Espanhol
				"",;						   		// Desc Ingles
				"de novas RDA na integracao com o GRC",;		 				// Desc1 Portugues
				"",;						   		// Desc1 Espanhol
				"",;						   		// Desc1 Ingles
				"",;						   		// Desc2 Portugues
				"",;						   		// Desc2 Espanhol
				"",;						   		// Desc2 Ingles
				"",;									// Conteudo Portugues
				"",;						   		// Conteudo Espanhol
				"",;						   		// Conteudo Ingles
				"U" })						   	// Proprietario
Endif

	
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf

		If !MsSeek(aSX6[i,1]+aSX6[i,2])
			RecLock("SX6",.T.)  
			cTexto += "Incluído o parâmetro " + aSX6[i,2] + CHR(13)+CHR(10)
		Else
			RecLock("SX6",.F.) 
			cTexto += "Alterado o parâmetro " + aSX6[i,2] +CHR(13)+CHR(10)
		EndIf
		
		For j:=1 To Len(aSX6[i])
			If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j

		dbCommit()
		MsUnLock()
	EndIf
Next i     

RestArea(aArea)
Return("SX6 : " + cTexto  + CHR(13) + CHR(10))