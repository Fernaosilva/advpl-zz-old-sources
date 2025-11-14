#include "protheus.ch"
#include "atf.ch"

#define ATF_LAST_UPDATED		"06/02/2017"

#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°"   
#DEFINE X3_NAOOBRIGAT 			"Á€" 
#DEFINE X3_RESER 				"þÀ"  
#DEFINE X3_RESEROBRIG 			"ƒ€"  
#DEFINE X3_RESER_NUMERICO 		"øÇ" 
#DEFINE X3_RES					"€€" 
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATF   ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa as funcoes de atualizacao do ambiente SIGAATF      ³±±                
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDFATF    - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Main Function UPDATF(lWizard)                                            
Local cTexto	:= ""

cTexto := UPDSIGAATF(lWizard)  
	
Return cTexto

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDATF   ³ Autor ³ --------------------- ³ Data ³ 23/05/07   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa as funcoes de atualizacao do ambiente SIGAATF        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDFATF    - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// Compatibilizacao necessária devido a alterações no Build do Protheus
User Function UPDATF(lWizard) 
Local cTexto	:= ""

cTexto := UPDSIGAATF(lWizard) 

Return  cTexto

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDSIGAATF³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa as funcoes de atualizacao do ambiente SIGAATF      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDSIGAATF - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UPDSIGAATF(lWizard)
Local cTexto := "" 
Local cMask		:= STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil

PRIVATE cMens := STR0001 + CRLF +; // //"Atencao !"
					STR0002 + CRLF +; // //"Esta rotina ira atualizar os dicionarios de dados"
					STR0003 + CRLF +; // //"para a utilizacao das novas funcionalidades do SIGAATF."
					STR0004 // //"Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE __lPyme  := .F.


If ValType(lWizard) == 'U'
	lWizard := .F.
Endif

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

ATFOpenSm0()
DbGoTop()

If lWizard
	cTexto := ATFProc()
Else 
	lHistorico 	:= MsgYesNo(STR0048 + ATF_LAST_UPDATED + "? "+ CRLF + cMens, STR0001)  //"Deseja efetuar a atualizacao do Dicionario do SIGAATF v."###"Atenção"
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0049 //"Atualizacao do Dicionario"

	ACTIVATE WINDOW oMainWnd ICONIZED;
	ON INIT If(lHistorico,(Processa({|lEnd| cTexto := ATFProc(@lEnd)},STR0010,STR0011,.F.) , oMainWnd:End()),oMainWnd:End()) //### //"Processando"###"Aguarde , processando preparacao dos arquivos"

	cTexto := STR0031+CRLF+cTexto //"Log da atualizacao "
	__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	DEFINE MSDIALOG oDlg TITLE STR0032 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."


	ACTIVATE MSDIALOG oDlg CENTER

Endif

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ATFPROC  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFProc(lEnd)
Local cTexto	:= ""
Local cFile		:= ""
Local cMask		:= STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo	:= "DM"
Local nRecno	:= 0
Local nX		:= 0
Local nRecAtu	:= 0
Local aAreaSM0	:= {}

Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()
Local cEmpAux   := ""

ProcRegua(1)
IncProc(STR0013) //"Verificando integridade dos dicionarios...."

OpenSm0Excl()

For nInc := 1 To Len(aSM0)

	// pula quando mudar apenas a filial
	If cEmpAux == aSM0[nInc][1]
		Loop
	EndIf
	
	// atualiza a empresa atual
	cEmpAux := aSM0[nInc][1]

	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
			
	cTexto += Replicate("-",128)+CRLF
	cTexto += STR0014 + aSM0[nInc][1] + STR0015 + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF //"Empresa : "###" Filial : "
	ProcRegua(8)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza as perguntes de relatorios.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0073) // //"Analisando Grupo de Campos..."
	cTexto += ATFAtuSXG()
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza as perguntes de relatorios.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0016) // //"Analisando Perguntas de Relatorios..."
	cTexto += ATFAtuSX1()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o dicionario de arquivos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0017) // //"Analisando Dicionario de Arquivos..."
	cTexto += ATFAtuSX2()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o dicionario de dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0018) // //"Analisando Dicionario de Dados..."
	cTexto += ATFAtuSX3()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza as tabelas genéricas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0019) // // //"Analisando Tabelas..."
	cTexto += ATFAtuSX5()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os parametros.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0020) // //"Analisando Parametros..."
	cTexto += ATFAtuSX6()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os gatilhos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0021) // //"Analisando Gatilhos..."
	cTexto += ATFAtuSX7()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os folder's de cadastro.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0022) //"Analisando Folder de Cadastro..."
	cTexto += ATFAtuSXA()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza as consultas padroes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0023) // //"Analisando Consultas Padroes..."
	cTexto += ATFAtuSXB()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os folder's de cadastro.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0056) //"Analisando Configuração de Schedule..."
	cTexto += ATFAtuSXD()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza helps de campos.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0057) // //"Atualizando helps de campos..."
	cTexto += ATFAtuHlp()

	// esse processamento por motivos historicos deve ser
	// feito antes e depois da atualização do SIX
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
			cTexto += STR0030+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os indices.							 ³
	//|Neste ponto garante que os campos necessarios |
	//|aos indices existem na base de dados          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua(2)
	IncProc(STR0024) // //"Analisando Indices..."
	cTexto += ATFAtuSIX()

	// executando apos o processamento da SIX
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
			cTexto += STR0030+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	Next nX
	
	aSize( aArqUpd , 0 )
	aArqUpd := Nil
	aArqUpd := {}
	
	If FindFunction("ATFXTabela") 
		IncProc()
		ATFXTabela()
	EndIf

	RpcClearEnv()
	OpenSm0Excl()
	
	LimpaLog()
Next

// abre novamente a primeira empresa para continuar atualização
RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" } )

cTexto := STR0031+CRLF+cTexto //"Log da atualizacao "

Return cTexto 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSIX ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''
Local cFilCT0:= ''
Local cAliasAux  := ''
Local cValCpo  := ''
Local nQtdEnt    := 0
Local lCriaSIX	 := .F.

If (cPaisLoc == "BRA")
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
EndIf

Aadd(aSIX,{	"SN3","8","N3_FILIAL+N3_CODBAIX+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ",;
			"Cd Bx Transf + Cod Base Bem + Codigo Item + Tipo Ativo + Seq Aquisic",;
			"Cd Bj Transf + Cod. Base + Item +  Tipo Activo + Sec. Adquis.",;
			"Transfer Cd. + Asset Bs.Cd. + Item code + Asset Type + Seq. Acquis.",;
			"S","","","S"})


//Incluido novo indice - Rateio                                               
// Tabela SN3	
aAdd( aSIX, {'SN3','A','N3_FILIAL+N3_CODRAT','Cod. Rateio','Cod. Prorrat','Prorat. Code','S','','RATEIO','N'} )

// Tabela SNV
aAdd( aSIX, {'SNV','1','NV_FILIAL+NV_CODRAT+NV_REVISAO+NV_SEQUEN','Cod. Rateio+Rev. Rateio+Sequencia','Cod. Prorrat+Rev. Prorrat+Secuencia','Prorat.Code+Prorat. Rev.+Sequence','S','','','S'} )

// Tabela SNW
aAdd( aSIX, {'SNW','1','NW_FILIAL+DTOS(NW_DTSALD)+NW_TPSALDO+NW_MOEDA','Data Saldo+Tipo Saldo+Moeda','Fecha Saldo+Tipo Saldo+Moneda','Balance Date+Balance Type+Currency','S','','','N'} )
aAdd( aSIX, {'SNW','2','NW_FILIAL+NW_NIV01+NW_NIV02+NW_NIV03+NW_NIV04+DTOS(NW_DTSALD)+NW_TPSALDO+NW_MOEDA','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Data Saldo+Tipo Saldo+Moeda','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Fecha Saldo+Tipo Saldo+Moneda','Level 01+Level 02+Level 03+Level 04+Balance Date+Balance Type+Currency','S','','','S'} )
//Atualiza indice para entidades adicionais
cAliasAux := cAlias
cAlias    := 'SNW'
DbSelectArea('CT0')
cFilCT0   := CT0_FILIAL
SET FILTER TO CT0->CT0_FILIAL == cFilCT0	//Para CT0 exclusiva, filtra somente a filial processada para executar dbEval
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For i := 5 to nQtdEnt
		cValCpo := Substr(cAlias,2,2)+"_NIV" + strzero(i,TamSx3("CT0_ID")[1])
		If (cAlias)->(FieldPos(cValCpo)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
			lCriaSIX := .T.
		EndIf
	Next i
EndIf
nQtdEnt    := 0
If lCriaSIX	
	Aadd(aSIX,{	"SNW","3","NW_FILIAL+NW_NIV01+NW_NIV02+NW_NIV03+NW_NIV04+NW_NIV05+NW_NIV06+NW_NIV07+NW_NIV08+NW_NIV09+DTOS(NW_DTSALD)+NW_TPSALDO+NW_MOEDA",;
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04 + Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Data Saldo + Tipo Saldo +",;
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04 + Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Fecha Saldo + Tipo Saldo +",;
		"Level 1 + Level 2 + Level 3 + Level 4 + Level 5 + Level 6 + Level 7 + Level 8 + Level 9 + Blc.Date + Tp.Blc. + Currency +",;
		"S","","","S"} )
	aEntAdd	 := {}
	lCriaSIX := .F.
EndIf
CT0->(dbClearFilter())

// Tabela SNX
aAdd( aSIX, {'SNX','1','NX_FILIAL+DTOS(NX_DTMOV)+NX_IDMOV+NX_TPSALDO+NX_MOEDA','Dt Movimento+ID Movimento+Tipo Saldo+Moeda','Fecha Mov+ID Movimient+Tipo Saldo+Moneda','Transac.Date+Transac. ID+Balance Type+Currency','S','','','N'} )
aAdd( aSIX, {'SNX','2','NX_FILIAL+NX_NIV01+NX_NIV02+NX_NIV03+NX_NIV04+DTOS(NX_DTMOV)+NX_TPSALDO+NX_MOEDA','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Dt Movimento+Tipo Saldo+Moeda','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Fecha Mov.+Tipo Saldo+Moneda','Level 01+Level 02+Level 03+Level 04+Transac.Date+Balance Type+Currency','S','','','N'} )
//Atualiza indice para entidades adicionais
cAlias := 'SNX'
SET FILTER TO CT0->CT0_FILIAL == cFilCT0
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For i := 5 to nQtdEnt
		cValCpo := Substr(cAlias,2,2)+"_NIV" + strzero(i,TamSx3("CT0_ID")[1])
		If (cAlias)->(FieldPos(cValCpo)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
			lCriaSIX := .T.
		EndIf
	Next i
EndIf
nQtdEnt    := 0
If lCriaSIX
	Aadd(aSIX,{	"SNX","3","NX_FILIAL+NX_NIV01+NX_NIV02+NX_NIV03+NX_NIV04+NX_NIV05+NX_NIV06+NX_NIV07+NX_NIV08+NX_NIV09+DTOS(NX_DTMOV)+NX_TPSALDO+NX_MOEDA",;
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04+ Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Dt Movimento + Tipo Saldo +",;
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04 + Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Fch Movto. + Tipo Saldo +",;
		"Level 1 + Level 2 + Level 3 + Level 4 + Level 5 + Level 6 + Level 7 + Level 8 + Level 9 + Mov.Date + Tp.Blc. + Currency +",;
		"S","","","S"} )
		aEntAdd	 := {}
		lCriaSIX := .F.
EndIf
CT0->(dbClearFilter())

// Tabela SNY
aAdd( aSIX, {'SNY','1','NY_FILIAL+DTOS(NY_DTSALD)+NY_TPSALDO+NY_MOEDA','Data Saldo+Tipo Saldo+Moeda','Fecha Saldo+Tipo Saldo+Moneda','Balance Date+Balance Type+Currency','S','','','N'} )
aAdd( aSIX, {'SNY','2','NY_FILIAL+NY_NIV01+NY_NIV02+NY_NIV03+NY_NIV04+DTOS(NY_DTSALD)+NY_TPSALDO+NY_MOEDA','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Data Saldo+Tipo Saldo+Moeda','Nivel 01+Nivel 02+Nivel 03+Nivel 04+Fecha Saldo+Tipo Saldo+Moneda','Level 01+Level 02+Level 03+Level 04+Balance Date+Balance Type+Currency','S','','','N'} )
//Atualiza indice para entidades adicionais
cAlias := 'SNY'
SET FILTER TO CT0->CT0_FILIAL == cFilCT0
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For i := 5 to nQtdEnt
		cValCpo := Substr(cAlias,2,2)+"_NIV" + strzero(i,TamSx3("CT0_ID")[1])
		If (cAlias)->(FieldPos(cValCpo)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
			lCriaSIX := .T.
		EndIf
	Next i
EndIf
nQtdEnt    := 0
If lCriaSIX
	Aadd(aSIX,{	"SNY","3","NY_FILIAL+NY_NIV01+NY_NIV02+NY_NIV03+NY_NIV04+NY_NIV05+NY_NIV06+NY_NIV07+NY_NIV08+NY_NIV09+DTOS(NY_DTSALD)+NY_TPSALDO+NY_MOEDA",;			
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04 + Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Data Saldo + Tipo Saldo +",;
		"Nivel 01 + Nivel 02 + Nivel 03 + Nivel 04 + Nivel 05 + Nivel 06 + Nivel 07 + Nivel 08 + Nivel 09 + Fecha Saldo + Tipo Saldo +",;
		"Level 01 + Level 2 + Level 3 + Level 4 + Level 5 + Level 6 + Level 7 + Level 8 + Level 9 + Blc.Date + Tp.Blc. + Currency +",;
		"S","","","S"} )
		aEntAdd	 := {}
		lCriaSIX := .F.
EndIf
CT0->(dbClearFilter())
CT0->(dbCloseArea())
cAlias := cAliasAux

Aadd(aSIX,{	"SN4","5","N4_FILIAL+N4_CODBAIX+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQ",;
			"Cd Bx Transf + Cod Base Bem + Codigo Item + Tipo Ativo + Seq Aquisic",;
			"Cd Bj Transf + Cod. Base + Item +  Tipo Activo + Sec. Adquis.",;
			"Transfer Cd. + Asset Bs.Cd. + Item code + Asset Type + Seq. Acquis.",;
			"S","","","S"})
			
Aadd(aSIX,{	"SN4","6","N4_FILIAL+N4_IDMOV+N4_OCORR",;
			"ID Movtos + Tipo Movim. ",;
			"ID Movtos + Tipo Movim.",;
			"ID Movtos + Movem.Type",;
			"S","","","S"})			

Aadd(aSIX,{	"SNH","1","NH_FILIAL+NH_CODIGO",;
			"Codigo",;
			"Codigo",;
			"Code",;
			"S","","","S"})

Aadd(aSIX,{	"SNH","2","NH_FILIAL+NH_DESCRI",;
			"Descricao",;
			"Descripcion",;
			"Description",;
			"S","","","S"})

Aadd(aSIX,{	"SN1","7","N1_FILIAL+N1_TAXAPAD+N1_CBASE+N1_ITEM",;
			"Cod. do Bem + Cod. Taxa Padrao + Item",;
			"Cod. del Bien + Cod. Taxa Estandard + Item",;
			"Asset Code + Standard Tax Code + Item",;
			"S","","","S"})

Aadd(aSIX,{	"SN4","7","N4_FILIAL+N4_OCORR+DTOS(N4_DATA)",;
			"Tipo Movim. + Data Movim.",;
			"Tipo Movim. + Data Movim.",;
			"Movem. Type + Movem. Date",;
			"S","","","S"})

Aadd(aSIX,{	"SNI","1","NI_FILIAL+NI_PROC",;
			"Processo",;
			"Proceso",;
			"Process",;
			"S","","","S"})

Aadd(aSIX,{	"SNJ","1","NJ_FILIAL+NJ_PROC+NJ_ITEM",;
			"Processo+Item",;
			"Proceso+Item",;
			"Process+Item",;
			"S","","","S"})

Aadd(aSIX,{	"SNJ","2","NJ_FILIAL+NJ_PROC+NJ_BEM+NJ_ITEM+NJ_TPSALDO",;
			"Processo+Cod.Bem+Item+Tipo Saldo",;
			"Proceso+Cod.Bien+Item+Tipo Saldo",;
			"Process+Assent Code+Item+Balance Type",;
			"S","","","S"})

Aadd(aSIX,{	"SNQ","1","NQ_FILIAL+NQ_CODIGO+NQ_REVISAO","Codigo+Revisao","Codigo+Revisao","Codigo+Revisao","S","","","S"})			
Aadd(aSIX,{	"SNQ","2","NQ_FILIAL+NQ_STATUS+NQ_CODIGO+NQ_REVISAO","Processado+Codigo+Revisao","Processado+Codigo+Revisao","Processado+Codigo+Revisao","S","","","S"})			
Aadd(aSIX,{	"SNR","1","NR_FILIAL+NR_CODIGO+NR_REVISAO+NR_NRITEM","Codigo+Revisao+Item","Codigo+Revisao+Item","Codigo+Revisao+Item","S","","","S"})			
Aadd(aSIX,{	"SNR","2","NR_FILIAL+NR_CODIGO+NR_REVISAO+NR_TPMOD","Codigo+Revisao+Tipo Mod.","Codigo+Revisao+Tipo Mod.","Codigo+Revisao+Tipo Mod.","S","","","S"})			
Aadd(aSIX,{	"SNS","1","NS_FILIAL+NS_CODIGO+NS_REVISAO+NS_IDMOVTO","Codigo+Revisao+ID de Movto.","Codigo+Revisao+ID de Movto.","Codigo+Revisao+ID de Movto.","S","","","S"})			
Aadd(aSIX,{	"SNS","2","NS_FILIAL+NS_CODIGO+NS_REVISAO+DTOS(NS_DATA)+NS_TPMOV","Codigo+Revisao+Data Movto.+Tipo Movto.","Codigo+Revisao+Data Movto.+Tipo Movto.","Codigo+Revisao+Data Movto.+Tipo Movto.","S","","","S"})			
Aadd(aSIX,{	"SNS","3","NS_FILIAL+NS_CODIGO+NS_REVISAO+DTOS(NS_DATA)+NS_TPMOV+NS_CBASE+NS_ITEM+NS_TIPO+NS_SEQ","Codigo+Revisao+Data Movto.+Tipo Movto.+Cod Base Bem+Codigo Item+Tipo A","Codigo+Revisao+Data Movto.+Tipo Movto.+Cod Base Bem+Codigo Item+Tipo A","Codigo+Revisao+Data Movto.+Tipo Movto.+Cod Base Bem+Codigo Item+Tipo A","S","","","S"})			
Aadd(aSIX,{ "SN0","1","N0_FILIAL+N0_TABELA+N0_CHAVE"                                                         ,"Tabela + Chave","Tabela + Chave"                                       ,"Tabela + Chave"                                                                                                                                 ,"S","","","S"})

#IFDEF TOP
// Indices da Tabela SNZ - Rastreabilidade de Ativos
Aadd(aSIX,{	"SNZ","1","NZ_FILIAL+NZ_TABORI+STR(NZ_RECORI,14,0)+NZ_CHVORI+STR(NZ_RECDES,14,0)+NZ_CHVDES","Filial+Tab Origem+Rec Origem+Chave Origem+Rec Destino+Chave Destino","Sucursal+Arch Origen+Reg Origen+Clave Origen+Reg Destino+Clave Origen","Branch+Origin File+Origin Rec+Origin Key+Target Rec+Target Key","S","",""})
Aadd(aSIX,{	"SNZ","2","NZ_FILIAL+NZ_TABORI+STR(NZ_RECORI,14,0)+NZ_CHVORI","Filial+Tab Origem+Rec Origem+Chave Origem","Sucursal+Arch Origen+Reg Origen+Clave Origen","Branch+Origin File+Origin Rec+Origin Key","S","",""})
Aadd(aSIX,{	"SNZ","3","NZ_FILIAL+NZ_CHVORI","Filial+Chave Origem","Sucursal+Clave Origen","Branch+Origin Key","S","",""})
Aadd(aSIX,{	"SNZ","4","NZ_FILIAL+STR(NZ_RECDES,14,0)+NZ_CHVDES","Filial+Rec Destino+Chave Origem","Sucursal+Reg Destino+Clave Origen","Branch+Target Rec+Target Key","S","",""})
Aadd(aSIX,{	"SNZ","5","NZ_FILIAL+NZ_CHVDES","Filial+Chave Origem","Sucursal+Clave Origen","Branch+Target Key","S","",""})
#ENDIF
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//
// Tabela SNK
//
aAdd( aSIX, {'SNK','1','NK_FILIAL+NK_GRUPO+NK_CAMPO','Grupo + Campo','Grupo + Campo','Group + Field','S','','','S'} )
aAdd( aSIX, {'SNK','2','NK_FILIAL+NK_CAMPO+NK_GRUPO','Campo + Grupo','Campo + Grupo','Field + Group','S','','','S'} )
//
// Tabela SNN
//
aAdd( aSIX, {'SNN','1','NN_FILIAL+NN_CODIGO+NN_ITEM','Cod. do Bem+Item','Bien+Item','Goods Code+Item','S','','','S'} )
aAdd( aSIX, {'SNN','2','NN_FILIAL+NN_CODEFTV+NN_ITMEFTV+NN_CODIGO+NN_ITEM','Codigo Efet.+Item efet.+Cod. do Bem+Item','Codigo Efect+Item efect.+Bien+Item','Effect. Code+Effect. Item+Goods Code+Item','S','','','S'} )

//Índices da Tabela SNM - Documentos de Solicitação
aAdd( aSIX, { "SNM", "1", "NM_FILIAL+NM_CODIGO+NM_CBASE+NM_ITEM+NM_TIPO", "Cód. Solic. + Cod. do Bem + Código Item + Tipo Ativo", "Cod. Solic. + Cod. Bien + Codigo Item + Tipo Activo", "Req. Code + Asset Code + Item Code + Asset Type", "S", "", "", "S" } )
aAdd( aSIX, { "SNM", "2", "NM_FILIAL+NM_CBASE+NM_ITEM+NM_TIPO+NM_SITSOL", "Cod. do Bem + Código Item + Tipo Ativo + Situação"   , "Cod. Bien + Codigo Item + Tipo Activo + Situacion"  , "Asset Code + Item Code + Asset Type + Status"   , "S", "", "", "S" } )
aAdd( aSIX, { "SNM", "3", "NM_FILIAL+NM_WFID"                           , "Workflow ID"                                         , "Workflow ID"                                           , "Workflow ID"                                       , "S", "", "", "S" } )

//Índices da Tabela SNL - Cadastro de Locais
aAdd( aSIX, { "SNL", "1", "NL_FILIAL+NL_CODIGO" , "Cód. Local", "Cod. Lugar", "Location Code", "S", "", "", "S" } )
aAdd( aSIX, { "SNL", "2", "NL_FILIAL+NL_DESCRIC", "Descrição" , "Descripcion" , "Description" , "S", "", "", "S" } )

//FNA
aAdd( aSIX, {'FNA','1','FNA_FILIAL+FNA_IDMOV+FNA_ITMOV+FNA_MOEDA+FNA_OCORR','ID Movto. + Item Movto. + Moeda + Ocorrência','Mov.ID + Mov.Item + Currency + Event','S','','','S'} )
aAdd( aSIX, {'FNA','2','FNA_FILIAL+FNA_CBASE+FNA_ITEM+FNA_TIPO+FNA_SEQ+FNA_SEQREA+FNA_TPSALD+DTOS(FNA_DATA)','Codigo Base + Item + Tipo + Sequencia + Seq. Reav. + Tipo saldo + Data','Codigo Base + Item + Tipo + Secuencia + Sec. Reev. + Tipo saldo + Fch.','Base Code + Item + Type + Sequence + Reval.Seq. + Tp.Blc. + Transcn.Date','S','','','S'} )
aAdd( aSIX, {'FNA','3','FNA_FILIAL+FNA_IDMOV+DTOS(FNA_DATA)','ID Movto. + Data Movto.','ID Movto. + Fch. Movto.','Transcn.ID + Transcn.Date','S','','','S'} )

//Criação de índice para integração Ativo - Notas de crédito/débito
aAdd( aSIX, { 'SN1', '8', 'N1_FILIAL+N1_FORNEC+N1_LOJA+N1_NFESPEC+N1_NFISCAL+N1_NSERIE+N1_NFITEM', 'Cod. Fornec. + Loja Fornec. + Espécie + Nota Fiscal + Serie N.F. + Item', 'Cod. Proveed + Tienda Prov. + Especie + Factura + Serie Fact. + Item', 'Supplier Cd. + Supplier St. + Specie + Invoice + Inv.Series + Item', 'S', '', '','S' } )

//Indice Tabela FNG - Itens dos grupo de bens
aAdd( aSIX, {'FNG','1','FNG_FILIAL+FNG_GRUPO+FNG_TIPO+FNG_TPSALD','Grupo de Bens + Tipo Ativo + Tipo Saldo','Grupo de Bienes + Tipo Activo + Tipo Saldo','Assets Grp. + Tp.Asset + Tp.Blc.','S','','','S' } )

Aadd(aSIX,{'SN3','9','N3_FILIAL+N3_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SN4','8','N4_FILIAL+N4_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SN1','6','N1_FILIAL+N1_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
aAdd(aSIX,{'SN4','9','N4_FILIAL+N4_CBASE+N4_ITEM+N4_TIPO+N4_SEQREAV+N4_SEQ+DTOS(N4_DATA)+N4_OCORR','Cod Base+Cod Item+Tipo Ativo+Seq Aquisic+Seq Reaval+Data Movim.+Tipo M','Cod. Base+Item+Tipo Activo+Sec. Adquis.+Sec.Evaluac.+Fch  Movim.+Tipo','Asset Bs.Cd.+Item+Tipo Activo+Sec. Adquis.+Sec.Evaluac.+Fch  Movim.+Ti','S','','','S' } )                                                                                                                                                                                                   

//Índices da Tabela SNO - Contr. Bens de Terceiros
Aadd(aSIX,{ "SNO","1","NO_FILIAL+NO_CODIGO+NO_SEQ"					,"Codigo+Seq.Vigencia"					,"Codigo+Sec.Duracion"					,"Code+Seq.Duration"					,"S","","","S"})
Aadd(aSIX,{ "SNO","2","NO_FILIAL+NO_CBASE+NO_ITEM+NO_CODIGO+NO_SEQ"	,"Cod.Base Bem+Item+Codigo+Seq.Vigencia","Cod.Bas.Buen+Tema+Codigo+Sec.Duracion","Cod.Bas.Good+Item+Code+Seq.Duration"	,"S","","","S"})

//Índices da Tabela SNO - Contr. Bens em Terceiros
Aadd(aSIX,{ "SNP","1","NP_FILIAL+NP_CODIGO+NP_SEQ"					,"Codigo+Seq.Vigencia"					,"Codigo+Sec.Duracion"					,"Code+Seq.Duration"					,"S","","","S"})
Aadd(aSIX,{ "SNP","2","NP_FILIAL+NP_CBASE+NP_ITEM+NP_CODIGO+NP_SEQ"	,"Cod.Base Bem+Item+Codigo+Seq.Vigencia","Cod.Bas.Buen+Tema+Codigo+Sec.Duracion","Cod.Bas.Good+Item+Code+Seq.Duration"	,"S","","","S"})

//Alteração da chave das tabelas de saldo
aAdd( aSIX, { "SN5", "1", "N5_FILIAL+N5_CONTA+DTOS(N5_DATA)+N5_TIPO+N5_TPBEM+N5_TPSALDO", "Cod Conta + Data Saldo + Tipo Registr+Tipo Bem+Tipo Saldo", "Cuenta + Fecha Saldo + Tipo Regist.+Tipo Bien+Tipo Saldo", "Account Code + Balance Date + Regist.Type+Tp Asset+Tp.Balance", "S", "", "", "S" } )
aAdd( aSIX, { "SN6", "1", "N6_FILIAL+N6_CONTA+N6_CCUSTO+N6_SUBCTA+DTOS(N6_DATA)+N6_TIPO+N6_TPBEM+N6_TPSALDO", "Cod da Conta + Centro custo + Item Conta + Data + Tipo Movimen+Tipo Bem+Tipo Saldo", "Cuenta + Centro costo + Item Cuenta + Fecha + Tipo Movim.+Tipo Bien+Tipo Saldo", "Account Code + Cost Center + Account Item + Date + Movem. Type+Tp Asset+Tp.Balance", "S", "", "", "S" } )
aAdd( aSIX, { "SNA", "1", "NA_FILIAL+NA_CONTA+NA_CCUSTO+NA_SUBCTA+NA_CLVL+DTOS(NA_DATA)+NA_TIPO+NA_TPBEM+NA_TPSALDO", "Cod da Conta + Centro custo + Item da cont + Classe Valor + Data + Tip", "Cuenta + Centro costo + Item Cuenta + Clase Valor + Fecha + Tipo Movim", "Account Code + Cost Center + Account Item + Value Class + Date + Movem", "S", "", "", "S" } )
aAdd( aSIX, { "SNC", "1", "NC_FILIAL+NC_CONTA+NC_CCUSTO+DTOS(NC_DATA)+NC_TIPO+NC_TPBEM+NC_TPSALDO", "Cod da Conta + Centro custo + Data + Tipo Movimen+Tipo Bem+Tipo Saldo", "Cuenta + Centro costo + Fecha + Tipo Movim.+Tipo Bien+Tipo Saldo", "Account Code + Cost Center + Date + Movem. Type+Tp Asset+Tp.Balance", "S", "", "", "S" } )

//Criação de índice C na tabela SN3 
aAdd( aSIX, { 'SN3', 'C', 'N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_SEQ', 'Cod Base Bem + Codigo Item + Tipo Ativo + Seq Aquisic', 'Base de Bien + Codigo Item + Tipo Activo + Sec Adquis  ', 'Asset Bs.Cd. + Item Code + Asset Type + Acq.Sequence', 'S', '', '','S' } )

aAdd( aSIX, { 'SN2', '2', 'N2_FILIAL+N2_CBASE+N2_ITEM+N2_TIPO+N2_SEQ', 'Cod Base Bem + Codigo Item + Tipo Ativo + Seq Aquisic', 'Base de Bien + Codigo Item + Tipo Activo + Sec Adquis  ', 'Asset Bs.Cd. + Item Code + Asset Type + Acq.Sequence', 'S', '', '','S' } )

Aadd(aSIX,{	"FNY","1","FNY_FILIAL+FNY_PROCID",;
			"Processo",;
			"Proceso",;
			"Process",;
			"S","","","S"})

Aadd(aSIX,{	"FNZ","1","FNZ_FILIAL+FNZ_PROCID+FNZ_ITEM",;
			"Processo+Item",;
			"Proceso+Item",;
			"Process+Item",;
			"S","","","S"})

Aadd(aSIX,{	"FNZ","2","FNZ_FILIAL+FNZ_PROCID+FNZ_BEM+FNZ_ITBEM+FNZ_TPSALD",;
			"Processo+Cod.Bem+Item+Tipo Saldo",;
			"Proceso+Cod.Bien+Item+Tipo Saldo",;
			"Process+Assent Code+Item+Balance Type",;
			"S","","","S"})
			

dbSelectArea("SIX")
dbSetOrder(1)
ProcRegua(Len(aSIX))
IncProc(STR0052) // // "Apagando Indices atualizados..."
cTabOk	:= ""

For i := 1 To Len( aSIX )
	If SIX->( MsSeek( aSIX[i,1] + aSIX[i,2] ) ) .and. !( aSIX[i,1] $ cTabOk ) .and. SX2->( MsSeek( aSIX[i,1] ) )
		cTabOk += aSIX[i,1] + "/"
		cArquivo := AllTrim( SX2->X2_PATH ) + AllTrim( SX2->X2_ARQUIVO )

		// Abrindo as tabelas em modo Exclusivo
		If Select( aSIX[i,1] ) > 0
			(aSIX[i,1])->( DbCloseArea() )
		EndIf
			// Acrescenta na lista de atualizacoes
		if ASCAN( aArqUpd, aSIX[i,1] ) == 0
			aAdd( aArqUpd, aSIX[i,1] )
		endif
			ChkFile( aSIX[i,1], .T., aSIX[i,1] )
		dbSelectArea( aSIX[i,1] )
		X31IndErase( aSIX[i,1], cArquivo, __cRdd )
		DbCloseArea()
	EndIf
Next i

// Atualizando o Dicionario de Indices
ProcRegua( Len( aSIX ) )
SIX->( dbSetOrder( 1 ) )
For i := 1 To Len( aSIX )
	If !Empty( aSIX[i,1] )
		lNew := !SIX->( MsSeek( aSIX[i,1] + aSIX[i,2] ) )
			If lNew .Or. !(UPPER( AllTrim(SIX->CHAVE) ) == UPPER( Alltrim(aSIX[i,3]) ))
				// Acrescenta na lista de atualizacoes
			if ASCAN( aArqUpd, aSIX[i,1] ) == 0
				aAdd( aArqUpd, aSIX[i,1] )
			endif
			lSIX := .T.
				If !(aSIX[i,1] $ cAlias)
				cAlias += aSIX[i,1] + "/"
			EndIf
		
			RecLock( "SIX", lNew )
			For j := 1 To Len( aSIX[i] )
			If FieldPos( aEstrut[j] ) > 0
					FieldPut( FieldPos(aEstrut[j] ), aSIX[i,j] )
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
			IncProc(STR0033) // //"Atualizando Indices..."
	EndIf
Next i
// Fim de Atualizando o Dicionario de Indices

#IFNDEF TOP
//se atualizou dicionario com tabela SNZ tem q excluir - pois SNZ eh somente TOP
dbSelectArea("SIX")
dbSetOrder(1)
dbSeek("SNZ")
While ! Eof() .And. INDICE == "SNZ"
	RecLock( "SIX", .F.)
	dbDelete()
	dbCommit()
	MsUnLock()
	dbSkip()
EndDo
#ENDIF

//Atualizando descrição de indice
SIX->(dbSetOrder(1))
If SIX->( MsSeek( "SN3" + "A" ) )
	RecLock("SIX",.F.)
	SIX->DESCRICAO := 'Cod. Rateio' 
	SIX->DESCSPA   := 'Cod. Prorrat'
	SIX->DESCENG   := 'Prorat. Code'
	MsUnLock()
EndIf

If lSIX
	cTexto += STR0034+cAlias+CRLF //"Indices atualizados  : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX1 ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   := {}
Local aEstrut	:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''
Local nTamFil 	:= AtfTamSXG( "033", TamSX3( "E2_FILIAL" )[1] )[1]
Local nCC,nCta

If (cPaisLoc == "BRA")
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_PYME","X1_GRPSXG",;
	"X1_HELP","X1_PICTURE","X1_IDFIL"}
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_PYME","X1_GRPSXG",;
	"X1_HELP","X1_PICTURE","X1_IDFIL"}
EndIf

//Exemplo:
// AADD(aSX1,{})
//			"01"	,"02","03"						,"04"							,"05"						,"06"		,"07"	,"08","09","10","11","12","13"		,"14"	,"15"	,"16"	,"17"	,"18","19"	,"20"	,"21","22"	,"23","24"	,"25","26"	,"27","28"	,"29","30"	,"31","32"	,"33","34"	,"35","36"	,"37","38"	,"39","40"	,"41","42"	,"43"
aadd(aSX1,{	"ATR180","08","Cons. filiais abaixo ?"	,"¿Considera Siguientes Suc ?"	,"Consider branches below ?","MV_CH8"	,"N"	,1	,0	,2	,"C"	,""	,"mv_par08"	,"Sim"	,"Si"	,"Yes"	,""		,""	,"Nao"	,"No"	,"No",""	,""	 ,""	,"" ,""		,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,"S" ,""	,""	 ,""	,""})
aadd(aSX1,{	"ATR180","09","De filial ?"				,"¿De Sucursal ?"				,"From branch ?"			,"MV_CH9"	,"C"	,2	,0	,0	,"G"	,""	,"mv_par09"	,""		,""		,""		,"01"	,""	,""		,""		,""	 ,""	,""	 ,""	,"" ,""		,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,"S" ,""	,""	 ,""	,""})
aadd(aSX1,{	"ATR180","10","Ate filial ?"			,"¿A Sucursal ?"				,"To branch ?"				,"MV_CHA"	,"C"	,2	,0	,0	,"G"	,""	,"mv_par10"	,""		,""		,""		,"ZZ"	,""	,""		,""		,""	 ,""	,""	 ,""	,"" ,""		,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,"S" ,""	,""	 ,""	,""})

//Novas Perguntas no Relatorio de Lancamentos por Centro de Custos - ATFR190
//			"01"	,"02","03"						,"04"							,"05"						,"06"		,"07"	,"08","09","10" ,"11","12"	,"13"		,"14"		,"15"		,"16"		,"17"			,"18","19"			,"20"		,"21"		,"22"	,"23","24"				,"25"			,"26"		,"27","28"	,"29"	,"30"	,"31"	,"32"	,"33","34"	,"35","36"	,"37","38"	,"39"	,"40"	,"41","42"	,"43"
aadd(aSX1,{"ATR190","05","Considera Baixas ?"		,"¿Considera Bajas ?"			,"Consider Postings ?"		,"mv_ch5"	,"N"	,1	,0	 ,1		,"C" ,""	,"mv_par05" ,"Sim"		,"Si"		,"Yes"		,""				,""	 ,"Não"			,"No"		,"No"		,""		,""	 ,""				,""				,""			,""	 ,""	,""		,""		,""		,""		,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 ,""	,""})
aadd(aSX1,{"ATR190","06","Tipos de Baixa ?"			,"Tipos Bajas"					,"Post Type"				,"mv_ch6"	,"N"	,1	,0	 ,4		,"C" ,""	,"mv_par06" ,"Normal"	,"Normal"	,"Normal"	,""				,""	 ,"Adiantamento","Anticipo"	,"Advance"	,""		,""	 ,"Transferência"	,"Transferencia","Transfer"	,""	 ,""	,"Todos","Todos","All"	,""		,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 ,""	,""})
aadd(aSX1,{"ATR190","07","Cons. Baixas De ?"		,"¿Cons. Bajas De ?"			,"Cons.From Postings ?"		,"mv_ch7"	,"D"	,8	,0	 ,0		,"G" ,""	,"mv_par07" ,"Sim"		,"Si"		,"Yes"		,"01/01/2004"	,""	 ,""			,"No"		,"No"		,""		,""	 ,""				,""				,""			,""	 ,""	,""		,""		,""		,""		,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 ,""	,""})
aadd(aSX1,{"ATR190","08","Cons. Baixas Até ?"		,"¿Considera A Bajas ?"			,"Cons.To Postings ?"		,"mv_ch8"	,"D"	,8	,0	 ,0		,"G" ,""	,"mv_par08" ,""			,""			,""			,"01/01/2004"	,""	 ,""			,""			,""			,""		,""	 ,""				,""				,""			,""	 ,""	,""		,""		,""		,""		,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 ,""	,""})

// Novas Perguntas no Relatorio Saldos a Depreciar - ATFR050
//			"01"	,"02","03"						,"04"							,"05"						,"06"		,"07"	,"08","09"	,"10","11","12"	,"13"		,"14"	,"15"	,"16" ,"17"	,"18","19"				,"20"				,"21"				,"22"	,"23"	,"24"	,"25","26"	,"27","28"	,"29","30"	,"31","32"	,"33","34"	,"35","36"	,"37","38"	,"39"	,"40"	,"41"	,"42"	,"43"
aadd(aSX1,{"ATR050","08","Considera Bens ?"			,"Considera Bienes ?"			,"Consider Assets ?"		,"MV_CH8"	,"N"	,1	 ,0		,2	 ,"C" ,""	,"mv_par08","Todos","Todos","All",""	,""	 ,"Saldo à deprec."	,"Saldo por depr."	,"Balance to depr."	,""		,""		,""		,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 	,"" 	,""})


// Novas Perguntas da Rotina de Aquisição por Transferência - ATFA250
//			"01"	,"02","03"					   	,"04"							,"05"						,"06"		,"07"	,"08","09"	,"10","11","12"	,"13"		,"14"			,"15"			,"16" 			,"17","18","19"			,"20"		,"21"		,"22"	,"23"	,"24"	,"25","26"	,"27","28"	,"29","30"	,"31","32"	,"33","34"	,"35","36"	,"37","38"	,"39"	,"40"	,"41"	,"42"	,"43"
aadd(aSX1,{"AFA250","05","Descrição Estendida?"		,"Descrição Estendida?"			,"Descrição Estendida?"		,"MV_CH5"	,"N"	,1	 ,0		,1	 ,"C" ,""	,"mv_par05","Desconsiderar","Desconsiderar","Desconsiderar",""	,""	 ,"Atribuir"	,"Atribuir"	,"Atribuir"	,""		,""		,""		,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 	,"" 	,""})

// Novas Perguntas da Rotina de Reavalicao do Ativo Fixo - ATFA090/Reavaliação eAFA090REV/Reverter Reavaliacao
//			"01"	,"02","03"					   	,"04"							,"05"						,"06"		,"07"	,"08","09","10","11","12"			,"13"		,"14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38"	,"39","40","41","42","43"
aadd(aSX1,{"AFA090"	 ,"07","Motivo ?"					,"Reason ?"						,"Razón ?"					,"MV_CH7"	,"C"	,15	,0	 ,0		,"G" ,"NaoVazio"	,"mv_par07" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,"SN010","S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090"	 ,"08","Do Grupo :"       		,"De Grupo :"             	,"From Group :"   		,"MV_CH8"	,"C"	,04	,0	 ,0		,"G" ,"NaoVazio"	,"mv_par08" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,"SNG"	,"S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090"	 ,"09","Ao Grupo :"        	,"A Grupo :"					,"To Group:" 				,"MV_CH9"	,"C"	,04	,0	 ,0		,"G" ,"NaoVazio"	,"mv_par09" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,"SNG"	,"S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090REV","01","Do código ?"			,"?De codigo ?"					,"From Code ?"				,"MV_CH1"	,"C"	,10	,0	 ,0		,"G" ,"NaoVazio"	,"mv_par01" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,"SN1"	,"S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090REV","02","Até ao código ?"		,"?Al codigo ?"					,"To Code ?"				,"MV_CH2"	,"C"	,10	,0	 ,0		,"G" ,"NaoVazio"	,"mv_par02" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,"SN1"	,"S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090REV","03","Do Artigo ?"			,"?Del item ?"					,"From Item ?"				,"MV_CH3"	,"C"	,4	,0	 ,0		,"G" ,""			,"mv_par03" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""		,"S"  ,""  ,""  ,""  ,""})
aadd(aSX1,{"AFA090REV","04","Até Ao Artigo ?"		,"?A Item ?"					,"To Item ?"				,"MV_CH4"	,"C"	,4	,0	 ,0		,"G" ,""			,"mv_par04" ,""  ,""  ,""  ,""	,""  ,""  ,""  ,""  ,""  ,"",  ""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""  ,""		,"S"  ,""  ,""  ,""  ,""})

// Implementacao de relatorios detalhados para o ambiente Peru
If cPaisLoc == "PER"
	aAdd( aSX1, {"ATR031", "01", "Exercicio?","¿Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","mv_par01","","","","","","","","","","","","","","","",""})
	aAdd( aSX1, {"ATR031", "02", "Imprime ites baixados?","¿Imprime Activos Bajados?","Print Asset?","mv_ch2","N",1,0,1,"C","","mv_par02","Sim","Si","Yes","","","Nao","No","No","","","","","","","","",""})
	aAdd( aSX1, {"ATR031", "03", "Seleciona Filiais?" , "¿Selecciona sucursales?" , "Select Branches?" ,"MV_CH3","N",1,0,2,"C","","mv_par03","Sim","Si","Yes","","","Nao","No","No","","","","","","","","",""})

	aAdd( aSX1, {"ATR032", "01", "Exercicio?","¿Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","mv_par01","","","","","","","","","","","","","","","",""})
	aAdd( aSX1, {"ATR032", "02", "Seleciona Filiais?" , "¿Selecciona sucursales?" , "Select Branches?" ,"MV_CH2","N",1,0,2,"C","","mv_par02","Sim","Si","Yes","","","Nao","No","No","","","","","","","","",""})

	aAdd( aSX1, {"ATR161", "01", "Exercicio?","¿Ejercicio?","Fiscal Year?","mv_ch1","N",4,0,1,"G","","mv_par01","","","","","","","","","","","","","","","",""})
	aAdd( aSX1, {"ATR161", "02", "Seleciona Filiais?" , "¿Selecciona sucursales?" , "Select Branches?" ,"MV_CH2","N",1,0,2,"C","","mv_par02","Sim","Si","Yes","","","Nao","No","No","","","","","","","","",""})
EndIf

//Perguntas do fonte atfr325
aAdd(aSX1,{"AFR325","01","Do Cod Base ?"		,"¿De Cód Base ?"			,"From Code Base ?"		,"MV_CH1","C",10,0,0,"G","","MV_PAR01",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFR325","02","Até Cod Base ?"		,"¿A Cód Base ?"			,"To Code Base ?"		,"MV_CH2","C",10,0,0,"G","","MV_PAR02",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFR325","03","Do Item ?"			,"¿De Tema ?"				,"From Item ?"			,"MV_CH3","C",04,0,0,"G","","MV_PAR03",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","04","Até Item ?"			,"¿A Tema ?"				,"To Item ?"			,"MV_CH4","C",04,0,0,"G","","MV_PAR04",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","05","Do Grupo ?"			,"¿De Grupo ?"				,"From Group ?"			,"MV_CH5","C",04,0,0,"G","","MV_PAR05",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
aAdd(aSX1,{"AFR325","06","Até Grupo ?"			,"¿A Grupo ?"				,"To Group ?"			,"MV_CH6","C",04,0,0,"G","","MV_PAR06",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
aAdd(aSX1,{"AFR325","07","Do Fornecedor ?"		,"¿De Proveedor ?"			,"From Supplier ?"		,"MV_CH7","C",06,0,0,"G","","MV_PAR07",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SA2"	,"S","","","",""})
aAdd(aSX1,{"AFR325","08","Até Fornecedor ?"		,"¿A Proveedor ?"			,"To Supplier ?"		,"MV_CH8","C",06,0,0,"G","","MV_PAR08",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SA2"	,"S","","","",""})
aAdd(aSX1,{"AFR325","09","Da Data aquisição ?"	,"¿De Fecha adquisición ?"	,"From Acquis. Date ?"	,"MV_CH9","D",08,0,0,"G","","MV_PAR09",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","10","Até Data aquisição ?"	,"¿A Fecha adquisición ?"	,"To Acquis. Date ?"	,"MV_CH0","D",08,0,0,"G","","MV_PAR10",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","11","Situação ?"			,"¿Situación ?"				,"Situation ?"			,"MV_CHA","N",01,0,0,"C","","MV_PAR11","Ativo"	,"Activos"	,"Active"	,"","","Encerrado"	,"Cerrada"	,"Closed"	,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","12","Posição valorizada ?"	,"¿Posición de valor ?"		,"Position valued ?"	,"MV_CHB","N",01,0,0,"C","","MV_PAR12","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","13","Seq. De Vigência ?"	,"¿Sec. De Duración ?"		,"Sequence Duration ?"	,"MV_CHC","N",01,0,0,"C","","MV_PAR13","Ativa"	,"Activos"	,"Active"	,"","","Todas"		,"Todos"	,"All"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","14","Seleciona Filiais ?"	,"¿Selecciona Afiliados ?"	,"Selects Branch ?"		,"MV_CHD","N",01,0,0,"C","","MV_PAR14","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","15","Folha Inicial ?"		,"¿Hoja Inicial ?"			,"Initial Page?"		,"MV_CHE","N",04,0,0,"G","","MV_PAR15",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","16","Folha Final ?"		,"¿Hoja Final ?"			,"Final Page?"			,"MV_CHF","N",04,0,0,"G","","MV_PAR16",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","17","Pag. ao Reiniciar ?"	,"¿Página a Reiniciar ?"	,"Page to Restart ?"	,"MV_CHG","N",04,0,0,"G","","MV_PAR17",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR325","18","Seleciona Moedas ?"	,"¿Selecciona Monedas ?"	,"Select Currency ?"	,"MV_CHH","N",01,0,0,"C","","MV_PAR18","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})

//Perguntas do fonte atfr326
aAdd(aSX1,{"AFR326","01","Do Cod Base ?"		,"¿De Cód Base ?"			,"From Code Base ?"		,"MV_CH1","C",10,0,0,"G","","MV_PAR01",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFR326","02","Até Cod Base ?"		,"¿A Cód Base ?"			,"To Code Base ?"		,"MV_CH2","C",10,0,0,"G","","MV_PAR02",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFR326","03","Do Item ?"			,"¿De Tema ?"				,"From Item ?"			,"MV_CH3","C",04,0,0,"G","","MV_PAR03",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","04","Até Item ?"			,"¿A Tema ?"				,"To Item ?"			,"MV_CH4","C",04,0,0,"G","","MV_PAR04",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","05","Do Grupo ?"			,"¿De Grupo ?"				,"From Group ?"			,"MV_CH5","C",04,0,0,"G","","MV_PAR05",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
aAdd(aSX1,{"AFR326","06","Até Grupo ?"			,"¿A Grupo ?"				,"To Group ?"			,"MV_CH6","C",04,0,0,"G","","MV_PAR06",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
aAdd(aSX1,{"AFR326","07","Do Cliente ?"		,"¿De Cliente ?"			,"From Client ?"		,"MV_CH7","C",06,0,0,"G","","MV_PAR07",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SA1"	,"S","","","",""})
aAdd(aSX1,{"AFR326","08","Até Cliente ?"		,"¿A Cliente ?"			,"To Client ?"		,"MV_CH8","C",06,0,0,"G","","MV_PAR08",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","","SA1"	,"S","","","",""})
aAdd(aSX1,{"AFR326","09","Da Data aquisição ?"	,"¿De Fecha adquisición ?"	,"From Acquis. Date ?"	,"MV_CH9","D",08,0,0,"G","","MV_PAR09",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","10","Até Data aquisição ?"	,"¿A Fecha adquisición ?"	,"To Acquis. Date ?"	,"MV_CH0","D",08,0,0,"G","","MV_PAR10",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","11","Situação ?"			,"¿Situación ?"				,"Situation ?"			,"MV_CHA","N",01,0,0,"C","","MV_PAR11","Ativo"	,"Activos"	,"Active"	,"","","Encerrado"	,"Cerrada"	,"Closed"	,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","12","Posição valorizada ?"	,"¿Posición de valor ?"		,"Position valued ?"	,"MV_CHB","N",01,0,0,"C","","MV_PAR12","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","13","Seq. De Vigência ?"	,"¿Sec. De Duración ?"		,"Sequence Duration ?"	,"MV_CHC","N",01,0,0,"C","","MV_PAR13","Ativa"	,"Activos"	,"Active"	,"","","Todas"		,"Todos"	,"All"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","14","Seleciona Filiais ?"	,"¿Selecciona Afiliados ?"	,"Selects Branch ?"		,"MV_CHD","N",01,0,0,"C","","MV_PAR14","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","15","Folha Inicial ?"		,"¿Hoja Inicial ?"			,"Initial Page?"		,"MV_CHE","N",04,0,0,"G","","MV_PAR15",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","16","Folha Final ?"		,"¿Hoja Final ?"			,"Final Page?"			,"MV_CHF","N",04,0,0,"G","","MV_PAR16",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","17","Pag. ao Reiniciar ?"	,"¿Página a Reiniciar ?"	,"Page to Restart ?"	,"MV_CHG","N",04,0,0,"G","","MV_PAR17",""		,""			,""			,"","",""			,""			,""			,"","","","","","","","","","","","","","","","",""		,"S","","","",""})
aAdd(aSX1,{"AFR326","18","Seleciona Moedas ?"	,"¿Selecciona Monedas ?"	,"Select Currency ?"	,"MV_CHH","N",01,0,0,"C","","MV_PAR18","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"		,"","","","","","","","","","","","","","","","",""		,"S","","","",""})

//AFA310 
aadd(aSX1,{"AFA310","01","Filial de?"			,"","","mv_ch1","C",nTamFil	,0	,0	,"G","","mv_par01","","","","","" ,"","","","","","","","","","","","","","","","","","","","SM0"	,"S"	,"033","","",""})
aadd(aSX1,{"AFA310","02","Filial até?"			,"","","mv_ch2","C",nTamFil	,0	,0	,"G","","mv_par02","","","","","" ,"","","","","","","","","","","","","","","","","","","","SM0"	,"S"	,"033","","",""})
aadd(aSX1,{"AFA310","03","Grupo de?"			,"","","mv_ch3","C",4	,0	,0	,"G","","mv_par03","","","","","" ,"","","","","","","","","","","","","","","","","","","","SNG"	,"S"	,"","","",""})
aadd(aSX1,{"AFA310","04","Grupo até?"	        ,"","","mv_ch4","C",4	,0	,0	,"G","","mv_par04","","","","","" ,"","","","","","","","","","","","","","","","","","","","SNG"   ,"S"    ,"","","",""})
aadd(aSX1,{"AFA310","05","Aquisicão de?"		,"","","mv_ch5","D",8	,0	,0	,"G","","mv_par05","","","","","" ,"","","","","","","","","","","","","","","","","","","",""		,"S"	,"","","",""})
aadd(aSX1,{"AFA310","06","Aquisicão até?"		,"","","mv_ch6","D",8	,0	,0	,"G","","mv_par06","","","","","" ,"","","","","","","","","","","","","","","","","","","",""		,"S"	,"","","",""})
aadd(aSX1,{"AFA310","07","Data prevista?"		,"","","mv_ch7","D",8	,0	,0	,"G","","mv_par07","","","","","" ,"","","","","","","","","","","","","","","","","","","",""		,"S"	,"","","",""})
aadd(aSX1,{"AFA310","08","Descrição do bem?"	,"","","mv_ch8","C",40	,0	,0	,"G","","mv_par08","","","","","" ,"","","","","","","","","","","","","","","","","","","",""		,"S"	,"","","",""})

//AFA030
If cPaisLoc == "PTG"
	aAdd( aSX1, {'AFA030','03','Imprime Doc Abate ?','¿Impresión de Doc Abate ?','Print Doc Abate ?','MV_CH3','N',1,0,1,'C','','mv_par03','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','','','','',''} )
EndIf

If cPaisLoc $ "ARG|BRA|COS"
	//
	// Perguntas AFA251
	//
	aAdd( aSX1, {'AFA251','01','Mostra Lanc Baixa ?','¿Muestra Asiento Baja ?','Display Posting En. ?','mv_ch1','N',1,0,2,'C','','mv_par01','Sim','Si','Yes','','','Nao','No','No','','','Nao Contabiliza','No Contabiliza','Do Not Record','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL
	aAdd( aSX1, {'AFA251','02','Aglutina Lanc Baixa ?','¿Agrupa Asiento Baja ?','Group Posting Entr. ?','mv_ch2','N',1,0,2,'C','','mv_par02','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL
	aAdd( aSX1, {'AFA251','03','Repete Chapa ?','¿Repetir Chapita ?','Repeat Plate ?','mv_ch3','N',1,0,1,'C','','mv_par03','Sim','Si','Yes','','','Nao','No','No','','','','','','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL
	aAdd( aSX1, {'AFA251','04','Considera Bens ?','¿Considera Bienes ?','Consider Assets ?','mv_ch4','N',1,0,1,'C','','mv_par04','Todos','Todos','All','','','Adiantamentos','Anticipos','Advances','','','','','','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL
	aAdd( aSX1, {'AFA251','05','Descricao Estendida ?','¿Descripcion Extendida ?','Full Descriptiion ?','mv_ch5','N',1,0,1,'C','','mv_par05','Desconsiderar','No considerar','Do Not Consid.','','','Atribuir','Asignar','Use it','','','','','','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL	
	aAdd( aSX1, {'AFA251','06','Permite adição de novos tipos?','¿Permite adición nuevos tipos?','Allows addition types?','mv_ch6','N',1,0,2,'C','','mv_par06','Não','No','No','','','Sim','Si','Yes','','','','','','','','','','','','','','','','','','S','','','',''} ) //X1_IDFIL
Endif
//ATFA385 - Ajuste Valor Positivo/Negativo Societario
//ID	Pergunta	Conteudo		Forma de utilização
//01	Bem de?		" "				Codigo inicial do bem
//02	Bem ate?	"ZZZZZZZZZ"		Codigo final do bem
//03	Item de?	" "				Item inicial do bem
//04	Item ate? 	"ZZZZ"			Item final do bem
//05	Grupo de?	" "				Grupo inicial do bem
//06	Grupo ate?	ZZ"				Grupo Final do bem
//07	Custo de?	" "				Centro de custo inicial do bem
//08	Custo ate?	"ZZZZZZZZZ"		Centro de custo final do bem
//09	Conta de?	" "				Conta inicial do bem
//10	Conta ate?	"ZZZZZZZZZZZZZ"	Conta final do bem
//11	Data de?	"01/01/2012"	Data inicial de aquisição do bem
//12	Data Ate?	"31/12/2015"	Data final de aquisição do bem

aAdd(aSX1,{"AFA385","01","Do Cod Base ?"		,"¿De Cód Base ?"			,"From Code Base ?"		,"MV_CH1","C",10	,0,0,"G","","MV_PAR01",""		,""			,""			,"          "			,"",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFA385","02","Até Cod Base ?"		,"¿A Cód Base ?"			,"To Code Base ?"		,"MV_CH2","C",10	,0,0,"G","","MV_PAR02",""		,""			,""			,"ZZZZZZZZZZ"			,"",""			,""			,""			,"","","","","","","","","","","","","","","","","SN1"	,"S","","","",""})
aAdd(aSX1,{"AFA385","03","Do Item ?"			,"¿De Tema ?"				,"From Item ?"			,"MV_CH3","C",04	,0,0,"G","","MV_PAR03",""		,""			,""			,"    "					,"",""			,""			,""			,"","","","","","","","","","","","","","","","",""	,"S","","","",""})
aAdd(aSX1,{"AFA385","04","Até Item ?"			,"¿A Tema ?"				,"To Item ?"			,"MV_CH4","C",04	,0,0,"G","","MV_PAR04",""		,""			,""			,"ZZZZ"					,"",""			,""			,""			,"","","","","","","","","","","","","","","","",""	,"S","","","",""})
aAdd(aSX1,{"AFA385","05","Do Grupo ?"			,"¿De Grupo ?"				,"From Group ?"			,"MV_CH5","C",04	,0,0,"G","","MV_PAR05",""		,""			,""			,"    "					,"",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
aAdd(aSX1,{"AFA385","06","Até Grupo ?"			,"¿A Grupo ?"				,"To Group ?"			,"MV_CH6","C",04	,0,0,"G","","MV_PAR06",""		,""			,""			,"ZZZZ"					,"",""			,""			,""			,"","","","","","","","","","","","","","","","","SNG"	,"S","","","",""})
nCC  := CtbTamSXG("004",9)   //tamanho do centro de custo
aAdd(aSX1,{"AFA385","07","Do C.Custo ?"			,"¿Do C.Costo ?"			,"From C.Center ?"		,"MV_CH7","C",nCC	,0,0,"G","","MV_PAR07",""		,""			,""			,Replicate(" ", nCC)	,"",""			,""			,""			,"","","","","","","","","","","","","","","","","CTT"	,"S","","","",""})
aAdd(aSX1,{"AFA385","08","Até C.Custo ?"		,"¿A C.Costo ?"				,"To C.Center ?"		,"MV_CH8","C",nCC	,0,0,"G","","MV_PAR08",""		,""			,""			,Replicate("Z", nCC)	,"",""			,""			,""			,"","","","","","","","","","","","","","","","","CTT"	,"S","","","",""})
nCta := CtbTamSXG("003",20)  //tamanho da conta contabil
aAdd(aSX1,{"AFA385","09","Da Conta ?"			,"¿Da Cuenta ?"				,"From Account ?"		,"MV_CH9","C",nCta	,0,0,"G","","MV_PAR09",""		,""			,""			,Replicate(" ",nCta)	,"",""			,""			,""			,"","","","","","","","","","","","","","","","","CT1"	,"S","","","",""})
aAdd(aSX1,{"AFA385","10","Até Conta ?"			,"¿A Cuenta ?"				,"To Account ?"			,"MV_CHA","C",nCta	,0,0,"G","","MV_PAR10",""		,""			,""			,Replicate("Z",nCta)	,"",""			,""			,""			,"","","","","","","","","","","","","","","","","CT1"	,"S","","","",""})
aAdd(aSX1,{"AFA385","11","Da Data aquisição ?"	,"¿De Fecha adquisición ?"	,"From Acquis. Date ?"	,"MV_CHB","D",08	,0,0,"G","","MV_PAR11",""		,""			,""			,"01/01/80"				,"",""			,""			,""			,"","","","","","","","","","","","","","","","",""	,"S","","","",""})
aAdd(aSX1,{"AFA385","12","Até Data aquisição ?"	,"¿A Fecha adquisición ?"	,"To Acquis. Date ?"	,"MV_CHC","D",08	,0,0,"G","","MV_PAR12",""		,""			,""			,"31/12/14"				,"",""			,""			,""			,"","","","","","","","","","","","","","","","",""	,"S","","","",""})

//REL. PROCESSO DE AJUSTE AO VALOR JUSTO POSITIVO/NEGATIVO SOCIETARIO
If FindFunction("AFR385Perg")
	AFR385Perg()  //ja estava desenvolvido no relatorio
EndIf

Aadd(aSX1,{"AFA060C","01","Código Base de"		,"De codigo base"	,"From Base Code"		,"MV_CH1","C",10,0,0,"G","","MV_PAR01",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","","SN1"	,"S","",".AFA060C01.","",""})
Aadd(aSX1,{"AFA060C","02","Item de"				,"De item"			,"From Item"			,"MV_CH2","C",04,0,0,"G","","MV_PAR02",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","",""		,"S","",".AFA060C02.","",""})
Aadd(aSX1,{"AFA060C","03","Código Base até"		,"A codigo base"	,"To Base Code"			,"MV_CH3","C",10,0,0,"G","","MV_PAR03",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","","SN1"	,"S","",".AFA060C03.","",""})
Aadd(aSX1,{"AFA060C","04","Item até"			,"A Item"			,"Item to"				,"MV_CH4","C",04,0,0,"G","","MV_PAR04",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","",""		,"S","",".AFA060C04.","",""})
Aadd(aSX1,{"AFA060C","05","Grupo de"			,"De Grupo"			,"From Group"			,"MV_CH5","C",04,0,0,"G","","MV_PAR05",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","","SNG"	,"S","",".AFA060C05.","",""})
Aadd(aSX1,{"AFA060C","06","Grupo até"			,"A Grupo"			,"To Group"				,"MV_CH6","C",04,0,0,"G","","MV_PAR06",""		,""			,""			,"","",""			,""			,""				,"","","","","","","","","","","","","","","","","SNG"	,"S","",".AFA060C06.","",""})
Aadd(aSX1,{"AFA060C","07","Mostra Lanc Contab"	,"Muestra Asientos"	,"Display Acc. Entry"	,"MV_CH7","N",01,0,2,"C","","MV_PAR07","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"			,"","","","","","","","","","","","","","","","",""		,"S","",".AFA060C07.","",""})
Aadd(aSX1,{"AFA060C","08","Aglut Lancamentos"	,"Agrupa Asientos"	,"Group Entries"		,"MV_CH8","N",01,0,2,"C","","MV_PAR08","Sim"	,"Si"		,"Yes"		,"","","Nao"		,"No"		,"No"			,"","","","","","","","","","","","","","","","",""		,"S","",".AFA060C08.","",""})
Aadd(aSX1,{"AFA060C","09","Cancelamento"		,"Anulacion"		,"Cancellation"			,"MV_CH9","N",01,0,1,"C","","MV_PAR09","Filial"	,"Sucursal"	,"Branch"	,"","","Contábil"	,"Contable"	,"Accounting"	,"","","","","","","","","","","","","","","","",""		,"S","",".AFA060C09.","",""})

Aadd(aSX1,{"AFA060D" ,"01","Tipo Transferencia "			,"Tipo Transferencia"					,"Type Transfer"				,"mv_ch1"	,"N"	,1	,0	 ,3		,"C" ,""	,"mv_par01" ,"Fisica"	,"Fisica"	,"Physical"	,""				,""	 ,"Contabil","Contable"	,"Accounting"	,""		,""	 ,"Ambas"	,"Ambos","Both"	,""	 ,""	,"","",""	,""		,""	 ,""	,""	 ,""	,""	 ,""	,"S"	,""		,""	 ,""	,""})

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])

		if ! dbSeek( Padr( aSX1[i,1] , Len( X1_GRUPO ) , ' ' ) + aSX1[i,2] )

			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0035) // //"Atualizando Perguntas de Relatorios..."
		EndIf
	EndIf
Next i

If lSX1
	cTexto += STR0036+CRLF //"Incluidas novas perguntas no SX1."
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX2 ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath		:= ""
Local cNome		:= ""
Local cEmpr     := '' 
Local cFilSN3   := ""
Local cUniSN3   := ""
Local cEmpSN3   := ""

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
EndIf

// Busca o compartilhamento da tabela SN3 para as novas tabelas terem o mesmo compartilhamento
dbSelectArea("SX2")
dbSetOrder(1)
MsSeek("SN3")
cFilSN3	:= SX2->X2_MODO
If SX2->(FieldPos("X2_MODOUN")) > 0
	cUniSN3	:= SX2->X2_MODOUN
EndIf
If SX2->(FieldPos("X2_MODOEMP")) > 0
	cEmpSN3	:= SX2->X2_MODOEMP
EndIf

// Tabela SNV
aAdd( aSX2, {'SNV',"\DADOSADV\",'SNV990','Rateio Desp. Deprec. Ativo','Prorrateo Gast.Deprec.Activo','Asset Depr.Exp.Apport.',0,cFilSN3,'','','S','NV_FILIAL+NV_CODRAT+NV_REVISAO+NV_SEQUEN',cUniSN3,cEmpSN3} )

// Tabela SNW
aAdd( aSX2, {'SNW',"\DADOSADV\",'SNW990','SLD. MOV. RATEIO DEPREC. DIA','SAL. MOV. PROR DEPREC. DIA','DAY.DEP.APP.MOV.BLC',0,cFilSN3,'','','S','NW_FILIAL+NW_NIV01+NW_NIV02+NW_NIV03+NW_NIV04+DTOS(NW_DTSALD)+NW_TPSALDO+NW_MOEDA',cUniSN3,cEmpSN3} )

// Tabela SNX
aAdd( aSX2, {'SNX',"\DADOSADV\",'SNX990','MOV. RATEIO DE DEPRECIACAO','MOV. PROR. DE DEPRECIACION','DEPREC.APPORT.MOV.',0,cFilSN3,'','','S','NX_FILIAL+NX_IDMOV+NX_CODRAT+NX_REVISAO+NX_SEQUEN+NX_NIV01+NX_NIV02+NX_NIV03+NX_NIV04+DTOS(NX_DTMOV)+NX_TPSALDO+NX_MOEDA',cUniSN3,cEmpSN3} )

// Tabela SNY
aAdd( aSX2, {'SNY',"\DADOSADV\",'SNY990','SLD. MOV. RATEIO DEPREC MES','SALD. MOV. PROR DEPREC MES','MTH.DEP.APP.MOV.BLC',0,cFilSN3,'','','S','NY_FILIAL+NY_NIV01+NY_NIV02+NY_NIV03+NY_NIV04+DTOS(NY_DTSALD)+NY_TPSALDO+NY_MOEDA',cUniSN3,cEmpSN3} )

//Tabela FNA
aAdd( aSX2, {'FNA',"\DADOSADV\",'FNA990','Movimentos de Produção','Movimientos de Produccion','Production Transactions',0,cFilSN3,'','','S','FNA_FILIAL+FNA_IDMOV+FNA_ITMOV+FNA_MOEDA+FNA_OCORR',cUniSN3,cEmpSN3} )

//Criação da Tabela FNG - ITENS DOS GRUPOS DE BENS
aAdd( aSX2, {"FNG", "\DADOSADV\", "FNG990", "ITENS DO GRUPO DE BENS","ITEMS DE GRUPOS DE BIENES","ITEMS OF ASSETS GROUP",0,"E","","","S","FNG_FILIAL+FNG_GRUPO+FNG_TIPO+FNG_TPSALD","E", "E" })

//Exemplo:
//AADD(aSX2, {})
Aadd(aSX2,{"SNH","\DADOSADV\","SNH990","Taxas Regulamentadas Depreciac", "Tasas Reguladas Depreciacion"  , "Regulated Depreciation Taxes"  , 0, "C", "", "", "S", "NH_FILIAL+NH_CODIGO","E","E"})

Aadd(aSX2,{"SNI","\DADOSADV\","SNI990","Simulacao do Valor Recuperavel", "Simulacion de Vlr. Recuperable", "Simulation of Recover. Value"  , 0, "E", "", "", "S", "NI_FILIAL+NI_PROC","E","E"})
Aadd(aSX2,{"SNJ","\DADOSADV\","SNJ990","Movimento do valor recuperavel", "Movimiento valor recuperable", "Transac. of recover. value"  , 0, "E", "", "", "S", "NJ_FILIAL+NJ_PROC+NJ_ITEM","E","E"})
aAdd(aSX2,{'SNQ',"\DADOSADV\",'SNQ990','Simulação da Depreciação','Simulação da Depreciação','Simulação da Depreciação',0,'C','','','S','',"E","E"} )
aAdd(aSX2,{'SNR',"\DADOSADV\",'SNR990','Modificadores de Simulac Depr','Modificadores de Simulac Depr','Modificadores de Simulac Depr',0,'C','','','S','',"E","E"} )
aAdd(aSX2,{'SNS',"\DADOSADV\",'SNS990','Movimentos de Simulacao','Movimentos de Simulacao','Movimentos de Simulacao',0,'E','','','S','',"E","E"} )
aadd(aSX2,{"SN0","\DADOSADV\","SN0990","Dados Auxiliares ATF"   ,"Dados Auxiliares ATF"   ,"Dados Auxiliares ATF"  	,0,"E","","","S","N0_FILIAL+N0_TABELA+N0_CHAVE","E","E"})
aAdd(aSX2,{"SNO","\DADOSADV\","SNO990","Cadastro de Bens de Terceiros" ,"Registro de Bienes de Terceros","Regist. of Third Party Goods" ,0,"E","","","S","NO_FILIAL+NO_CODIGO+NO_SEQ"  ,"C","C"})
aAdd(aSX2,{"SNP","\DADOSADV\","SNP990","Cadastro de Bens em Terceiros" ,"Registro de Bienes de Terceros","Regist. of Third Party Goods" ,0,"E","","","S","NP_FILIAL+NP_CODIGO+NP_SEQ"  ,"C","C"})

#IFDEF TOP
// Nova Tabela SNZ - Rastreabilidade de Ativos
AADD(aSX2,{"SNZ","\DADOSADV\","SNZ990","Rastreabilidade de Ativos","Traceability of Fixed Assets","La trazabilidad activos fijos",0,"E","","","S","","E","E"})
#ENDIF

// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AADD(aSX2,{'SNK',"\DADOSADV\","SNK990",'Configuração do grupo de bens','Configur. del grupo de bienes','Configuration assets group',0,"E","","","S",'NK_FILIAL+NK_GRUPO+NK_CAMPO',"E","E"})
AADD(aSX2,{'SNN',"\DADOSADV\","SNN990",'PLANEJAMENTO DE AQUISICOES','PLANEJAMENTO DE AQUISICOES','PLANEJAMENTO DE AQUISICOES',0,"E","","","S",'',"E","E"})

//Criação da Tabela SNM - Documentos de movimentações
aAdd( aSX2, { "SNM", "\DADOSADV\", "SNM990", "Documentos de Movimentações", "Documentos de Movimientos", "Transactions Movements", 0, "E", "", "", "S", "NM_FILIAL+NM_CODIGO+NM_CBASE+NM_ITEM+NM_TIPO", "E", "E" } )

//Criação da Tabela SNL - Cadastro de Locais
aAdd( aSX2, { "SNL", "\DADOSADV\", "SNL990", "Cadastro de Locais", "Archivo de Locales", "Places Registration", 0, "C", "", "", "S", "NL_FILIAL+NL_CODIGO", "C", "C" } )

//criacao da tabela de valor de ajuste positivo/negativo societario
Aadd(aSX2,{"FNY","\DADOSADV\","FNY990","Ajuste Positivo/Negativo Societario", "Ajuste Positivo/Negativo Societario", "Ajuste Positivo/Negativo Societario"  , 0, "E", "", "", "S", "FNY_FILIAL+FNY_PROCID","E","E"})
Aadd(aSX2,{"FNZ","\DADOSADV\","FNZ990","Mov.Ajuste Positivo/Negativo Societ", "Mov.Ajuste Positivo/Negativo Societ", "Mov.Ajuste Positivo/Negativo Societ"  , 0, "E", "", "", "S", "FNZ_FILIAL+FNZ_PROCID+FNZ_ITEM","E","E"})

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
MsSeek("AK1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc(STR0037) //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

#IFNDEF TOP
//se atualizou dicionario com tabela SNZ tem q excluir - pois SNZ eh somente TOP
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("SNZ")
	RecLock( "SX2", .F.)
	dbDelete()
	dbCommit()
	MsUnLock()
EndIf
#ENDIF

If ATFUpdField("SX2", 1, "SN5", "X2_UNICO", "N5_FILIAL+N5_CONTA+DTOS(N5_DATA)+N5_TIPO+N5_TPBEM+N5_TPSALDO")
	lSX2 := .T.
	cAlias += "/SN5"
EndIf
AADD(aArqUpd,"SN5")

If ATFUpdField("SX2", 1, "SN6", "X2_UNICO", "N6_FILIAL+N6_CONTA+N6_CCUSTO+N6_SUBCTA+DTOS(N6_DATA)+N6_TIPO+N6_TPBEM+N6_TPSALDO")
	lSX2 := .T.
	cAlias += "/SN6"
EndIf
AADD(aArqUpd,"SN6")

If ATFUpdField("SX2", 1, "SNA", "X2_UNICO", "NA_FILIAL+NA_CONTA+NA_CCUSTO+NA_SUBCTA+NA_CLVL+DTOS(NA_DATA)+NA_TIPO+NA_TPBEM+NA_TPSALDO")
	lSX2 := .T.
	cAlias += "/SNA"
EndIf
AADD(aArqUpd,"SNA")

If ATFUpdField("SX2", 1, "SN2", "X2_UNICO", "N2_FILIAL+N2_CBASE+N2_ITEM+N2_TIPO+N2_SEQ+N2_SEQUENC")
	lSX2 := .T.
	cAlias += "/SN2"
EndIf
AADD(aArqUpd,"SNA")

If ATFUpdField("SX2", 1, "SNC", "X2_UNICO", "NC_FILIAL+NC_CONTA+NC_CCUSTO+DTOS(NC_DATA)+NC_TIPO+NC_TPBEM+NC_TPSALDO")
	lSX2 := .T.
	cAlias += "/SNC"
EndIf
AADD(aArqUpd,"SNC")

/*
 * Atualização do índice dos movimentos de redução de valor recuperável, considerando o tipo de saldo no processo
 */
If ATFUpdField("SIX", 1, "SNJ2", "CHAVE", "NJ_FILIAL+NJ_PROC+NJ_BEM+NJ_ITEM+NJ_TPSALDO")
	ATFUpdField("SIX", 1, "SNJ2", "DESCRICAO", "Processo+Cod.Bem+Item+Tipo Saldo")
	ATFUpdField("SIX", 1, "SNJ2", "DESCSPA", "Proceso+Cod.Bien+Item+Tipo Saldo")
	ATFUpdField("SIX", 1, "SNJ2", "DESCENG", "Process+Assent Code+Item+Balance Type")
	lSX2 := .T.
	cAlias += "/SNJ"
EndIf
AADD(aArqUpd,"SNJ")
If lSX2
	cTexto += STR0053+cAlias+CRLF //"Incluidas novas perguntas no SX1."
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX3 ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

/*
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!									ATENÇÃO									!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!! Ao criar novos campos na tabela SN3, é necessário adicionar o campo ao array aN3matriz na !!
!! função ATFORDESN3																	     !!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/


Local aSX3   	:= {}
Local aSX3Del  	:= {}
Local aEstrut	:= {}
Local aSX3Ordem := {} // Redefine apenas a ordem dos campos informado no array
Local i      	:= 0
Local j      	:= 0
Local lSX3		:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cAliasAux := ''
Local nI		:= 0 
Local aArea  	:= GetArea()
Local aAreaSX3	:= {}  
Local aSX3Alter := {}
Local nTamFil 	:= AtfTamSXG( "033", TamSX3( "E2_FILIAL" )[1] )[1]
Local nTamLocBem:= AtfTamSXG( "058", 6)[1]
Local nTamConta:= AtfTamSXG( "003", 20)[1]
Local nTamCCusto:= AtfTamSXG( "004", 9)[1]
Local nTamITCtb:= AtfTamSXG( "005", 9)[1]
Local nTamClVlr:= AtfTamSXG( "006", 9)[1]
Local nTamNota := AtfTamSXG( "018", 9)[1]
Local nTamCli := AtfTamSXG( "001", 6)[1]
Local nTamLoj := AtfTamSXG( "002", 2)[1]
Local nTamProd := AtfTamSXG( "030", 15)[1]
Local cEntidades := ""
Local nQtdEnt  := 0
Local cGrpNum  := ""
Local cFilCT0  := ""

Local aSX3Copia	:= {}
Local cNewOrdem	:= ""

// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
aSX3Copia := {	{"CT5_FILIAL"}, {"N1_CBASE"}, {"CT5_HIST"}, {"CTS_CODPLA"}, {"CTS_CTASUP"}} // 1- campo filial, 2-campo obrigatorio, 3-campo nao visivel, 4-campo nao visivel obrigatorio

SX3->( DbSetOrder(2) )
For i := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[i,1]) )
	Aadd( aSX3Copia[i], SX3->X3_USADO )
	Aadd( aSX3Copia[i], SX3->X3_RESERV )
Next

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

/* Identificando os campos do SX3 na matriz aEstrut
01-X3_ARQUIVO  02-X3_ORDEM	  03-X3_CAMPO    04-X3_TIPO     05-X3_TAMANHO  06-X3_DECIMAL  07-X3_TITULO  08-X3_TITSPA
09-X3_TITENG   10-X3_DESCRIC  11-X3_DESCSPA  12-X3_DESCENG  13-X3_PICTURE  14-X3_VALID    15-X3_USADO   16-X3_RELACAO
17-X3_F3       18-X3_NIVEL    19-X3_RESERV   20-X3_CHECK    21-X3_TRIGGER  22-X3_PROPRI   23-X3_BROWSE  24-X3_VISUAL
25-X3_CONTEXT  26-X3_OBRIGAT  27-X3_VLDUSER  28-X3_CBOX     29-X3_CBOXSPA  30-X3_CBOXENG  31-X3_PICTVAR 32-X3_WHEN
33-X3_INIBRW   34-X3_GRPSXG   35-X3_FOLDER   36-X3_PYME
*/
                    
If cPaisLoc $ "ARG|COS"
       // Tabela SN3
       //Alteracao dos campos, inclusao na validacao da funcao AF010VLAEC() --> Funcao exclusiva para Argentina e Costa Rica
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TXDEPR1'),'N3_TXDEPR1','N',8,4,'Tx.An.Depr.1','Ts.An.Depr.1','Dep.An.Rt.1' ,'Taxa Anual Depreciação 1','Tasa Anual Depreciacion1' ,'Depreciat.Annual Rate 1','@E 999.9999',"AF010TAXA() .AND. Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,   Chr(154) + Chr(192),'','S','','N','','','','','','','','','','','','','S'} )
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TXDEPR2'),'N3_TXDEPR2','N',8,4,'Tx.An.Depr.2','Ts.An.Depr.2','Dep.An.Rt.2' ,'Taxa Anual Depreciação 2','Tasa Anual Depreciacion 2','Depreciat.Annual Rate 2','@E 999.9999',"Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1, Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TXDEPR3'),'N3_TXDEPR3','N',8,4,'Tx.An.Depr.3','Ts.An.Depr.3','Dep.Ann.Rt.3','Taxa Anual Depreciação 3','Tasa Anual Depreciacion 3','Depreciat.Annual Rate 3','@E 999.9999',"Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1, Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TXDEPR4'),'N3_TXDEPR4','N',8,4,'Tx.An.Depr.4','Ts.An.Depr.4','Dep.Ann.Rt.4','Taxa Anual Depreciação 4','Tasa Anual Depreciacion 4','Depreciat.Annual Rate 4','@E 999.9999',"Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1, Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TXDEPR5'),'N3_TXDEPR5','N',8,4,'Tx.An.Depr.5','Ts.An.Depr.5','Depr.An.Rt.5','Taxa Anual Depreciação 5','Tasa Anual Depreciacion 5','Depreciat.Annual Rate 5','@E 999.9999',"Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1, Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
       aAdd( aSX3Alter, {'SN3',ProxSX3("SN3",'N3_TPDEPR') ,'N3_TPDEPR' ,'C',1,0,'Tipo deprec.','Tipo deprec' ,'Type deprec' ,'Tipo de depreciação'     ,'Tipo de depreciacion'     ,'Type of depreciation'   ,'@!'         ,"Vazio() .Or. IiF(FindFunction('AF010AVTIP'),AF010AVTIP(M->N3_TPDEPR),.T.) .AND. Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',0,       Chr(254) + Chr(192),'','','','N','A','R','','',"#AdmCBGener(xFilial('SN0'),'SN0','04','01')","#AdmCBGener(xFilial('SN0'),'SN0','04','01')","#AdmCBGener(xFilial('SN0'),'SN0','04','01')",'','','','','','S'} )
EndIf

// Tabela Sie
If cPaisLoc == "PAR"	
	aAdd( aSX3, {'SIE',ProxSX3("SIE",'IE_INDBAIX'),'IE_INDBAIX','N',10,4,'Indice Baixa','Indice baja','Lower Index','Indice Baixa','Indice de baja','Lower Index','@R 99,999.9999                               ','','€€€€€€€€€€€€€€ ','','',1,'þA','','','U','S','A','R','','','','','','','','','','',''} )
Endif	

//Rateio
aAdd( aSX3Alter, {'SN3',ProxSX3("SN3","N3_RATEIO"),'N3_RATEIO','C',1,0,'Rateio','Prorrateo','Proration','Rateio? S/N','¿Prorrateo ? S/N','Proration ? Y/N','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'2'",'',1,       Chr(254) + Chr(192),'','','S','N','V','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','',''} )
aAdd( aSX3Alter, {'SN3',ProxSX3("SN3","N3_CODRAT"),'N3_CODRAT','C',12,0,'Cod. Rateio','Cod. Prorrat','Prorat. Code','Codigo do rateio','Codigo del prorrateio','Proration code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,  Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )

	
// Tabela SNV
aAdd( aSX3Alter, {'SNV','01','NV_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial de Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNV','02','NV_CODRAT','C',12,0,'Cod. Rateio','Cod. Prorrat','App.Code','Codigo do Rateio Despesas','Codigo Prorrateo Gastos','Exp.Apport.Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNV','03','NV_REVISAO','C',4,0,'Rev. Rateio','Rev. Prorr.','Appor.Rev.','Revisao do rateio','Revision de prorrateo','Apport.Revision','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(134) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNV','04','NV_SEQUEN','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia de Rateio','Secuencia de Prorrat','Apport.Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(134) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNV','05','NV_STATUS','C',1,0,'Status Rat.','Estat. Prorr','App.Status','Status do Rateio','Estatus del Prorrateo','Apport.Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'1'",'',1,	Chr(134) + Chr(192),'','','','N','V','R','','','1=Disponivel;2=Pendente Classificacao;3=Ativo;4=Baixado;5=Finalizado','1=Disponible;2=Pendiente Clasificacion;3=Activo;4=Dado de baja;5=Finalizado','1=Available;2=Pending Classification;3=Asset;4=Posted;5=Concluded','','','','','','S'} )
aAdd( aSX3Alter, {'SNV','06','NV_PERCEN','N',6,2,'Percentual','Porcentaje','Percentage','Percentual Ratear','Porcentaje Prorratear','Apportionment Percentage','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNV','07','NV_CC','C',nTamCCusto,0,'C. Custo','C. Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','Vazio() .Or. CTB105CC()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTT',1,	Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','004','','S'} )
aAdd( aSX3Alter, {'SNV','08','NV_CONTA','C',nTamConta,0,'C Contabil','Cta Contable','Ledger Acct.','Conta Contabil','Cuenta Contable','Ledger Account','@!','Vazio().or. Ctb105Cta()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CT1',1,	Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNV','09','NV_ITEMCTA','C',nTamITCtb,0,'Item Conta','Item Cuenta','Ledg.Item','Item da Conta Contabil','Item de la Cta Contable','Ledger Acct.Item','@!','Vazio().Or. Ctb105Item()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTD',1,	Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','005','','S'} )
aAdd( aSX3Alter, {'SNV','10','NV_CLVL','C',nTamClVlr,0,'Classe Valor','Clase Valor','Val.Catg.','Classe Valor Contabil','Clase Val. Contable','Acct.Value Categ.','@!','Vazio().Or. Ctb105ClVl()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTH',1,	Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','006','','S'} )
aAdd( aSX3Alter, {'SNV','11','NV_MSBLQL','C',1,0,'Bloqueado?','¿Bloqueado? ','Blocked?','Registro bloqueado','Registro bloqueado','Record blocked','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'2'",'',1,	Chr(132) + Chr(128),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S'} )
	
	
// Tabela SNW
aAdd( aSX3Alter, {'SNW','01','NW_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial de Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','','R','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNW','02','NW_DTSALD','D',8,0,'Data Saldo','Fecha Saldo','Blc.Date','Data do Saldo','Fecha del Saldo','Balance Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNW','03','NW_TPSALDO','C',1,0,'Tipo Saldo','Tipo Saldo','Tp.Blc.','Tipo de Saldo','Tipo de Saldo','Type of Balance','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNW','04','NW_MOEDA','C',2,0,'Moeda','Moneda','Currency','Moeda do Saldo','Moneda del Saldo','Balance Currency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNW','05','NW_VLRSALD','N',16,4,'Valor Saldo','Valor Saldo','Blc.Value','Valor do Saldo','Valor del Saldo','Balance Value','@E 99,999,999,999.9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )

aAdd( aSX3Alter, {'SNW','06','NW_NIV01','C',nTamConta,0,'Nivel 01','Nivel 01','Level 1','Entidade contabil nivel 1','Ente contable nivel 1','Acct.Entity Level 1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNW','07','NW_NIV02','C',nTamCCusto,0,'Nivel 02','Nivel 02','Level 2','Entidade contabil nivel 2','Ente contable nivel 2','Acct.Entity Level 2','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','004','','S'} )
aAdd( aSX3Alter, {'SNW','08','NW_NIV03','C',nTamITCtb,0,'Nivel 03','Nivel 03','Level 3','Entidade contabil Nivel 3','Ente contable nivel 3','Acct.Entity Level 3','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','005','','S'} )
aAdd( aSX3Alter, {'SNW','09','NW_NIV04','C',nTamClVlr,0,'Nivel 04','Nivel 04','Level 4','Entidade contabil nivel 4','Ente contable nivel 4','Acct.Entity Level 4','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','006','','S'} )
// Cria NOVOS campos para tabelas de rateio caso possua entidades adicionais (CTBWIZENT)
cAliasAux:= cAlias
cAlias   := 'SNW'
DbSelectArea('CT0')
cFilCT0  := CT0_FILIAL
SET FILTER TO CT0->CT0_FILIAL == cFilCT0	//Para CT0 exclusiva, filtra somente a filial processada para executar dbEval
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For nI := 5 to nQtdEnt
		cEntidades := Substr(cAlias,2,2)+"_NIV" + StrZero(nI,TamSx3("CT0_ID")[1])//	+"+"
	 		If (cAlias)->(FieldPos(cEntidades)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
				Do Case //Obtencao do nro do grupo
					Case nI == 5  //Entidade 05
						cGrpNum := "040"
					Case nI == 6  //Entidade 06
						cGrpNum := "042"
					Case nI == 7  //Entidade 07
						cGrpNum := "043"
					Case nI == 8  //Entidade 08
						cGrpNum := "044"
					Case nI == 9  //Entidade 09
						cGrpNum := "045"
				EndCase
				Aadd(aSX3Alter,{'SNW',"00",'NW_NIV' + cValToChar(StrZero(nI,2,0)),'C',TamSXG(cGrpNum)[1],0,"Nivel " + cValToChar(StrZero(nI,2,0)), "Nivel " + cValToChar(StrZero(nI,2,0)) ,"Level " + cValToChar(StrZero(nI,2,0))," Nivel Ent. " + cValToChar(StrZero(nI,2,0)),"Nivel Ente. " + cValToChar(StrZero(nI,2,0)),"Level Entity " + cValToChar(StrZero(nI,2,0)),"@!","CTB105EntC(,M->NW_NIV" + cValToChar(StrZero(nI,2,0))+',,"' + cValToChar(StrZero(nI,2,0))+'")','€€€€€€€€€€€€€€ ',"","",1,Chr(150) + Chr(192),"","","S","","","","","","","","","","","",cGrpNum,"","S"})
			EndIf
	Next nI
EndIf
nQtdEnt := 0
CT0->(dbClearFilter())

// Tabela SNX
aAdd( aSX3Alter, {'SNX','01','NX_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial de Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNX','02','NX_IDMOV','C',10,0,'ID Movimento','ID Movimient','Mov.Date','ID do Movimento','ID del Movimiento','Mov.Date','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','03','NX_DTMOV','D',8,0,'Dt Movimento','Fcha Movto.','Mov.Date','Data do movimento','Fecha del movimiento','Mov.date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','04','NX_CODRAT','C',12,0,'Cod. Rateio','Cod Prorrat','Apport. Code','Codigo do Rateio Despesas','Codigo Prorrat Gastos','Expense Apportionment Cd','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','05','NX_REVISAO','C',4,0,'Rev. Rateio','Rev Prorrat','Apport. Rev.','Revisao do rateio','Revision del Prorrateo','Apportionment Review','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','06','NX_SEQUEN','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia de Rateio','Secuencia Prorrateo','Apport.Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','07','NX_MOEDA','C',2,0,'Moeda','Moneda','Currency','Moeda da operacao','Moneda de operacion','Oper.Currency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','08','NX_VLRBASE','N',16,4,'Valor Base','Valor Base','Base Value','Valor base para rateio','Valor Base Prorrateo','Base Value for Apport.','@E 99,999,999,999.9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','09','NX_VLRMOV','N',16,4,'Valor Mov.','Valor Mov.','Mov.Vl.','Valor de movimentacao','Valor de movimiento','Movement Value','@E 99,999,999,999.9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','10','NX_TPDEPR','C',1,0,'Met. Deprec.','Met. Deprec.','Depr. Met.','Metodo de depreciacao','Metodo de depreciacion','Depreciation Method','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNX','11','NX_TPSALDO','C',1,0,'Tipo Saldo','Tipo Saldo','Tp.Blc.','Tipo de saldo','Tipo de saldo','Type of Balance','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
	
aAdd( aSX3Alter, {'SNX','12','NX_NIV01','C',nTamConta,0,'Nivel 01','Nivel 01','Level 1','Entidade Contabil Nivel 1','Ente Contable Nivel 1','Acct.Entity Level 1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNX','13','NX_NIV02','C',nTamCCusto,0,'Nivel 02','Nivel 02','Level 2','Entidade Contabil Nivel 2','Ente Contable Nivel 2','Acct.Entity Level 2','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','004','','S'} )
aAdd( aSX3Alter, {'SNX','14','NX_NIV03','C',nTamITCtb,0,'Nivel 03','Nivel 03','Level 3','Entidade Contabil Nivel 3','Ente Contable Nivel 3','Acct.Entity Level 3','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','005','','S'} )
aAdd( aSX3Alter, {'SNX','15','NX_NIV04','C',nTamClVlr,0,'Nivel 04','Nivel 04','Level 4','Entidade Contabil Nivel 4','Ente Contable Nivel 4','Acct.Entity Level 4','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','006','','S'} )
// Cria NOVOS campos para tabelas de rateio caso possua entidades adicionais (CTBWIZENT)
cAlias := 'SNX'
SET FILTER TO CT0->CT0_FILIAL == cFilCT0
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For nI := 5 to nQtdEnt
			cEntidades := Substr(cAlias,2,2)+"_NIV" + StrZero(nI,TamSx3("CT0_ID")[1])
	 		If (cAlias)->(FieldPos(cEntidades)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
				Do Case //Obtencao do nro do grupo
					Case nI == 5  //Entidade 05
						cGrpNum := "040"
					Case nI == 6  //Entidade 06
						cGrpNum := "042"
					Case nI == 7  //Entidade 07
						cGrpNum := "043"
					Case nI == 8  //Entidade 08
						cGrpNum := "044"
					Case nI == 9  //Entidade 09
						cGrpNum := "045"
				EndCase
				Aadd(aSX3Alter,{'SNX',"00",'NX_NIV' + cValToChar(StrZero(nI,2,0)),'C',TamSXG(cGrpNum)[1],0,"Nivel " + cValToChar(StrZero(nI,2,0)), "Nivel " + cValToChar(StrZero(nI,2,0)) ,"Level " + cValToChar(StrZero(nI,2,0))," Nivel Ent. " + cValToChar(StrZero(nI,2,0)),"Nivel Ente. " + cValToChar(StrZero(nI,2,0)),"Level Entity " + cValToChar(StrZero(nI,2,0)),"@!","CTB105EntC(,M->NX_NIV" + cValToChar(StrZero(nI,2,0))+',,"' + cValToChar(StrZero(nI,2,0))+'")','€€€€€€€€€€€€€€ ',"","",1,Chr(150) + Chr(192),"","","S","","","","","","","","","","","",cGrpNum,"","S"})
			EndIf
	Next nI
EndIf
nQtdEnt := 0
CT0->(dbClearFilter())

// Tabela SNY
aAdd( aSX3Alter, {'SNY','01','NY_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNY','02','NY_DTSALD','D',8,0,'Data Saldo','Fecha Saldo','Blc.Date','Data do Saldo','Fecha del saldo','Balance Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNY','03','NY_TPSALDO','C',1,0,'Tipo Saldo','Tipo Saldo','Tp.Blc.','Tipo de Saldo','Tipo de Saldo','Type of Balance','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNY','04','NY_MOEDA','C',2,0,'Moeda','Moneda','Currency','Moeda do saldo','Moneda del saldo','Balance Currency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNY','05','NY_VLRSALD','N',16,4,'Valor Saldo','Valor Saldo','Blc.Vl.','Valor do Saldo','Valor del Saldo','Balance Value','@E 99,999,999,999.9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )

aAdd( aSX3Alter, {'SNY','06','NY_NIV01','C',nTamConta,0,'Nivel 01','Nivel 01','Level 1','Entidade Contabil Nivel 1','Ente Contable Nivel 1','Acct.Entity Level 1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNY','07','NY_NIV02','C', nTamCCusto,0,'Nivel 02','Nivel 02','Level 2','Entidade contabil Nivel 2','Ente contable Nivel 2','Acct.Entity Level 2','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','004','','S'} )
aAdd( aSX3Alter, {'SNY','08','NY_NIV03','C', nTamITCtb,0,'Nivel 03','Nivel 03','Level 3','Entidade contabil Nivel 3','Ente contable Nivel 3','Level 3 accounting entity','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','005','','S'} )
aAdd( aSX3Alter, {'SNY','09','NY_NIV04','C', nTamClVlr,0,'Nivel 04','Nivel 04','Level 4','Entidade contabil Nivel 4','Ente contable Nivel 4','Acct.Entity Level 4','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','006','','S'} )
// Cria NOVOS campos para tabelas de rateio caso possua entidades adicionais (CTBWIZENT)
cAlias := 'SNY'
SET FILTER TO CT0->CT0_FILIAL == cFilCT0
CT0->(DbEval( {|| nQtdEnt++ } ))
If nQtdEnt > 4
	For nI := 5 to nQtdEnt
			cEntidades := Substr(cAlias,2,2)+"_NIV" + StrZero(nI,TamSx3("CT0_ID")[1])
	 		If (cAlias)->(FieldPos(cEntidades)) == 0	//Verifica se os campos de entidades adicionais sao atualizados
				Do Case //Obtencao do nro do grupo
					Case nI == 5  //Entidade 05
						cGrpNum := "040"
					Case nI == 6  //Entidade 06
						cGrpNum := "042"
					Case nI == 7  //Entidade 07
						cGrpNum := "043"
					Case nI == 8  //Entidade 08
						cGrpNum := "044"
					Case nI == 9  //Entidade 09
						cGrpNum := "045"
				EndCase
				Aadd(aSX3Alter,{'SNY',"00",'NY_NIV' + cValToChar(StrZero(nI,2,0)),'C',TamSXG(cGrpNum)[1],0,"Nivel " + cValToChar(StrZero(nI,2,0)), "Nivel " + cValToChar(StrZero(nI,2,0)) ,"Level " + cValToChar(StrZero(nI,2,0))," Nivel Ent. " + cValToChar(StrZero(nI,2,0)),"Nivel Ente. " + cValToChar(StrZero(nI,2,0)),"Level Entity " + cValToChar(StrZero(nI,2,0)),"@!","CTB105EntC(,M->NY_NIV" + cValToChar(StrZero(nI,2,0))+',,"' + cValToChar(StrZero(nI,2,0))+'")','€€€€€€€€€€€€€€ ',"","",1,Chr(150) + Chr(192),"","","S","","","","","","","","","","","",cGrpNum,"","S"})
			EndIf
	Next nI
EndIf
nQtdEnt := 0
CT0->(dbClearFilter())
CT0->(dbCloseArea())
cAlias	:= cAliasAux

AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_HORA"),"N4_HORA","C",5,0,"Hora","Hora","Hour","Hora","Hora","Hour","99:99","",X3_USADO_EMUSO,"","",0,"","","","S","N","V","R","N","","","","","","","","","","S"})                    
AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_IDMOV"),"N4_IDMOV","C",10,0,"ID Movtos","ID Movtos.","Transc. ID","ID Movimentos","ID movimientos","Transactions ID","@!","","€€€€€€€€€€€€€€€","","",0,"","","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_ORIGEM"),"N4_ORIGEM","C",8,0,"Origem","Origen","Origin","Origem do Movimento","Origen de Movimiento","Movement Origen","@!","","€€€€€€€€€€€€€€€","","",0,"","","","S","N","V","R","N","","","","","","","","","","S"})

//Novos campos para o cancelamento da transferência
AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_GRUPOTR"),"N4_GRUPOTR","C",TamSX3( "NG_GRUPO" )[1],0,"Grupo Trf","Grupo Trf","Grupo Trf","Grupo de origem","Grupo de origem","Grupo de origem","","","€€€€€€€€€€€€€€€","","SNG",0,"","","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_CCUSTOT"),"N4_CCUSTOT","C",TamSX3( "CTT_CUSTO" )[1],0,"Custo Trf","Custo Trf","CCusto Trf","CCusto de origem","CCusto de origem","CCusto de origem","@!","","€€€€€€€€€€€€€€€","","CTT",0,"","","","S","N","V","R","N","","","","","","","","004","","S"})
AADD(aSX3,	{"SN4",ProxSX3("SN4","N4_TAXAPAD"),"N4_TAXAPAD","C",TamSX3( "NH_CODIGO" )[1],0,"Taxa Trf","Taxa Trf","Taxa Trf","Taxa de origem","Taxa de origem","Taxa de origem","@!","","€€€€€€€€€€€€€€€","","SNH",0,"","","","S","N","V","R","N","","","","","","","","","","S"})

If cPaisLoc == "BRA"
    If SX3->(DbSeek("N4_CONTA"))
		If Alltrim(SX3->X3_GRPSXG) == ""
        	RecLock("SX3", .F.)
            SX3->X3_GRPSXG:= "003"
        	MsUnlock()
		Endif
    Endif

ADD(aSX3,	{"SN4",ProxSX3("SN4","N4_CALCPIS"),"N4_CALCPIS","C",1,0,"Calc.PIS?","Calc.PIS?","Calc.PIS?"	,"Calcula PIS/COFINS?"		,"Calcula PIS/COFINS?"		,"Calcula PIS/COFINS?"	,"@!"						,""	,X3_USADO_EMUSO	,"","",1	,X3_RESER	 ,"","","", "", "A","R","","","1=Sim;2=Nao;3=Fracao","1=Si;2=No;3=fraccion","1=Yes;2=No;3=Fraction","","","","","7","S"})

EndIf
//Tipo de saldo
AADD(aSX3Alter,{"SN4",ProxSX3("SN4","N4_TPSALDO"),"N4_TPSALDO","C",1,0,"Tipo Saldo","Tipo Saldo","Tp.Balance","Tipo Saldo","Tipo Saldo","Type of Balance","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SN5",ProxSX3("SN5","N5_TPSALDO"),"N5_TPSALDO","C",1,0,"Tipo Saldo","Tipo Saldo","Tp.Balance","Tipo Saldo","Tipo Saldo","Type of Balance","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SN6",ProxSX3("SN6","N6_TPSALDO"),"N6_TPSALDO","C",1,0,"Tipo Saldo","Tipo Saldo","Tp.Balance","Tipo Saldo","Tipo Saldo","Type of Balance","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SNA",ProxSX3("SNA","NA_TPSALDO"),"NA_TPSALDO","C",1,0,"Tipo Saldo","Tipo Saldo","Tp.Balance","Tipo Saldo","Tipo Saldo","Type of Balance","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SNC",ProxSX3("SNC","NC_TPSALDO"),"NC_TPSALDO","C",1,0,"Tipo Saldo","Tipo Saldo","Tp.Balance","Tipo Saldo","Tipo Saldo","Type of Balance","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})

//Tipo do Bem
AADD(aSX3Alter,{"SN5",ProxSX3("SN5","N5_TPBEM"),"N5_TPBEM","C",2,0,"Tipo Bem","Tipo Bien","Tp Asset","Tipo Bem","Tipo Bien","Asset Type","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SN6",ProxSX3("SN6","N6_TPBEM"),"N6_TPBEM","C",2,0,"Tipo Bem","Tipo Bien","Tp Asset","Tipo Bem","Tipo Bien","Asset Type","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SNA",ProxSX3("SNA","NA_TPBEM"),"NA_TPBEM","C",2,0,"Tipo Bem","Tipo Bien","Tp Asset","Tipo Bem","Tipo Bien","Asset Type","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})
AADD(aSX3Alter,{"SNC",ProxSX3("SNC","NC_TPBEM"),"NC_TPBEM","C",2,0,"Tipo Bem","Tipo Bien","Tp Asset","Tipo Bem","Tipo Bien","Asset Type","@!","",aSX3Copia[03,2],"","",0,aSX3Copia[03,3],"","","S","N","V","R","N","","","","","","","","","","S"})

//			01   , 02  							, 03       		, 04 ,05,06	, 07            , 08            , 09           	, 10							, 11					   		, 12						, 13		 				, 14, 15			 	,16,17,18	,19,20,21,22	,23 , 24,25	,26	,27,28	,29,30,31,32 ,33,34 ,35 ,36
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_CLVRCOA")	,"N3_CLVRCOA"	,"N",13,0	,"Vl.Cor.Acum"	,"Vl.Cor.Acum"	,"Acc.Val.Cor"	,"Valor Correcao Acumulada"		,"Valor Correcion Acumul."		,"Accumulat.Val. Correction","@E 9,999,999,999,999"		,""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_CLVRDEA")	,"N3_CLVRDEA"	,"N",13,0	,"Vl.Dep.Acum"	,"Vl.Dep.Acum"	,"Acc.Val.Dep"	,"Valor Deprec. Acumulada"		,"Valor Deprec. Acumul."		,"Accumulat.Val. Deprec."	,"@E 9,999,999,999,999"		,""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_DTACELE")	,"N3_DTACELE"	,"D",08,0	,"Dt. Acel."	,"Fch Acelerad"	,"Acceler Dt. "	,"Calculo da depr acelerada"	,"Calculo de depr acelerad "	,"Calc. of accelerated depr",""							,""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_VLACEL1")	,"N3_VLACEL1"	,"N",16,2	,"Dep. Acel. M1","Dep. Acel. M1","Acce.Dep. M1"	,"Vlr Dep. Acel. M1        "	,"Vlr Dep. Acel. M1        "	,"Amt. Acce. Dep. M1       ","@E 9,999,999,999,999.99",""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_VLACEL2")	,"N3_VLACEL2"	,"N",16,4	,"Dep. Acel. M2","Dep. Acel. M2","Acce.Dep. M2"	,"Vlr Dep. Acel. M2        "	,"Vlr Dep. Acel. M2        "	,"Amt. Acce. Dep. M2       ","@E 99,999,999,999.9999",""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_VLACEL3")	,"N3_VLACEL3"	,"N",16,4	,"Dep. Acel. M3","Dep. Acel. M3","Acce.Dep. M3"	,"Vlr Dep. Acel. M3        "	,"Vlr Dep. Acel. M3        "	,"Amt. Acce. Dep. M3       ","@E 99,999,999,999.9999",""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_VLACEL4")	,"N3_VLACEL4"	,"N",16,4	,"Dep. Acel. M4","Dep. Acel. M4","Acce.Dep. M4"	,"Vlr Dep. Acel. M4        "	,"Vlr Dep. Acel. M4        "	,"Amt. Acce. Dep. M4       ","@E 99,999,999,999.9999",""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN3",ProxSX3("SN3","N3_VLACEL5")	,"N3_VLACEL5"	,"N",16,4	,"Dep. Acel. M5","Dep. Acel. M5","Acce.Dep. M5"	,"Vlr Dep. Acel. M5        "	,"Vlr Dep. Acel. M5        "	,"Amt. Acce. Dep. M5       ","@E 99,999,999,999.9999",""	,"€€€€€€€€€€€€€€€"	,"","",1	,"‚A","","","S"	,"N","A","R","","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_CIAP") 		,"N1_CIAP"		,"C",1,0	,"Gera CIAP?"	,"Gera CIAP?"	,"Gera CIAP?"	,"Define se gera reg. CIAP"		,"Define se gera reg. CIAP"		,"Define se gera reg. CIAP"	,"@!"						,""	,"€€€€€€€€€€€€€€€"	,"'2'","",1	,""	 ,"","","","","","V","","","1=Sim;2=Nao","","","","","","","3","S"})

////////////
//01.06.2009
//Inclusao de novos campos no ativo fixo para uso do DIOPS - Documento de Informacao das Operadoras de Planos de Saude
aAdd(aSX3,{"SN1",ProxSX3("SN1","N1_CODCUSD"),"N1_CODCUSD","C",20,0,"Cod. Custod.","Cod. Custod.","Cod. Custod.","Codigo Custodia","Codigo Custodia","Codigo Custodia","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","","","","4","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_TPCUSTD"),"N1_TPCUSTD","C",1,0,"Tipo Custod.","Tipo Custod.","Tipo Custod.","Tipo de Custodia","Tipo de Custodia","Tipo de Custodia","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","1=CETIP;2=SELIC;3=CBLC;4=Outros","1=CETIP;2=SELIC;3=CBLC;4=Outros","1=CETIP;2=SELIC;3=CBLC;4=Outros","","","","","4","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_TPBEM"),"N1_TPBEM","C",4,0,"Tipo Bem","Tipo Bem","Tipo Bem","Tipo de Bem","Tipo de Bem","Tipo de Bem","@!","","€€€€€€€€€€€€€€ ","","X5GEGF",1,"†A","","","","","","","","","","","","","","","","4","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_TPOUTR"),"N1_TPOUTR","C",50,0,"Tp. Outros","Tp. Outros","Tp. Outros","Tipo Outros","Tipo Outros","Tipo Outros","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","M->N1_TPCUSTD = '4'","","","4","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_CODRGI"),"N1_CODRGI","C",50,0,"Cod. RGI","Cod. RGI","Cod. RGI","Codigo RGI","Codigo RGI","Codigo RGI","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_NOMCART"),"N1_NOMCART","C",50,0,"Nome Cart.","Nome Cart.","Nome Cart.","Nome do Cartorio","Nome do Cartorio","Nome do Cartorio","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_AREA"),"N1_AREA","N",13,2,"Area","Area","Area","Area m2","Area m2","Area m2","999,999,999,999,999.99","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_REDE"),"N1_REDE","C",1,0,"Rede Prop.","Rede Prop.","Rede Prop.","Rede Propria","Rede Propria","Rede Propria","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","S=Sim;N=Nao","S=Sim;N=Nao","S=Sim;N=Nao","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_LOGIMOV"),"N1_LOGIMOV","C",80,0,"Lograd. Imov.","Lograd. Imov.","Lograd. Imov.","Logradouro do Imovel","Logradouro do Imovel","Logradouro do Imovel","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_NRIMOV"),"N1_NRIMOV","C",20,0,"Nro. Imov.","Nro. Imov.","Nro. Imov.","Numero do Imovel","Numero do Imovel","Numero do Imovel","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_COMIMOV"),"N1_COMIMOV","C",15,0,"Comp. Imov.","Comp. Imov.","Comp. Imov.","Complemento do Imovel","Complemento do Imovel","Complemento do Imovel","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_BAIIMOV"),"N1_BAIIMOV","C",20,0,"B. Imovel","B. Imovel","B. Imovel","Bairro do Imovel","Bairro do Imovel","Bairro do Imovel","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_MUNIMOV"),"N1_MUNIMOV","C",40,0,"Mun. Imov.","Mun. Imov.","Mun. Imov.","Municipio do Imovel","Municipio do Imovel","Municipio do Imovel","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_SIGLAUF"),"N1_SIGLAUF","C",2,0,"UF Imov.","UF Imov.","UF Imov.","UF do Imovel","UF do Imovel","UF do Imovel","@!","ExistCpo('SX5','12'+M->N1_SIGLAUF)","€€€€€€€€€€€€€€ ","","12",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
Aadd(aSX3Alter,{"SN1",ProxSX3("SN1","N1_CEPIMOV"),"N1_CEPIMOV","C",8,0,"Mun. Imov.","Mun. Imov.","Mun. Imov.","Municipio do Imovel","Municipio do Imovel","Municipio do Imovel","@R 99999-999","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","Empty(M->N1_TPCUSTD)","","","5","S"})
//01.06.2009
////////////

// Marca e modelo do ativo - especifico Peru
If cPaisLoc == "PER"
	dbSelectArea( "SX3" )
	SX3->( dbSetOrder( 1 ) )
	SX3->( DbSeek( "SN1" ) )
	While SX3->( !Eof() ) .AND. ALLTRIM(SX3->X3_ARQUIVO) == "SN1"   
		If  ALLTRIM(SX3->X3_CAMPO) $ "N1_MARCA|N1_MODELO|N1_MOEDAQU|N1_TXMOEDA"
			RecLock( "SX3", .F. )
			SX3->( DbDelete() )
			MsUnLock()
	    EndIf
		SX3->( DbSkip() )
	End
	aAdd(aSX3,{"SN1",ProxSX3("SN1","N1_MARCA"),"N1_MARCA","C",12,0,"Marca","Marca","Marca","Marca do Ativo Fixo","Marca del Activo Fijo","Marca","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","S"	,"N","A","R","","",""	,"","","","","",""	,"3","S"})
	aAdd(aSX3,{"SN1",ProxSX3("SN1","N1_MODELO"),"N1_MODELO","C",12,0,"Modelo","Modelo","Modelo","Modelo do Ativo Fixo","Modelo del Activo Fijo","Modelo","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","S"	,"N","A","R","","",""	,"","","","","","","3","S"})
	aAdd(aSX3,{"SN1",ProxSX3("SN1","N1_MOEDAQU"),"N1_MOEDAQU","N",02,0	,"Moeda Aquis.","Moneda Adquis.","Moeda Aquis.", "Moeda de Aquisicao","Moneda de Adquisicion","Moeda de Aquisicao","99","AF010MOED()"	,"€€€€€€€€€€€€€€ ","","",1	,"†A","","","S"	,"N","A","R","","",""	,"","","","","",""	,"1"	,"S"}) 
	aAdd(aSX3,{"SN1",ProxSX3("SN1","N1_TXMOEDA"),"N1_TXMOEDA","N",11,4,"Taxa moeda","Tasa Moneda","Taxa moeda","Taxa da moeda de aquisicao","Tasa de la moneda de adquisicion","Tasa de la moneda de adquisicion","@E 999,999.9999","AF010MOED()","€€€€€€€€€€€€€€ ","","",1,"†A","","","S"	,"N","A","R","","",""	,"","","","","",""	,"1","S"})  
	dbSelectArea( "SX3" )
	SX3->( dbSetOrder( 1 ) )
	SX3->( DbSeek( "SN3" ) )
	While SX3->( !Eof() ) .AND. ALLTRIM(SX3->X3_ARQUIVO) == "SN3"   
		If  ALLTRIM(SX3->X3_CAMPO) == "N3_AUTDEPR"
			RecLock( "SX3", .F. )
			SX3->( DbDelete() )
			MsUnLock()
		EndIf	
		SX3->( DbSkip() )
	End
	aAdd(aSX3,{"SN3",ProxSX3("SN3","N3_AUTDEPR"),"N3_AUTDEPR","C",12,0,"Doc. Autoriz.","Doc. Autoriz.","Doc. Autoriz.","Documento de Autorizacao","Doc. de Autorizacion","Doc. de Autorizacion","@!","","€€€€€€€€€€€€€€ ","","",1,"†A","","","","","","","","","","","","","","","","","S"})				
EndIf
// SNH - Taxas Regulamentadas de Depreciacao
aAdd( aSX3Alter ,{"SNH","01","NH_FILIAL" ,"C", nTamFil,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema "    ,"System Branch"            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"€€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,"033"    ,""    ,"S"  })
aAdd( aSX3 ,{"SNH","02","NH_CODIGO" ,"C", 6,0,"Codigo"      ,"Codigo"      ,"Code"        ,"Codigo da Classif. Fiscal",""                         ,""                         ,"@!"                                           ,"ExistChav('SNH',M->NH_CODIGO) .and. FreeForUse('SNH',M->NH_CODIGO)"                       ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"ƒ€","",""  ,""   ,"S","A","R","S"  ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"INCLUI"                       ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"SNH","03","NH_DESCRI" ,"C",80,0,"Descricao"   ,"Descripcion" ,"Description ","Descricao Classif. Fiscal",""                         ,""                         ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"—€","",""  ,""   ,"S","A","R","S"  ,"texto()"   ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"SNH","04","NH_TAXA"   ,"N", 8,4,"Tx.Depr.An." ,"Tasa"        ,"Tax"         ,"Taxa de depreciacao anual",""                         ,""                         ,"@E 999.9999"                                  ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","","S" ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"A290CanAlt(M->NH_CODIGO)"     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"SNH","05","NH_VIDA"   ,"N", 2,0,"Vida Util"   ,"Vida Util"   ,"Shelf life"  ,"Prazo de vida util"       ,"Plazo de vida util"       ,"Shelf life term"          ,"@E 99"                                        ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","","S" ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"A290CanAlt(M->NH_CODIGO)"     ,""    ,""    ,""    ,"S"  })

// SN1 - Cabecalho da ficha de imobilizado
//           ARQU ,ORD                        , X3_CAMPO   ,TIP,TM,D, X3_TITULO    , X3_TITSPA    , X3_TITENG    , X3_DESCRIC                , X3_DESCSPA                , X3_DESCENG                , X3_PICTURE                                    , X3_VALID                                                                                  , X3_USADO        , X3_RELACAO                    , X3_F3  ,NIVEL,RSRV,CK,TRIG,PROPR,BRW,VIS,CTX,OBRIG, X3_VLDUSER , X3_CBOX                                                                      , X3_CBOXSPA                                                                   , X3_CBOXENG                                                                   ,PICTVAR, X3_WHEN                                                      ,INIBRW,GRPSXG,FOLDER,PYME
aAdd( aSX3 ,{"SN1",ProxSX3("SN1","N1_TAXAPAD"),"N1_TAXAPAD","C", 6,0,"Cod.Tx.Pad." ,"Cod.Tx.Est." ,"Sta.Tx.Cod." ,"Codigo da Classif. Fiscal","Codigo Classific. Fiscal" ,"Fiscal Classification Cod","@!"                                           ,"Vazio() .Or. ExistCpo('SNH',M->N1_TAXAPAD)"                                               ,"€€€€€€€€€€€€€€ ",""                             ,"SNH   ",1    ,"þÀ","","S" ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"A010TxRAlt(M->N1_GRUPO)"                                     ,""    ,""    ,""   ,"S"  })
aAdd( aSX3Alter ,{"SN1",ProxSX3("SN1","N1_TAXAPAD"),"N1_TAXAPAD","C", 6,0,"Cod.Tx.Pad." ,"Cod.Tx.Est." ,"Sta.Tx.Cod." ,"Codigo da Classif. Fiscal","Codigo Classific. Fiscal" ,"Fiscal Classification Cod","@!"                                           ,"Vazio() .Or. ExistCpo('SNH',M->N1_TAXAPAD)"                                               ,"€€€€€€€€€€€€€€ ",""                             ,"SNH   ",1    ,"þÀ","","S" ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"A010TxRAlt(M->N1_GRUPO)"                                     ,""    ,""    ,""   ,"S"  })

If cPaisLoc == "BRA"
	//SPED FISCAL PIS COFINS
	AAdd(aSX3  ,{"SN1",ProxSX3("SN1","N1_DETPATR"),"N1_DETPATR","C",02,0,"Identif.Bem" ,"Identif.Bem" ,"Identif.Bem" ,"Identificacao do Bem"      ,"Identificacao do Bem"    ,"Identificacao do Bem"	   ,"@!"											,"Vazio().OR.ExistCpo('SN0','11'+M->N1_DETPATR)"											,X3_USADO_EMUSO	  ,""							  ,"SN011"   ,1,X3_RESER,"","","S","S","A","R","","","","","","","","","","7","S"})
	AAdd(aSX3  ,{"SN1",ProxSX3("SN1","N1_UTIPATR"),"N1_UTIPATR","C",02,0,"Utiliz.Bem"  ,"Utiliz.Bem"  ,"Utiliz.Bem"  ,"Utilizacao do Bem"         ,"Utilizacao do Bem"       ,"Utilizacao do Bem"	       ,"@!"											,"Vazio().OR.ExistCpo('SN0','12'+M->N1_UTIPATR)"											,X3_USADO_EMUSO	  ,""							  ,"SN012"   ,1,X3_RESER,"","","S","S","A","R","","","","","","","","","","7","S"})
	//novo campo na tabela SN1 para utilizacao na funcao deprecativo - Considera base PIS/COFINS com dados da nota ou dados do bem
	Aadd(aSX3	,{"SN1",ProxSX3("SN1","N1_CBCPIS"),"N1_CBCPIS"	,"C",1,0,"Base PIS/COFINS?"	,"Base PIS/COFINS?"	,"Base PIS/COFINS?"	,"Considera Base PIS/COF?"		,"Considera Base PIS/COF?"		,"Considera Base PIS/COF?"	,"@!"						,""	,X3_USADO_EMUSO	,"","",1	,X3_RESER	 ,"","","", "", "A","R","","","1=Normal;2=Cadastro do Bem","1=Normal;2=Cadastro do Bem","1=Normal;2=Cadastro do Bem","","","","","7","S"})
EndIf
// SNG - Grupo de bens
//           ARQU ,ORD                        , X3_CAMPO   ,TIP,TM,D, X3_TITULO    , X3_TITSPA    , X3_TITENG    , X3_DESCRIC                , X3_DESCSPA                , X3_DESCENG                , X3_PICTURE                                    , X3_VALID                                                                                  , X3_USADO        , X3_RELACAO                    , X3_F3  ,NIVEL,RSRV,CK,TRIG,PROPR,BRW,VIS,CTX,OBRIG, X3_VLDUSER , X3_CBOX                                                                      , X3_CBOXSPA                                                                   , X3_CBOXENG                                                                   ,PICTVAR, X3_WHEN                                                      ,INIBRW,GRPSXG,FOLDER,PYME
Aadd( aSX3Alter,{"SNG",ProxSX3("SNG","NG_VMXDEPR"),"NG_VMXDEPR","N",16,2,"Vl Max Depr" ,"Val Max Depr","Max Depr Vl ","Valor Maximo Depreciacao ","Valor Maximo Depreciacion","Max. Depreciation Value  ","@E 9,999,999,999,999.99"			  			  ,"AF010GRUPO('N3_VMXDEPR')"																 ,"€€€€€€€€€€€€€€ ",""								,""		 ,1	   ,"‚A","",""  ,"S"  ,"S","A","R",""   ,""   		  ,""																     		  ,"" 																			 ,""																			,""		,""														 ,""		,""	   ,"1"	  ,"S"})
Aadd( aSX3Alter,{"SNG",ProxSX3("SNG","NG_TAXAPAD"),"NG_TAXAPAD","C", 6,0,"Cod.Tx.Pad." ,"Cod.Tx.Est." ,"Sta.Tx.Cod." ,"Codigo da Classif. Fiscal","Codigo Classific. Fiscal" ,"Fiscal Classification Cod","@!"                                           ,"Vazio() .Or. ExistCpo('SNH',M->NG_TAXAPAD)"                                               ,"€€€€€€€€€€€€€€ ",""                             ,"SNH   ",1    ,"þÀ","","S" ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                                                      ,""    ,""    ,"3"   ,"S"  })

If cPaisLoc == "BRA"
	//SPED FISCAL PIS COFINS
	AAdd(aSX3,{"SNG",ProxSX3("SNG","NG_DETPATR"),"NG_DETPATR","C",02,0,"Identif.Bem" ,"Identif.Bem" ,"Identif.Bem" ,"Identificacao do Bem"      ,"Identificacao do Bem"    ,"Identificacao do Bem"	   		,"@!"											,"Vazio().OR.ExistCpo('SN0','11'+M->NG_DETPATR)"											,X3_USADO_EMUSO	  ,""							  ,"SN011"   ,1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
	AAdd(aSX3,{"SNG",ProxSX3("SNG","NG_UTIPATR"),"NG_UTIPATR","C",02,0,"Utiliz.Bem"  ,"Utiliz.Bem"  ,"Utiliz.Bem"  ,"Utilizacao do Bem"         ,"Utilizacao do Bem"       ,"Utilizacao do Bem"	       	,"@!"											,"Vazio().OR.ExistCpo('SN0','12'+M->NG_UTIPATR)"											,X3_USADO_EMUSO	  ,""							  ,"SN012"   ,1,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})
EndIf
//11.09.2009
// SN5 - Arquivos de Saldos e Valores, para adequacao aos campos correspondentes na SN3
Aadd(aSX3,{"SN5",ProxSX3("SN5","N5_VALOR1")		,"N5_VALOR1"	,"N",16,2	,"Valor Moeda1"	,"Vlr.Moneda 1"	,"Value Curr.1"	,"Valor Moeda 1"				,"Valor Moneda 1"				,"Value in Currency 1"		,"@E 999,999,999,999.99"	,""	,"€€€€€€€€€€€€€€ "	,"","",1	,"’À","","",""	,"S",""	,""	,"","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN5",ProxSX3("SN5","N5_VALOR2")		,"N5_VALOR2"	,"N",16,4	,"Valor Moeda2"	,"Vlr.Moneda 2"	,"Value Curr.2"	,"Valor Moeda 2"				,"Valor Moneda 2"				,"Value in Currency 2"		,"@E 9,999,999,999.9999"	,""	,"€€€€€€€€€€€€€€ "	,"","",1	,"’À","","",""	,"S",""	,""	,"","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN5",ProxSX3("SN5","N5_VALOR3")		,"N5_VALOR3"	,"N",16,4	,"Valor Moeda3"	,"Vlr.Moneda 3"	,"Value Curr.3"	,"Valor Moeda 3"				,"Valor Moneda 3"				,"Value in Currency 3"		,"@E 9,999,999,999.9999"	,""	,"€€€€€€€€€€€€€€ "	,"","",1	,"’À","","",""	,"S",""	,""	,"","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN5",ProxSX3("SN5","N5_VALOR4")		,"N5_VALOR4"	,"N",16,4	,"Valor Moeda4"	,"Vlr.Moneda 4"	,"Value Curr.4"	,"Valor Moeda 4"				,"Valor Moneda 4"				,"Value in Currency 4"		,"@E 9,999,999,999.9999"	,""	,"€€€€€€€€€€€€€€ "	,"","",1	,"’À","","",""	,"S",""	,""	,"","",""	,"","","","","",""	,""	,"S"})
Aadd(aSX3,{"SN5",ProxSX3("SN5","N5_VALOR5")		,"N5_VALOR5"	,"N",16,4	,"Valor Moeda5"	,"Vlr.Moneda 5"	,"Value Curr.5"	,"Valor Moeda 5"				,"Valor Moneda 5"				,"Value in Currency 5"		,"@E 9,999,999,999.9999"	,""	,"€€€€€€€€€€€€€€ "	,"","",1	,"’À","","",""	,"S",""	,""	,"","",""	,"","","","","",""	,""	,"S"})

// IOA
aAdd( aSX3Alter ,{"SNI","01","NI_FILIAL",	"C", nTamFil,0,	"Filial",			"Sucursal",		"Branch",				"Filial do Sistema",	"Sucursal del Sistema ",	"System Branch",		"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"€€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,"033"    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","02","NI_PROC",		"C", 20,0,	"Processo", 		"Proceso",		"Process",		"Processo",				"Proceso",					"Process",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","03","NI_DTEMIS",	"D", 8,0,	"Data Emis.",		"Fecha Emis.",	"Issue Date	",	"Data da emissao",		"Fecha de emision"    ,		"Issue Date",			""                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","04","NI_DTIOA",		"D", 8,0,	"Data do IOA",		"Fch de IOA",	"IOA Date",		"Data do IOA",			"Fecha de IOA"    ,			"IOA Date",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","05","NI_LA",		"C", 1,0,	"Ident. Lanc.",		"Ident. Asien",	"Entry Id.",	"Ident. Lanc.",			"Ident. Asiento"    ,		"Entry Ident.",			"@!"                                           ,""                                                                                         ,X3_USADO_NAOUSADO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","06","NI_STATUS",	"C", 1,0,	"Status",			"Estatus",		"Status",		"Status",				"Estatus",					"Status",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,"1=Simulacao;2=Efetivacao"                                                ,"1=Simulacao;2=Efetivacao"                                                                              ,"1=Simulacao;2=Efetivacao"                                                                              ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","07","NI_PARAM",		"M", 10,0,	"Parametros"      ,	"Parametros",	"Parameters",	"Parametros",			"Parametros"    ,			"Parameters",			""                                           ,""                                                                                         ,X3_USADO_NAOUSADO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                             ,""                                                                             ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNI","08","NI_ROTINA",	"C", 1,0,	"Rotina",			"Rutina",		"Routine",		"Rotina",				"Rutina",					"Routine",				"@!"                                           ,""                                                                                         ,X3_USADO_NAOUSADO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""        ,"1=Manual;2=Importação"                            ,"1=Manual;2=Importação"                                                      ,"1=Manual;2=Importação"                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })

aAdd( aSX3Alter ,{"SNJ","01","NJ_FILIAL" ,	"C", nTamFil,0,	"Filial",		"Sucursal",		"Branch",		"Filial do Sistema",			"Sucursal del Sistema ",	"System Branch"            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"€€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,"033"    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","02","NJ_PROC",		"C", 20,0,					"Processo", 	"Proceso",		"Process",		"Processo",						"Proceso",					"Process",					"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","03","NJ_ITEM",		"C", 06,0,					"Item Proc.", 	"Item Proc.",	"Proc.Item",	"Item Proc.", 					"Item Proc.",				"Proc.Item",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","04","NJ_BEM",	  	"C", 10,0,					"Cod. Bem",		"Cod. Bien",	"Asset Code",	"Codigo do Bem",				"Codigo del Bien",			"Asset Code",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","05","NJ_ITBEM",   "C", 04,0,					"Item do Bem",	"Item Bien",	"Asset Item",	"Item do Bem",					"Item del Bien",			"Asset Item",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","06","NJ_TIPO",		"C", 02,0,					"Tipo",	"Tipo","Type",	"Tipo","Tipo", "Type",				"@!"                                           ,""                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","07","NJ_VLREC01",	"N", 16,2,					"Valor",		"Valor",		"Value",		"Valor Recuperavel",			"Valor Recuperable",		"Recoverable Value",		"@E 999,999,999,999.99"                        ,"ATFA380VAL(@aHeader,@aCols,@n)                                                                                                  "                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","08","NJ_VLTAX01",	"N", 06,2,					"Taxa",			"Tasa",			"Rate",			"Taxa do Valor Recuperavel",	"Tasa Valor Recuperable",	"Recoverable Value Rate",	"@E 999.99"                                    ,"ATFA380VAL(@aHeader,@aCols,@n)                                                                                                  "                                                                                         ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","09",'NJ_VLACM01',	"N", 16,2,					"Dep Acm",	"Dep Acm", "Dep Acm", "Deprec acum do Valor Rec","Deprec acum do Valor Rec","Deprec acum do Valor Rec",	"@E 999,999,999,999.99" ,""   ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","10",'NJ_VLVEN01',	"N", 16,2,					"Venda",	"Venta", "Sale", "Valor da Venda Moeda 1","Valor da Venta Moneda 1","Sale Value of Currency 1",	"@E 999,999,999,999.99" ,"AF380VREC()"   ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ","11",'NJ_VLORI01',	"N", 16,2,					"Vl Orig",	"Vl Orig", "Orig Value", "Valor Contabil M1","Valor en Libros M1","Accounting Value M1",	"@E 999,999,999,999.99" ,""   ,X3_USADO_EMUSO,""                             ,""      ,1    ,X3_RESER,"",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })
aAdd( aSX3Alter ,{"SNJ",ProxSX3("SNJ","NJ_TPSALDO"),'NJ_TPSALDO',"C",1,0,'Tipo Saldo','Tipo Saldo','Tp.Blc.','Tipo de Saldo','Tipo de Saldo','Type of Balance','@!',"VldTpSald( M->NJ_TPSALDO )",X3_USADO_EMUSO,"'1'","",1,X3_RESER,"",""  ,"S"  ,"S","A","R",""   ,"",'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")','#AdmCBGener(xFilial("SX5"),"SX5","SL","01")','#AdmCBGener(xFilial("SX5"),"SX5","SL","01")',"",""             ,""    ,""    ,""    ,"S"  })

//
// Tabela SNQ
//
aAdd( aSX3Alter, {'SNQ','01','NQ_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01,2],'','',1,aSX3Copia[03,3],'','','S','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'SNQ','02','NQ_CODIGO','C',6,0,'Codigo','Codigo','Codigo','Codigo da Simulacao','Codigo da Simulacao','Codigo da Simulacao','@!','NaoVazio().and.If(INCLUI,ExistChav("SNQ",M->NQ_CODIGO+M->NQ_REVISAO),.T.)',aSX3Copia[02,2],'GETSXENUM("SNQ","NQ_CODIGO")','',0,aSX3Copia[02,3],'','','S','S','A','R','','','','','','','INCLUI','','','','S'} )
aAdd( aSX3, {'SNQ','03','NQ_REVISAO','C',4,0,'Revisao','Revisao','Revisao','Revisao da Simulacao','Revisao da Simulacao','Revisao da Simulacao','@!','NaoVazio().and.AF350Revis(M->NQ_CODIGO,M->NQ_REVISAO)',aSX3Copia[02,2],'','',0,	aSX3Copia[02,3],'','','S','S','A','R','','','','','','','INCLUI','','','','S'} )
aAdd( aSX3, {'SNQ','04','NQ_DATAINI','D',8,0,'Data Inicial','Data Inicial','Data Inicial','Data Inicial','Data Inicial','Data Inicial','@D','',aSX3Copia[03,2],'DDATABASE','',0,aSX3Copia[03,3],'','','S','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','05','NQ_QTDMES','N',3,0,'Qtd. Simulac','Qtd. Simulac','Qtd. Simulac','Quantidade Simulacoes','Quantidade Simulacoes','Quantidade Simulacoes','@E 999','NaoVazio().and.Positivo()',aSX3Copia[03,2],'1','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','06','NQ_GRPBENS','M',10,0,'Grupo','Grupo','Grupo','Grupo de Bens','Grupo de Bens','Grupo de Bens','','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','07','NQ_CCDEPR','M',10,0,'Cta Dep Acum','Cta Dep Acum','Cta Dep Acum','Conta Deprec. Acumulada','Conta Deprec. Acumulada','Conta Deprec. Acumulada','','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','08','NQ_CCCDEP','M',10,0,'Cc Depr Ac','Cc Depr Ac','Cc Depr Ac','Centro Custo Deprec. Acum','Centro Custo Deprec. Acum','Centro Custo Deprec. Acum','','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','09','NQ_SUBCCDE','M',10,0,'Item C. Dep','Item C. Dep','Item C. Dep','Item Correcao Depreciacao','Item Correcao Depreciacao','Item Correcao Depreciacao','','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','10','NQ_CLVLCDE','M',10,0,'Clvl Dep.Acu','Clvl Dep.Acu','Clvl Dep.Acu','Classe de Vlr. Dep. Acum.','Classe de Vlr. Dep. Acum.','Classe de Vlr. Dep. Acum.','','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','11','NQ_STATUS','C',1,0,'Processado','Processado','Processado','Status da simulacao','Status da simulacao','Status da simulacao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','V','R','','','1=Pendente processamento;2=Alterado (falta processar);3=Processado','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','12','NQ_DCONTAB','D',8,0,'Data Contab.','Data Contab.','Data Contab.','Data da Contabilizacao','Data da Contabilizacao','Data da Contabilizacao','@D','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNQ','13','NQ_BASMOD','C',10,0,'Base Modific','Base Modific','Base Modific','Base dos bens modificador','Base dos bens modificador','Base dos bens modificador','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNQ','14','NQ_FILDE','C',nTamFil,0,'Filial de','Filial de','Filial de','Filial Inicial','Filial Inicial','Filial Inicial','@!','',aSX3Copia[03,2],'','SM0',0,aSX3Copia[03,3],'','','S','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNQ','15','NQ_FILATE','C',nTamFil,0,'Filial Ate','Filial Ate','Filial Ate','Filial Final','Filial Final','Filial Final','@!','',aSX3Copia[03,2],'','SM0',0,aSX3Copia[03,2],'','','S','N','V','R','','','','','','','','','033','','S'} )

//
// Tabela SNR
//
aAdd( aSX3Alter, {'SNR','01','NR_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01,2],'','',1,aSX3Copia[01,3],'','','S','N','','','','','','','','','','',"033",'','S'} )
aAdd( aSX3, {'SNR','02','NR_CODIGO','C',6,0,'Codigo','Codigo','Codigo','Codigo da Simulacao','Codigo da Simulacao','Codigo da Simulacao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','03','NR_REVISAO','C',4,0,'Revisao','Revisao','Revisao','Revisao da Simulacao','Revisao da Simulacao','Revisao da Simulacao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','04','NR_NRITEM','C',4,0,'Item','Item','Item','Numero Item','Numero Item','Numero Item','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','V','R','','','','','','','.F.','','','','S'} )
aAdd( aSX3, {'SNR','05','NR_FILBEM','C',2,0,'Filial','Filial','Filial','Filial do Bem','Filial do Bem','Filial do Bem','@!','ExistCpo("SM0",cEmpAnt + M->NR_FILBEM)',aSX3Copia[03,2],'','SM0',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','06','NR_TPMOD','C',1,0,'Tipo Mod','Tipo Mod','Tipo Mod','Tipo do Modificador','Tipo do Modificador','Tipo do Modificador','@!','Pertence("12")',aSX3Copia[03,2],'"1"','',0,aSX3Copia[03,3],'','','S','S','A','R','','','1=Aquisicao;2=Baixa','1=Aquisicao;2=Baixa','1=Aquisicao;2=Baixa','','','','','','S'} )
aAdd( aSX3, {'SNR','07','NR_ACMOD','C',1,0,'Acao do Mod.','Acao do Mod.','Acao do Mod.','Acao do Modificadfor','Acao do Modificadfor','Acao do Modificadfor','@!','Pertence("123")',aSX3Copia[03,2],'"3"','',0,aSX3Copia[03,3],'','','S','S','A','R','','','1=Dividir;2=Informar;3=Replicar','1=Dividir;2=Informar;3=Replicar','1=Dividir;2=Informar;3=Replicar','','','','','','S'} )
aAdd( aSX3, {'SNR','08','NR_NPERIOD','N',3,0,'Num. Periodo','Num. Periodo','Num. Periodo','Numero do Periodo do Mod.','Numero do Periodo do Mod.','Numero do Periodo do Mod.','@! 999','NaoVazio().and.Positivo()',aSX3Copia[03,2],'1','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','09','NR_CCDEPR','C',nTamConta,0,'Cta Dep Acum','Cta Dep Acum','Cta Dep Acum','Conta Deprec. Acumulada','Conta Deprec. Acumulada','Conta Deprec. Acumulada','@!','Vazio() .or. (ExistCpo("CT1") .and. Af350EntDe())',aSX3Copia[03,2],'','CT1',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3, {'SNR','10','NR_CCCDEP','C',nTamCCusto,0,'Cc Depr Ac','Cc Depr Ac','Cc Depr Ac','Centro Custo Dep. Acumul.','Centro Custo Dep. Acumul.','Centro Custo Dep. Acumul.','@!','Vazio() .or. (ExistCpo("CTT") .and. Af350EntDe())',aSX3Copia[03,2],'','CTT',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','004','','S'} )
aAdd( aSX3, {'SNR','11','NR_SUBCCDE','C',nTamITCtb,0,'Item C.Dep.','Item C.Dep.','Item C.Dep.','Item Correcao Depreciacao','Item Correcao Depreciacao','Item Correcao Depreciacao','@!','Vazio() .or. (ExistCpo("CTD") .and. Af350EntDe())',aSX3Copia[03,2],'','CTD',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','005','','S'} )
aAdd( aSX3, {'SNR','12','NR_CLVLCDE','C',nTamClVlr,0,'Clvl Dep.Acu','Clvl Dep.Acu','Clvl Dep.Acu','Classe de Vlr Dep. Acum.','Classe de Vlr Dep. Acum.','Classe de Vlr Dep. Acum.','@!','Vazio() .or. (ExistCpo("CTH") .and. Af350EntDe())',aSX3Copia[03,2],'','CTH',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','006','','S'} )
aAdd( aSX3Alter, {'SNR','13','NR_TXDEPR1','N',9,4,'Tx.An.Depr.1','Tx.An.Depr.1','Tx.An.Depr.1','Taxa Anual Depreciacao 1','Taxa Anual Depreciacao 1','Taxa Anual Depreciacao 1','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'0','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNR','14','NR_TXDEPR2','N',9,4,'Tx.An.Depr.2','Tx.An.Depr.2','Tx.An.Depr.2','Taxa Anual Depreciacao 2','Taxa Anual Depreciacao 2','Taxa Anual Depreciacao 2','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNR','15','NR_TXDEPR3','N',9,4,'Tx.An.Depr.3','Tx.An.Depr.3','Tx.An.Depr.3','Taxa Anual Depreciacao 3','Taxa Anual Depreciacao 3','Taxa Anual Depreciacao 3','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNR','16','NR_TXDEPR4','N',9,4,'Tx.An.Depr.4','Tx.An.Depr.4','Tx.An.Depr.4','Taxa Anual Depreciacao 4','Taxa Anual Depreciacao 4','Taxa Anual Depreciacao 4','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNR','17','NR_TXDEPR5','N',9,4,'Tx.An.Depr.5','Tx.An.Depr.5','Tx.An.Depr.5','Taxa Anual Depreciacao 5','Taxa Anual Depreciacao 5','Taxa Anual Depreciacao 5','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','18','NR_VLRMOD1','N',18,2,'Vlr.Moeda 1','Vlr.Moeda 1','Vlr.Moeda 1','Valor na Moeda 1','Valor na Moeda 1','Valor na Moeda 1','@E 999,999,999,999.99','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','19','NR_VLRMOD2','N',18,4,'Vlr. Moeda 2','Vlr. Moeda 2','Vlr. Moeda 2','Valor na Moeda 2','Valor na Moeda 2','Valor na Moeda 2','@E 9,999,999,999.9999','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','20','NR_VLRMOD3','N',18,4,'Vlr. Moeda 3','Vlr. Moeda 3','Vlr. Moeda 3','Valor na Moeda 3','Valor na Moeda 3','Valor na Moeda 3','@E 9,999,999,999.9999','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','21','NR_VLRMOD4','N',18,4,'Vlr. Moeda 4','Vlr. Moeda 4','Vlr. Moeda 4','Valor na Moeda 4','Valor na Moeda 4','Valor na Moeda 4','@E 9,999,999,999.9999','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNR','22','NR_VLRMOD5','N',18,4,'Vlr. Moeda 5','Vlr. Moeda 5','Vlr. Moeda 5','Valor na Moeda 5','Valor na Moeda 5','Valor na Moeda 5','@E 9,999,999,999.9999','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
//
// Tabela SNS
//
aAdd( aSX3Alter, {'SNS','01','NS_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01,2],'','',1,aSX3Copia[01,3],'','','S','N','','','','','','','','','','',"033",'','S'} )
aAdd( aSX3, {'SNS','02','NS_CODIGO','C',6,0,'Codigo','Codigo','Codigo','Codigo da Simulacao','Codigo da Simulacao','Codigo da Simulacao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','03','NS_REVISAO','C',4,0,'Revisao','Revisao','Revisao','Numero da Revisao da Sim.','Numero da Revisao da Sim.','Numero da Revisao da Sim.','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','04','NS_IDMOVTO','C',12,0,'ID de Movto.','ID de Movto.','ID de Movto.','Identificador de Movto.','Identificador de Movto.','Identificador de Movto.','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','05','NS_DATA','D',8,0,'Data Movto.','Data Movto.','Data Movto.','Data do Movimento','Data do Movimento','Data do Movimento','@D','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','06','NS_TPMOV','C',1,0,'Tipo Movto.','Tipo Movto.','Tipo Movto.','Tipo do Movimento','Tipo do Movimento','Tipo do Movimento','@!','Pertence("012")',aSX3Copia[03,2],'"0"','',0,aSX3Copia[03,3],'','','S','S','A','R','','','0=Saldo;1=Mov. Simulada;2=Mov. Modificador','0=Saldo;1=Mov. Simulada;2=Mov. Modificador','0=Saldo;1=Mov. Simulada;2=Mov. Modificador','','','','','','S'} )
aAdd( aSX3, {'SNS','07','NS_CBASE','C',10,0,'Cod Base Bem','Cod Base Bem','Cod Base Bem','Codigo Base do Bem','Codigo Base do Bem','Codigo Base do Bem','@!','ExistCpo("SN1")',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','08','NS_ITEM','C',4,0,'Codigo Item','Codigo Item','Codigo Item','Codigo do Item do Bem','Codigo do Item do Bem','Codigo do Item do Bem','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','09','NS_TIPO','C',2,0,'Tipo Ativo','Tipo Ativo','Tipo Ativo','Tipo do Ativo Fixo','Tipo do Ativo Fixo','Tipo do Ativo Fixo','@!','ExistCpo("SX5","G1"+M->NS_TIPO) .AND. AF010TIPO().AND.AF010CHAV().AND.AF010AQUIS()',aSX3Copia[03,2],'','G1',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','10','NS_SEQ','C',3,0,'Seq. Aquisic','Seq. Aquisic','Seq. Aquisic','Sequencia de Aquisicao','Sequencia de Aquisicao','Sequencia de Aquisicao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','11','NS_SEQREAV','C',2,0,'Seq.Reaval.','Seq.Reaval.','Seq.Reaval.','Sequencia de Reavaliacao','Sequencia de Reavaliacao','Sequencia de Reavaliacao','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','12','NS_OCORR','C',2,0,'Ocorrencia','Ocorrencia','Ocorrencia','Ocorrencia','Ocorrencia','Ocorrencia','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','13','NS_TIPOCNT','C',1,0,'Tipo Conta','Tipo Conta','Tipo Conta','Tipo da Conta','Tipo da Conta','Tipo da Conta','@!','',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','14','NS_CONTA','C',nTamConta,0,'Codigo Conta','Codigo Conta','Codigo Conta','Codigo da Conta','Codigo da Conta','Codigo da Conta','@!','ExistCpo("CT1")',aSX3Copia[03,2],'','CT1',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3, {'SNS','15','NS_CCUSTO','C',nTamCCusto,0,'C.Custo Desp','C.Custo Desp','C.Custo Desp','Centro Custo de Despesa','Centro Custo de Despesa','Centro Custo de Despesa','@!','ExistCpo("CTT")',aSX3Copia[03,2],'','CTT',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','004','','S'} )
aAdd( aSX3, {'SNS','16','NS_SUBCTA','C',nTamITCtb,0,'Item da Cont','Item da Cont','Item da Cont','Item da Contabilidade','Item da Contabilidade','Item da Contabilidade','@!','ExistCpo("CTD")',aSX3Copia[03,2],'','CTD',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','005','','S'} )
aAdd( aSX3, {'SNS','17','NS_CLVL','C',nTamClVlr,0,'Classe Valor','Classe Valor','Classe Valor','Classe de Valor Contabil','Classe de Valor Contabil','Classe de Valor Contabil','@!','ExistCpo("CTH")',aSX3Copia[03,2],'','CTH',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','006','','S'} )
aAdd( aSX3Alter, {'SNS','18','NS_TXDEPR1','N',9,4,'Tx.An.Depr.1','Tx.An.Depr.1','Tx.An.Depr.1','Taxa Anual Depreciacao 1','Taxa Anual Depreciacao 1','Taxa Anual Depreciacao 1','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNS','19','NS_TXDEPR2','N',9,4,'Tx.An.Depr.2','Tx.An.Depr.2','Tx.An.Depr.2','Taxa Anual Depreciacao 2','Taxa Anual Depreciacao 2','Taxa Anual Depreciacao 2','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNS','20','NS_TXDEPR3','N',9,4,'Tx.An.Depr.3','Tx.An.Depr.3','Tx.An.Depr.3','Taxa Anual Depreciacao 3','Taxa Anual Depreciacao 3','Taxa Anual Depreciacao 3','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNS','21','NS_TXDEPR4','N',9,4,'Tx.An.Depr.4','Tx.An.Depr.4','Tx.An.Depr.4','Taxa Anual Depreciacao 4','Taxa Anual Depreciacao 4','Taxa Anual Depreciacao 4','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNS','22','NS_TXDEPR5','N',9,4,'Tx.An.Depr.5','Tx.An.Depr.5','Tx.An.Depr.5','Taxa Anual Depreciacao 5','Taxa Anual Depreciacao 5','Taxa Anual Depreciacao 5','@E 9,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','23','NS_VLRBAS1','N',18,2,'Valor Base 1','Valor Base 1','Valor Base 1','Valor Base Moeda 1','Valor Base Moeda 1','Valor Base Moeda 1','@E 999,999,999,999.99','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','24','NS_VLRBAS2','N',18,4,'Valor Base 2','Valor Base 2','Valor Base 2','Valor Base Moeda 2','Valor Base Moeda 2','Valor Base Moeda 2','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','25','NS_VLRBAS3','N',18,4,'Valor Base 3','Valor Base 3','Valor Base 3','Valor Base Moeda 3','Valor Base Moeda 3','Valor Base Moeda 3','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','26','NS_VLRBAS4','N',18,4,'Valor Base 4','Valor Base 4','Valor Base 4','Valor Base Moeda 4','Valor Base Moeda 4','Valor Base Moeda 4','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','27','NS_VLRBAS5','N',18,4,'Valor Base 5','Valor Base 5','Valor Base 5','Valor Base Moeda 5','Valor Base Moeda 5','Valor Base Moeda 5','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','28','NS_VLRACM1','N',18,2,'Depr. Acum 1','Depr. Acum 1','Depr. Acum 1','Depreciacao Acumulada 1','Depreciacao Acumulada 1','Depreciacao Acumulada 1','@E 999,999,999,999.99','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','29','NS_VLRACM2','N',18,4,'Depr. Acum 2','Depr. Acum 2','Depr. Acum 2','Depreciacao Acumulada 2','Depreciacao Acumulada 2','Depreciacao Acumulada 2','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','30','NS_VLRACM3','N',18,4,'Depr. Acum 3','Depr. Acum 3','Depr. Acum 3','Depreciacao Acumulada 3','Depreciacao Acumulada 3','Depreciacao Acumulada 3','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','31','NS_VLRACM4','N',18,4,'Depr. Acum 4','Depr. Acum 4','Depr. Acum 4','Depreciacao Acumulada 4','Depreciacao Acumulada 4','Depreciacao Acumulada 4','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','32','NS_VLRACM5','N',18,4,'Depr. Acum 5','Depr. Acum 5','Depr. Acum 5','Depreciacao Acumulada 5','Depreciacao Acumulada 5','Depreciacao Acumulada 5','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','33','NS_VLRMOV1','N',18,2,'Valor Mov. 1','Valor Mov. 1','Valor Mov. 1','Valor Movimento Moeda 1','Valor Movimento Moeda 1','Valor Movimento Moeda 1','@E 999,999,999,999.99','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','34','NS_VLRMOV2','N',18,4,'Valor Mov. 2','Valor Mov. 2','Valor Mov. 2','Valor Movimento Moeda 2','Valor Movimento Moeda 2','Valor Movimento Moeda 2','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','35','NS_VLRMOV3','N',18,4,'Valor Mov. 3','Valor Mov. 3','Valor Mov. 3','Valor Movimento Moeda 3','Valor Movimento Moeda 3','Valor Movimento Moeda 3','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','36','NS_VLRMOV4','N',18,4,'Valor Mov. 4','Valor Mov. 4','Valor Mov. 4','Valor Movimento Moeda 4','Valor Movimento Moeda 4','Valor Movimento Moeda 4','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,2],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','37','NS_VLRMOV5','N',18,4,'Valor Mov. 5','Valor Mov. 5','Valor Mov. 5','Valor Movimento Moeda 5','Valor Movimento Moeda 5','Valor Movimento Moeda 5','@E 9,999,999,999.9999','Positivo()',aSX3Copia[03,1],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNS','38','NS_DCONTAB','D',8,0,'Data Contab.','Data Contab.','Data Contab.','Data da Contabilizacao','Data da Contabilizacao','Data da Contabilizacao','@D','',aSX3Copia[03,1],'','',0,aSX3Copia[03,3],'','','S','N','A','R','','','','','','','','','','','S'} )

//18/03/2010
//Permissao para alteracao de propriedades (campo 19-X3_RESERV)
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VORIG1")		,"N3_VORIG1"	,"N",16,2	,"Val Orig M1"		,"Val Orig M1"		,"Orig.Val.C1"		,"Valor Original Moeda 1"	,"Valor Original Moneda 1"	,"Original Value Currency 1"	,"@E 9,999,999,999,999.99"	,"IIf(aCols[n][1] != '05',POSITIVO(),.T.) .AND. AF010VALOR() .AND. AF010CONV()"	,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","A","R","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCBAL1")		,"N3_VRCBAL1"	,"N",16,2	,"Corre Bal M1"	,"Corre Bal M1"	,"Bal.Adj.Cur1"	,"Correcao Balanco Moeda 1"	,"Correc. Balance Moneda1"	,"Balance Adjustment Curr.1"	,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR()"															,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRDBAL1")		,"N3_VRDBAL1"	,"N",16,2	,"Depre Bal M1"	,"Depr Bal M1"		,"Bal.Dep.Cur1"	,"Deprecia Balanco Moeda 1"	,"Deprec. Balance Moneda 1"	,"Bal. Depreciation Curr.1"	,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR() .AND. AF010DPBAL()"									,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCMES1")		,"N3_VRCMES1"	,"N",16,2	,"Corre Mes M1"	,"Corr Mes M1"		,"Adj.Mth.Cur1"	,"Correcao no Mes Moeda 1"	,"Correc. del Mes Moneda 1"	,"Month Adjustment Curr.1"	,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR()"				 											,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","V","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRDMES1")		,"N3_VRDMES1"	,"N",16,2	,"Depr Mes M1"		,"Depr Mes M1"		,"Mth.Dep.Cur1"	,"Valor Depr. Mes Moeda 1"	,"Depreciacion Mes Moneda 1"	,"Month Depr.Value Curr.1"	,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR() .AND. AF010DPMES()"									,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCACM1")		,"N3_VRCACM1"	,"N",16,2	,"Corr Acum M1"	,"Corr Acum M1"	,"Accum.Adj.C1"	,"Correcao Acumulada Moeda1"	,"Correc. Acumulada Moneda1"	,"Accrued Adjust.Curr.1"		,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR()"															,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRDACM1")		,"N3_VRDACM1"	,"N",16,2	,"Depr.Acum M1"	,"Depr Acum M1"	,"Accum.Depr.1"	,"Deprecia Acumulada Moeda1"	,"Deprec.Acumulada Moneda 1"	,"Accrue Depreciation Curr1"	,"@E 999,999,999,999.99"	,"POSITIVO() .AND. AF010VALOR() .AND. AF010DPACU()"									,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCDM1")		,"N3_VRCDM1"	,"N",14,2	,"Cor Dep Mes"		,"Corr Der Mes"	,"Depr.Adj.Mth"	,"Corr. Depr. no Mes"			,"Correc. Deprec. en el Mes"	,"Depreciat.Adjustm/.Month"	,"@E 99,999,999,999.99"	,"AF010VALOR()"																			,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","","V","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCDB1")		,"N3_VRCDB1"	,"N",14,2	,"Cor Dep Exer"	,"Corr Dep Eje"	,"Depr.Adj.Per"	,"Corr Depr Acum no Exerc."	,"Correc. Depr. Acum. Ejer."	,"AccrueDepr.Adjust.Period"	,"@E 99,999,999,999.99"	,"AF010VALOR()"																			,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VRCDA1")		,"N3_VRCDA1"	,"N",14,2	,"Cor Dep Acum"	,"Cor Dep Acum"	,"Acc.Depr.Adj"	,"Corr Depr Acumulada"		,"Correc. Depr. Acumulada"	,"Accrued Depr.Adjustm."		,"@E 99,999,999,999.99"	,"AF010VALOR()"																			,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_AMPLIA1")		,"N3_AMPLIA1"	,"N",14,2	,"Vl Ampliac.1"	,"Vl Ampliac.1"	,"Raise Val. 1"	,"Vl da Ampliacao na moeda1"	,"Vl de Ampliacion en Mon.1"	,"Raise Value Currency 1"	,"@E 999,999,999.99"		,""																							,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})
Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VLACEL1")		,"N3_VLACEL1"	,"N",16,2	,"Vl Dep acel."	,"Vl Dep acel."	,"Amt Acce Dep"	,"Vlr da deprec. acelerada"	,"Vlr de deprec. acelerada"	,"Amt of accelerated deprec"	,"@E 9,999,999,999.99"	,""																							,"€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","","","","","","","","","","","","","S"})


//Tabela Dados Auxiliares ATF -SN0
Aadd(aSX3Alter,{"SN0", ProxSX3("SN0","N0_FILIAL")	, "N0_FILIAL"   ,"C", nTamFil,0, "Filial"       , "Sucursal"	, "Branch"		, "Filial do Sistema"	, "Sucursal del Sistema"    , "System Branch"       , "@!"       , ""	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "",  "", "", "", "", ""	, ""					, ""					, ""					, "", "", "", "033"   , "", "S"})
Aadd(aSX3,{"SN0", ProxSX3("SN0","N0_TABELA")	, "N0_TABELA" 	,"C", 02, 0, 	"Tabela" 	  	, "Tabela" 		,"Tabela"		, "Tabela"				, "Tabela"            		, "Tabela"    	     	, "@!"       , ""	, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})

If cPaisLoc $ "ARG|BRA|COS"
	Aadd(aSX3Alter,{"SN0", ProxSX3("SN0","N0_CHAVE")	, "N0_CHAVE"	, "C", 15,  0, 	"Chave"     	, "Chave"    	, "Chave"   	, "Chave" 	     		, "Chave"       			, "Chave"	     		, "@!"       , "ATF001Chave()"	, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
	Aadd(aSX3Alter,{"SN0", ProxSX3("SN0","N0_DESC01")	, "N0_DESC01"   , "C", 150, 0, 	"Descric M1"    , "Descric M1"  , "Descric M1"  , "Descricao Moeda 01"	, "Descricao Moeda 01"      , "Descricao Moeda 01"	, "@!"       , "ATF001Desc()"	, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
Else
	Aadd(aSX3Alter,{"SN0", ProxSX3("SN0","N0_CHAVE")	, "N0_CHAVE"	, "C", 15,  0, 	"Chave"     	, "Chave"    	, "Chave"   	, "Chave" 	     		, "Chave"       			, "Chave"	     		, "@!"       , ""				, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
	Aadd(aSX3,{"SN0"	 , ProxSX3("SN0","N0_DESC01")	, "N0_DESC01"   , "C", 150, 0, 	"Descric M1"    , "Descric M1"  , "Descric M1"  , "Descricao Moeda 01"	, "Descricao Moeda 01"      , "Descricao Moeda 01"	, "@!"       , ""				, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
EndIf

Aadd(aSX3,{"SN0", ProxSX3("SN0","N0_DESC02")	, "N0_DESC02"   , "C", 150, 0, 	"Descric M2"    , "Descric M2"  , "Descric M2"  , "Descricao Moeda 02"	, "Descricao Moeda 02"      , "Descricao Moeda 02"	, "@!"       , ""	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "", "N", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
Aadd(aSX3,{"SN0", ProxSX3("SN0","N0_DESC03")	, "N0_DESC03"   , "C", 150, 0, 	"Descric M3"    , "Descric M3"  , "Descric M3"  , "Descricao Moeda 03"	, "Descricao Moeda 03"      , "Descricao Moeda 03"	, "@!"       , ""	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "", "N", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
Aadd(aSX3,{"SN0", ProxSX3("SN0","N0_DESC04")	, "N0_DESC04"   , "C", 150, 0, 	"Descric M4"    , "Descric M4"  , "Descric M4"  , "Descricao Moeda 04"	, "Descricao Moeda 04"      , "Descricao Moeda 04"	, "@!"       , ""	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "", "N", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})
Aadd(aSX3,{"SN0", ProxSX3("SN0","N0_DESC05")	, "N0_DESC05"   , "C", 150, 0, 	"Descric M5"    , "Descric M5"  , "Descric M5"  , "Descricao Moeda 05"	, "Descricao Moeda 05"      , "Descricao Moeda 05"	, "@!"       , ""	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "", "N", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "S"})

//SX3 - Inserido por Carlos Queiroz em 03/06/11
//Tabela SNO - COntrole de bens de terceiros
//          01-X3_ARQUIVO  02-X3_ORDEM	  03-X3_CAMPO    04-X3_TIPO     05-X3_TAMANHO  06-X3_DECIMAL  07-X3_TITULO    08-X3_TITSPA   09-X3_TITENG       10-X3_DESCRIC               11-X3_DESCSPA                 12-X3_DESCENG      13-X3_PICTURE  14-X3_VALID                                                                                                                 15-X3_USADO      16-X3_RELACAO                 17-X3_F3  18-X3_NIVEL    19-X3_RESERV   20-X3_CHECK  21-X3_TRIGGER  22-X3_PROPRI   23-X3_BROWSE  24-X3_VISUAL  25-X3_CONTEXT   26-X3_OBRIGAT   27-X3_VLDUSER    28-X3_CBOX                                                                            29-X3_CBOXSPA                                                                                   30-X3_CBOXENG                                                                       31-X3_PICTVAR    32-X3_WHEN         33-X3_INIBRW      34-X3_GRPSXG   35-X3_FOLDER  36-X3_PYME
Aadd(aSX3Alter,{"SNO",                "01",    "NO_FILIAL"	,    "C",         nTamFil	,        0,          "Filial"	,"Sucursal"		,"Branch"	    ,"Filial do Sistema"	    ,"Sucursal del Sistema"		,"System Branch"            ,"@!" ,        ""  		                                                                                                        ,      aSX3Copia[01,02],          ""                   ,""   ,     1,          aSX3Copia[01,03],"",              "",           "P",            "N",          "" ,         "" ,            "",          "" ,          ""				                                                                 	,""			                                                                  	                ,""		                                                                            ,""              ,""		        ,""                ,"033"	     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "02",    "NO_CODIGO"	,    "C",           06			,    0,          "Codigo"	,"Codigo"		,"Code"			,"Codigo do bem de Terceiro","Codigo de Buen Terceros"	,"Code of good Third"		,"@!" ,        ""		 																								    	,      aSX3Copia[02,02],"GETSXENUM('SNO','NO_CODIGO')"	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "V",         "R",            "",          "" ,          ""	   																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "03",    "NO_CBASE"	,    "C",           10			,    0,       "Cod.Base Bem","Cod.Bas.Buen"	,"Cod.Bas.Good"	,"Codigo Base do Bem"		,"Codigo Basico Buen"		,"Basic Code of Good"		,"@!" ,      "EXISTCHAV('SN1',M->NO_CBASE+M->NO_ITEM) .And. FreeForUse('SN1',M->NO_CBASE)"		 							   	,      aSX3Copia[02,02],""   	  				     	,"SN101"   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "04",    "NO_ITEM"		,    "C",           04			,    0,           "Item"	,"Tema"			,"Item"			,"Numero do Item"			,"Numero del Tema"			,"Item Number"				,"@!" ,      "EXISTCHAV('SN1',M->NO_CBASE+M->NO_ITEM)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNO",                "05",    "NO_FORNEC"	,    "C",           nTamCli			,    0,         "Cod.Forn."	,"Cod.Provee."	,"Suppl.Code"	,"Codigo do Fornecedor"		,"Codigo de Proveedor"		,"Supplier Code"			,"@!" ,      "Vazio() .Or. EXISTCPO('SA2',Iif(!EMPTY(M->NO_LOJA),M->NO_FORNEC +M->NO_LOJA,M->NO_FORNEC ),,,,!EMPTY(M->NO_LOJA))",      aSX3Copia[02,02],"" 						     	,"FOR",     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "" 																	     			,""																								,""																					,""              ,""				,""                ,"001"		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNO",                "06",    "NO_LOJA"		,    "C",           nTamLoj			,    0,         "Cod.Loja"	,"Cod. Tienda"	,"Store Code"	,"Codigo da Loja Fornecedor","Codigo Tienda Proveedor"	,"Code Store Supplier"		,"@!" ,      "EXISTCPO('SA2',M->NO_FORNEC+M->NO_LOJA)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																		     	,""																								,""																					,""              ,""				,""                ,"002"		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "07",    "NO_TIPCES"	,    "C",           01			,    0,        "Tipo Cessao","Tipo Cesion"	,"Cession Type"	,"Tipo de Cessao do Bem"	,"Tipo Cesion de Bueno"		,"Cession Type of Good"		,"@!" ,      "PERTENCE('CLP')"																								   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "C=Concessao de direito real de uso;L=Locacao de bens;P=Permissao de uso de bens"	,"C = Concesión derecho real de uso;L = Arrendamiento de bienes;P = Permiso para usar bienes"	,"C = Concession real right to use;L = lease of goods;P = Permission to use goods"	,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "08",    "NO_SEQ"		,    "C",           03			,    0,       "Seq.Vigencia","Sec.Duracion"	,"Seq.Duration"	,"Seq. Vigencia do Bem"		,"Sec. Duracion de Bueno"	,"Seq. Duration of Good"	,"999",      ""																											       	,      aSX3Copia[03,02],"" 						     	,""   ,     1,          aSX3Copia[03,03],"",              "",           "U",            "N",          "V",         "R",            "",          "" ,          ""	   																			 	,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "09",    "NO_STATUS"	,    "C",           01			,    0,          "Status"	,"Estado"		,"Status"		,"Status do Bem"			,"Estado Buen"				,"Status of Good"			,"@!" ,      "PERTENCE('12')"																								   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "1=Ativo;2=Encerrado"															 	,"1 = Activo;2 = Cerrado"																		,"1 = Active;2 = Closed"															,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "10",    "NO_VIGINI"	,    "D",           08			,    0,        "Dt.Inic.Vig","Fecha Inicio"	,"Start Date"	,"Data Inicio da Vigencia"	,"Fecha Inicio Duracion"	,"Start Date of Duration"	,"@D" ,      "NaoVazio()"																									   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "11",    "NO_VIGFIM"	,    "D",           08			,    0,        "Dt.Fim.Vig"	,"Fecha Final."	,"Final Date"	,"Data Fim da Vigencia"		,"Fecha Final Duracion"		,"Closing Date of Duration"	,"@D" ,      "NaoVazio() .AND. M->NO_VIGFIM >= M->NO_VIGINI"																	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNO",                "12",    "NO_CONTATO"	,    "C",           25			,    0,       "Nome Contato","Nom.Contacto"	,"Contact Name"	,"Nome Contato Detentor Bem","Nomb.Contacto Tit.Bueno"	,"Contact Name Owner Good"	,"@!" ,      ""		 																									 	   	,      aSX3Copia[03,02],"" 		 				     	,""   ,     1,          aSX3Copia[03,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})



//SX3 - Inserido por Carlos Queiroz em 03/06/11
//Tabela SNP - Controle de bens em terceiros
//          01-X3_ARQUIVO  02-X3_ORDEM	  03-X3_CAMPO    04-X3_TIPO     05-X3_TAMANHO  06-X3_DECIMAL  07-X3_TITULO    08-X3_TITSPA   09-X3_TITENG       10-X3_DESCRIC               11-X3_DESCSPA                 12-X3_DESCENG      13-X3_PICTURE  14-X3_VALID                                                                                                                 15-X3_USADO      16-X3_RELACAO                 17-X3_F3  18-X3_NIVEL    19-X3_RESERV   20-X3_CHECK  21-X3_TRIGGER  22-X3_PROPRI   23-X3_BROWSE  24-X3_VISUAL  25-X3_CONTEXT   26-X3_OBRIGAT   27-X3_VLDUSER    28-X3_CBOX                                                                            29-X3_CBOXSPA                                                                                   30-X3_CBOXENG                                                                       31-X3_PICTVAR    32-X3_WHEN         33-X3_INIBRW      34-X3_GRPSXG   35-X3_FOLDER  36-X3_PYME
Aadd(aSX3Alter,{"SNP",                "01",    "NP_FILIAL"	,    "C",         nTamFil	,        0,          "Filial"	,"Sucursal"		,"Branch"	    ,"Filial do Sistema"	    ,"Sucursal del Sistema"		,"System Branch"            ,"@!" ,        ""  		                                                                                                        ,      aSX3Copia[01,02],          ""                   ,""   ,     1,          aSX3Copia[01,03],"",              "",           "P",            "N",          "" ,         "" ,            "",          "" ,          ""				                                                                 	,""			                                                                  	                ,""		                                                                            ,""              ,""		        ,""                ,"033"	     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "02",    "NP_CODIGO"	,    "C",           06			,    0,          "Codigo"	,"Codigo"		,"Code"			,"Codigo do bem em Terceiro","Codigo de Buen Terceros"	,"Code of good Third"		,"@!" ,        ""		 																								    	,      aSX3Copia[02,02],"GETSXENUM('SNP','NP_CODIGO')"	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "V",         "R",            "",          "" ,          ""	   																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "03",    "NP_CBASE"	,    "C",           10			,    0,       "Cod.Base Bem","Cod.Bas.Buen"	,"Cod.Bas.Good"	,"Cod. Base do Bem"			,"Codigo Basico Buen"		,"Basic Code of Good"		,"@!" ,      "AF321VLBEM(M->NP_CBASE,M->NP_ITEM)"		 							   	,      aSX3Copia[02,02],""   	  				     	,"SN101"   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "04",    "NP_ITEM"		,    "C",           04			,    0,           "Item"	,"Tema"			,"Item"			,"Numero do Item"			,"Numero del Tema"			,"Item Number"				,"@!" ,      "AF321VLBEM(M->NP_CBASE,M->NP_ITEM)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "05",    "NP_FORNEC"	,    "C",           nTamCli			,    0,         "Cod.Cliente"	,"Cod.Cliente"	,"Suppl.Client"	,"Codigo do Cliente"	,"Codigo de Cliente"		,"Supplier Client"			,"@!" ,      "Vazio() .Or. EXISTCPO('SA1',Iif(!EMPTY(M->NP_LOJA),M->NP_FORNEC +M->NP_LOJA,M->NP_FORNEC ),,,,!EMPTY(M->NP_LOJA))",      aSX3Copia[02,02],"" 						     	,"SA1",     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "" 																	     			,""																								,""																					,""              ,""				,""                ,"001"		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "06",    "NP_LOJA"		,    "C",       nTamLoj			,    0,         "Cod.Loja"	,"Cod. Tienda"	,"Store Code"	,"Codigo da Loja Cliente","Codigo Tienda Cliente"	,"Code Store Client"		,"@!" ,      "EXISTCPO('SA1',M->NP_FORNEC+M->NP_LOJA)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																		     	,""																								,""																					,""              ,""				,""                ,"002"		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "07",    "NP_TIPCES"	,    "C",           01			,    0,        "Tipo Cessao","Tipo Cesion"	,"Cession Type"	,"Tipo de Cessao do Bem"	,"Tipo Cesion de Bueno"		,"Cession Type of Good"		,"@!" ,      "PERTENCE('CLP')"																								   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "C=Concessao de direito real de uso;L=Locacao de bens;P=Permissao de uso de bens"	,"C = Concesión derecho real de uso;L = Arrendamiento de bienes;P = Permiso para usar bienes"	,"C = Concession real right to use;L = lease of goods;P = Permission to use goods"	,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "08",    "NP_SEQ"		,    "C",           03			,    0,       "Seq.Vigencia","Sec.Duracion"	,"Seq.Duration"	,"Seq. Vigencia do Bem"		,"Sec. Duracion de Bueno"	,"Seq. Duration of Good"	,"999",      ""																											       	,      aSX3Copia[03,02],"" 						     	,""   ,     1,          aSX3Copia[03,03],"",              "",           "U",            "N",          "V",         "R",            "S",          "" ,          ""	   																			 	,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "09",    "NP_STATUS"	,    "C",           01			,    0,          "Status"	,"Estado"		,"Status"		,"Status do Bem"			,"Estado Buen"				,"Status of Good"			,"@!" ,      "PERTENCE('12')"																								   	,      aSX3Copia[02,02],"'1'" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "V",         "R",            "S",          "" ,          "1=Ativo;2=Encerrado"															 	,"1 = Activo;2 = Cerrado"																		,"1 = Active;2 = Closed"															,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "10",    "NP_VIGINI"	,    "D",           08			,    0,        "Dt.Inic.Vig","Fecha Inicio"	,"Start Date"	,"Data Inicio da Vigencia"	,"Fecha Inicio Duracion"	,"Start Date of Duration"	,"@D" ,      "NaoVazio()"																									   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "11",    "NP_VIGFIM"	,    "D",           08			,    0,        "Dt.Fim.Vig"	,"Fecha Final."	,"Final Date"	,"Data Fim da Vigencia"		,"Fecha Final Duracion"		,"Closing Date of Duration"	,"@D" ,      "NaoVazio() .AND. M->NP_VIGFIM >= M->NP_VIGINI"																	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3,{"SNP",                "12",    "NP_CONTATO"	,    "C",           25			,    0,       "Nome Contato","Nom.Contacto"	,"Contact Name"	,"Nome Contato Detentor Bem","Nomb.Contacto Tit.Bueno"	,"Contact Name Owner Good"	,"@!" ,      ""		 																									 	   	,      aSX3Copia[03,02],"" 		 				     	,""   ,     1,          aSX3Copia[03,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})

//SX3 - Inserido por Carlos Queiroz em 03/06/11
//Tabela SN1
Aadd(aSX3,{"SN1",ProxSX3("SN1","N1_TPCTRAT"),"N1_TPCTRAT","C",1,0,"Tp Controle","Tp Control","Control Type","Tipo de Controle de Ativo","Tipo Control Activos","Control Type of Active","@!","",aSX3Copia[03,02],"","",1,aSX3Copia[03,03],"","","U","N","A","R","","Pertence('123')","1=Proprio;2=Terceiro;3=Em Terceiro","1 = Propio;2 = Tercero;3 = En Tercero","1 = Own;2 = Third Party;3 = In Third Party Possession  ","","ATF010WHEN()","","","1","S"})
Aadd(aSX3Alter,{"SN1",ProxSX3("SN1","N1_TPCTRAT"),"N1_TPCTRAT","C",1,0,"Tp Controle","Tp Control","Control Type","Tipo de Controle de Ativo","Tipo Control Activos","Control Type of Active","@!","",aSX3Copia[03,02],"","",1,aSX3Copia[03,03],"","","U","N","A","R","","Pertence('123')","1=Proprio;2=Terceiro;3=Em Terceiro","1 = Propio;2 = Tercero;3 = En Tercero","1 = Own;2 = Third Party;3 = In Third Party Possession  ","","ATF010WHEN()","","","1","S"})

//Tabela SNP
Aadd(aSX3Alter,{"SNP",                "03",    "NP_CBASE"	,    "C",           10			,    0,       "Cod.Base Bem","Cod.Bas.Buen"	,"Cod.Bas.Good"	,"Cod. Base do Bem"			,"Codigo Basico Buen"		,"Basic Code of Good"		,"@!" ,      "AF321VLBEM(M->NP_CBASE,M->NP_ITEM)"		 							   	,      aSX3Copia[02,02],""   	  				     	,"SN101"   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "04",    "NP_ITEM"		,    "C",           04			,    0,           "Item"	,"Tema"			,"Item"			,"Numero do Item"			,"Numero del Tema"			,"Item Number"				,"@!" ,      "AF321VLBEM(M->NP_CBASE,M->NP_ITEM)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																				,""																								,""																					,""              ,""				,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "05",     "NP_FORNEC" ,"C",nTamCli,0,"Cod.Cliente" ,"Cod.Cliente" ,"Suppl.Client","Codigo do Cliente"  ,"Codigo de Cliente"	,"Supplier Client"	  ,"@!","Vazio() .Or. EXISTCPO('SA1',Iif(!EMPTY(M->NP_LOJA),M->NP_FORNEC +M->NP_LOJA,M->NP_FORNEC ),,,,!EMPTY(M->NP_LOJA))",      aSX3Copia[02,02],"" 						     	,"SA1",     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          "" 																	     			,""																								,""																					,""              ,""				,""                ,"001"		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "06",     "NP_LOJA"   ,"C",nTamLoj			,    0,         "Cod.Loja"	,"Cod. Tienda"	,"Store Code"	,"Codigo da Loja Cliente","Codigo Tienda Cliente"	,"Code Store Client"		,"@!" ,      "EXISTCPO('SA1',M->NP_FORNEC+M->NP_LOJA)"																		   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																		     	,""																								,""																					,""              ,""				,""                ,"002"		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "09",    "NP_STATUS"	,    "C",           01			,    0,          "Status"	,"Estado"		,"Status"		,"Status do Bem"			,"Estado Buen"				,"Status of Good"			,"@!" ,      "PERTENCE('12')"																								   	,      aSX3Copia[02,02],"'1'" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "V",         "R",            "",          "" ,          "1=Ativo;2=Encerrado"															 	,"1 = Activo;2 = Cerrado"																		,"1 = Active;2 = Closed"															,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "10",    "NP_VIGINI"	,    "D",           08			,    0,        "Dt.Inic.Vig","Fecha Inicio"	,"Start Date"	,"Data Inicio da Vigencia"	,"Fecha Inicio Duracion"	,"Start Date of Duration"	,"@D" ,      "NaoVazio()"																									   	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	 																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "11",    "NP_VIGFIM"	,    "D",           08			,    0,        "Dt.Fim.Vig"	,"Fecha Final."	,"Final Date"	,"Data Fim da Vigencia"		,"Fecha Final Duracion"		,"Closing Date of Duration"	,"@D" ,      "NaoVazio() .AND. M->NP_VIGFIM >= M->NP_VIGINI"																	,      aSX3Copia[02,02],"" 						     	,""   ,     1,          aSX3Copia[02,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})
Aadd(aSX3Alter,{"SNP",                "12",    "NP_CONTATO"	,    "C",           25			,    0,       "Nome Contato","Nom.Contacto"	,"Contact Name"	,"Nome Contato Detentor Bem","Nomb.Contacto Tit.Bueno"	,"Contact Name Owner Good"	,"@!" ,      ""		 																									 	   	,      aSX3Copia[03,02],"" 		 				     	,""   ,     1,          aSX3Copia[03,03],"",              "",           "U",            "S",          "A",         "R",            "",          "" ,          ""	  																			 	,""																								,""																					,""              ,"ATF320WHEN()"	,""                ,""		     ,""           ,"S"})


//Campos para Portugal
If cPaisLoc == "PTG"
	// Campos Novos
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_MVALIAC"),"N3_MVALIAC","N",18,4,"M.Valia Cont","M.Valia Cont","M.Valia Cont","Mais Valia Contabil","Mais Valia Contabil","Mais Valia Contabil","@E 9,999,999,999,999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","" })
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_MVALIAF"),"N3_MVALIAF","N",18,4,"M.Valia Fisc","M.Valia Fisc","M.Valia Fisc","Mais Valia Fiscal","Mais Valia Fiscal","Mais Valia Fiscal","@E 9,999,999,999,999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","" })
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_TXPERDA"),"N3_TXPERDA","N",9,4,"Taxa Perdida","Taxa Perdida","Taxa Perdida","Taxa Perdida acumulada","Taxa Perdida acumulada","Taxa Perdida acumulada","@E 9999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_VLACTXP"),"N3_VLACTXP","N",16,2,"Vl Ac Perd","VAL AC PERD","LOSS AC.VL.","Vlr Acumulado Perdas","VAL ACUMULADO PERDIDAS","LOSS ACCRUED VALUE","@E 9,999,999,999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_SEQBX"),"N3_SEQBX","C",8,0,"Num Doc Abat","Num Doc Abat","Abat Doc Num","Numero Documento  Abate","Numero Documento  Abate","Abate Document Number","@!","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","2","","","","","","","","","","","","","S" })			

	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_MVALNTR"),"N3_MVALNTR","N",18,4,"M.Valia N.Trib","M.Valia N.Trib","M.Valia N.Trib","Mais Valia Não tributado","Mais Valia Não tributado ","Mais Valia Não tributado","@E 9,999,999,999,999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","" })
	Aadd(aSX3Alter, {"SN3",ProxSX3("SN3","N3_MVALANO"),"N3_MVALANO","N",4,0,"Ano M.Valia N.Trib","Ano M.Valia N.Trib","Ano M.Valia N.Trib","Ano da realização M.Valia","Ano da realização M.Valia","Ano da realização M.Valia","@E 9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","" })
	//Alterados
	AAdd(aSX3Alter,{"SN1",ProxSX3("SN1","N1_ART32"),"N1_ART32","C",1,0,"Art 32 Irc"	,"ART 32 IRC"	,"IRC CL. 32"	,"Artigo 32 Do Irc","ARTIGO 32 DEL IRC","IRC CLAUSE 32","@!","Vazio() .Or. Pertence(' SN') .AND. Af010Art32()",X3_USADO_EMUSO,"","",1,X3_RESER,"","","","",""	,""	,""	,"","S=Sim;N=não","S=SI;N=NO","S=YES;N=NO","","","","","1","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR"),"N3_TPDEPR","C",1,0,"Tipo deprec.","Tipo deprec","Type deprec","Tipo de depreciação","Tipo de depreciacion","Type of depreciation","@!","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","1=Cotas constantes;5=Cotas decrescentes","1=Cotas constantes;5=Cotas decrescentes","1=Cotas constantes;5=Cotas decrescentes","","","","","","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TXDEPR1"),"N3_TXDEPR1","N",9,4,"Tx.An.Depr.1","Ts.An.Depr.1","Dep.An.Rt.1","Taxa Anual Depreciação 1","Tasa Anual Depreciacion1","Depreciat.Annual Rate 1","@E 9999.9999","AF010TAXA()"	,X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TXDEPR2"),"N3_TXDEPR2","N",9,4,"Tx.An.Depr.2","Ts.An.Depr.2","Dep.An.Rt.2","Taxa Anual Depreciação 2","Tasa Anual Depreciacion 2","Depreciat.Annual Rate 2","@E 9999.9999",""			,X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TXDEPR3"),"N3_TXDEPR3","N",9,4,"Tx.an.depr.3","Ts.An.Depr.3","Dep.Ann.Rt.3","Taxa anual depreciação 3","Tasa Anual Depreciacion 3","Depreciat.Annual Rate 3","@E 9999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TXDEPR4"),"N3_TXDEPR4","N",9,4,"Tx.An.Depr.4","Ts.An.Depr.4","Dep.Ann.Rt.4","Taxa Anual Depreciação 4","Tasa Anual Depreciacion 4","Depreciat.Annual Rate 4","@E 9999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TXDEPR5"),"N3_TXDEPR5","N",9,4,"Tx.An.Depr.5","Ts.An.Depr.5","Depr.An.Rt.5","Taxa Anual Depreciação 5","Tasa Anual Depreciacion 5","Depreciat.Annual Rate 5","@E 9999.9999","",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","","","","","","","","","S" })	
	AAdd(aSX3Alter,{"SN1",ProxSX3("SN1","N1_TPDEPR"),"N1_TPDEPR","C",1,0,"Tipo Deprec"	,"Tipo Deprec"	,"Tipo Deprec"	,"Tipo de Depreciacao","Tipo de Depreciacao","Tipo de Depreciacao","@!","Vazio() .Or. Pertence(' 15')",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","1=Cotas constantes;5=Cotas degressivas","1=Cotas constantes;5=Cotas degressivas","1=Cotas constantes;5=Cotas degressivas","","","","","1","S" })
	AAdd(aSX3Alter,{"SN1",ProxSX3("SN1","N1_NATBEM"),"N1_NATBEM","C",1,0,"Natureza Bem","Natureza Bem","Natureza Bem","Natureza do Bem","Natureza do Bem","Natureza do Bem","@!","Pertence('CIFBPR')",X3_USADO_EMUSO,"'C'","",0,X3_RESER,"","","","","","",""	,"","C=Corporeo;I=Incorporeo;F=Financeiro;B=Biológicos não consumiveis;P=Partes de Capital;R=Propriedades de Investimento","C=Corporeo;I=Incorporeo;F=Financeiro;B=Biológicos não consumiveis;P=Partes de Capital;R=Propriedades de Investimento","C=Corporeo;I=Incorporeo;F=Financeiro;B=Biológicos não consumiveis;P=Partes de Capital;R=Propriedades de Investimento","","","","","1","S"})
EndIf

// Campo N3_TIPREAV - Tipo da reavaliacao - Todos os paises
AAdd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TIPREAV"),"N3_TIPREAV","C",15,0,"Tipo de Reav","Tipo de Reav","Tipo de Reav","Tipo de Reavaliação","Tipo de Reavaliação","Tipo de Reavaliação","@!","Vazio().OR.ExistCpo('SN0','10'+M->N3_TIPREAV)",X3_USADO_EMUSO,"","SN010",0,X3_RESER,"","","S","S","A","R","","","","","","","","","","","S"})

// Campo N3_VMXDEPR - Valor máximo de depreciação - Brasil (BRA) E Portugal (PTG)
If Alltrim(cPaisLoc) $ "BRA/DOM/PTG"
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_VMXDEPR"),"N3_VMXDEPR","N",16,2,"Vl Max Depr","VAL MAX DEPR","MAX DEPR VL","Valor Máximo Depreciacao","Valor Maximo Depreciacion","Max. Depreciation Value","@E 9,999,999,999,999.99","Positivo() .And. AF010AVlGr() .And. AF010VlMax()",X3_USADO_EMUSO,"","",0,X3_RESER,"","","S","S","A","R","","","","","","","A010VLZERO('N3_VMXDEPR')","","","","S" })
Endif

// Tabela SNK
aAdd( aSX3Alter, {'SNK','01','NK_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'SNK','02','NK_GRUPO','C',4,0,'Grupo','Grupo','Group','Grupo do Bem','Grupo del Bien','Asset Group','@!','ExistCpo("SNG") .And. ExistChav("SNK", M->NK_GRUPO)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','SNG',1,	Chr(151) + Chr(128),'','S','','S','','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','03','NK_DGRUPO','C',40,0,'Descrição','Descripcion','Description','Descrição do Grupo do Bem','Descripcion Grupo Bien','Assets Grp.Desciption','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168),'If(!INCLUI,Posicione("SNG",1,xFilial("SNG")+SNK->NK_GRUPO,"NG_DESCRIC"),"")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','04','NK_CAMPO','C',10,0,'Campo','Campo','Field','Nome do campo','Nombre del campo','Field Name','@!','ExistCpo("SX3",,2) .And. LEFT(M->NK_CAMPO,3) $ "N1_#N3_" .And. ExistChav("SNK", M->NK_GRUPO+M->NK_CAMPO)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','ATFSX3',1,	Chr(151) + Chr(128),'','S','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','05','NK_TITULO','C',12,0,'Titulo','Titulo','Bill','Titulo do campo','Titulo del campo','Field Bill','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AtfIniPad("NK_TITULO")','',1,	Chr(151) + Chr(192),'','','','','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','06','NK_CBASE','C',100,0,'Cod. do Bem','Cod. Bien','Assets Cod.','Código base','Codigo base','Base Code','@!','A370VERFOR()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','07','NK_DESCRIC','C',25,0,'Descrição','Descripcion','Descrip.','Descrição do campo','Descripcion del campo','Field Desc.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AtfIniPad("NK_DESCRIC")','',1,	Chr(151) + Chr(192),'','','','','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'SNK','08','NK_UCBASE','C',10,0,'Ult Cod  Bem','Ult Cod Bien','Use asset cd','Ult. Código base do bem','Ult. Codigo base del bien','Ult. Code base do bem','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','','V','R','','','','','','','','','','','S'} )

// Tabela SNN
aAdd( aSX3Alter, {'SNN','01','NN_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','','N','','','','','','','','','','','033','',''} )
aAdd( aSX3Alter, {'SNN','02','NN_CODIGO','C',10,0,'Cod. do Bem','Bien','Goods Code','Código Base do Bem','Codigo Base del Bien','Asset Base Code','@!',"EXISTCHAV('SNN',M->NN_CODIGO+M->NN_ITEM)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'GETSXENUM("SNN","NN_CODIGO")','',1,	Chr(254) + Chr(65),'','','','S','A','R','€','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','03','NN_ITEM','C',4,0,'Item','Item','Item','Numero do Item','Numero del Item','Item Number','@!',"EXISTCHAV('SNN',M->NN_CODIGO+M->NN_ITEM)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,	Chr(254) + Chr(65),'','','','S','A','R','€','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','04','NN_AQUISIC','D',8,0,'Dt.Aquisicao','Fch Adquisic','Purchase Dt.','Data de Aquisição','Fecha de Adquisicion','Purchase Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','05','NN_DESCRIC','C',40,0,'Descr. Sint.','Desc. Sint.','Synth.Descr.','Descrição Sintética','Descripcion Sintetica','Synthetic Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','S','A','R','€','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','06','NN_QUANTD','N',9,3,'Quantidade','Cantidad','Quantity','Quantidade do Bem','Cantidad del Bien','Asset Quantity','@E 99,999.999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','S','A','R','€','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','07','NN_GRUPO','C',4,0,'Grupo','Grupo','Group','Grupo do Bem','Grupo del Bien','Asset Group','@!','(Vazio() .Or. ExistCpo("SNG")) .And. AF310GRUPO(.T.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SNG',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','08','NN_DTPREVI','D',8,0,'Dt.Prevista','Dt.Prevista','Dt.Prevista','Data Prevista','Data Prevista','Data Prevista','','DataValida()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(254) + Chr(65),'','','','S','A','R','€','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','09','NN_CODEFTV','C',10,0,'Cod Efet Bem','Cod Efet Bem','Cod Efet Bem','Codigo Efetivacao do Bem','Codigo Efetivacao do Bem','Codigo Efetivacao do Bem','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','10','NN_ITMEFTV','C',4,0,'Item Efetiv.','Item Efetiv.','Item Efetiv.','Codigo do Item Efetivado','Codigo do Item Efetivado','Codigo do Item Efetivado','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','11','NN_VORIG1','N',16,2,'Val Orig M1','Val Orig M1','Orig.Val.C1','Valor Original Moeda 1','Valor Original Moneda 1','Original Value Currency 1','@E 999,999,999,999.99',"IIf(aCols[n][1] != '05',POSITIVO(),.T.) .AND. AF310ACONV()",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','12','NN_TXDEPR1','N',9,4,'Tx.An.Depr.1','Ts.An.Depr.1','Dep.An.Rt.1','Taxa Anual Depreciação 1','Tasa Anual Depreciacion1','Depreciat.Annual Rate 1','@E 9,999.9999','POSITIVO() .and. IF(FINDFUNCTION("AF310ATAXA"), AF310ATAXA(),.T.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','13','NN_VORIG2','N',16,4,'Val Orig M2','Val Orig M2','Orig.Val.C2','Valor Original Moeda 2','Valor Original Moneda 2','Original Value Currency 2','@E 9,999,999,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','14','NN_TXDEPR2','N',9,4,'Tx.An.Depr.2','Ts.An.Depr.2','Dep.An.Rt.2','Taxa Anual Depreciação 2','Tasa Anual Depreciacion 2','Depreciat.Annual Rate 2','@E 9,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','15','NN_VORIG3','N',16,4,'Val Orig M3','Val Orig M3','Orig.Val.C3','Valor Original Moeda 3','Valor Original Moneda 3','Original Value Currency 3','@E 9,999,999,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','16','NN_TXDEPR3','N',9,4,'Tx.An.Depr.3','Ts.An.Depr.3','Dep.Ann.Rt.3','Taxa Anual Depreciação 3','Tasa Anual Depreciacion 3','Depreciat.Annual Rate 3','@E 9,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','17','NN_VORIG4','N',16,4,'Val Orig M4','Val Orig M4','Orig.Val.C4','Valor Original Moeda 4','Valor Original Moneda 4','Original Value Currency 4','@E 9,999,999,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','18','NN_TXDEPR4','N',9,4,'Tx.An.Depr.4','Ts.An.Depr.4','Dep.Ann.Rt.4','Taxa Anual Depreciação 4','Tasa Anual Depreciacion 4','Depreciat.Annual Rate 4','@E 9,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','19','NN_VORIG5','N',16,4,'Val Orig M5','Val Orig M5','Orig.Val.C5','Valor Original Moeda 5','Valor Original Moneda 5','Original Value Currency 5','@E 9,999,999,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','20','NN_TXDEPR5','N',9,4,'Tx.An.Depr.5','Ts.An.Depr.5','Depr.An.Rt.5','Taxa Anual Depreciação 5','Tasa Anual Depreciacion 5','Depreciat.Annual Rate 5','@E 9,999.9999','POSITIVO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNN','21','NN_CCONTAB','C',nTamConta,0,'Conta','Cuenta','Account','Conta Contabil','Cuenta Contable','Ledger Account','@!',"ExistCpo('CT1')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CCONTAB")','CT1',1,	Chr(254) + Chr(65),'','','','N','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNN','22','NN_CUSTBEM','C',nTamCCusto,0,'C Custo Bem','CCosto Bien','Asset CCent.','C Custo da Conta do Bem','Depto. de Cuenta del Bien','Asset Account C. Center','@!',"Vazio() .or. ExistCpo('CTT')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CUSTBEM")','CTT',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTT')",'','004','','S'} )
aAdd( aSX3Alter, {'SNN','23','NN_SUBCCON','C',nTamITCtb,0,'Item do Bem','Item Bien','Asset Item','Item Conta do Bem','Item Cuenta Contable Bien','Asset Account Item','@!',"Vazio() .or. ExistCpo('CTD')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_SUBCCON")','CTD',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTD')",'','005','','S'} )
aAdd( aSX3Alter, {'SNN','24','NN_CLVLCON','C',nTamClVlr,0,'Cl Vlr Bem','Cl Vlr Bien','Asset Vl.Cl.','Classe de Valor do Bem','Clase de Valor del Bien','Asset Value Class','@!',"Vazio() .or. ExistCpo('CTH')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CLVLCON")','CTH',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTH')",'','006','','S'} )
aAdd( aSX3Alter, {'SNN','25','NN_CDEPREC','C',nTamConta,0,'Cta Desp Dep','CtaGasto Dep','Acc.Depr.Exp','Conta Despesa Depreciacao','Cuenta Gasto Depreciacion','Depreciation Expense','@!',"Vazio() .or. ExistCpo('CT1')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CDEPREC")','CT1',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNN','26','NN_CCDESP','C',nTamCCusto,0,'Cc Des Depr','Cc Gst. Depr','Depr.Exp.CC','Centro Custo Desp Depr.','Centro Costo Gasto Depr.','Deprec.Expense C.Center','@!',"Vazio() .or. ExistCpo('CTT')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CCDESP")','CTT',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTT')",'','004','','S'} )
aAdd( aSX3Alter, {'SNN','27','NN_SUBCDEP','C',nTamITCtb,0,'Item Ds.Dep.','Item Gst.Dep','Dep.ex.it.','Item Despesa Depreciacao','Item Gasto Depreciacion','Deprec. exp. item','@!',"Vazio() .or. ExistCpo('CTD')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_SUBCDEP")','CTD',1,	Chr(146) + Chr(192),'','','','N','','','','','','','','',"CtbMovSaldo('CTD')",'','005','','S'} )
aAdd( aSX3Alter, {'SNN','28','NN_CLVLDEP','C',nTamClVlr,0,'Clvl Des.Dep','Clvl Gst.Dep','Depr.Exp.VL','Classe Vlr Despesa Dep.','Clase Valor Gasto Dep.','Deprec.Expense Vl.Class','@!',"Vazio() .or. ExistCpo('CTH')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CLVLDEP")','CTH',1,	Chr(130) + Chr(192),'','','','N','','','','','','','','',"CtbMovSaldo('CTH')",'','006','','S'} )
aAdd( aSX3Alter, {'SNN','29','NN_CCDEPR','C',nTamConta,0,'Cta Dep Acum','Cta Dep Acum','Acc.Dep.Acnt','Conta Deprec. Acumulada','Cuenta Deprec. Acumulada','Accumulated Depreciation','@!',"Vazio() .or. ExistCpo('CT1')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CCDEPR")','CT1',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3Alter, {'SNN','30','NN_CCCDEP','C',nTamCCusto,0,'Cc Depr Ac','Cc Depr Ac','Ac.Depr.CC','Centro Custo Dep. Acumul.','Centro Costo Dep. Acumul.','AccruedDeprec.C.Center','@!',"Vazio() .or. ExistCpo('CTT')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CCCDEP")','CTT',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTT')",'','004','','S'} )
aAdd( aSX3Alter, {'SNN','31','NN_SUBCCDE','C',nTamITCtb,0,'Item Dep.Ac.','Item Dep.Ac.','Ac.dep.item','Item Correcao Depreciacao','Item Correccion Depreciac','Deprec. correc. item','@!',"Vazio() .or. ExistCpo('CTD')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_SUBCCDE")','CTD',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTD')",'','005','','S'} )
aAdd( aSX3Alter, {'SNN','32','NN_CLVLCDE','C',nTamClVlr,0,'Clvl Dep.Acu','Clvl Dep.Acu','Ac.Depr.VC','Classe de Vlr Dep. Acum.','Clase de Vlr Dep. Acum.','AccrueDeprec.Vl.Class','@!',"Vazio() .or. ExistCpo('CTH')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'AF310AGRP("NN_CLVLCDE")','CTH',1,	Chr(130) + Chr(192),'','','','N','A','R','','','','','','',"CtbMovSaldo('CTH')",'','006','','S'} )
aAdd( aSX3Alter, {'SNN','33','NN_OK','C',2,0,'Flag Marca','Flag Marca','Flag Mark','Flag Marcação','Flag Marcacion','Flag Mark','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','','N','A','R','','','','','','','','','','','S'} )


//Tabela SN1
aAdd( aSX3Alter, {'SN1',ProxSX3("SN1","N1_QUALIFI"),'N1_QUALIFI','C',1,0,'Qualificação','Calificacion','Qualific.','Qualificação do bem','Calificacion del Bien','Asset Qualification','@!','PERTENCE("0|1|2|3|4|")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','','','','','1=Recuperável;2=Ocioso,3=Irrecuperável;4=Anti-econômico','1=Recuperable;2=Inactivo,3=Irrecuperable;4=Anti-economico','1=Recoverable; 2=Idle,3=Unrecoverable; 4=Uneconomic','','','','','','S'} )

// Exclui campos do SNJ prevalecendo a estrutura criada neste aplicador
aAreaSX3 := SX3->(GetArea())
// Marca e modelo do ativo - especifico Peru
If cPaisLoc == "PER"
	aAdd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR"),"N3_TPDEPR","C",1,0,"Tipo deprec.","Tipo deprec","Type deprec","Tipo de depreciação","Tipo de depreciacion","Type of depreciation","@!","Vazio() .OR. Pertence('1234')",X3_USADO_EMUSO,"","",0,X3_RESER,"","","","","","","","","1=Linha Reta;2=Declinio de Saldo;3=Soma dos Anos;4=Unidades Produzidas","1=Linea Recta;2=Declinio de Saldo;3=Suma de los Anos;4=Unidades Producidas","1=Straight Line;2=Declining Balance;3=Sum of the Year;4=Produced Unities","","","","","","S" })
EndIf

#IFDEF TOP
// Campos da Nova Tabela SNZ - Rastreabilidade de Ativos
aAdd( aSX3Alter, {'SNZ','01','NZ_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','',X3_USADO_NAOUSADO,'','',1,X3_RES,'','','S','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'SNZ','02','NZ_TABORI','C',03,0,'Tab Origem','Arch Origen','Origin File','Tabela Origem','Arch Origen','Origin File','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNZ','03','NZ_RECORI','N',14,0,'Rec Origem','Reg Origen','Origin Rec','Registro Origem','Registro Origen','Origin Record','99999999999999','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNZ','04','NZ_CHVORI','C',250,0,'Chave Origem','Clave Origen','Source Key','Chave Origem','Clave Origen','Source Key','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNZ','05','NZ_RECDES','N',14,0,'Rec Destino','Reg Destino','Target Rec','Registro Destino','Registro Destino','Record Target','99999999999999','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'SNZ','06','NZ_CHVDES','C',250,0,'Chave Destino','Clave Destino','Target Key','Chave Destino','Clave Destino','Target Key','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
#ELSE
aAdd( aSX3Del, {'SNZ','01','NZ_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','',X3_USADO_NAOUSADO,'','',1,X3_RES,'','','S','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3Del, {'SNZ','02','NZ_TABORI','C',03,0,'Tab Origem','Arch Origen','Origin File','Tabela Origem','Arch Origen','Origin File','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Del, {'SNZ','03','NZ_RECORI','N',14,0,'Rec Origem','Reg Origen','Origin Rec','Registro Origem','Registro Origen','Origin Record','99999999999999','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Del, {'SNZ','04','NZ_CHVORI','C',250,0,'Chave Origem','Clave Origen','Source Key','Chave Origem','Clave Origen','Source Key','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Del, {'SNZ','05','NZ_RECDES','N',14,0,'Rec Destino','Reg Destino','Target Rec','Registro Destino','Registro Destino','Record Target','99999999999999','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Del, {'SNZ','06','NZ_CHVDES','C',250,0,'Chave Destino','Clave Destino','Target Key','Chave Destino','Clave Destino','Target Key','@!','',X3_USADO_OBRIGATO,'','',1,X3_RESEROBRIG,'','','S','N','','','','','','','','','','','','','S'} )
#ENDIF

// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

// Exclusao do campo na tabela Itens das NF de Entrada ÄÄÄÄÄÄÄÄ
aAdd( aSX3Del, {'SD1',ProxSX3("SD1","D1_GRPBENS"),'D1_GRPBENS','C',4,0,'Grupo','Grupo','Group','Grp de Bens','Grp del Biens','Asset Group','@!','',X3_USADO_EMUSO,'','',1,'','','','','S','','','','','','','','','','','','','S'} )
// Exclusao do campo na Tabela Nomenclatura Comum no Mercosul Ä
aAdd( aSX3Del, {'SYD',ProxSX3("SYD","YD_MESCPIS"),'YD_MESCPIS','N',2,0,'Mes Crd Imp','Mes Crd Fis','M Tax Credit','Mês p/crédito de impostos','Mes de crédito fiscal','Month for tax credit',"99",'',X3_USADO_EMUSO,'','',1,'','','','','N','','',X3_USADO_OBRIGATO,'','','','','','','','','','S'} )
// Exclusao de campos na Tabela Ativo Imobilizado ÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd( aSX3Del, {'SN1',ProxSX3("SN1","N1_APRPIS"),'N1_APRPIS','N',18,2,'Vl Crd PIS','Vl Cd Fiscal','Tax Credit','Vl Crd PIS','Vl Cd Fiscal','Tax Credit',"999,999,999,999,999.99",'',X3_USADO_EMUSO,'','',1,'','','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3Del, {'SN1',ProxSX3("SN1","N1_APRCOF"),'N1_APRCOF','N',18,2,'Vl Crd Cofins','Vl Cd Fiscal','Tax Credit','Vl Crd Cofins','Vl Cd Fiscal','Tax Credit',"999,999,999,999,999.99",'',X3_USADO_EMUSO,'','',1,'','','','','N','','','','','','','','','','','','','S'} )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

// Valor de Aquisicao NF ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAdd( aSX3Alter, {"SN1",ProxSX3("SN1","N1_VLAQUIS"),"N1_VLAQUIS","N",18,2,"Vl Aquisicao","V Aquisicion","Acquis value","Valor de Aquisicao","Valor de adquisicion","Acquisition value","@E 999,999,999,999,999.99","Positivo()",X3_USADO_EMUSO,"","",1,"","","","","N","","","","","","","","","","","","1","S"} )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

// SN1 - Campo de Rotina de Origem - 11/11/10 - Rodrigo Gimenes
//           ARQU ,ORD                        , X3_CAMPO   ,TIP,TM,D, X3_TITULO    , X3_TITSPA    , X3_TITENG    , X3_DESCRIC                , X3_DESCSPA                , X3_DESCENG                	, X3_PICTURE , X3_VALID, X3_USADO , X3_RELACAO, X3_F3  ,NIVEL,RSRV,CK,TRIG,PROPR,BRW,VIS,CTX,OBRIG, X3_VLDUSER , X3_CBOX, X3_CBOXSPA, X3_CBOXENG,PICTVAR, X3_WHEN,INIBRW,GRPSXG,FOLDER,PYME
aAdd( aSX3 ,{"SN1",ProxSX3("SN1","N1_ORIGEM"),"N1_ORIGEM","C", 15,0,"Rot Origem" ,"Fuente Ctrl" ,"Routine src" ,"Rotina de Origem do Ativo","Rutina fuente de Activo" ,"Asset Routine source","@!","",X3_USADO_EMUSO,"","",1,"","","" ,"" ,"","V","","","","","","","","" ,"","","" ,"S" })

//Alterações nos campos da SN1 - Cadastros de Ativo Fixo 
//Rotina de Solicitação de Baixa/Transf. de Ativos - FNC 00000001705/2011
aAdd( aSX3Alter, { "SN1", ProxSX3( "SN1", "N1_LOCAL"   ), "N1_LOCAL"  , "C", nTamLocBem, 0, "Endereco"    , "Lugar"        , "Location"       , "Endereco"                 , "Lugar"                       , "Location"                  , "@!", 'IIF(FindFunction("AF010VLoc"), AF010VLoc(), .T.)'    , X3_USADO_EMUSO   , ""                                                                                        , "SNL", 1, "’À", "", "S", "", "N", "" , "" , "" , "", ""                                                                                                                        , ""                                                                                                                            , ""                                                                                                              , "", "", "", "058", "6", "S" } )
aAdd( aSX3Alter, { "SN1", ProxSX3( "SN1", "N1_PRODUTO" ), "N1_PRODUTO", "C", nTamProd  , 0, "Cód. Produto", "Cod. Producto", "Prod.Code"	     , "Código do Produto", "Codigo del Producto", "Product Code", "@!", 'ExistCpo( "SB1", M->N1_PRODUTO )', X3_USADO_EMUSO, "", "SB1", 1, "’À", "", "" , "", "N", "", "", "", "", "", "", "", "", "", "", "030", "3", "S" } )
aAdd( aSX3Alter, { "SN1", ProxSX3( "SN1", "N1_STATUS"  ), "N1_STATUS" , "C", 1         , 0, "Status Bem"  , "Estado Bien"  , "Asset Status"  , "Status Atual do Bem"      , "Estado Atual de Bien"        , "Asset Status"              , "@!", 'Pertence(" 0|1|2|3|4")'                     , X3_USADO_EMUSO   , '"1"'                                                                                     , ""   , 1, "†À", "", "" , "", "N", "" , "" , "" , "", "0=Pendente de classificacao;1=Em Uso;2=Bloqueado por usuario;3=Bloqueado por local;4=Transferencia interna entre filiais", "0=Pendiente de clasificacion;1=En Uso;2=Bloqueado por usuario;3=Bloqueado por lugar;4=Transferencia interna entre sucursales", "0=Missing Classification;1=In Use;2=Blocked by user;3=Blocked by location;4=Internal transfer between branches", "", "", "", ""   , "1", "S" } )
aAdd( aSX3Alter, { "SN1", ProxSX3( "SN1", "N1_DLOCAL"  ), "N1_DLOCAL" , "C", 80        , 0, "Desc. Local" , "Desc. Lugar"  , "Location Desc.", "Descrição do local do bem", "Descripcion de Lugar de Bien", "Asset Location Description", "@!", ""                                           , "À€€€€€€€€€€€€€€", 'Posicione( "SNL", 1, xFilial( "SNL" ) + M->N1_LOCAL, "NL_DESCRIC" ) ', ""   , 1, "„€", "", "" , "", "" , "V", "V", "" , "", ""                                                                                                                        , ""                                                                                                                            , ""                                                                                                              , "", "", "", ""   , "6", "S" } )
aAdd( aSX3Alter, { "SN1", ProxSX3( "SN1", "N1_OK"      ), "N1_OK"     , "C", 2         , 0, "Flag Marca"  , "Flag Marca"   , "Flag"    , "Flag Marcação"            , "Flag Marcacion"               , "Set a Flag"             , ""  , ""                                           , X3_USADO_NAOUSADO, ""                                                                                        , ""   , 1, ""  , "", "" , "", "N", "" , "" , "N", "", ""                                                                                                                        , ""                                                                                                                            , ""                                                                                                              , "", "", "", ""   , "" , "S" } )

//Criação dos campos da Tabela SNM - Documentos de Solicitação   
dbSelectArea("SX3")
aAreaSX3 := SX3->(GetArea())
dbSetOrder(2)
If MsSeek("NM_VLRBAIX")
	RecLock("SX3")
	Replace X3_TAMANHO With 16
	Replace X3_PICTURE With "@E 9,999,999,999,999.99"
	MsUnlock()
EndIf
RestArea(aAreaSX3)
RestArea(aArea)

dbSelectArea("SX3")
aAreaSX3 := SX3->(GetArea())
dbSetOrder(2)
If MsSeek("NM_VLVENDA")
	RecLock("SX3")
	Replace X3_TAMANHO With 16
	Replace X3_PICTURE With "@E 9,999,999,999,999.99"
	MsUnlock()
EndIf
RestArea(aAreaSX3)
RestArea(aArea)


aAdd( aSX3Alter, { "SNM", "01", "NM_FILIAL" , "C", nTamFil		, 0		, "Filial"      , "Sucursal"		, "Branch"			, "Filial do Sistema"         , "Sucursal del Sistema"     , "System Branch"				, ""        				, ''																																				, aSX3Copia[01,2], ''																									, ""		, 1 ,aSX3Copia[01,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", "033"	, "", "S" } )
aAdd( aSX3Alter, { "SNM", "02", "NM_CODIGO" , "C", 6   			, 0   	, "Cód. Solic." , "Cod. Solic."		, "Req. Code"		, "Código da solicitação"     , "Codigo de la solicitud"   , "Request Code"				, "@!"      				, 'ExistChav( "SNM" )'																															, aSX3Copia[02,2], 'GetSX8Num( "SNM", "NM_CODIGO" )'																	, ""		, 1, aSX3Copia[02,3], "", ""	, "", "S", ""	, ""	, "", "", "", "", "", "", 'INCLUI', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "03", "NM_DATSOL" , "D", 8   			, 0   	, "Data Solic." , "Fecha Solic."	, "Req. Date"		, "Data da Solicitação"       , "Fecha de la Solicitud    ", "Request Date             ", ""        				, ''												   																								, aSX3Copia[02,2], 'dDataBase'																							, ""		, 1, aSX3Copia[02,3], "", ""	, "", "S", "V"	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "04", "NM_HORSOL" , "C", 4   			, 0		, "Hora Solic." , "Hora Solic."		, "Req. Time"		, "Hora da solicitação"       , "Hora de la solicitud     ", "Request Time             ", "@R 99:99"				, ''																																				, aSX3Copia[02,2], 'Left( StrTran( Time(), ":", "" ), 4 )' 															, ""		, 1, aSX3Copia[02,3], "", ""	, "", "",  "V"	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "05", "NM_CBASE"  , "C", 10  			, 0		, "Cod. do Bem" , "Cod. Bien"		, "Asset Code"	, "Código Base do Bem"        , "Código Base del Bien"	   , "Asset Base Code          ", "@!"      				, 'ExistCpo( "SN1", M->NM_CBASE,,,, !Empty( M->NM_ITEM ) )'																					, aSX3Copia[02,2], ''									   																, "SN1"	, 1, aSX3Copia[02,3], "", ""	, "", "S", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "06", "NM_ITEM"   , "C", 4   			, 0   	, "Código Item" , "Codigo Item"		, "Item Code"		, "Código do Item do Bem"     , "Código del Item del Bien" , "Asset Item Code          ", "@!"      				, 'ExistCpo( "SN1", M->NM_CBASE + M->NM_ITEM )'																								, aSX3Copia[02,2], ''									   																, ""		, 1, aSX3Copia[02,3], "", ""	, "", "S", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "07", "NM_TIPO"   , "C", 2   			, 0  	, "Tipo Ativo"  , "Tipo Activo"		, "Asset Type"	, "Tipo do Ativo"             , "Tipo del Activo          ", "Asset Type               ", "@9"      				, 'ExistCpo("SN3", M->NM_CBASE + M->NM_ITEM + M->NM_TIPO) .And. ExistChav("SNM", M->NM_CBASE + M->NM_ITEM + M->NM_TIPO + "1", 2)'	, aSX3Copia[02,3], ''																									, ""		, 1, aSX3Copia[02,3], "", ""	, "", "S", "", "", "", "", "", "", "", "", '', "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "08", "NM_DESCBEM", "C", 40  			, 0  	, "Descr. Bem"  , "Descr. Bien"		, "Asset Desc."	, "Descrição do Bem"          , "Descripcion del Bien     ", "Asset Description        ", "@!"      				, ''											   																									, aSX3Copia[02,2], 'IF ( !INCLUI, POSICIONE ( "SN1", 1, xFilial("SN1")+SNM->NM_CBASE + SNM->NM_ITEM, "N1_DESCRIC" ), "" )'		, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", "V", "V", "", "", "", ""	, "", "", '', "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "09", "NM_CDHSOL" , "C", 6   			, 0   	, "Cd. Hist Sol", "Cd. Hist Sol"	, "Req Hist Cd"	, "Cód. Hist. da solicitação" , "Cod. Hist.de la solicitud", "Request History Code     ", "@!"      				, ''											   																									, aSX3Copia[01,2], 'GetSX8Num( "SNM", "NM_CDHSOL" )'																	, ""		, 1, aSX3Copia[01,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "10", "NM_HISTSOL", "M", 80  			, 0   	, "Hist. Solic.", "Hist. Solic."	, "Req. Hist."	, "Histórico da Solicitação"  , "Historial de la solicitud", "Request History          ", "@!"      				, ''											   																									, aSX3Copia[02,2], 'If ( !Inclui, MsMM( SNM->NM_CDHSOL, 80 ), "" )'												, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", ""	, "V"	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "11", "NM_CDHREJ" , "C", 6   			, 0   	, "Cd. Hist Rej", "Cd. Hist Rec"	, "Rej Hist Cd"	, "Cód. Hist. da Rejeição"    , "Cod. Hist. del Rechazo   ", "Rejection History Code   ", "@!"      				, ''											   																									, aSX3Copia[01,2], 'GetSX8Num( "SNM", "NM_CDHREJ" )'																	, ""		, 1, aSX3Copia[01,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "12", "NM_HISTREJ", "M", 80  			, 0  	, "Hist. Rejeic", "Hist. Rech"		, "Rej. Hist."	, "Histórico da rejeição"     , "Historial del rechazo    ", "Rejection History        ", "@!"      				, ''																																				, aSX3Copia[01,2], 'If ( !Inclui, MsMM( SNM->NM_CDHREJ, 80 ), "" )'												, ""		, 1, aSX3Copia[01,3], "", ""	, "", "", ""	, "V"	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "13", "NM_SITSOL" , "C", 1   			, 0  	, "Situação"    , "Situacion"		, "Status"			, "Situação da solicitação"   , "Situacion de la Solicitud", "Request Status           ", ""        				, ''											   																									, aSX3Copia[02,2], '"1"'									   																, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", "V"	, ""	, "", "", "1=Pendente;2=Aprovada;3=Rejeitada", "1=Pendiente;2=Aprobada;3=Rechazada", "1=Pending; 2=Approved; 3=Rejected", "", '', "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "14", "NM_USRSOL" , "C", 6   			, 0  	, "Solicitante" , "Solicitante"		, "Requester"		, "Usuário solicitante"       , "Usuario solicitante      ", "Requester User           ", ""        				, ''											   																									, aSX3Copia[01,2], '__cUserId'																			   				, ""		, 1, aSX3Copia[01,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "15", "NM_NMUSSOL", "C", 30  			, 0   	, "Nome solic." , "Nombre solic"	, "Req. Name"		, "Nome usuário solicitante"  , "Nombre usuario solicitant", "Requester User Name      ", ""        				, ''											   																									, aSX3Copia[03,2], 'UsrFullName( __cUserId )'																			, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "V"	, "V"	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "16", "NM_USRAPV" , "C", 6   			, 0   	, "Apr/Rej. Por", "Apr/Rech.Por"	, "Appr/Rej by"	, "Usuário que Aprov. ou Rej" , "Usuario que Aprob.o Rech ", "Approv. or Rej. User     ", ""        				, ''											   																									, aSX3Copia[01,2], '__cUserId'																							, ""		, 1, aSX3Copia[01,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "17", "NM_NMUSAPV", "C", 30  			, 0   	, "Nome aprov." , "Nombre aprob"	, "Appr. Name"	, "Nome do usuário aprovador" , "Nombre del usuario aprob ", "Approver User Name       ", ""        				, ''											   																									, aSX3Copia[03,2], 'UsrFullName( __cUserId )'																			, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "V"	, "V"	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "18", "NM_TIPOSOL", "C", 1   			, 0   	, "Tipo"        , "Tipo"				, "Type"			, "Tipo da solicitação"	      , "Tipo de la solicitud     " , "Request Type            ", ""        				, ''																																				, aSX3Copia[02,2], ''										 													  		, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", "V"	, ""	, "", "", "1=Baixa;2=Transferência", "1=Baja;2=Transferencia", "1=Write-off; 2=Transfer", "", '', "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "19", "NM_DTAPVRE", "D", 8   			, 0   	, "Dt. Apv/Rej.", "Fch.Apb/Rech"	, "Appr/Rej Dt"	, "Data aprovação/rejeição"   , "Fecha Aprobacion/Rechazo ", "Approval/Rejection Date  ", ""        				, ''											   																									, aSX3Copia[03,2], 'dDataBase'																							, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "V"	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "20", "NM_HRAPVRE", "C", 4   			, 0   	, "Hr. Apv/Rej.", "Hr.Apb/Rech"		, "Appr/Rej T"	, "Hora Aprovação/Rejeição"   , "Hora Aprobacion/Rechazo  ", "Approval/Rejection Time  ", "@R 99:99"				, ''											   																									, aSX3Copia[03,2], 'Left ( StrTran ( Time(), ":", "" ), 4 )'														, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "V"	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "21", "NM_DTBAIXA", "D", 8   			, 0   	, "Dt. Baixa"   , "Fch.Baja"		, "Write-Off Dt."	, "Data efetiva da baixa"     , "Fecha efectiva de la baja", "Effective Write-off Date ", ""        				, 'AF030DtBx( dBaixa030 )'						   																								, aSX3Copia[02,2], 'dDataBase'																							, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", ""	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "22", "NM_FILDEST", "C", nTamFil		, 0		, "Filial Dest.", "Sucursal Dest."	, "Branch Dest."	, "Filial de destino"         , "Sucursal de destino      ", "Branch Dest.             ", ""        				, 'ExistCpo( "SM0", cEmpAnt + M->NM_FILDEST )'	   																							, aSX3Copia[02,2], 'cFilAnt'																				   			, "SM0_01"	, 1, aSX3Copia[02,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", "033"	, "1", "S" } )
aAdd( aSX3Alter, { "SNM", "23", "NM_GRUPO"  , "C", 4   			, 0   	, "Grupo"       , "Grupo"			, "Group"			, "Grupo do Bem"              , "Grupo del Bem            ", "Asset Group              ", ""       			 	, 'Vazio() .Or. ExistCpo( "SNG", M->NM_GRUPO )'	   																							, aSX3Copia[03,2], ''	   																								, "SNG"	, 1, aSX3Copia[03,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", '', "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "24", "NM_MOTBX"  , "C", 2   			, 0   	, "Mot. Baixa"  , "Mot. Baja"		, "Write-off Re"	, "Motivo da Baixa"           , "Motivo de la Baja        ", "Reason for Write-off     ", ""        				, 'ExistCpo( "SX5", "16" + M->NM_MOTBX )'		  																								, aSX3Copia[03,2], ''	   																								, "16"		, 1, aSX3Copia[03,3], "", ""	, "", "", ""	, ""	, "", "", "", "", "", "", 'NM_TIPOSOL == "1"'	, "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "25", "NM_QTDBX"  , "N", 11  			, 3   	, "Qtd. Baixada", "Ctd.Dada Baj"	, "Amt Written"	, "Quantidade baixada"        , "Cantidad dada baja       ", "Amount Written Off       ", "@E 9,999,999.999"    , 'AF030Quant( M->NM_QTDBX, @M->NM_PERCBX, SN->N1_QUANTD )'																					, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", ""	, ""	, "", ""								, "", "", "", "", 'NM_TIPOSOL == "1"'	, "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "26", "NM_PERCBX" , "N", 12  			, 8   	, "Perc Baixado", "Porc d/ de B"	, "WrittenOff %"	, "Percentual baixado"        , "Porc dado de baja        ", "Percentage Written Off   ", "@E 999.99999999"     , 'AF030Perc( M->NM_PERCBX, @M->NM_QTDBX, SN1->N1_QUANTD )'																					, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", ""	, ""	, "", ""								, "", "", "", "", ''					, "", "", "1", "S" } )
aAdd( aSX3Alter, { "SNM", "27", "NM_VLRBAIX", "N", 16  			, 2   	, "Vlr. Baixa"  , "Vlr. Baja"		, "Write-off Vl"	, "Valor da baixa"            , "Valor de la baja         ", "Write-off Value          ", "@E 9,999,999,999,999.99", 'Positivo() .And. AF030Valor( M->NM_VLRBAIX, 1, M->N1_QUANTD, M->NM_QTDBX )'															, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "1"'  										, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "28", "NM_VLVENDA", "N", 16  			, 2   	, "Vlr. Venda"  , "Vlr. Venta"		, "Sales Value "	, "Valor de Venda"            , "Valor de Venta           ", "Sales Value              ", "@E 9,999,999,999,999.99", 'Positivo() .And. NM_VLVENDA > 0'																											, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "1"'							, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "29", "NM_CCUSTO" , "C", nTamCCusto	, 0		, "CC Despesa"  , "CC Gasto"		, "Expense CC  "	, "Centro de Custo Despesa"   , "Centro de Costo Gasto    ", "Expense Cost Center      ", "@!"      				, 'Vazio() .Or. CTB105CC()'																														, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CTBMovSaldo( "CTT" )', "", "004"	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "30", "NM_LOCAL"  , "C", nTamLocBem	, 0		, "Local do bem", "Lugar Bien"		, "Asset Loc.  "	, "Código do local"           , "Codigo del lugar         ", "Location Code            ", "@!"      				, 'ExistCpo( "SNL", M->NM_LOCAL )'																												, aSX3Copia[03,2], ''																									, "SNL"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "058"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "31", "NM_CCONTAB", "C", nTamConta	, 0		, "Conta"       , "Cuenta"			, "Account     "	, "Conta do Bem"              , "Cuenta del Bien          ", "Asset Account            ", "@!"      				, 'Vazio() .Or. CTB105Cta()' 																													, aSX3Copia[03,2], ''																									, "CT1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "003"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "32", "NM_CCORREC", "C", nTamConta 	, 0		, "Conta Correc", "Cta Correc"		, "Account Corr"	, "Conta Correção"            , "Cta Correccion           ", "Correction Account       ", "@!"      				, 'Vazio() .Or. CTB105Cta()' 																													, aSX3Copia[03,2], ''																									, "CT1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "003"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "33", "NM_CDEPREC", "C", nTamConta 	, 0		, "Cta Desp Dep", "Cta Gast Dep"	, "Dep Exp Acc "	, "Conta desp de depreciação" , "Cuenta gasto depreciacion", "Dep. Exp. Account        ", "@!"      				, 'Vazio() .Or. CTB105Cta()' 																													, aSX3Copia[03,2], ''																									, "CT1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "003"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "34", "NM_CDDEPR" , "C", nTamConta	, 0		, "Cta Dep Acum", "Cta Dep Acum"	, "Accr Dep Acc"	, "Conta deprec. acumulada"   , "Cuenta deprec. acumulada ", "Accrued Dep. Acc.        ", "@!"      				, 'Vazio() .Or. CTB105Cta()' 																													, aSX3Copia[03,2], ''																									, "CT1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "003"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "35", "NM_CDESP"  , "C", nTamConta	, 0		, "Cta Cor Depr", "Cta Cor Depr"	, "Dep Ch Acc  "	, "Conta corr. depreciação"   , "Cuenta corr. depreciacion", "Depreciation Ch. Acc.    ", "@!"      				, 'Vazio() .Or. CTB105Cta()' 																													, aSX3Copia[03,2], ''																									, "CT1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2"'							, "", "003"	, "2"	, "S" } )
aAdd( aSX3Alter, { "SNM", "36", "NM_CUSTBEM", "C", nTamCCusto	, 0		, "CC do Bem"   , "CC del Bien "	, "Asset CA    "	, "CC do Bem"                 , "CC del Bien              ", "Asset CA                 ", "@!"     			 	, 'Vazio() .Or. CTB105Cc()'  																													, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTT" )', "", "004"	, "3"	, "S" } )
aAdd( aSX3Alter, { "SNM", "37", "NM_CCCORR" , "C", nTamCCusto	, 0		, "CC correção" , "CC correccio"	, "Index. CA   "	, "CC correção monetária"     , "CC correccion monetaria  ", "Indexation CA            ", "@!"      				, 'Vazio() .Or. CTB105Cc()'  																													, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTT" )', "", "004"	, "3"	, "S" } )
aAdd( aSX3Alter, { "SNM", "38", "NM_CCDESP" , "C", nTamCCusto	, 0		, "CC Desp Depr", "CC Gast Depr"	, "Dep Exp CA  "	, "CC desp. de depreciação"   , "CC gasto depreciacion    ", "Depreciation Exp. CA     ", "@!"      				, 'Vazio() .Or. CTB105Cc()'  																													, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTT" )', "", "004"	, "3"	, "S" } )
aAdd( aSX3Alter, { "SNM", "39", "NM_CCCDEP" , "C", nTamCCusto	, 0		, "CC Depr Acum", "CC Depr Acum"	, "Accr Dep CA "	, "CC da deprec. acumulada"   , "CC de la deprec. acumulad", "Accrued Dep. CA          ", "@!"      				, 'Vazio() .Or. CTB105Cc()'  																													, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTT" )', "", "004"	, "3"	, "S" } )
aAdd( aSX3Alter, { "SNM", "40", "NM_CCCDES" , "C", nTamCCusto	, 0		, "CC Corr Depr", "CC Corr Depr"	, "Dep Ind CA  "	, "CC corr. da depreciação"   , "CC corr.de la depreciacio", "Depreciation Index. CA   ", "@!"      				, 'Vazio() .Or. CTB105Cc()'  																													, aSX3Copia[03,2], ''																									, "CTT"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTT" )', "", "004"	, "3"	, "S" } )
aAdd( aSX3Alter, { "SNM", "41", "NM_ITBEM"  , "C", nTamITCtb	, 0		, "Item do bem" , "Item bien   "	, "Asset Item  "	, "Item contábil do bem"      , "Item contable bien       ", "Accounting Asset Item    ", "@!"      				, 'Vazio() .Or. CTB105Item()'																													, aSX3Copia[03,2], ''																									, "CTD"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTD" )', "", "005"	, "4"	, "S" } )
aAdd( aSX3Alter, { "SNM", "42", "NM_ITCORR" , "C", nTamITCtb	, 0		, "Item correc.", "Item correc."	, "Item correc."	, "Item correção monetária"   , "Item correccion monetaria", "Monetary adjustment item ", "@!"      				, 'Vazio() .Or. CTB105Item()'																													, aSX3Copia[03,2], ''																									, "CTD"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTD" )', "", "005"	, "4"	, "S" } )
aAdd( aSX3Alter, { "SNM", "43", "NM_ITDESP" , "C", nTamITCtb	, 0		, "It Desp Depr", "It Gast Depr"	, "Dep Exp Item"	, "Item desp. de depreciação" , "Item gasto depreciacion  ", "Depreciation Exp. Item   ", "@!"      				, 'Vazio() .Or. CTB105Item()'																													, aSX3Copia[03,2], ''																									, "CTD"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTD" )', "", "005"	, "4"	, "S" } )
aAdd( aSX3Alter, { "SNM", "44", "NM_ITCDEP" , "C", nTamITCtb	, 0		, "It Depr Acum", "It Depr Acum"	, "Accr Dep It "	, "Item da deprec. acumulada" , "Item de deprec. acumulada", "Accrued Dep. Item        ", "@!"      				, 'Vazio() .Or. CTB105Item()'																													, aSX3Copia[03,2], ''																									, "CTD"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTD" )', "", "005"	, "4"	, "S" } )
aAdd( aSX3Alter, { "SNM", "45", "NM_ITCDES" , "C", nTamITCtb	, 0		, "It Corr Depr", "It Corr Depr"	, "Dep Ind It  "	, "Item da corr. depreciação" , "Item da corr. depreciac. ", "Depreciation Index. Item ", "@!"      				, 'Vazio() .Or. CTB105Item()'																													, aSX3Copia[03,2], ''																									, "CTD"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTD" )', "", "005"	, "4"	, "S" } )
aAdd( aSX3Alter, { "SNM", "46", "NM_CLVLBEM", "C", nTamClVlr	, 0		, "Cl. Vlr. Bem", "Cl. Vlr.Bien"	, "Asset Vl Cl "	, "Classe de Valor do bem"    , "Clase de Valor del bien  ", "Asset Value Class        ", "@!"      				, 'Vazio() .Or. CTB105ClVl()'																													, aSX3Copia[03,2], ''																									, "CTH"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTH" )', "", "006"	, "5"	, "S" } )
aAdd( aSX3Alter, { "SNM", "47", "NM_CLVLCOR", "C", nTamClVlr	, 0		, "Cl Vlr Corr.", "Cl Vlr Corr."	, "Ind Vl Cl   "	, "Cl Vlr da corr. monetária" , "Cl Vlr de la corr.monetar", "Indexation Vl Class      ", "@!"      				, 'Vazio() .Or. CTB105ClVl()'																													, aSX3Copia[03,2], ''																									, "CTH"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTH" )', "", "006"	, "5"	, "S" } )
aAdd( aSX3Alter, { "SNM", "48", "NM_CLVLDEP", "C", nTamClVlr	, 0		, "ClVl Des Dep", "ClVl Gast De"	, "Dep Exp VlCl"	, "Cl Vl desp de depreciação" , "Cl Vl gasto depreciacion ", "Depreciation Exp. Vl Clas", "@!"      				, 'Vazio() .Or. CTB105ClVl()'																													, aSX3Copia[03,2], ''																									, "CTH"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTH" )', "", "006"	, "5"	, "S" } )
aAdd( aSX3Alter, { "SNM", "49", "NM_CLVLCDE", "C", nTamClVlr	, 0		, "ClVl Dep Acu", "ClVl Dep Acu"	, "AccrDep VlCl"	, "Cl Vl deprec. acumulada"   , "Cl Vl deprec. acumulada  ", "Accrued Dep. Vl Class    ", "@!"      				, 'Vazio() .Or. CTB105ClVl()'																													, aSX3Copia[03,2], ''																									, "CTH"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTH" )', "", "006"	, "5"	, "S" } )
aAdd( aSX3Alter, { "SNM", "50", "NM_CLVLDES", "C", nTamClVlr	, 0		, "ClVl Cor Dep", "ClVl Cor Dep"	, "Dep Ind VlCl"	, "Cl Vl corr da depreciação" , "Cl Vl corr depreciacion  ", "Depreciation Ind Vl Cl   ", "@!"      				, 'Vazio() .Or. CTB105ClVl()'																													, aSX3Copia[03,2], ''																									, "CTH"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_TIPOSOL == "2" .And. CtbMovSaldo( "CTH" )', "", "006"	, "5"	, "S" } )
aAdd( aSX3Alter, { "SNM", "51", "NM_GERANF" , "C", 1				, 0		, "Gera NFS"    , "Gener FactS "	, "Generate NFS"	, "Gera Nota Fiscal"          , "Genera factura           ", "Generate Invoice         ", ""        				, 'Pertence( "12" )'         																													, aSX3Copia[02,2], '"2"'																									, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", "", "", "", "", "1=Sim;2=Não"					, "1=Si;2=No", "1=Yes; 2=No", "", ''									   		, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "52", "NM_NOTA"   , "C", nTamNota  	, 0		, "Num. NF"     , "Num. Fact   "	, "Inv. Number "	, "Número da Nota Fiscal"     , "Numero de la Factura     ", "Invoice Number           ", "@!"      				, 'ExistCpo( "SF2", M->NM_NOTA )'																												, aSX3Copia[03,2], ''																									, "SF2"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1"'					   		, "", "018"	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "53", "NM_SERIE"  , "C", 3   			, 0   	, "Série"       , "Serie       "	, "Series      "	, "Série da Nota"             , "Serie de Factura         ", "Invoice Series           ", ""        				, 'ExistCpo( "SF2", M->NM_NOTA + M->NM_SERIE )'																								, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1"'					   		, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "54", "NM_TESNFS" , "C", 3   			, 0   	, "TES Saída"   , "TES Salida  "	, "Outflow TIO "	, "TES Saída"                 , "TES Salida               ", "Outflow TIO              ", ""        				, 'ExistCpo( "SF4", M->NMTESNFS )'																												, aSX3Copia[03,2], ''																									, "SF4"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1"'							, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "55", "NM_CLASNFE", "C", 1   			, 0   	, "Tip Clas NFE", "TipCls FactE"	, "NFE Clas Tp "	, "Tipo classificação NFE"    , "Tipo clasificacion FactE ", "NFE Classification Type  ", ""        				, 'Pertence( "12" )'               			   																								, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", "1=A Classificar;2=Classificada"	, "1=Por Clasificarse;2=Clasificada", "1=To Classify; 2=Classified", "", 'NM_GERANF == "1"'							, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "56", "NM_TESNFE" , "C", 3   			, 0   	, "TES Entrada" , "TES Entrada "	, "Inflow TIO  "	, "TES Entrada"               , "TES Entrada              ", "Inflow TIO               ", ""        				, 'ExistCpo( "SF4", M->NM_TESNFE )'			   																								, aSX3Copia[03,2], ''																									, "SF4"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1" .And. NM_TIPOSOL == "2"'	, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "57", "NM_CONDPG" , "C", 3  			, 0  	, "Cond. Pgto." , "Cond. Pago  "	, "Paym. Term  "	, "Condição de Pagamento"     , "Condicion de Pago        ", "Payment Term             ", ""        				, 'ExistCpo( "SE4", M->NM_CONDPG )'																											, aSX3Copia[03,2], ''																									, "SE4"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1" .And. NM_TIPOSOL == "1"'	, "", ""	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "58", "NM_CLIENTE", "C", nTamCli		, 0		, "Cliente"     , "Cliente     "	, "Customer    "	, "Cliente"                   , "Cliente                  ", "Customer                 ", "@!"      				, 'ExistCpo( "SA1", M->NM_CLIENTE,,,,.F. )'      																							, aSX3Copia[03,2], ''																									, "SA1"	, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1" .And. NM_TIPOSOL == "1"'	, "", "001"	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "59", "NM_LOJA"   , "C", nTamLoj		, 0		, "Loja"        , "Tienda      "	, "Store       "	, "Loja do cliente"           , "Tienda del cliente       ", "Customer Unit            ", "@!"      				, 'ExistCpo( "SA1", M->NM_CLIENTE + M->NM_LOJA )'																							, aSX3Copia[03,2], ''																									, ""		, 1, aSX3Copia[03,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", 'NM_GERANF == "1" .And. NM_TIPOSOL == "1"'	, "", "002"	, "1"	, "S" } )
aAdd( aSX3Alter, { "SNM", "60", "NM_WFID"   , "C", 100 			, 0   	, "Workflow ID" , "Workflow ID "	, "Workflow ID "	, "Workflow ID"   	     	  , "Workflow ID "		  	   , "Workflow ID "			    , "@!"      				, ''	                                            																							, aSX3Copia[02,2], ''																									, ""		, 1, aSX3Copia[02,3], "", ""	, "", "", "", "", "", "", ""								, "", "", "", ''	                                        , "", ""	, "1"	, "S" } )

//Criação dos campos da Tabela SNL - Cadastro de Locais
//Rotina de Solicitação de Baixa/Transf. de Ativos - FNC 00000001705/2011
aAdd( aSX3Alter, { "SNL", "01", "NL_FILIAL" , "C", nTamFil , 0, "Filial"   , "Filial"   , "Filial"   , "Filial do Sistema" , "Filial do Sistema" , "Filial do Sistema" , "@!", ''                  , X3_USADO_NAOUSADO, ''                               , "", 0, X3_RES       , "", "", "", "" , "", "", "", "", ""										, "", "", "", ''				, "", "033"	, "", "S" } )
aAdd( aSX3Alter, { "SNL", "02", "NL_CODIGO" , "C", nTamLocBem , 0, "Código"   , "Código"   , "Código"   , "Código do Local"   , "Código do Local"   , "Código do Local"   , "@!", 'ExistChav( "SNL" )', X3_USADO_OBRIGATO, '', "", 0, X3_RESEROBRIG, "", "", "", "S", "", "", "", "", ""										, "", "", "", 'INCLUI'			, "", "058"   	, "", "S" } )
aAdd( aSX3Alter, { "SNL", "03", "NL_DESCRIC", "C", 80, 0, "Descrição", "Descrição", "Descrição", "Descrição do Local", "Descrição do Local", "Descrição do Local", "@!", ''                  , X3_USADO_EMUSO, ''                               , "", 0, X3_RESEROBRIG, "", "", "","S", "", "", "", "", ""										, "", "", "", ''	   			, "", ""   	, "", "S" } )
aAdd( aSX3Alter, { "SNL", "04", "NL_TIPOLOC", "C", 1 , 0, "Tipo"     , "Tipo"     , "Tipo"     , "Tipo do Local"     , "Tipo do Local"     , "Tipo do Local"     , "@!", ''                  , X3_USADO_OBRIGATO, ''                               , "", 0, X3_RESEROBRIG, "", "", "", "S", "", "", "", "", "1=Físico;2=Controle"					, "", "", "", 'INCLUI'			, "", ""   	, "", "S" } )
aAdd( aSX3Alter, { "SNL", "05", "NL_BLOQ"   , "C", 1 , 0, "Bloqueio" , "Bloqueio" , "Bloqueio" , "Bloqueio"          , "Bloqueio"          , "Bloqueio"          , "@!", 'Pertence("12")'   , X3_USADO_EMUSO, ''                               , "", 0, '', "", "", "", "S", "", "", "", "", "1=Sim;2=Não"	, "1=Si;2=No", "1=Yes;2=No", "", 'M->NL_TIPOLOC == "1"'	, "", ""	, "", "S" } )
//Criação de campos do requisito P11-5_CTR_006-11_012.00 
//Ajustes no valor do bem através de notas de débito e de crédito
aAdd( aSX3Alter, { 'SN1', ProxSX3('SN1','N1_NFESPEC'), 'N1_NFESPEC', 'C', 5 , 0, 'Espécie'     , 'Tipo'     , 'Type'      , 'Espécie do documento' , 'Tipo de documento'   , 'Type of Document'   , '@!', '', X3_USADO_NAOUSADO, '', '', 1, '†À', '', '', '', 'N', '', '', '', '', '', '', '', '', '', '', ''   , '', 'S' } )
aAdd( aSX3Alter, { 'SN1', ProxSX3('SN1','N1_NFITEM') , 'N1_NFITEM' , 'C', 4 , 0, 'Item'        , 'Item'        , 'Item'        , 'Item do documento'    , 'Item del documento'     , 'Document Item'     , '@!', '', X3_USADO_NAOUSADO, '', '', 1, '†À', '', '', '', 'N', '', '', '', '', '', '', '', '', '', '', ''   , '', 'S' } )
aAdd( aSX3Alter, { 'SD2', ProxSX3('SD2','D2_CBASEAF'), 'D2_CBASEAF', 'C', 14, 0, 'Imobilizado' , 'Inmovilizado', 'Asset'       , 'Número do Imobilizado', 'Numero del Inmovilizado', 'Asset Number'      , '@!', '', X3_USADO_NAOUSADO, '', '', 1, '†À', '', '', '', 'N', '', '', '', '', '', '', '', '', '', '', ''   , '', 'S' } )

aAdd( aSX3Del, { 'SN1', '62', 'N1_NFPROD' , 'C', 15, 0, 'Cód. Produto', 'Cod. Produto', 'Product Code', 'Código do produto'    , 'Codigo del produto'     , 'Product Code'      , '@!', '', X3_USADO_NAOUSADO, '', '', 1, '†À', '', '', '', 'N', '', '', '', '', '', '', '', '', '', '', '030', '', 'S' } )

// Novas classificações do Ativo
aAdd( aSX3Alter, {'SN1',ProxSX3('SN1','N1_PATRIM' ),'N1_PATRIM','C',1,0,'Classificac.','Clasificac.','Classificat.','Classificacao','Clasificacion','Classification','@!',"Vazio().Or.IIf(FindFunction('AF010AVCLS'),AF010AVCLS(),.T.)",aSX3Copia[3][2],'"N"','',1,	aSX3Copia[3][2],'','','','N','','','','','#AdmCBGener(xFilial("SN0"),"SN0","07","N")','#AdmCBGener(xFilial("SN0"),"SN0","07","N")','#AdmCBGener(xFilial("SN0"),"SN0","07","N")','','','','','1','S'} )

For nI := 1 To Len(aSX3)
	// Abrindo as tabelas em modo Exclusivo 
	If Select( aSX3[nI,1] ) > 0
		(aSX3[nI,1])->( DbCloseArea() )
	EndIf

	// Acrescenta na lista de atualizacoes
	If Ascan(aArqUpd, aSX3[nI,1]) == 0
		AADD(aArqUpd,aSX3[nI,1])
	EndIf
Next nI

If cPaisLoc == "CHI"
 	dbSelectArea("SX3")
	aAreaSX3 := SX3->(GetArea())
	dbSetOrder(1)
	If MsSeek("SNF04")
		RecLock("SX3")
		Replace X3_USADO   With "€€€€€€€€€€€€€€ "
		Replace X3_RESERV  With "šA"
		Replace X3_OBRIGAT With "N"
		MsUnlock()
	EndIf
	RestArea(aAreaSX3)
	RestArea(aArea)
EndIf

If cPaisLoc == "PTG"
 	dbSelectArea("SX3")
	aAreaSX3 := SX3->(GetArea())
	dbSetOrder(2)
	If MsSeek("NG_CTXPERD")
		RecLock("SX3",.F.)
		X3_USADO   := X3_USADO_NAOUSADO
		X3_RESERV  := X3_RESER
		X3_OBRIGAT := "N"
		MsUnlock()
	EndIf
	
	If MsSeek("NG_VMXDEPR")
		RecLock("SX3",.F.)
		X3_USADO   := X3_USADO_NAOUSADO
		X3_RESERV  := X3_RESER
		X3_OBRIGAT := "N"
		MsUnlock()
	EndIf
	
	If MsSeek("N3_CTXPERD")
		RecLock("SX3",.F.)
		X3_USADO   := X3_USADO_NAOUSADO
		X3_RESERV  := X3_RESER
		X3_OBRIGAT := "N"
		MsUnlock()
	EndIf

	If MsSeek("N3_DIACTB")
		RecLock("SX3",.F.)
		X3_USADO   := X3_USADO_NAOUSADO
		X3_RESERV  := X3_RESER
		X3_OBRIGAT := "N"
		MsUnlock()
	EndIf

	If MsSeek("N1_GRUPO")
		RecLock("SX3",.F.)
		X3_USADO   := aSX3Copia[02,2]
		X3_RESERV  := aSX3Copia[02,3]
		MsUnlock()
	EndIf
	
	If MsSeek("N1_PRZDEPR")
		RecLock("SX3",.F.)
		X3_VISUAL   := "V"
		MsUnlock()
	EndIf

	If MsSeek("N1_DIACTB")
		RecLock("SX3",.F.)
		X3_USADO   := X3_USADO_NAOUSADO
		X3_RESERV  := X3_RESER
		X3_OBRIGAT := "N"
		MsUnlock()
	EndIf
	
	RestArea(aAreaSX3)
EndIf

FINX3Field( "NB_DTINI",	"X3_TITSPA",		"Fecha Inicio")
FINX3Field( "NB_DTVENC",	"X3_TITSPA",	"Fecha Vencto")
FINX3Field( "NB_DESCRIC",	"X3_TITSPA",	"Descripción")

dbSelectArea("SX3")
aAreaSX3 := SX3->(GetArea())
dbSetOrder(2)
If MsSeek("N9_MOEDA")
	RecLock("SX3")
	Replace X3_TAMANHO With 2
	Replace X3_PICTURE With "99"
	Replace X3_CBOX    With "#AdmCBMoedas()"
	Replace X3_CBOXSPA With "#AdmCBMoedas()"
	Replace X3_CBOXENG With "#AdmCBMoedas()"
	MsUnlock()
EndIf
RestArea(aAreaSX3)
RestArea(aArea)

If cPaisLoc == "BRA"
//					ARQUI,ORDEM                      ,"X3_CAMPO"  ,TIP,TM,D,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"               ,"X3_VALID"                                    ,"X3_USADO"    ,RELAC,F3,N,X3_RESER,CK,TG,PR,BRW,VIS,CTX,OB,VU,"X3_CBOX"                                    ,"X3_CBOXSPA"                                 ,"X3_CBOXENG"                                 ,PV,WN,IB,XG,FL,"X3_PYME"}
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR") ,"N3_TPDEPR" ,"C", 1,0,"Tipo deprec.","Tipo deprec." ,"Type deprec" ,"Tipo de depreciação"      ,"Tipo de depreciacion"     ,"Type of depreciation"     ,"@!"                       ,"Vazio().Or.IIf(FindFunction('AF010AVTIP'),AF010AVTIP(M->N3_TPDEPR),.T.)",X3_USADO_EMUSO,'"1"',"",0,X3_RESER,"","","","N","A","R","","",'#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")',"","","","","","S" })
	Aadd(aSX3Alter,{"SN4",ProxSX3("SN4","N4_QUANTPR"),"N4_QUANTPR","N",11,3,"Quant. Prod.","Quant. Prod.","Quant. Prod.","Quantidade Produzida"     ,"Quantidade Produzida"     ,"Quantidade Produzida"     ,"@E 9,999,999.999"         ,"Positivo()"                                  ,X3_USADO_EMUSO,""   ,"",0,X3_RESER,"","","","N","A","R","","",""                                           ,""                                           ,""                                           ,"","","","","","S" })
EndIf   

If cPaisLoc == "COL"
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR"),"N3_TPDEPR","C", 1,0,"Tipo deprec.","Tipo deprec" ,"Type deprec" ,"Tipo de depreciação","Tipo de depreciacion","Type of depreciation","@!","Vazio().Or.IIf(FindFunction('AF010AVTIP'),AF010AVTIP(M->N3_TPDEPR),.T.)",X3_USADO_EMUSO,'"1"',"",0,X3_RESER,"","","","N","A","R","","",'#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")',"","","","","","S" })
Endif               

If cPaisLoc == "BOL"
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR"),"N3_TPDEPR","C", 1,0,"Tipo deprec.","Tipo deprec" ,"Type deprec" ,"Tipo de depreciação","Tipo de depreciacion","Type of depreciation","@!","Vazio().Or.IIf(FindFunction('AF010AVTIP'),AF010AVTIP(M->N3_TPDEPR),.T.)",X3_USADO_EMUSO,'"1"',"",0,X3_RESER,"","","","N","A","R","","",'#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")','#AdmCBGener(xFilial("SN0"),"SN0","04","01")',"","","","","","S" })
Endif  

If cPaisLoc == "EUA"
	Aadd(aSX3Alter,{"SN3",ProxSX3("SN3","N3_TPDEPR"),"N3_TPDEPR","C", 1,0,"Tipo deprec.","Tipo deprec" ,"Type deprec" ,"Tipo de depreciação","Tipo de depreciacion","Type of depreciation","@!",'Pertence("123")',X3_USADO_EMUSO,'"1"',"",0,X3_RESER,"","","","N","A","R","","","1=Linha Reta;2=Declinio de Saldo;3=Soma dos Anos","1=Linea Recta;2=Reduccion de Saldo;3=Suma de los Anos","1=Straight Line;2=Decline of Balance;3=Sum of Years","","","","","","S" })
Endif 


//FNA
aAdd( aSX3Alter, {'FNA','01','FNA_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','Branch of System','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3Alter, {'FNA','02','FNA_IDMOV','C',10,0,'ID Movto.','ID Mov.','Transcn. ID','Identificação movimento','Identificacion movimiento','Transaction Identificatin','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','03','FNA_ITMOV','C',6,0,'Item Movto.','Item Mov.','Transcn.Item','Item do movimento','Item del movimiento','Transaction Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','04','FNA_CBASE','C',10,0,'Código Base','Codigo Base','Base Code','Código Base do Bem','Codigo Base del Bien','Asset Base Code','@!','ExistCpo("SN1",M->FNA_CBASE,1)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','05','FNA_ITEM','C',4,0,'Item','Item','Item','Item do Bem','Item del Bien','Asset Item','@!','ExistCpo("SN1",M->FNA_CBASE+M->FNA_ITEM,1)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','06','FNA_DESCRI','C',40,0,'Descr. Sint.','Descr. Sint.','SummarDescrp','Descricao Sintetica','Descripcion Sintetica','Summarized Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'POSICIONE("SN1",1,XFILIAL("SN1")+IIF(INCLUI,SN3->(N3_CBASE+N3_ITEM),FNA->(FNA_CBASE+FNA_ITEM)),"N1_DESCRIC")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','07','FNA_TIPO','C',2,0,'Tipo','Tipo','Type','Tipo do Bem','Tipo del Bien','Asset Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','08','FNA_SEQ','C',3,0,'Sequência','Secuencia','Sequence','Sequência do Tipo do Bem','Secuencia del Tipo de Bie','Asset Type Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','09','FNA_SEQREA','C',2,0,'Seq. Reav.','Sec. Reeval','Rev. Seq.','Seq. de Reav. Tipo do Bem','Sec. de Reev. Tipo de Bie','Asset Type Rev. Seq.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','10','FNA_TPSALD','C',1,0,'Tipo de Saldo','Tipo saldo','Balance Type','Tipo de saldo','Tipo de saldo','Balance Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','11','FNA_TPDEPR','C',1,0,'Mtd. Deprec.','Metod Depr','DeprecMethod','Método de Depreciação','Metodo de Depreciacion','Depreciation Method','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','12','FNA_DATA','D',8,0,'Data Movto.','Fecha Mov.','Transcn.Date','Data da movimentação','Fecha de movimiento','Transaction Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','13','FNA_OCORR','C',2,0,'Ocorrência','Ocurrencia','Event','Ocorrência do movimento','Ocurrencia de movimiento','Transaction Event','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','#ATFCbGener(xFilial("SN0"),"SN0","08","01")','#ATFCbGener(xFilial("SN0"),"SN0","08","01")','#ATFCbGener(xFilial("SN0"),"SN0","08","01")','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','14','FNA_DTPERI','D',8,0,'Dt. Per. Ini','Fc Per Ini','InitlPerDate','Data do período inicial','Fecha de periodo inicial','Initial Period Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','M->FNA_OCORR $ "P2|P3|P4|"','','','','S'} )
aAdd( aSX3Alter, {'FNA','15','FNA_DTPERF','D',8,0,'Dt. Per. Fim','Fc Per Fin','FinalPerDate','Data do período final','Fecha de periodo final','Final Period Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','M->FNA_OCORR $ "P2|P3|P4|"','','','','S'} )
aAdd( aSX3Alter, {'FNA','16','FNA_QUANTD','N',16,2,'Quantidade','Cantidad','Quantity','Quantidade do apontamento','Cantidad de apunte','Quantity of annotation','@E 9,999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','M->FNA_OCORR $ "P1|P2|P3|P4|"','','','','S'} )
aAdd( aSX3Alter, {'FNA','17','FNA_COEFIC','N',16,8,'Coef. Exaust','Coef Agot','ExhaustCoeff','Coeficiente de exaustão','Coefic. de agotamiento','Exhaution Coefficient','@E 9,999,999.99999999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','18','FNA_MOEDA','C',2,0,'Moeda','Moneda','Currency','Moeda da movimentação','Moneda de movimiento','Transaction Currency','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','19','FNA_VALOR','N',16,2,'Valor','Valor','Amount','Valor da movimentação','Valor de movimiento','Transaction Amount','@E 9,999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3Alter, {'FNA','20','FNA_ESTORN','C',1,0,'Estornado?','¿Revertido?','Reversed?','Apontamento Estornado?','¿Apunte revertido?','Annotation Reversed?','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','','','','','S'} )	


	
If cPaisLoc $ "ARG|BRA|COS|BOL|MEX"
	//SN3
	aAdd(aSX3Alter, {'SN3'		,ProxSX3('SN3','N3_PERDEPR')	,'N3_PERDEPR'	,'N'		,4				,0				,'Per Deprec'		,'Per Deprec'		,'Depr. per.'		,'Periodicidade Depreciacao'		,'Periodicidad Depreciacion'	,'Depreciation periodicity'		,'@E 9999'						,'Positivo() .And. AF010AVlGr()'																								,X3_USADO_EMUSO		,''																											,''			,1			,X3_RESER				,''			,'S'			,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,''										,''				,''				,''				,'S'})
	aAdd(aSX3Alter, {'SN3'		,ProxSX3('SN3','N3_PRODANO')	,'N3_PRODANO'	,'N'		,15				,3				,'Prod. Estim.'		,'Prod. Estim.'		,'Estim.Produ.'		,'Producao Estimada'				,'Produccion Estimada'			,'Estimated Production'			,'@E 99,999,999,999.999'		,'Positivo() .And. AF010AVlGr()'																								,X3_USADO_EMUSO		,''																											,''			,1			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,''										,''				,''				,''				,'S'})
	aAdd(aSX3Alter, {'SN3'		,ProxSX3('SN3','N3_PRODMES')	,'N3_PRODMES'	,'N'		,15				,3				,'Prod. períod'		,'Prod. period'		,'Prodc.Period'		,'Producao do período'				,'Produccion del periodo'		,'Production of the Period'		,'@E 99,999,999,999.999'		,'Positivo() .And. AF010AVlGr()'																								,X3_USADO_EMUSO		,''																											,''			,1			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,''										,''				,''				,''				,'S'})
	aAdd(aSX3Alter, {'SN3'		,ProxSX3("SN3","N3_CRIDEPR")	,'N3_CRIDEPR'	,'C'		,15				,0				,'Crit. Deprec'		,'Crit. Deprec'		,'DepreCritern'		,'Criterio de Depreciacao'			,'Criterio de depreciacion'		,'Depreciation Criterion'		,'@!'							,"ExistCpo('SN0','05'+M->N3_CRIDEPR).and. IiF(FindFunction('VldCriDepr'),VldCriDepr(),.T.)"										,X3_USADO_EMUSO		,'If(Empty(M->N1_GRUPO),IiF(FindFunction("RetTipDepr"),RetTipDepr("01"),"01"),Af010Grupo("N3_CRIDEPR"))'	,'SN005'	,0			,Chr(254) + Chr(192)	,''			,'S'			,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,'VldTipDepr("N3_CRIDEPR")'				,''				,''				,''				,'S'})
	aAdd(aSX3Alter, {'SN3'		,ProxSX3("SN3","N3_CALDEPR")	,'N3_CALDEPR'	,'C'		,15				,0				,'Cal.Criterio'		,'Cal.Criterio'		,'Cr.Calendar'		,'Calendario de Criterio'			,'Calendario Criterio'			,'Criterion Calendar'			,'@!'							,"ExistCpo('SN0','06'+M->N3_CALDEPR) .AND. Iif(FindFunction('AF010VLAEC'),AF010VLAEC(),.t.)"									,X3_USADO_EMUSO		,'Af010Grupo("N3_CALDEPR")'																					,'SN006'	,0			,Chr(254) + Chr(192)	,''			,'S'			,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,'VldTipDepr("N3_CRIDEPR","N3_CALDEPR")',''				,''				,''				,'S'})
	aAdd(aSX3Alter,	{"SN3"		,ProxSX3("SN3","N3_VLSALV1")	,"N3_VLSALV1"	,"N"		,16				,2				,"Vlr Salv"			,"Vlr Salv"			,"Sav. Value"		,"Valor de salvamento"				,"Valor de Salvamento"			,"Saving Value"					,"@E 9,999,999,999,999.99"		,"Positivo() .And. AF010AVlGr()"																								,X3_USADO_EMUSO		,""																											,""			,1			,"šA"					,""			,""				,""				,"N"			,"A"			,"R"			,""				,""				,""												,""												,""													,""				,""										,""				,""				,""				,"S"})
	aAdd(aSX3Alter,	{'SN3'		,ProxSX3('SN3','N3_PRODACM')	,'N3_PRODACM'	,'N'		,16				,3				,'Prod. acum.'		,'Prod. acum.'		,'Accum.Prodcn'		,'Produção acumulada do bem'		,'Produccion acumulada bien'	,'Asset Accumulated Prodctn'	,'@E 999,999,999,999.999'		,'IIF(FindFunction("AF010VLAEC"),AF010VLAEC(),.T.)'																				,X3_USADO_EMUSO		,''																											,''			,1			,Chr(132) + Chr(128)	,''			,''				,''				,''				,'A'			,'R'			,''				,''				,''												,''												,''													,''				,''										,''				,''				,''				,'S'})
	aAdd(aSX3Alter, {'SN3'		,ProxSX3('SN3','N3_TPSALDO')	,'N3_TPSALDO'	,'C'		,1				,0				,'Tipo Saldo'		,'Tipo Saldo'	    ,'Tp.Balance'		,'Tipo de Saldo'					,'Tipo de Saldo'				,'Type of Balance'				,'@!'							,'VldTpSald( M->N3_TPSALDO )'																									,X3_USADO_EMUSO		,"'1'"																										,''			,1			,Chr(132) + Chr(128)	,''			,''				,'S'				,'N'			,'A'			,'R'			,''				,''				,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'	,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'	,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'		,''				,'IIF(FindFunction("AF010ATPSAL"), AF010ATPSAL(), INCLUI)'		,''				,''				,''				,'S'})

	//SNG
	aAdd(aSX3Alter, {'SNG'		,ProxSX3('SNG','NG_CRIDEPR')	,'NG_CRIDEPR'	,'C'		,15				,0				,'Crit.Deprec.'		,'Crit.Deprec.'		,'Deprec.Crit.'		,'Criterio de Depreciacao'			,'Criterio de Depreciación'		,'Depreciation Criterion'		,'@!'		  					,"ExistCpo('SN0','05'+M->NG_CRIDEPR)  .and. IiF(FindFunction('AFA271TX'),AFA271TX('FNG_CRIDEP'),.T.)"							,X3_USADO_EMUSO		,'IiF(FindFunction("RetTipDepr"),RetTipDepr("01"),"01")'													,'SN005'	,0			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,'VldTipDepr("NG_CRIDEPR")'				,''				,''				,'1'			,'S'})
	aAdd(aSX3Alter, {'SNG'		,ProxSX3('SNG','NG_CALDEPR')	,'NG_CALDEPR'	,'C'		,15				,0				,'Cal.Criterio'		,'Cal.Criterio'		,'Cr.Calendar'		,'Calendario de Criterio'			,'Calendario Criterio'			,'Criterion Calendar'			,'@!'		   					,"ExistCpo('SN0','06'+M->NG_CALDEPR).and. IiF(FindFunction('AFA271TX'),AFA271TX('FNG_CALDEP'),.T.)"								,X3_USADO_EMUSO		,''																											,'SN006'	,0			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,''												,''												,''													,''				,'VldTipDepr("NG_CRIDEPR","NG_CALDEPR")',''				,''				,'1'			,'S'})   
	aAdd(aSX3Alter, {'SNG'		,ProxSX3('SNG','NG_TPSALDO')	,'NG_TPSALDO'	,'C'		,1				,0				,'Tipo Saldo'		,'Tipo Saldo'		,'Balance Type'		,'Tipo de Saldo'					,'Tipo del Saldo'				,'Balance Type'					,'@9'		  					,'Iif(FindFunction("VldTpSald"),VldTpSald(M->NG_TPSALDO),.T.) .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TPSALD"),.T.)'	,X3_USADO_EMUSO		,''																											,''			,0			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'	,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'	,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'		,''				,''							  		  	,''				,''				,'1'			,'S'})	
	aAdd(aSX3Alter, {'SNG'		,ProxSX3('SNG','NG_TPDEPR')		,'NG_TPDEPR'	,'C'		,1				,0				,'Tipo Deprec'		,'Tipo Depreci'		,'Dep. Type'		,'Tipo Depreciacao'					,'Tipo Depreciacion'			,'Depreciation Type'			,'@!'		  					,"IiF(FindFunction('AFA271TX'),AFA271TX('FNG_TPDEPR'),.T.)"						   							  					,X3_USADO_EMUSO		,''				   																							,''			,0			,X3_RESER				,''			,''				,'S'			,'N'			,'A'			,'R'			,''				,''				,'#AdmCBGener(xFilial("SN0"),"SN0","04","01")'	,'#AdmCBGener(xFilial("SN0"),"SN0","04","01")'	,'#AdmCBGener(xFilial("SN0"),"SN0","04","01")'		,''				,''							  		  	,''				,''				,'1'			,'S'})

	//SN1
  	FINX3Field("N1_GRUPO","X3_VALID","(Vazio() .Or. ExistCpo('SNG')) .And. Af010Taxa(.T.) .And. Iif(FindFunction('AF010AFNG'),AF010AFNG(),.t.)" )
	//SNG	
	FINX3Field("NG_TXDEPR1" ,"X3_WHEN"		,"EMPTY(M->NG_TAXAPAD)")
	FINX3Field("NG_TXDEPR1"	,"X3_VALID"		,'Positivo() .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TXDEP1"),.T.)')
	FINX3Field("NG_TXDEPR2"	,"X3_VALID"		,'Positivo() .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TXDEP2"),.T.)')
	FINX3Field("NG_TXDEPR3"	,"X3_VALID"		,'Positivo() .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TXDEP3"),.T.)')
	FINX3Field("NG_TXDEPR4"	,"X3_VALID"		,'Positivo() .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TXDEP4"),.T.)')
	FINX3Field("NG_TXDEPR5"	,"X3_VALID"		,'Positivo() .and. IiF(FindFunction("AFA271TX"),AFA271TX("FNG_TXDEP5"),.T.)')
EndIf

//Criacao campos tabela FNG - Itens do grupo de bens
aAdd(aSX3Alter, {'FNG'	,'01'	,'FNG_FILIAL'	,'C'	, nTamFil	,0	,'Filial'		,'Sucursal'		,'Branch'		,'Filial do Sistema' 		,'Sucursal'					,'Branch of the System'	,'@!'	,''							  						,X3_USADO_NAOUSADO	,''	,''	,1	,X3_RESER				,'','','S','N',''	,''	,''	,'',''															,''															,''															,'',''	,'','033'	,''	,''	})
aAdd(aSX3Alter, {'FNG'	,'02'	,'FNG_GRUPO' 	,'C'	, 4			,0	,'Grupo Bens'	,'Grupo Bienes'	,'Group Assets'	,'Codigo do Grupo de Bens'	,'Codigo grupo de bienes','Asset Grp.Code'		,'@!'	,''													,X3_USADO_NAOUSADO	,''	,''	,0	,X3_RESER				,'','','S','N','V'	,'R','','',''															,''															,''															,'',''	,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'03'	,'FNG_TIPO'		,'C'	, 2			,0	,'Tipo Ativo'	,'Tipo Activo'	,'Tp.Asset'		,'Tipo de Ativo'			,'Tipo de Activo'			,'Type of Asset'		,'@9'	,'Iif(FindFunction("VldDeprec"),VldDeprec(),.T.)'	,X3_USADO_EMUSO		,''	,''	,0	,X3_RESER				,'','','S','S','A'	,'R','€','','#ATFCBGener(xFilial("SX5"),"SX5","G1","01",{"01","10","03","13"})'	,'#ATFCBGener(xFilial("SX5"),"SX5","G1","01",{"01","10","03","13"})'	,'#ATFCBGener(xFilial("SX5"),"SX5","G1","01",{"01","10","03","13"})'	,'',''	,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'04'	,'FNG_HISTOR'	,'C'	,40			,0	,'Historico'	,'Historial'	,'History'		,'Historico do Valor'		,'Historial del Valor'		,'Value History'		,'@!'	,''							   						,X3_USADO_EMUSO		,''	,''	,1	,Chr(147) + Chr(128)	,'','','S','N','A'	,'R','€','',''															,''															,''															,'',''	,'',''		,''	,'S'})

aAdd(aSX3Alter, {'FNG'	,'05'	,'FNG_TPSALD'	,'C'	, 1	,0	,'Tipo Saldo'	,'Tipo Saldo'		,'Balance Type'		,'Tipo de Saldo'					,'Tipo del Saldo'				,'Balance Type'					,'@9'		  			,'Iif(FindFunction("VldTpSald"),VldTpSald(M->FNG_TPSALD),.T.)'					   			,X3_USADO_EMUSO			,'Iif(Type("M->NG_TPSALDO") == "C",M->NG_TPSALDO,"")'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R','€','','#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'				,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'					,'#AdmCBGener(xFilial("SX5"),"SX5","SL","01")'					,'',''							  		  		            ,'','' ,'','S'})	
aAdd(aSX3Alter, {'FNG'	,'06'	,'FNG_TPDEPR'	,'C'	, 1	,0	,'Tipo Deprec'	,'Tipo Deprec.'		,'Tp.Deprec.'		,'Tipo Depreciacao'					,'Tipo de Depreciacion'			,'Type of Depreciation'			,'@!'		  			,''																							,X3_USADO_EMUSO			,'Iif(Type("M->NG_TPDEPR") == "C",M->NG_TPDEPR,"")'						,''			,0	,X3_RESER				,'','','S','N','A'	,'R','€','','#AdmCBGener(xFilial("SN0"),"SN0","04","01")'				,'#AdmCBGener(xFilial("SN0"),"SN0","04","01")'					,'#AdmCBGener(xFilial("SN0"),"SN0","04","01")'					,'',''							  		  		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'07'	,'FNG_TXDEP1'	,'N'	, 9	,4	,'Tx.An.Depr.1'	,'Ts.An.Depr.1'		,'Dep.An.Rt.1'		,'Taxa Anual Depreciacao 1'			,'Tasa Anual Depreciacion1'		,'Depreciat.Annual Rate 1'		,'@E 9,999.9999'		,'Positivo()'																				,X3_USADO_EMUSO			,'Iif(Type("M->NG_TXDEPR1") == "N",M->NG_TXDEPR1,0)'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'',''							   		  		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'08'	,'FNG_TXDEP2'	,'N'	, 9	,4	,'Tx.An.Depr.2'	,'Ts.An.Depr.2'		,'Dep.An.Rt.2'		,'Taxa Anual Depreciacao 2'			,'Tasa Anual Depreciacion2'		,'Depreciat.Annual Rate 2'		,'@E 9,999.9999'		,'Positivo()'																				,X3_USADO_EMUSO			,'Iif(Type("M->NG_TXDEPR2") == "N",M->NG_TXDEPR2,0)'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'',''							   		  		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'09'	,'FNG_TXDEP3'	,'N'	, 9	,4	,'Tx.An.Depr.3'	,'Ts.An.Depr.3'		,'Dep.An.Rt.3'		,'Taxa Anual Depreciacao 3'			,'Tasa Anual Depreciacion3'		,'Depreciat.Annual Rate 3'		,'@E 9,999.9999'		,'Positivo()'																				,X3_USADO_EMUSO			,'Iif(Type("M->NG_TXDEPR3") == "N",M->NG_TXDEPR3,0)'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'',''							  		  		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'10'	,'FNG_TXDEP4'	,'N'	, 9	,4	,'Tx.An.Depr.4'	,'Ts.An.Depr.4'		,'Dep.An.Rt.4'		,'Taxa Anual Depreciacao 4'			,'Tasa Anual Depreciacion4'		,'Depreciat.Annual Rate 4'		,'@E 9,999.9999'		,'Positivo()'																				,X3_USADO_EMUSO			,'Iif(Type("M->NG_TXDEPR4") == "N",M->NG_TXDEPR4,0)'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'',''							   		  		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'11'	,'FNG_TXDEP5'	,'N'	, 9	,4	,'Tx.An.Depr.5'	,'Ts.An.Depr.5'		,'Dep.An.Rt.5'		,'Taxa Anual Depreciacao 5'			,'Tasa Anual Depreciacion5'		,'Depreciat.Annual Rate 5'		,'@E 9,999.9999'		,'Positivo()'																				,X3_USADO_EMUSO			,'Iif(Type("M->NG_TXDEPR5") == "N",M->NG_TXDEPR5,0)'					,''			,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'',''							   		 		,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'12'	,'FNG_CRIDEP'	,'C'	,15	,0	,'Crit. Deprec'	,'Crit. Deprec'		,'Deprec. Crit'		,'Criterio de Depreciacao'			,'Criterio de Depreciacion'		,'Depreciation Criterion'		,'@!'		   			,"Iif(FindFunction('VldDeprec'),VldDeprec(),.T.).and. ExistCpo('SN0','05'+M->FNG_CRIDEP)"	,X3_USADO_EMUSO			,'Iif(Type("M->NG_CRIDEPR") == "C",M->NG_CRIDEPR,"")'					,'SN005'	,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'','VldTipDepr("FNG_CRIDEP")'					,'',''		,''	,'S'})
aAdd(aSX3Alter, {'FNG'	,'13'	,'FNG_CALDEP'	,'C'	,15	,0	,'Cal.Criterio'	,'Cal.Criterio'		,'Criter.Calen'		,'Calendario de Criterio'			,'Calendario de Criterio'		,'Criterion Calendar'			,'@!'		   			,"ExistCpo('SN0','06'+M->FNG_CALDEP)"														,X3_USADO_EMUSO			,'Iif(Type("M->NG_CALDEPR") == "C",M->NG_CALDEPR,"")'					,'SN006'	,0	,X3_RESER				,'','','S','N','A'	,'R',''	,'',''															,''																,''																,'','VldTipDepr("FNG_CRIDEP","FNG_CALDEP")'		,'',''		,''	,'S'})
	
Aadd(aSX3,{'SN1',ProxSx3('SN1','N1_NODIA'),'N1_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_NODIA'),'N3_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN4',ProxSx3('SN4','N4_NODIA'),'N4_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN1',ProxSx3('SN1','N1_DIACTB') ,'N1_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_DIACTB') ,'N3_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SN4',ProxSx3('SN4','N4_DIACTB') ,'N4_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )

//alterar os campos para nao permitir mudar de posição
FINX3Field( 'NW_NIV01'	,	"X3_GRPSXG", '003' )
FINX3Field( 'NW_NIV02'	,	"X3_GRPSXG", '004' )
FINX3Field( 'NW_NIV03'	,	"X3_GRPSXG", '005' )
FINX3Field( 'NW_NIV04'	,	"X3_GRPSXG", '006' )

//Inclusao de validacao e When dos campos da SN9
FINX3Field( 'N9_MATRIC'	,	"X3_VALID", 'Vazio() .Or. ExistCpo("SRA")' )
FINX3Field( 'N9_NOMEPRO'	,	"X3_WHEN", 'Empty(M->N9_MATRIC)' )

// AJUSTE AO VALOR POSITIVO / NEGATIVO SOCIETARIO
aAdd( aSX3Alter ,{"FNY"	,"01","FNY_FILIAL"	,"C", nTamFil	,0,	"Filial"		, "Sucursal"	, "Branch"		, "Filial do Sistema"			, "Sucursal del Sistema"		, "System Branch"				,"@!"						,""													, "€€€€€€€€€€€€€€€"		,""									,""	, 1	, "€€"					,"",""  ,""   	,"N","V","R",""   	,""         	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,"033"  ,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"02","FNY_PROCID"	,"C", 20		,0,	"Processo"		, "Proceso"		, "Process"		, "Processo"					, "Proceso"						, "Process"						,"@!"						,""													, X3_USADO_OBRIGATO		,"GETSXENUM('FNY','FNY_PROCID')"	,""	, 1	, Chr(147) + Chr(128)	,"",""  ,""   	,"S","A","R",""		,""         	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter, {"FNY"	,"03","FNY_DESC"	,"C", 40		,0, "Descricao"		, "Descricao"	, "Descricao"	, "Descricao"					, "Descricao"					, "Descricao"					,"@!"						,""													, X3_USADO_OBRIGATO		,""									,""	, 1	, Chr(147) + Chr(128)	,"",""	,"S"	,"N","A","R","€"	,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
aAdd( aSX3Alter ,{"FNY"	,"04","FNY_DTEMIS"	,"D", 8			,0,	"Data Emis."	, "Fecha Emis."	, "Issue Date"	, "Data da emissao"				, "Fecha de emision"			, "Issue Date"					,""							,""													, X3_USADO_OBRIGATO		,"dDataBase"						,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""         	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"05","FNY_DTAJST"	,"D", 8			,0,	"Data Ajuste"	, "Data Ajuste"	, "Data Ajuste"	, "Data Ajuste"					, "Data Ajuste"					, "Data Ajuste"					,"@!"						,""													, X3_USADO_EMUSO		,""									,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""         	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""	                        	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"06","FNY_LA"		,"C", 1			,0,	"Ident. Lanc."	, "Ident. Asien", "Entry Id."	, "Ident. Lanc."				, "Ident. Asiento"				, "Entry Ident."				,"@!"						,""													, X3_USADO_NAOUSADO		,""									,""	, 1	, X3_RESER				,"",""  ,""   	,"N","V","R",""   	,""         	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"07","FNY_STATUS"	,"C", 1			,0,	"Status"		, "Estatus"		, "Status"		, "Status"						, "Estatus"						, "Status"						,"@!"						,""													, X3_USADO_EMUSO		,'"1"'								,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""         	,"1=Simulacao;2=Efetivacao"                                                		,"1=Simulacao;2=Efetivacao"                                                     ,"1=Simulacao;2=Efetivacao"                                                 	,""     ,""	  		                    ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"08","FNY_ROTINA"	,"C", 1			,0,	"Rotina"		, "Rutina"		, "Routine"		, "Rotina"						, "Rutina"						, "Routine"						,"@!"						,""													, X3_USADO_EMUSO		,"AF385Rot()"								,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""        		,"1=Manual;2=Importação"                            							,"1=Manual;2=Importação"                                                      	,"1=Manual;2=Importação"      													,""     ,".F."                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNY"	,"09","FNY_PARAM"	,"M", 10		,0,	"Parametros"  	, "Parametros"	, "Parameters"	, "Parametros"					, "Parametros"					, "Parameters"					,""							,""													, X3_USADO_EMUSO		,"AF385Memo()"						,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""         	,""                                                                            	,""                                                                             ,""                                                                             ,""     ,""                             ,""    	,""    	,""    	,"S"  	})

aAdd( aSX3Alter ,{"FNZ"	,"01","FNZ_FILIAL" 	,"C", nTamFil	,0,	"Filial"		, "Sucursal"	, "Branch"		, "Filial do Sistema"			, "Sucursal del Sistema "		, "System Branch"				,"@!"                       ,""													, "€€€€€€€€€€€€€€€"		,""		,""	, 1	, "€€"					,"",""  ,""   	,"N","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""    	                      	,""    	,"033"	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"02","FNZ_PROCID"	,"C", 20		,0, "Processo"		, "Proceso"		, "Process"		, "Processo"					, "Proceso"						, "Process"						,"@!"                       ,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"03","FNZ_ITEM"	,"C", 06		,0, "Item Proc."	, "Item Proc."	, "Proc.Item"	, "Item Proc."					, "Item Proc."					, "Proc.Item"					,"@!"                       ,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"04","FNZ_BEM"		,"C", 10		,0, "Cod. Bem"		, "Cod. Bien"	, "Asset Code"	, "Codigo do Bem"				, "Codigo del Bien"				, "Asset Code"					,"@!"                       ,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""	                                                                           	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"05","FNZ_ITBEM"	,"C", 04		,0, "Item do Bem"	, "Item Bien"	, "Asset Item"	, "Item do Bem"					, "Item del Bien"				, "Asset Item"					,"@!"                       ,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"06","FNZ_TIPO"	,"C", 02		,0, "Tipo"			, "Tipo"		, "Type"		, "Tipo"						, "Tipo"						, "Type"						,"@!"                       ,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"07",'FNZ_VLORI1'	,"N", 16		,2, "Vl Orig"		, "Vl Orig"		, "Orig Value"	, "Valor Contabil M1"			, "Valor en Libros M1"			, "Accounting Value M1"			,"@E 999,999,999,999.99" 	,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                          	,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ"	,"08","FNZ_TPSALD"	,"C", 1			,0, "Tipo Saldo"	, "Tipo Saldo"	, "Tp.Blc."		, "Tipo de Saldo"				, "Tipo de Saldo"				, "Type of Balance"				,"@!"						,"VldTpSald( M->FNZ_TPSALDO )"						, X3_USADO_EMUSO		,"'1'"	,""	, 1	, X3_RESER				,"",""  ,"S"  	,"S","A","R",""   	,""				,"#AdmCBGener(xFilial('SX5'),'SX5','SL','01')"									,"#AdmCBGener(xFilial('SX5'),'SX5','SL','01')"									,"#AdmCBGener(xFilial('SX5'),'SX5','SL','01')"									,""		,""             				,""    	,""    	,""    	,"S"  	})
Aadd( aSX3Alter	,{"FNZ"	,"09","FNZ_TPDEPR"	,"C", 1			,0, "Tipo deprec."	, "Tipo deprec" , "Type deprec" , "Tipo de depreciação"			, "Tipo de depreciacion"		, "Type of depreciation"		,"@!"						,"Pertence('123')"									, X3_USADO_EMUSO		,"'1'"	,""	, 1 , X3_RESER				,"",""	,""		,"N","A","R",""		,""				,"1=Linha Reta;2=Declinio de Saldo;3=Soma dos Anos"								,"1=Linea Recta;2=Reduccion de Saldo;3=Suma de los Anos"						,"1=Straight Line;2=Decline of Balance;3=Sum of Years"							,""		,""								,""		,""		,""		,"S" 	})
//campos de classificacao contabil (iniciais)
//conta do bem / centro custo bem / conta depreciacao / centro custo desp deprec / deprec acum...etc
aAdd( aSX3Alter	,{"FNZ","10","FNZ_CCONTA"	,"C",nTamConta	,0, "Conta"			,"Cuenta"		,"Account"		,"Conta Contabil"				,"Cuenta Contable"				,"Ledger Account"				,"@!"						,"Vazio().or. Ctb105Cta()"							,X3_USADO_EMUSO			,""		,"CT1",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"003"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","11","FNZ_CUSTBE"	,"C",nTamCCusto	,0, "C Custo Bem"	,"CCosto Bien"	,"Asset CCent."	,"C Custo da Conta do Bem"		,"Depto.de Cuenta del Bien"		,"Asset Account C.Center"		,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","12","FNZ_CDEPRE"	,"C",nTamConta	,0, "Cta Desp Dep"	,"CtaGasto Dep"	,"Acc.Depr.Exp"	,"Conta Despesa Depreciacao"	,"Cuenta Gasto Depreciacion"	,"Depreciation Expense"			,"@!"						,"Vazio().or. Ctb105Cta()"							,X3_USADO_EMUSO			,""		,"CT1",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"003"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","13","FNZ_CCUSTO"	,"C",nTamCCusto	,0, "CC Despesa"	,"Cc Gasto"		,"Expense CC"	,"Centro de Custo Despesa"		,"Centro de Costo Gasto"		,"Expense Cost Center"			,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","14","FNZ_CCDEPR"	,"C",nTamConta	,0, "Cta Dep Acum"	,"Cta Dep Acum"	,"Acc.Dep.Acnt"	,"Conta Deprec. Acumulada"		,"Cuenta Deprec. Acumulada"		,"Accumulated Depreciation"		,"@!"						,"Vazio().or. Ctb105Cta()"							,X3_USADO_EMUSO			,""		,"CT1",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"003"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","15","FNZ_CDESP"	,"C",nTamConta	,0, "Cta Cor Depr"	,"Cta Cor Depr"	,"Depr.Adj.Acc"	,"Cta Correcao Depreciacao"		,"Cta Correc. Depreciacion"		,"Depreciation Adjustm.Acc."	,"@!"						,"Vazio().or. Ctb105Cta()"							,X3_USADO_EMUSO			,""		,"CT1",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"003"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","16","FNZ_CCORRE"	,"C",nTamConta	,0, "Conta Correc"	,"Cta Correc. "	,"Adj.Account"	,"Conta Correcao Bem"			,"Cuenta Correccion Bien"		,"Asset Adjust.Account"			,"@!"						,"Vazio().or. Ctb105Cta()"							,X3_USADO_EMUSO			,""		,"CT1",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"003"	,""		,"S"	})
//moeda 1
aAdd( aSX3Alter ,{"FNZ","17","FNZ_VLAJS1"	,"N", 16		,2, "Vlr.Ajuste"	, "Vlr.Ajuste"	, "Vlr.Ajuste"	, "Valor Ajuste"				, "Valor Ajuste"				, "Valor Ajuste"				,"@E 999,999,999,999.99"    ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"","S"  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","18","FNZ_VLTAX1"	,"N", 06		,2, "Taxa"			, "Tasa"		, "Rate"		, "Taxa do Valor Ajuste"		, "Taxa do Valor Ajuste"		, "Taxa do Valor Ajuste"		,"@E 999.99"                ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"","S"  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","19",'FNZ_VLACM1'	,"N", 16		,2, "Dep Acm"		, "Dep Acm"		, "Dep Acm"		, "Deprec acum Valor Ajuste"	, "Deprec acum Valor Ajuste"	, "Deprec acum Valor Ajuste"	,"@E 999,999,999,999.99" 	,"AF385VlAj()"   												, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"","S"  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
//moeda 2
aAdd( aSX3Alter ,{"FNZ","20","FNZ_VORIG2"	,"N", 16		,2, "Vl Orig M2"	, "Vl Orig  M2"	, "Orig.ValueM2", "Valor Contabil M2"			, "Valor en Libros M2"			, "Accounting Value M2"			,"@E 999,999,999,999.99" 	,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","21","FNZ_VLAJS2"	,"N", 16		,2, "Vlr.Ajst M2"	, "Vlr.Ajst. M2", "Vlr.Ajst.M2"	, "Valor Ajuste M2"				, "Valor Ajuste M2"				, "Valor Ajuste M2"				,"@E 999,999,999,999.99"    ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","22","FNZ_TXDEP2"	,"N", 06		,2, "Taxa M2"		, "Tasa M2"		, "Rate M2"		, "Taxa do Valor Ajuste M2"		, "Taxa do Valor Ajuste M2"		, "Taxa do Valor Ajuste M2"		,"@E 999.99"                ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","23","FNZ_VRDAC2"	,"N", 16		,2, "Dep Acm M2"	, "Dep Acm M2"	, "Dep Acm M2"	, "Deprec acum Valor Ajuste M2"	, "Deprec acum Valor Ajuste M2"	, "Deprec acum Valor Ajuste M2"	,"@E 999,999,999,999.99" 	,"AF385VlAj()"   									, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
//moeda 3                  
aAdd( aSX3Alter ,{"FNZ","24","FNZ_VORIG3"	,"N", 16		,2, "Vl Orig M3"	, "Vl Orig  M3"	, "Orig.ValueM3", "Valor Contabil M3"			, "Valor en Libros M3"			, "Accounting Value M3"			,"@E 999,999,999,999.99" 	,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","25","FNZ_VLAJS3"	,"N", 16		,2, "Vlr.Ajst M3"	, "Vlr.Ajst. M3", "Vlr.Ajst.M3"	, "Valor Ajuste M3"				, "Valor Ajuste M3"				, "Valor Ajuste M3"				,"@E 999,999,999,999.99"    ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","26","FNZ_TXDEP3"	,"N", 06		,2, "Taxa M3"		, "Tasa M3"		, "Rate M3"		, "Taxa do Valor Ajuste M3"		, "Taxa do Valor Ajuste M3"		, "Taxa do Valor Ajuste M3"		,"@E 999.99"                ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","27","FNZ_VRDAC3"	,"N", 16		,2, "Dep Acm M3"	, "Dep Acm M3"	, "Dep Acm M3"	, "Deprec acum Valor Ajuste M3"	, "Deprec acum Valor Ajuste M3"	, "Deprec acum Valor Ajuste M3"	,"@E 999,999,999,999.99" 	,"AF385VlAj()"   									, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
//moeda 4
aAdd( aSX3Alter ,{"FNZ","28","FNZ_VORIG4"	,"N", 16		,2, "Vl Orig M4"	, "Vl Orig  M4"	, "Orig.ValueM4", "Valor Contabil M4"			, "Valor en Libros M4"			, "Accounting Value M4"			,"@E 999,999,999,999.99" 	,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","29","FNZ_VLAJS4"	,"N", 16		,2, "Vlr.Ajst M4"	, "Vlr.Ajst. M4", "Vlr.Ajst.M4"	, "Valor Ajuste M4"				, "Valor Ajuste M4"				, "Valor Ajuste M4"				,"@E 999,999,999,999.99"    ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","30","FNZ_TXDEP4"	,"N", 06		,2, "Taxa M4"		, "Tasa M4"		, "Rate M4"		, "Taxa do Valor Ajuste M4"		, "Taxa do Valor Ajuste M4"		, "Taxa do Valor Ajuste M4"		,"@E 999.99"                ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","31","FNZ_VRDAC4"	,"N", 16		,2, "Dep Acm M4"	, "Dep Acm M4"	, "Dep Acm M4"	, "Deprec acum Valor Ajuste M4"	, "Deprec acum Valor Ajuste M4"	, "Deprec acum Valor Ajuste M4"	,"@E 999,999,999,999.99" 	,"AF385VlAj()"   									, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
//moeda 5
aAdd( aSX3Alter ,{"FNZ","32","FNZ_VORIG5"	,"N", 16		,2, "Vl Orig M5"	, "Vl Orig  M5"	, "Orig.ValueM5", "Valor Contabil M5"			, "Valor en Libros M5"			, "Accounting Value M5"			,"@E 999,999,999,999.99" 	,""													, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","V","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","33","FNZ_VLAJS5"	,"N", 16		,2, "Vlr.Ajst M5"	, "Vlr.Ajst. M5", "Vlr.Ajst.M5"	, "Valor Ajuste M5"				, "Valor Ajuste M5"				, "Valor Ajuste M5"				,"@E 999,999,999,999.99"    ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","34","FNZ_TXDEP5"	,"N", 06		,2, "Taxa M5"		, "Tasa M5"		, "Rate M5"		, "Taxa do Valor Ajuste M5"		, "Taxa do Valor Ajuste M5"		, "Taxa do Valor Ajuste M5"		,"@E 999.99"                ,"AF385VlAj()"										, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
aAdd( aSX3Alter ,{"FNZ","35","FNZ_VRDAC5"	,"N", 16		,2, "Dep Acm M5"	, "Dep Acm M5"	, "Dep Acm M5"	, "Deprec acum Valor Ajuste M5"	, "Deprec acum Valor Ajuste M5"	, "Deprec acum Valor Ajuste M5"	,"@E 999,999,999,999.99" 	,"AF385VlAj()"   									, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""  ,""   	,"S","A","R",""   	,""          	,""                                                                            	,""                                                                            	,""                                                                            	,""     ,""                             ,""    	,""    	,""    	,"S"  	})
//demais campos classificacao contabil (cc / item / clvl)
aAdd( aSX3Alter	,{"FNZ","36","FNZ_CCDESP"	,"C",nTamCCusto	,0, "Cc Des Depr"	,"Cc Gst. Depr"	,"Depr.Exp.CC "	,"Centro Custo Desp Depr."		,"Centro Costo Gasto Depr."		,"Deprec.Expense C.Center"		,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","37","FNZ_CCCDEP"	,"C",nTamCCusto	,0, "Cc Depr Ac"	,"Cc Depr Ac"	,"Ac.Depr.CC"	,"CCentro Custo Dep. Acumul."	,"Centro Costo Dep. Acumul."	,"Accrued Deprec.C.Center"		,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","38","FNZ_CCCDES"	,"C",nTamCCusto	,0, "Cc Cor Dep"	,"Cc Cor Dep"	,"Depr.Adj.CC"	,"Centro Custo Corr. Depr."		,"Centro Costo Corr. Depr."		,"Depr.Adjustm.Cost Center"		,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","39","FNZ_CCCORR"	,"C",nTamCCusto	,0, "Cc Correcao"	,"CcCorreccion"	,"Adjust.CC"	,"Centro Custo Corr. Monet."	,"Centro Costo Corr. Monet."	,"Monetary Adj.Cost Center"		,"@!"						,"Vazio() .Or. CTB105CC()"							,X3_USADO_EMUSO			,""		,"CTT",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"004"	,""		,"S"	})
//ITEM
aAdd( aSX3Alter	,{"FNZ","40","FNZ_SUBCTA"	,"C",nTamITCtb	,0, "Item Despesa"	,"Item Gasto"	,"Expense Ass."	,"Item Despesa"					,"Item Gasto"					,"Asset Expense"				,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","41","FNZ_SUBCCO"	,"C",nTamITCtb	,0, "Item do Bem"	,"Item Bien"	,"Asset Item"	,"Item Conta do Bem"			,"Item Cuenta Contable Bien"	,"Asset Account Item"			,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","42","FNZ_SUBCDS"	,"C",nTamITCtb	,0, "Item Ds.Dep."	,"Item Gst.Dep"	,"Dep.ex.it."	,"Item Despesa Depreciacao"		,"Item Gasto Depreciacion "		,"Deprec. exp. item "			,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","43","FNZ_SUBCCD"	,"C",nTamITCtb	,0, "Item Dep.Ac."	,"Item Dep.Ac."	,"Acc.Depr.It."	,"Item Depr. Acumulada"			,"Item Depr.Acumulada"			,"Acc.Depr.It."					,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","44","FNZ_SUBCDE"	,"C",nTamITCtb	,0, "Item C.Dep."	,"Item C.Dep. "	,"Depr.Adj.It."	,"Item Cor.Des. Depreciacao"	,"Item Cor.Des.Depreciacion"	,"Deprec.Des.Adjustm.Item"		,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","45","FNZ_SUBCOR"	,"C",nTamITCtb	,0, "Item Cor.Bem"	,"ItemCor.Bien"	,"Asset Adj.It"	,"Item Correcao Monetaria"		,"Item Correccion Monetaria"	,"Monetary Adjustment Item"		,"@!"						,"Vazio().Or. Ctb105Item()"							,X3_USADO_EMUSO			,""		,"CTD",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"005"	,""		,"S"	})
//CLASSE VALOR
aAdd( aSX3Alter	,{"FNZ","46","FNZ_CLVL"		,"C",nTamClVlr	,0, "ClVl Despesa"	,"Cl Vl Gasto"	,"Expense VlCl"	,"Classe de Valor Despesa"		,"Clase de Valor Gasto"			,"Expense Value Class"			,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","47","FNZ_CLVLCN"	,"C",nTamClVlr	,0, "Cl Vlr Bem"	,"Cl Vlr Bien"	,"Asset Vl.Cl."	,"Classe de Valor do Bem"		,"Clase de Valor del Bien"		,"Asset Value Class"			,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","48","FNZ_CLVLDP"	,"C",nTamClVlr	,0, "Clvl Des.Dep"	,"Clvl Gst.Dep"	,"Depr.Exp.VL"	,"Classe Vlr Despesa Dep."		,"Clase Valor Gasto Dep."		,"Deprec.Expense Vl.Class"		,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","49","FNZ_CLVLCE"	,"C",nTamClVlr	,0, "Clvl Dep.Acu"	,"Clvl Dep.Acu"	,"Ac.Depr.VC"	,"Classe de Vlr Dep. Acum."		,"Clase de Vlr Dep. Acum."		,"AccrueDeprec.Vl.Class"		,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","50","FNZ_CLVLDS"	,"C",nTamClVlr	,0, "Clvl Cor.Dep"	,"Clvl Cor.Dep"	,"VlCl Dep.Cor"	,"Classe de Vlr Cor. Depr."		,"Clase de Vlr Cor. Depr."		,"Vl. Class Depr. Cor."			,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","51","FNZ_CLVLCR"	,"C",nTamClVlr	,0, "Clvl Correc."	,"Clvl Correc."	,"Correc. VlCl"	,"Classe de Vlr Correc Bem"		,"Clase de Vlr Correc Bien"		,"Vl. Class Assets Correc."		,"@!"						,"Vazio().Or. Ctb105ClVl()"							,X3_USADO_EMUSO			,""		,"CTH",1, X3_RESER				,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,"006"	,""		,"S"	})

//demais campos
aAdd( aSX3Alter	,{"FNZ","52","FNZ_PERDEP"	,"N", 4			,0, "Per Deprec"	, "Per Deprec"	, "Depr. per."	, "Periodicidade Depreciacao"	, "Periodicidad Depreciacion"	, "Depreciation periodicity"	,"@E 9999"					,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"","S"	,"S"	,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","53","FNZ_VSALV1"	,"N", 16		,2, "Vlr Salv"		, "Vlr Salv"	, "Sav. Value"	, "Valor de salvamento"			, "Valor de Salvamento"			, "Saving Value"				,"@E 9,999,999,999,999.99"	,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 1	, "šA"					,"",""	,""		,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","54","FNZ_PRDANO"	,"N", 15		,3, "Prod. Estim."	, "Prod. Estim.", "Estim.Produ.", "Producao Estimada"			, "Produccion Estimada"			, "Estimated Production"		,"@E 99,999,999,999.999"	,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""	,"S"	,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","55","FNZ_PRDMES"	,"N", 15		,3, "Prod. períod"	, "Prod. period", "Prodc.Period", "Producao do período"			, "Produccion del periodo"		, "Production of the Period"	,"@E 99,999,999,999.999"	,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 1	, X3_RESER				,"",""	,"S"	,"N","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
aAdd( aSX3Alter	,{"FNZ","56","FNZ_PRDACM"	,"N", 16		,3, "Prod. acum."	, "Prod. acum."	, "Accum.Prodcn", "Produção acumulada do bem"	, "Produccion acumulada bien"	, "Asset Accumulated Prodctn"	,"@E 999,999,999,999.999"	,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 1	, Chr(132) + Chr(128)	,"",""	,""		,""	,"A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S"	})
Aadd( aSX3Alter	,{"FNZ","57","FNZ_VMXDEP"	,"N", 16		,2, "Vl Max Depr"	, "Vl Max Depr"	, "Vl Max Depr"	, "Valor Máximo Depreciacao"	, "Valor Maximo Depreciacion"	, "Max. Depreciation Value"		,"@E 9,999,999,999,999.99"	,"Vazio .OR. Positivo()"							, X3_USADO_EMUSO		,""		,""	, 0	, X3_RESER				,"",""	,"S"	,"S","A","R",""		,""				,""																				,""																				,""																				,""		,""								,""		,""		,""		,"S" 	})

Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_ATVORIG'),'N3_ATVORIG',"C",15,0,"Ativo Origem","Activo Origen","Origin Asset","Código do ativo de origem","Cod. del activo de origen","Origin Asset Code","@!","",X3_USADO_NAOUSADO,"","",1,X3_RESER,"","","S","N","V","R","N","","","","","",".F.","","","","S"})

Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_INTP'),'N3_INTP',"C",1,0,"Int. PIMS","Int. PIMS","PIMS Int.","Integração com o PIMS","Integracion con PIMS","Integration with PIMS","@!","Pertence('12')",X3_USADO_EMUSO,"'2'","",1,X3_RESER,"","","S","N","A","R","N","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","AllTrim(aCols[n][GdFieldPos('N3_TIPO')]) $ AtfXTpBem(1)","","","","S"})

dbSelectArea("SX3")
dbSetOrder(2)   

aSort(aSx3,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				If Ascan(aArqUpd,aSX3[i,1]) == 0
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0038) //"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i

cAlias := ''
aSort(aSX3Alter,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3Alter))

For i:= 1 To Len(aSX3Alter)
	If !Empty(aSX3Alter[i][1])
		If !dbSeek(aSX3Alter[i,3])
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0038) //"Atualizando Dicionario de Dados..."

		Else // Tratamento de alteracao para campos já existentes
		
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf

			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0038) //"Atualizando Dicionario de Dados..."
			
		EndIf
	EndIf
Next i

cAlias := ''
// Exclusao de Campos ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For i := 1 To Len( aSX3Del )
	If !Empty( aSX3Del[i][1] )
		If dbSeek( aSX3Del[i,3] )
			lSX3	:= .T.
			If !( aSX3Del[i,1] $ cAlias )
				cAlias += aSX3Del[i,1]+"/"
				If Ascan(aArqUpd,aSX3Del[i,1]) == 0
					aAdd(aArqUpd,aSX3Del[i,1])
				EndIf
			EndIf

			RecLock("SX3")
			SX3->( dbDelete() )
			dbCommit()
			SX3->( MsUnLock() )
			IncProc(STR0038) //"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

IF SX3->(DbSeek("N1_CALCPIS"))
	Reclock("SX3")
	Replace X3_RELACAO With "'2'"
	MsUnlock()
ENDIF

If SX3->(DbSeek("N1_QUANTD"))
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 11
	Replace X3_PICTURE With "@E 9,999,999.999"
	MsUnlock()
Endif

If SX3->(DbSeek("N3_QUANTD"))
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 11
	Replace X3_PICTURE With "@E 9,999,999.999"
	MsUnlock()
Endif

If SX3->(DbSeek("N4_QUANTD"))
	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 11
	Replace X3_PICTURE With "@E 9999999.999"
	MsUnlock()
Endif	

If SX3->(DbSeek("N1_TPBEM"))
	RecLock("SX3",.F.)
	Replace X3_F3 With "X5GEGF"
	MsUnlock()
Endif	

If SX3->(DbSeek("N1_GRUPO"))
	RecLock("SX3",.F.)
	Replace X3_TRIGGER With "S"
	MsUnlock()
Endif	

If SX3->(DbSeek("N3_DINDEPR"))
	RecLock("SX3",.F.)
	Replace X3_WHEN    With '!GetMv("MV_TIPDEPR")$"2|5"'
	MsUnlock()
Endif	

If SX3->(DbSeek("NG_TXDEPR2"))
	RecLock("SX3",.F.)
	Replace X3_WHEN With "EMPTY(M->NG_TAXAPAD)"
	MsUnlock()
Endif	

If SX3->(DbSeek("NG_TXDEPR3"))
	RecLock("SX3",.F.)
	Replace X3_WHEN With "EMPTY(M->NG_TAXAPAD)"
	MsUnlock()
Endif	

If SX3->(DbSeek("NG_TXDEPR4"))
	RecLock("SX3",.F.)
	Replace X3_WHEN With "EMPTY(M->NG_TAXAPAD)"
	MsUnlock()
Endif	

If SX3->(DbSeek("NG_TXDEPR5"))
	RecLock("SX3",.F.)
	Replace X3_WHEN With "EMPTY(M->NG_TAXAPAD)"
	MsUnlock()
Endif	

// Definindo Tamanho e Picture para SN3
If SX3->(DbSeek("N3_VORIG1")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN3" $ cAlias)
		cAlias += "SN3/"
		aAdd( aArqUpd, "SN3" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 9,999,999,999,999.99"
	MsUnlock()
EndIf

If SX3->(DbSeek("N3_VORIG2")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN3" $ cAlias)
		cAlias += "SN3/"
		aAdd( aArqUpd, "SN3" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 99,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N3_VORIG3")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN3" $ cAlias)
		cAlias += "SN3/"
		aAdd( aArqUpd, "SN3" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 99,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N3_VORIG4")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN3" $ cAlias)
		cAlias += "SN3/"
		aAdd( aArqUpd, "SN3" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 99,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N3_VORIG5")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN3" $ cAlias)
		cAlias += "SN3/"
		aAdd( aArqUpd, "SN3" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 99,999,999,999.9999"
	MsUnlock()
EndIf  

// Definindo Tamanho e Picture para SN5
If SX3->(DbSeek("N5_VALOR1")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN5" $ cAlias)
		cAlias += "SN5/"
		aAdd( aArqUpd, "SN5" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 999,999,999,999.99"
	MsUnlock()
EndIf

If SX3->(DbSeek("N5_VALOR2")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN5" $ cAlias)
		cAlias += "SN5/"
		aAdd( aArqUpd, "SN5" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 9,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N5_VALOR3")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN5" $ cAlias)
		cAlias += "SN5/"
		aAdd( aArqUpd, "SN5" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 9,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N5_VALOR4")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN5" $ cAlias)
		cAlias += "SN5/"
		aAdd( aArqUpd, "SN5" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 9,999,999,999.9999"
	MsUnlock()
EndIf

If SX3->(DbSeek("N5_VALOR5")) .And. SX3->X3_TAMANHO != 16
	cAliasAtu := ""
	lSX3	:= .T.
	
	If !("SN5" $ cAlias)
		cAlias += "SN5/"
		aAdd( aArqUpd, "SN5" )
	EndIf

	RecLock("SX3",.F.)
	SX3->X3_TAMANHO := 16
	Replace X3_PICTURE With "@E 9,999,999,999.9999"
	MsUnlock()
EndIf  

/*
 * Atualização da exibição do campo de tipo de saldo nos itens de deprecição da ficha de ativo (SN3)
 */
ATFUpdField("SX3", 1, "N3_TPSALDO", "X3_BROWSE", "S")
ATFUpdField("SX3", 2, "NL_TIPOLOC", "X3_USADO", "€€€€€€€€€€€€€€ ")
ATFUpdField("SX3", 2, "NL_TIPOLOC", "X3_WHEN", " ")

//Reordena os campos da tabela SN3
ATFORDESN3()

//Reordena os campos da tabela SN1
//FNC 000000288542010
Reordena()

If lSX3
	cTexto := STR0039+cAlias+CRLF //'Tabelas atualizadas : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX5 ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}
Local aSX5Alter   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
Local cTexto := ""
Local cFilialX5 := xFilial("SX5")

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

AADD(aSX5,{cFilialX5,"00","GO","OCORRENCIAS MOVTOS ATIVO FIXO"	,"OCURRENCIAS MOVTOS ACTIVO FIJO"	,"FIXED ASSET TRANSACTIONS OCCURRENCES"})
AADD(aSX5,{cFilialX5,"GO","01","BAIXA"							,"BAJA"								,"POSTING"})
AADD(aSX5,{cFilialX5,"GO","02","SUBSTITUICAO"					,"SUSTITUCIÓN"						,"REPLACEMENT"})
AADD(aSX5,{cFilialX5,"GO","03","TRANSFERENCIA DE"				,"DE TRANSFERENCIA "				,"TRANSFER FROM"})
AADD(aSX5,{cFilialX5,"GO","04","TRANSFERENCIA PARA"			,"A TRANSFERENCIA "					,"TRANSFER TO"})
AADD(aSX5,{cFilialX5,"GO","05","IMPLANTACAO"					,"IMPLANTACIÓN"						,"DEPLOYMENT"})
AADD(aSX5,{cFilialX5,"GO","06","DEPRECIACAO"					,"DEPRECIACIÓN"						,"DEPRECIATION"})
AADD(aSX5,{cFilialX5,"GO","07","CORRECAO"						,"CORRECCIÓN"						,"INDEXATION"})
AADD(aSX5,{cFilialX5,"GO","08","CORRECAO DA DEPRECIACAO"		,"CORRECCIÓN DE LA DEPRECIACIÓN"	,"DEPRECIATION INDEXATION"})
AADD(aSX5,{cFilialX5,"GO","09","AMPLIACAO"						,"AMPLIACIÓN"						,"INCREASE"})
AADD(aSX5,{cFilialX5,"GO","10","DEPREC. ACELERADA"				,"DEPREC. ACELERADA"				,"ACCELAR. DEPRECIATION"})
AADD(aSX5,{cFilialX5,"GO","11","DEPREC. INCENTIVADA NEGATIVA"	,"DEPREC. INCENTIVADA NEGATIVA"		,"NEGATIVE DEPRECIATION"})
AADD(aSX5,{cFilialX5,"GO","12","DEPREC. INCENTIVADA POSITIVA"	,"DEPREC. INCENTIVADA POSITIVA"		,"ORDINARY DEPRECIATION"})
AADD(aSX5,{cFilialX5,"GO","13","INVENTARIO"					,"INVENTARIO"						,"INVENTORY"})
AADD(aSX5,{cFilialX5,"GO","14","RESERVADO"						,"RESERVADO"						,"RESERVED"})
AADD(aSX5,{cFilialX5,"GO","15","BAIXA POR TRANSFERENCIA"		,"BAJA POR TRANSFERENCIA"			,"POSTING BY TRANSFER"})
AADD(aSX5,{cFilialX5,"GO","16","AQUISICAO POR TRANSFERENCIA"	,"ADQUISICIÓN POR TRANSFERENCIA"	,"ACQUISITION BY TRANSFER"}) 
AADD(aSX5,{cFilialX5,"GO","17","DEPRECIACAO DA CORRECAO MONETARIA MENSAL"	,"DEPRECIACION DE LA CORRECCION MONETARIA MENSUAL"	,"MONTHLY MONETARY ADJUSTM.DEPRECIATION"}) 
AADD(aSX5,{cFilialX5,"GO","18","DEPRECIACAO ACUMULADA DA CORRECAO MONETARIA MENSAL"	,"DEPRECIACION ACUMULADA DE LA CORRECCION MONET. MENSUAL"	,"ACCUMUL.DEPRECIATION OF MONTHLY MONETARY ADJUSTMENT"})
AADD(aSX5,{cFilialX5,"GO","20","DEPRECIACAO GERENCIAL"	,"DEPRECIACION GERENCIAL"	,"MANAGEMENT DEPRECIATION"}) 
AADD(aSX5,{cFilialX5,"GO","21","TAXA PERDIDA"	,"TASA PERDIDA"	,"TASA PERDIDA"}) 
AADD(aSX5,{cFilialX5,"GO","22","MAIS-VALIA"	,"PLUSVALIA"	,"SURPLUS"}) 

////////////
//15.04.2011
AADD(aSX5,{cFilialX5,"GO","23","APONTAMENTOS EXAUSTAO"	,"APUNTE AGOTAMIENTO"	,"EXHAUSTION APPOINTMENT"})   
				
If cPaisLoc $ "ARG|BRA|COS"
	aAdd( aSX5, {cFilialX5,'GO','P0','Apontamento de estimativa de producao','Apunte de estimativa de produccion','Notation of production forecast'} )
	aAdd( aSX5, {cFilialX5,'GO','P1','Apontamento de revisao de estimativa de producao','Apunte de revision de estimativa de produccion','Notation of production forecast revision'} )
	aAdd( aSX5, {cFilialX5,'GO','P2','Apontamento de producao','Apunte de produccion','Notation of production'} )
	aAdd( aSX5, {cFilialX5,'GO','P3','Apontamento de encerramento de producao','Apunte de finalizacion de produccioin','Notation of production termination'} )
	aAdd( aSX5, {cFilialX5,'GO','P4','Apontamento de producao complementar','Apunte de produccion complementaria','Notation of supplemental production'} )
	aAdd( aSX5, {cFilialX5,'GO','P5','Apontamento de producao acumulada','Apunt. de produccion acumulada','Notation of accumulated production'} )
	aAdd( aSX5, {cFilialX5,'GO','P8','Apontamento de estorno de revisao de estim. de producao','Apunt. de devolucion de revision de estimacion','Notation of production forecast revision reversal'} )
	aAdd( aSX5, {cFilialX5,'GO','P9','Apontamento de estorno de producao','Apunt. de devolucion de produccion','Notation of production reversal'} )
EndIf				
				

////////////
//02.06.2009
aAdd(aSX5,{cFilialX5,"00","GE","ITEM DO BEM INVESTIMENTO","ITEM DO BEM INVESTIMENTO",""})
aAdd(aSX5,{cFilialX5,"GE","1001","TIT. EMISSAO TESOURO NACIONAL","",""})
aAdd(aSX5,{cFilialX5,"GE","1002","TIT. BANCO CENTRAL DO BRASIL","",""})
aAdd(aSX5,{cFilialX5,"GE","1003","CRED. SECURITARIZADOS PELO TESOURO NACIONAL","",""})
aAdd(aSX5,{cFilialX5,"GE","1004","TIT. EMISSAO DE ESTADOS E MUNICIPIOS",'',''})
aAdd(aSX5,{cFilialX5,"GE","1005","QUOTAS FUNDO INVEST. IN. EXCL./TITULOS FEDERAIS","",""})
aAdd(aSX5,{cFilialX5,"GE","1007","CERTIFICADOS E RECIBOS DE DEPOSITO BANCARIO","",""})
aAdd(aSX5,{cFilialX5,"GE","1008","LETRAS DE CAMBIO DE ACEITE INST. FINANCEIRA","",""})
aAdd(aSX5,{cFilialX5,"GE","1009","LETRAS HIPOTECARIAS","",""})
aAdd(aSX5,{cFilialX5,"GE","1010","LETRAS E CEDULAS DE CREDITO IMOBILIARIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1011","CEDULAS DE CREDITO BANCARIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1012","CERTIFICADOS DE CEDULAS DE CREDITO BANCARIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1013","DEBENTURES DE DISTRIBUICAO PUBLICA",'',''})
aAdd(aSX5,{cFilialX5,"GE","1014","CEDULAS DE DEBENTURES",'',''})
aAdd(aSX5,{cFilialX5,"GE","1015","NOTAS PROMISSORIAS DE S/A DE OFERTA PUBLICA",'',''})
aAdd(aSX5,{cFilialX5,"GE","1016","CERTIFICADOS DE RECEBIVEIS IMOBILIARIOS",'',''})
aAdd(aSX5,{cFilialX5,"GE","1017","MERCADORIAS/SERVICOS-TITULOS OU CERTIFICADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1018","QUOTAS DE FUNDOS DE INVESTIMENTO FINANCEIRO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1019","QUOTAS DE FUNDOS EM QUOTAS FUNDOS DE INVEST",'',''})
aAdd(aSX5,{cFilialX5,"GE","1020","DEPOSITOS DE POUPANCA",'',''})
aAdd(aSX5,{cFilialX5,"GE","1021","QUOTAS DE FUNDOS DE INVESTIMENTO NO EXTERIOR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1022","QUOTAS DE FUNDOS-DIREITOS CREDITORIOS",'',''})
aAdd(aSX5,{cFilialX5,"GE","1023","QUOTAS DE FUNDOS DE INVEST./QUOTAS FUNDO/DC",'',''})
aAdd(aSX5,{cFilialX5,"GE","1024","QUOTA DE FUNDO EXCLUSIVO DE OPERADORAS",'',''})
aAdd(aSX5,{cFilialX5,"GE","1025","80% RECIBOS DE DEPOSITO COOPERADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1026","100% RECIBOS DE DEPOSITO COOPERADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1027","10% RECIBOS DE DEPOSITO COOPERADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1200","100% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1201","80% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1202","49% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1203","40% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1204","35% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1205","30% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1206","3% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1207","15% QUOTA DE FUNDO DEDICADO SAUDE SUPLEMENTAR",'',''})
aAdd(aSX5,{cFilialX5,"GE","1250","QUOTA DE FUNDO DE ITERM. DE DIR. CRED. PLANOS",'',''})
aAdd(aSX5,{cFilialX5,"GE","1251","QUOTA DE FUNDO MULTIMERCADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","1252","QUOTA DE FUNDO EM QUOTA DE FUNDO MULTIMERCADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2001","ACOES NEGOCIADAS EM BOLSA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2002","ACOES DE S/A DE SEGMENTO ESPECIAL BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2003","BONUS, RECIBOS E CERTIFICADOS DO ATIVO 2002",'',''})
aAdd(aSX5,{cFilialX5,"GE","2004","QUOTAS DE FUNDOS DE INVEST. ATIVOS 2002/2003",'',''})
aAdd(aSX5,{cFilialX5,"GE","2005","QUOTA DE FUNDO EM QUOTAS DE FUNDO ATIVO 2004",'',''})
aAdd(aSX5,{cFilialX5,"GE","2006","ACOES S/A NIVEL 2 DA BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2007","BONUS, RECIBOS E CERTIFICADOS DO ATIVO 2006",'',''})
aAdd(aSX5,{cFilialX5,"GE","2008","QUOTAS DE FUNDOS DE INVEST. ATIVOS 2006/2007",'',''})
aAdd(aSX5,{cFilialX5,"GE","2009","QUOTA DE FUNDO EM QUOTAS DE FUNDO ATIVO 2008",'',''})
aAdd(aSX5,{cFilialX5,"GE","2010","ACOES S/A NIVEL 1 DA BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2011","BONUS, RECIBOS E CERTIFICADOS DO ATIVO 2010",'',''})
aAdd(aSX5,{cFilialX5,"GE","2012","QUOTAS DE FUNDOS DE INVEST. ATIVOS 2010/2011",'',''})
aAdd(aSX5,{cFilialX5,"GE","2013","QUOTA DE FUNDO EM QUOTAS DE FUNDO ATIVO 2012",'',''})
aAdd(aSX5,{cFilialX5,"GE","2014","ACOES, BONUS, RECIBOS E CERTIFICADOS DE ACOES",'',''}) 
aAdd(aSX5,{cFilialX5,"GE","2015","QUOTAS DE FUNDO DE INVEST. DE ATIVO 2014",'',''}) 
aAdd(aSX5,{cFilialX5,"GE","2016","QUOTA DE FUNDO EM QUOTA DE FUNDO ATIVO 2015",'',''})
aAdd(aSX5,{cFilialX5,"GE","2017","ACOES, BONUS, RECIBOS E CERTIFICADOS BALCAO/CVM",'',''})
aAdd(aSX5,{cFilialX5,"GE","2018","ACOES E DEBENTURES DE SPE",'',''})
aAdd(aSX5,{cFilialX5,"GE","2019","QUOTA DE FUNDO DE INVEST. EMPRESA EMERGENTE",'',''})
aAdd(aSX5,{cFilialX5,"GE","2020","QUOTA DE FUNDO DE INVEST. EM PARTICIPACOES - CVM",'',''})
aAdd(aSX5,{cFilialX5,"GE","2021","QUOTA DE FUNDO DE INVEST. CONDOMINIO FECHADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2022","QUOTA DE FUNDO EM FUNDO DE INVEST. CONDO. FECHADO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2023","CERTIDFICADO DE DEPOSITO - VALOR MOBILIARIO/BDR",'',''})
aAdd(aSX5,{cFilialX5,"GE","2024","ACOES MERCOSUL",'',''})
aAdd(aSX5,{cFilialX5,"GE","2025","DEBENTURES COM PARTICIPACAO NO LUCROS - CVM",'',''})
aAdd(aSX5,{cFilialX5,"GE","2500","QUOTA DE FUNDO DIVIDA EXTERNA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2520","QUOTA DE FUNDO DE INV. QUOTAS FUNDO DIVIDA EXT.",'',''})
aAdd(aSX5,{cFilialX5,"GE","2540","QUOTAS FUNDOS CAMBIAIS",'',''})
aAdd(aSX5,{cFilialX5,"GE","2560","QUOTA FUNDO DE INV. QUOTAS FUNDOS CAMBIAIS",'',''})
aAdd(aSX5,{cFilialX5,"GE","2580","CEDULA DE PRODUTO RURAL",'',''})
aAdd(aSX5,{cFilialX5,"GE","2600","LETRA DE CREDITO AGRONEGOCIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2620","CERTIFICADO DE DIREITO CREDITORIO AGRONEGOCIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2640","CERTIFICADO RECEBIVEIS AGRONEGOCIO",'',''})
aAdd(aSX5,{cFilialX5,"GE","2660","QUOTAS DE FUNDOS REFERENCIADOS INDICE BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2680","QUOTA FUNDO INV. QUOTA FUNDOS REF. IND. BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2700","QUOTAS DE FUNDOS REFERENCIADOS INDICE NIVEL 2 BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2720","QUOTA FUNDO INV. QUOTA FUNDOS REF. IND. N-2 BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2740","QUOTAS DE FUNDOS REFERENCIADOS INDICE NIVEL 1 BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2760","QUOTA FUNDO INV. QUOTA FUNDOS REF. IND. N-1 BOVESPA",'',''})
aAdd(aSX5,{cFilialX5,"GE","2780","QUOTA FUNDO REFERENCIADO INDICE DE ACOES",'',''})
aAdd(aSX5,{cFilialX5,"GE","2800","QUOTA FUNDO INV. QUOTA FUNDOS REF. INDICE ACOES",'',''})
aAdd(aSX5,{cFilialX5,"00","GF","ITEM DO BEM IMOVEL",'',''})
aAdd(aSX5,{cFilialX5,"GF","3001","IMOVEL REDE PROPRIA URBANO",'',''})
aAdd(aSX5,{cFilialX5,"GF","3002","IMOVEL NAO REDE PROPRIA URBANO",'',''})
aAdd(aSX5,{cFilialX5,"GF","3003","IMOVEL REDE PROPRIA RURAL",'',''})
aAdd(aSX5,{cFilialX5,"GF","3004","IMOVEL NAO REDE PROPRIA RURAL",'',''})
aAdd(aSX5,{cFilialX5,"GF","3018","IMOVEIS (LIQUIDO DE DEPRECIACAO)",'',''})
aAdd(aSX5,{cFilialX5,"GF","3026","DIREITOS RESULTANTES DA VENDA DE IMOVEIS",'',''})
aAdd(aSX5,{cFilialX5,"GF","3034","TERRENOS",'',''})
aAdd(aSX5,{cFilialX5,"GF","3035","DIREITOS RESULTANTES DA VENDA DE TERRENOS",'',''})
aAdd(aSX5,{cFilialX5,"GF","3042","QUOTAS DE FUNDOS DE INVEST. IMOBILIARIOS",'',''})
//02.06.2009
////////////

//Tipos de Ativo
aAdd(aSX5Alter,{cFilialX5,"G1","01","Depreciacao Fiscal","Depreciacion fiscal","Fiscal Depreciation"})    
aAdd(aSX5,{cFilialX5,"G1","02","Reavaliacao Positiva","Reevaluacion Positiva","Positive Reevaluation"})
aAdd(aSX5,{cFilialX5,"G1","03","Adiantamento","Anticipo","Advance Payment"})
aAdd(aSX5,{cFilialX5,"G1","05","Reavalia‡Æo Negativa","Reevaluacion Negativa","Negative Reevaluation"})
aAdd(aSX5,{cFilialX5,"G1","07","Depr. Acelerada","Depr. Acelerada","Accelerate Deprec."})
aAdd(aSX5Alter,{cFilialX5,"G1","10","Depreciacao Gerencial/Contabil","Depreciacion de gestion/contable","Managerial/Accounting Depreciation"})
aAdd(aSX5,{cFilialX5,"G1","12","Valor Recuperável de Ativo","Valor Recuperable de Activo","Recoverable Value of Assets"})
If cPaisLoc == "BRA"
	aAdd(aSX5,{cFilialX5,"G1","04","Lei 8.200","Ley 8.200","Law 8"})  
	aAdd(aSX5,{cFilialX5,"G1","06","Depr. Acelerada Especifica","Depr. Acelerada Especifica","Specific Encouraged Depreciation"})
	aAdd(aSX5,{cFilialX5,"G1","08","Depr. Incentivada Positiva","Depr. Incentivada","Positiva	Ordinary Depreciation"})
	aAdd(aSX5,{cFilialX5,"G1","09","Depr. Incentivada Reversa","Depr. Incentivada Reversa","Reverse Encouraged Depreciation"})
EndIf
aAdd(aSX5,{cFilialX5,"G1","11","Ampliacao","Ampliacion","Extension"})
aAdd(aSX5,{cFilialX5,"G1","16","Valor Justo Positivo Societaria","Valor razonable positivo Corporativa","Positive Fair Value Corporate"})
aAdd(aSX5,{cFilialX5,"G1","17","Valor Justo Negativo Societaria ","Valor razonable negativo Corporativa","Fair Value Corporate Negative"})

//Motivo de baixa
aAdd(aSX5,{cFilialX5,"16","01","VENDA","VENTA","SALE"})
aAdd(aSX5,{cFilialX5,"16","02","EXTRAVIO","EXTRAVIO","LOSSES"})
aAdd(aSX5,{cFilialX5,"16","03","ROUBO","ROBO","ROBBERY"})
aAdd(aSX5,{cFilialX5,"16","04","DOACAO","DONACION","DONATION"})
aAdd(aSX5,{cFilialX5,"16","05","AVARIA","AVERIA","DAMAGE"})
aAdd(aSX5,{cFilialX5,"16","06","OBSOLESCENCIA","OBSOLESCENCIA","OBSOLESCENCE"})
aAdd(aSX5,{cFilialX5,"16","07","SUCATEAMENTO","DESECHO","SCRAPPING"})
aAdd(aSX5,{cFilialX5,"16","08","NAO ESPECIFICADO","NO ESPECIFICADO","NON SPECIFIED"})
aAdd(aSX5,{cFilialX5,"16","09","REAVALIACAO A MENOR","REEVALUACION PARA ABAJO","EVALUATION TO LOWER VALUE"})
aAdd(aSX5,{cFilialX5,"16","10","TRANSFERENCIA","TRANSFERENCIA","TRANSFER"})
aAdd(aSX5,{cFilialX5,"16","12","PENHORA","EMPENA","	PLEDGE"})
aAdd(aSX5,{cFilialX5,"16","13","CONVERSÃO","CONVERSION","CONVERTING"})

//10/06/2011
aAdd(aSX5Alter,{cFilialX5,"16","04","DOAçãO","DONACION","DONATION"})
aAdd(aSX5Alter,{cFilialX5,"16","06","OBSOLESCêNCIA","OBSOLESCENCIA","OBSOLESCENCE"})
aAdd(aSX5Alter,{cFilialX5,"16","08","PROCESSO INTERNO DO SISTEMA","PROCESO INTERNO DEL SISTEMA","INTERNAL SYSTEM PROCESS"}) 
aAdd(aSX5Alter,{cFilialX5,"16","09","REAVALIAÇÃO A MENOR","REEVALUACION PARA ABAJO","EVALUATION TO LOWER VALUE"})
aAdd(aSX5Alter,{cFilialX5,"16","10","TRANSFERêNCIA","TRANSFERENCIA","TRANSFER"})
aAdd(aSX5Alter,{cFilialX5,"16","18","TRANSFERêNCIA INTERNA ENTRE FILIAIS","TRANSFERENCIA INTERNA ENTRE SUCURSALES","INTERNAL TRANSFER BETWEEN BRANCHES"}) 

aAdd(aSX5,{cFilialX5,"16","15","TERM.LOCACAO"		,"FINAL ARREND."	,"TERM.LEASE"	})
aAdd(aSX5,{cFilialX5,"16","16","TERM.EMPRESTIMO"	,"FINAL PRESTAMO"	,"TERM.LOAN"	})
aAdd(aSX5,{cFilialX5,"16","17","TERM.CONCESSAO"	,"FINAL CONCESION"	,"TERM.GRANT"	})

If cPaisLoc = "BRA"
	aAdd(aSX5,{cFilialX5,"16","23","Devolução"	,"Devolucion","Return"	})
EndIf

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !MsSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
    		
    		lSX5 := .T.
			RecLock("SX5",.T.)
			
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0040) // //"Atualizando Tabelas..."
		EndIf
	EndIf
Next i

For i:= 1 To Len(aSX5Alter)
	If !Empty(aSX5Alter[i][2])
		lGrava := !(MsSeek(aSX5Alter[i,1]+aSX5Alter[i,2]+aSX5Alter[i,3]))
		
		lSX5 := .T.
		RecLock("SX5",lGrava)
		
		For j:=1 To Len(aSX5Alter[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX5Alter[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc(STR0040) // //"Atualizando Tabelas..."
	EndIf
Next i


If lSX5
	cTexto := STR0054+CRLF //'Arquivo de tabelas (SX5) atualizado.'
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX6 ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6			:= {}
Local aSX6Alter		:= {}
Local aEstrut		:= {}
Local i				:= 0
Local j				:= 0
Local lSX6			:= .F.
Local cTexto 		:= ''
Local cAlias 		:= ''
Local nTamFilial 	:= AtfTamSXG( "033", TamSX3( "E2_FILIAL" )[1] )[1]

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO",;
			"X6_DESCRIC","X6_DSCSPA","X6_DSCENG",;
			"X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2",;
			"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"}


aAdd(aSX6,{	space(nTamFilial),;
				"MV_AT60FIL",;
				"L",;
				"Define qual será o filtro de filiais na ",;
				"",;
				"",;
				"na transferência de ativos, se é a empresa corrente ",;
				"",;
				"",;
				"ou todas as empresas.(.T. = Sim ; .F. = Não)",;
				"",;
				"",;
				".F.",;
				".F.",;
				".F.",;
				"S","S",".F.",".F.",".F."})

aAdd(aSX6,{	space(nTamFilial),;
				"MV_ATFRFIL",;
				"L",;
				"Filtra os registros de rateio de depreciacao dos  ",;
				"Filtra los regist. de prorrateo de los",;
				"Filter depreciation proration records of",;
				"ativos no cadastro de rateio (ATFA011) para",;
				"activos en el archivo de prorrateo (ATFA011) para",;
				"assets in proration register (ATFA011) to",;
				"visualizar apenas um registro por regra.",;
				"visualizar solo un registro por regla",;
				"view only one record per rule.",;
				".T.",;
				".T.",;
				".T.",;
				"S","S",".T.",".T.",".T."})



AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFNAT","C",;
				"Forma pela qual serao exibidos os valores das cont",;
				"Form which will show the values of accounts in",;
				"Forma que se muestran los valores de las cuentas",;
				"as contabeis nos processos que o utilizam: (C)Pela",;
				"accounting procedures they use it. (C)By the natu",;
				"en los procedimientos que utilicen. (C)Por la natu",;
				"natureza da conta; (P)Padrao original do processo.",;
				"re of the account; (P)Standard original process.",;
				"raleza de la cuenta; (P)Norma proceso original.",;
				"P","P","P","S" } )

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMAPR","C",;
				"Determina as possibilidades válidas para",;
				"Determina las posibilidades validas para",;
				"Establishes valid possibilities for",;
				"preenchimento do campo N1_MESCPIS.",;
				"rellenado del campo N1_MESCPIS.",;
				"filling of field N1_MESCPIS.",;
				"Utilizado na validação do campo.",;
				"Utilizado en la validacion del campo.",;
				"Used to validate the field.",;
				"0/12/24/48","0/12/24/48","0/12/24/48","S" } )
				
//Calculo de depreciacao proporcional para bens bloqueados.				
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMBLQ","C",;
				"Determina o tipo de  bloqueio de depre-",;
				"Determina el tipo de  bloqueo de depre-",;
				"Define type of assets depreciation blockage. 0 =",;
				"ciacao do ativo. 0 = bloqueio integral",;
				"ciacion del activo. 0 = bloqueo integral",; 
				"full blockage",;
				"1 = bloqueio proporcional.",;
				"1 = bloqueo proporcional.",; 
				"1 = proportional blockage",;
				"0","0","0","S" } )  
				
// Estabelece Vinculo entre campos duplicados
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFCCDP","L",;
				"Define se o conteúdo dos campos N3_CCUSTO e",;       
				"Define si el contenido de los campos N3_CCUSTO y",;
				"It defines whether content of the fields N3_CCUSTO",;
				"N3_CCDESP serão os mesmos. T = O conteúdo será o",; 
				"N3_CCDESP seran los mismos. T=El contenido sera el",;
				"N3_CCDESP are the same. T = Content is the",;
				"mesmo para ambos; F = O conteúdo será diferente.",; 
				"mismo para ambos; F=O contenido sera diferente.",;
				"same for both; F = Content is different.",;
				"F","F","F","S" } ) 

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFSCDP","L",;
				"Define se o conteudo dos campos N3_SUBCTA e",;       
				"Define si el contenido de los campos N3_SUBCTA y",;
				"Defines if the content of the fields N3_SUBCTA and",;
				"N3_SUBCDEP serão os mesmos. T = O conteudo sera o",; 
				"N3_SUBCDEP sera el mismo. T = El contenido es el",;
				"N3_SUBCDEP will be the same. T = The content will",;
				"mesmo para 	; F = O conteudo sera diferente.",; 
				"mismo para ambos; F = El contenido sera diferente.",;
				"be the same; F = The content will be different.",;
				"F","F","F","S" } ) 

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFCVDP","L",;
				"Define se o conteudo dos campos N3_CLVL e",;       
				"Define si el contenido de los campos N3_CLVL y",;
				"Defines if the content of the fields N3_CLVL and",;
				"N3_CLVLDEP serão os mesmos. T = O conteudo sera o",; 
				"N3_CLVLDEP sera el mismo. T = El contenido es el",;
				"N3_CLVLDEP will be the same. T = The content will",;
				"mesmo para ambos; F = O conteudo sera diferente.",; 
				"mismo para ambos; F = El contenido sera diferente.",;
				"be the same; F = The content will be different.",;
				"F","F","F","S" } ) 

//Forma de calculo de depreciacao (Mensal/Anual)
//				 12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890
AADD( aSX6, {	SPACE(nTamFilial),"MV_CALCDEP","C",;
				"Determina a forma de calculo da deprecicao."       , "Determina la forma de calculo de la deprec." , "It determines mode of depreciation calculation."             ,;
				"0 = Mensal ou 1 = Anual"                           , "0 = Mensal o 1 = Anual"                            , "0 = Monthly or 1 = Yearly"                         ,;
				""                                                  , ""                                                  , ""                                                  ,;
				"0","0","0","S" } )  

If cPaisLoc $ "ARG|BRA"
	//Tipo de depreciacao para bens adquiridos no meio do mes
	//				 12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890
	AADD( aSX6, {	SPACE(nTamFilial),"MV_TIPDEPR","C",;
					"0=Prop,1=Mes cheio,2=Mes post,3=Ano prop c/ mes", "0=Prop, 1=Mes compl,2=Mes post,3=Ano prop c/ mes", "0=Prop,1=Full mon,2=Next mon,3=Prop year w/ prop",;
					"aquis  prop, 4=Ano prop c/mes aquis cheio, 5=Ano", "adquis prop,4=Ano prop c/mes adquis compl,5=Ano", "purch,4=Prop year w/full purch mon,5=Next yr",;
					"post,9=Criterio de depreciacao", "post,9=Criterio de depreciacion", "9= Depreciation Criterion",;
					"0","0","0","S" } )
Else
	//Tipo de depreciacao para bens adquiridos no meio do mes
	//				 12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890    12345678901234567890123456789012345678901234567890
	AADD( aSX6, {	SPACE(nTamFilial),"MV_TIPDEPR","C",;
					"Tp deprec p/bens adquiridos no meio do mes 0=Prop,", "Tp deprec p/ bienes adquirid medio del mes 0=Prop,", "Deprec tp 4 assets acquired n mid of month 0=Prop,",;
					"1=Mes cheio, 2=Mes post, 3=Ano prop c/ mes aquis  ", "1=Mes entero, 2=Mes subsig, 3=Ano prop c/mes aquis", "1=Full month, 2=Subseq month, 3=Prop yr w/acq prop",;
					"prop, 4=Ano prop c/mes aquis cheio, 5=Ano post    ", "prop, 4=Ano prop c/mes aquis entero, 5=Ano subsig ", "month, 4=Prop year w/full acq month, 5=Later yr   ",;
					"0","0","0","S" } )
Endif	
//Metodo de Calculo da Correcao Monetaria
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMCCM","C",;
				"Determina o metodo de calculo da Corr. Monetária.",;
				"Determina el metodo de calculo de Corr. Monetaria ",;
				"Defines calculation method of Monetary Correc. ",;
				"F-Taxa Fixa (Informada pelo usuário); M-Taxa Méda ",;
				"F-Tasa Fija (Informada por usuario); M-Tasa Media",;
				"F-Fixed Rate (entered by user); M-Average Rate",;
				"(Média Simples); V-Variação  (Variação Mensal)",;
				"(Media Simple); V-Variacion  (Variacion Mensual)",;
				"(Common Average); V-Variation (Monthly Variation)",;
				"M","M","M","S" } )  
								
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFTIOA","C",;
				"Tipo do ativo a ser gerado pela rotina de Valor ",;
				"Tipo del activo a generaarse por la rutina Valor ",;
				"Type of asset to be generated by the routine ",;
				"Recuperavel do Ativo. (10-Depr.Ger. Linear ou      ",;
				"Recuperable del Activo. (10-Depr.Gen. Linear o      ",;
				"0f Asset Recoverable Value (10 - Line Gen. Depr.      ",;
				"12-Valor Recuperavel do Ativo.                   ",;
				"12-Valor Recuperable del Activo.                    ",;
				"12-Valor Recuperable del Activo.                     ",;
				"12","12","12","S" } )  

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMTHR","N",;
				"Numero de Treads para rotinas Multi-Tread.       ",;
				"Numero de Treads para rutinas Multi-Tread.        ",;
				"Numero de Treads para rutinas Multi-Tread.       ",;
				"                                                   ",;
				"                                                   ",;
				"                                                   ",;
				"                                                   ",;
				"                                                   ",;
				"                                                   ",;
				"1","1","1","S" } )  

AADD( aSX6, {	SPACE(nTamFilial),"MV_A350THR","N",;
				"Determina a quantidade de threads a",;
				"Determina la cantidad de threads que    ",;
				"It determines the number of threads used    ",;
				"serem usadas na simulacao da ",;
				"se utilizaran en la simulacion de la      ",;
				"while simulating depreciation:      ",;
				"depreciação, minimo 1 maximo 15 ",;
				"depreciacopm, minimo 1 maximo 15 ",;
				"minimum 1 maximum 15. ",;
				"1","1","1","S" } )  

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMTRV","C",;
				"Determina o metodo da reavaliação do bem ",;
				"Determina el metodo da reevaluacion del bien ",;
				"It determines the asset revaluation method ",;
				"0 = Com depreciacao independente 1= Com Reav",;
				"0 = Con depreciacion independiente 1= Con Reev",;
				"0 = W/ independent deprecition 1= W/ revaluation",;
				"da tx deprec 2= Com Reav deprec ACM",;
				"de la ts deprec 2= Con Reev deprec ACM",;
				"of depreciation rate 2 = W/ ACM deprec.reval.",;
				"1","1","1","S" } )  								

AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFMDMX","C",;
				"Define a moeda referente ao Valor Maximo de Deprec",;
				"Define moneda referente al Valor Maximo de Deprec",;
				"Establishes currency related to Max. Depr. Value",;
				"iação (N3_VMXDEPR) utilizada no cálculo de Depreci",;
				"iacion (N3_VMXDEPR) utilizada en calculo Depreci",;
				"(N3_VMXDEPR) used in calculation of deprec.",;
				"ação do Ativo Fixo",;
				"acion del Activo Fijo",;
				"of fixed asset",;
				"1","1","1","S" } )  								
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFDPDI","N",;
				"Dias transcorridos para considerar depreciação com",;
				"Dias transcurridos para considerar depreciacion co",;
				"Days gone by to consider depreciation as being",;
				"o sendo Integral no mês de aquisição. A partir des",;
				"mo Integral en el mes de adquisicion. A partir de",;
				"full in the acquisition month. As of",;
				"te limite será proporcional no mês de aquisição.",;
				"este limite sera proporcional en el mes adquisic.",;
				"this limit it is related to the acquis. month. ",;
				"","","","S" } )  	
AADD( aSX6, {	SPACE(nTamFilial),"MV_ATFINT","C",;
				"Determina a utilizacao da classe de integracao",;
				"Determina la utilizacion de la clase integracion ",;
				"It determines the use of        ",;
				"AtfIntegra: 0-Nao 1-Sim                         ",;
				"AtfIntegra: 0-No 1-Si                            ",;
				"AtfIntegra integration category: 0-No 1-Yes.                           ",;
				"                                                  ",;
				"                                                  ",;
				"                                                  ",;
				"0","0","0","S" } )  								
				

//Bloqueia Movimentação.				
AADD( aSX6Alter, {	SPACE(nTamFilial),"MV_ATFBLQM","D",;
				"Determina a data de  bloqueio de movimentação     ",;
				"Determina la fecha de bloqueo de movimiento    ",;
				"It determines the assets               ",;
				"do ativo.                                       ",;
				"del activo.                                      ",; 
				"movement block.                              ",;
				"                                                  ",;
				"                                                  ",; 
				"                                                  ",;
				"","","","S" } )  								

aAdd( aSX6, {SPACE(nTamFilial),'MV_CBASEAP','C','Proximo Codigo Base do Ativo Imobilizado a ser','Proximo Codigo Base del Activo Inmovilizado que se','Next asset base code used to',;
			'incluido automaticamente pela Efetivacao','incluira automaticamente por la Efectuacion','be added automatically by planning','Planejamento ','de la Planificacion','performed.','"PLA0000001"','"PLA0000001"','"PLA0000001"','S'})

//Aceleracao da depreciacao em lote	
aAdd( aSX6, {SPACE(nTamFilial),'MV_ATFRTBX','C','Rotina de baixa de ativo utilizada no sistema','Rutina de baja de activo utilizada en el sistema','Routine to write off assets in the system.','','','','','','','ATFA030','ATFA030','ATFA030','S'})
																	 
//MV_ATFWFM
//Habilita controle de WorkFlow para tratamento de solicitação de baixas e transferências de Ativo
aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFWFM', 'L', 'Indica se deve ser gerado WF para solicitações de', 'Indica si se debe generar WF para solicitudes', 'Indicates if WF must be generated for write-off', 'baixas e transferências de Ativo Imobilizado.', 'bajas y transferencias de Activo Inmovilizado.', 'requests and Fixed Asset transference.', '', '', '', '.F.', '.F.', '.F.', 'S',"S" } ) 

//MV_ATFRESP
//Define o responsável pelo Ativo
aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFRESP', 'C', 'Indica o código do usuário responsável pelos Ativo', 'Indica codigo del usuario responsable de Activo', 'Determine the user responsible code by', 's da empresa.', 's de la empresa.', 'the company assets.', '', '', '', '', '', '', 'S',"S" } ) 

//MV_ATFSOLD
//Ativa/desativa o controle de Solicitação de documentos de baixa e transferência do Ativo
aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFSOLD', 'C', 'Indica se o processo de solicitação de documentos ', 'Indica si el proceso de solicitud de documentos', 'Indicates if write-off document request process', 'de Baixa e Transferência de itens do Ativo', 'de Baja y Transferencia de items del activo', 'and Fixed Active item Transference', 'Imobilizado está ativado (1=Ativado,2=Desativado)', 'Inmovilizado está activado (1=Activado,2=Desactiva', 'is activated(1=Activated,2=Deactivated)', '2', '2', '2', 'S',"S" } ) 

//MV_ATFMBNF
//Motivos de baixa que permitem geração de Nota Fiscal
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFMBNF", "C", "Motivos de baixa que permitem geração de Nota"    , "Motivos de baja que permiten generacion de", "Reason of posting which allows the", "Fiscal.", "Factura.", "invoice generation.", "", "", "", "01/10", "01/10", "01/10", "S","S" } )

//MV_ATFASBX
//Caminho do arquivo HTML utilizado para a solicitação de baixa do ativo.
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFASBX", 'C', 'Arquivo HTML de modelo da solicitação de baixa de', 'Archivo HTML de modelo de la solicitud de baja', 'HTML file of assets', 'Ativo.' , 'Activo.', 'posting  request model.', '', '', '', '', '', '', 'S',"S" } ) 

//MV_ATFASTR
//Caminho do arquivo HTML utilizado para a solicitação de transferência do ativo.
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFASTR", 'C', 'Arquivo HTML de modelo da solicitação de', 'Archivo HTML de modelo de la solicitud de', 'HTML file of assets', 'transferência de ativo.', 'transferencia de activo.', 'transfer request model.', '', '', '', '', '', '', 'S',"S" } ) 

//MV_ATFAAPS
//Caminho do arquivo HTML utilizado para a aprovação de baixa/transferência do ativo.
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFAAPS", 'C', 'Arquivo HTML de modelo da aprovação da solicitação', 'Archivo HTML de modelo de aprobacion de solicitud', 'HTML file of request approval model.', '', '', '', '', '', '', '', '', '', 'S',"S" } ) 

//MV_ATFURL
//URL do serviço HTTP
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFURL",  'C', 'URL do serviço HTTP.', 'URL del servicio HTTP.', 'HTTP service URL.', '', '', '', '', '', '', '', '', '', 'S',"S" } ) 
 
//MV_ATFHTTP
//Diretório do servidor HTTP
aAdd( aSX6, { SPACE(nTamFilial), "MV_ATFHTTP",  "C", "Diretório do servidor HTTP", "Directorio del servidor HTTP", "HTTP server directory", "", "", "", "", "", "", "", "", "", "S","S" } ) 

//MV_ATFCTAP
//Controla os apontamentos de produção de bens com métodos de depreciação 4, 5, 8 e 9
aAdd( aSX6, {SPACE(nTamFilial),'MV_ATFCTAP','C',;
	'Define se os apontamentos de produção serão',;
	'Define si los apuntes de producción seran',;
	'Defines if production annotations are',;
	'realizados pela rotina ATFA110. 0=Desabilitado/',;
	'realizados por la rutina ATFA110. 0=Deshabilitado/',;
	'performed by ATFA110 routine. 0=Disabled /',;
	'1=Habilitado',;
	'1=Habilitado',;
	'1=Enabled',;
	'1','1','1','S'} )
//MV_ATFNCRD
//Ativa integração ativo e notas de crédito/débito 
If cPaisLoc $ "ARG|BRA|COS"
aAdd( aSX6, { SPACE(nTamFilial),'MV_ATFNCRD','L',; 
	              'Determina se as notas de débito e de crédito serão',; 
	              'Determina si las notas de débito y las notas',; 
	              'Determines whether the debit notes and credit',; 
	              'utilizadas para ajustar o valor dos bens do ativo',; 
	              'de crédito se utlizará para ajustar el valor del',; 
	              'notes will be used to adjust the value of company',; 
	              'fixo.',; 
	              'activo.',; 
	              'assets.',;
	              '.T.', '.T.', '.T.', 'S' } )  
Else
	aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFNCRD', 'L',; 
	              'Determina se as notas de débito e de crédito serão',; 
	              'Determina si las notas de débito y las notas',; 
	              'Determines whether the debit notes and credit',; 
	              'utilizadas para ajustar o valor dos bens do ativo',; 
	              'de crédito se utlizará para ajustar el valor del',; 
	              'notes will be used to adjust the value of company',; 
	              'fixo.',; 
	              'activo.',; 
	              'assets.',;
	              '.F.', '.F.', '.F.', 'S' } )
EndIf

//MV_ATFVDPR
//Determina se depreciação de ativo gerado por nota de débito
//vai depreciar junto com bem principal ou se vai ter vida própria 
If cPaisLoc $ "ARG|BRA|COS"
	aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFVDPR', 'L',; 
	              'Determina se o bem criado por incorporação terá',; 
	              'Determines wheter the asset created will own life',; 
	              'Determina si el activo criado por la nota de',; 
	              'vida útil própria (.T.) ou acompanhará a do bem',; 
	              '(.T.) or will accompany the main asset (.F.)',; 
	              'debito tendrá vida propria (.T.) o seguira el',; 
	              'principal (.F.)',; 
	              '',; 
	              'activo principal (.F.)',;
	              '.T.', '.T.', '.T.', 'S' } )  
Else
	aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFVDPR', 'L',; 
	              'Determina se o bem criado por incorporação terá',; 
	              'Determines wheter the asset created will own life',; 
	              'Determina si el activo criado por la nota de',; 
	              'vida útil própria (.T.) ou acompanhará a do bem',; 
	              '(.T.) or will accompany the main asset (.F.)',; 
	              'debito tendrá vida propria (.T.) o seguira el',; 
	              'principal (.F.)',; 
	              '',; 
	              'activo principal (.F.)',;
	              '.F.', '.F.', '.F.', 'S' } )
EndIf

//MV_ATFNFIN
//Tipos a considerar na integração notas de crédito/débito
aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFNFIN', 'L',; 
              'Determina se a integração com notas de crédito ou',; 
              'Determina si la integración con las notas de',; 
              'Determine wheter integration with credit notes or',; 
              'de débito serão feitas apenas para ativos tipo',; 
              'crédito o débito se hará sólo para los activos',; 
              'debit notes will be made only for assets type',; 
              '"01" (.F.) ou também para os de tipo "10" (.T.)',; 
              'tipo "01"(.F.) o tambiem para el tipo "10"(.T.)',; 
              '"01" (.F.) or also for the type "10" (.T.)',; 
              '.T.', '.T.', '.T.', 'S' } ) 
                            
//MV_ATFRSLD
aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFRSLD', 'L',; 
              'Determina se controlara data da virada de saldos',; 
              'Determinar si el control de las fechas de la ',; 
              'Determine if the control dates from the turn of',; 
              'nas rotinas do ativo como virada/calc mensal/',; 
              'Cierre de los saldos activos en las rutinas como',; 
              'balances such as Annual Carryover / calc monthly',; 
              'descalculo/refaz saldo/deprec acelerada(.T.)',; 
              'Cierre Anual / calc mensual / descalculo(.T.)',; 
              '/ descalculo/redo balance /Deprec accel.(.T.)',; 
              '.F.', '.F.', '.F.', 'S' } ) 

If cPaisLoc == "BOL"
	//MV_ATFCLBL
	aAdd( aSX6, { SPACE(nTamFilial), 'MV_ATFCLBL', 'C',; 
              'Define qual procedimento de calculo deve ser rea',; 
              'Define cual el procedimiento de calculo debrá re',; 
              'Define how procedure of calculate will be maches',; 
              'lizado para os bens bloqueados. Ex: 0-Não calcul',; 
              'alizarse en los biens bloqueados. Ej: 0-No cal',; 
              'to locked productos/itens. Sample: 0-No calcul',; 
              'a, 1-Depreciação, 2-Correção e 3-Ambos.       ',;
              'cula, 1-Depreciacíon, 2-Correción y 3-Ambos.  ',; 
              'ate, 1-Deprec accel, 2-Correc and 3-Boths.    ',; 
              '0', '0', '0', 'S' } ) 
EndIf

If cPaisLoc = "PTG"
	//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
	//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI
	AADD( aSX6, {	SPACE(nTamFilial),"MV_ABATATF","C",;
				"Número sequencial para controle de baixas quando  ",;
				"Número de secuencia de control de baja cuando     ",;
				"Sequence number to control low when used the      ",;
				"usado os motivos Extravio/Obsolescencia.          ",;
				"utiliza la pérdida de motivos / obsolescencia.    ",;
				"grounds Loss / obsolescence.                      ",;
				"                                                  ",;
				"                                                  ",;
				"                                                  ",;
				"00000001","00000001","00000001","S" } )               
EndIf
If cPaisLoc == "BRA"
	//MV_AF30NDV
	//Se .t e se o motivo da baixa for 23-devolução obriga a digitação do nro da nota, serie e item da not
	aAdd( aSX6, { SPACE(nTamFilial), 'MV_AF30NDV', 'L',;
	              'Obriga a digitação do Nro Nota, Serie e Item quan-',; 
	              'Obriga a digitação do Nro Nota, Serie e Item quan-',; 
	              'Obriga a digitação do Nro Nota, Serie e Item quan-',; 
	              'do  for .T. e o Motivo da baixa for 23 -Devolucao.',; 
	              'do  for .T. e o Motivo da baixa for 23 -Devolucao.',; 
	              'do  for .T. e o Motivo da baixa for 23 -Devolucao.',; 
	              ' Se .F. , não valida essas informacoes.           ',; 
	              ' Se .F. , não valida essas informacoes.           ',; 
	              ' Se .F. , não valida essas informacoes.          ',; 
	              '.F.', '.F.', '.F.', 'S' } )
EndIf
aAdd(aSX6,{	space(nTamFilial),;
				"MV_ATFMDF",;
				"C",;
				"Considera moeda atribuida no parâmetro MV_ATFMOED",;
				"Considera moneda atribuida en el param. MV_ATFMOED",;
				"Considers currency attrib. in parameter MV_ATFMOED",;
				"para geração do registro F120/130(SPED PIS/CONFINS",;
				"para generar el registro F120/130(Sped Pis/Confins)",;
				"to generated record F120/130(SPED PIS/CONFINS",;
				"0=Considera moeda 1.1=Considera moeda do parâmetro",;
				"",; 
				"0=considers currency 1.1= Considers curr of paramet",;
				"0","0","0","S"})

aAdd(aSX6,{	space(nTamFilial),;
				"MV_FLDBSCR",;
				"N",;
				"O campo usado como base de calculo para credito de",;
				"El campo se utiliza como base para el cálculo de ",;
				"The field used as the basis for calculating credit ",;
				"PIS/COFINS sobre ativo. 1=D1_TOTAL, 2=D1_BASIMP6  ",;
				"créditos de PIS / COFINS sobre los activos. ",;
				"PIS / COFINS on assets. 1=D1_TOTAL, 2 = D1_BASIMP6",;
				"",;
				"1=D1_TOTAL , 2 = D1_BASIMP6",; 
				"",;
				"1","1","1","S"})

//MV_ATFCATR
//Habilita o processo de cancelamento de transferência do ativo.
Aadd(aSX6,{SPACE(nTamFilial),'MV_ATFCATR','C','Permite o cancelamento da transferência.','Permite la anulacion de la transferencia.','Allow to cancel transfer. When activated,','Quando ativado, bens gerados por transferencia não','Cuando se activa, bienes generados por','assets generated by transfer cannot be deleted','poderão ser excluídos manualmente. 1=Sim 2=Não','transf. no podran borrarse manualmente. 1=Si 2=No','manually. 1=Yes 2=No','2','2','2','S',"S"})

//MV_ATFLBMC
Aadd(aSX6,{SPACE(nTamFilial),'MV_ATFLBMC','C','0=Nao considera mes cheio para Brasil (Padrao)    ','0=No se consideran meses completos para    ','0=Not considered full months for Brazil(default)','1=Considera mes cheio para Brasil                 ','Brasil (standard) 1=considerados meses completos','1=considered full months for Brazil            ','                                                 ',' para Brasil','','0','0','0','S',"S"})

//MV_ATFVRES
Aadd(aSX6,{SPACE(nTamFilial),'MV_ATFVRES','L','Determina quando método redução de saldos se consi ','Determina cuándo saldos método de reducción','Determines when reduction method balances is   ','dera valor residual (valor original - depreciação ','se considera valor residual (valor original     ','considered residual value (original value -    ','acumulada).                                       ','  - deprec.acumulada).','accum.depreciation).','F','F','F','S',"S"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !MsSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0041) // //"Atualizando Parametros..."
		Else 
			// Altera apenas descrição de parametro
			lSX6	:= .T.
			RecLock("SX6",.F.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))				
					If Alltrim(aEstrut[j]) $ "X6_DESCRIC/X6_DSCSPA/X6_DSCENG/X6_DESC1/X6_DSCSPA1/X6_DSCENG1/X6_DESC2/X6_DSCSPA2/X6_DSCENG2" 
						FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
					EndIf
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0041) // //"Atualizando Parametros..."		
		EndIf
	EndIf
Next i

For i:= 1 To Len(aSX6Alter)
	If !Empty(aSX6Alter[i][2])
		// Não encontrou, então inclui normalmente		
		If !dbSeek(aSX6Alter[i,1]+aSX6Alter[i,2])
			lSX6	:= .T.
			If !(aSX6Alter[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6Alter[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0041) // //"Atualizando Parametros..."
		Else // Encontrou, então procede com a atualizacao
			lSX6	:= .T.
			If !(aSX6Alter[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.F.)
			For j:=1 To Len(aSX6Alter[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0041) // //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

// Bloqueio do parametro de moeda do ativo
If cPaisLoc == "PTG"
	SX6->(dbSetOrder(1))
	If SX6->(dbSeek( SPACE(nTamFilial) + "MV_ATFMOED")) .And. SX6->(FieldPos("X6_VALID")) > 0
		RecLock("SX6",.F.)
			SX6->X6_VALID := "IIF(cPaisLoc == 'PTG',.F.,.T.)"
		MsUnLock()	
	EndIf
	
	If SX6->(dbSeek( SPACE(nTamFilial) + "MV_ATFMTRV")) .And. SX6->(FieldPos("X6_VALID")) > 0
		RecLock("SX6",.F.)
			SX6->X6_VALID 	 := "IIF(cPaisLoc == 'PTG',.F.,.T.)"
			SX6->X6_CONTEUD := "2"
			SX6->X6_CONTSPA := "2"
			SX6->X6_CONTENG := "2"
		MsUnLock()	
	EndIf

EndIf

If SX6->(dbSeek( SPACE(nTamFilial) + "MV_ATFRFIL")) .And. Empty(SX6->X6_CONTEUD) 
	RecLock("SX6",.F.)
		SX6->X6_CONTEUD := ".T."
		SX6->X6_CONTSPA := ".T."
		SX6->X6_CONTENG := ".T."
	MsUnLock()	
EndIf

If SX6->(dbSeek( SPACE(nTamFilial) + "MV_ATFMBNF")) .And. Alltrim(SX6->X6_CONTEUD) == '"01/10"'  
	RecLock("SX6",.F.)
		SX6->X6_CONTEUD := '01/10'
		SX6->X6_CONTSPA := '01/10'
		SX6->X6_CONTENG := '01/10'
	MsUnLock()	
EndIf

If lSX6
	cTexto := STR0042+cAlias+CRLF //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSX7 ³ Autor ³ --------------------  ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7   := {}
Local aSX7Del:= {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSX7	 := .F.

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
EndIf

//Exemplo
//Aadd(aSX7,{"AJ8_PROJPM","001","SPACE(LEN(M->AJ8_EDTPMS))","AJ8_EDTPMS","P","","",0,"","S",""})

Aadd(aSX7,{"NH_VIDA   ","001","100/M->NH_VIDA"							,"NH_TAXA","P","N","",0,"","S",""})
Aadd(aSX7,{"NH_TAXA   ","001","100/M->NH_TAXA"							,"NH_VIDA","P","N","",0,"","S",""})

Aadd(aSX7,{"N1_GRUPO  ","001","A010AtuTxR(SNG->NG_TAXAPAD)"           	,"N1_TAXAPAD","P","S","SNG",1,"xFilial('SNG')+M->N1_GRUPO"  ,"S",""})

Aadd(aSX7,{"N1_TAXAPAD","001","A010AtuTxR(M->N1_TAXAPAD, SNH->NH_TAXA)"	,"N1_TAXAPAD","P","S","SNH",1,"xFilial('SNH')+M->N1_TAXAPAD","S",""})

Aadd(aSX7,{"NG_TAXAPAD","001","SNH->NH_TAXA"                           ,"NG_TXDEPR1","P","S","SNH",1,"xFilial('SNH')+M->NG_TAXAPAD","S",""})
Aadd(aSX7,{"NG_TAXAPAD","002","SNH->NH_TAXA"                           ,"NG_TXDEPR2","P","S","SNH",1,"xFilial('SNH')+M->NG_TAXAPAD","S",""})
Aadd(aSX7,{"NG_TAXAPAD","003","SNH->NH_TAXA"                           ,"NG_TXDEPR3","P","S","SNH",1,"xFilial('SNH')+M->NG_TAXAPAD","S",""})
Aadd(aSX7,{"NG_TAXAPAD","004","SNH->NH_TAXA"                           ,"NG_TXDEPR4","P","S","SNH",1,"xFilial('SNH')+M->NG_TAXAPAD","S",""})
Aadd(aSX7,{"NG_TAXAPAD","005","SNH->NH_TAXA"                           ,"NG_TXDEPR5","P","S","SNH",1,"xFilial('SNH')+M->NG_TAXAPAD","S",""})

AADD(aSX7,{"N1_GRUPO  ","002",'IIF(FindFunction("AtfGatilho"),AtfGatilho("N1_GRUPO",""),"")'			,"N1_CBASE","P","N","",0,"","S",""})
AADD(aSX7,{"NK_CAMPO  ","001",'IIF(FindFunction("AtfGatilho"),AtfGatilho("NK_CAMPO","NK_TITULO"),"")'	,"NK_TITULO","P","N","",0,"","S",""})
AADD(aSX7,{"NK_CAMPO  ","002",'IIF(FindFunction("AtfGatilho"),AtfGatilho("NK_CAMPO","NK_DESCRIC"),"")'	,"NK_DESCRIC","P","N","",0,"","S",""})
AADD(aSX7,{"NK_GRUPO  ","001","SNG->NG_DESCRIC"															,"NK_DGRUPO","P","S","SNG",1,'xFilial("SNG")+M->NK_GRUPO',"S",""})

Aadd(aSX7Del,{"N3_CUSTBEM","001","U_XATF001('N3_CUSTBEM','N3_CCUSTO')","N3_CCUSTO","P","N","",0,"","",""})
Aadd(aSX7Del,{"N3_CUSTBEM","002","U_XATF001('N3_CUSTBEM','N3_CCDESP')","N3_CCDESP","P","N","",0,"","",""})
Aadd(aSX7Del,{"N3_CUSTBEM","003","U_XATF001('N3_CUSTBEM','N3_CCCDEP')","N3_CCCDEP","P","N","",0,"","",""})
Aadd(aSX7Del,{"D1_GRPBENS","001","SNG->NG_CCONTAB","D1_CONTA","P","S","SNG",1,"xFilial('SNG')+GDFIELDGET('D1_GRPBENS',N)","","!EMPTY(GDFIELDGET('D1_GRPBENS',N))"})

If cPaisLoc $ "ARG|BRA|COS"
	Aadd(aSX7,{"N3_TXDEPR1","001","IiF(FindFunction('AF010PERDP'),AF010PERDP(),M->N3_PERDEPR)"                           ,"N3_PERDEPR","P","N","",0,"","S",""})
	Aadd(aSX7,{"N3_PERDEPR","001","IiF(FindFunction('AF010PERDP'),AF010PERDP(),M->N3_TXDEPR1)"                           ,"N3_TXDEPR1","P","N","",0,"","S",""})
EndIf

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
// Inclusao de Gatilhos
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !MsSeek(aSX7[i,1]+aSX7[i,2])
			lSX7 := .T.
			If !(aSX7[i,1]$cAlias)
				cAlias += aSX7[i,1]+"/"
			EndIf
			RecLock("SX7",.T.)
			
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0043) // //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next i

// Exclusao de Gatilhos
For i:= 1 To Len( aSX7Del )
	If !Empty( aSX7Del[i][1] )
		If MsSeek( aSX7Del[i,1] + aSX7Del[i,2] )
			lSX7 := .T.
			If !( aSX7Del[i,1] $ cAlias )
				cAlias += aSX7Del[i,1] + "/"
			EndIf
			RecLock( "SX7" )
			SX7->( dbDelete() )
			dbCommit()
			SX7->( MsUnLock() )
			IncProc(STR0043) // //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next i

If lSX7
	cTexto := STR0045+cAlias+CRLF //'Gatilhos atualizados : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSXA ³ Autor ³ --------------------  ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local aSX3	 := {}
Local nX	 := 0
Local lSXA	 := .F.
Local cAlias := ''
Local cTexto := ""

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf

/*EXEMPLO PARA ALTERAR PASTAS
aSXA:= 	{	{"AF1","3","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
{"AF8","5","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
{"AFF","2","Contratos","Contratos","Contratos","S"}	}
*/

aAdd(aSXA,{"SN1","4","Saúde","Saúde","Saúde","S"})
aAdd(aSXA,{"SN1","5","Imóveis","Imóveis","Imóveis","S"})

//Criação das Pastas no SN1 - Cadastro de Ativo Fixo
aAdd( aSXA, { "SN1", "6", "Localização", "Localizacion", "", "S" } )

//Criação das Pastas no SNM - Documentos de Movimentações
aAdd( aSXA, { "SNM", "1", "Dados do Bem"        ,"Datos del Bien"        , "Asset Data"     , "S" } )
aAdd( aSXA, { "SNM", "2", "Conta Contábil"      , "Conta Contable"       , "Ledger Account" , "S" } )
aAdd( aSXA, { "SNM", "3", "Centro de Custo"     , "Centro de Costo"      , "Cost Center"    , "S" } )
aAdd( aSXA, { "SNM", "4", "Item Contábil"       , "Item Contable"        , "Accounting Item", "S" } )
aAdd( aSXA, { "SNM", "5", "Classe de Valor"     , "Clase de Valor"       , "Value Category" , "S" } )


ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !MsSeek(aSXA[i,1]+aSXA[i,2])
			lSXA := .T.
			
			If !(aSXA[i,1]$cAlias)
				cAlias += aSXA[i,1]+"/"
			EndIf
			
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0044) // //"Atualizando Folder de Cadastro..."
		EndIf
	EndIf
Next i

aSX3 := {}

dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If MsSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

If lSXA
	cTexto := STR0055+cAlias+CRLF //'Atualizado arquivos de folders (SXA).'
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSXB ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aAjSXB := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf
/*EXEMPLO AJUSTE SXB
Aadd(aSXB,{"AJ8","1","01","DB","Consulta Gerencial","Consulta Gerencial","Consulta Gerencial","AJ8"})
Aadd(aSXB,{"AJ8","2","01","03","Codigo+Entidade Superior","Codigo+Entidade Superior","Codigo+Entidade Superior",""})
Aadd(aSXB,{"AJ8","4","01","01","Codigo","Codigo","Codigo","AJ8_CODPLA"})
Aadd(aSXB,{"AJ8","4","01","02","Codigo da Entidade","Codigo da Entidade","Codigo da Entidade","AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","5","","","","","","AJ8->AJ8_CONTAG"})
Aadd(aSXB,{"AJ8","6","01","01","","","","PmsAJ8F3()"})
*/
/*
ou assim quando for para ajustar somente um campo
aAdd(aAjSXB, {"AL1","4","01","03",{"XB_CONTEM", "AL1_DESCRI"}})
*/

Aadd(aSXB,{"X5GEGF","1","01","RE","Item do bem","Item do bem","Item do bem","SX5"})
Aadd(aSXB,{"X5GEGF","2","01","01",""           ,""           ,""           ,"ConPad1(,,,IIf(empty(M->N1_TPCUSTD),'GF','GE'),,,.F.)"})
Aadd(aSXB,{"X5GEGF","5","01",""  ,""           ,""           ,""           ,"SX5->X5_CHAVE"})

aAdd(aSXB,{"SNH   ","1","01","DB" ,"Taxas regulamentadas" ,"Tasas Reguladas"      ,"Regulated Taxes"      ,"SNH"                                   } )
aAdd(aSXB,{"SNH   ","2","01","01" ,"Codigo da Taxa"       ,"Codigo de la Tasa"    ,"Tax Code"             ,""                                      } )
aAdd(aSXB,{"SNH   ","4","01","01" ,"Codigo da Taxa"       ,"Codigo de la Tasa"    ,"Tax Code"             ,"NH_CODIGO"                             } )
aAdd(aSXB,{"SNH   ","4","01","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"NH_DESCRI"                             } )
aAdd(aSXB,{"SNH   ","5","01",""   ,""                     ,""                     ,""                     ,"SNH->NH_CODIGO"                        } )

//
// Consulta SN101
//
aAdd( aSXB, {'SN101','1','01','DB','Bens de/em terceiros','Bens de/em terceiros','Bens de/em terceiros','SN1'} )
aAdd( aSXB, {'SN101','2','01','01','Cod. do Bem + Item','Bien + Item','Goods Code + Item',''} )
aAdd( aSXB, {'SN101','4','01','01','Descr. Sint.','Descr. Sint.','Synth.Descr.','N1_DESCRIC'} )
aAdd( aSXB, {'SN101','4','01','02','Cod. do Bem','Bien','Goods Code','SN1->N1_DESCRIC'} )
aAdd( aSXB, {'SN101','4','01','03','Item','Item','Item','N1_ITEM'} )
aAdd( aSXB, {'SN101','5','01','','','','','SN1->N1_CBASE'} )
aAdd( aSXB, {'SN101','5','02','','','','','SN1->N1_ITEM'} )
aAdd( aSXB, {'SN101','6','01','','','','','ALLTRIM(SN1->N1_TPCTRAT) == "1" .Or. Empty(SN1->N1_TPCTRAT)'} )

//
// Consulta SNQ
//
aAdd( aSXB, {'SNQ','1','01','DB','Pesquisa Simulacao','Pesquisa Simulacao','Pesquisa Simulacao','SNQ'} )
aAdd( aSXB, {'SNQ','2','01','01','Codigo+revisao','Codigo+revisao','Codigo+revisao',''} )
aAdd( aSXB, {'SNQ','2','02','02','Processado+codigo+re','Processado+codigo+re','Processado+codigo+re',''} )
aAdd( aSXB, {'SNQ','4','01','01','Codigo','Codigo','Codigo','NQ_CODIGO'} )
aAdd( aSXB, {'SNQ','4','01','02','Revisao','Revisao','Revisao','NQ_REVISAO'} )
aAdd( aSXB, {'SNQ','4','02','01','Processado','Processado','Processado','NQ_STATUS'} )
aAdd( aSXB, {'SNQ','4','02','02','Codigo','Codigo','Codigo','NQ_CODIGO'} )
aAdd( aSXB, {'SNQ','4','02','03','Revisao','Revisao','Revisao','NQ_REVISAO'} )
aAdd( aSXB, {'SNQ','5','01','','','','','SNQ->NQ_CODIGO'} )
aAdd( aSXB, {'SNQ','5','02','','','','','SNQ->NQ_REVISAO'} )

//
// Consulta SN0
//
aAdd(aSXB,{'SN010','1','01','DB'	,'Tabela Genérica','Tabela Genérica'	,'Tabela Genérica'	,'SN0'				  		} )
aAdd(aSXB,{'SN010','2','01','01'	,'Tabela + Chave'	,'Tabela + Chave'		,'Tabela + Chave'		,''					  		} )
aAdd(aSXB,{'SN010','3','01','01'	,'Cadastra Novo'	,'Incluye Nuevo'		,'Add New'				,'01'					  		} )
aAdd(aSXB,{'SN010','4','01','01'	,'Tabela'			,'Tabela'				,'Tabela'				,'N0_TABELA'		  		} )
aAdd(aSXB,{'SN010','4','01','02'	,'Chave'				,'Chave'					,'Chave'					,'N0_CHAVE'			  		} )
aAdd(aSXB,{'SN010','4','01','03'	,'Descrição'		,'Descrição'			,'Descrição'			,'N0_DESC01'		  		} )
aAdd(aSXB,{'SN010','5','01',''	,''					,''						,''						,'SN0->N0_CHAVE'			} )
aAdd(aSXB,{'SN010','6','01',''	,''					,''						,''						,'SN0->N0_TABELA ="10"'	} )

aAdd(aSXB,{'SN0','1','01','DB','Tabela Genérica', 'Tabela Genérica', 'Tabela Genérica', 'SN0' } )
aAdd(aSXB,{'SN0','2','01','01','Tabela + Chave',  'Tabela + Chave',  'Tabela + Chave',   ''   } )
aAdd(aSXB,{'SN0','3','01','01','Cadastra Novo',   'Incluye Nuevo',   'Add New',          '01' } )
aAdd(aSXB,{'SN0','4','01','01','Tabela',          'Tabela',          'Tabela', 	         'N0_TABELA' } )
aAdd(aSXB,{'SN0','4','01','02','Chave',           'Chave',           'Chave',            'N0_CHAVE'  } )
aAdd(aSXB,{'SN0','4','01','03','Descrição',       'Descrição',       'Descrição',        'N0_DESC01' } )
aAdd(aSXB,{'SN0','5','01','','','','','SN0->N0_CHAVE' } )
aAdd(aSXB,{'SN0','6','01','','','','','SN0->N0_TABELA ="10"' } )

//Tipo de Reavaliação
aAdd(aSXB,{'SN030','1','01','DB','Tabela Genérica', 'Tabela Genérica', 'Tabela Genérica', 'SN0' } )
aAdd(aSXB,{'SN030','2','01','01','Tabela + Chave',  'Tabela + Chave',  'Tabela + Chave',   ''   } )
aAdd(aSXB,{'SN030','4','01','01','Tabela',          'Tabela',          'Tabela', 	       'N0_TABELA' } )
aAdd(aSXB,{'SN030','4','01','02','Chave',           'Chave',           'Chave',            'N0_CHAVE'  } )
aAdd(aSXB,{'SN030','4','01','03','Descrição',       'Descrição',       'Descrição',        'N0_DESC01' } )
aAdd(aSXB,{'SN030','5','01','','','','','SN0->N0_CHAVE' } )
aAdd(aSXB,{'SN030','6','01','','','','','SN0->N0_TABELA == "30"' } )
//
// Consulta ATFSX3
//
aAdd( aSXB, {'ATFSX3','1','01',	'RE','Campos Cad. de Ativo','Campos Arch. Activo','','SX3'} )
aAdd( aSXB, {'ATFSX3','2','01',	'01','','','','ATFF3SX3(' + DUPLAS + 'X3_ARQUIVO$' + SIMPLES + 'SN1#SN3' + SIMPLES + '' + DUPLAS + ')'} )
aAdd( aSXB, {'ATFSX3','5','01','','','','','ATFSX3->X3_CAMPO'} )

// Consulta SNG
//
aAdd( aSXB, {'SNG','1','01','DB','Grupos de bens','Grupos del bien','Asset Groups','SNG'} )
aAdd( aSXB, {'SNG','2','01','01','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'SNG','4','01','01','Grupo','Grupo','Group','SNG->NG_GRUPO'} )
aAdd( aSXB, {'SNG','4','01','02','Descrição','Descripcion','Description','SNG->NG_DESCRIC'} )
aAdd( aSXB, {'SNG','5','01','','','','','SNG->NG_GRUPO'} )

//Criação de consulta padrão SNL - Cadastro de Locais
aAdd( aSXB, { "SNL", "1", "01", "DB", "Cadastro de Locais", "Archivo de Locales", "Places Registration", "SNL"             } )
aAdd( aSXB, { "SNL", "2", "01", "01", "Código"            , "Código"            , "Code"               , ""                } )
aAdd( aSXB, { "SNL", "4", "01", "01", "Código"            , "Código"            , "Code"               , "SNL->NL_CODIGO"  } )
aAdd( aSXB, { "SNL", "4", "01", "02", "Descrição"         , "Descripcion"       , "Description"        , "SNL->NL_DESCRIC" } )
aAdd( aSXB, { "SNL", "5", "01", "", "", "", "", "SNL->NL_CODIGO" } )

//Criação de consulta padrão SN1 - Cadastro de Ativo
aAdd( aSXB, { "SB1ATF", "1", "01", "DB", "Cadastro de Produtos", "", "", "SB1" } )
aAdd( aSXB, { "SB1ATF", "2", "01", "01", "Código", "", "", "" } )
aAdd( aSXB, { "SB1ATF", "4", "01", "01", "Código", "", "", "SB1->B1_COD" } )
aAdd( aSXB, { "SB1ATF", "4", "01", "02", "Descrição", "", "", "SB1->B1_DESC" } )
aAdd( aSXB, { "SB1ATF", "5", "01", "", "", "", "", "SB1->B1_COD" } )

aAdd(aSXB,{'SN011','1','01','DB','Tabela Genérica', 'Tabela Genérica', 'Tabela Genérica', 'SN0' } )
aAdd(aSXB,{'SN011','2','01','01','Tabela + Chave',  'Tabela + Chave',  'Tabela + Chave',   ''   } )
aAdd(aSXB,{'SN011','3','01','01','Cadastra Novo',   'Incluye Nuevo',   'Add New',          '01' } )
aAdd(aSXB,{'SN011','4','01','01','Tabela',          'Tabela',          'Tabela', 	         'N0_TABELA' } )
aAdd(aSXB,{'SN011','4','01','02','Chave',           'Chave',           'Chave',            'N0_CHAVE'  } )
aAdd(aSXB,{'SN011','4','01','03','Descrição',       'Descrição',       'Descrição',        'N0_DESC01' } )
aAdd(aSXB,{'SN011','5','01','','','','','SN0->N0_CHAVE' } )
aAdd(aSXB,{'SN011','6','01','','','','','SN0->N0_TABELA ="11"' } )

aAdd(aSXB,{'SN012','1','01','DB','Tabela Genérica', 'Tabela Genérica', 'Tabela Genérica', 'SN0' } )
aAdd(aSXB,{'SN012','2','01','01','Tabela + Chave',  'Tabela + Chave',  'Tabela + Chave',   ''   } )
aAdd(aSXB,{'SN012','3','01','01','Cadastra Novo',   'Incluye Nuevo',   'Add New',          '01' } )
aAdd(aSXB,{'SN012','4','01','01','Tabela',          'Tabela',          'Tabela', 	         'N0_TABELA' } )
aAdd(aSXB,{'SN012','4','01','02','Chave',           'Chave',           'Chave',            'N0_CHAVE'  } )
aAdd(aSXB,{'SN012','4','01','03','Descrição',       'Descrição',       'Descrição',        'N0_DESC01' } )
aAdd(aSXB,{'SN012','5','01','','','','','SN0->N0_CHAVE' } )
aAdd(aSXB,{'SN012','6','01','','','','','SN0->N0_TABELA ="12"' } )

//Criacao de consulta SNI 
aAdd( aSXB, {'SNI','1','01','DB',"Simul Vlr Recuravel", "Simul Vlr Recuperable", "Simul of Rec. Vl",'SNI'} )
aAdd( aSXB, {'SNI','2','01','01',"Processo","Proceso","Process",''} )
aAdd( aSXB, {'SNI','4','01','01',"Processo","Proceso","Process",'SNI->NI_PROC'} )
aAdd( aSXB, {'SNI','4','01','02',"Data Emis.","Fecha Emis.",	"Issue Date	",'SNI->NI_DTEMIS'} )
aAdd( aSXB, {'SNI','4','01','03',"Data do IOA",	"Fch de IOA",	"IOA Date",'SNI->NI_DTIOA'} )
aAdd( aSXB, {'SNI','5','01','','','','','SNI->NI_PROC'} )

If cPaisLoc $ "ARG|BRA|COS"
	//
	// Consulta SN005
	//
	aAdd( aSXB, {'SN005','1','01','DB','Tabela Generica "05"','Tabla Generica "05"','Gen.Table "05"','SN0'		} )
	aAdd( aSXB, {'SN005','2','01','01','Tabela + Chave'		 ,'Tabla + Clave'	   ,'Table + Key'	,''			} )
	aAdd( aSXB, {'SN005','4','01','01','Tabela'				 ,'Tabla'		 	   ,'Table'		  	,'N0_TABELA'} )
	aAdd( aSXB, {'SN005','4','01','02','Chave'				 ,'Clave'		 	   ,'Key'		   	,'N0_CHAVE'	} )
	aAdd( aSXB, {'SN005','4','01','03','Descric M1'			 ,'Descrip M1'		   ,'M1 Desc.'	  	,'N0_DESC01'} )
	aAdd( aSXB, {'SN005','5','01','','','','','SN0->N0_CHAVE'} )
	aAdd( aSXB, {'SN005','6','01','','','','',"SN0->N0_TABELA == '05'"} )
	
	//
	// Consulta SN006
	//
	aAdd( aSXB, {'SN006','1','01','DB','Tabela Generica','Tabla Generica','Gen.Table'  ,'SN0'		} )
	aAdd( aSXB, {'SN006','2','01','01','Tabela + Chave'	,'Tabla + Clave' ,'Table + Key',''			} )
	aAdd( aSXB, {'SN006','4','01','01','Tabela'			,'Tabla'		 ,'Table'	   ,'N0_TABELA'	} )
	aAdd( aSXB, {'SN006','4','01','02','Chave'			,'Clave'		 ,'Key'		   ,'N0_CHAVE'	} )
	aAdd( aSXB, {'SN006','4','01','03','Descric M1'		,'Descrip M1'	 ,'M1 Desc.'   ,'N0_DESC01'	} )
	aAdd( aSXB, {'SN006','5','01','','','','','SN0->N0_CHAVE'} )
	aAdd( aSXB, {'SN006','6','01','','','','',"SN0->N0_TABELA  == '06'"} )
	
	//
	// Consulta SN010
	//
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'1'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'DB'																	, ; //XB_COLUNA
		'Tabela Genérica'														, ; //XB_DESCRI
		'Tabela Genérica'														, ; //XB_DESCSPA
		'Tabela Genérica'														, ; //XB_DESCENG
		'SN0'																	} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'2'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Tabela + Chave'														, ; //XB_DESCRI
		'Tabela + Chave'														, ; //XB_DESCSPA
		'Tabela + Chave'														, ; //XB_DESCENG
		''																		} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'3'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Cadastra Novo'															, ; //XB_DESCRI
		'Incluye Nuevo'															, ; //XB_DESCSPA
		'Add New'																, ; //XB_DESCENG
		'01'																	} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Tabela'																, ; //XB_DESCRI
		'Tabela'																, ; //XB_DESCSPA
		'Tabela'																, ; //XB_DESCENG
		'N0_TABELA'																} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'02'																	, ; //XB_COLUNA
		'Chave'																	, ; //XB_DESCRI
		'Chave'																	, ; //XB_DESCSPA
		'Chave'																	, ; //XB_DESCENG
		'N0_CHAVE'																} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'03'																	, ; //XB_COLUNA
		'Descrição'																, ; //XB_DESCRI
		'Descrição'																, ; //XB_DESCSPA
		'Descrição'																, ; //XB_DESCENG
		'N0_DESC01'																} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'5'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		''																		, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'SN0->N0_CHAVE'															} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'SN010'																	, ; //XB_ALIAS
		'6'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		''																		, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'SN0->N0_TABELA ="10"'													} ) //XB_CONTEM
Endif

//Criacao de consulta SNI 
aAdd( aSXB, {'FNY','1','01','DB',"Processos Ajuste Soc", "Processos Ajuste Soc", "Processos Ajuste Soc",'FNY'} )
aAdd( aSXB, {'FNY','2','01','01',"Processo","Proceso","Process",''} )
aAdd( aSXB, {'FNY','4','01','01',"Processo","Proceso","Process",'FNY_PROCID'} )
aAdd( aSXB, {'FNY','4','01','02',"Descricao","Descricao",	"Descricao",'FNY_DESC'} )
aAdd( aSXB, {'FNY','5','01','','','','','FNY->FNY_PROCID'} )

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !MsSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf
			
			RecLock("SXB",.T.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0046) // //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aAjSXB)
	If !Empty(aAjSXB[i][1])
		If MsSeek(PadR(aAjSXB[i,1], Len(SXB->XB_ALIAS))+aAjSXB[i,2]+aAjSXB[i,3]+aAjSXB[i,4])
			If Upper(AllTrim(FieldGet(FieldPos(aAjSXB[i,5,1])))) # Upper(AllTrim(aAjSXB[i,5,2]))
				lSXB := .T.
				If !(aAjSXB[i,1]$cAlias)
					cAlias += aAjSXB[i,1]+"/"
				EndIf
				RecLock("SXB",.F.)
				If !Empty(FieldName(FieldPos(aAjSXB[i,5,1])))
					FieldPut(FieldPos(aAjSXB[i,5,1]),aAjSXB[i,5,2])
				EndIf
				dbCommit()
				MsUnLock()
				IncProc(STR0046) // //"Atualizando Consultas Padroes..."
			EndIf
		EndIf
	EndIf
Next i

If lSXB
	cTexto := STR0047+cAlias+CRLF //'Consultas Padroes Atualizadas : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSXD ³ Autor ³ --------------------- ³ Data ³ 18/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXD                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSXD()
Local aSXD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXD   := .F.

aEstrut:= { "XD_TIPO","XD_FUNCAO","XD_PERGUNT","XD_ORDBRZ","XD_ORDSPA","XD_ORDENG",;
			"XD_PROPRI","XD_TITBRZ","XD_TITSPA","XD_TITENG","XD_DESCBRZ","XD_DESCSPA",;
			"XD_DESCENG"}
			
AADD(aSXD,{"P","CTBAATF","CTBATF","","","",;
		   "S",;
		   "Contabilização Off-Line dos movtos. Ativo",;
		   "Contabilidad Off-Line movtos. del Activo",;
		   "Transactions Asset Off-line Account",;
		   "Este programa tem como objetivo efetuar a contabilizacao off-line das movimentações do módulo Ativo Fixo",;
		   "Este programa tiene como objetivo efectuar la contabilidad off-line de los movimientos del módulo Activo Fijo",;
		   "The aim of this program is to account off-line the Fixed Asset module transactions"})

AADD(aSXD,{"P","ATFA370","AFA370","","","",;
		   "S",;
		   "Contabilização Off-Line da deprec. do Ativo",;
		   "Contabilidad Off-Line deprec. del Activo",;
		   "Depreciation Asset Off-line Account",;
		   "Este programa tem como objetivo efetuar a contabilizacao off-line das depreciações do módulo Ativo Fixo",;
		   "Este programa tiene como objetivo efectuar la contabilidad off-line de las depreciaciones del módulo Activo Fijo",;
		   "The aim of this program is to account off-line the Fixed Asset module depreciations"})		   

ProcRegua(Len(aSXD))

dbSelectArea("SXD")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXD)
	If !Empty(aSXD[i][1])
		If !MsSeek(Padr(aSXD[i,2], Len(SXD->XD_FUNCAO)))
			lSXD := .T.
			If !(aSXD[i,2]$cAlias)
				cAlias += aSXD[i,2]+"/"
			EndIf
			
			RecLock("SXD",.T.)
			
			For j:=1 To Len(aSXD[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXD[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0058)//"Atualizando configuracao do Scheduler."
		EndIf
	EndIf
Next i

If lSXD
	cTexto := STR0059+cAlias+CRLF //"Configuracoes do Schedule atualizadas: "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFOpenSM0³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza abertura do SIGAMAT.EMP de forma exclusiva         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFOpenSM0()

Local nLoop := 0
Local lOpen := .F.

For nLoop := 1 To 20
	dbUseArea(.T., , "SIGAMAT.EMP", "SM0", .T., .F.)
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen
	Aviso( STR0001, STR0050 , {STR0051}, 2)		//"Atencao!"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva!"###"Finalizar"
EndIf

Return lOpen


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
	
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
    	nOrdem := aOrdem[nPosOrdem][2]
    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ATFAtuHlp ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da atualizacao dos helps de campos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuHlp()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adicionar aqui as tabelas atualizadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias	:= "SN3 / SNX / "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// INICIO RELATORIO ATFR050 - ATR050

aHelpPor :=	{	"Indica se devem ser considerados todos os",;
				" bens, independente de haver saldo a     ",;
				"depreciar, ou somente os bens com saldo  ",;
				"a depreciar."}                           
				
aHelpEng :=	{	"Indica se devem ser considerados todos os",;
				" bens, independente de haver saldo a     ",;
				"depreciar, ou somente os bens com saldo  ",;
				"a depreciar."}

aHelpEsp :=	{	"Indica se devem ser considerados todos os",;
				" bens, independente de haver saldo a     ",;
				"depreciar, ou somente os bens com saldo  ",;
				"a depreciar."}

PutSX1Help("P.ATR05008.",aHelpPor,aHelpEng,aHelpEsp)
// TERMINO RELATORIO ATFR050 - ATR050

// INICIO RELATORIO ATFR325 - AFR325

aHelpPor :=	{"Informe o código base inicial."}                           
aHelpEng :=	{"Enter the initial base code."}
aHelpEsp :=	{"Informe el código base inicial."}

PutSX1Help("P.AFR32501",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o código base final."}                           
aHelpEng :=	{"Enter the final base code."}
aHelpEsp :=	{"Informe el código base final."}

PutSX1Help("P.AFR32502",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Insira o item inicial."}                           
aHelpEng :=	{"Enter the initial item."}
aHelpEsp :=	{"Ingrese el item inicial."}

PutSX1Help("P.AFR32503",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Insira o item final."}                           
aHelpEng :=	{"Enter the final item."}
aHelpEsp :=	{"Ingrese el item final."}

PutSX1Help("P.AFR32504",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o grupo inicial."}                           
aHelpEng :=	{"Enter the initial group."}
aHelpEsp :=	{"Informe el grupo inicial."}

PutSX1Help("P.AFR32505",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o grupo final."}                           
aHelpEng :=	{"Enter the final group."}
aHelpEsp :=	{"Informe el grupo final."}

PutSX1Help("P.AFR32506",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o fornecedor inicial."}                           
aHelpEng :=	{"Enter the initial supplier."}
aHelpEsp :=	{"Informe el proveedor inicial."}

PutSX1Help("P.AFR32507",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o fornecedor final."}                           
aHelpEng :=	{"Enter the final supplier."}
aHelpEsp :=	{"Informe el proveedor final."}

PutSX1Help("P.AFR32508",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a data de aquisição inicial."}                           
aHelpEng :=	{"Enter the initial purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición"," inicial."}

PutSX1Help("P.AFR32509",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a data de aquisição final."}                           
aHelpEng :=	{"Enter the final purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición final."}

PutSX1Help("P.AFR32510",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Selecione sim se deseja selecionar as",;
				" filiais. Selecione não para não"," selecionar as filiais."}                           
aHelpEng :=	{"Select Yes to select the branches."}
aHelpEsp :=	{"Seleccione sí si desea seleccionar las",;
				" sucursales.Seleccione no para no"," seleccionar las sucursales"}

PutSX1Help("P.AFR32514",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a folha inicial."}                           
aHelpEng :=	{"Enter the initial sheet."}
aHelpEsp :=	{"Informe la planilla inicial."}

PutSX1Help("P.AFR32515",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a folha final."}                           
aHelpEng :=	{"Enter the final sheet."}
aHelpEsp :=	{"Informe la planilla final."}

PutSX1Help("P.AFR32516",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a página ao reiniciar."}                           
aHelpEng :=	{"Enter the page upon restart."}
aHelpEsp :=	{"Informe la página al reiniciar."}

PutSX1Help("P.AFR32517",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Selecione sim para selecionar as",;
				" moedas. Selecione não para não"," selecionar as moedas."}                           
aHelpEng :=	{"Choose Yes to select the currencies."}
aHelpEsp :=	{"Seleccione sí para seleccionar las",;
				" monedas. Seleccione no para no"," seleccionar las monedas."}

PutSX1Help("P.AFR32518",aHelpPor,aHelpEng,aHelpEsp)

// TERMINO RELATORIO ATFR325 - AFR325

// INICIO RELATORIO ATFR326 - AFR326

aHelpPor :=	{"Informe o código base inicial."}                           
aHelpEng :=	{"Enter the initial base code."}
aHelpEsp :=	{"Informe el código base inicial."}

PutSX1Help("P.AFR32601",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o código base final."}                           
aHelpEng :=	{"Enter the final base code."}
aHelpEsp :=	{"Informe el código base final."}

PutSX1Help("P.AFR32602",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Insira o item inicial."}                           
aHelpEng :=	{"Enter the initial item."}
aHelpEsp :=	{"Ingrese el item inicial."}

PutSX1Help("P.AFR32603",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Insira o item final."}                           
aHelpEng :=	{"Enter the final item."}
aHelpEsp :=	{"Ingrese el item final."}

PutSX1Help("P.AFR32604",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o grupo inicial."}                           
aHelpEng :=	{"Enter the initial group."}
aHelpEsp :=	{"Informe el grupo inicial."}

PutSX1Help("P.AFR32605",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o grupo final."}                           
aHelpEng :=	{"Enter the final group."}
aHelpEsp :=	{"Informe el grupo final."}

PutSX1Help("P.AFR32606",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o cliente inicial."}                           
aHelpEng :=	{"Enter the initial customer."}
aHelpEsp :=	{"Informe el cliente inicial."}

PutSX1Help("P.AFR32607",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe o cliente final."}                           
aHelpEng :=	{"Enter the final customer."}
aHelpEsp :=	{"Informe el cliente final."}

PutSX1Help("P.AFR32608",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a data de aquisição inicial."}                           
aHelpEng :=	{"Enter the initial purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición"," inicial."}

PutSX1Help("P.AFR32609",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a data de aquisição final."}                           
aHelpEng :=	{"Enter the final purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición final."}

PutSX1Help("P.AFR32610",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a situação do bem."}                           
aHelpEng :=	{"Informe a situação do bem."}
aHelpEsp :=	{"Informe a situação do bem."}

PutSX1Help("P.AFR32611",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe se deseja a posição do bem"," na data de referencia ou atual."}                           
aHelpEng :=	{"Informe se deseja a posição do bem"," na data de referencia ou atual."}
aHelpEsp :=	{"Informe se deseja a posição do bem"," na data de referencia ou atual."}

PutSX1Help("P.AFR32612",aHelpPor,aHelpEng,aHelpEsp)


aHelpPor :=	{"Informe se deseja mostrar todos os",;
				" períodos de vigencia ou apenas"," o ativo."}                           
aHelpEng :=	{"Informe se deseja mostrar todos os",;
				" períodos de vigencia ou apenas"," o ativo."}
aHelpEsp :=	{"Informe se deseja mostrar todos os",;
				" períodos de vigencia ou apenas"," o ativo."}

PutSX1Help("P.AFR32613",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Selecione sim se deseja selecionar as",;
				" filiais. Selecione não para não"," selecionar as filiais."}                           
aHelpEng :=	{"Select Yes to select the branches."}
aHelpEsp :=	{"Seleccione sí si desea seleccionar las",;
				" sucursales.Seleccione no para no"," seleccionar las sucursales"}

PutSX1Help("P.AFR32614",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a folha inicial."}                           
aHelpEng :=	{"Enter the initial sheet."}
aHelpEsp :=	{"Informe la planilla inicial."}

PutSX1Help("P.AFR32615",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a folha final."}                           
aHelpEng :=	{"Enter the final sheet."}
aHelpEsp :=	{"Informe la planilla final."}

PutSX1Help("P.AFR32616",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a página ao reiniciar."}                           
aHelpEng :=	{"Enter the page upon restart."}
aHelpEsp :=	{"Informe la página al reiniciar."}

PutSX1Help("P.AFR32617",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Selecione sim para selecionar as",;
				" moedas. Selecione não para não"," selecionar as moedas."}                           
aHelpEng :=	{"Choose Yes to select the currencies."}
aHelpEsp :=	{"Seleccione sí para seleccionar las",;
				" monedas. Seleccione no para no"," seleccionar las monedas."}

PutSX1Help("P.AFR32618",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Data de referencia da posição"," valorizada."}                           
aHelpEng :=	{"Data de referencia da posição"," valorizada."}
aHelpEsp :=	{"Data de referencia da posição"," valorizada."}

PutSX1Help("P.AFR32619",aHelpPor,aHelpEng,aHelpEsp)

// TERMINO RELATORIO ATFR325 - AFR325

// INICIO RELATORIO ATFR110 - ATR110

aHelpPor := {	"Selecione neste parâmetro a opção 'Sim'",;
				"para que o sistema considere as filiais",;
				"a serem informadas nos parâmetros",;
				"seguintes, ou selecione 'Não' em caso",;
				"contrário."}

aHelpEng := {	"Selecione neste parâmetro a opção 'Sim'",;
				"para que o sistema considere as filiais",;
				"a serem informadas nos parâmetros",;
				"seguintes, ou selecione 'Não' em caso",;
				"contrário."}
 
aHelpEsp := {	"Selecione neste parâmetro a opção 'Sim'",;
				"para que o sistema considere as filiais",;
				"a serem informadas nos parâmetros",;
				"seguintes, ou selecione 'Não' em caso",;
				"contrário."} 

PutSX1Help("P.ATR11009.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor := {	"Informe o código inicial do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

aHelpEng := {	"Informe o código inicial do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

aHelpEsp := {	"Informe o código inicial do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

PutSX1Help("P.ATR11010.",aHelpPor,aHelpEng,aHelpEsp)


aHelpPor := {	"Informe o código final do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

aHelpEng := {	"Informe o código final do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

aHelpEsp := {	"Informe o código final do intervalo de",;
				"filiais da empresa a serem consideradas",;
				"pelo sistema, quando o parâmetro anterior",;
				"'Considera Filiais Abaixo?' estiver 'Sim'"}

PutSX1Help("P.ATR11011.",aHelpPor,aHelpEng,aHelpEsp)

// TERMINO RELATORIO ATFR110 - ATR110 

// INICIO ROTINA ATFA250 - AFA250  

//				"123456789012345678901234567890123456789012345"
aHelpPor := {	"Indica se a descricao estendida dos bens",;
				"originais deverá ser obrigatoriamente   ",;
				"atribuida aos novos bens que serão gerados",;
				"ou se a mesma será desconsiderada, devendo",;
				"o usuario tratar manualmente a descricao."}

aHelpEng  := {	"Indica se a descricao estendida dos bens",;
				"originais deverá ser obrigatoriamente   ",;
				"atribuida aos novos bens que serão gerados",;
				"ou se a mesma será desconsiderada, devendo",;
				"o usuario tratar manualmente a descricao."}

aHelpEsp  := {	"Indica se a descricao estendida dos bens",;
				"originais deverá ser obrigatoriamente   ",;
				"atribuida aos novos bens que serão gerados",;
				"ou se a mesma será desconsiderada, devendo",;
				"o usuario tratar manualmente a descricao."}

PutSX1Help("P.AFA25005.",aHelpPor,aHelpEng,aHelpEsp)


// TERMINO ROTINA ATFA250 - AFA250 

// HELP DE CAMPO DA TABELA SN3

aHelpPor  := {  "O Item considera Rateio?","1 = Sim","2 = Nao"}              
aHelpEsp  := {	"¿El Item considera Prorrateo?","1 = Si","2 = No"}
aHelpEng  := {	"Item considers Apportionment?","1 = Yes","2 = No"}

PutSX1Help("PN3_RATEIO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {  "Tipo Saldo"}              
aHelpEng  := {	"Tipo Saldo"}
aHelpEsp  := {	"Balance Type"}

PutSX1Help("PN3_TPSALDO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {  "Criterio de Depreciacao"}              
aHelpEsp  := {	"Criterio de Depreciacion"}
aHelpEng  := {	"Depreciation Criterion"}

PutSX1Help("PN3_CRIDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {  "Calendario de criterio de depreciacao"}              
aHelpEsp  := {	"Calendario de criterio de depreciacion"}
aHelpEng  := {	"Depreciation criterion calendar"}
PutSX1Help("PN3_CALDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o tipo de saldo a ser ","considerado. O tipo de saldo 0 - Orçado ",;
				"não pode ser utilizado nessa operação."}
aHelpEng  := {	"Enter balance type to be considered. ","The 0 - Estimated type cannot be used in",;
				 "this operation."}
aHelpEsp  := {	"Informe el tipo de saldo que se ","considerara. El tipo de saldo 0 - ",;
				"Presupuestado no puede utilizarse en ","esta operacion."}

PutHelp("PN3_TPSALDO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Critério de depreciação. ","Os tipos 03 e 04 não podem ser ",;
				"utilizados para o Tipo de Ativo 01 = ","Depreciação Fiscal e habilitam o campo ","Cal. Criterio."}
aHelpEng  := {	"Enter Depreciation Criterion. Types 03 ","and 04 cannot be used for Asset Type 01",;
					" = Fiscal Depreciation and enable the "," Cal. Criterion field."}
aHelpEsp  := {	"Informe el Criterio de depreciacion. ","Los tipos 03 y 04 nã pueden utilizarse ",;
				"para el Tipo de Activo 01 = Depreciacion"," Fiscal y habilitan el campo Cal. ","Criterio."}

PutHelp("PN3_CRIDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o calendario do critério de ","depreciação. Para cadastrar novos ",;
				"calendários, vá em Atualizações/","Cadastros/Dados Aux Atf. e cadastre o ","calendário na tabela 06."}
aHelpEng  := {	"Enter the schedule of depreciation ","criterion. To register new schedules, go",;
				" to Updates/Registers/Data Aux Atf. and ","register schedule on table 06."}
aHelpEsp  := {	"Informe el calendario del criterio de ","depreciaion. Para registrar nuevos ",;
				"calendarios, vaya a Actualizaciones/","Archivos/Datos Aux Atf. y registre el ","calendario en la tabla 06."}

PutHelp("PN3_CALDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{"Tipo de Ativo."," Os tipos disponíveis","estão relacionados na ","tabela genéria G1. ","Para visualizar verifique ","a consulta padrão."}  
aHelpEsp :=	{"Tipo de activo."," Los tipos disponibles"," se listan en la"," tabla generica G1."," Para visualizarlos, ","verifique la consulta ","estandar."}
aHelpEng :=	{"Asset Type. The"," available types are ","listed in generic ","table G1. To view,"," check the standard ","search."}  

PutHelp("PN3_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)   


// TERMINO DO HELP DE CAMPO DA TABELA SN3

// Help de Campo da Tabela FNG

aHelpPor  := {	"Informa a Filial de sistema "}
aHelpEng  := {	"Enter System Branch."}
aHelpEsp  := {	"Informa la Sucursal del sistema."}

PutHelp("PFNG_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o codigo do grupo de bens."}
aHelpEng  := {	"Enter code of asset group."}
aHelpEsp  := {	"Informe el codigo del grupo de bienes."}   

PutHelp("PFNG_GRUPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o tipo do ativo para o grupo." }
aHelpEng  := {	"Enter the asset type to group."}
aHelpEsp  := {	"Informe el tipo del activo para el grupo."}

PutHelp("PFNG_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Histórico do Valor a ser ","cadastrado."}
aHelpEng  := {	"Enter the Value History to be registered."}
aHelpEsp  := {	"Informe el Historial del Valor que se ","registrara."}

PutHelp("PFNG_HISTOR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o tipo de saldo a ser ","considerado. O tipo de saldo 0 - Orçado ",;
				"não pode ser utilizado nessa operação."}
aHelpEng  := {	"Enter balance type to be considered. ","The 0 - Estimated type cannot be used in",;
				 "this operation."}
aHelpEsp  := {	"Informe el tipo de saldo que se ","considerara. El tipo de saldo 0 - ",;
				"Presupuestado no puede utilizarse en ","esta operacion."}

PutHelp("PFNG_TPSALD",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o tipo de Depreciação."}
aHelpEng  := {	"Enter Depreciation type."}
aHelpEsp  := {	"Informe el tipo de Depreciacion."}

PutHelp("PFNG_TPDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a Taxa Anual de Depreciacao na ","Moeda 1."}
aHelpEng  := {	"Enter the Annual Depreciation Rate in ","Currency 1."}
aHelpEsp  := {	"Informe la Tasa Anual de Depreciacion en"," la Moneda 1."}

PutHelp("PFNG_TXDEP1",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a Taxa Anual de Depreciacao na ","Moeda 2."}
aHelpEng  := {	"Enter the Annual Depreciation Rate in ","Currency 2."}
aHelpEsp  := {	"Informe la Tasa Anual de Depreciacion en"," la Moneda 2."}

PutHelp("PFNG_TXDEP2",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a Taxa Anual de Depreciacao na ","Moeda 3."}
aHelpEng  := {	"Enter the Annual Depreciation Rate in ","Currency 3."}
aHelpEsp  := {	"Informe la Tasa Anual de Depreciacion en"," la Moneda 3."}

PutHelp("PFNG_TXDEP3",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a Taxa Anual de Depreciacao na ","Moeda 4."}
aHelpEng  := {	"Enter the Annual Depreciation Rate in ","Currency 4."}
aHelpEsp  := {	"Informe la Tasa Anual de Depreciacion en"," la Moneda 4."}

PutHelp("PFNG_TXDEP4",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a Taxa Anual de Depreciacao na ","Moeda 5."}
aHelpEng  := {	"Enter the Annual Depreciation Rate in ","Currency 5."}
aHelpEsp  := {	"Informe la Tasa Anual de Depreciacion en"," la Moneda 5."}

PutHelp("PFNG_TXDEP5",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Critério de depreciação. ","Os tipos 03 e 04 não podem ser ",;
				"utilizados para o Tipo de Ativo 01 = ","Depreciação Fiscal e habilitam o campo ","Cal. Criterio."}
aHelpEng  := {	"Enter Depreciation Criterion. Types 03 ","and 04 cannot be used for Asset Type 01",;
					" = Fiscal Depreciation and enable the "," Cal. Criterion field."}
aHelpEsp  := {	"Informe el Criterio de depreciacion. ","Los tipos 03 y 04 nã pueden utilizarse ",;
				"para el Tipo de Activo 01 = Depreciacion"," Fiscal y habilitan el campo Cal. ","Criterio."}

PutHelp("PFNG_CRIDEP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o calendario do critério de ","depreciação. Para cadastrar novos ",;
				"calendários, vá em Atualizações/","Cadastros/Dados Aux Atf. e cadastre o ","calendário na tabela 06."}
aHelpEng  := {	"Enter the schedule of depreciation ","criterion. To register new schedules, go",;
				" to Updates/Registers/Data Aux Atf. and ","register schedule on table 06."}
aHelpEsp  := {	"Informe el calendario del criterio de ","depreciaion. Para registrar nuevos ",;
				"calendarios, vaya a Actualizaciones/","Archivos/Datos Aux Atf. y registre el ","calendario en la tabla 06."}

PutHelp("PFNG_CALDEP",aHelpPor,aHelpEng,aHelpEsp,.T.)

// TERMINO DO HELP DE CAMPO DA TABELA FNG

// HELP DE CAMPO DA TABELA SNG

aHelpPor  := {	"Informe o tipo de saldo a ser ","considerado. O tipo de saldo 0 - Orçado ",;
				"não pode ser utilizado nessa operação."}
aHelpEng  := {	"Enter balance type to be considered. ","The 0 - Estimated type cannot be used in",;
				 "this operation."}
aHelpEsp  := {	"Informe el tipo de saldo que se ","considerara. El tipo de saldo 0 - ",;
				"Presupuestado no puede utilizarse en ","esta operacion."}

PutHelp("PNG_TPSALDO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o tipo de Depreciação."}
aHelpEng  := {	"Enter Depreciation type."}
aHelpEsp  := {	"Informe el tipo de Depreciacion."}

PutHelp("PNG_TPDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Critério de depreciação. ","Os tipos 03 e 04 habilitam o campo Cal. ","Criterio."}
aHelpEng  := {	"Enter Depreciation Criterion. Types 03 ","and 04 enable the Cal. Criterion field."}
aHelpEsp  := {	"Informe el Criterio de depreciacion. Los","tipos 03 y 04 habilitan el campo Cal. ","Criterio."}

PutHelp("PNG_CRIDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o calendario do critério de ","depreciação. Para cadastrar novos ",;
				"calendários, vá em Atualizações/","Cadastros/Dados Aux Atf. e cadastre o ","calendário na tabela 06."}
aHelpEng  := {	"Enter the schedule of depreciation ","criterion. To register new schedules, go",;
				" to Updates/Registers/Data Aux Atf. and ","register schedule on table 06."}
aHelpEsp  := {	"Informe el calendario del criterio de ","depreciaion. Para registrar nuevos ",;
				"calendarios, vaya a Actualizaciones/","Archivos/Datos Aux Atf. y registre el ","calendario en la tabla 06."}
PutHelp("PNG_CALDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Neste campo deverá ser ","indicada qual  a taxa "," de  depreciaçáo  anual ","do Bem  na Moeda 1."}
aHelpEsp  := {  "En este campo se debe ","indicar cuál es latasa ","de depreciación anual del ","Bien en  la Moneda 1."}
aHelpEng  := {  "In this field you must"," indicate the Asset's annual"," depreciation rate ","in currency 1."        }
PutHelp("PNG_TXDEPR1",aHelpPor,aHelpEng,aHelpEsp,.T.)   

aHelpPor  := {	"Neste campo deverá ser ","indicada qual  a taxa "," de  depreciaçáo  anual ","do Bem  na Moeda 2."}
aHelpEsp  := {  "En este campo se debe ","indicar cuál es latasa ","de depreciación anual del ","Bien en  la Moneda 2."}
aHelpEng  := {  "In this field you must"," indicate the Asset's annual"," depreciation rate ","in currency 2."        }
PutHelp("PNG_TXDEPR2",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Neste campo deverá ser ","indicada qual  a taxa "," de  depreciaçáo  anual ","do Bem  na Moeda 3."}
aHelpEsp  := {  "En este campo se debe ","indicar cuál es latasa ","de depreciación anual del ","Bien en  la Moneda 3."}
aHelpEng  := {  "In this field you must"," indicate the Asset's annual"," depreciation rate ","in currency 3."        }
PutHelp("PNG_TXDEPR3",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Neste campo deverá ser ","indicada qual  a taxa "," de  depreciaçáo  anual ","do Bem  na Moeda 4."}
aHelpEsp  := {  "En este campo se debe ","indicar cuál es latasa ","de depreciación anual del ","Bien en  la Moneda 4."}
aHelpEng  := {  "In this field you must"," indicate the Asset's annual"," depreciation rate ","in currency 4."        }
PutHelp("PNG_TXDEPR4",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Neste campo deverá ser ","indicada qual  a taxa "," de  depreciaçáo  anual ","do Bem  na Moeda 5."}
aHelpEsp  := {  "En este campo se debe ","indicar cuál es latasa ","de depreciación anual del ","Bien en  la Moneda 5."}
aHelpEng  := {  "In this field you must"," indicate the Asset's annual"," depreciation rate ","in currency 5."        }
PutHelp("PNG_TXDEPR5",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o grupo ","este item pertence."}
aHelpEsp  := {  "Informe el grupo ","al que pertenece este item."}
aHelpEng  := {  "Enter the group ","this item belongs to."}
PutHelp("PN1_GRUPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

// TERMINO DO HELP DE CAMPO DA TABELA SNG

// HELP DE CAMPO DA TABELA SNO

aHelpPor  := {	"Filial do Sistema."}
aHelpEng  := {	"System Branch."}
aHelpEsp  := {	"Sucursal del Sistema."}

PutHelp("PNO_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código do bem de terceiro."}
aHelpEng  := {	"Enter code of third party's asset."}
aHelpEsp  := {	"Informe el codigo del bien de tercero"}  

PutHelp("PNO_CODIGO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código base do bem."}
aHelpEng  := {	"Enter asset base code."}               
aHelpEsp  := {	"Informe el codigo base del bien."}

PutHelp("PNO_CBASE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Numero do item."}
aHelpEng  := {	"Item Number."}
aHelpEsp  := {	"Numero del item."}

PutHelp("PNO_ITEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Código do Fornecedor."}
aHelpEng  := {	"Enter Supplier Code."}
aHelpEsp  := {	"Informe el Codigo del Provedor."}

PutHelp("PNO_FORNEC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código da loja."}
aHelpEng  := {"Enter store code."}
aHelpEsp  := {"Informe el codigo de la tienda."}

PutHelp("PNO_LOJA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {"Informe o tipo de cessão."}
aHelpEng  := {	"Enter assignment type."}
aHelpEsp  := {	"Informe el tipo de cesion."}

PutHelp("PNO_TIPCES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a sequencia de vigencia do bem."}
aHelpEng  := {	"Enter asset validity sequence."}
aHelpEsp  := {	"Informe la secuencia de vigencia del"," bien."}

PutHelp("PNO_SEQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Status do bem."}
aHelpEng  := {	"Enter Asset Status."}
aHelpEsp  := {	"Informe el Estatus del Bien."}

PutHelp("PNO_STATUS",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o inicio da vigencia."}
aHelpEng  := {	"Enter validity start."}
aHelpEsp  := {	"Informe el inicio de la vigencia."}

PutHelp("PNO_VIGINI",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o fim da vigencia."}
aHelpEng  := {"Enter validity end."}
aHelpEsp  := {	"Informe el fin de la vigencia."}

PutHelp("PNO_VIGFIM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o nome do contato do detentor"," do bem."}
aHelpEng  := {	"Enter the contact name of asset owner."}
aHelpEsp  := {	"Informe el nombre de contacto del"," detentor del bien."}

PutHelp("PNO_CONTATO",aHelpPor,aHelpEng,aHelpEsp,.T.)

// TERMINO DOS HELPS DE CAMPO DA TABELA SNO

// HELP DE CAMPO DA TABELA SNP

aHelpPor  := {	"Informe a filial do Sistema."}
aHelpEng  := {	"Enter System Branch."}
aHelpEsp  := {	"Informe la sucursal del Sistema."}

PutHelp("PNP_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código do bem."}
aHelpEng  := {	"Enter asset code."}
aHelpEsp  := {	"Informe el codigo del bien."}

PutHelp("PNP_CODIGO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código base do bem."}
aHelpEng  := {	"Enter asset base code."}
aHelpEsp  := {	"Informe el codigo base del bien."}

PutHelp("PNP_CBASE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o numero do item."}
aHelpEng  := {	"Enter item number."}
aHelpEsp  := {	"Informe el numero del item."}

PutHelp("PNP_ITEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código do cliente."}
aHelpEng  := {	"Enter Customer Code."}
aHelpEsp  := {	"Informe el codigo del cliente."}

PutHelp("PNP_FORNEC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o código da loja."}
aHelpEng  := {"Enter store code."}
aHelpEsp  := {"Informe el codigo de la tienda."}

PutHelp("PNP_LOJA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {"Informe o tipo de cessão do bem."}
aHelpEng  := {	"Enter asset assignment type."}
aHelpEsp  := {	"Informe el tipo de cesion del bien."}

PutHelp("PNP_TIPCES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a sequencia de vigencia do bem."}
aHelpEng  := {	"Enter asset validity sequence."}
aHelpEsp  := {	"Informe la secuencia de vigencia del"," bien."}

PutHelp("PNP_SEQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o Status do bem."}
aHelpEng  := {	"Enter Asset Status."}
aHelpEsp  := {	"Informe el Estatus del Bien."}

PutHelp("PNP_STATUS",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a data inicial da vigencia. "}
aHelpEng  := {	"Enter validity start."}
aHelpEsp  := {	"Informe el inicio de la vigencia."}

PutHelp("PNP_VIGINI",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe a data final da vigencia.  "}
aHelpEng  := {"Enter validity end."}
aHelpEsp  := {	"Informe el fin de la vigencia."}

PutHelp("PNP_VIGFIM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := {	"Informe o nome do contato detentor do bem."}
aHelpEng  := {	"Enter the contact name."}
aHelpEsp  := {	"Informe el nombre de contacto."}

PutHelp("PNP_CONTATO",aHelpPor,aHelpEng,aHelpEsp,.T.)

// TERMINO DOS HELPS DE CAMPO DA TABELA SNP

// HELP DE CAMPO DA TABELA SNX

aHelpPor  := {	"Informe a filial de Sistema."}
aHelpEsp  := {	"Informe la Sucursal del Sistema."}
aHelpEng  := {	"Enter system branch."}

PutHelp("PNX_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

// TERMINO DO HELP DE CAMPO DA TABELA SNX

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar o codigo de referencia da taxa de",;
				"depreciacao"}
aHelpEng :=	{	"Enter the depreciation tax reference code"}
aHelpEsp :=	{	"Informar el codigo de referencia de la tasa",;
				"de depreciacion"}
PutHelp("PNH_CODIGO",aHelpPor,aHelpEng,aHelpEsp,.T.)

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar a descricao dos bens que",;
				"utilizarao a taxa de depreciacao",;
				"informada neste cadastro"}
aHelpEng :=	{	"Enter the description of the assets which",;
				"will use the depreciation tax informed in",;
				"this file"}
aHelpEsp :=	{	"Informar la descripcion de los bienes que",;
				"van utilizar la tasa de depreciacion",;
				"informada en este archivo"}
PutHelp("PNH_DESCRI",aHelpPor,aHelpEng,aHelpEsp,.T.)

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar a taxa de depreciacao que sera",;
				"utilizada"}
aHelpEng :=	{	"Enter the depreciation tax which will be used" }
aHelpEsp :=	{	"Informar la tasa de depreciacion que se",;
				"utilizara"}
PutHelp("PNH_TAXA",aHelpPor,aHelpEng,aHelpEsp,.T.)

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar o prazo de vida util em anos"}
aHelpEng :=	{	"Enter the shelf life in years"}
aHelpEsp :=	{	"Informar el periodo de vida util en anos"}
PutHelp("PNH_VIDA",aHelpPor,aHelpEng,aHelpEsp,.T.)

cAlias += "SNH/"

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar o codigo do cadastro de taxas",;
				"regulamentadas"}
aHelpEng :=	{	"Enter the regulated tax code"}
aHelpEsp :=	{	"Informar el codigo del archivo de tasas",;
				"reguladas"}
PutHelp("PN1_TAXAPAD",aHelpPor,aHelpEng,aHelpEsp,.T.)

cAlias += "SN1/"

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{"Informar se o bem é próprio, de",;
				"terceiros ou em poder de terceiros."}
aHelpEng :=	{	"Enter asset controle type."}
aHelpEsp :=	{	"Informe el tipo de control de activo."}
PutHelp("PN1_TPCTRAT",aHelpPor,aHelpEng,aHelpEsp,.T.)

cAlias += "SN1/"

//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{	"Informar o codigo do cadastro de taxas",;
				"regulamentadas"}
aHelpEng :=	{	"Enter the regulated tax code"}
aHelpEsp :=	{	"Informar el codigo del archivo de tasas",;
				"reguladas"}
PutHelp("PNG_TAXAPAD",aHelpPor,aHelpEng,aHelpEsp,.T.)

cAlias += "SNG/"


aHelpPor :=	{	"Opcao incompativel com o parametro",;
				"MV_TIPDEPR" }
aHelpEng :=	{	"Incompatible option for parameter",;
				"MV_TIPDEPR" }
aHelpEsp :=	{	"Opcion incompatible para el parametro",;
				"MV_TIPDEPR" }
PutHelp("PAF030WRMNU",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Por favor, solicite alteracao para",;
				"ATFA035 no menu" }
aHelpEng :=	{	"Please request to change your menu to",;
				"ATFA035"}
aHelpEsp :=	{	"Por favor, solicite cambiar para ATFA035",;
				"en el menu" }
PutHelp("SAF030WRMNU",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"Opcao incompativel com o parametro",;
				"MV_TIPDEPR" }
aHelpEng :=	{	"Incompatible option for parameter",;
				"MV_TIPDEPR" }
aHelpEsp :=	{	"Opcion incompatible para el parametro",;
				"MV_TIPDEPR" }
PutHelp("PAF035WRMNU",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Por favor, solicite alteracao para",;
				"ATFA030 no menu" }
aHelpEng :=	{	"Please request to change your menu to",;
				"ATFA030"}
aHelpEsp :=	{	"Por favor, solicite cambiar para ATFA030",;
				"en el menu" }
PutHelp("SAF035WRMNU",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"Parametros MV_CALCDEP e MV_TIPDEPR",;
				"estao incompativeis"}
aHelpEng :=	{	"Parameters MV_CALCDEP and MV_TIPDEPR",;
				"are incompatibles"}
aHelpEsp :=	{	"Parametros MV_CALCDEP y MV_TIPDEPR",;
				"estan inconpatibles"}
PutHelp("PATFWRTDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Solicite alteracao dos parametros",;
				"MV_CALCDEP e MV_TIPDEPR:",;
				"MV_TIPDEPR=0, 1 ou 2 MV_CALCDEP=0",;
				"MV_TIPDEPR=3, 4 ou 5 MV_CALCDEP=1"}
aHelpEng :=	{	"Request to change the parameters",;
				"MV_CALCDEP and MV_TIPDEPR:",;
				"MV_TIPDEPR=0, 1 or 2 MV_CALCDEP=0",;
				"MV_TIPDEPR=3, 4 or 5 MV_CALCDEP=1"}
aHelpEsp :=	{	"Solicite cambiar los parametros",;
				"MV_CALCDEP e MV_TIPDEPR:",;
				"MV_TIPDEPR=0, 1 o 2 MV_CALCDEP=0",;
				"MV_TIPDEPR=3, 4 o 5 MV_CALCDEP=1"}
PutHelp("SATFWRTDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"Parametro MV_CALCDEP incompativel",;
				"com os calculos que ja foram",;
				"efetuados anteriormente"}
aHelpEng :=	{	"Parameter MV_CALCDEP incompatible",;
				"with the calculations that have",;
				"been done previously"}
aHelpEsp :=	{	"Parametro MV_CALCDEP incompatible",;
				"con los calculos que se han echo",;
				"anteriormente"}
PutHelp("PATFHIBRER0",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Solicite alteracao do parametro",;
				"MV_CALCDEP para 1 (Anual) ou",;
				"desfaca todos os calculos",;
				"feitos anteriormente" }
aHelpEng :=	{	"Request to change the parameter",;
				"MV_CALCDEP to 1 (Yearly) or",;
				"undo all the calculations that",;
				"have been done previosly"}
aHelpEsp :=	{	"Solicite cambiar el parametro",;
				"MV_CALCDEP para 1 (Anual) o",;
				"deshaz todos los calculos",;
				"hechos anteriormente"}
PutHelp("SATFHIBRER0",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"Parametro MV_CALCDEP incompativel",;
				"com os calculos que ja foram",;
				"efetuados anteriormente"}
aHelpEng :=	{	"Parameter MV_CALCDEP incompatible",;
				"with the calculations that have",;
				"been done previously"}
aHelpEsp :=	{	"Parametro MV_CALCDEP incompatible",;
				"con los calculos que se han echo",;
				"anteriormente"}
PutHelp("PATFHIBRER1",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Solicite alteracao do parametro",;
				"MV_CALCDEP para 0 (Mensal) ou",;
				"desfaca todos os calculos",;
				"feitos anteriormente" }
aHelpEng :=	{	"Request to change the parameter",;
				"MV_CALCDEP to 0 (Monthly) or",;
				"undo all the calculations that",;
				"have been done previosly"}
aHelpEsp :=	{	"Solicite cambiar el parametro",;
				"MV_CALCDEP para 0 (Mensal) o",;
				"deshaz todos los calculos",;
				"hechos anteriormente"}
PutHelp("SATFHIBRER1",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"A data da baixa deve ocorrer no ano",;
				"posterior ao ultimo calculo anual e",;
				"deve ser posterior a ultima baixa",;
				"processada.",;
				"Nao aceita baixa em anos futuros"}
aHelpEng :=	{	"The writing-off date must take place in",;
				"the year that follows the last anual",;
				"calculation and must be posterior to the",;
				"last processed writing-off. It doesn't",;
				"accept writing-off in future years"}
aHelpEsp :=	{	"La fecha de la baja debe ocurrir en el",;
				"ano siguiente al ultimo calculo anual",;
				"y debe ser posterior a la ultima baja",;
				"procesada.",;
				"No acepta baja en anos futuros"}
PutHelp("PAFDTBAIXA2",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Informe uma data que esteja",;
				"no ano imediatamente posterior",;
				"ao ultimo calculo" }
aHelpEng :=	{	"Inform a date in the year",;
				"that immediately follows",;
				"the last calculation"}
aHelpEsp :=	{	"Informe una fecha que este'",;
				"en el ano inmediatamente",;
				"posterior al ultimo calculo"}
PutHelp("SAFDTBAIXA2",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{	"A data base do sistema deve coincidir",;
				"com o ultimo dia do ano imediatamente",;
				"posterior a data do ultimo calculo",;
				"efetuado. Ultimo calculo efetuado em:"}
aHelpEng :=	{	"The system date must coincide with the",;
				"last day of the year immediately after",;
				"the date of last calculation made.",;
				"Last calculation made on:"}
aHelpEsp :=	{	"La fecha base del sistema debe coincidir",;
				"con el ultimo dia del ano inmediatamente",;
				"posterior a la fecha del ultimo calculo",;
				"efectuado. Ultimo calculo efectuado en:"}
PutHelp("P050DTDEPRA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Alterar a data base para o ultimo",;
				"dia do ano imediatamente posterior",;
				"ao ultimo calculo" }
aHelpEng :=	{	"Change the base date to the last day",;
				"of the year immediately following",;
				"the last calculation"}
aHelpEsp :=	{	"Modifique la fecha base para el ultimo",;
				"dia del ano inmediatamente posterior",;
				"al ultimo calculo"}
PutHelp("S050DTDEPRA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aSIZE( aHelpPor, 0)
aSIZE( aHelpEsp, 0)
aSIZE( aHelpEng, 0)

AAdd(aHelpPor, 'Não utilize o recurso de baixas propor')
AAdd(aHelpPor, 'cionais. Alguns países (Portugal,) nao') 
AAdd(aHelpPor, 'contemplam nas regras do seu Ativo.   ')

AAdd(aHelpEsp, 'No utilice la función de la proporción')
AAdd(aHelpEsp, 'baja. Algunos países (Portugal,) no in') 
AAdd(aHelpEsp, 'cluye los detalles de sus activos.    ')

AAdd(aHelpEng, 'Do not use the feature of low proportion')
AAdd(aHelpEng, 'Some countries (Portugal,)  does not  in') 
AAdd(aHelpEng, 'clude the details of its active.        ')

PutHelp("PAF030M01", aHelpPor, aHelpEng, aHelpEsp, .T.)


aSIZE( aHelpPor, 0)
aSIZE( aHelpEsp, 0)
aSIZE( aHelpEng, 0)

AAdd(aHelpPor, 'Taxa Fiscal maior que a taxa do grupo')
AAdd(aHelpEsp, 'Tasa de Impuesto mayor tasa de grupo ')
AAdd(aHelpEng, 'Tax Rate largest group rate          ')

PutHelp("PAFXATUM01", aHelpPor, aHelpEng, aHelpEsp, .T.)

aSIZE( aHelpPor, 0)
aSIZE( aHelpEsp, 0)
aSIZE( aHelpEng, 0)

AAdd(aHelpPor, 'Taxa Fiscal diferente da taxa do grupo')
AAdd(aHelpEsp, 'Tasa Fiscal diferente para la tasa de ')
AAdd(aHelpEsp, 'grupo                                 ')
AAdd(aHelpEng, 'Different tax rate for group rate     ')

PutHelp("PAFXATUM02", aHelpPor, aHelpEng, aHelpEsp, .T.)

aSIZE( aHelpPor, 0)
aSIZE( aHelpEsp, 0)
aSIZE( aHelpEng, 0)

AAdd(aHelpPor, 'Taxa Fiscal diferente da taxa da moeda')
AAdd(aHelpPor, 'contabil                              ')

AAdd(aHelpEsp, 'Tasa de impuesto diferente de la')
AAdd(aHelpEsp, 'contabilidad en moneda          ')

AAdd(aHelpEng, 'Tax rate different from the tax currency')
AAdd(aHelpEng, 'accounting                              ')

PutHelp("PAFXATUM03", aHelpPor, aHelpEng, aHelpEsp, .T.)


aSIZE( aHelpPor, 0)
aSIZE( aHelpEsp, 0)
aSIZE( aHelpEng, 0)

// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AAdd(aHelpPor, 'Não deve reverter ativo com depreciação.')
AAdd(aHelpPor, 'Verifique o movimento (ocorr="06") ou se')
AAdd(aHelpPor, 'houver depreciação acumulada.           ')

AAdd(aHelpEsp, 'Não deve reverter ativo com depreciação.')
AAdd(aHelpEsp, 'Verifique o movimento (ocorr="06") ou se')
AAdd(aHelpEsp, 'houver depreciação acumulada.           ')

AAdd(aHelpEng, 'Não deve reverter ativo com depreciação.')
AAdd(aHelpEng, 'Verifique o movimento (ocorr="06") ou se')
AAdd(aHelpEng, 'houver depreciação acumulada.           ')

PutHelp("PAF010DEL", aHelpPor, aHelpEng, aHelpEsp, .T.)

// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Tempo de depreciacao em anos"}
aHelpEng :=	{"Time depreciation in years"}
aHelpEsp :=	{"El tiempo de amortización en años"}
PutHelp("N1_PRZDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("NG_PRZDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Valor Maximo Depreciacao"}
aHelpEng :=	{"Maximum value of depreciation"}
aHelpEsp :=	{"Valor maximo de amortizacion"}
PutHelp("PNG_VMXDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Valor Maximo Depreciacao"}
aHelpEng :=	{"Valor Maximo Depreciacao"}
aHelpEsp :=	{"Valor Maximo Depreciacao"}
PutHelp("PN3_VMXDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Coeficiente s/Tx Depreciacao"}
aHelpEng :=	{"Coeficiente s/Tx Depreciacao"}
aHelpEsp :=	{"Coeficiente s/Tx Depreciacao"}
PutHelp("PNG_COEFICI",aHelpPor,aHelpEng,aHelpEsp,.T.)
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Conta contabil da Tx Perdida"}
aHelpEng :=	{"Conta contabil da Tx Perdida"}
aHelpEsp :=	{"Conta contabil da Tx Perdida"}
PutHelp("PNG_CTXPERD",aHelpPor,aHelpEng,aHelpEsp,.T.)
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Código da filial."}
aHelpEng :=	{"Code of Branch"}
aHelpEsp :=	{"Código de la sucursal."}
PutHelp( "NZ_FILIAL",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Alias da tabela origem dos dados."}
aHelpEng :=	{"Alias table data source"}
aHelpEsp :=	{"Tabla de alias de origen de datos."}
PutHelp( "NZ_TABORI",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Registro na tabela origem dos dados."}
aHelpEng :=	{"Record in the data source."}
aHelpEsp :=	{"Registro en el origen de datos."}
PutHelp( "NZ_RECORI",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Chave para a origem de dados."}
aHelpEng :=	{"Key to the data source."}
aHelpEsp :=	{"La clave del origen de datos."}
PutHelp( "NZ_CHVORI",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Registro na tabela destino dos dados."}
aHelpEng :=	{"Record in the destination of the data."}
aHelpEsp :=	{"Registro en el destino de los datos."}
PutHelp( "NZ_RECDES",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Chave para a origem de dados."}
aHelpEng :=	{"Key to the data source."}
aHelpEsp :=	{"La clave del origen de datos."}
PutHelp( "NZ_CHVDES",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Grupo de bens que este item pertence."}
aHelpEng :=	{"Enter the group this item belongs to."}
aHelpEsp :=	{"Informe el grupo que pertenece el item."}
PutHelp( "D1_GRPBENS",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Nr Meses p/créd do PIS s/aquisição"}
aHelpEng :=	{"Number of months for tax credit"}
aHelpEsp :=	{"Número de meses para crédito fiscal"}
PutHelp( "YD_MESCPIS",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Créd de PIS na aquisição de imobilizado"}
aHelpEng :=	{"Tax credit on acquisition: fixed assets"}
aHelpEsp :=	{"Crédito fiscal sobre la adquisición"}
PutHelp( "N1_APRPIS",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aHelpPor :=	{"Créd de COFINS na aquis de imobilizado"}
aHelpEng :=	{"Tax credit on acquisition: fixed assets"}
aHelpEsp :=	{"Crédito fiscal sobre la adquisición"}
PutHelp( "N1_APRCOF",aHelpPor, aHelpEng, aHelpEsp, .T. )
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

PutHelp("PN1_PRZDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PNG_PRZDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Filial do Sistema "}
aHelpEsp :=	{	"Sucursal del Sistema "}
aHelpEng :=	{	"System Branch"}
PutHelp("PNJ_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Processo"}
aHelpEsp :=	{	"Proceso"}
aHelpEng :=	{	"Process"}
PutHelp("PNJ_PROC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Item Processo"}
aHelpEsp :=	{	"Item Proceso"}
aHelpEng :=	{	"Process Item"}
PutHelp("PNJ_ITEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Codigo do Bem"}
aHelpEsp :=	{	"Codigo del Bien"}
aHelpEng :=	{	"Asset Code"}
PutHelp("PNJ_BEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Item do Bem"}
aHelpEsp :=	{	"Item del Bien"}
aHelpEng :=	{	"Asset Item"}
PutHelp("PNJ_ITBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Tipo do Bem"}
aHelpEsp :=	{	"Tipo del Bien"}
aHelpEng :=	{	"Asset Type"}
PutHelp("PNJ_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Valor Recuperavel"}
aHelpEsp :=	{	"Valor Recuperable"}
aHelpEng :=	{	"Recoverable Value"}
PutHelp("PNJ_VLREC01",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Taxa do Valor Recuperavel"}
aHelpEsp :=	{	"Tasa Valor Recuperable"}
aHelpEng :=	{	"Recoverable Value Rate"}
PutHelp("PNJ_VLTAX01",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Deprec acum do Valor Rec"}
aHelpEsp :=	{	"Deprec acum do Valor Rec"}
aHelpEng :=	{	"Deprec acum do Recuperable"," Value "}
PutHelp("PNJ_VLACM01",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Valor previsto de Venda"}
aHelpEng :=	{	"Estimated value of Sale"}
aHelpEsp :=	{	"Valor estimado de Venta"}
PutHelp("PNJ_VLVEN01",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Valor Contabil Atual"}
aHelpEng :=	{	"Current Value Accounting"}
aHelpEsp :=	{	"Valor en Libros Actual"}
PutHelp("PNJ_VLORI01",aHelpPor,aHelpEng,aHelpEsp,.T.)  

aHelpPor :=	{	"Tipo de Saldos dos valores"," da ficha de ativo a serem"," informados os valores dos bens."}
aHelpEng :=	{	"Tipo de Saldos de los valores"," de la ficha del activo donde"," se informaran los valores de los bienes."}
aHelpEsp :=	{	"Type of Balances os valires"," of asset form whose asset values ","are indicated."}
PutHelp("PNJ_TPSALDO",aHelpPor,aHelpEng,aHelpEsp,.T.)    

aHelpPor :=	{	"Valor de Aquisição"}
aHelpEsp :=	{	"Valor de adquisicion"}
aHelpEng :=	{	"Acquisition value"}
PutHelp("PN1_VLAQUIS",aHelpPor,aHelpEng,aHelpEsp,.T.)


//SIE
aHlpPor := {}
aAdd( aHlpPor, 'Neste campo deve ser digitado o indice' )
aAdd( aHlpPor, ' correspondente a reavaliacao' )
aAdd( aHlpPor, '  de itens ja baixados no mes.' )
aHlpEng := {}
aAdd( aHlpEng, 'This field must be entered corresponding' )
aAdd( aHlpEng, 'corresponding to the index revaluation' )
aAdd( aHlpEng, 'of items low in the month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'En este campo se debe escribir en el índice' )
aAdd( aHlpSpa, ' correspondiente la revaluación' )
aAdd( aHlpSpa, '  de productos de bajo en el mes.' )
PutHelp( "PIE_INDBAIX", aHlpPor, aHlpEng, aHlpSpa, .T. )


cTexto := "Atualizados os helps de campos das tabelas: "+cAlias+CRLF

aHelpPor :=	{	"Informe a qualificação do Bem" }
aHelpEng :=	{	"Informe a qualificação do Bem" }
aHelpEsp :=	{	"Informe a qualificação do Bem" }

PutHelp("PN1_QUALIFI",aHelpPor,aHelpEng,aHelpEsp,.T.)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help de rotinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			"1234567890123456789012345678901234567890
aHelpPor:={	"Campo inválido.",;
			"Apenas campos usados podem ser",;
			"configurados, desde que não seja um",;
			"campo obrigatório"}
aHelpSpa:={	"Campo inválido.",;
			"Apenas campos usados podem ser",;
			"configurados, desde que não seja um",;
			"campo obrigatório"}
aHelpEng:={	"Campo inválido.",;
			"Apenas campos usados podem ser",;
			"configurados, desde que não seja um",;
			"campo obrigatório"}
PutHelp("PATFINVCPO",aHelpPor,aHelpEng,aHelpSpa,.t.)

//			"1234567890123456789012345678901234567890
aHelpPor:={	"Informe um campo que não seja",;
			"obrigatório e esteja em uso no sistema."}
aHelpSpa:={	"Informe um campo que não seja",;
			"obrigatório e esteja em uso no sistema."}
aHelpEng:={	"Informe um campo que não seja",;
			"obrigatório e esteja em uso no sistema."}
PutHelp("SATFINVCPO",aHelpPor,aHelpEng,aHelpSpa,.t.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help de rotinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Tamanho maximo de 40 caracteres por linha
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Texto Help ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor :=	{ '',;
				  'Campo não preenchido',;
				  'Foi utilizado um grupo no qual existem ',;
				  'campos obrigatórios que não foram ',;
				  'informados' }					
aHelpSpa :=	{ '',;
				  'Campo não preenchido',;
				  'Foi utilizado um grupo no qual existem ',;
				  'campos obrigatório que não foram ',;
				  'informados' }					
aHelpEng :=	{ '',;
				  'Campo não preenchido',;
				  'Foi utilizado um grupo no qual existem ',;
				  'campos obrigatório que não foram ',;
				  'informados' }
				  
PutHelp("PATFCPOOBG",aHelpPor,aHelpEng,aHelpSpa,.t.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Texto Solucao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor :=	{	"Preencha o campo informado " } 
aHelpSpa :=	{	"Rellene el campo que se informo." }
aHelpEng :=	{	"Preencha o campo informado " }

PutHelp("SATFCPOOBG",aHelpPor,aHelpEng,aHelpSpa,.t.)

//Transferencia de bens entre filiais
ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//				"123456789012345678901234567890123456789012345"
aHelpPor :=	{"Este bem esta bloqueado, nao pode ser",;
			"transferido."}
aHelpEng :=	{"Este bem esta bloqueado, nao pode ser",;
			"transferido."}
aHelpEsp :=	{"Este bien esta bloqueado, no se puede",;
			 "transferir."}
PutHelp("PA060BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Tipo de depreciação do bem."}
aHelpEsp :=	{	"Tipo de depreciacion del Bien."}
aHelpEng :=	{	"Asset depreciation type."}
PutHelp("PN3_TPDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)



aHelpPor :=	{	"Define o período de depreciação", "do bem dado pela vida útil, a", "qual pode ser em anos ou meses", "em função do parâmetro", "MV_CALCDEP, onde:", " 0 - meses", " 1- anos"}
aHelpEsp :=	{	"Define el periodo de depreciacion", "del bien dado por la vida util,", "que puede ser en anos o meses", "en funcion del parametro", "MV_CALCDEP, donde:", " 0 - meses", " 1- anos"}
aHelpEng :=	{	"Defines depreciation period of", "assets given by the useful life,", "which can be years or months", "according to parameter", "MV_CALCDEP, where:", " 0 - months", " 1- years"}
PutHelp("PN3_PERDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Define o valor de salvamento", "quando é utilizado o método", "de redução de saldos"}
aHelpEsp :=	{	"Define el valor de salvamento", "cuando se utiliza el metodo", "de reduccion de saldos"}
aHelpEng :=	{	"Enter saving value when", "balance reduction method", "is adopted"}
PutHelp("PN3_VLSALV1",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Produção mensal do bem."}
aHelpEsp :=	{	"Produccion mensual del bien."}
aHelpEng :=	{	"Asset monthly production."}
PutHelp("PN3_PRODMES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Produção anual do bem."}
aHelpEsp :=	{	"Produccion anual del bien."}
aHelpEng :=	{	"Asset annual production."}
PutHelp("PN3_PRODANO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Informe a quantidade produzida."}
aHelpEsp :=	{	"Informe a quantidade produzida."}
aHelpEng :=	{	"Informe a quantidade produzida."}
PutHelp("PN4_QUANTPR",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Ampliacao
ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "123456789012345678901234567890123456789012345"
aHelpPor :=	{"Este bem esta bloqueado, nao pode sofrer",;
			"ampliacao."}
aHelpEng :=	{"Este bem esta bloqueado, nao pode sofrer",;
			 "ampliacao."}
aHelpEsp :=	{"Este bien esta bloqueado, no puede",;
			 "sufrir ampliacion."}
PutHelp("PAF150BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Depreciacao Acelerada
ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Este bem está bloqueado, a depreciação",;
			"não poderá ser acelerada."}
aHelpEng :=	{"Este bem está bloqueado, a depreciação",;
			 "não poderá ser acelerada."}
aHelpEsp :=	{"Este bien esta bloqueado, la",;
			 "depreciacion no se podrá acelerar."}
PutHelp("PAF171BLQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

//Baixa de bens bloqueados
ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Este bem está bloqueado. Bens bloqueados",;
			"não podem ser baixados."}
aHelpEng :=	{"Este bem está bloqueado. Bens bloqueados",;
			"não podem ser baixados."}
aHelpEsp :=	{"Este bien esta bloqueado. Bienes",;
			"bloqueados no pueden bajarse."}
PutHelp("PA030BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Este bem está bloqueado. Bens bloqueados",;
			"não podem ser alterados/excluidos."}
aHelpEng :=	{"This asset is blocked. Blocked",;
			" assets can not be changed / deleted."}
aHelpEsp :=	{"Este bien está bloqueado. Los activos",;
			"bloqueados no se pueden modificar / borrar."}
PutHelp("PAF010BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Este bem está bloqueado. Bens bloqueados",;
			"não podem ser alterados/excluidos."}
aHelpEng :=	{"This asset is blocked. Blocked",;
			" assets can not be changed / deleted."}
aHelpEsp :=	{"Este bien está bloqueado. Los activos",;
			"bloqueados no se pueden modificar / borrar."}
PutHelp("PAF240BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Escolha outro bem para baixar. Se deseja",;
			"realmente baixar este bem, desbloquear o" ,;
			"bem."}
aHelpEng :=	{"Escolha outro bem para baixar. Se deseja",;
			"realmente baixar este bem, desbloquear o" ,;
			"bem."}
aHelpEsp :=	{"Escolha outro bem para baixar. Se deseja",;
			"realmente baixar este bem, desbloquear o" ,;
			"bem."}
PutHelp("SA030BLOQ",aHelpPor,aHelpEng,aHelpEsp,.T.) 

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Este bem está bloqueado. Bens bloqueados",;
			"não podem ter a baixa canceladas."}
aHelpEng :=	{"This asset is locked. Locked assets can",;
			"not have write-off canceled."}
aHelpEsp :=	{"El bien está bloqueado. Los biens",;
			"bloqueados no pueden haber la baja se",;
			"redujo."}
PutHelp("PA030BLOQ2",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Escolha outro bem para cancelar a baixa.",;
			"Se deseja realmente cancelar a baixa,",;
			"desbloqueie o bem."}
aHelpEng :=	{"Choose another asset to cancel the",;
			"write-off. If you really want to cancel",;
			"that, unlock the asset first."}
aHelpEsp :=	{"Elija otro bien para cancelar la baja.",;
			"Si usted realmente desea cancelar la baja",;
			", desbloquear el bien."}
PutHelp("SA030BLOQ2",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"O campo de vida util é obrigatório ",;
			" para esse tipo de depreciação " ,;
			"   "}
aHelpEsp :=	{"El campo de la vida útil se requiere ",;
			" para este tipo de depreciación " ,;
			"  "}
aHelpEng :=	{"The field of useful life is required ",;
			" for this type of depreciation" ,;
			" "}
PutHelp("PAF010VDUTI",aHelpPor,aHelpEng,aHelpEsp,.T.) 

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Os campos de vida util do bem e  ",;
			" valor de salvamento sao obrigatorios " ,;
			" para esse tipo de depreciação  "}
aHelpEsp :=	{"Los campos de la vida útil y valor ",;
			"  residual y son obligatorios para  " ,;
			"  este tipo de depreciación "}
aHelpEng :=	{"The fields of the useful life and  ",;
			" save value and are compulsory " ,;
			" for this type of depreciation "}
PutHelp("PAF010NOSAL",aHelpPor,aHelpEng,aHelpEsp,.T.) 

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Para calculo pelo método de produção  ",;
			" ou horas trabalhadas de ativos   " ,;
			" é necessário informar  a quantidade  ",;
			" de produção total e a produção do mês  "}
aHelpEsp :=	{"Para el método de cálculo de la producción, ",;
			"o las horas trabajadas de los activos es  " ,;
			" necesario informar a la cantidad de la  ",;
			" producción total y la producción del mes  "}
aHelpEng :=	{"For calculation method of production, ",;
			" or hours worked of assets is necessary to " ,;
			" inform the amount of total production ",;
			" and production of the month  "}
PutHelp("PAF010FPROD",aHelpPor,aHelpEng,aHelpEsp,.T.) 

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Para o calculo pelo método Linear com   ",;
			"valor maximo de depreciacao é  " ,;
			" obrigatorio o valor maximo  ",;
			"  de depreciacao  "}
aHelpEsp :=	{"Para calcular el método lineal, con  ",;
			"un importe máximo de amortización es   " ,;
			" obligatorio el valor máximo ",;
			" de amortización   "}
aHelpEng :=	{"To calculate the linear method with a",;
			"  maximum amount of depreciation is  " ,;
			" mandatory the maximum value ",;
			"  of depreciation "}
PutHelp("PAF010VMXD",aHelpPor,aHelpEng,aHelpEsp,.T.) 

//ATFA175
ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"Rotina não compatível com o parâmetro ",;
			 "MV_TIPDEPR.",;
			 "Os parâmetros MV_ATFRTBX e MV_TIPDEPR ",;
			 "estão incompatíveis entre si."}
aHelpEsp :=	{"De rutina no es compatible con ",;
			 "parámetro MV_TIPDEPR. ",;
			 "Los parámetros MV_TIPDEPR y MV_ATFRTBX ",;
			 "son incompatibles entre sí."}
aHelpEng :=	{"Routine is not compatible with parameter",;
			 "MV_TIPDEPR.",;
			 "The parameters MV_ATFRTBX and ",;
			 "MV_TIPDEPR are mutually incompatible."}
PutHelp("PAF175RTBX",aHelpPor,aHelpEng,aHelpEsp,.T.)

ASIZE(aHelpPor, 0)
ASIZE(aHelpEsp, 0)
ASIZE(aHelpEng, 0)
//			 "1234567890123456789012345678901234567890"
aHelpPor :=	{"O parâmetro MV_ATFRTBX deve estar ",;
			 "compatível com a opção informada no ",;
			 "parâmetro MV_TIPDEPR e vice-versa."}
aHelpEsp :=	{"El parámetro MV_ATFRTBX debe ser ",;
			 "coherente con la elección informada en ",;
			 "el MV_TIPDEPR parámetro y viceversa."}
aHelpEng :=	{"The parameter MV_ATFRTBX must be ",;
			 "consistent with informed choice in the ",;
			 "parameter MV_TIPDEPR and vice versa."}
PutHelp("SAF175RTBX",aHelpPor,aHelpEng,aHelpEsp,.T.)

//
// Helps Tabela SNK
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a filial do sistema' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_FILIAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do grupo de bens' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_GRUPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do do grupo de bens' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_DGRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome do campo que não poderá' )
aAdd( aHlpPor, 'ficar em branco no cadastro do ativo' )
aAdd( aHlpPor, 'imobilizado que utilizar este grupo de' )
aAdd( aHlpPor, 'bem.' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_CAMPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o titulo do campo que não' )
aAdd( aHlpPor, 'poderá ficar em branco no cadastro do' )
aAdd( aHlpPor, 'ativo imobilizado que utilizar este' )
aAdd( aHlpPor, 'grupo de bem.' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_TITULO ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do campo que não' )
aAdd( aHlpPor, 'poderá ficar em branco no cadastro do' )
aAdd( aHlpPor, 'ativo imobilizado que utilizar este' )
aAdd( aHlpPor, 'grupo de bem.' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_DESCRIC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Formula que sugere o código base do' )
aAdd( aHlpPor, 'ativo imobilizado que utilizar este' )
aAdd( aHlpPor, 'grupo.' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_CBASE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Ultimo código do bem' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PNK_UCBASE ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Identifique o bem incorporado' )
aAdd( aHlpPor, 'ao Ativo Imobilizado' )
aHlpEng := {}
aAdd( aHlpEng, 'Identify and incorporated' )
aAdd( aHlpEng, 'into the Fixed Assets' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificar los activos' )
aAdd( aHlpSpa, 'incorporado en el Activo Fijo' )
PutHelp( "PNG_DETPATR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Classifique os bens de acordo' )
aAdd( aHlpPor, 'a utilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Sort the assets according' ) 
aAdd( aHlpEng, 'to the use' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificar los bienes' )
aAdd( aHlpSpa, 'según el uso' )
PutHelp( "PNG_UTIPATR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Identifique o bem incorporado' )
aAdd( aHlpPor, 'ao Ativo Imobilizado' )
aHlpEng := {}
aAdd( aHlpEng, 'Identify and incorporated' )
aAdd( aHlpEng, 'into the Fixed Assets' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificar los activos' )
aAdd( aHlpSpa, 'incorporado en el Activo Fijo' )
PutHelp( "PN1_DETPATR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Classifique os bens de acordo' )
aAdd( aHlpPor, 'a utilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Sort the assets according' ) 
aAdd( aHlpEng, 'to the use' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificar los bienes' )
aAdd( aHlpSpa, 'según el uso' )
PutHelp( "PN1_UTIPATR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Marca do Ativo Fixo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Marca do Ativo Fixo.' ) 
aHlpSpa := {}
aAdd( aHlpSpa, 'Marca del Activo Fijo' )
PutHelp( "PN1_MARCA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Modelo do Ativo Fixo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Modelo do Ativo Fixo.' ) 
aHlpSpa := {}
aAdd( aHlpSpa, 'Modelo del Activo Fijo' )
PutHelp( "PN1_MODELO", aHlpPor, aHlpEng, aHlpSpa, .T. )            

aHlpPor := {}
aAdd( aHlpPor, 'Moeda na qual o bem foi adquirido' )
aHlpEng := {}
aAdd( aHlpEng, 'Moeda na qual o bem foi adquirido' ) 
aHlpSpa := {}
aAdd( aHlpSpa, 'Moneda en que se adquirio el bien' )
PutHelp( "PN1_MOEDAQU", aHlpPor, aHlpEng, aHlpSpa, .T. )            

aHlpPor := {}
aAdd( aHlpPor, 'Taxa da moeda no momento da aquisição' )
aHlpEng := {}
aAdd( aHlpEng, 'Taxa da moeda no momento da aquisição' ) 
aHlpSpa := {}
aAdd( aHlpSpa, 'Tasa de la moneda en el momento de la' )
aAdd( aHlpSpa, 'adquisicion.' )
PutHelp( "PN1_TXMOEDA", aHlpPor, aHlpEng, aHlpSpa, .T. )       

aHlpPor := {}
aAdd( aHlpPor, 'Numero do documento de  ' )
aAdd( aHlpPor, 'Autorização de mudança  ' )
aAdd( aHlpPor, 'no método de depreciação' )
aHlpEng := {}
aAdd( aHlpEng, 'Numero do documento de  ' )
aAdd( aHlpEng, 'Autorização de mudança  ' )
aAdd( aHlpEng, 'no método de depreciação' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de ' )
aAdd( aHlpSpa, 'Autorizacion para cambio' )
aAdd( aHlpSpa, 'del metodo de depreciacion' )
PutHelp( "PN3_AUTDEPR", aHlpPor, aHlpEng, aHlpSpa, .T. )


aHelpPor := {}
aHelpPor :=	{"Código base do bem"}
aHelpEsp := {}
aHelpEsp := {"Codigo base del bien"}
aHelpEng := {}
aHelpEng := {"Asset base code."}
PutHelp( "PFNA_CBASE", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Coeficiente de exaustão do bem"}
aHelpEsp := {}
aHelpEsp := {"Coeficiente de agotamiento del bien"}
aHelpEng := {}
aHelpEng := {"Asset's Exhaustion Coefficient"}
PutHelp( "PFNA_COEFIC", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Data da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Fecha del movimiento"}
aHelpEng := {}
aHelpEng := {"Date of transaction"}
PutHelp( "PFNA_DATA", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Descrição sintética do bem."}
aHelpEsp := {}
aHelpEsp := {"Descripcion sintetica del bien."}
aHelpEng := {}
aHelpEng := {"Summarized asset description."}
PutHelp( "PFNA_DESCRI", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Data de final do período da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Fecha de fin del periodo del movimiento"}
aHelpEng := {}
aHelpEng := {"End Date of Transaction Period"}
PutHelp( "PFNA_DTPERF", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Data de início do período da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Fecha de inicio del periodo del movimiento"}
aHelpEng := {}
aHelpEng := {"Start Date of Transaction Period"}
PutHelp( "PFNA_DTPERI", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Data de início do período da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Fecha de inicio del periodo del movimiento"}
aHelpEng := {}
aHelpEng := {"Start Date of Transaction Period"}
PutHelp( "PFNA_DTPERI", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Filial do Sistema"}
aHelpEsp := {}
aHelpEsp := {"Sucursal del Sistema"}
aHelpEng := {}
aHelpEng := {"System Branch"}
PutHelp( "PFNA_FILIAL", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Identificação do movimento ou processo"}
aHelpEsp := {}
aHelpEsp := {"Identificacion del movimiento o proceso"}
aHelpEng := {}
aHelpEng := {"Identification of the transaction or",;
			 "process."}
PutHelp( "PFNA_IDMOV", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Item do Bem"}
aHelpEsp := {}
aHelpEsp := {"Item del Bien"}
aHelpEng := {}
aHelpEng := {"Asset Item"}
PutHelp( "PFNA_ITEM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Identificação do item movimento ou",;
			 "processo"}
aHelpEsp := {}
aHelpEsp := {"Identificacion del movimiento o proceso"}
aHelpEng := {}
aHelpEng := {"Identification of the transaction or",;
			 "process item."}
PutHelp( "PFNA_ITMOV", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Moeda da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Moneda del movimiento"}
aHelpEng := {}
aHelpEng := {"Transaction currency"}
PutHelp( "PFNA_MOEDA", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Ocorrência do movimento"}
aHelpEsp := {}
aHelpEsp := {"Ocurrencia del movimiento"}
aHelpEng := {}
aHelpEng := {"Transaction occurrence"}
PutHelp( "PFNA_OCORR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Quantidade do apontamento"}
aHelpEsp := {}
aHelpEsp := {"Cantidad de apunte"}
aHelpEng := {}
aHelpEng := {"Annotation amount"}
PutHelp( "PFNA_QUANTD", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Sequência do Tipo do Bem"}
aHelpEsp := {}
aHelpEsp := {"Secuencia del Tipo del Bien"}
aHelpEng := {}
aHelpEng := {"Asset Type Sequence"}
PutHelp( "PFNA_SEQ", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Sequência de Reavaliação do Tipo do Bem"}
aHelpEsp := {}
aHelpEsp := {"Secuencia de Reevaluacion del Tipo del",;
			 "Bien"}
aHelpEng := {}
aHelpEng := {"Asset Type Re-evaluation Sequence"}
PutHelp( "PFNA_SEQREA", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Tipo do Bem"}
aHelpEsp := {}
aHelpEsp := {"Tipo del Bien"}
aHelpEng := {}
aHelpEng := {"Asset Type"}
PutHelp( "PFNA_TIPO", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Método de Depreciação"}
aHelpEsp := {}
aHelpEsp := {"Metodo de Depreciacion"}
aHelpEng := {}
aHelpEng := {"Depreciation Method"}
PutHelp( "PFNA_TPDEPR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Tipo de saldo"}
aHelpEsp := {}
aHelpEsp := {"Tipo de saldo"}
aHelpEng := {}
aHelpEng := {"Balance Type"}
PutHelp( "PFNA_TPSALD", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Valor da movimentação"}
aHelpEsp := {}
aHelpEsp := {"Valor del movimiento"}
aHelpEng := {}
aHelpEng := {"Transaction value"}
PutHelp( "PFNA_VALOR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Indica se o apontamento foi estornado."}
aHelpEsp := {}
aHelpEsp := {"Indica si el apunte se devueltó"}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PFNA_ESTORN", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Produção acumulada do bem"}
aHelpEsp := {}
aHelpEsp := {"Produccion acumulada del bien"}
aHelpEng := {}
aHelpEng := {"Asset accumulated production"}
PutHelp( "PN3_PRODACM", aHelpPor, aHelpEng, aHelpEsp, .T. )


aHelpPor := {}
aHelpPor :=	{"O valor da depreciação acumulada não foi",;
			 "informado."}
aHelpEsp := {}
aHelpEsp := {"No se informo el valor de la",;
			 "depreciacion acumulada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF010PRACM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Para bens com produção acumulada é",;
			 "necessário informar o valor da",;
			 "depreciação acumulada."}
aHelpEsp := {}
aHelpEsp := {"Para bienes con produccion acumulada",;
			 "es necesario informar el valor de la",;
			 "depreciacion acumulada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF010PRACM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A produção acumulada não foi informada."}
aHelpEsp := {}
aHelpEsp := {"No se informo la produccion acumulada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF010VRACM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Para bens com depreciação acumulada é",;
			 "necessário informar a produção acumulada",;
			 "."}
aHelpEsp := {}
aHelpEsp := {"Para bienes con depreciacion acumulada",;
			 "es necesario informar la produccion",;
			 "acumulada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF010VRACM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Existe apontamento posterior a data",;
			 "informada."}
aHelpEsp := {}
aHelpEsp := {"Existe apunte posterior a la fecha",;
			 "informada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110APPOS", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"É necessário estornar os apontamentos",;
			 "posteriores a data informada."}
aHelpEsp := {}
aHelpEsp := {"Es necesario revertir los apuntes",;
			 "posteriores a la fecha informada."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110APPOS", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Este bem está bloqueado."}
aHelpEsp := {}
aHelpEsp := {"Este bien esta bloqueado."}
aHelpEng := {}
aHelpEng := {"This asset is locked.."}
PutHelp( "PAF110ATFBL", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Somente bens desbloqueados podem ser",;
			 "movimentados."}
aHelpEsp := {}
aHelpEsp := {"Solamente bienes desbloqueados pueden",;
			 "moverse."}
aHelpEng := {}
aHelpEng := {"Only unlocked assets can be moved."}
PutHelp( "SAF110ATFBL", aHelpPor, aHelpEng, aHelpEsp, .T. )
			// 01234567890123456789012345678901234567890
aHelpPor := {"Os dicionários de dados não estão ","atualizados."}
aHelpEsp := {"Los diccionarios de datos no estan ","actualizados."}
aHelpEng := {"Data dictionaries are not updated."}
PutHelp( "PAF110ATUAL", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {"A utilização desta rotina depende da","atualização dos dicionários de dados."}
aHelpEsp := {"La utilizacion de esta rutina depende"," de la actualizacion de los diccionarios"," de datos."}
aHelpEng := {"Using this routine depends on the ","dictionaries data updating."}
PutHelp( "SAF110ATUAL", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A data de movimentação do apontamento é",;
			 "menor do que a data de bloqueio de",;
			 "movimentações:"}
aHelpEsp := {}
aHelpEsp := {"La fecha de movimiento del apunte es",;
			 "inferior a la fecha de bloqueo de",;
			 "movimientos"}
aHelpEng := {}
aHelpEng := {"Annotation movement date is before the",;
			 "movement block date:"}
PutHelp( "PAF110BLQM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A data de registro de apontamentos deve",;
			 "ser maior do que a data de bloqueio de",;
			 "movimentações."}
aHelpEsp := {}
aHelpEsp := {"La fecha de registro de apuntes debe ser",;
			 "superior a la fecha de bloque de",;
			 "movimientos."}
aHelpEng := {}
aHelpEng := {"Annotation record date must be after the",;
			 "movement block date."}
PutHelp( "SAF110BLQM", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Campo não preenchido."}
aHelpEsp := {}
aHelpEsp := {"Campo sin completar."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110CPBCO", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Preencha o campo informado."}
aHelpEsp := {}
aHelpEsp := {"Complete el campo informado."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110CPBCO", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Esta rotina não poderá ser utilizada,",;
			 "pois o sistema está parametrizado para",;
			 "não controlar apontamentos de produção."}
aHelpEsp := {}
aHelpEsp := {"Esta rutina no podra utilizarse, pues el",;
			 "sistema esta parametrizado para no",;
			 "controlar apuntes de produccion."}
aHelpEng := {}
aHelpEng := {"This routine cannot be used because the",;
			 "system is parameterized not to control",;
			 "production annotations."}
PutHelp( "PAF110CTAP", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Configure o parâmetro MV_ATFCTAP."}
aHelpEsp := {}
aHelpEsp := {"Configure el parametro MV_ATFCTAP."}
aHelpEng := {}
aHelpEng := {"Configure the parameter MV_ATFCTAP."}
PutHelp( "SAF110CTAP", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A data de movimentação do apontamento é",;
			 "menor do que a data do último cálculo de",;
			 "depreciação:"}
aHelpEsp := {}
aHelpEsp := {"La fecha de movimiento del apunte es",;
			 "inferior a la fecha del ultimo calculo",;
			 "de depreciacion:"}
aHelpEng := {}
aHelpEng := {"Annotation movement date is before the",;
			 "date of the last calculation of",;
			 "depreciation:"}
PutHelp( "PAF110DEPR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"O apontamento somente poderá ser",;
			 "registrado no mês imediatamente",;
			 "posterior ao último cálculo de",;
			 "depreciação."}
aHelpEsp := {}
aHelpEsp := {"El apunte solo podra registrarse en el",;
			 "mes inmediatamente posterior al ultimo",;
			 "calculo de depreciacion."}
aHelpEng := {}
aHelpEng := {"Annotation can only be registered in a",;
			 "month right after the last calculation",;
			 "of depreciation."}
PutHelp( "SAF110DEPR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Este bem já foi exaurido."}
aHelpEsp := {}
aHelpEsp := {"Este bien ya se agoto."}
aHelpEng := {}
aHelpEng := {"This asset has already been exhausted."}
PutHelp( "PAF110EX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Bens exauridos não podem ser",;
			 "movimentados."}
aHelpEsp := {}
aHelpEsp := {"Bienes agotados no pueden moverse."}
aHelpEng := {}
aHelpEng := {"Exhausted assets cannot be moved."}
PutHelp( "SAF110EX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Existe um apontamento gravado para a",;
			 "mesma data."}
aHelpEsp := {}
aHelpEsp := {"Existe un apunte grabado para la misma",;
			 "fecha."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110EXAPT", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Não é possível realizar mais de um",;
			 "apontamento para uma mesma data."}
aHelpEsp := {}
aHelpEsp := {"No es posible realizar mas de un apunte",;
			 "para una misma fecha."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110EXAPT", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Não é possível estornar apontamentos",;
			 "anteriores ao encerramento de produção",;
			 "para bens cuja produção foi encerrada."}
aHelpEsp := {}
aHelpEsp := {"No es posible revertir apuntes",;
			 "anteriores al cierre de produccion para",;
			 "bienes cuya produccion se encerro."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110EXENC", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"É necessário, primeiramente, estornar o",;
			 "encerramento de produção na data em que",;
			 "tenha ocorrido, para então estornar os",;
			 "apontamentos anteriores."}
aHelpEsp := {}
aHelpEsp := {"Primero, es necesario revertir el cierre",;
			 "de producción en la fecha en la que haya",;
			 "ocurrido, para entonces, revertir los",;
			 "apuntes anteriores."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110EXENC", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Não existe apontamento a ser estornado",;
			 "para o bem."}
aHelpEsp := {}
aHelpEsp := {"No existe apunte por revertir para el",;
			 "bien."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110NOAPT", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Somente é possível estornar apontamentos",;
			 "existentes e no mês/ano do cálculo de",;
			 "depreciação."}
aHelpEsp := {}
aHelpEsp := {"Solamente es posible revertir apuntes",;
			 "existentes y en el mes/ano del calculo",;
			 "de depreciacion."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110NOAPT", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Este bem não foi exaurido."}
aHelpEsp := {}
aHelpEsp := {"Este bien no se agoto."}
aHelpEng := {}
aHelpEng := {"This asset has not been exhausted."}
PutHelp( "PAF110NOEX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Apontamentos complementares somente",;
			 "podem ser realizados para bens já",;
			 "exauridos."}
aHelpEsp := {}
aHelpEsp := {"Apuntes complementarios solamente pueden",;
			 "realizarse para bienes ya agotados."}
aHelpEng := {}
aHelpEng := {"Complementary annotations can only be",;
			 "performed for assets already exhausted."}
PutHelp( "SAF110NOEX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"As ocorrências de estimativa de produção",;
			 "e produção complementar não podem ser",;
			 "apontadas manualmente."}
aHelpEsp := {}
aHelpEsp := {"Las ocurrencias de estimacion de",;
			 "produccion y produccion complementaria",;
			 "no pueden apuntarse manualmente."}
aHelpEng := {}
aHelpEng := {"Events of production estimation and",;
			 "complementary production cannot be",;
			 "manually annotated."}
PutHelp( "PAF110NOOCR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe outra ocorrência de apontamento."}
aHelpEsp := {}
aHelpEsp := {"Informe otra ocurrencia de apunte."}
aHelpEng := {}
aHelpEng := {"Enter another annotation event."}
PutHelp( "SAF110NOOCR", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A estimativa de produção não pode ser",;
			 "apontada manualmente."}
aHelpEsp := {}
aHelpEsp := {"La estimacion de produccion no puede",;
			 "apuntarse manualmente."}
aHelpEng := {}
aHelpEng := {"Production estimation cannot be manually",;
			 "annotated."}
PutHelp( "PAF110NOP0", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Para alterar a estimativa de produção,",;
			 "selecione a ocorrência de revisão de",;
			 "estimativa de produção."}
aHelpEsp := {}
aHelpEsp := {"Para modificar la estimacion de",;
			 "produccion, seleccione la ocurrencia de",;
			 "revision de estimacion de produccion."}
aHelpEng := {}
aHelpEng := {"To change production estimation, select",;
			 "the event of production estimation",;
			 "review."}
PutHelp( "SAF110NOP0", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A produção acumulada não pode ser",;
			 "apontada manualmente."}
aHelpEsp := {}
aHelpEsp := {"La produccion acumulada no puede",;
			 "apuntarse manualmente."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110NOP5", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Produções acumuladas são apontadas",;
			 "automaticamente na inclusão de bens."}
aHelpEsp := {}
aHelpEsp := {"Producciones acumuladas se apuntan",;
			 "automaticamente en la inclusion de",;
			 "bienes."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110NOP5", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Não é possível estornar a revisão de",;
			 "estimativa de produção de bens",;
			 "apontados."}
aHelpEsp := {}
aHelpEsp := {"No es posible devolver la revision de",;
			 "estimacion de produccion de bienes",;
			 "apuntados."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "PAF110NOP8", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Para alterar a estimativa de produção é",;
			 "necessário realizar um apontamento de",;
			 "revisão de estimativa de produção."}
aHelpEsp := {}
aHelpEsp := {"Para modificar la estimacion de",;
			 "produccion es necesario realizar un",;
			 "apunte de revision de estimacion de",;
			 "produccion."}
aHelpEng := {}
aHelpEng := {""}
PutHelp( "SAF110NOP8", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"O período inicial e/ou o período final",;
			 "não foi informado."}
aHelpEsp := {}
aHelpEsp := {"No se informo el periodo inicial y/o el",;
			 "periodo final."}
aHelpEng := {}
aHelpEng := {"Initial period and/or final period was",;
			 "not entered."}
PutHelp( "PAF110NOPER", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe os períodos inicial e final do",;
			 "apontamento."}
aHelpEsp := {}
aHelpEsp := {"Informe los periodos incial y final del",;
			 "apunte."}
aHelpEng := {}
aHelpEng := {"Enter initial or final periods of the",;
			 "annotation."}
PutHelp( "SAF110NOPER", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {"Não há registros na tabela de dados."}
aHelpEsp := {"No hay registros en la tabla de datos."}
aHelpEng := {"There are no records in data table."}
PutHelp( "PAF110NOREC", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Os apontamentos só podem ser realizados",;
			 "para bens cadastrados."}
aHelpEsp := {"Los apuntes solo pueden realizarse para",;
aHelpEsp := "los bienes registrados."}
aHelpEng := {"The annotations can only be made for ","registered assets."}
PutHelp( "SAF110NOREC", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {"Não existe revisão de estimativa de",;
			 "produção a ser estornada para o bem."}
aHelpEsp := {"No existe revision de estimacion de",;
			 "produccion por devolver para el bien."}
aHelpEng := {"There is no production estimation ","review to be reversed for the asset."}
PutHelp( "PAF110NOREV", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {"Somente é possível estornar a revisão de",;
			 "estimativa de produção para bens que",;
			 "tiveram a estimativa revisada."}
aHelpEsp := {"Solo es posible devolver la revision de",;
			 "estimacion de produccion para bienes",;
			 "cuya estimacion se reviso."}
aHelpEng := {"Only the review of production estimation"," for assets with reviewed estimation"," can be reversed."}
PutHelp( "SAF110NOREV", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {"Rotina disponível apenas para ambientes",;
			 "TopConnect / byYou DBAccess."}
aHelpEsp := {"Rutina disponible sólo para ambientes.",;
			 "TopConnect / byYou DBAccess."}
aHelpEng := {"Routine available to TopConnect / byYou"," DBAccess environments only."}
PutHelp( "PAF110NOTOP", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Não foram encontrados bens de acordo com",;
			 "os parâmetros informados."}
aHelpEsp := {}
aHelpEsp := {"No se encontraron bienes de acuerdo con",;
			 "los parametros informados."}
aHelpEng := {}
aHelpEng := {"Assets according to the parameters",;
			 "entered were not found."}
PutHelp( "PAF110NOTRB", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Preencha corretamente as perguntas para",;
			 "filtrar os bens desejados."}
aHelpEsp := {}
aHelpEsp := {"Complete correctamente las preguntas",;
			 "para filtrar los bienes deseados."}
aHelpEng := {}
aHelpEng := {"Fill out the questions correctly to",;
			 "filter assets you want."}
PutHelp( "SAF110NOTRB", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Existe um apontamento gravado para um",;
			 "período igual ou correspondente."}
aHelpEsp := {}
aHelpEsp := {"Existe un apunte grabado para un periodo",;
			 "igual o correspondiente."}
aHelpEng := {}
aHelpEng := {"There is an annotation saved for the",;
			 "same period or for a corresponding one."}
PutHelp( "PAF110PEREX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe outro período de apontamento ou",;
			 "estorne o apontamento existente."}
aHelpEsp := {}
aHelpEsp := {"Informe otro periodo de apunte o",;
			 "devuelva el apunte existente."}
aHelpEng := {}
aHelpEng := {"Enter another annotation period or",;
			 "reverse the existing annotation."}
PutHelp( "SAF110PEREX", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Os períodos inicial e final do",;
			 "apontamento devem compreender ao mesmo",;
			 "mês."}
aHelpEsp := {}
aHelpEsp := {"Los periodos inicial y final del apunte",;
			 "deben abarcar al mismo mes."}
aHelpEng := {}
aHelpEng := {"Initial and final periods of the",;
			 "annotation must be within the same",;
			 "month."}
PutHelp( "PAF110PEREF", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe um período final maior ou igual",;
			 "ao inicial e menor ou igual ao último",;
			 "dia do mesmo mês."}
aHelpEsp := {}
aHelpEsp := {"Informe un periodo final superior o",;
			 "igual al inicial e inferior o igual al",;
			 "ultimo dia del mismo mes."}
aHelpEng := {}
aHelpEng := {"Enter a final period after or equal to",;
			 "the initial one, and before or equal to",;
			 "the last day of the same month."}
PutHelp( "SAF110PEREF", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A quantidade apontada não pode ser igual",;
			 "a 0 (zero)."}
aHelpEsp := {}
aHelpEsp := {"La cantidad apuntada no puede ser igual",;
			 "a 0 (cero)."}
aHelpEng := {}
aHelpEng := {"The amount annotated cannot be 0 (zero)."}
PutHelp( "PAF110QTD0", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe a quantidade do apontamento."}
aHelpEsp := {}
aHelpEsp := {"Informe la cantidad del apunte."}
aHelpEng := {}
aHelpEng := {"Enter annotation amount."}
PutHelp( "SAF110QTD0", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"A quantidade apontada, somada à ",;
			 "produção acumulada do bem, é maior ",;
			 "que o valor de produção estimada."}
aHelpEsp := {}
aHelpEsp := {"La cantidad apuntada, sumada a la ",;
			 "produccion acumulada del bien, es ",;
			 "mayor que el valor de produccion ",;
			 "previsto."}
aHelpEng := {}
aHelpEng := {"The noted amount plus asset production ",;
			 "accrued is higher than the value of ",;
			 "the production expected."}
PutHelp( "PAF110P2QT", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor := {}
aHelpPor :=	{"Informe uma quantidade menor para ",;
			 "este apontamento de produção."}
aHelpEsp := {}
aHelpEsp := {"Informe una cantidad menor para este ",;
			 "apunte de produccion."}
aHelpEng := {}
aHelpEng := {"Enter an smaller amount for this ",;
			 "production note."}
PutHelp( "SAF110P2QT", aHelpPor, aHelpEng, aHelpEsp, .T. )




//AFA110
aHelpPor := {}
aHelpPor :=	{"Filial de referência para seleção dos","bens e processamento da operação"}
HelpEsp := {'Sucursal de referencia para seleccion','de bienes y procesamiento de la ','operacion'}
aHelpEng := {"Reference branch for selecting assets","and processing the operation."}
PutHelp( "P.AFA11001.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código base dos bens para o início do","intervalo para seleção"}
aHelpEsp := {"Codigo base de los bienes para el inicio","del intervalo para seleccion"}
aHelpEng := {"Base asset code for selection range","start."}
PutHelp( "P.AFA11002.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código base dos bens para o final do","intervalo para seleção"}
aHelpEsp := {"Codigo base de los bienes para el final","del intervalo para seleccion"}
aHelpEng := {"Base asset code for selection range end."}
PutHelp( "P.AFA11003.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Item dos bens para o início do intervalo","para seleção"}
aHelpEsp := {"Item de los bienes para el inicio del","intervalo para seleccion"}
aHelpEng := {"Asset item for selection range start."}
PutHelp( "P.AFA11004.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Item dos bens para o final do intervalo","para seleção"}
aHelpEsp := {"Item de los bienes para el final del","intervalo para seleccion"}
aHelpEng := {"Asset item for selection range end."}
PutHelp( "P.AFA11005.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Conta contábil para o início do","intervalo para seleção"}
aHelpEsp := {"Cuenta contable para el inicio del","intervalo para seleccion"}
aHelpEng := {"Ledger account for selection range","start."}
PutHelp( "P.AFA11006.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Conta contábil dos bens para o final do","intervalo para seleção"}
aHelpEsp := {"Cuenta contable de los bienes para el","final del intervalo para seleccion"}
aHelpEng := {"Asset ledger account for selection range","end."}
PutHelp( "P.AFA11007.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código do grupo de bens para o início do","intervalo para seleção"}
aHelpEsp := {"Codigo del grupo de bienes para el","inicio del intervalo para seleccion"}
aHelpEng := {"Asset group code for selection range","start."}
PutHelp( "P.AFA11008.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código do grupo de bens para o final do","intervalo para seleção"}
aHelpEsp := {"Codigo del grupo de bienes para el final","del intervalo para seleccion"}
aHelpEng := {"Asset group code for selection range","end."}
PutHelp( "P.AFA11009.", aHelpPor, aHelpEng, aHelpEsp, .T. )	

//AFA110CONT
aHelpPor :=	{"Indica se o lançamento contábil deve ser","exibido, quando a contabilização for","on-line."}
aHelpEsp := {'Indica si el asiento contable debe','exhibirse cuando la contibilizacion sea','on-line.'}
aHelpEng := {'Indicates if accounting entry must be','displayed in online accounting.'}
PutHelp( "P.AFA110CONT01.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Indica se os lançamentos contábeis devem","ser aglutinados em uma única linha, caso","as contas, centro de custo, item e","classe de valor sejam iguais nos","lançamentos efetuados."}
aHelpEsp := {'Indica si los asientos contables deben','aglutinarse en una unica linea, si las ','cuentas, centro de costos, item y clase','de valor son iguales en los asientos ','efectuados.'}
aHelpEng := {'Indicates whether accounting entries ','must be grouped in a single line, in ','case the accounts, cost center, item ','and value class are equal in the ','entries made.'}
PutHelp( "P.AFA110CONT02.", aHelpPor, aHelpEng, aHelpEsp, .T. )


//Help dos campos da tabela SNL 

//SNL_CODIGO
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do local.  ' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter location code.         ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del lugar.' )
PutHelp( "PNL_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNL_DESCRIC       
aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do local.    ' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter location description.       ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripción del lugar.' )
PutHelp( "PNL_DESCRIC", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNL_TIPOLOC  
aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do local.    ' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter location type          ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del lugar.' )
PutHelp( "PNL_TIPOLOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
   
//SNL_BLOQ
aHlpPor := {}
aAdd( aHlpPor, 'Informar se o bem deste local ficará ' )
aAdd( aHlpPor, 'bloqueado para depreciação ou baixa. ' )
aHlpEng := {}
aAdd( aHlpEng, "Inform if this location's asset is     " )
aAdd( aHlpEng, 'blocked for depreciation or write-off. ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el bien de este lugar   ' )
aAdd( aHlpSpa, 'quedara bloqueado para depreciacion ' )
aAdd( aHlpSpa, 'o baja.                             ' )
PutHelp( "PNL_BLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNL_FILIAL
aHlpPor := {}
aAdd( aHlpPor, 'Informe a filial do sistema.     ' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter system branch.             ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la sucursal del sistema. ' )
PutHelp( "PNL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//Help dos campos da tabela SN1

//SN1_DLOCAL    
aHlpPor := {}
aAdd( aHlpPor, 'Descrição do local do bem, que será      ' )
aAdd( aHlpPor, 'preenchida automaticamente ao selecionar ' )
aAdd( aHlpPor, 'o código do bem.                         ' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of asset location, filled ' )
aAdd( aHlpEng, 'out automatically when asset code is  ' )   
aAdd( aHlpEng, 'selected.                             ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del lugar del bien, que se ' )
aAdd( aHlpSpa, 'rellenara automaticamente al           ' )
aAdd( aHlpSpa, 'seleccionarse el codigo del bien.      ' )
PutHelp( "PN1_DLOCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )


//SNV
aHlpPor := {}
aAdd( aHlpPor, 'Centro de Custo que recebera o' )
aAdd( aHlpPor, 'percentual de rateio' )
aHlpEng := {}
aAdd( aHlpEng, 'Cost Center that received the' )
aAdd( aHlpEng, 'apportionment percentage' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Centro de Costo que recibira el' )
aAdd( aHlpSpa, 'porcentaje de prorrateo' )
PutHelp( "PNV_CC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Classe de valor contabil que recebera o' )
aAdd( aHlpPor, 'percentual rateado' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting value class that received the' )
aAdd( aHlpEng, 'apportionment percentage' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clase de valor contable que recibira el' )
aAdd( aHlpSpa, 'porcentaje prorrateado ' )
PutHelp( "PNV_CLVL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Rateio' )
aHlpEng := {}
aAdd( aHlpEng, 'Apportionment Code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Prorrateo' )
PutHelp( "PNV_CODRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contabil que recebera o percentual' )
aAdd( aHlpPor, 'de rateio' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger Account that received the' )
aAdd( aHlpEng, 'apportionment percentage' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta Contable que recibira el' )
aAdd( aHlpSpa, 'porcentaje de prorrateo ' )
PutHelp( "PNV_CONTA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Filial de Sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal de Sistema' )
PutHelp( "PNV_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Item da Conta que recebera o percentual' )
aAdd( aHlpPor, 'de rateio    ' )
aHlpEng := {}
aAdd( aHlpEng, 'Account Item that received the' )
aAdd( aHlpEng, 'apportionment percentage' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Item de la Cuenta que recibira el' )
aAdd( aHlpSpa, 'porcentaje de prorrateo' )
PutHelp( "PNV_ITEMCTA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Bloqueia o Registro?' )
aAdd( aHlpPor, '1 = Sim')
aAdd( aHlpPor, '2 = Nao' )
aHlpEng := {}
aAdd( aHlpEng, 'Block the record?' )
aAdd( aHlpEng, '1 = Yes' )
aAdd( aHlpEng, '2 = No' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Bloquea el Registro?' )
aAdd( aHlpSpa, '1 = Si' )
aAdd( aHlpSpa, '2 = No' )
PutHelp( "PNV_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual a ser rateado' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage to apportion.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje a prorratear' )
PutHelp( "PNV_PERCEN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Revisao do Rateio' )
aHlpEng := {}
aAdd( aHlpEng, 'Apportionment Review' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Revision del Prorrateo' )
PutHelp( "PNV_REVISAO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de Rateio' )
aHlpEng := {}
aAdd( aHlpEng, 'Apportionment Sequence' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de Prorrateo' )
PutHelp( "PNV_SEQUEN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Status do Rateio:' )
aAdd( aHlpPor, '1 = Disponivel' )
aAdd( aHlpPor, '2 = Pendente de Classificacao' )
aAdd( aHlpPor, '3 = Vinculado a um Bem (Ativo)' )
aAdd( aHlpPor, '4 = Baixado' )
aAdd( aHlpPor, '5 = Finalizado' )
aHlpEng := {}
aAdd( aHlpEng, 'Apportionment Status:' )
aAdd( aHlpEng, '1 = Available' )
aAdd( aHlpEng, '2 = Pending Classification' )
aAdd( aHlpEng, '3 = Associated with an Asset' )
aAdd( aHlpEng, '4 = Written Off' )
aAdd( aHlpEng, '5 = Finished' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Estatus del Prorrateo:' )
aAdd( aHlpSpa, '1 = Disponible' )
aAdd( aHlpSpa, '2 = Pendiente de Clasificacion' )
aAdd( aHlpSpa, '3 = Vinculado a un Bien (Activo)' )
aAdd( aHlpSpa, '4 = Bajado' )
aAdd( aHlpSpa, '5 = Finalizado ' )
PutHelp( "PNV_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNW
aHlpPor := {}
aAdd( aHlpPor, 'Data do saldo por dia de movimento de' )
aAdd( aHlpPor, 'depreciacao do bem.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of balance per day of asset' )
aAdd( aHlpEng, 'depreciation transaction.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del saldo por dia de movimiento' )
aAdd( aHlpSpa, 'de depreciacion del bien.' )
PutHelp( "PNW_DTSALD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Filial de sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'System branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal de Sistema' )
PutHelp( "PNW_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda do saldo' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance currency' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Moneda del saldo' )
PutHelp( "PNW_MOEDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 01, comumente' )
aAdd( aHlpPor, 'usada para a Conta Contábil ' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 01, often' )
aAdd( aHlpEng, 'used for Ledger Account  ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 01, comunmente' )
aAdd( aHlpSpa, 'usada para la Cuenta Contable' )
PutHelp( "PNW_NIV01", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 02, comumente' )
aAdd( aHlpPor, 'usada para a Centro de Custo' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 02, often' )
aAdd( aHlpEng, 'used for Cost Center' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 02, comunmente' )
aAdd( aHlpSpa, 'usada para el Centro de Costo' )
PutHelp( "PNW_NIV02", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 03, comumente' )
aAdd( aHlpPor, 'usada para o Item da Conta Contábil' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 03, often' )
aAdd( aHlpEng, 'used for Ledger Account Item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 03, comunmente' )
aAdd( aHlpSpa, 'usada para el Item de la Cuenta Contable' )
PutHelp( "PNW_NIV03", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 04, comumente' )
aAdd( aHlpPor, 'usada para a Classe de Valor da Conta' )
aAdd( aHlpPor, 'Contábil ' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 04, often' )
aAdd( aHlpEng, 'used for Value Class of Ledger Account' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 04, comunmente' )
aAdd( aHlpSpa, 'usada para la Clase de Valor de la' )
aAdd( aHlpSpa, 'Cuenta Contable' )
PutHelp( "PNW_NIV04", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de saldo' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de saldo' )
PutHelp( "PNW_TPSALDO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Saldo diário. O valor é a soma' )
aAdd( aHlpPor, 'diária dos movimentos do rateio para um' )
aAdd( aHlpPor, 'determinado grupo de entidades' )
aAdd( aHlpPor, 'contábeis. ' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Saldo diario. El valor es la' )
aAdd( aHlpSpa, 'suma diaria de los movimientos de' )
aAdd( aHlpSpa, 'prorrateo para un determinado grupo de' )
aAdd( aHlpSpa, 'entidades contables.' )
PutHelp( "PNW_VLRSALD", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNX
aHlpPor := {}
aAdd( aHlpPor, 'Digite o Código do Bem' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform Assets Code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Digite el Codigo del Bien.' )
PutHelp( "PNX_CBASE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Rateio usado na movimentacao' )
aAdd( aHlpPor, 'do item da ficha de ativo' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of apportionment used in the' )
aAdd( aHlpEng, 'transaction of asset form item ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Prorrateo usado en el' )
aAdd( aHlpSpa, 'movimiento del item de la ficha de' )
aAdd( aHlpSpa, 'activo' )
PutHelp( "PNX_CODRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )	

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data do Saldo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter balance date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha del Saldo.' )
PutHelp( "PNX_DATA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Data da movimentacao da ficha de ativo' )
aAdd( aHlpPor, '(bem)' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of asset form transaction' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del movimiento de la ficha de' )
aAdd( aHlpSpa, 'activo (bien) ' )
PutHelp( "PNX_DTMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Identificação dos movimentos do bem' )
aHlpEng := {}
aAdd( aHlpEng, 'Identification of asset transactions' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificacion de los movimientos del' )
aAdd( aHlpSpa, 'bien' )
PutHelp( "PNX_IDMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o item.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el item.' )
PutHelp( "PNX_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Moedas a lançar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Currencies to be entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Monedas por registrar.' )
PutHelp( "PNX_MOEDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 01, comumente' )
aAdd( aHlpPor, 'usada para a Conta Contábil' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 01, often' )
aAdd( aHlpEng, 'used for Ledger Account' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 01, comunmente' )
aAdd( aHlpSpa, 'usada para la Cuenta Contable' )
PutHelp( "PNX_NIV01", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 02, comumente' )
aAdd( aHlpPor, 'usada para o Centro de Custo' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 02, often' )
aAdd( aHlpEng, 'used for Cost Center' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 02, comunmente' )
aAdd( aHlpSpa, 'usada para el Centro de Costo' )
PutHelp( "PNX_NIV02", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 03, comumente' )
aAdd( aHlpPor, 'usada para o Item da Conta Contábil' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 03, often' )
aAdd( aHlpEng, 'used for Ledger Account Item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 03, comunmente' )
aAdd( aHlpSpa, 'usada para el Item de la Cuenta Contable' )
PutHelp( "PNX_NIV03", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 04, comumente' )
aAdd( aHlpPor, 'usada para a Classe de Valor da Conta' )
aAdd( aHlpPor, 'Contábil' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 04, often' )
aAdd( aHlpEng, 'used for Value Class of Ledger Account' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 04, comunmente' )
aAdd( aHlpSpa, 'usada para la Clase de Valor de la Cuenta Contable' )
PutHelp( "PNX_NIV04", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Tipo de movimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter transfer type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Tipo de movimiento.' )
PutHelp( "PNX_OCORR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Revisao do rateio usado na movimentacao' )
aAdd( aHlpPor, 'do item da ficha de ativo' )
aHlpEng := {}
aAdd( aHlpEng, 'Review of apportionment used in the' )
aAdd( aHlpEng, 'transaction of asset form item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Prorrateo usado en el' )
aAdd( aHlpSpa, 'movimiento del item de la ficha de' )
aAdd( aHlpSpa, 'activo ' )
PutHelp( "PNX_REVISAO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'inclusão da sequência.' )
aHlpEng := {}
aAdd( aHlpEng, 'inclusion of sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'inclusion de la secuencia.' )
PutHelp( "PNX_SEQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do Rateio e revisao usada na' )
aAdd( aHlpPor, 'movimentacao do item da ficha de ativo' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of Apportionment and review' )
aAdd( aHlpEng, 'used in the transaction of asset form' )
aAdd( aHlpEng, 'item ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de Prorrateo y revision usada' )
aAdd( aHlpSpa, 'en el movimiento del item de la ficha de' )
aAdd( aHlpSpa, 'activo' )
PutHelp( "PNX_SEQUEN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'informe o Tipo de Ativo Fixo - ' )
aAdd( aHlpPor, '1=Aquisição; 2=Reavaliação; ' )
aAdd( aHlpPor, '3=Adiantamento; 4=Lei 8.200; ' )
aAdd( aHlpPor, '5= Reavaliação Negativa ' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform type of Fixed Assets - ' )
aAdd( aHlpEng, '1=Acquisition; 2=Revaluation; 3=Advance;' )
aAdd( aHlpEng, '4=Law 8.200; 5= Negative Revaluation' )
aHlpSpa := {}
aAdd( aHlpSpa, 'informe el Tipo de Activo Fijo - ' )
aAdd( aHlpSpa, '1=Adquisicion; 2=Reevaluacion; ' )
aAdd( aHlpSpa, '3=Anticipo; 4=Ley 8.200; ' )
aAdd( aHlpSpa, '5= Reevaluacion Negativa. ' )
PutHelp( "PNX_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Metodo de depreciacao usado na' )
aAdd( aHlpPor, 'movimentacao do item da ficha de ativo' )
aHlpEng := {}
aAdd( aHlpEng, 'Depreciation method used in the' )
aAdd( aHlpEng, 'transaction of asset form item ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Metodo de depreciacion usado en el' )
aAdd( aHlpSpa, 'movimiento del item de la ficha de' )
aAdd( aHlpSpa, 'activo ' )
PutHelp( "PNX_TPDEPR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'informar o Tipo de Saldo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter balance type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'informar elo Tipo de Saldo' )
PutHelp( "PNX_TPSALDO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Valor do movimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter transfer value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Valor del movimiento. ' )
PutHelp( "PNX_VALOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Base da movimentacao do item da' )
aAdd( aHlpPor, 'ficha de ativo ' )
aHlpEng := {}
aAdd( aHlpEng, 'Base Value of the transaction of asset' )
aAdd( aHlpEng, 'form item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor Base del movimiento del item de la' )
aAdd( aHlpSpa, 'ficha de activo' )
PutHelp( "PNX_VLRBASE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da movimentacao com a aplicacao do' )
aAdd( aHlpPor, 'percentual de rateio para o grupo de' )
aAdd( aHlpPor, 'entidades contabeis. ' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of transaction with application of' )
aAdd( aHlpEng, 'apportionment percentage for group of' )
aAdd( aHlpEng, 'accounting entities. ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del movimiento con la aplicacion' )
aAdd( aHlpSpa, 'del prorrateo para el grupo de entidades contables' )
PutHelp( "PNX_VLRMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )

//SNY
aHlpPor := {}
aAdd( aHlpPor, 'Data de saldo mensal. Isto significa que' )
aAdd( aHlpPor, 'a data informada é sempre do último dia' )
aAdd( aHlpPor, 'do mês' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of monthly balance. The date' )
aAdd( aHlpEng, 'entered is always the last day of the' )
aAdd( aHlpEng, 'month' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de saldo mensual. Ello significa' )
aAdd( aHlpSpa, 'que la fecha informada es siempre del' )
aAdd( aHlpSpa, 'ultimo dia del mes' )
PutHelp( "PNY_DTSALD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a filial do sistema.' )
aHlpEng := {}
aAdd( aHlpSpa, 'Informe la Sucursal del Sistema.' )
aHlpSpa := {}
aAdd( aHlpEng, 'Enter system branch.' )
PutHelp( "PNY_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'informe as moedas a lançarem o saldo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the currency to enter the balance.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'informe las monedas que emitiran el' )
aAdd( aHlpSpa, 'saldo.' )
PutHelp( "PNY_MOEDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 01, comumente' )
aAdd( aHlpPor, 'usada para a Conta Contábil ' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 01, often' )
aAdd( aHlpEng, 'used for Ledger Account ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 01, comunmente' )
aAdd( aHlpSpa, 'usada para la Cuenta Contable ' )
PutHelp( "PNY_NIV01", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 02, comumente' )
aAdd( aHlpPor, 'usada para o Centro de Custo ' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 02, often' )
aAdd( aHlpEng, 'used for Cost Center' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 02, comunmente' )
aAdd( aHlpSpa, 'usada para el Centro de Costo' )
PutHelp( "PNY_NIV02", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 03, comumente' )
aAdd( aHlpPor, 'usada para o Item da Conta Contábil ' )
aHlpEng := {}
aAdd( aHlpEng, 'Accounting entity of level 03, often' )
aAdd( aHlpEng, 'used for Ledger Account Item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entidad contable de nivel 03, comunmente' )
aAdd( aHlpSpa, 'usada para el Item de la Cuenta Contable' )
PutHelp( "PNY_NIV03", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade contabil de nível 04, comumente' )
aAdd( aHlpPor, 'usada para a Classe de Valor da Conta' )
aAdd( aHlpPor, 'Contábil ' )
aHlpEng := {}
aAdd( aHlpEng, 'Entidad contabel de nivel 04, comunmente' )
aAdd( aHlpEng, 'usada para la Clase de Valor de la' )
aAdd( aHlpEng, 'Cuenta Contable' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Accounting entity of level 04, often' )
aAdd( aHlpSpa, 'used for Value Class of Ledger Account' )
PutHelp( "PNY_NIV04", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Saldo' )
aHlpEng := {}
aAdd( aHlpEng, 'Balance Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de Saldo.' )
PutHelp( "PNY_TPSALDO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Saldo mensal. O valor é a soma' )
aAdd( aHlpPor, 'mensal dos movimentos do rateio para um' )
aAdd( aHlpPor, 'determinado grupo de entidades' )
aAdd( aHlpPor, 'contábeis. ' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of monthly balance. The value is' )
aAdd( aHlpEng, 'the monthly sum of apportionment' )
aAdd( aHlpEng, 'transactions for a certain group of' )
aAdd( aHlpEng, 'accounting entities.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Saldo mensual. El valor es la' )
aAdd( aHlpSpa, 'suma mensual de los movimientos del' )
aAdd( aHlpSpa, 'prorrateo para un determinado grupo de' )
aAdd( aHlpSpa, 'entidades contables. ' )
PutHelp( "PNY_VLRSALD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Entidades contábeis inconsistentes.' )
aHlpEng := {}
aAdd( aHlpEng, 'Non-consistent accounting entities.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Entes contables inconsistentes.' )
PutHelp( "PAFA011RATI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe entidades contábeis existentes.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter existing accounting entities.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe los entes contables existentes.' )
PutHelp( "SAFA011RATI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Houve inconsistência nas entidades do')
aAdd( aHlpPor, 'rateio gerado para o ativo imobilizado')
aAdd( aHlpPor, 'transferido.' )
aHlpEng := {}
aAdd( aHlpEng, 'There is inconsistence in apportionment')
aAdd( aHlpEng, 'entities generated for the fixed asset')
aAdd( aHlpEng, 'transferred.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Ocurrieron inconsistencias en las')
aAdd( aHlpSpa, 'entidades del prorrateo que se genero')
aAdd( aHlpSpa, 'para el activo fijo transferido.' )
PutHelp( "PAFA060RATI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'O rateio encontra-se bloqueado.')
aAdd( aHlpPor, 'Verifique as entidades do rateio e')
aAdd( aHlpPor, 'efetue as alterações necessárias para')
aAdd( aHlpPor, 'desbloqueá-lo.' )
aHlpEng := {}
aAdd( aHlpEng, 'The apportionment is blocked. Check')
aAdd( aHlpEng, 'apportionment entities and change what')
aAdd( aHlpEng, 'is necessary to unblock it.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'El prorrateo está bloqueado. Verifique')
aAdd( aHlpSpa, 'las entidades del prorrateo y efectue')
aAdd( aHlpSpa, 'las modificaciones necesarias para')
aAdd( aHlpSpa, 'desbloquearlo.' )
PutHelp( "SAFA060RATI", aHlpPor, aHlpEng, aHlpSpa, .T. )


//Tabela SNM
aHelpPor  := { "Informar o código"," Base do Bem.    "}              
aHelpEsp  := { "Informar el codigo"," Base del Bien. "}
aHelpEng  := { "Enter Asst Base code.  "}
PutSX1Help(   "PNM_CBASE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o centro de ","custo da depreciação"," acumulada.   "}              
aHelpEsp  := { "Informe el centro de ","costo de la depreciacion"," acumulada."}
aHelpEng  := { "Enter cost center of"," accrued depreciation.    "}
PutSX1Help(   "PNM_CCCDEP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o centro de ","custo da correção monetária"," da depreciação.    "}              
aHelpEsp  := { "Informe el centro de"," costo de la correccion ","monetaria de"," la depreciacion.  "}
aHelpEng  := { "Enter cost center of ","depreciation indexation. "}
PutSX1Help(   "PNM_CCCDES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o centro de ","custo da correção"," monetária do bem.  "}              
aHelpEsp  := { "Informe el centro de"," costo de la correccion ","monetaria del bien.   "}
aHelpEng  := { "Enter cost center of ","asset indexation.   "}
PutSX1Help(   "PNM_CCCORR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o centro de custo"," de despesa de depreciação"," do bem.   "}              
aHelpEsp  := { "Informe el centro de costo ","de gasto de depreciacion ","del bien.  "}
aHelpEng  := { "Enter cost center of asset's"," depreciation expense."}
PutSX1Help(   "PNM_CCDESP",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe a conta contábil"," do bem.  "}              
aHelpEsp  := { "Informe la cuenta contable"," del bien.    "}
aHelpEng  := { "Enter cost center of asset's"," depreciation expense."}
PutSX1Help(   "PNM_CCONTAB",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe a conta de correção ","monetária do bem.   "}              
aHelpEsp  := { "Informe la cuenta de correccion"," monetaria del bien. "}
aHelpEng  := { "Enter the asset's indexation"," account. "}
PutSX1Help(   "PNM_CCORREC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe o código do centro de"," custo referente a despesa"," da depreciação.    "}              
aHelpEsp  := { "Informe el codigo del centro ","de costo referente a gasto"," de la depreciacion.   "}
aHelpEng  := { "Enter cost center code regarding ","depreciation expense.  "}
PutSX1Help(   "PNM_CCUSTO",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe a conta de ","depreciação acumulada. "}              
aHelpEsp  := { "Informe la cuenta de"," depreciacion acumulada.  "}
aHelpEng  := { "Enter accumulated ","depreciation account.  "}
PutSX1Help(   "PNM_CDDEPR",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe a conta de"," despesa de depreciação.   "}              
aHelpEsp  := { "Informe la cuenta de"," gasto de depreciacion.  "}
aHelpEng  := { "Enter depreciation"," expense account."}
PutSX1Help(   "PNM_CDEPREC",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informe a conta da"," correção monetária da ","depreciação. "}              
aHelpEsp  := { "Informe la cuenta"," de la correccion monetaria"," de la depreciacion."}
aHelpEng  := { "Enter depreciation ","indexation account.   "}
PutSX1Help(   "PNM_CDESP",aHelpPor,aHelpEng,aHelpEsp,.T.)	

aHelpPor  := { "Informar o código"," do histórico da ","rejeição.  "}              
aHelpEsp  := { "Informar el codigo ","del historial del ","rechazo. "}
aHelpEng  := { "Enter decline history"," code. "}
PutSX1Help(   "PNM_CDHREJ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código do"," histórico da solicitação.  "}              
aHelpEsp  := { "Informar el codigo del"," historial de la solicitud.   "}
aHelpEng  := { "Enter code of request ","history.   "}
PutSX1Help(   "PNM_CDHSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o tipo de classificação ","para documento de entrada.   "}              
aHelpEsp  := { "Informar el tipo de clasificacion ","para documento de entrada.  "}
aHelpEng  := { "Enter type of classification ","for inflow document.  "}
PutSX1Help(   "PNM_CLASNFE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código do cliente."}              
aHelpEsp  := { "Informar el codigo del cliente. "}
aHelpEng  := { "Enter customer code. "}
PutSX1Help(   "PNM_CLIENTE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a classe de valor do bem."}              
aHelpEsp  := { "Informe la clase de valor del bien."}
aHelpEng  := { "Enter type of asset value. "}
PutSX1Help(   "PNM_CLVLBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a Classe de Valor ","da depreciação acumulada. "}              
aHelpEsp  := { "Informe la Clase de Valor ","de la depreciacion acumulada.      "}
aHelpEng  := { "Enter Value Class of accumulated"," depreciation. "}
PutSX1Help(   "PNM_CLVLCDE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a classe de valor da"," correção monetária do bem.   "}              
aHelpEsp  := { "Informe la clase de valor de"," la correccion monetaria del bien."}
aHelpEng  := { "Enter value class of asset"," indexation.  "}
PutSX1Help(   "PNM_CLVLCOR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a Classe de Valor da"," despesa de depreciação"," do bem.   "}              
aHelpEsp  := { "Informe la Clase de Valor del ","gasto de depreciacion ","del bien.    "}
aHelpEng  := { "Enter Value Class of asset"," depreciation expense. "}
PutSX1Help(   "PNM_CLVLDEP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a Classe de Valor"," da correção monetária"," da depreciação.  "}              
aHelpEsp  := { "Informe la Clase de valor ","de la correccion monetaria"," de la depreciacion.     "}
aHelpEng  := { "Enter Value Class of ","depreciation indexation.   "}
PutSX1Help(   "PNM_CLVLDES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código da ","solicitação.   "}              
aHelpEsp  := { "Informar el codigo de"," la solicitud. "}
aHelpEng  := { "Enter request code.    "}
PutSX1Help(   "PNM_CODIGO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a condição ","de pagamento.  "}              
aHelpEsp  := { "Informe la condicion ","de pago. "}
aHelpEng  := { "Enter payment term.  "}
PutSX1Help(   "PNM_CONDPG",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o centro de"," custo do bem.       "}              
aHelpEsp  := { "Informe el centro de"," costo del bien.  "}
aHelpEng  := { "Enter asset's cost center.  "}
PutSX1Help(   "PNM_CUSTBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a data da"," solicitação.    "}              
aHelpEsp  := { "Informar la fecha de"," la solicitud.     "}
aHelpEng  := { "Enter request date.   "}
PutSX1Help(   "PNM_DATSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a descrição do Bem. "}              
aHelpEsp  := { "Informar la descripción del Bien. "}
aHelpEng  := { "Enter Assets Description   "}
PutSX1Help(   "PNM_DESCBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a data da"," aprovação/rejeição. "}              
aHelpEsp  := { "Informar la fecha de ","la aprobacion/rechazo.  "}
aHelpEng  := { "Enter date of approval/decline.   "}
PutSX1Help(   "PNM_DTAPVRE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a data efetiva"," da baixa."}              
aHelpEsp  := { "Informar a fecha efectiva ","de la baja.  "}
aHelpEng  := { "Enter actual date of write-off. "}
PutSX1Help(   "PNM_DTBAIXA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a filial para onde ","o bem será transferido. "}              
aHelpEsp  := { "Informar la sucursal para ","donde se transferira el bien.  "}
aHelpEng  := { "Enter branch where asset"," is transferred to."}
PutSX1Help(   "PNM_FILDEST",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe a filial do sistema. "}              
aHelpEsp  := { "Informe la sucursal del sistema. "}
aHelpEng  := { "Enter the system branch."}
PutSX1Help(   "PNM_FILIAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar se deseja ou ","não gerar a Nota Fiscal. "}              
aHelpEsp  := { "Informar si se desea o ","no generar la Factura."}
aHelpEng  := { "Inform if you wish to ","generate Tax Invoice or not.   "}
PutSX1Help(   "PNM_GERANF",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor  := { "Informar o código do ","grupo destino do Bem.  "}              
aHelpEsp  := { "Informar el codigo del"," grupo destino del Bien.  "}
aHelpEng  := { "Enter code of Asset"," destination group. "}
PutSX1Help(   "PNM_GRUPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o histórico da rejeição."," Inclua detalhes que facilitem a"," identificação do motivo da rejeição",". Estas informações serão enviadas ","ao solicitante.    "}              
aHelpEsp  := { "Informar el historial del rechazo."," Incluya detalles que faciliten ","la identificacion del motivo del rechazo",". Esta informacion se enviaran"," al solicitante.     "}
aHelpEng  := { "Enter decline history. Add details"," to enable identification of decline ","reason. This information is sent to"," requestor.   "}
PutSX1Help(   "PNM_HISTREJ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o histórico da solicitação."," Inclua detalhes que ","facilitem no momento"," da aprovação. Estas"," informações serão enviadas ","ao responsável pelo Ativo"," Imobilizado.      "}              
aHelpEsp  := { "Informar el historial de la solicitud."," Incluya detalles que"," faciliten en el"," momento de la aprobacion."," Esta informacion se enviara ","al responsable por el ","Activo Inmovilizado.  "}
aHelpEng  := { "Enter request history. Add details ","enabling approving"," moment. This ","information is sent to the"," person in charge of the"," Fixed Asset.  "}
PutSX1Help(   "PNM_HISTSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a hora ","da solicitação. "}              
aHelpEsp  := { "Informar la hora ","de la solicitud. "}
aHelpEng  := { "Enter request time.   "}
PutSX1Help(   "PNM_HORSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a hora da"," Aprovação/Rejeição."}              
aHelpEsp  := { "Informar la hora de ","la Aprobacion/Rechazo. "}
aHelpEng  := { "Enter time of approval/decline.  "}
PutSX1Help(   "PNM_HRAPVRE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o Item"," Contábil do bem.  "}              
aHelpEsp  := { "Informe el Item ","Contable del bien.  "}
aHelpEng  := { "Enter Accounting"," Item of asset. "}
PutSX1Help(   "PNM_ITBEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o item contábil ","da depreciação acumulada."}              
aHelpEsp  := { "Informe el item contable"," de la depreciacion acumulada.  "}
aHelpEng  := { "Enter accounting item of ","accumulated depreciation. "}
PutSX1Help(   "PNM_ITCDEP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o item contábil da"," correção monetária da ","depreciação.  "}              
aHelpEsp  := { "Informe el Item Contable de ","la correccion monetaria"," de la depreciacion.     "}
aHelpEng  := { "Enter Accounting Item of asset ","indexation. "}
PutSX1Help(   "PNM_ITCDES",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o Item Contábil da"," correção monetária do bem."}              
aHelpEsp  := { "Informe el Item Contable de"," la correccion monetaria"," del bien."}
aHelpEng  := { "Enter Accounting Item of"," asset indexation. "}
PutSX1Help(   "PNM_ITCORR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o item contábil ","da despesa de depreciação"," do bem. "}              
aHelpEsp  := { "Informe el item contable ","del gasto de depreciacion ","del bien.   "}
aHelpEng  := { "Enter accounting item of"," asset expense. "}
PutSX1Help(   "PNM_ITDESP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código ","do Item do Bem.  "}              
aHelpEsp  := { "Informar el codigo ","del Item del Bien. "}
aHelpEng  := { "Indicate code of ","asset item "}
PutSX1Help(   "PNM_ITEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o código do","local do Bem.  "}              
aHelpEsp  := { "Informe el codigo ","del lugar del Bien. "}
aHelpEng  := { "Enter code of asset"," location. "}
PutSX1Help(   "PNM_LOCAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código"," da loja do cliente."}              
aHelpEsp  := { "Informar el codigo ","de la tienda del cliente.  "}
aHelpEng  := { "Enter code of customer ","store. "}
PutSX1Help(   "PNM_LOJA ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o motivo da baixa. "}              
aHelpEsp  := { "Informe el motivo de la baja."}
aHelpEng  := { "Enter write-off reason. "}
PutSX1Help(   "PNM_MOTBX",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o nome do ","usuário aprovador. "}              
aHelpEsp  := { "Informar el nombre"," del usuario aprobador.  "}
aHelpEng  := { "Enter name of approving ","user. "}
PutSX1Help(   "PNM_NMUSAPV",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o nome do usuário ","solicitante. "}              
aHelpEsp  := { "Informar el nombre del"," usuario solicitante."}
aHelpEng  := { "Enter name of requesting user. "}
PutSX1Help(   "PNM_NMUSSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o número da ","Nota Fiscal de Saída. "}              
aHelpEsp  := { "Informar el numero de"," l Factura de Salida. "}
aHelpEng  := { "Enter Outflow Tax"," Invoice number.  "}
PutSX1Help(   "PNM_NOTA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Percentual do bem ","a ser baixado."}              
aHelpEsp  := { "Porcentaje del bien"," por darse de baja."}
aHelpEng  := { "Percentage of asset ","to be written-off."}
PutSX1Help(   "PNM_PERCBX",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Quantidade da baixa."," O valor será proporcionalizado ","pela quantidade baixada.   "}              
aHelpEsp  := { "Cantidad de baja. El ","valor sera proporcionalizado"," por la cantidad dada de baja."}
aHelpEng  := { "Write-off amount. ","Value is proportional to the"," amount written off."}
PutSX1Help(   "PNM_QTDBX",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a série da ","Nota Fiscal de saída. "}              
aHelpEsp  := { "Informar la serie de ","la Factura de salida.      "}
aHelpEng  := { "Enter Outflow Tax ","Invoice series. "}
PutSX1Help(   "PNM_SERIE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Situação da solicitação ","atualmente.  "}              
aHelpEsp  := { "Situacion de la","solicitud actualmente.  "}
aHelpEng  := { "Current request"," status.  "}
PutSX1Help(   "PNM_SITSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a TES da ","Nota Fiscal de entrada.   "}              
aHelpEsp  := { "Informar el TES de ","la Factura de entrada.  "}
aHelpEng  := { "Enter inflow TES Tax ","Invoice.  "}
PutSX1Help(   "PNM_TESNFE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar a TES da"," Nota Fiscal de saída. "}              
aHelpEsp  := { "Informar la serie de"," la Factura de salida.  "}
aHelpEng  := { "Enter Outflow Tax ","Invoice TES.   "}
PutSX1Help(   "PNM_TESNFS",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o tipo do"," Ativo."}              
aHelpEsp  := { "Informar el codigo"," del Activo.   "}
aHelpEng  := { "Enter type of asset.   "}
PutSX1Help(   "PNM_TIPO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Tipo de solicitação."}              
aHelpEsp  := { "Tipo de solicitud.  "}
aHelpEng  := { "Request type.   "}
PutSX1Help(   "PNM_TIPOSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o nome do"," usuário aprovador. "}              
aHelpEsp  := { "Informar el nombre ","del usuario aprobador."}
aHelpEng  := { "Enter name of"," approving user. "}
PutSX1Help(   "PNM_USRAPV",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informar o código do"," usuário solicitante."}              
aHelpEsp  := { "Informar el codigo del"," usuario solicitante.   "}
aHelpEng  := { "Enter code of requesting ","user. "}
PutSX1Help(   "PNM_USRSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o valor da baixa.  "}              
aHelpEsp  := { "Informe el valor de la baja     "}
aHelpEng  := { "Enter write-off value.  "}
PutSX1Help(   "PNM_VLRBAIX",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informe o valor de ","venda do ativo.  "}              
aHelpEsp  := { "Informe el valor de ","venta del activo.   "}
aHelpEng  := { "Enter value of"," asset sales.  "}
PutSX1Help(   "PNM_VLVENDA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Rastreabilidade"," do Workflow.  "}              
aHelpEsp  := { "Trazabilidad del ","Workflow.   "}
aHelpEng  := { "Workflow Traceability  "}
PutSX1Help(   "PNM_WFID",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Código do produto relacionado"," ao bem para geração ","de documento fiscal.        "}              
aHelpEsp  := { "Codigo del producto relacionado ","al bien para generacion ","de documento fiscal.    "}
aHelpEng  := { "Code of the product associated"," with the asset to generate ","tax document.   "}
PutSX1Help(   "PN1_PRODUTO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Flag de marcação"}              
aHelpEsp  := { "Flag de marcacion    "}
aHelpEng  := { "Markup Flag  "}
PutSX1Help(   "PN1_OK",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor  := { "Espécie do documento"," de entrada que originou"," o ativo fixo."}              
aHelpEsp  := {	"Especie del documento"," de entrada que origino"," el activo fijo.  "}
aHelpEng  := {	"Type of inflow document"," which generated the","fixed asset. "}
PutSX1Help(   'PN1_NFESPEC',aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Item do documento de ","entrada que"," originou o"," ativo fixo."}              
aHelpEsp  := {	"Item del documento ","de entrada ","que origino el ","activo fijo."}
aHelpEng  := {	"Item of inflow"," document which"," generated the","fixed asset."}
PutSX1Help(   "PN1_NFITEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor  := { "Informações sobre ativo ","imobilizado atualizado"," através da inclusão"," deste documento."}              
aHelpEsp  := {	"Informacion sobre activo ","fijo actualizado a"," traves de la ","inclusion de este documento"}
aHelpEng  := {	"Information about fixed"," assets updated by ","adding this"," document."}
PutSX1Help(   "PD2_CBASEAF",aHelpPor,aHelpEng,aHelpEsp,.T.)

If cPaisLoc == "PTG"
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpPor, 'Numero da Guia de abate gerado pela ')
	aAdd( aHlpPor, 'baixa de ativos com motivo EXTRAVIO e')
	aAdd( aHlpPor, 'OBSOLESCENCIA.')	
	aAdd( aHlpEng, 'Guide Number of abate generated by the ') 
	aAdd( aHlpEng, 'asset sale using reason LOST and       ')
	aAdd( aHlpEng, 'obsolescence.                          ')

	aAdd( aHlpSpa, 'Número de guía de la abate de la venta ')
	aAdd( aHlpSpa, 'de activos con razón perdida y la      ')
	aAdd( aHlpSpa, 'obsolescencia.                          ')
	PutHelp( "PN3_SEQBX", aHlpPor, aHlpEng, aHlpSpa, .T. )
EndiF

//PROCESSO DE AJUSTE AO VALOR JUSTO POSITIVO/NEGATIVO SOCIETARIO
aHelpPor :=	{"Código base dos bens para o início do","intervalo para seleção"}
aHelpEsp := {"Codigo base de los bienes para el inicio","del intervalo para seleccion"}
aHelpEng := {"Base asset code for selection range","start."}
PutHelp( "P.AFA38501.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código base dos bens para o final do","intervalo para seleção"}
aHelpEsp := {"Codigo base de los bienes para el final","del intervalo para seleccion"}
aHelpEng := {"Base asset code for selection range end."}
PutHelp( "P.AFA38502.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Item dos bens para o início do intervalo","para seleção"}
aHelpEsp := {"Item de los bienes para el inicio del","intervalo para seleccion"}
aHelpEng := {"Asset item for selection range start."}
PutHelp( "P.AFA38503.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Item dos bens para o final do intervalo","para seleção"}
aHelpEsp := {"Item de los bienes para el final del","intervalo para seleccion"}
aHelpEng := {"Asset item for selection range end."}
PutHelp( "P.AFA38504.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código do grupo de bens para o início do","intervalo para seleção"}
aHelpEsp := {"Codigo del grupo de bienes para el","inicio del intervalo para seleccion"}
aHelpEng := {"Asset group code for selection range","start."}
PutHelp( "P.AFA38505.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Código do grupo de bens para o final do","intervalo para seleção"}
aHelpEsp := {"Codigo del grupo de bienes para el final","del intervalo para seleccion"}
aHelpEng := {"Asset group code for selection range","end."}
PutHelp( "P.AFA38506.", aHelpPor, aHelpEng, aHelpEsp, .T. )	

aHelpPor :=	{"Centro de custo para o início do","intervalo para seleção"}
aHelpEsp := {"Centro costo para el inicio del","intervalo para seleccion"}
aHelpEng := {"Cost Center for selection range","start."}
PutHelp( "P.AFA38507.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Centro de custo dos bens para o final do","intervalo para seleção"}
aHelpEsp := {"Centro costo de los bienes para el","final del intervalo para seleccion"}
aHelpEng := {"Cost Center for selection range","end."}
PutHelp( "P.AFA38508.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Conta contábil para o início do","intervalo para seleção"}
aHelpEsp := {"Cuenta contable para el inicio del","intervalo para seleccion"}
aHelpEng := {"Ledger account for selection range","start."}
PutHelp( "P.AFA38509.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Conta contábil dos bens para o final do","intervalo para seleção"}
aHelpEsp := {"Cuenta contable de los bienes para el","final del intervalo para seleccion"}
aHelpEng := {"Asset ledger account for selection range","end."}
PutHelp( "P.AFA38510.", aHelpPor, aHelpEng, aHelpEsp, .T. )

aHelpPor :=	{"Informe a data de aquisição inicial."}                           
aHelpEng :=	{"Enter the initial purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición"," inicial."}
PutHelp("P.AFA38511.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor :=	{"Informe a data de aquisição final."}                           
aHelpEng :=	{"Enter the final purchase date."}
aHelpEsp :=	{"Informe la fecha de adquisición final."}
PutHelp("P.AFA38512.",aHelpPor,aHelpEng,aHelpEsp)

//--------------------------------------------------
// AFA060C - Cancelamento da transferência do Ativo
//--------------------------------------------------
aHelpPor	:= {'Código inicial do intervalo dos códigos'	,'a serem considerados na seleção dos'	,'ativos.'						}
aHelpEsp	:= {'Codigo inicial del intervalo de los'		,'codigos que se consideraran en la'	,'seleccion de los activos.'	}
aHelpEng	:= {'Start code of the code interval to be'		,'considered on asset selection.'										}
PutHelp("P.AFA060C01.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Item inicial do intervalo dos itens a'		,'serem considerados na seleção dos'		,'ativos.'		}
aHelpEsp	:= {'Item inicial del intervalo de los items'	,'que se consideraran en la seleccion de'	,'los activos.'	}
aHelpEng	:= {'Start item of the item interval to be'		,'considered on asset selection.'							}
PutHelp("P.AFA060C02.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Código final do intervalo dos códigos a'	,'serem considerados na seleção dos'	,'ativos.'						}
aHelpEsp	:= {'Codigo final del intervalo de los'			,'codigos que se consideraran en la'	,'seleccion de los activos.'	}
aHelpEng	:= {'End code of the code interval to be'		,'considered on asset selection.'										}
PutHelp("P.AFA060C03.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Item final do intervalo dos itens a'	,'serem considerados na seleção dos'		,'ativos.'		}
aHelpEsp	:= {'Item final del intervalo de los items'	,'que se consideraran en la seleccion de'	,'los activos.'	}
aHelpEng	:= {'End item of the item interval to be'	,'considered on asset selection.'							}
PutHelp("P.AFA060C04.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Código inicial do intervalo dos grupos'	,'de bens a serem considerados na seleção'	,'dos ativos.'					}
aHelpEsp	:= {'Codigo inicial del intervalo de los'		,'grupos de bienes que se consideraran en'	,'la seleccion de los activos.'	}
aHelpEng	:= {'Start code of the asset group interval'	,'to be considered on asset selection.'										}
PutHelp("P.AFA060C05.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Código final do intervalo dos grupos de'	,'bens  a serem considerados na seleção'	,'dos ativos.'					}
aHelpEsp	:= {'Codigo final del intervalo de los grupos'	,'de bienes que se consideraran en la'		,'seleccion de los activos.'	}
aHelpEng	:= {'End code of the asset group interval to'	,'be considered on asset selection.'										}
PutHelp("P.AFA060C06.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Define se os lançamentos contábeis serão'	,'exibidos.'	}
aHelpEsp	:= {'Define si los asientos contables se'		,'mostraran.'	}
aHelpEng	:= {'Indicates if accounting entries are'		,'displayed.'	}
PutHelp("P.AFA060C07.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Indica se os lançamentos devem ser'	,'aglutinados em uma única linha, caso as'	,'contas, centro de custo, item e classe'	,'de valor sejam iguais nos lançamentos'	,'efetuados.'	}
aHelpEsp	:= {'Indica si los asientos deben ser'		,'agrupados en una sola linea, si las'		,'cuentas, centro de costo, item y clase'	,'de valor son iguales en los asientos'	,'efectuados.'		}
aHelpEng	:= {'Indicates whether entries must be'		,'grouped in a single line, in case the'	,'accounts, cost center, item and value'	,'class are equal in the entries made.'						}
PutHelp("P.AFA060C08.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Selecione o tipo de transferência para'		,'realizar o cancelamento.'	}
aHelpEsp	:= {'Seleccione el tipo de transferencia para'	,'realizar la anulacion.'	}
aHelpEng	:= {'Select type of transfer to proceed'			,'cancellation.'				}
PutHelp("P.AFA060C09.",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Código do ativo de origem para o'		,'processo de transferência entre filiais.'	,'Campo composto do código do bem, da'		,'barra vertical e o código do item.'						}
aHelpEsp	:= {'Codigo del activo de origen para el'	,'proceso de transferencia entre'			,'sucursales. Campo compuesto del codigo'	,'del bien, de la barra vertical y del','codigo del item.'	}
aHelpEng	:= {'Origin asset code for the transfer'	,'process within branches. Field comprised'	,'by asset code, vertical bar and item'		,'code.'													}
PutHelp("PN3_ATVORIG",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Hora processada.'}
aHelpEsp	:= {'Hora processada.'}
aHelpEng	:= {'Processed hour.'}
PutHelp("PN4_HORA",aHelpPor,aHelpEng,aHelpEsp)

aHelpPor	:= {'Define se deve enviar os valores","depreciados quando integrado com o PIMS.'}
aHelpEsp	:= {'Define si debe enviar los valores","depreciados cuando integrado con el PIMS.'}
aHelpEng	:= {'It defines whether to send depreciated","values when integrated to PIMS.'}
PutHelp("PN3_INTP",aHelpPor,aHelpEng,aHelpEsp)

//--------------------------------------------------
// AFA060D - Tipo da transferência do Ativo
//--------------------------------------------------
aHelpPor :=	{"Define o tipo de transferencia"," do ativo a ser realizada.    ","Fisica: somente entre filiais ","Contabil: somente entre contas"," Ambas: realiza transferencia ","MANUAL entre filiais e contas ","contabeis                     "} 
aHelpEsp :=	{"Establece el tipo de          ","transferencia de activos a    ","realizar. La Transferencia    ","Física: sólo entre ramas.     ","Transferencia de Contabilidad:"," sólo entre cuentas. Ambos:   ","MANUAL realiza transferencia  ","entre sucursales y cuentas  ","financieras                   "}
aHelpEng :=	{"Sets the type of asset        ","transfer to be performed.     ","Physical Transfer: only       ","between branches. Accounting  ","Transfer: only between        ","accounts. Both: MANUAL        ","performs transfer between     ","branches and financial      ","accounts                      "}
PutHelp( "P.AFA060D01.", aHelpPor, aHelpEng, aHelpEsp)

cTexto := "Atualizados os helps de campos das tabelas: "+cAlias+CRLF

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AtfTamSXG ³ Autor ³ Totvs                 ³ Data ³ 03/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para obter o tamanho padrao do campo conforme SXG.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao ATF                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtfTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
DbSetOrder( 1 )

If DbSeek( cGrupo )
	nTamPad := SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Reordena    ºAutor  ³Microsiga         º Data ³  04/29/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Reordena os campos da tabela SN1, para que o N1_GRUPO seja  º±±
±±º          ³o primeiro campo da lista.                                  º±±
±±º          ³FNC 000000288542010                                         º±±
±±º          ³					                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reordena()

Local aCampos := {}
Local nX
Local nLen

SX3->(DbSetOrder(1)) // X3_ARQUIVO+X3_ORDEM
If SX3->(DbSeek("SN102")) .And. Alltrim(SX3->X3_CAMPO) # "N1_GRUPO"
	SX3->(DbSeek("SN1"))
	While SX3->X3_ARQUIVO == "SN1"
		Aadd(aCampos, { SX3->X3_ORDEM, Alltrim(SX3->X3_CAMPO) } )
		SX3->(DbSkip())
	End

	nLen := 	Len(aCampos)

	For nX := nLen To 1 Step -1
		If !(aCampos[nX,2] $ "N1_FILIAL#N1_CBASE#N1_ITEM#N1_GRUPO#N1_PATRIM")
			aCampos[nX,1] := Soma1(aCampos[nX,1])
		Else
			Do Case
			Case 	aCampos[nX,2] == "N1_FILIAL"
				aCampos[nX,1] := "01"
			Case 	aCampos[nX,2] == "N1_GRUPO"
				aCampos[nX,1] := "02"
			Case 	aCampos[nX,2] == "N1_PATRIM"
				aCampos[nX,1] := "03"
			Case 	aCampos[nX,2] == "N1_CBASE"
				aCampos[nX,1] := "04"
			Case 	aCampos[nX,2] == "N1_ITEM"
				aCampos[nX,1] := "05"	
			EndCase			
		Endif	
	Next
	cOrdem := "01"
	aSort(aCampos,,,{|x,y| x[1] < y[1]})
	For nX := 1 To nLen
		aCampos[nX,1] := cOrdem
		cOrdem := Soma1(cOrdem)
	Next
	SX3->(DbSetOrder(2))
	For nX := 1 To nLen
		SX3->(DbSeek(aCampos[nX,2]))
		RecLock("SX3",.F.)
		SX3->X3_ORDEM := aCampos[nX,1]
		MsUnlock()
	Next
Endif
   
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ATFAtuSXG ³ Autor ³ --------------------- ³ Data ³ 18/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXG                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAATF                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFAtuSXG()
Local aSXG   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXG   := .F.

aEstrut:= { "XG_GRUPO","XG_DESCRI","XG_DESSPA","XG_DESENG","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"}
			
AADD(aSXG,{"058","Local do bem","Local del bien","Asset Location",12,6,6,"@!"})

ProcRegua(Len(aSXG))

dbSelectArea("SXG")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXG)
	If !Empty(aSXG[i][1])
		If !MsSeek(Padr(aSXG[i,1],Len(SXG->XG_GRUPO)))
			lSXG := .T.
			If !(aSXG[i,1]$cAlias)
				cAlias += aSXG[i,1]+"/"
			EndIf
			
			RecLock("SXG",.T.)
			
			For j:=1 To Len(aSXG[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXG[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0074)//"Atualizando grupo de campos"
		EndIf
	EndIf
Next i

If lSXG
	cTexto := STR0075+cAlias+CRLF //"Grupo de campos atualizados: "
EndIf

Return cTexto



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFORDESN3ºAutor  ³Jair Ribeiro        º Data ³  06/17/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Reordena os campos da tabela SN3                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFORDESN3()

Local aSX3area 		:= {}
Local aCposOb		:= {}		//Campos cuja ordem deve ser obrigatoriamente a mesma do dicionário de dados padrão (AtuSX)
Local aN3matriz		:= {}		//Campos e ordens do dicionário de dados padrão (AtuSX)
Local aCposUs		:= {}		//Campos de usuário (customizados)
Local aCposSis		:= {}		//Campos do sistema encontrados no array matriz
Local aCposSisX		:= {}		//Campos do sistema não encontrados no array matriz
Local aN3ordem		:= {}		//Campos ordenados e que serão usados como padrão para ordenação no SX3
Local nPos			:= 0
Local lReordena		:= .F.
Local nX			:= 0
Local nY			:= 0

//Ordem obrigatória
AADD(aCposOb, { "01", "N3_FILIAL" 	})
AADD(aCposOb, { "02", "N3_CBASE"	})
AADD(aCposOb, { "03", "N3_ITEM" 	})
AADD(aCposOb, { "04", "N3_TIPO" 	})
AADD(aCposOb, { "05", "N3_TIPREAV" 	})
AADD(aCposOb, { "06", "N3_BAIXA"	})
AADD(aCposOb, { "07", "N3_HISTOR" 	})
AADD(aCposOb, { "08", "N3_TPSALDO" 	})
AADD(aCposOb, { "09", "N3_TPDEPR" 	})

//Matriz dos campos do dicionário de dados padrão (AtuSX)
//Ao criar um campo novo, adicione-o ao array
AADD(aN3matriz, { "01", "N3_FILIAL"		})
AADD(aN3matriz, { "02", "N3_CBASE"		})
AADD(aN3matriz, { "03", "N3_ITEM" 		})
AADD(aN3matriz, { "04", "N3_TIPO"  		})
AADD(aN3matriz, { "05", "N3_TIPREAV" 	})
AADD(aN3matriz, { "06", "N3_BAIXA" 		})
AADD(aN3matriz, { "07", "N3_HISTOR" 	})
AADD(aN3matriz, { "08", "N3_TPSALDO" 	})
AADD(aN3matriz, { "09", "N3_TPDEPR" 	})
AADD(aN3matriz, { "10", "N3_CCONTAB"	})
AADD(aN3matriz, { "11", "N3_CUSTBEM"	})
AADD(aN3matriz, { "12", "N3_CDEPREC"	})
AADD(aN3matriz, { "13", "N3_CCUSTO"		})
AADD(aN3matriz, { "14", "N3_CCDEPR"		})
AADD(aN3matriz, { "15", "N3_CDESP"		})
AADD(aN3matriz, { "16", "N3_CCORREC"	})
AADD(aN3matriz, { "17", "N3_NLANCTO"	})
AADD(aN3matriz, { "18", "N3_DLANCTO"	})
AADD(aN3matriz, { "19", "N3_DINDEPR"	})
AADD(aN3matriz, { "20", "N3_FIMDEPR"	})
AADD(aN3matriz, { "21", "N3_DEXAUST"	})
AADD(aN3matriz, { "22", "N3_VORIG1"		})
AADD(aN3matriz, { "23", "N3_TXDEPR1"	})
AADD(aN3matriz, { "24", "N3_VORIG2"		})
AADD(aN3matriz, { "25", "N3_TXDEPR2"	})
AADD(aN3matriz, { "26", "N3_VORIG3"		})
AADD(aN3matriz, { "27", "N3_TXDEPR3"	})
AADD(aN3matriz, { "28", "N3_VORIG4"		})
AADD(aN3matriz, { "29", "N3_TXDEPR4"	})
AADD(aN3matriz, { "30", "N3_VORIG5"		})
AADD(aN3matriz, { "31", "N3_TXDEPR5"	})
AADD(aN3matriz, { "32", "N3_VRCBAL1"	})
AADD(aN3matriz, { "33", "N3_VRDBAL1"	})
AADD(aN3matriz, { "34", "N3_VRCMES1"	})
AADD(aN3matriz, { "35", "N3_VRDMES1"	})
AADD(aN3matriz, { "36", "N3_VRCACM1"	})
AADD(aN3matriz, { "37", "N3_VRDACM1"	})
AADD(aN3matriz, { "38", "N3_VRDBAL2"	})
AADD(aN3matriz, { "39", "N3_VRDMES2"	})
AADD(aN3matriz, { "40", "N3_VRCACM2"	})
AADD(aN3matriz, { "41", "N3_VRDACM2"	})
AADD(aN3matriz, { "42", "N3_VRDBAL3"	})
AADD(aN3matriz, { "43", "N3_VRDMES3"	})
AADD(aN3matriz, { "44", "N3_VRCACM3"	})
AADD(aN3matriz, { "45", "N3_VRDACM3"	})
AADD(aN3matriz, { "46", "N3_VRDBAL4"	})
AADD(aN3matriz, { "47", "N3_VRDMES4"	})
AADD(aN3matriz, { "48", "N3_VRCACM4"	})
AADD(aN3matriz, { "49", "N3_VRDACM4"	})
AADD(aN3matriz, { "50", "N3_VRDBAL5"	})
AADD(aN3matriz, { "51", "N3_VRDMES5"	})
AADD(aN3matriz, { "52", "N3_VRCACM5"	})
AADD(aN3matriz, { "53", "N3_VRDACM5"	})
AADD(aN3matriz, { "54", "N3_INDICE1"	})
AADD(aN3matriz, { "55", "N3_INDICE2"	})
AADD(aN3matriz, { "56", "N3_INDICE3"	})
AADD(aN3matriz, { "57", "N3_INDICE4"	})
AADD(aN3matriz, { "58", "N3_INDICE5"	})
AADD(aN3matriz, { "59", "N3_AQUISIC"	})
AADD(aN3matriz, { "60", "N3_DTBAIXA"	})
AADD(aN3matriz, { "61", "N3_VRCDM1"		})
AADD(aN3matriz, { "62", "N3_VRCDB1"		})
AADD(aN3matriz, { "63", "N3_VRCDA1"		})
AADD(aN3matriz, { "64", "N3_VRCDA2"		})
AADD(aN3matriz, { "65", "N3_VRCDA3"		})
AADD(aN3matriz, { "66", "N3_VRCDA4"		})
AADD(aN3matriz, { "67", "N3_VRCDA5"		})
AADD(aN3matriz, { "68", "N3_PERDEPR"	})
AADD(aN3matriz, { "69", "N3_CRIDEPR"	})
AADD(aN3matriz, { "70", "N3_CALDEPR"	})
AADD(aN3matriz, { "71", "N3_VMXDEPR"	})
AADD(aN3matriz, { "72", "N3_VLSALV1"	})
AADD(aN3matriz, { "73", "N3_DEPREC"		})
AADD(aN3matriz, { "74", "N3_CALCDEP"	})
AADD(aN3matriz, { "75", "N3_PRODANO"	})
AADD(aN3matriz, { "76", "N3_PRODMES"	})
AADD(aN3matriz, { "77", "N3_PRODACM"	})
AADD(aN3matriz, { "78", "N3_COEFICI"	})
AADD(aN3matriz, { "79", "N3_TXPERDA"	})
AADD(aN3matriz, { "80", "N3_VLACTXP"	})
AADD(aN3matriz, { "81", "N3_OK"			})
AADD(aN3matriz, { "82", "N3_SEQ"		})
AADD(aN3matriz, { "83", "N3_CCDESP"		})
AADD(aN3matriz, { "84", "N3_CCCDEP"		})
AADD(aN3matriz, { "85", "N3_CCCDES"		})
AADD(aN3matriz, { "86", "N3_CCCORR"		})
AADD(aN3matriz, { "87", "N3_SUBCTA"		})
AADD(aN3matriz, { "88", "N3_SUBCCON"	})
AADD(aN3matriz, { "89", "N3_SUBCDEP"	})
AADD(aN3matriz, { "90", "N3_SUBCCDE"	})
AADD(aN3matriz, { "91", "N3_SUBCDES"	})
AADD(aN3matriz, { "92", "N3_SUBCCOR"	})
AADD(aN3matriz, { "93", "N3_BXICMS"		})
AADD(aN3matriz, { "94", "N3_SEQREAV"	})
AADD(aN3matriz, { "95", "N3_AMPLIA1"	})
AADD(aN3matriz, { "96", "N3_AMPLIA2"	})
AADD(aN3matriz, { "97", "N3_AMPLIA3"	})
AADD(aN3matriz, { "98", "N3_AMPLIA4"	})
AADD(aN3matriz, { "99", "N3_AMPLIA5"	})
AADD(aN3matriz, { "A0", "N3_CODBAIX"	})
AADD(aN3matriz, { "A1", "N3_FILORIG"	})
AADD(aN3matriz, { "A2", "N3_CLVL"		})
AADD(aN3matriz, { "A3", "N3_CLVLCON"	})
AADD(aN3matriz, { "A4", "N3_CLVLDEP"	})
AADD(aN3matriz, { "A5", "N3_CLVLCDE"	})
AADD(aN3matriz, { "A6", "N3_CLVLDES"	})
AADD(aN3matriz, { "A7", "N3_CLVLCOR"	})
AADD(aN3matriz, { "A8", "N3_IDBAIXA"	})
AADD(aN3matriz, { "A9", "N3_LOCAL"		})
AADD(aN3matriz, { "B0", "N3_NOVO"		})
AADD(aN3matriz, { "B1", "N3_QUANTD"		})
AADD(aN3matriz, { "B2", "N3_PERCBAI"	})
AADD(aN3matriz, { "B3", "N3_NODIA"		})
AADD(aN3matriz, { "B4", "N3_DIACTB"		})
AADD(aN3matriz, { "B5", "N3_DTACELE"	})
AADD(aN3matriz, { "B6", "N3_VLACEL1"	})
AADD(aN3matriz, { "B7", "N3_VLACEL2"	})
AADD(aN3matriz, { "B8", "N3_VLACEL3"	})
AADD(aN3matriz, { "B9", "N3_VLACEL4"	})
AADD(aN3matriz, { "C0", "N3_VLACEL5"	})
AADD(aN3matriz, { "C1", "N3_CLVRCOA"	})
AADD(aN3matriz, { "C2", "N3_CLVRDEA"	})
AADD(aN3matriz, { "C3", "N3_USACRED"	})
AADD(aN3matriz, { "C4", "N3_CDPCOMM"	})
AADD(aN3matriz, { "C5", "N3_VDPCOMM"	})
AADD(aN3matriz, { "C6", "N3_CDPCOMA"	})
AADD(aN3matriz, { "C7", "N3_VDPCOMA"	})
AADD(aN3matriz, { "C8", "N3_AUTDEPR"	})
AADD(aN3matriz, { "C9", "N3_MVALIAC"	})
AADD(aN3matriz, { "D0", "N3_MVALIAF"	})
AADD(aN3matriz, { "D1", "N3_RATEIO"		})
AADD(aN3matriz, { "D2", "N3_CODRAT"		})

dbSelectArea("SX3")
aSX3area := SX3->(GetArea())

SX3->(DbSetOrder(1)) // X3_ARQUIVO+X3_ORDEM
SX3->(dbGoTop())

If SX3->(MsSeek("SN3"))
	While (SX3->X3_ARQUIVO == "SN3") .And. (nPos := ASCAN(aCposOb, { |aX| aX[1] == AllTrim(SX3->X3_ORDEM) } )) > 0
		//Verifica se os primeiros campos são os mesmos do array de campos com ordenação obrigatória: aCposOb
		If 	!(AllTrim(SX3->X3_CAMPO) $ "N3_FILIAL|N3_CBASE|N3_ITEM|N3_TIPO|N3_TIPREAV|N3_BAIXA|N3_HISTOR|N3_TPSALDO|N3_TPDEPR|");
			.Or.;
			!(AllTrim(SX3->X3_CAMPO) == AllTrim(aCposOb[nPos,2]))
			lReordena := .T.
			Exit
		EndIf
		SX3->(dbSkip())
	EndDo
EndIf

If lReordena
	If SX3->(MsSeek("SN301"))
		While (SX3->X3_ARQUIVO == "SN3")
			//Se o campo for de usuário, adiciona ao array de campos customizados
			If Upper(AllTrim(SX3->X3_PROPRI)) == "U"
				AADD(aCposUs, { AllTrim(SX3->X3_ORDEM), AllTrim(SX3->X3_CAMPO) } )
			Else
				//Procura a ordem dos campos padrões no array matriz
				If (nPos := ASCAN(aN3matriz, { |aX| aX[2] == AllTrim(SX3->X3_CAMPO) } )) > 0
					AADD(aCposSis, { AllTrim(aN3matriz[nPos,1]), AllTrim(SX3->X3_CAMPO) } )
				Else
					AADD(aCposSisX, { AllTrim(SX3->X3_ORDEM), AllTrim(SX3->X3_CAMPO) } )
				EndIf
			EndIf
			SX3->(dbSkip())
		EndDo
		
		//Reordena todos os arrays de campos
		ASORT(aCposUs,,, { |aElem1,aElem2| aElem1[1] < aElem2[1] } )
		ASORT(aCposSis,,, { |aElem1,aElem2| aElem1[1] < aElem2[1] } )
		ASORT(aCposSisX,,, { |aElem1,aElem2| aElem1[1] < aElem2[1] } )
		
		For nX := 1 To Len(aCposSis)
			aCposSis[nX,1] := RETASC(STR(nX),2,.T.)
			AADD(aN3ordem, { AllTrim(aCposSis[nX,1]), AllTrim(aCposSis[nX,2]) })
		Next nX
		
		nY := Len(aCposSis)+1
		For nX := 1 To Len(aCposSisX)			
			aCposSisX[nX,1] := RETASC(STR(nY),2,.T.)
			AADD(aN3ordem, { AllTrim(aCposSisX[nX,1]), AllTrim(aCposSisX[nX,2]) })
			nY++
		Next nX
		
		nY := (Len(aCposSis) + Len(aCposSisX))+1
		For nX := 1 To Len(aCposUs)
			aCposUs[nX,1] := RETASC(STR(nY),2,.T.)
			AADD(aN3ordem, { AllTrim(aCposUs[nX,1]), AllTrim(aCposUs[nX,2]) })
			nY++
		Next nX
		
		SX3->(DbSetOrder(2)) // X3_ARQUIVO+X3_ORDEM
		SX3->(dbGoTop())

		//Reordena os campos na tabela SX3 a partir do array aN3ordem
		For nX := 1 To Len(aN3ordem)
			If SX3->(MsSeek(AllTrim(aN3ordem[nX,2])))
				RecLock("SX3",.F.)
				SX3->X3_ORDEM := AllTrim(aN3ordem[nX,1])
				MsUnlock()
			EndIf
		Next

	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFUpdFieldºAutor  ³Microsiga           º Data ³  09/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza pontualmente a propriedade da tabela               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ATFUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

// verificar se o campo existe no alias
nFieldPos := (cAlias)->(FieldPos(cField))

If nFieldPos == 0
	RestArea(aArea)
	Return lRet
EndIf

aStruct := (cAlias)->(dbStruct())
nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
uValueField := (cAlias)->(FieldGet(nFieldPos))

If bBlockValue == Nil
	// teste por valor
	If uTestValue == Nil	
		If nPosFIELD >0
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(uValueField)
				uTestValue  := AllTrim(uNewValue)
			EndIf
		EndIf
		
		// Somente atualiza se o valor gravado no campo (uValueField) for diferente do novo valor (uNewValue)
		lRet := !(uValueField == uTestValue)		
		If lRet
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
		EndIf
		RestArea(aArea)		
	Else		
		If nPosFIELD >0
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf		
		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()			
			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return lRet
