#INCLUDE "LOJA290.CH"
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LOJA290  ³ Autor ³ Marcos Alves          ³ Data ³ 06.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpeza de Arquivos do SIGALOJA      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 	LOJA290(void)							                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando  ³12/12/06³9.12  ³Bops 115283 Alterado a array aRotina  para  ³±±
±±³          ³        |      ³ criação do menu funcional              	  ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Loja290()
Local aCores    := {{ 'LL_STATUS==" "'  , 'ENABLE' },;	// Limpeza
					{ 'LL_STATUS=="R"'	 , 'DISABLE'},;	// restaurado
					{ 'LL_STATUS=="P"'	 , 'BR_AMARELO'}}		// Abortado Limpeza

Private cCadastro   := OemToAnsi(STR0001) //'Limpeza das Bases'
Private dDataFim 	:= Ctod("")
Private cDir		:= Space(30)
Private aDbf			:= {"SL1","SL2","SL4","SF2","SD2","SE5","SE1","SEF","SF1","SD1","SE2","SF8","SE3","SE8","SEA"}
Private lAbortPrint := .F.

PRIVATE aRotina := MenuDef()

mBrowse(6,1,22,75,"SLL",,,,,,aCores)

Return Nil

Function LJ290BKP()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca			:= 0
Local oDlg
Local lOpca  := .T.
Local cTipo:=SLL->LL_STATUS
Local dData:=dDataBase

If cTipo=='P'.and.SLL->(RecCount())=1
	if MsgYesNo(STR0041) //'Deseja gerar uma nova limpeza?'
		cTipo:=''
	EndIf
EndIf

If cTipo<>'P'
	DEFINE MSDIALOG oDlg FROM  91,65 TO 310,480 TITLE OemToAnsi(STR0006) PIXEL  //'Limpeza das Tabelas'
	
	@ 0.5,	5 TO 55, 208 PIXEL OF oDlg
	@  61,	5 TO 89, 208 PIXEL OF oDlg
	
	@ 08, 008 SAY OemToAnsi(STR0007)  SIZE 199, 7 OF oDlg PIXEL //'Esta rotina  tem o objetivo de eliminar registros das tabelas de movomenta‡oes    '
	@ 18, 008 SAY OemToAnsi(STR0008)  SIZE 199, 7 OF oDlg PIXEL //'(SL1,SL2,SL4,SF1,SF2,SD1,SD2,SE1,SE2,SE5,SEF),os registros deletas serao copiados '
	@ 28, 008 SAY OemToAnsi(STR0009)  SIZE 199, 7 OF oDlg PIXEL //'para uma tabela de mesma estrutura em um diretorio a ser definido, Os regitros    '
	@ 36, 008 SAY OemToAnsi(STR0010)  SIZE 199, 7 OF oDlg PIXEL //'serao eliminados caso nao haja pendencia de pagamento( E1_SALDO = 0) ou           '
	@ 44, 008 SAY OemToAnsi(STR0011)  SIZE 199, 7 OF oDlg PIXEL //'recebimento (E2_SALDO = 0).'
	
	@ 71, 008 SAY OemToAnsi(STR0012) SIZE 55, 7 OF oDlg PIXEL //"Data Limite"
	@ 71, 085 SAY OemToAnsi(STR0013) SIZE 55, 7 OF oDlg PIXEL //"Diret¢rio"
	
	@ 71, 041 MSGET dDataFim Picture "@D" 		   	OF oDlg PIXEL Valid NaoVazio(dDataFim)
	@ 71, 108 MSGET cDir	  Picture "@!" SIZE 90, 10 OF oDlg PIXEL Valid NaoVazio(cDir) .and. ValidaDir(@cDir)
	
	DEFINE SBUTTON FROM 95, 146 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
	DEFINE SBUTTON FROM 95, 174 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()
	
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	nOpca    := 1
	cDir     := AllTrim(SLL->LL_DIRETOR)
	dDataFim := SLL->LL_FINAL
	dData    :=SLL->LL_DATA
EndIf
If  nOpca == 1
	Processa( {|lEnd| lOpca:=LJ290Limpa(cTipo,dData) },OemToAnsi(STR0034),,.T. ) //'Aguarde Limpeza'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha todos os arquivos e reabre-os de modo compartilahado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lOpca
		dbCloseAll()
		OpenFile(SubStr(cEmpAnt,1,2))
	EndIf
Endif

Return Nil 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |MenuDef	³ Autor ³ Fernando Amorim       ³ Data ³12/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de definição do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef() 

Local aRotina:= { 		{ OemToAnsi(STR0002) , "AxPesqui"   , 0 , 1 , , .F.},;		// Pesquisar   
						{ OemToAnsi(STR0003) , "AxVisual"   , 0 , 2 , , .T.},;    // Visualizar
						{ OemToAnsi(STR0004) , "LJ290BKP"   , 0 , 3 , , .T.},;    // Limpa
						{ OemToAnsi(STR0005) , "LJ290RST"   , 0 , 3 , , .T.},;    // Restaura
						{ OemToAnsi(STR0032) , "LJ290EXC"   , 0 , 3 , , .T.},;    //'Excluir'
						{ OemToAnsi(STR0026) , "lj290Leg"   , 0 , 8 , , .T.} }    //'Legenda'


							
							
Return(ARotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LJ290Limpa³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a copia dos reg para a tabelas auxilia e deleta o   ³±±
±±³          ³ registro na tabela original                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³LJ290Limpa 	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ290Limpa(cTipo,dData)
Local nI
Local cArqTra1
Local nIndex1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o local indicado para copia ja esta sendo utilizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo<>'P'
	for nI:=1 to len(aDbf)
		cArq:=SubStr(aDbf[nI],2,2) + SubStr(cEmpAnt,1,2) + StrZero(Day(dData),2) + StrZero(Month(dData),2)
		cArqDir := AllTrim(cDir)+"\"+cArq+".BKP"
		if File(cArqDir)
			If !MsgYesNo(OemToAnsi(STR0019)) //',Ja existe arquivos neste local, deseja sobrepor?'
				Return .F.
			Else
				Exit
			EndIf
		EndIf
	Next nI
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o diretorio onde serao criados os arquivos de BKP 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsFileServer(cDir)
	Return .F.
EndIf
MakeDir(cDir)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Arquivos a serem processados e abre-os exclusivo 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nI:=1 to len(aDbf)
	&(aDbf[nI]+'->(dbCloseArea())')
	while !Chkfile(aDbf[nI],.T.)
		If !MsgYesNo(aDbf[nI]+' '+OemToAnsi(STR0014)) //'em uso por outra estacao, tentar novamente ?'
			Return .T.
		EndIf
	End
	CopiaArq(aDbf[nI],cTipo,dData)
Next nI

dbSelectArea('SL1')
dbSetorder(4)
MsSeek(xFilial())
ProcRegua(SL1->(RecCount()))
While ! Eof() .And. SL1->L1_FILIAL == xFilial('SL1').and.SL1->L1_EMISSAO <= dDataFim
	IncProc( OemToAnsi(STR0015) ) // "Efetuando limpeza no arquivo SL1"
	//Valida se o titulo esta totalmente baixado
	If Lj290VLD('SE1',SL1->L1_SERIE+SL1->L1_DOC,'SE1->E1_PREFIXO+SE1->E1_NUM','SE1->E1_SALDO > 0')
		//Gerao registro de Backuo e deleta da Base
		Lj290GRV(dData,'SE5',xFilial('SE5')+SL1->L1_SERIE+SL1->L1_DOC,7,'SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO')
		Lj290GRV(dData,'SEF',xFilial('SEF')+SL1->L1_SERIE+SL1->L1_DOC,3,'SEF->EF_FILIAL+SEF->EF_PREFIXO+SEF->EF_TITULO')
		Lj290GRV(dData,'SE1',xFilial('SE1')+SL1->L1_SERIE+SL1->L1_DOC,1,'SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM')
		Lj290GRV(dData,'SD2',xFilial('SD2')+SL1->L1_DOC+SL1->L1_SERIE+SL1->L1_CLIENTE+SL1->L1_LOJA,3,'SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA')
		Lj290GRV(dData,'SF2',xFilial('SF2')+SL1->L1_DOC+SL1->L1_SERIE+SL1->L1_CLIENTE+SL1->L1_LOJA,1,'SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA')
		Lj290GRV(dData,'SL2',xFilial('SL2')+SL1->L1_SERIE+SL1->L1_DOC,3,'SL2->L2_FILIAL+SL2->L2_SERIE+SL2->L2_DOC')
		Lj290GRV(dData,'SL4',xFilial('SL4')+SL1->L1_NUM,1,'SL4->L4_FILIAL+SL4->L4_NUM')
		Lj290GRV(dData,'SL1',xFilial('SL1')+SL1->L1_NUM+SL1->L1_DOC+SL1->L1_SERIE,1,'SL1->L1_FILIAL+SL1->L1_NUM+SL1->L1_DOC+SL1->L1_SERIE')
	EndIf
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR0035),OemToAnsi(STR0036)) //"Tem certeza que deseja cancelar?" # "Atenção"
			Exit
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	dbSelectArea('SL1')
	dbSetOrder(4)
	dbSkip()
End

If !lAbortPrint // Condicao alterada pela funcao PROCESSA
	// Nao existe indice por data, para nao ter varrer o arquivo todo, criado indice temporario
	cArqTra1:= CriaTrab(NIL,.F.)
	dbSelectArea("SF1")
	IndRegua("SF1",cArqTra1,"F1_FILIAL+DTOS(F1_EMISSAO)",,, OemToAnsi(STR0016))
	nIndex1 := RetIndex("SF1")
	If RDDName() <> "TOPCONN"
		dbSetIndex(cArqTra1+OrdBagExt())
	EndIf
	dbSetOrder(nIndex1+1)
	MsSeek(xFilial())
	ProcRegua(SF1->(RecCount()))
	While ! Eof() .And. SF1->F1_FILIAL == xFilial('SF1').and.SF1->F1_EMISSAO <= dDataFim
		IncProc( OemToAnsi(STR0017) ) // "Efetuando limpeza no arquivo SF1"
		If !empty(SF1->F1_DOC)
			//Valida se o titulo esta totalmente baixado
			If Lj290VLD('SE2',SF1->F1_SERIE+SF1->F1_DOC,'SE2->E2_PREFIXO+SE2->E2_NUM','SE2->E2_SALDO>0')
				//Gerao registro de Backuo e deleta da Base
				Lj290GRV(dData,'SD1',xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,'SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA')
				Lj290GRV(dData,'SE2',xFilial('SE2')+SF1->F1_SERIE+SF1->F1_DOC,1,'SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM')
				Lj290GRV(dData,'SF8',xFilial('SF2')+SL1->L1_DOC+SL1->L1_SERIE+SL1->L1_CLIENTE+SL1->L1_LOJA,1,'SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA')
				Lj290GRV(dData,'SE5',xFilial('SE5')+SF1->F1_SERIE+SF1->F1_DOC,7,'SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO')
				Lj290GRV(dData,'SEF',xFilial('SEF')+SF1->F1_SERIE+SF1->F1_DOC,3,'SEF->EF_FILIAL+SEF->EF_PREFIXO+SEF->EF_TITULO')
				Lj290GRV(dData,'SF1',xFilial('SF1')+SF1->F1_DOC+SF1->F1_SERIE,1,'SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE')
			EndIf
		EndIf
		If lAbortPrint
			If MsgYesNo(OemToAnsi(STR0035),OemToAnsi(STR0036)) //"Tem certeza que deseja cancelar?" # "Atenção"
				Exit
			Else
				lAbortPrint := .F.
			EndIf
		EndIf
		dbSelectArea('SF1')
		dbSetOrder(nIndex1+1)
		dbSkip()
	End
	If !lAbortPrint
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga os registros deletados								          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua(Len(aDbf))
		for nI:=1 to Len(aDbf)
			IncProc( OemToAnsi(STR0018) +' '+aDbf[nI]) //'Recuperando espa‡o f¡sico no arquivo'
			dbSelectArea(aDbf[nI])
			Pack
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um registro com os dados da copia                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SLL')
If cTipo<>'P'
	RecLock('SLL',.T.)
	Replace LL_FILIAL  with xFilial('SLL')
	Replace LL_DATA    with dData
	Replace LL_HORA    with time()
	Replace LL_USUARIO with cUserName
	Replace LL_DIRETOR with cDir
	Replace LL_FINAL   with dDataFim
	Replace LL_STATUS  with if(lAbortPrint,'P',' ')
	MsUnlock()
Else
	RecLock('SLL',.F.)
	Replace LL_STATUS  with if(lAbortPrint,'P',' ')
	MsUnlock()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LJ290VLD  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o registro a ser eliminado esta com todas as     ³±±
±±³          ³ parcealas pagas/recebidas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj290VLD(cAlias,cChave,cHead,cCampo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Arquivo a ser validado (SE1/SE2)                  ³±±
±±³          ³ cChave - string de comparacao                              ³±±
±±³          ³ cHead  - string com os campos a ser comparados             ³±±
±±³          ³ cCampo - string do campo de valor (??_SALDO)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj290VLD(cAlias,cChave,cHead,cCampo)
Local lRet:=.T.

dbSelectArea(cAlias)
dbSetorder(1)
If MsSeek(xFilial(cAlias)+cChave)
	while ! Eof() .and.cChave==&cHead
		If &cCampo
			lRet:=.F.
		EndIf
		dbSkip()
	End
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LJ290GRV  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o registro a ser deletado na tabela de backup        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj290VLD(cAlias,cChave,nOrder,cHead)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Arquivo a ser validado (SE1/SE2)                  ³±±
±±³          ³ cChave - string de comparacao                              ³±±
±±³          ³ nOrder - Ordem da tabela                                   ³±±
±±³          ³ cHead  - string com os campos a ser comparados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function Lj290GRV(dData,cAlias,cChave,nOrder,cHead)
Local nCont
Local cCampo
Local cVal
Local nPos
Local cDia := StrZero(Day(dData),2)
Local cMes := StrZero(Month(dData),2)
Local cArq := SubStr(cAlias,2,2) + SubStr(cEmpAnt,1,2) + cDia + cMes

dbSelectArea(cAlias)
dbSetOrder(nOrder)
If MsSeek(cChave)
	//   Gera o registro no arquivo morto
	while !eof().and.cChave==&cHead
		RecLock(cArq,.T.)
		For nCont := 1 To Fcount()
			dbSelectArea(cAlias)
			cCampo	  := FieldName(nCont)
			cVal 	  := FieldGet(FieldPos(cCampo))
			dbSelectArea(cArq)
			nPos 	  := FieldPos(cCampo)
			FieldPut(nPos,cVal)
		Next nCont
		MsUnlock()
		//Apaga o registro no arquivo de origem
		dbSelectArea(cAlias)
		RecLock(cAlias,.F.,.T.)
		dbDelete()
		MsUnlock()
		If At(cAlias,'SF1#SL1')>0
			Exit
		EndIf
		dbSkip()
	End
EndIf
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValidaDir ³ Autor ³ J£lio Wittwer         ³ Data ³ 15.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao de Validacao de Diretorio para Limpeza Mensal       ³±±
±±³          ³ Implementa‡„o para PROTHEUS		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ValidaDir(cNomeDir)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNomeDir - Diret. a validar                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cleber M.   ³25.10.05³ 87592³ Tratamento para validar e substituir o   ³±±
±±³            ³        ³      ³ diretorio quando o usuario informar o    ³±±
±±³            ³        ³      ³ raiz (C:)                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidaDir(cNomeDir)
Local lRetorno:=.T.		//indica retorno da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite especificar drive no Protheus. O Dire-³
//³ torio sera SEMPRE a partir do RAIZ do Servidor.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ":" $ cNomeDir
	If Len(Alltrim(cNomeDir)) > 3
		cNomeDir := Subs(cNomeDir,3,len(cNomeDir)-2)
	Else		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for informado o raiz (C:), troca para diret. ³
		//³ com o mesmo nome do drive (ex.: \C)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNomeDir := Subs(cNomeDir,1,1)		
	Endif
EndIF
If IsFileClient(cNomeDir)
	Help(" ",1,"NOINCLIENT")
	lRetorno:=.F.
Else
	// Obriga PATH a partir do Raiz do Protheus no Servidor.
	IF left(alltrim(cNomeDir),1)!="\"
		cNomeDir:=padr("\"+alltrim(cNomeDir),30)
	Endif
Endif
RETURN lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³CopiaArq  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivos para receber os registos serem deletados     ³±±
±±³          ³ com a estrutura d tabela original                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CopiaArq(cAlias)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Tabela original                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CopiaArq(cAlias,cTipo,dData)
Local lRet:=.F.
Local cDia, cMes,cArq
Local cArqDir

cDia := StrZero(Day(dData),2)
cMes := StrZero(Month(dData),2)
cArq:=SubStr(cAlias,2,2) + SubStr(cEmpAnt,1,2) + cDia + cMes

if Chkfile(cAlias,.T.)
	dbselectArea(cAlias)
	cArqDir := AllTrim(cDir)+"\"+cArq+".BKP"
	lRet:=.T.
	if File(cArqDir).and.cTipo<>'P'
		Ferase(cArqDir)
	EndIf
	// Opcao de continuar uma limpeza parada nao e necessario criar o arquivo
	// pode ocorrer do arquivo nao existir mais mesmo com a opcao de 'continua limpeza'
	If !File(cArqDir)
		Copy Structure To &cArqDir
	EndIf
	Use &cArqDir Alias &cArq New Exclusive
	lRet:=.t.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LJ290RST  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para restaurar os registro deletados                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LJ290RST                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ290RST()

Local nOpca	:= 0
Local oDlg
lAbortPrint := .F.
If SLL->LL_STATUS=='R'
	MsgInfo(OemToAnsi(STR0031)) //'Arquivos ja restaurados'
	Return nil
EndIf
DEFINE MSDIALOG oDlg FROM  91,65 TO 230,480 TITLE OemToAnsi(STR0020) PIXEL  //'Restaurar Registro'

@ 0.5,	5 TO 45, 204 PIXEL OF oDlg

@ 08, 008 SAY OemToAnsi(STR0021) SIZE 199, 7 OF oDlg PIXEL  // 'Esta rotina ira restaurar os registros para suas tabelas'
@ 18, 008 SAY OemToAnsi(STR0022) SIZE 199, 7 OF oDlg PIXEL  // 'respectiva, para evitar duplicidade, a rotina validara o '
@ 28, 008 SAY OemToAnsi(STR0023) SIZE 199, 7 OF oDlg PIXEL  // 'registro a ser incluido, em funcao do 1o. indice da tabela

DEFINE SBUTTON FROM 50, 146 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
DEFINE SBUTTON FROM 50, 174 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()


ACTIVATE MSDIALOG oDlg CENTERED

IF  nOpca == 1
	Processa( {|lEnd| LJ290PROC() } ,OemToAnsi(STR0037),,.T. ) //'Aguarde restaurando'
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha todos os arquivos e reabre-os de modo compartilahado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbCloseAll()
	OpenFile(SubStr(cEmpAnt,1,2))
Endif

Return nil

Function LJ290PROC()

Local nCont, nI
Local cCampo
Local nPos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDir := AllTrim(SLL->LL_DIRETOR)
Local cArq

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Arquivos a serem processados e abre-os exclusivo 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nI:=1 to len(aDbf)
	&(aDbf[nI]+'->(dbCloseArea())')
	while !Chkfile(aDbf[nI],.T.)
		If !MsgYesNo(aDbf[nI]+' '+OemToAnsi(STR0014)) //'em uso por outra estacao, tentar novamente ?'
			Return nil
		EndIf
	End
	cArq := SubStr(aDbf[nI],2,2) + ;
	SubStr(cEmpAnt,1,2) + ;
	StrZero(Day(SLL->LL_DATA),2) + ;
	StrZero(Month(SLL->LL_DATA),2)
	
	cArqDir := AllTrim(cDir)+"\"+cArq+".BKP"
	If !File(cArqDir)
		If MsgInfo(OemToAnsi(STR0024))
			Return nil
		EndIf
	EndIf
	Use &cArqDir Alias &cArq New Exclusive
Next nI

for nI:=1 to Len(aDbf)
	cArq := SubStr(aDbf[nI],2,2) + ;
	SubStr(cEmpAnt,1,2) + ;
	StrZero(Day(SLL->LL_DATA),2) + ;
	StrZero(Month(SLL->LL_DATA),2)
	
	//Pegando a 1a. chave de cada tabela para verificar duplicidade de registro, antes da gravacao
	dbSelectArea('SIX')
	MsSeek(aDbf[nI])
	cChave:=SIX->CHAVE
	
	dbSelectArea(cArq)
	ProcRegua(RecCount())
	While !eof()
		IncProc( OemToAnsi(STR0025)+' '+ aDbf[nI]) // 'Restaurando a tabela...'
		cVal:=&cChave
		dbSelectArea(aDbf[nI])
		dbSetOrder(1)
		If !MsSeek(cVal)
			RecLock(aDbf[nI],.T.)
			For nCont := 1 To Fcount()
				dbSelectArea(cArq)
				cCampo	  := FieldName(nCont)
				cVal 	  := FieldGet(FieldPos(cCampo))
				dbSelectArea(aDbf[nI])
				if (nPos:=FieldPos(cCampo))>0
					FieldPut(nPos,cVal)
				EndIf
			Next nCont
			MsUnlock()
		EndIf
		If lAbortPrint
			If MsgYesNo(OemToAnsi(STR0035),OemToAnsi(STR0036)) //"Tem certeza que deseja cancelar?" # "Atenção"
				Exit
			Else
				lAbortPrint := .F.
			EndIf
		EndIf
		dbSelectArea(cArq)
		dbSkip()
	End
	If lAbortPrint
		exit
	EndIf
Next nI

dbSelectArea('SLL')
If !lAbortPrint
	RecLock('SLL',.F.)
	Replace LL_USUARIO with Subs(AllTrim(LL_USUARIO),1,7)+'/'+Subs(AllTrim(cUserName),1,7)
	Replace LL_STATUS  with 'R'
	MsUnlock()
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ010LEG   | Autor ³ Eduardo J. Zanardo  ³ Data ³23/05/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos orcamentos.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ010LEG()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja010a                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ290LEG()

Local aLegenda := { {"BR_VERDE"   ,OemToAnsi(STR0027)},; //'Copia da Limpeza'
					{"BR_VERMELHO",OemToAnsi(STR0028)},; //'Restaurado Copia'
					{"BR_AMARELO" ,OemToAnsi(STR0038)}}  //'Limpeza abortada'
					
BrwLegenda(OemToAnsi(STR0029),OemToAnsi(STR0030),aLegenda)		   // 'Limpeza da Base',"Legenda"
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ290EXC   | Autor ³ Marcos Alves        ³ Data ³22/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apaga os arquivos da copia de limpeza e deleta o registro  ³±±
±±³          ³ do SLL                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja010a                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ290EXC()

Local cArq, nI
Local cArqDir
Local dData:=SLL->LL_DATA
Local cDir :=AllTrim(SLL->LL_DIRETOR)

If empty(SLL->LL_STATUS)
	If !MsgYesNo(OemToAnsi(STR0039)) //'Esta copia não foi restaurada, caso confirme não será mais possivél sua recuperação, deseja continua?'
		Return Nil
	EndIf
Else
	If !MsgYesNo(OemToAnsi(STR0040)) //'Confirma a eliminação da copia da limpeza?'
		Return Nil
	EndIf
EndIf
For nI:=1 to len(aDbf)
	cArq:=SubStr(aDbf[nI],2,2) + SubStr(cEmpAnt,1,2) + StrZero(Day(dData),2) + StrZero(Month(dData),2)
	cArqDir := AllTrim(cDir)+"\"+cArq+".BKP"
	if File(cArqDir)
		Ferase(cArqDir)
	EndIf
Next nI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o diretorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//DirRemove(cDir) // Enviado ao Desenvolvimento solicitacao para implementar esta funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o registro da copia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SLL')
RecLock('SLL',.F.)
dbDelete()
MsUnlock()
Return Nil
