#include "PROTHEUS.CH"   
#INCLUDE "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9L  ³ Autor ³ Microsiga             ³ Data ³24/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Melhoria PTU A400                 			 	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS9L()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // mdulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador  de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS9L"
Private cChamado  := "TGBUVJ"
Private cRef      := "Cobranca Retroativa do Reajuste de Precos"
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")  
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")
aadd(aSays,"   Chamado: " + cChamado)
aadd(aSays, "Referência:" + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ")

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
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

	Local cVar     := Nil
	Local oDlg     := Nil
	Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
	Local lMark    := .F.
	Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
	Local oChk     := Nil
	Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
			Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
			Return
		Endif

		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

		@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
			" ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
			SIZE 335,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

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


		@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	Endif

	Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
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
		
		ProcRegua(8)
		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SiX                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de campos...")
	    cTexto += PlsAtuSix() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX2                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de campos...")
	    cTexto += PlsAtuSx2() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX3                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de campos...")
	    cTexto += PlsAtuSx3() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SX6                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de campos...")
	    cTexto += PlsAtuSx6() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atualiza SXB                                                               |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IncProc("Atualizando dicionário de campos...")
	    cTexto += PlsAtuSxB() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
					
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSXI ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	'BHZ',; 								// INDICE
			'1',;		   							// ORDEM
			'BHZ_FILIAL + BHZ_CODINT + BHZ_CODIGO',;// CHAVE
			"Ope. de Movto + Lote de Cobranca",;	// DESCRICAO
			"",;	   								// DESCSPA
			"",;	  								// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+( "Alias - "+cAlias )+CHR(13)+CHR(10) 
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX2 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")
SX2->( DbSetOrder(1) )
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"BHZ",;				   				 		// Chave
			cPath,;							      	    // Path
			"BHZ"+Substr(RetSqlName("BA1"),4),;					 	    // Arquivo
			"Cobranca de Reajuste Retroativo",; 		// Nome Portugues
			"",;										// Nome Espanhol
			"",;		  								// nome ingles
			"",;										// Rotina
			"E",;										// Modo
			"E",;										// ModoUn
			"E",;										// ModoEmp
			0,;											// Delet
			"",; 										// TTS
			"BHZ_FILIAL + BHZ_CODINT + BHZ_CODIGO",;	// Unico
			"N",;										// PYME
			33})										// Modulo

ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc('Arquivo'+aSX2[i,1]+")")   
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

Return cTexto
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSX3 ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := "SX3 - Dicionário de Campos" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cOrdem         := "01"

// Cria campo na tabela BSQ para armazenar a origem do lancamento, para que dessa forma a rotina de exclusao saiba 
// o que deve ser excluido.
SX3->(dbSetOrder(1))
SX3->(MsSeek("BSQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BSQ"
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	"BSQ",cOrdem,"BSQ_TABORI","C",03,0,"Tab.Ori.Lanc","","","Tabela Origem Lancamento","","","","",Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),"","",1,Chr(128)+Chr(128),"","","S","N","A","R","","","","","","","","","","","N",'','','N','N','N','',"Armazena a tabela que originou o    	","lancamento de Debito/Credito           "})

//Cria campos na Nova Tabela BHZ
cOrdem := "01"
SX3->(dbSetOrder(1))
SX3->(MsSeek("BHZ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BHZ"
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf

AADD(aSX3,{"BHZ","01","BHZ_FILIAL","C",FWSizeFilial(), 0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","",'',"€€€€€€€€€€€€€€€",'',"      ", 0, "€€", " ", " ", "S", "S", " ", " ", " ", '', '', '', '', "", '', '', "   ", " ", "S", "", "", "N", "N", "", ""})
AADD(aSX3,{"BHZ","02","BHZ_CODINT","C",   4, 0,"Operadora","Operadora","Operator","Operadora","Operadora","Operator","@R !.!!!",'PLSVLDINT(M->BHZ_CODINT) .AND. ExistCpo( "BA0", M->BHZ_CODINT)',"€€€€€€€€€€€€€€°",'PLSINTPAD(RETCODUSR())',"B89PLS", 0,"ƒ€"," ","S","S","S"," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","03","BHZ_DESINT","C",  40, 0,"Desc.Operad.","Descripcion","Description","Descricao","Descripcion","Description","@!",'ExistCpo( "AAD", M->BHZ_CODREA)',"€€€€€€€€€€€€€€ ",'BA0->(Posicione("BA0",1,xFilial("BA0")+M->BHZ_CODINT,"BA0_NOMINT"))',"      ", 1,"þÀ"," "," "," "," ","V","V"," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","04","BHZ_CODIGO","C",   6, 0,"Cod. Lote","","","Cod. Lote Cobranca Retroa","","","@!",'',"€€€€€€€€€€€€€€ ",'If(inclui,M->BHZ_CODIGO:= GetSx8Num("BHZ","BHZ_CODIGO"),)',"      ", 1,"þÀ"," ","S","S","S","V"," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","05","BHZ_CODREA","C",   6, 0,"Cod.Reajuste","Cod.Reajuste","Adjust. Code","Codigo do Reajuste","Codigo do Reajuste","Codigo do Reajuste","@!",'ExistCpo("BHW",M->BHZ_CODINT+M->BHZ_CODREA,1)',"€€€€€€€€€€€€€€ ",'',"BHZPL7   ", 1,"€€"," "," "," ","S","A","R","€",'','','','',"",'','',"   "," ","S","","","N","N","N",""})
AADD(aSX3,{"BHZ","06","BHZ_ANO   ","C",   4, 0,"Ano","Ano","Year","Ano","Ano","Year","9999",'',"€€€€€€€€€€€€€€ ",'',"      ", 1,"þÀ"," "," "," ","S"," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","07","BHZ_MES   ","C",   2, 0,"Mês","Mes","Month","Mês","Mes","Month","99",'ENTRE("01","12")',"€€€€€€€€€€€€€€ ",'',"      ", 1,"þÀ"," "," "," ","S"," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","08","BHZ_TIPGRU","C",   1, 0,"Tipo Contr.","Tipo Contr.","ContractType","Tipo de Contrato","Tipo de Contrato","Contract type","@!",'',"€€€€€€€€€€€€€€ ",'"3"',"      ", 1,"úÀ"," "," "," ","S"," "," "," ",'','1=Pessoa Fisica;2=Pessoa Juridica;3=Ambos','1=Persona Fisica;2=Persona Juridica;3=Ambos','1=Individual;2=Legal Entity;3=Both',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","09","BHZ_EMPDE ","C",   4, 0,"Empresa De","De Empresa","From Company","Empresa De","De Empresa","From Company","@!",'VAZIO() .OR.  ExistCpo("BG9",M->BHZ_CODINT+M->BHZ_EMPDE,1)',"€€€€€€€€€€€€€€ ",'',"BHZPL1", 1,"þÀ"," "," "," ","S","A"," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","10","BHZ_EMPATE","C",   4, 0,"Empresa Ate","A Empresa","To company","Empresa Ate","A Empresa","To company","@!",' M->BHZ_EMPATE $ "ZZZZ" .OR. (M->BHZ_EMPATE >= M->BHZ_EMPDE .AND.  ExistCpo("BG9",M->BHZ_CODINT+M->BHZ_EMPATE,1))',"€€€€€€€€€€€€€€ ",'"ZZZZ"',"BHZPL1", 1,"þÀ"," "," "," ","S","A"," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","11","BHZ_CONDE ","C",  12, 0,"Contrato De","De Contrato","FromContract","Contrato De","De Contrato","From contract","@!",'VAZIO() .OR. ExistCpo("BT5",M->BHZ_CODINT+M->BHZ_EMPDE+M->BHZ_CONDE,1)',"€€€€€€€€€€€€€€ ",'',"BHZPL2", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","12","BHZ_CONATE","C",  12, 0,"Contrato Ate","A Contrato","To contract","Contrato Ate","A Contrato","To contract","@!",'M->BHZ_CONATE $ "ZZZZZZZZZZZZ" .OR. ( ExistCpo("BT5",M->BHZ_CODINT+M->BHZ_EMPATE+M->BHZ_CONATE,1))',"€€€€€€€€€€€€€€ ",'"ZZZZZZZZZZZZ"',"BHZPL2", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","13","BHZ_SUBDE ","C",   9, 0,"Sub-Cont.De","De Subcontr.","Frm Sub-cont","Sub-Cont.De","De Subcontrato","From sub-cont.","@!",'VAZIO() .OR. ExistCpo("BQC",BT5->BT5_CODINT+BT5->BT5_CODIGO+BT5->BT5_NUMCON+BT5->BT5_VERSAO+M->BHZ_SUBDE ,1)',"€€€€€€€€€€€€€€ ",'',"BHZPL4", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","14","BHZ_SUBATE","C",   9, 0,"Sub-Cont.Ate","A Subcontr.","To Sub-cont.","Sub-Cont.Ate","A Subcontrato","To sub-cont.","@!",'M->BHZ_SUBATE$ "ZZZZZZZZZ" .OR.  ExistCpo("BQC",BT5->BT5_CODINT+BT5->BT5_CODIGO+BT5->BT5_NUMCON+BT5->BT5_VERSAO+M->BHZ_SUBATE,1)',"€€€€€€€€€€€€€€ ",'"ZZZZZZZZZZ"',"BHZPL5", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","15","BHZ_MATDE ","C",   6, 0,"Matric. De","De Matric.","From reg.","Matric. De","De Matricula","From registration","@!",'VAZIO() .OR.   ExistCpo("BA1",BT5->BT5_CODINT+BT5->BT5_CODIGO+M->BHZ_MATDE,1)',"€€€€€€€€€€€€€€ ",'',"BHZPL6", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","16","BHZ_MATATE","C",   6, 0,"Matric. Ate","A Matricula","To registr.","Matric. Ate","A Matricula","To registration","@!",' M->BHZ_MATATE $ "ZZZZZZ"  .OR.  ExistCpo("BA1",BT5->BT5_CODINT+BT5->BT5_CODIGO+M->BHZ_MATATE,1)',"€€€€€€€€€€€€€€ ",'"ZZZZZZZZ"',"BHZPL6", 1,"þÀ"," "," "," "," "," "," "," ",'','','','',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","17","BHZ_PROD  ","C",   1, 0,"Cob.Produto","¿Reaj.Prod?","Adj. prod.","Reajuste Produto?","¿Reajusta Producto?","Adjust product","@!",'',"€€€€€€€€€€€€€€ ",'"1"',"      ", 1,"þA"," "," "," ","S"," "," "," ",'','1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","18","BHZ_OPC   ","C",   1, 0,"Cob.Opcional","¿Reaj.Opc.?","Adj. opt.","Reajuste Opcional?","¿Reajuste Opcional?","Adjust optional","@!",'',"€€€€€€€€€€€€€€ ",'"1"',"      ", 1,"þA"," "," "," ","S"," "," "," ",'','1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","19","BHZ_TAX   ","C",   1, 0,"Cob.Tx.Adesa","Reaj.Ts.Adh?","Adh.Fee Adj.","Reajuste Taxa Adesao?","¿Reajuste Tasa Adhesion?","Adhesion fee adjustment","@!",'',"€€€€€€€€€€€€€€ ",'"1"',"      ", 1,"þA"," "," "," ","S"," "," "," ",'','1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',"",'','',"   "," ","S","","","N","N","",""})
AADD(aSX3,{"BHZ","20","BHZ_OBS1  ","C", 250, 0,"Observacao","Observac. 1","Remark 1","Obervação 1","Obervacion 1","Remark 1","@!",'',"€€€€€€€€€€€€€€ ",'',"      ", 1,"þA"," "," "," ","S","A","R"," ",'','','','',"",'','',"   "," ","N","","","N","N","",""})
AADD(aSX3,{"BHZ","21","BHZ_USRBLQ","C",   1, 0,"Usr. Bloq. ?","Usr. Bloq.","Usr. Bloc ?","Usuarios bloqueados ?","Usuarios bloqueados","Users blocked ?","@!",'',"€€€€€€€€€€€€€€ ",'"1"',"      ", 1,"þA"," "," "," ","S"," "," "," ",'','1=Sim;0=Nao','1=Si;0=No','1=Yes;0=No',"",'','',"   "," ","S","","","N","N","N",""})
AADD(aSX3,{"BHZ","22","BHZ_TIPPAR","C",   1, 0,"Tipo Parcela","Tipo Parcela","Tipo Parcela","Tipo do Parcelamento","Tipo do Parcelamento","Tipo do Parcelamento","@!",'IIF(M->BHZ_TIPPAR=="1",M->BHZ_QTDPAR:=1,"")',"€€€€€€€€€€€€€€ ","","      ", 1,"€€"," "," "," ","S","A","R","€",'','1=Parcela Unica;2=Qtde Parcelas Atrasadas;3=Qtde Parc. Ate Prox.. Reajuste;4=Qtde Parcelas Informada','','',"",'','',"   "," ","S","","","N","N","N",""})
AADD(aSX3,{"BHZ","23","BHZ_QTDPAR","N",   2, 0,"Qtd. Parcel.","Qtd. Parcel.","Qtd. Parcel.","Quantidade de Parcelas","Quantidade de Parcelas","Quantidade de Parcelas","99",'',"€€€€€€€€€€€€€€ ",'1',"      ", 1,"þA"," "," "," ","S"," "," "," ",'','','','',"",'M->BHZ_TIPPAR <>"1"','',"   "," ","S","","","N","N","N",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )

dBSelectArea("SX3")

SX3->( DbGoTop() )
SX3->( DbSetOrder(2) )
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		For j:=1 To Len(aSX3[i])
			
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
			If j == 2 .and. lFound
				loop
			Endif
			
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i]) > 42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i]) > 43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i]) > 44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i]) > 45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i]) > 46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i]) > 47,aSX3[i,48],"")
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		SX3->( dbCommit() )
		SX3->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //
EndIf

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSXB  ³ Autor ³Microsiga             ³ Data ³25/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local cAlias         := ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

AADD(aSXB,{"BHZPL1","1","01","DB","Grupo/Empresa       ","Grupo/ Empresa      ","Group/Company       ",'BG9                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL1","2","01","01","Codigo              ","Codigo              ","Code                ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL1","2","02","02","Descricao           ","Descripcion         ","Description         ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL1","4","01","01","Codigo              ","Codigo              ","Code                ",'BG9->BG9_CODIGO                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL1","4","01","02","Descricao           ","Descripcion         ","Description         ",'BG9->BG9_DESCRI                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL1","5","01","  ","                    ","                    ","                    ",'BG9->BG9_CODIGO                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL1","6","01","  ","                    ","                    ","                    ",'IiF(M->BHZ_TIPGRU!="3",BG9->BG9_CODINT==M->BHZ_CODINT .AND. BG9->BG9_TIPO==M->BHZ_TIPGRU,BG9->BG9_CODINT==M->BHZ_CODINT)                                                                                                                 	               ',''})
AADD(aSXB,{"BHZPL2","1","01","DB","Contratos           ","Contrato            ","Contracts           ",'BT5                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL2","2","01","01","Numero do Contrato  ","Numero del Contrato ","Contract Number     ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL2","4","01","01","Numero do Contrato  ","Numero del Contrato ","Contract Number     ",'BT5_NUMCON                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL2","4","01","02","Descricao           ","Descripcion         ","Description         ",'Posicione("BG9",1,xFilial("BG9")+BT5->(BT5_CODINT+BT5_CODIGO),"BG9_DESCRI")                                                                                                                                                                               ',''})
AADD(aSXB,{"BHZPL2","5","01","01","                    ","                    ","                    ",'BT5->BT5_NUMCON                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL2","6","01","  ","                    ","                    ","                    ",'BT5->BT5_VERSAO = "001" .And. BT5->BT5_CODINT = M->BHZ_CODINT .And. BT5->BT5_CODIGO = M->BHZ_EMPDE                                                                                                                                                        ',''})
AADD(aSXB,{"BHZPL3","1","01","DB","Contratos           ","Contrato            ","Contracts           ",'BT5',''})
AADD(aSXB,{"BHZPL3","2","01","01","Numero do Contrato  ","Numero del Contrato ","Contract Number     ",'',''})
AADD(aSXB,{"BHZPL3","4","01","01","Numero do Contrato  ","Numero del Contrato ","Contract Number     ",'BT5_NUMCON',''})
AADD(aSXB,{"BHZPL3","4","01","02","Descricao           ","Descripcion         ","Description         ",'Posicione("BG9",1,xFilial("BG9")+BT5->(BT5_CODINT+BT5_CODIGO),"BG9_DESCRI")',''})
AADD(aSXB,{"BHZPL3","5","01","01","                    ","                    ","                    ",'BT5->BT5_NUMCON',''})
AADD(aSXB,{"BHZPL3","6","01","  ","                    ","                    ","                    ",'BT5->BT5_VERSAO = "001" .And. BT5->BT5_CODINT = M->BHZ_CODINT .And. BT5->BT5_CODIGO = M->BHZ_EMPATE',''})
AADD(aSXB,{"BHZPL4","1","01","DB","Sub-Contratos       ","Subcontratos        ","Subcontracts        ",'BQC                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL4","2","01","01","Numero Sub-Contrato ","Numero Subcontrato  ","Subcontract Number  ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL4","4","01","01","Numero Sub-Contrato ","Numero Subcontrato  ","Subcontract Number  ",'BQC_SUBCON                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL4","4","01","02","Versao Sub-Contrato ","Version subcontrato ","Subcontract Version ",'BQC_VERSUB                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL4","4","01","03","Descricao           ","Descripcion         ","Description         ",'BQC_DESCRI                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL4","5","01","01","                    ","                    ","                    ",'BQC->BQC_SUBCON                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL4","6","01","  ","                    ","                    ","                    ",'SUBSTRING(BQC->BQC_CODIGO,1,4) = M->BHZ_CODINT .AND. SUBSTRING(BQC->BQC_CODIGO,5,4) = M->BHZ_EMPDE .And. BQC->BQC_NUMCON == M->BHZ_CONDE                                                                                                                  ',''})
AADD(aSXB,{"BHZPL5","1","01","DB","Sub-Contratos       ","Subcontratos        ","Subcontracts        ",'BQC                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL5","2","01","01","Numero Sub-Contrato ","Numero Subcontrato  ","Subcontract Number  ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL5","4","01","01","Numero Sub-Contrato ","Numero Subcontrato  ","Subcontract Number  ",'BQC_SUBCON                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL5","4","01","02","Versao Sub-Contrato ","Version subcontrato ","Subcontract Version ",'BQC_VERSUB                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL5","4","01","03","Descricao           ","Descripcion         ","Description         ",'BQC_DESCRI                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL5","5","01","01","                    ","                    ","                    ",'BQC->BQC_SUBCON                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL5","6","01","  ","                    ","                    ","                    ",'SUBSTRING(BQC->BQC_CODIGO,1,4) = M->BHZ_CODINT .AND. SUBSTRING(BQC->BQC_CODIGO,5,4) = M->BHZ_EMPATE .And. BQC->BQC_NUMCON == M->BHZ_CONATE                                                                                                                ',''})
AADD(aSXB,{"BHZPL6","1","01","DB","Contratos/Empresa   ","Contratos/Empresa   ","Contracts/Company   ",'BA1                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL6","2","01","01","Matricula           ","Matricula           ","Registration        ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL6","2","02","03","Nome                ","Nombre              ","Name                ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL6","4","01","01","Nome do usuario     ","Nombre del Usuario  ","User name           ",'BA1->BA1_NOMUSR                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","4","01","02","Tipo Usr.           ","Tipo Usuario        ","User Type           ",'BA1->BA1_TIPREG                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","4","01","03","Matricula           ","Matricula           ","Registration        ",'BA1->BA1_MATRIC                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","4","02","01","Nome do usuario     ","Nombre del Usuario  ","User name           ",'BA1->BA1_NOMUSR                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","4","02","02","Tipo Usr.           ","Tipo Usuario        ","User Type           ",'BA1->BA1_TIPREG                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","4","02","03","Matricula           ","Matricula           ","Registration        ",'BA1->BA1_MATRIC                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","5","01","  ","                    ","                    ","                    ",'BA1->BA1_MATRIC+BA1->BA1_TIPREG                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL6","6","01","  ","                    ","                    ","                    ",'BA1->BA1_CODINT = M->BHZ_CODINT .AND. BA1->BA1_CODEMP = M->BHZ_EMPDE .AND. BA1->BA1_CONEMP = M->BHZ_CONDE .AND. BA1->BA1_SUBCON = M->BHZ_SUBDE .AND. BA1->BA1_MOTBLO = "   "                                                                              ',''})

AADD(aSXB,{"BHZPL7","1","01","DB","Aumentos de Empresas","Aumentos de Empresas","Aumentos de Empresas",'BHW                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BHZPL7","2","01","01","Operadora + Cod.reaj","Operadora + Cod.reaj","Operadora + Cod.reaj",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL7","2","02","02","Ano/Mes Bas. + Opera","Ano/Mes Bas. + Opera","Ano/Mes Bas. + Opera",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL7","4","01","01","Cod.Reajuste        ","Cod.Reajuste        ","Cod.Reajuste        ",'BHW->BHW_CODREA                                                                                                                                                                                                                                          	   ',''})
AADD(aSXB,{"BHZPL7","4","01","02","Operadora           ","Operadora           ","Operadora           ",'BHW->BHW_CODINT                                                                                                                                                                                                                                          	   ',''})
AADD(aSXB,{"BHZPL7","4","01","03","Ano/Mes Bas.        ","Ano/Mes Bas.        ","Ano/Mes Bas.        ",'BHW->BHW_ANOMES                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BHZPL7","4","01","04","Empresa         		","Empresa        	   ","Company             ",'BHW_EMPDE                                                                                                                                                                                                                                                  ',''})
AADD(aSXB,{"BHZPL7","4","02","01","                    ","                    ","                    ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BHZPL7","4","02","02","Ano/Mes Bas.        ","Ano/Mes Bas.        ","Base Yr/Mnth        ",'BHW_ANOMES                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL7","4","02","03","Operadora           ","Operadora           ","Operator            ",'BHW_CODINT                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BHZPL7","5","01","  ","                    ","                    ","                    ",'BHW->BHW_CODREA                                                                                                                                                                                                                         				   ',''})
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	If  !Empty(aSXB[i][1])
		If  SXB->(dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]))
			SXB->(RecLock("SXB",.F.))
		Else
			SXB->(RecLock("SXB",.T.))
		Endif
		
		lSXB	:= .T.
		If !(aSXB[i,1]$cAlias)
			cAlias += aSXB[i,1]+"/"
		EndIf

		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j

		dbCommit()
		SXB->(MsUnLock())
		IncProc("Atualizando Dicionario de Dados...("+aSXB[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXB
	cTexto := 'Consultas criadas para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX6   ³ Autor ³ Microsiga             ³ Data ³ 07.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteração SX6                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX6()

Local cTexto := ''
Local cDesc  := "Codigo do Lancamento para gerar o lancamento de Debito referente a Cobranca da Diferenca do Reajuste de Mensalidade Retroativo." // a ser alterado 
Local cPar   := "MV_PLCDPAR"  //parametro a ser alterado.
DBSelectArea("SX6")
SX6->(dbSetOrder(1))
If  !SX6->(dbSeek(xFilial("SX6")+cPar))
	SX6->(RecLock("SX6",.T.))
	SX6->X6_FIL := xFilial("SX6")
	SX6->X6_DESCRIC := cDesc
	SX6->X6_TIPO := "C"
	SX6->X6_VAR := cPar
	SX6->X6_CONTEUD := "190"
	SX6->X6_DSCSPA := ""
	SX6->X6_DSCENG := ""
	SX6->(MsUnlock())
	cTexto += 'Foi criado parâmetro "MV_PLCDPAR" ' + CHR(13) + CHR(10)
Endif
             

cPar   := "MV_PLVLMPA"  //parametro a ser alterado.
cDesc  := "Valor minimo para parcelamento da Cobranca do Reajuste Retroativo." // a ser alterado 

DBSelectArea("SX6")
SX6->(dbSetOrder(1))
If  !SX6->(dbSeek(xFilial("SX6")+cPar))
	SX6->(RecLock("SX6",.T.))
	SX6->X6_FIL := xFilial("SX6")
	SX6->X6_DESCRIC := cDesc
	SX6->X6_VAR := cPar
	SX6->X6_TIPO := "N"
	SX6->X6_CONTEUD := "10"
	SX6->X6_DSCSPA := ""
SX6->X6_DSCENG := ""
	SX6->(MsUnlock())
	cTexto += 'Foi criado do parâmetro "MV_PLVLMPA" ' + CHR(13) + CHR(10)
Endif
 

Return(cTexto)