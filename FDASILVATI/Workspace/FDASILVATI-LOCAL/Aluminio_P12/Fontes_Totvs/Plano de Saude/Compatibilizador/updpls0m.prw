#include "PROTHEUS.CH"  
#INCLUDE "UPDGHPAD.CH"
#define CRLF CHR(13)+CHR(10)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UPDPLS0M  ³ Autor ³ MICROSIGA             ³ Data ³ 26/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza dicionario de dados para a DMED 2011              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Planos de Saude                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDPLS0M()
Local aSays       := {}
Local aButtons 	  := {}
Local nOpca       := 0
Local aRecnoSM0   := {}     
Local lOpen       := .F. 
Private cRef      := "Atualização Base Dados - DMED"  
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS0M"
Private cFNC      := "00000020514/2012 - TFOJXF"
Private oMainWnd         
Private cAlias    := ''
Private nModulo	  :=0

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil 
__lPyme     :=.F.
	
Set Dele On
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta texto para janela de processamento                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários de dados,")
	aadd(aSays,"banco de dados e demais ajustes referentes ao chamado abaixo:")
	aadd(aSays,"   FNC: " + cFnc)
	aadd(aSays,"   Referência: " + cRef)
	aadd(aSays,"ATENÇÃO!!! Esta rotina deve ser utilizada em modo exclusivo !") 
	aadd(aSays,"Faça um backup dos dicionários e da Base de Dados antes")
	aadd(aSays,"da atualização para eventuais falhas de atualização !")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta botoes para janela de processamento                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe janela de processamento                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FormBatch( cCadastro, aSays, aButtons,, 250, 500 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa calculo                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  nOpca == 1
		If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1
	        Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)
	    Endif
	Endif
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Microsiga             ³ Data ³ 23.11.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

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
		cTexto += STR0025 + aRecnoSM0[nI][2]//"Grupo Empresa: "
		
		ProcRegua(8)

				IncProc("Atualizando dicionário de parâmetros...")
				ProcessMessage()
	   			cTexto += PlsAtuSX6()

				IncProc("Atualizando dicionário de tabelas...")
				ProcessMessage()
				cTexto += PlsAtuSX2()

				IncProc("Atualizando dicionário de perguntas...")
				ProcessMessage()
				cTexto += PlsAtuSX1()

				IncProc("Atualizando dicionário de campos...")
				ProcessMessage()
				cTexto += PlsAtuSX3()

				IncProc("Atualizando dicionário de indices...")
				ProcessMessage()
				cTexto += PlsAtuSIX()
				
				IncProc("Atualizando help de campos...")
				ProcessMessage()
				cTexto += PlsAtuHlp()		
	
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
	Aviso( "Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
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
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
	   SIZE 330,95 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	   //SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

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
±±³Fun‡ao    ³PLSAtuSX1 ³ Autor ³ Microsiga             ³ Data ³ 26/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX1()
Local cTexto := "SX1 - Dicionário de Perguntas: PLSM260" + CHR(13) + CHR(10)
Local aRegs  := {}

aAdd(aRegs,{"PLSM260","01","Ano referencia ?    ","","","mv_ch1","N", 4,0,0,"G","","mv_par01",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","02","Ano calendario ?    ","","","mv_ch2","N", 4,0,0,"G","","mv_par02",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","03","Decl. retificadora ?","","","mv_ch3","N", 1,0,0,"C","","mv_par03","N=Original"      ,"","","","","S=Retificadora","","","","","","","","","","","","","","","","","","","","","","","@!"})
aAdd(aRegs,{"PLSM260","04","Num. do recibo ?    ","","","mv_ch4","C",12,0,0,"G","","mv_par04",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","@R 999999999999"})
aAdd(aRegs,{"PLSM260","05","CPF responsável ?   ","","","mv_ch5","C",11,0,0,"G","","mv_par05",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","@R 999.999.999-99"})
aAdd(aRegs,{"PLSM260","06","Nome responsavel ?  ","","","mv_ch6","C",60,0,0,"G","","mv_par06",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","@!"})
aAdd(aRegs,{"PLSM260","07","DDD responsavel ?   ","","","mv_ch7","N", 2,0,0,"G","","mv_par07",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","08","Fone responsavel ?  ","","","mv_ch8","N",10,0,0,"G","","mv_par08",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","09","Ramal responsavel ? ","","","mv_ch9","N", 6,0,0,"G","","mv_par09",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","10","Fax responsavel ?   ","","","mv_cha","N",10,0,0,"G","","mv_par10",""                ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","11","Email responsavel ? ","","","mv_chb","C",50,0,0,"G","","mv_par11",""			      ,"","","","",""			    ,"","","","","","","","","","","","","","","","","","","","","","","@!"})
aAdd(aRegs,{"PLSM260","12","CPF declarante ?    ","","","mv_chc","C",11,0,0,"G","","mv_par12",""			      ,"","","","",""				,"","","","",""	,"","","","","","","","","","","","","","","","","","@R 999.999.999-99"})
aAdd(aRegs,{"PLSM260","13","Decl. especial ?    ","","","mv_chd","N", 1,0,0,"C","","mv_par13","S=Decl. especial","","","","","N=Nao especial"	,"","","","",""	,"","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","14","Data do evento ?    ","","","mv_che","D", 8,0,0,"G","","mv_par14","Sim"		      ,"","","","",""			    ,"","","","",""	,"","","","","","","","","","","","","","","","","","@D"})
aAdd(aRegs,{"PLSM260","15","Diretorio do arquivo","","","mv_chf","C",60,0,0,"G","","mv_par15","Sim"		      ,"","","","",""			    ,"","","","",""	,"","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","16","Considerar ?        ","","","mv_chg","N", 1,0,0,"C","","mv_par16","Folha Pagto"	  ,"","","","","Financeiro"	    ,"","","","","Ambos","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","17","Tipo de declarante? ","","","mv_chh","N", 1,0,0,"C","","mv_par17","1=Prest. Serviço" ,"","","","","2=Operadora"  ,"","","","","3-Prest. e Operadora"	,"","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","18","Tipo processamento ?","","","mv_chi","N", 1,0,0,"C","","mv_par18","Processa Dmed"    ,"","","","","Gera arquivo" ,"","","","","Reprocessa DMED","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{"PLSM260","19","Identif. estrutura ?","","","mv_chj","C", 6,0,0,"C","","mv_par19","L1101M"           ,"","","","","R2609P" ,"","","","","","","","","","","","","","","","","","","","","","",""})

PlsVldPerg(aRegs)

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsAtuSX6 ³ Autor ³ TOTVS S/A      ³ Data  ³ 04/03/2001     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX6                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->(DbSetOrder(1))

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM001",; // Var
	"C",; // Tipo
	"Indica quais tipos de títulos o sistema deve consi",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"derar para somatória do valor financeiro. Sem parâ",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"metro considera o tipo 'VL' (E5_TIPODOC)",; // Desc2 Portugues	 
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"VL",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM002",; // Var
	"C",; // Tipo
	"Indica motivos de baixa de títulos a receber que  ",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"não serão considerados no valor financeiro. Sem o ",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"parâmetro considera o motivo DAC - E5_MOTBX",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"DAC",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM003",; // Var
	"C",; // Tipo
	"Indica códigos de lançamentos de cobrança que não",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"serão considerados na composição do custo BM1_CODTIP.",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM004",; // Var
	"C",; // Tipo
	"Indica códigos de eventos de lançamentos da cobrança",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"que não serão considerados na composição do custo BM1_CODEVE",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM005",; // Var
	"C",; // Tipo
	"Indica a rotina de reembolso utilizada pelo cliente pa",;// Desc Portugues	
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"ra geração da DMED. 1=Novo reembolso(PLSA001); 2=Antigo Reemb.(PLSA987).",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"1",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM006",; // Var
	"C",; // Tipo
	"Verbas da gestão de pessoal que não deverão ser conside",;// Desc Portugues
	"",;// Desc Espanhol
	"",;// Desc Ingles
	"radas para geração da DMED.",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

aAdd(aSX6,{xFilial("SX6"),; // Filial
	"MV_PLDM007",; // Var
	"C",; // Tipo
	"Altera período da folha, quando não informado considera",;// Desc Portugues
	"",;// Desc Espanhol
	"",;// Desc Ingles
	" o período padrão, exemplo: 201002;201101",; // Desc1 Portugues
	"",; // Desc1 Espanhol
	"",; // Desc1 Ingles
	"",; // Desc2 Portugues
	"",; // Desc2 Espanhol
	"",; // Desc2 Ingles
	"",; // Conteudo Portugues
	"",; // Conteudo Espanhol
	"",; // Conteudo Ingles
	"S" }) // Proprietario

	dbSetOrder(1)
	For i:= 1 To Len(aSX6)
		If !Empty(aSX6[i][2])
			lSX6 := .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf

			If !MsSeek(aSX6[i,1]+aSX6[i,2])
				RecLock("SX6",.T.)
			Else
				RecLock("SX6",.F.)
			EndIf
			cTexto += aSX6[i,2] + CHR(13) + CHR(10)
			
			For j:=1 To Len(aSX6[i])
				If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	Next i

	If lSX6
		cTexto := CHR(13) + CHR(10) + 'SX6 - Foram criados/atualizados os parametros: ' + CHR(13) + CHR(10) + cTexto
	EndIf

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX3³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX3()
Local aArea   := GetArea()
Local i       := 0
Local j       := 0
Local aRegs   := {}
Local cTexto  := ''
Local lInclui := .F.
Local cOrdem  := "01"

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_FILIAL",; // X3_CAMPO
			"C",; // X3_TIPO
			02,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Filial",; // X3_TITULO
			"Filial",; // X3_TITSPA
			"Filial",; // X3_TITENG
			"Filial do sistema",; // X3_DESCRIC
			"Filial do sistema",; // X3_DESCSPA
			"Filial do sistema",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€€",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"033",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CODINT",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Operadora",; // X3_TITULO
			"Operadora",; // X3_TITSPA
			"Operadora",; // X3_TITENG
			"Operadora padrão",; // X3_DESCRIC
			"Operadora padrão",; // X3_DESCSPA
			"Operadora padrão",; // X3_DESCENG
			"@R !.!!!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CODEMP",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cód. Empresa",; // X3_TITULO
			"Cód. Empresa",; // X3_TITSPA
			"Cód. Empresa",; // X3_TITENG
			"Código Empresa",; // X3_DESCRIC
			"Código Empresa",; // X3_DESCSPA
			"Código Empresa",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_MATRIC",; // X3_CAMPO
			"C",; // X3_TIPO
			06,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Matrícula",; // X3_TITULO
			"Matrícula",; // X3_TITSPA
			"Matrícula",; // X3_TITENG
			"Matrícula do usuário",; // X3_DESCRIC
			"Matrícula do usuário",; // X3_DESCSPA
			"Matrícula do usuário",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_TIPREG",; // X3_CAMPO
			"C",; // X3_TIPO
			02,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Tp. Registro",; // X3_TITULO
			"Tp. Registro",; // X3_TITSPA
			"Tp. Registro",; // X3_TITENG
			"Tipo do Registro",; // X3_DESCRIC
			"Tipo do Registro",; // X3_DESCSPA
			"Tipo do Registro",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_DIGITO",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Dígito",; // X3_TITULO
			"Dígito",; // X3_TITSPA
			"Dígito",; // X3_TITENG
			"Dígito verificador",; // X3_DESCRIC
			"Dígito verificador",; // X3_DESCSPA
			"Dígito verificador",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_NOMUSR",; // X3_CAMPO
			"C",; // X3_TIPO
			50,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Nome Usuário",; // X3_TITULO
			"Nome Usuário",; // X3_TITSPA
			"Nome Usuário",; // X3_TITENG
			"Nome do Usuário",; // X3_DESCRIC
			"Nome do Usuário",; // X3_DESCSPA
			"Nome do Usuário",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_RELDEP",; // X3_CAMPO
			"C",; // X3_TIPO
			02,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Rel. Dep.",; // X3_TITULO
			"Rel. Dep.",; // X3_TITSPA
			"Rel. Dep.",; // X3_TITENG
			"Rel. Dependência",; // X3_DESCRIC
			"Rel. Dependência",; // X3_DESCSPA
			"Rel. Dependência",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_DATNAS",; // X3_CAMPO
			"D",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Dt. Nasc.",; // X3_TITULO
			"Dt. Nasc.",; // X3_TITSPA
			"Dt. Nasc.",; // X3_TITENG
			"Data Nascimento",; // X3_DESCRIC
			"Data Nascimento",; // X3_DESCSPA
			"Data Nascimento",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CPFTIT",; // X3_CAMPO
			"C",; // X3_TIPO
			11,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"CPF usuário",; // X3_TITULO
			"CPF usuário",; // X3_TITSPA
			"CPF usuário",; // X3_TITENG
			"CPF do usuário",; // X3_DESCRIC
			"CPF do usuário",; // X3_DESCSPA
			"CPF do usuário",; // X3_DESCENG
			"@R 999.999.999-99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CPFDEP",; // X3_CAMPO
			"C",; // X3_TIPO
			11,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"CPF Depend",; // X3_TITULO
			"CPF Depend",; // X3_TITSPA
			"CPF Depend",; // X3_TITENG
			"CPF do Dependente",; // X3_DESCRIC
			"CPF do Dependente",; // X3_DESCSPA
			"CPF do Dependente",; // X3_DESCENG
			"@R 999.999.999-99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CODCLI",; // X3_CAMPO
			"C",; // X3_TIPO
			06,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Cód. Cliente",; // X3_TITULO
			"Cód. Cliente",; // X3_TITSPA
			"Cód. Cliente",; // X3_TITENG
			"Código do Cliente",; // X3_DESCRIC
			"Código do Cliente",; // X3_DESCSPA
			"Código do Cliente",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"SA1",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_LOJCLI",; // X3_CAMPO
			"C",; // X3_TIPO
			02,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Loja Cliente",; // X3_TITULO
			"Loja Cliente",; // X3_TITSPA
			"Loja Cliente",; // X3_TITENG
			"Código da Loja Cliente",; // X3_DESCRIC
			"Código da Loja Cliente",; // X3_DESCSPA
			"Código da Loja Cliente",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_VLRFIN",; // X3_CAMPO
			"N",; // X3_TIPO
			16,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"Vlr.Mov.Fin.",; // X3_TITULO
			"Vlr.Mov.Fin.",; // X3_TITSPA
			"Vlr.Mov.Fin.",; // X3_TITENG
			"Vlr.Movimento Financeiro",; // X3_DESCRIC
			"Vlr.Movimento Financeiro",; // X3_DESCSPA
			"Vlr.Movimento Financeiro",; // X3_DESCENG
			"@E 9,999,999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_VLRGPE",; // X3_CAMPO
			"N",; // X3_TIPO
			16,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"Vlr.Mov.GPE",; // X3_TITULO
			"Vlr.Mov.GPE",; // X3_TITSPA
			"Vlr.Mov.GPE",; // X3_TITENG
			"Vlr.Movimento GPE",; // X3_DESCRIC
			"Vlr.Movimento GPE",; // X3_DESCSPA
			"Vlr.Movimento GPE",; // X3_DESCENG
			"@E 9,999,999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_VLRCUS",; // X3_CAMPO
			"N",; // X3_TIPO
			16,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"Vlr.Cus.Pres",; // X3_TITULO
			"Vlr.Cus.Pres",; // X3_TITSPA
			"Vlr.Cus.Pres",; // X3_TITENG
			"Vlr.Custo Prestador",; // X3_DESCRIC
			"Vlr.Custo Prestador",; // X3_DESCSPA
			"Vlr.Custo Prestador",; // X3_DESCENG
			"@E 9,999,999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_VLRREE",; // X3_CAMPO
			"N",; // X3_TIPO
			16,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"Vlr. reembolso",; // X3_TITULO
			"Vlr. reembolso",; // X3_TITSPA
			"Vlr. reembolso",; // X3_TITENG
			"Vlr. reembolso ao usuário",; // X3_DESCRIC
			"Vlr. reembolso ao usuário",; // X3_DESCSPA
			"Vlr. reembolso ao usuário",; // X3_DESCENG
			"@E 9,999,999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_TPRDA",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Tp Pes.Pres",; // X3_TITULO
			"Tp Pes.Pres",; // X3_TITSPA
			"Tp Pes.Pres",; // X3_TITENG
			"Tipo Pessoa Prest.",; // X3_DESCRIC
			"Tipo Pessoa Prest.",; // X3_DESCSPA
			"Tipo Pessoa Prest.",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('12')",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Fisico;2=Juridico",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_CPFRDA",; // X3_CAMPO
			"C",; // X3_TIPO
			14,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"CPF/CNPJ",; // X3_TITULO
			"CPF/CNPJ",; // X3_TITSPA
			"CPF/CNPJ",; // X3_TITENG
			"CPF/CNPJ prestador",; // X3_DESCRIC
			"CPF/CNPJ prestador",; // X3_DESCSPA
			"CPF/CNPJ prestador",; // X3_DESCENG
			"",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_NOMRDA",; // X3_CAMPO
			"C",; // X3_TIPO
			40,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Nome prest.",; // X3_TITULO
			"Nome prest.",; // X3_TITSPA
			"Nome prest.",; // X3_TITENG
			"Nome prestador",; // X3_DESCRIC
			"Nome prestador",; // X3_DESCSPA
			"Nome prestador",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_IDEREG",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Ide. registro",; // X3_TITULO
			"Ide. registro",; // X3_TITSPA
			"Ide. registro",; // X3_TITENG
			"Identificador do registro",; // X3_DESCRIC
			"Identificador do registro",; // X3_DESCSPA
			"Identificador do registro",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('1234')",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=TOP;2=RTOP;3=DTOP;4=RDTOP",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_ANODCL",; // X3_CAMPO
			"C",; // X3_TIPO
			04,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Ano declarado",; // X3_TITULO
			"Ano declarado",; // X3_TITSPA
			"Ano declarado",; // X3_TITENG
			"Ano declarado para DMED",; // X3_DESCRIC
			"Ano declarado para DMED",; // X3_DESCSPA
			"Ano declarado para DMED",; // X3_DESCENG
			"@E 9999",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_STATUS",; // X3_CAMPO
			"C",; // X3_TIPO
			01,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Status",; // X3_TITULO
			"Status",; // X3_TITSPA
			"Status",; // X3_TITENG
			"Status do registro",; // X3_DESCRIC
			"Status do registro",; // X3_DESCSPA
			"Status do registro",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('12')",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"'1'",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"V",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"€",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Digitado;2=Enviado",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_VLRANT",; // X3_CAMPO
			"N",; // X3_TIPO
			17,; // X3_TAMANHO
			02,; // X3_DECIMAL
			"Vlr.Reemb.Ant.",; // X3_TITULO
			"Vlr.Reemb.Ant.",; // X3_TITSPA
			"Vlr.Reemb.Ant.",; // X3_TITENG
			"Vlr.Reembolso ano anterior",; // X3_DESCRIC
			"Vlr.Reembolso ano anterior",; // X3_DESCSPA
			"Vlr.Reembolso ano anterior",; // X3_DESCENG
			"@E 999,999,999.99",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"S",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cOrdem := Soma1(cOrdem)

AADD(aRegs,{"B5A",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B5A_MATVID",; // X3_CAMPO
			"C",; // X3_TIPO
			08,; // X3_TAMANHO
			00,; // X3_DECIMAL
			"Matríc Vid",; // X3_TITULO
			"Matríc Vid",; // X3_TITSPA
			"Matríc Vid",; // X3_TITENG
			"Matrícula Vida",; // X3_DESCRIC
			"Matrícula Vida",; // X3_DESCSPA
			"Matrícula Vida",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO
			"",; // X3_RELACAO
			"BYFPLS",; // X3_F3
			01,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"",; // X3_PYME
			"",; // X3_CONDSQL
			"",; // X3_CHKSQL
			"N",; // X3_IDXSRV
			"N",; // X3_ORTOGRA
			"N",; // X3_IDXFLD
			"",; // 42 - X3_TELA
			"N",; // X3_
			"N",; // X3_
			"N"}) // X3_
cTexto := "SX3 - criado os campos para a tabela B5A " + CRLF

cOrdem := '01'
SX3->(dbSetOrder(1))//X3_ARQUIVO+X3_ORDEM
SX3->(MsSeek("SE5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE5"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Soma1(cOrdem)

	AADD(aRegs,{"SE5",; // 1 - X3_ARQUIVO
				cOrdem,; // X3_ORDEM
				"E5_FLDMED",; // X3_CAMPO
				"C",; // X3_TIPO
				01,; // X3_TAMANHO
				00,; // X3_DECIMAL
				"St. DMED",; // X3_TITULO
				"St. DMED",; // X3_TITSPA
				"St. DMED",; // X3_TITENG
				"Status do registro",; // X3_DESCRIC
				"Status do registro",; // X3_DESCSPA
				"Status do registro",; // X3_DESCENG
				"@!",; // X3_PICTURE
				"Pertence('S')",; // X3_VALID
				"€€€€€€€€€€€€€€ ",; // X3_USADO
				"'1'",; // X3_RELACAO
				"",; // X3_F3
				01,; // X3_NIVEL
				"€€",; // X3_RESERV
				"",; // X3_CHECK
				"",; // X3_TRIGGER
				"S",; // X3_PROPRI
				"N",; // X3_BROWSE
				"V",; // X3_VISUAL
				"R",; // X3_CONTEXT
				"",; // X3_OBRIGAT
				"",; // X3_VLDUSER
				"S=Processado",; // X3_CBOX
				"",; // X3_CBOXSPA
				"",; // X3_CBOXENG
				"",; // X3_PICTVAR
				"",; // X3_WHEN
				"",; // X3_INIBRW
				"",; // X3_GRPSXG
				"",; // X3_FOLDER
				"",; // X3_PYME
				"",; // X3_CONDSQL
				"",; // X3_CHKSQL
				"N",; // X3_IDXSRV
				"N",; // X3_ORTOGRA
				"N",; // X3_IDXFLD
				"",; // 42 - X3_TELA
				"N",; // X3_
				"N",; // X3_
				"N"}) // X3_
	cTexto += "SX3 - criado o campo para a tabela SE5 " + CRLF
Endif
	
cOrdem := '01'
SX3->(dbSetOrder(1))//X3_ARQUIVO+X3_ORDEM
SX3->(MsSeek("BM1"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BM1"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Soma1(cOrdem)

	AADD(aRegs,{"BM1",; // 1 - X3_ARQUIVO
				cOrdem,; // X3_ORDEM
				"BM1_FLDMED",; // X3_CAMPO
				"C",; // X3_TIPO
				01,; // X3_TAMANHO
				00,; // X3_DECIMAL
				"St. DMED",; // X3_TITULO
				"St. DMED",; // X3_TITSPA
				"St. DMED",; // X3_TITENG
				"Status do registro",; // X3_DESCRIC
				"Status do registro",; // X3_DESCSPA
				"Status do registro",; // X3_DESCENG
				"@!",; // X3_PICTURE
				"Pertence('S')",; // X3_VALID
				"€€€€€€€€€€€€€€ ",; // X3_USADO
				"'1'",; // X3_RELACAO
				"",; // X3_F3
				01,; // X3_NIVEL
				"€€",; // X3_RESERV
				"",; // X3_CHECK
				"",; // X3_TRIGGER
				"S",; // X3_PROPRI
				"N",; // X3_BROWSE
				"V",; // X3_VISUAL
				"R",; // X3_CONTEXT
				"",; // X3_OBRIGAT
				"",; // X3_VLDUSER
				"S=Processado",; // X3_CBOX
				"",; // X3_CBOXSPA
				"",; // X3_CBOXENG
				"",; // X3_PICTVAR
				"",; // X3_WHEN
				"",; // X3_INIBRW
				"",; // X3_GRPSXG
				"",; // X3_FOLDER
				"",; // X3_PYME
				"",; // X3_CONDSQL
				"",; // X3_CHKSQL
				"N",; // X3_IDXSRV
				"N",; // X3_ORTOGRA
				"N",; // X3_IDXFLD
				"",; // 42 - X3_TELA
				"N",; // X3_
				"N",; // X3_
				"N"}) // X3_
	cTexto += "SX3 - criado o campo para a tabela BM1 " + CRLF
Endif
	
cOrdem := '01'
SX3->(dbSetOrder(1))//X3_ARQUIVO+X3_ORDEM
SX3->(MsSeek("BMN"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMN"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Soma1(cOrdem)
	
	AADD(aRegs,{"BMN",; // 1 - X3_ARQUIVO
				cOrdem,; // X3_ORDEM
				"BMN_FLDMED",; // X3_CAMPO
				"C",; // X3_TIPO
				01,; // X3_TAMANHO
				00,; // X3_DECIMAL
				"St. DMED",; // X3_TITULO
				"St. DMED",; // X3_TITSPA
				"St. DMED",; // X3_TITENG
				"Status do registro",; // X3_DESCRIC
				"Status do registro",; // X3_DESCSPA
				"Status do registro",; // X3_DESCENG
				"@!",; // X3_PICTURE
				"Pertence('S')",; // X3_VALID
				"€€€€€€€€€€€€€€ ",; // X3_USADO
				"'1'",; // X3_RELACAO
				"",; // X3_F3
				01,; // X3_NIVEL
				"€€",; // X3_RESERV
				"",; // X3_CHECK
				"",; // X3_TRIGGER
				"S",; // X3_PROPRI
				"N",; // X3_BROWSE
				"V",; // X3_VISUAL
				"R",; // X3_CONTEXT
				"",; // X3_OBRIGAT
				"",; // X3_VLDUSER
				"S=Processado",; // X3_CBOX
				"",; // X3_CBOXSPA
				"",; // X3_CBOXENG
				"",; // X3_PICTVAR
				"",; // X3_WHEN
				"",; // X3_INIBRW
				"",; // X3_GRPSXG
				"",; // X3_FOLDER
				"",; // X3_PYME
				"",; // X3_CONDSQL
				"",; // X3_CHKSQL
				"N",; // X3_IDXSRV
				"N",; // X3_ORTOGRA
				"N",; // X3_IDXFLD
				"",; // 42 - X3_TELA
				"N",; // X3_
				"N",; // X3_
				"N"}) // X3_
	cTexto += "SX3 - criado o campo para a tabela BMN " + CRLF
Endif	

cOrdem := '01'
SX3->(dbSetOrder(1))//X3_ARQUIVO+X3_ORDEM
SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Soma1(cOrdem)

	AADD(aRegs,{"B44",; // 1 - X3_ARQUIVO
				cOrdem,; // X3_ORDEM
				"B44_FLDMED",; // X3_CAMPO
				"C",; // X3_TIPO
				01,; // X3_TAMANHO
				00,; // X3_DECIMAL
				"St DMED",; // X3_TITULO
				"St DMED",; // X3_TITSPA
				"St DMED",; // X3_TITENG
				"Status do registro",; // X3_DESCRIC
				"Status do registro",; // X3_DESCSPA
				"Status do registro",; // X3_DESCENG
				"@!",; // X3_PICTURE
				"Pertence('S')",; // X3_VALID
				"€€€€€€€€€€€€€€ ",; // X3_USADO
				"'1'",; // X3_RELACAO
				"",; // X3_F3
				01,; // X3_NIVEL
				"€€",; // X3_RESERV
				"",; // X3_CHECK
				"",; // X3_TRIGGER
				"S",; // X3_PROPRI
				"N",; // X3_BROWSE
				"V",; // X3_VISUAL
				"R",; // X3_CONTEXT
				"",; // X3_OBRIGAT
				"",; // X3_VLDUSER
				"S=Processado",; // X3_CBOX
				"",; // X3_CBOXSPA
				"",; // X3_CBOXENG
				"",; // X3_PICTVAR
				"",; // X3_WHEN
				"",; // X3_INIBR
				"",; // X3_GRPSXG
				"",; // X3_FOLDER
				"",; // X3_PYME
				"",; // X3_CONDSQL
				"",; // X3_CHKSQL
				"N",; // X3_IDXSRV
				"N",; // X3_ORTOGRA
				"N",; // X3_IDXFLD
				"",; // 42 - X3_TELA
				"N",; // X3_
				"N",; // X3_
				"N"}) // X3_
	cTexto += "SX3 - criado o campo para a tabela B44 " + CRLF
Endif
	
cOrdem := '01'
SX3->(dbSetOrder(1))//X3_ARQUIVO+X3_ORDEM
SX3->(MsSeek("BKD"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BKD"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Soma1(cOrdem)

	AADD(aRegs,{"BKD",; // 1 - X3_ARQUIVO
				cOrdem,; // X3_ORDEM
				"BKD_FLDMED",; // X3_CAMPO
				"C",; // X3_TIPO
				01,; // X3_TAMANHO
				00,; // X3_DECIMAL
				"St DMED",; // X3_TITULO
				"St DMED",; // X3_TITSPA
				"St DMED",; // X3_TITENG
				"Status do registro",; // X3_DESCRIC
				"Status do registro",; // X3_DESCSPA
				"Status do registro",; // X3_DESCENG
				"@!",; // X3_PICTURE
				"Pertence('S')",; // X3_VALID
				"€€€€€€€€€€€€€€ ",; // X3_USADO
				"'1'",; // X3_RELACAO
				"",; // X3_F3
				01,; // X3_NIVEL
				"€€",; // X3_RESERV
				"",; // X3_CHECK
				"",; // X3_TRIGGER
				"S",; // X3_PROPRI
				"N",; // X3_BROWSE
				"V",; // X3_VISUAL
				"R",; // X3_CONTEXT
				"",; // X3_OBRIGAT
				"",; // X3_VLDUSER
				"S=Processado",; // X3_CBOX
				"",; // X3_CBOXSPA
				"",; // X3_CBOXENG
				"",; // X3_PICTVAR
				"",; // X3_WHEN
				"",; // X3_INIBRW
				"",; // X3_GRPSXG
				"",; // X3_FOLDER
				"",; // X3_PYME
				"",; // X3_CONDSQL
				"",; // X3_CHKSQL
				"N",; // X3_IDXSRV
				"N",; // X3_ORTOGRA
				"N",; // X3_IDXFLD
				"",; // 42 - X3_TELA
				"N",; // X3_
				"N",; // X3_
				"N"}) // X3_
	cTexto += "SX3 - criado o campo para a tabela BKD " + CRLF
Endif

SX3->(dbSetOrder(1))
For i := 1 To Len(aRegs)
	
	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf
	
	SX3->(dbSetOrder(2))
	lInclui := !SX3->(DbSeek(aRegs[i, 3]))
	
	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")
	
	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		EndIf
	Next
	MsUnlock()
Next i

RestArea(aArea)

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PlsAtuSX2³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

	aAdd(aSX2,{	"B5A",;								// Chave
				cPath,;								// Path
				"B5A"+Substr(RetSqlName("BA1"),4),;// Arquivo
				"DMED",;	// Nome
				"",;								// Nome Espanhol
				"",;								// nome ingles
				"",;								// Rotina
				"C",;								// Modo
				0,;									// Delet
				"",;								// TTS
				"",;								// Unico
				"N"})								// PYME
	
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
		IncProc("Atualizando Dicionário de Dados...("+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "SX2 - criada a tabela B5A" + CHR(13) + CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuSIX ºAutor  ³Microsiga           º Data ³  04/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao dos indices no dicionario de dados do Protheus - SIXº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAPLS                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

aAdd(aSIX,{	"B5A",; //INDICE
      '1',; //ORDEM
      'B5A_FILIAL + B5A_ANODCL + B5A_CPFTIT + B5A_IDEREG + B5A_CPFDEP + DTOS(B5A_DATNAS)',; //CHAVE
      'Ano+CPF Titular+Ident.Registro+CPF Dependente+Dt.Nascimento',; //DESCRICAO
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      'S'}) //SHOWPESQ

aAdd(aSIX,{	"B5A",; //INDICE
      '2',; //ORDEM
      'B5A_FILIAL + B5A_ANODCL + B5A_IDEREG + B5A_CPFDEP + B5A_TPRDA + B5A_CPFRDA',; //CHAVE
      'Ano+Ident.Registro+CPF Dependente+Tp.Prest+CPF Prestador',; //DESCRICAO
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      'S'}) //SHOWPESQ

aAdd(aSIX,{	"B5A",; //INDICE
      '3',; //ORDEM
      'B5A_FILIAL + B5A_ANODCL + B5A_IDEREG + B5A_CODINT + B5A_CODEMP + B5A_MATRIC + B5A_TIPREG + B5A_DIGITO + B5A_TPRDA + B5A_CPFRDA',; //CHAVE
      'Ano+Ident.Registro+Matricula+CPF Prestador',; //DESCRICAO
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      'S'}) //SHOWPESQ

aAdd(aSIX,{	"SE5",; //INDICE
      'I',; //ORDEM
      'E5_FILIAL + E5_CLIFOR + E5_LOJA + DTOS(E5_DATA) + E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_SEQ',; //CHAVE
      'Cli/For+Loja+Data+Pref+Num+Parc+Tipo+Seq',; //DESCRICAO
      '',; //DESCSPA
      '',; //DESCENG
      'S',; //PROPRI
      '',; //F3
      '',; //NICKNAME
      'S'}) //SHOWPESQ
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
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+CHR(13)+CHR(10)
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
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "SIX - criado índices no arquivo B5A"+CHR(13)+CHR(10)
	cTexto += "SIX - criado índice no arquivo SE5"+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAPLS                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local cTexto := ''

PutSx1Help("P.PLSM26001.",{"Ano em que está sendo informado a Dmed  "}, {},{})
PutSx1Help("P.PLSM26002.",{"Ano que será considerado para apuração  ",;
						   "dos valores, normalmente o ano anterior ",;
						   "ao ano de referência"}, {},{})
PutSx1Help("P.PLSM26003.",{"Indica se a declaração a ser gerada será",;
                           "Retificadora ( S ) ou original ( N )."}, {},{})
PutSx1Help("P.PLSM26004.",{"Número de recibo da declaração."}, {},{})
PutSx1Help("P.PLSM26005.",{"CPF do responsável pela emissão da decla",;
						    "ração."}, {},{})
PutSx1Help("P.PLSM26006.",{"Nome do responsável pela emissão da de  ",;
						   "claração."}, {},{})
PutSx1Help("P.PLSM26007.",{"Código de área do telefone do responsá  ",;
						   "vel pela declaração."}, {},{})
PutSx1Help("P.PLSM26008.",{"Número do telefone do responsável pela  ",;
						   "declaração. "}, {},{})
PutSx1Help("P.PLSM26009.",{"Número do ramal do responsável pela de  ",;
						   "claração."}, {},{})
PutSx1Help("P.PLSM26010.",{"Número do fax do responsável pela decla ",;
						   "ração."}, {},{})
PutSx1Help("P.PLSM26011.",{"E-mail do responsável pela declaração."}, {},{})
PutSx1Help("P.PLSM26012.",{"CPF do responsável perante o CNPJ decla ",;
						   "rante."}, {},{})
PutSx1Help("P.PLSM26013.",{"Situação da declaração ( S - situação es",;
							"pecial, N - não é especial )"}, {},{})
PutSx1Help("P.PLSM26014.",{"Data em que está sendo informada a decla",;
							"ração."}, {},{})
PutSx1Help("P.PLSM26015.",{"Caminho completo de onde deverá ser cria",;
							"do o arquivo Dmed."}, {},{})
PutSx1Help("P.PLSM26016.",{"Indica o que a rotina deverá considerar:",;
							"somente a folha de pagamento,somente o ",;
							"financeiro, ou ambos."}, {},{})
PutSx1Help("P.PLSM26017.",{"Indica se o declarante é ( 1 ) Prestador ",;
							"de serviço, ( 2 ) Operadora de saúde ou ",;
							"( 3 ) Ambos."}, {},{})
PutSx1Help("P.PLSM26018.",{"Indica se a rotina deverá (1) gravar as",;
							"informações da Dmed ou (2) gerar o arqui",;
							"vo texto para transferência ou (3) regra",;
							"var as informações da Dmed."}, {},{})
PutSx1Help("P.PLSM26019.",{"Identifica o tipo de estrutura a ser en-",;
							"viado no arquivo."}, {},{},.T.)

cTexto := 'Atualizacao dos helps das perguntas' + CRLF

PutHelp("PB5A_CODINT",{"Operadora do usuário"}, {},{},.T.)
PutHelp("PB5A_CODEMP",{"Código da empresa que o beneficiário es",;
						"tá cadastrado"}, {},{},.T.)
PutHelp("PB5A_MATRIC",{"Matrícula da família do beneficiário"}, {},{},.T.)
PutHelp("PB5A_TIPREG",{"Tipo de registro do beneficiário"}, {},{},.T.)
PutHelp("PB5A_DIGITO",{"Dígito verificador da matr´ciula"}, {},{},.T.)
PutHelp("PB5A_NOMUSR",{"Nome do beneficiário"}, {},{},.T.)
PutHelp("PB5A_RELDEP",{"Relação de dependência do beneficiário",;
						"com o responsável financerio"}, {},{},.T.)
PutHelp("PB5A_DATNAS",{"Data de nascimento do beneficiário"}, {},{},.T.)
PutHelp("PB5A_CPFTIT",{"CPF do responsável financeiro"}, {},{},.T.)
PutHelp("PB5A_CPFDEP",{"CPF do dependente"}, {},{},.T.)
PutHelp("PB5A_CODCLI",{"Código de cliente do responsável fi",;
						"nanceiro"}, {},{},.T.)
PutHelp("PB5A_LOJCLI",{"Código da loja do cliente"}, {},{},.T.)
PutHelp("PB5A_VLRFIN",{"Valor de movimento financeiro"}, {},{},.T.)
PutHelp("PB5A_VLRGPE",{"Valor de movimento descontado em fo",;
						"lha ( GPE )"}, {},{},.T.)
PutHelp("PB5A_VLRCUS",{"Valor do custo prestador a ser declarado"}, {},{},.T.)
PutHelp("PB5A_VLRREE",{"Valor reembolsado ao dependente"}, {},{},.T.)
PutHelp("PB5A_TPRDA" ,{"Tipo do prestador de serviço (PF/PJ)"}, {},{},.T.)
PutHelp("PB5A_CPFRDA",{"CPF/CNPJ do prestador de serviço"}, {},{},.T.)
PutHelp("PB5A_NOMRDA",{"Nome do prestador de serviço"}, {},{},.T.)
PutHelp("PB5A_IDEREG",{"Identificador do tipo de registro",;
						"no arquivo da Dmed"}, {},{},.T.)
PutHelp("PB5A_ANODCL",{"Ano que está sendo declarado a Dmed"}, {},{},.T.)
PutHelp("PB5A_STATUS",{"Indica se o registro já foi ou não ",;
						" enviado pela Dmed."}, {},{},.T.)
PutHelp("PB5A_MATVID",{"Define se será enviado o CPF do resp ",;
						"fin ou do usuário titular e se será gra",;
						"vado a matrícula da vida na tabela DMED."}, {},{},.T.)
PutHelp("PB44_FLDMED",{"Se preenchido indica que este registro",;
						"foi processado pela Dmed"}, {},{},.T.)
PutHelp("PBKD_FLDMED",{"Se preenchido indica que este registro",;
						"foi processado pela Dmed"}, {},{},.T.)
PutHelp("PBM1_FLDMED",{"Se preenchido indica que este registro",;
						"foi processado pela Dmed"}, {},{},.T.)
PutHelp("PE5_FLDMED",{"Se preenchido indica que este registro",;
						"foi processado pela Dmed"}, {},{},.T.)

cTexto += 'Atualizacao dos helps de campos' + CRLF

Return cTexto