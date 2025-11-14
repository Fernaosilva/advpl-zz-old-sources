#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±                               
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9Z  ³ Autor ³ Timoteo Bega   	     ³ Data ³ 14/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao dos SX1 e SXB do PLS - FNC SCCXIT               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS17()
Local aSays       := {}
Local aButtons 	  := {}
Local nOpca       := 0
Local aRecnoSM0   := {}     
Local lOpen       := .F.   
Local lOkEmp      := .F.
Local I			  := 0
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private cCadastro := "Compatibilizador de Dicionários de dados"
Private cCompat   := "SIGAPLS - Plano de Saúde - UPDPLS17"
Private cBops     := "Relatório PLSR673"
Private cRef      := "Atualização de consultas padrões"
Private oMainWnd         
Private cAlias    := ''
Private nModulo   := 0

cArqEmp           := "SigaMat.Emp"
__cInterNet       := Nil 
__lPyme           := .F.
	
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSays,"Esta rotina irá efetuar a compatibilização da Consulta Padrão SXB.")
aAdd(aSays,"FNC: 00000021256/2010 - " + cBops)
aAdd(aSays,"Referência: " + cRef)
aAdd(aSays,"ATENÇÃO!!!")
aAdd(aSays,"Esta rotina deve ser utilizada em modo exclusivo !")
aAdd(aSays,"Faça um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas")
aAdd(aSays,"de atualização !")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aAdd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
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
		
		For I := 1 To Len(aRecnoSM0)
			If aRecnoSM0[I,1]
				lOkEmp := .T.
				Exit
			EndIf 
		Next I

		If lOkEmp
			Final("Processamento concluído com sucesso !")
		EndIf
		
	Endif
Endif
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Luciano Aparecido     ³ Data ³ 05.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)
Local cTexto := ''
Local cFile  := ""
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0
Local nI     := 0
Local nX     := 0
Local lSel   := .T.
Local aEmpresas:={}

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel := .F.
	For nI := 1 To Len(aRecnoSM0)
	  	If Ascan(aEmpresas,{ |x| x[2] == aRecnoSM0[nI,2]}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			If aRecnoSM0[nI][1]
				Aadd(aEmpresas,{aRecnoSM0[nI][1],aRecnoSM0[nI][2],aRecnoSM0[nI][3],aRecnoSM0[nI][4],aRecnoSM0[nI][5],aRecnoSM0[nI][6],aRecnoSM0[nI][7],aRecnoSM0[nI][8],aRecnoSM0[nI][9]})
			Endif	
		Endif	
	Next nI

	

	For nI := 1 To Len(aEmpresas)

		If !aEmpresas[nI,1]
			Loop
		EndIf 

		lSel := .T.
		SM0->(dbGoto(aEmpresas[nI,9]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cEmpant:=SM0->M0_CODIGO
		nModulo := 33 //SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: "+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10)
		ProcRegua(12)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SXB                                                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando dicionário de consultas padrões...")
		cTexto += PlsAtuSXB() 
	Next nX

	RpcClearEnv()

	If !( lOpen := MyOpenSm0Ex() )
		Return(.T.)            
	EndIf

	
	If lOpen

		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto

		If !lSel
			cTexto+="Não foram selecionadas nenhuma empresa para Atualização"
		EndIf

		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() } 
		oMemo:oFont := oFont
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
±±³Fun‡ao    ³PLSAtuSXB ³ Autor ³ Timoteo Bega          ³ Data ³ 15/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - Consulta Padr ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local cTexto  := ""
Local aSXB    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B89PLS                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SXB")
SXB->(DbSetOrder(1))
If SXB->( MsSeek("B89PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "B89PLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf



aAdd(aSXB,{	"B89PLS",;				// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"DB",;					// Coluna
			"Operadoras de Saude ",;// Desc PT
			"Operadoras de Salud ",;// Desc ES
			"Health operator     ",;// Desc EN
			"BA0",;					// Contem
			""})	  				// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"02",;					// Coluna
			"Nome da Operadora",;   // Desc PT
			"Nombre de operadora",; // Desc ES
			"Operator name",;		// Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"2",;					// Tipo
			"02",;					// Sequencia
			"01",;					// Coluna
			"Codigo da Operadora",;	// Desc PT
			"Codigo de operadora ",;// Desc ES
			"Operator code",;	    // Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Codigo da Operadora",;	// Desc PT
			"Codigo de operadora",;	// Desc ES
			"Operator code",;		// Desc EN
			'BA0->(BA0_CODIDE+"."+BA0_CODINT)',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"02",;					// Coluna
			"Nome da Operadora",;	// Desc PT
			"Nombre de operadora",;	// Desc ES
			"Operator name",;		// Desc EN
			'BA0_NOMINT',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"01",;					// Coluna
			"Codigo da Operadora",;	// Desc PT
			"Codigo de operadora",;	// Desc ES
			"Operator code",;		// Desc EN
			'BA0->(BA0_CODIDE+"."+BA0_CODINT)',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"B89PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"02",;					// Coluna
			"Nome da Operadora",;	// Desc PT
			"Nombre de operadora",;	// Desc ES
			"Operator name",;		// Desc EN
			'BA0_NOMINT',;			// Contem
			""})					// WContem 
aAdd(aSXB,{	"B89PLS",;				// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BA0->(BA0_CODIDE+BA0_CODINT)",;		// Contem
			""})					// WContem
cTexto += 'Foi criada a consulta B89PLS' + CHR(13) + CHR(10)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BA0PLS                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BA0PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BA0PLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf


aAdd(aSXB,{	"BA0PLS",;				// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"RE",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BAU",;					// Contem
			""})	  				// WContem
aAdd(aSXB,{	"BA0PLS",;				// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"",;   					// Desc PT
			"",; 					// Desc ES
			"",;					// Desc EN
			"PLSPESCRE(PLSINTPAD())",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BA0PLS",;				// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BAU_CODIGO",;		// Contem
			""})					// WContem
cTexto += 'Foi criada a consulta BA0PLS' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BC1PLS                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BC1PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BC1PLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf


aAdd(aSXB,{	"BC1PLS",;				// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"DB",;					// Coluna
			"PEGs",;				// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BCI",;					// Contem
			""})	  				// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Oper+Cd.Loc.Dig+Peg",; // Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"2",;					// Tipo
			"02",;					// Sequencia
			"04",;					// Coluna
			"Oper.+Cod.RDA",;		// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Operadora",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_CODOPE',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"02",;					// Coluna
			"Cd.Loc.Digit.",;		// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_CODLDP',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"03",;					// Coluna
			"Codigo Peg",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_CODPEG',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"04",;					// Coluna
			"Operadora RDA",;		// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_OPERDA',;			// Contem
			""})					// WContem 
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"05",;					// Coluna
			"Codigo RDA",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_CODRDA',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"06",;					// Coluna
			"Nome da RDA",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_NOMRDA',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"01",;					// Coluna
			"Operadora RDA",;		// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_OPERDA',; 			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"02",;					// Coluna
			"Codigo RDA",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_CODRDA',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"03",;					// Coluna
			"Nome da Rda",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'BCI_NOMRDA',;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"04",;					// Coluna
			"Operadora",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BCI_CODOPE",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"05",;					// Coluna
			"Cd.Loc.Digit.",;		// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BCI_CODLDP",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"4",;					// Tipo
			"02",;					// Sequencia
			"06",;					// Coluna
			"Codigo Peg.",;			// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BCI_CODPEG",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BCI->BCI_CODPEG",;		// Contem
			""})					// WContem
aAdd(aSXB,{	"BC1PLS",;				// Alias
			"6",;					// Tipo
			"01",;					// Sequencia
			"",;					// Coluna
			"Nro Lote Pagto RDA",;	// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'PlsFilTp6("BCI")',;	// Contem
			''})					// WContem
cTexto += 'Foi criada a consulta BC1PLS' + CHR(13) + CHR(10)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BY0PL3 - PLSR673                                                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


SXB->(DbSetOrder(1))
If SXB->( MsSeek("BY0PL3") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BY0PL3"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf


aAdd(aSXB,{"BY0PL3",;				// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"RE",;					// Coluna
			"Tp Rede Atendimento",; // Desc PT
			"Tipo de Red Atencion",;// Desc ES
			"Service Network Type",;// Desc EN
			"BAU",;					// Contem
			""})					// WContem
aAdd(aSXB,{"BY0PL3",;				// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Codigo",;				// Desc PT
			"Codigo",;				// Desc ES
			"Code",;				// Desc EN
			'PLSTIPPRE(@mv_par12)',;// Contem
			""})					// WContem
aAdd(aSXB,{"BY0PL3",;				// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"",; 					// Contem
			""})					// WContem
cTexto += 'Foi criada a consulta BY0PL3' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BAF - PLSR760                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BFA") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BFA"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf


aAdd(aSXB,{	"BFA",;					// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"DB",;					// Coluna
			"Lote de Pagto RDA",;	// Desc PT
			"Lote de Pagto RDA",;	// Desc ES
			"Lote de Pagto RDA",;	// Desc EN
			"BAF",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Operadora + Ano Lote",;// Desc PT
			"Operadora + Ano Lote",;// Desc ES
			"Operator + Lot Year",;	// Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Operadora",;			// Desc PT
			"Operadora",;			// Desc ES
			"Operator",;			// Desc EN
			"BAF_CODOPE",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"02",;					// Coluna
			"Numero Lote",;			// Desc PT
			"Num. Lote",;			// Desc ES
			"Lot number",;			// Desc EN
			"BAF_NUMLOT",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"03",;					// Coluna
			"Ano Lote",;			// Desc PT
			"Ano Lote",;			// Desc ES
			"Lot year",;			// Desc EN
			"BAF_ANOLOT",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"04",;					// Coluna
			"Mes Lote",;			// Desc PT
			"Mes Lote",;			// Desc ES
			"Lot month",;			// Desc EN
			"BAF_MESLOT",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BAF->BAF_NUMLOT",;		// Contem
			""})					// WContem
aAdd(aSXB,{	"BFA",;					// Alias
			"6",;					// Tipo
			"01",;					// Sequencia
			"",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			'PlsFilTp6("BAF")',;	// Contem
			""})					// WContem
cTexto += 'Foi criada a consulta BAF' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BD1 - PLSR763                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BD1PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BD1PLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BD1PLS",;					// Alias
			"1",;					// Tipo
			"01",;					// Sequencia
			"DB",;					// Coluna
			"Local de Atendimento",;	// Desc PT
			"Locales de Atencion",;	// Desc ES
			"Service Location ",;	// Desc EN
			"BD1",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BD1PLS",;					// Alias
			"2",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Codigo",;				// Desc PT
			"Codigo",;				// Desc ES
			"Code",;   				// Desc EN
			"",;					// Contem
			""})					// WContem
aAdd(aSXB,{	"BD1PLS",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"Codigo",;				// Desc PT
			"Codigo",;				// Desc ES
			"Code",;				// Desc EN
			"BD1_CODLOC",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BD1PLS",;					// Alias
			"4",;					// Tipo
			"01",;					// Sequencia
			"02",;					// Coluna
			"Descricao",;			// Desc PT
			"Descripcion",;			// Desc ES
			"Description",;			// Desc EN
			"BD1_DESLOC",;			// Contem
			""})					// WContem
aAdd(aSXB,{	"BD1PLS",;					// Alias
			"5",;					// Tipo
			"01",;					// Sequencia
			"01",;					// Coluna
			"",;					// Desc PT
			"",;					// Desc ES
			"",;					// Desc EN
			"BD1_CODLOC",;			// Contem
			""})					// WContem
cTexto += 'Foi criada a consulta BD1PLS' + CHR(13) + CHR(10)


ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

For i := 1 To Len(aSXB)

	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif

	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i
    
cTexto += Replicate("-",120) + CHR(13) + CHR(10)

SXB->(DbCloseArea())

Return cTexto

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
Local cVar    := Nil
Local oDlg    := Nil
Local cTitulo := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark   := .F.
Local oOk     := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk    := Nil
Local bCode   := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},"Processando","Aguarde, processando preparação dos arquivos",.F.)}
Local nI	  :=0	
Private lChk  := .F.
Private oLbx  := Nil

If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()   
	aRecSM0:=FWLoadSM0()
	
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

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,730 PIXEL
   
@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
   SIZE 350,090 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; 
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif
Return